require 'spec_helper'

# SECURITY regression: the module must never ship a real csync2 key.
#
# csync2 uses a pre-shared key to authenticate cluster peers. This module
# previously committed a real key at files/keys/default.key, so every
# deployment that relied on the default shared one world-known secret. This
# test is deliberately plain-Ruby (no catalog compilation) so it always runs
# and guards against the secret ever being re-committed.
describe 'shipped csync2 key files' do
  module_root = File.expand_path('../../..', __FILE__)
  keys_dir    = File.join(module_root, 'files', 'keys')

  it 'ships no real .key file' do
    real_keys = Dir.glob(File.join(keys_dir, '*.key'))
    expect(real_keys).to be_empty,
      "A real csync2 key must never be committed. Found: #{real_keys.inspect}"
  end

  it 'ships the .example placeholder instead' do
    expect(File).to exist(File.join(keys_dir, 'default.key.example'))
  end

  it 'ignores real keys via .gitignore' do
    gitignore = File.read(File.join(module_root, '.gitignore'))
    expect(gitignore).to match(%r{files/keys/\*\.key})
  end
end
