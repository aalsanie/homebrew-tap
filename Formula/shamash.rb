class Shamash < Formula
  desc "Enforce architecture rules in JVM projects"
  homepage "https://github.com/aalsanie/shamash"
  url "https://github.com/aalsanie/shamash/releases/download/v1.0.0/shamash-cli-1.0.0.zip"
  version "1.0.0"
  sha256 "21d4f1e8f4c70456882967854123ee1d161863b9c028deba22c9d537ee283c6e"
  license "AGPL-3.0-only"
  depends_on "openjdk@17"

  def install
    roots = [Pathname.pwd] + Dir["*"].select { |entry| File.directory?(entry) }.map { |entry| Pathname.new(entry) }
    matches = roots.select do |root|
      (root/"bin"/"shamash").file? && Dir[(root/"lib"/"*.jar").to_s].any?
    end
    raise "Expected one JVM distribution with bin launcher and lib/*.jar" unless matches.length == 1
    libexec.install matches.first.children
    (bin/"shamash").write_env_script libexec/"bin"/"shamash", Language::Java.overridable_java_home_env("17")
  end
end
