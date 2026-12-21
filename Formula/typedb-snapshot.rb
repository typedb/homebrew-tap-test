# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "9db98d4b86f2deab60d80feafdad8703131e1a87"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/9db98d4b86f2deab60d80feafdad8703131e1a87/typedb-all-mac-arm64-9db98d4b86f2deab60d80feafdad8703131e1a87.zip"
    sha256 "4a2dab0d11ddca1529abc38a947f8564558032d0e820f93e7d79d972f50515df"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/9db98d4b86f2deab60d80feafdad8703131e1a87/typedb-all-mac-x86_64-9db98d4b86f2deab60d80feafdad8703131e1a87.zip"
    sha256 "7f718161d6c682db3092303a29f19b6a06e61dc8242a51920e8aaaa6589828ed"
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
