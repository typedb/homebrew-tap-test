# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "50123e719e5b749b8903c0ff0e2ffa0555ddb96a"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/50123e719e5b749b8903c0ff0e2ffa0555ddb96a/typedb-all-mac-arm64-50123e719e5b749b8903c0ff0e2ffa0555ddb96a.zip"
    sha256 "57962671d20b530461105efbd135c70a404a5a1bd67bd3b4bd2d201eca3b4235"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/50123e719e5b749b8903c0ff0e2ffa0555ddb96a/typedb-all-mac-x86_64-50123e719e5b749b8903c0ff0e2ffa0555ddb96a.zip"
    sha256 "6d36dc83a770acc4a1b0f6b3d315125436051eb6e413eadcb53fb0d89a7e37a6"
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
