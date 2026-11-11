require "yaml"
require "../spec_helper"
require "../../src/tunnelgeist/version"

{% if flag?(:darwin) %}
  describe Tunnelgeist do
    # The version in the project's shard.yml, read when the spec runs, so the
    # spec checks where VERSION comes from rather than one version number.
    def shard_version : String
      YAML.parse(File.read(Path[__DIR__, "..", "..", "shard.yml"]))["version"].as_s
    end

    test "VERSION is read from shard.yml" do
      assert(!shard_version.empty?)
      assert(Tunnelgeist::VERSION == shard_version)
    end
  end
{% end %}
