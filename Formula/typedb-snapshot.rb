# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "c3f2a2b3f6aeec29ed506525bc3cd2ba70507154"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/c3f2a2b3f6aeec29ed506525bc3cd2ba70507154/typedb-all-mac-arm64-c3f2a2b3f6aeec29ed506525bc3cd2ba70507154.zip"
    sha256 "e5ceec48fe2e1870500758c46840a3685f531763f0e3408c033258393b129aa5"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/c3f2a2b3f6aeec29ed506525bc3cd2ba70507154/typedb-all-mac-x86_64-c3f2a2b3f6aeec29ed506525bc3cd2ba70507154.zip"
    sha256 "bcb5b433cf1868fcc0f09b865e79c428f9c8cd0b8319b9416bacd8cfbdb69d5e"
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
