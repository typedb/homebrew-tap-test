# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "1d64d182fa36132393d330f07e521fe23099b61b"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/1d64d182fa36132393d330f07e521fe23099b61b/typedb-all-mac-arm64-1d64d182fa36132393d330f07e521fe23099b61b.zip"
    sha256 "bd6efa49b891fd1dac0a8d0dda295af213f36b097bef789b09c3b5d6c4590560"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/1d64d182fa36132393d330f07e521fe23099b61b/typedb-all-mac-x86_64-1d64d182fa36132393d330f07e521fe23099b61b.zip"
    sha256 "1768f43198f0227b55aff39863414291a9abdf60b3b91e311ef1b36ab2db7c4e"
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
