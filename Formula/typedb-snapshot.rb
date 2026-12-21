# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "65d0fba384903dd60d3a61db190884b831975e17"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/65d0fba384903dd60d3a61db190884b831975e17/typedb-all-mac-arm64-65d0fba384903dd60d3a61db190884b831975e17.zip"
    sha256 "e25a8ae20ec4f7b8bd5cccd4b9562e7cde0258950d4b2b7e396ce302a7ab6034"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/65d0fba384903dd60d3a61db190884b831975e17/typedb-all-mac-x86_64-65d0fba384903dd60d3a61db190884b831975e17.zip"
    sha256 "ae2ba890b8d1ebe1f635275a7bdeddaf71bb463f73bf0da6c6a712de077adb9f"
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
