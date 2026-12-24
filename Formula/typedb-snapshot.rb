# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "4693b760ab6458f176bac964927b8a6070c7979d"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/4693b760ab6458f176bac964927b8a6070c7979d/typedb-all-mac-arm64-4693b760ab6458f176bac964927b8a6070c7979d.zip"
    sha256 "a7f278323de9f8eaeb55a9f467abd599a2750d89c2187348958f6774c51b64e4"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/4693b760ab6458f176bac964927b8a6070c7979d/typedb-all-mac-x86_64-4693b760ab6458f176bac964927b8a6070c7979d.zip"
    sha256 "74a2b7e7cefba3516944a04420ca984846378b4115e2ff67598e92c10a94002c"
  end

  license "MPL-2.0"

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec / "typedb"
    mkdir_p var/"typedb/data"
    inreplace libexec/"server/config.yml", "data-directory: \"data\"", "data-directory: \"#{var}/typedb/data\""
    mkdir_p var/"typedb/logs"
    inreplace libexec/"server/config.yml", "directory: \"logs\"", "directory: \"#{var}/typedb/logs\""
  end

end
