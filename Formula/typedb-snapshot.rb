# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "313626773a153b0930ad6fc2f56f88d87951a71c"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/313626773a153b0930ad6fc2f56f88d87951a71c/typedb-all-mac-arm64-313626773a153b0930ad6fc2f56f88d87951a71c.zip"
    sha256 "14d356e9f373d84fc0097c91d3073639b80691311474883063cf0b3c85b47aaf"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/313626773a153b0930ad6fc2f56f88d87951a71c/typedb-all-mac-x86_64-313626773a153b0930ad6fc2f56f88d87951a71c.zip"
    sha256 "3d953d7f59bcc97112b7469d6739f1ead9dfd141a700f43d299347132fdaf5ff"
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
