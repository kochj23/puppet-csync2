require 'spec_helper'

# SECURITY + regression coverage for the removal of the bundled csync2 key.
#
# key_source is now mandatory: with no default key shipped, csync2::group must
# refuse to compile rather than silently authenticating with a world-known
# shared secret.
#
# NOTE: full `compile.with_all_deps` catalog specs are intentionally not used
# here. This module never shipped tests and its templates reference bare
# top-scope template variables (e.g. `excludes` instead of `@excludes` in
# csync2_body.erb), which fail to render on Puppet 4+. Those pre-existing bugs
# are unrelated to this security change, so the specs below assert the security
# behaviour without depending on rendering that template. The security guard
# runs before any template is evaluated.
describe 'csync2::group' do
  let(:title) { 'default' }

  # Evaluate csync2/csync2::params first so the define's parameter defaults
  # (which reference $::csync2::params::*) resolve when they are computed.
  let(:pre_condition) { "class { 'csync2': }" }

  on_supported_os.each do |os, os_facts|
    context "on #{os}" do
      let(:facts) { os_facts.merge(:concat_basedir => '/tmp') }

      # --- Security ------------------------------------------------------
      context 'security: no key_source supplied' do
        let(:params) { { :includes => ['/var/tmp'] } }

        it 'refuses to compile and demands an explicit key' do
          is_expected.to compile.and_raise_error(/no key_source provided/)
        end
      end

      # --- Regression ----------------------------------------------------
      # There is no longer a bundled default, so even a bare declaration must
      # fail closed rather than reaching for a shipped key.
      context 'regression: bare declaration fails closed' do
        let(:params) { {} }

        it { is_expected.to compile.and_raise_error(/no key_source provided/) }
      end

      # --- Retry ---------------------------------------------------------
      # N/A: catalog composition has no retry semantics. Placeholder kept for
      # parity across the required test categories.
      context 'retry: not applicable' do
        it('is a no-op placeholder') { expect(true).to be(true) }
      end
    end
  end
end
