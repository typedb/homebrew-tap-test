# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "84c22a231590395a7b0f7837bd1332bd7c1b12d2"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/84c22a231590395a7b0f7837bd1332bd7c1b12d2/typedb-all-mac-arm64-84c22a231590395a7b0f7837bd1332bd7c1b12d2.zip"
    sha256 "fbe64d3b5474a5e3b17d30bda2e26fe835efc723726e52882301cfab09746170"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/84c22a231590395a7b0f7837bd1332bd7c1b12d2/typedb-all-mac-x86_64-84c22a231590395a7b0f7837bd1332bd7c1b12d2.zip"
    sha256 "da0ecd71f9caa2d6e7bed6ed0dbebc9798cf6b6218bc43ba32ec280896ca267d"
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
