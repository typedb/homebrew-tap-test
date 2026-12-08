# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "0aa4db0ef291a9fea4468c2adfa7d4a79e45cb4b"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/0aa4db0ef291a9fea4468c2adfa7d4a79e45cb4b/typedb-all-mac-arm64-0aa4db0ef291a9fea4468c2adfa7d4a79e45cb4b.zip"
    sha256 "b31e69aca138e7c4ce8f2d8cfc8e60f6cf85baba3313bf9866ecd4b8f4bac12e"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/0aa4db0ef291a9fea4468c2adfa7d4a79e45cb4b/typedb-all-mac-x86_64-0aa4db0ef291a9fea4468c2adfa7d4a79e45cb4b.zip"
    sha256 "4e915130397cf9fbb5684cec65c51de3f3d94d39da50437aaa0f30b3d5499cdf"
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
