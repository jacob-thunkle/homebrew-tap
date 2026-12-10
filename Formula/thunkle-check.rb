class ThunkleCheck < Formula
  desc "Find Supabase tables without RLS and secret keys in code"
  homepage "https://thunkle.ai"
  url "https://registry.npmjs.org/thunkle-check/-/thunkle-check-0.1.0.tgz"
  sha256 "cadcc97971125b099f80c1769146839f36cd29a7cb32686d1ada57683d99b217"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    (testpath/"supabase/migrations").mkpath
    (testpath/"supabase/migrations/20260101000000_notes.sql").write <<~SQL
      create table public.notes (id uuid primary key, body text);
    SQL
    output = shell_output("#{bin}/thunkle-check #{testpath} --fail-on never")
    assert_match "notes", output
  end
end
