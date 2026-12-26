# consul_installation

Installs HashiCorp Consul via official package repositories or binary download.

## Actions

| Action    | Description                      |
|-----------|----------------------------------|
| `:create` | Installs Consul (default)        |
| `:remove` | Removes Consul                   |

## Properties

| Property | Type | Default | Description |
| --- | --- | --- | --- |
| `version` | String | name | Consul version to install (name property) |
| `install_method` | String | `'repository'` | Installation method: `repository` or `binary` |
| `checksum` | String | | SHA256 checksum for binary download verification |
| `archive_url` | String | | Custom URL for binary archive download |
| `release_url` | String | HashiCorp Consul releases | Mirror root containing version directories, archives and manifests |
| `checksum_url` | String | Release manifest | Override the SHA256SUMS URL for the selected version |

Binary installs verify the ZIP against the exact Linux architecture entry in the release manifest.
A missing, repeated or malformed digest stops installation. Both `arm64` and `aarch64` select
the 64-bit ARM build. An explicit 64-digit SHA256 digest skips the manifest download and
accepts upper- or lowercase hex. Custom archives use the official release digest unless a
mirror, manifest or explicit checksum is supplied.

## Examples

### Install via package repository (recommended)

```ruby
consul_installation 'latest' do
  install_method 'repository'
end
```

### Install a specific version via repository

```ruby
consul_installation '1.22.5' do
  install_method 'repository'
end
```

### Install via binary download

```ruby
consul_installation '1.22.5' do
  install_method 'binary'
end
```

### Remove Consul

```ruby
consul_installation '1.22.5' do
  install_method 'repository'
  action :remove
end
```
