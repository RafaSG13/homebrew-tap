# typed: false
# frozen_string_literal: true

class Minimal < Formula
  desc "Extensible terminal coding-agent harness with a Textual interface"
  homepage "https://github.com/RafaSG13/Minimal"
  url "https://files.pythonhosted.org/packages/ae/40/da3ee4c750ef815c1403835c5eaae435a2b8b3f373117f5f8ea96dc72b06/mnml_agent-0.10.0.tar.gz"
  sha256 "7fa75dbfddbd0dc2e9db66071285f0f3d27cc8d844d66e2922a111e249e4b001"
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
