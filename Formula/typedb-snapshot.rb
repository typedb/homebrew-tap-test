# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "b09ac57fa8a58ed27ac46fb671ec2d0bd7647ce0"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/b09ac57fa8a58ed27ac46fb671ec2d0bd7647ce0/typedb-all-mac-arm64-b09ac57fa8a58ed27ac46fb671ec2d0bd7647ce0.zip"
    sha256 "52d09a2a4a7cec74e1fee0ddcf8d37129f3d6cec4999b4e12ea2cc083800352d"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/b09ac57fa8a58ed27ac46fb671ec2d0bd7647ce0/typedb-all-mac-x86_64-b09ac57fa8a58ed27ac46fb671ec2d0bd7647ce0.zip"
    sha256 "27b04722baf9f63d835f5b4fbffb22610ef93ef591e45b16d58ae45e9216455e"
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
