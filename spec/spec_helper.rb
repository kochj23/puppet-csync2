# Match production Puppet's default (strict_variables off). puppetlabs_spec_helper
# turns strict_variables ON by default, which would trip over pre-existing
# loose-variable usage elsewhere in the module that is unrelated to these tests.
# This must be set before puppetlabs_spec_helper is required.
ENV['STRICT_VARIABLES'] = 'no'

require 'puppetlabs_spec_helper/module_spec_helper'
require 'rspec-puppet-facts'

include RspecPuppetFacts
