# typed: false
# frozen_string_literal: true

class Minimal < Formula
  desc "Extensible terminal coding-agent harness with a Textual interface"
  homepage "https://github.com/RafaSG13/Minimal"
  url "https://files.pythonhosted.org/packages/3f/4b/2c82995a9f5e7629b554998405a8193b7851f3cf26dc2fb682598edfb67f/mnml_agent-1.1.1.tar.gz"
  sha256 "12dc13ea1ae0aa2e4a221c797ca6b3d17e1561ad5ac92b6383e48384226317a8"
  license "MIT"

  depends_on "python@3.13"
  depends_on "uv"

  def install
    # The package's own dependencies (anthropic, textual, ...) have native wheels, so uv installs them from
    # PyPI instead of Homebrew compiling each one as a resource.
    ENV["UV_CACHE_DIR"] = buildpath/".uv-cache"
    system "uv", "venv", "--python", formula_opt_bin("python@3.13")/"python3.13", libexec
    system "uv", "pip", "install", "--python", libexec/"bin/python", buildpath
    bin.install_symlink libexec/"bin/minimal"
  end

  def caveats
    <<~EOS
      Gemini and OpenAI providers are optional. Add them to this install with:
        uv pip install --python #{libexec}/bin/python google-genai openai
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/minimal --version")
    assert_match "minimal ext install", shell_output("#{bin}/minimal --help")
  end
end
