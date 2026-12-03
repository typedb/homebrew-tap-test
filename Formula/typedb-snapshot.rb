# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "b2d5ceea509766cc9f7449cd5289d57661fa3ce8"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/b2d5ceea509766cc9f7449cd5289d57661fa3ce8/typedb-all-mac-arm64-b2d5ceea509766cc9f7449cd5289d57661fa3ce8.zip"
    sha256 "d3deaa51ff05da858b67ce917cfbbff0f59f724b346d787a939020cca355ddb3"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/b2d5ceea509766cc9f7449cd5289d57661fa3ce8/typedb-all-mac-x86_64-b2d5ceea509766cc9f7449cd5289d57661fa3ce8.zip"
    sha256 "2c1bb7a1770da2eda25f4f7fcba4365e7a273578718a3970d5520f2dca488567"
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
