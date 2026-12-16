"""Refresh the mf/tap casks from published Dataz releases."""
import hashlib
import json
import re
import subprocess
from pathlib import Path

REPO = "Mfuon2/dataz"


def cask(release, token):
    version = release["tag_name"][1:]
    digests = {}
    for arch in ("arm64", "x64"):
        name = f"dataz_{version}_{arch}.dmg"
        asset, = [item for item in release["assets"] if item["name"] == name]
        url = f"https://github.com/{REPO}/releases/download/v{version}/{name}"
        if asset["browser_download_url"] != url or asset["state"] != "uploaded" or asset["size"] <= 0:
            raise ValueError(f"Invalid release asset {name}")
        digest = asset.get("digest") or ""
        if not re.fullmatch("sha256:[0-9a-f]{64}", digest):
            raise ValueError(f"Missing SHA256 for {name}")
        digests[arch] = digest.split(":")[1]
    other = "dataz" if token.endswith("@beta") else "dataz@beta"
    return f'''cask "{token}" do
  arch arm: "arm64", intel: "x64"

  version "{version}"
  sha256 arm:   "{digests['arm64']}",
         intel: "{digests['x64']}"

  url "https://github.com/{REPO}/releases/download/v#{{version}}/dataz_#{{version}}_#{{arch}}.dmg"
  name "Dataz"
  desc "Database IDE and SQL editor"
  homepage "https://github.com/{REPO}"

  conflicts_with cask: "{other}"

  app "dataz.app"
  command_wrapper "dataz", executable: "/usr/bin/open", args: ["-a", "#{{appdir}}/dataz.app"]
end
'''


def main():
    releases = json.loads(subprocess.check_output(["gh", "api", f"repos/{REPO}/releases?per_page=100"]))
    for token, suffix in [("dataz", ""), ("dataz@beta", r"-beta\.(\d{8})\.(\d+)")]:
        candidates = {}
        for release in releases:
            match = re.fullmatch(r"v(\d+)\.(\d+)\.(\d+)" + suffix, release["tag_name"])
            if match and not release["draft"] and release["prerelease"] == bool(suffix):
                candidates[tuple(map(int, match.groups()))] = release
        if not candidates:
            continue
        path = Path("Casks") / f"{token}.rb"
        path.parent.mkdir(exist_ok=True)
        release = candidates[max(candidates)]
        if path.exists():
            old = re.search(r'^  version "([^"]+)"', path.read_text(), re.M)[1]
            if tuple(map(int, re.findall(r"\d+", old))) >= max(candidates):
                continue
        body = cask(release, token)
        for arch in ("x64", "arm64"):
            name = f"dataz_{release['tag_name'][1:]}_{arch}.dmg"
            data = subprocess.check_output(["gh", "release", "download", release["tag_name"],
                                            "-R", REPO, "--pattern", name, "--output", "-"])
            digest = hashlib.sha256(data).hexdigest()
            if digest != next(a["digest"] for a in release["assets"] if a["name"] == name)[7:]:
                raise ValueError(f"Checksum mismatch for {name}")
        path.write_text(body)
        print("Prepared", path, release["tag_name"])


if __name__ == "__main__":
    main()
