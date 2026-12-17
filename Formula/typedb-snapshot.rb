# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "c9d49fa9b9be5655a5c7f411e06b0a12ee0e6e59"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/c9d49fa9b9be5655a5c7f411e06b0a12ee0e6e59/typedb-all-mac-arm64-c9d49fa9b9be5655a5c7f411e06b0a12ee0e6e59.zip"
    sha256 "d5316b03abd19878b34e8668507838695c4150dfd670f9ac689b37fc78e99f40"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/c9d49fa9b9be5655a5c7f411e06b0a12ee0e6e59/typedb-all-mac-x86_64-c9d49fa9b9be5655a5c7f411e06b0a12ee0e6e59.zip"
    sha256 "7ec2ebf61b623c5c8fb0209b734f3cd8959d0e6d95d021038812ec9f92b6b3a9"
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
