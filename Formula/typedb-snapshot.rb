# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

# IMPORTANT: any changes to the formula should be propagated to Homebrew/homebrew-core
class TypedbSnapshot < Formula
  desc "The power of programming, in your database"
  homepage "https://typedb.com"
  version "0d709531ca8f83f22e41719f1a2b2ccaa6da8e61"

  on_arm do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-arm64/versions/0d709531ca8f83f22e41719f1a2b2ccaa6da8e61/typedb-all-mac-arm64-0d709531ca8f83f22e41719f1a2b2ccaa6da8e61.zip"
    sha256 "7520989a6b6a3cd6d1fa854990f8d942a3ead1a959138074905c0ac54124f1b7"
  end

  on_intel do
    url "https://repo.typedb.com/public/public-snapshot/raw/names/typedb-all-mac-x86_64/versions/0d709531ca8f83f22e41719f1a2b2ccaa6da8e61/typedb-all-mac-x86_64-0d709531ca8f83f22e41719f1a2b2ccaa6da8e61.zip"
    sha256 "292b4ae7aefaf20847af62f36029faefb7a7551bee27214e853af891ec9a82ea"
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
