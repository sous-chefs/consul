# Changelog

## [6.1.0](https://github.com/sous-chefs/consul/compare/v6.0.0...v6.1.0) (2026-12-23)


### Features

* manage Consul agent settings and grouped definitions ([#665](https://github.com/sous-chefs/consul/issues/665)) ([ee4a2d1](https://github.com/sous-chefs/consul/commit/ee4a2d1208a6c30d74b57bc71d24f605df8f2971))

## [6.0.0](https://github.com/sous-chefs/consul/compare/v5.7.0...v6.0.0) (2026-03-19)


### ⚠ BREAKING CHANGES

* modernize cookbook to resource-only pattern (v6.0)

### Features

* modernize cookbook to resource-only pattern (v6.0) ([10ce6dd](https://github.com/sous-chefs/consul/commit/10ce6dd0e4092fc0683ff952716f3445a6137dbd))

## [5.7.0](https://github.com/sous-chefs/consul/compare/v5.6.9...v5.7.0) (2026-01-06)


### Features

* **config:** add the ui_config parameter to configuration ([#608](https://github.com/sous-chefs/consul/issues/608)) ([61387f4](https://github.com/sous-chefs/consul/commit/61387f43323680da17dbf84901467c36d9e27666))


### Bug Fixes

* **ci:** Update workflows to use release pipeline ([#646](https://github.com/sous-chefs/consul/issues/646)) ([5524f5f](https://github.com/sous-chefs/consul/commit/5524f5f552870944072d9ca29cce712dd1829944))

## [5.6.9](https://github.com/sous-chefs/consul/compare/5.6.8...v5.6.9) (2025-10-15)

### Bug Fixes

* **ci:** Update workflows to use release pipeline ([#646](https://github.com/sous-chefs/consul/issues/646)) ([5524f5f](https://github.com/sous-chefs/consul/commit/5524f5f552870944072d9ca29cce712dd1829944))

## 5.6.8 - *2025-09-04*

* Standardise files with files in sous-chefs/repo-management

## 5.4.0 - *2022-09-12*

* Add missing `ui_config` attribute to `consul_config`, as `ui` is [deprecated in Consul 1.9.0](https://www.consul.io/docs/agent/config/config-files#ui-parameters)
* Standardise files with files in sous-chefs/repo-management

## 5.3.2 - *2022-02-17*

* Standardise files with files in sous-chefs/repo-management
* Remove delivery folder

## 5.3.1 - *2022-01-04*

* Fix idempotency checks for `consul_token` and `consul_policy`

## 5.3.0 - *2022-01-04*

* Fix wrong number of arguments when calling action `:enable` service on Windows platform

## 5.2.0 - *2021-12-01*

* Added setting `license_path` in `consul_config` resource for enterprise installations

## 5.1.0 - *2021-12-01*

* Support `:stop` action for `consul_service` resource

## 5.0.1 - *2021-11-24*

* Fix setting `program` in `consul_service` resource

## 5.0.0 - *2021-11-22*

* Remove Poise dependencies
* Rewrite resources as Chef custom resources
* Drop compatibility with Chef < 15.3
