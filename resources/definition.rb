# frozen_string_literal: true

provides :consul_definition
unified_mode true

default_action :create

property :path, String, default: lazy { ::File.join('/etc/consul/conf.d', "#{name}.json") }
property :user, String, default: 'consul'
property :group, String, default: 'consul'
property :mode, String, default: '0640'
property :type, String, equal_to: %w(check service checks services)
property :parameters, [Hash, Array], default: {}

def params_to_json
  if parameters.is_a?(Array)
    raise ArgumentError, 'Expected a list of checks or services' unless %w(checks services).include?(type) && parameters.all?(Hash)
    return JSON.pretty_generate(type => parameters)
  end

  final_parameters = parameters.transform_keys(&:to_s)
  final_parameters['name'] ||= name
  final_parameters = [final_parameters] if %w(checks services).include?(type)
  JSON.pretty_generate(type => final_parameters)
end

action :create do
  directory ::File.dirname(new_resource.path) do
    recursive true
    owner new_resource.user
    group new_resource.group
    mode '0755'
    # Prevent clobbering permissions on the directory since the intent
    # in this context is to set the permissions of the definition file
    not_if { ::Dir.exist?(::File.dirname(new_resource.path)) }
  end

  file new_resource.path do
    content new_resource.params_to_json
    owner new_resource.user
    group new_resource.group
    mode new_resource.mode
  end
end

action :delete do
  file new_resource.path do
    action :delete
  end
end
