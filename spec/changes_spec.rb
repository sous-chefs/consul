# frozen_string_literal: true

require 'spec_helper'

describe 'Consul JSON files' do
  step_into :consul_config, :consul_definition, :consul_watch
  platform 'ubuntu', '24.04'

  context 'with named and grouped definitions' do
    recipe do
      consul_definition 'alias' do
        type 'service'
        parameters 'name' => 'app'
      end
      consul_definition 'grouped' do
        type 'services'
        parameters [{ name: 'a' }, { name: 'b' }]
      end
      consul_watch 'watch' do
        mode '0600'
        type 'nodes'
        parameters 'type' => 'event'
      end
    end

    before { allow(Dir).to receive(:exist?).and_call_original }
    it 'respects pre-existing directory permissions and string names' do
      allow(Dir).to receive(:exist?).with('/etc/consul/conf.d').and_return(true)
      is_expected.not_to create_directory('/etc/consul/conf.d')
      expect(JSON.parse(chef_run.file('/etc/consul/conf.d/alias.json').content)).to eq('service' => { 'name' => 'app' })
    end

    it 'renders ordered arrays and honours watch properties' do
      expect(JSON.parse(chef_run.file('/etc/consul/conf.d/grouped.json').content)['services']).to eq([{ 'name' => 'a' }, { 'name' => 'b' }])
      watch = chef_run.file('/etc/consul/conf.d/watch.json')
      expect(watch.mode).to eq('0600')
      expect(JSON.parse(watch.content)).to eq('watches' => [{ 'type' => 'nodes' }])
    end
  end

  context 'with modern agent options' do
    recipe do
      consul_config '/etc/consul/custom.json' do
        config_mode '0600'
        log_level 'TRACE'
        log_json false
        retry_max_wan 0
        watches [{ type: 'nodes' }]
        tls 'defaults' => { 'ca_file' => '/ca.pem' }
        statsd_address 'localhost:8125'
        metrics_prefix 'test'
        statsite_address 'localhost:8126'
        telemetry 'disable_hostname' => true
        http_config 'block_endpoints' => ['/v1/status']
        http_api_response_headers 'X-Test' => 'yes'
        datacenter 'old'
        options 'datacenter' => 'new'
      end
    end

    let(:config) { chef_run.file('/etc/consul/custom.json') }
    let(:agent) { JSON.parse(config.content) }

    it 'renders typed options and handles overrides once' do
      expect(config.mode).to eq('0600')
      expect(config.content.scan('"datacenter"').size).to eq(1)
      expect(agent).to include('log_json' => false, 'log_level' => 'TRACE', 'retry_max_wan' => 0, 'datacenter' => 'new')
      expect(agent['watches']).to eq([{ 'type' => 'nodes' }])
      expect(agent.dig('tls', 'defaults', 'ca_file')).to eq('/ca.pem')
    end

    it 'merges telemetry and HTTP settings' do
      expect(agent['telemetry']).to include('statsd_address' => 'localhost:8125', 'statsite_address' => 'localhost:8126',
                                            'metrics_prefix' => 'test', 'disable_hostname' => true)
      expect(agent['http_config']).to include('block_endpoints' => ['/v1/status'], 'response_headers' => { 'X-Test' => 'yes' })
    end
  end
end
