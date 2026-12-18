# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "0ce8250f660c37d121549f47474a7d45f8375270"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/0ce8250f660c37d121549f47474a7d45f8375270/typedb-all-mac-arm64-0ce8250f660c37d121549f47474a7d45f8375270.zip"
    sha256 "3e0dc045685be4b6e4ece3ec0c6479a79a40bae407f2323b252c151203c8745e"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/0ce8250f660c37d121549f47474a7d45f8375270/typedb-all-mac-x86_64-0ce8250f660c37d121549f47474a7d45f8375270.zip"
    sha256 "a82298d24285e568a84d4b0144ce94b1769f1d67d386863207a3ad69efa9e8c3"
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
