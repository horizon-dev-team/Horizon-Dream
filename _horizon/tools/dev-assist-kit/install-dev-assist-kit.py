#!/usr/bin/env python3
"""Install or update Horizon Dev-Assist Kit rules and skills for GPT/Codex in this checkout."""
import argparse
import subprocess
import sys
from pathlib import Path

URL = "https://github.com/horizon-dev-team/Horizon-Dev-Assist-Kit.git"
ROOT = Path(__file__).resolve().parents[3]
KIT = ROOT / ".horizon-dev-assist-kit"


def git(*args, capture=False):
    return subprocess.run(["git", *args], check=True, text=True,
                          capture_output=capture).stdout


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="verify local installation without fetching")
    args = parser.parse_args()
    if sys.version_info < (3, 11):
        parser.error("Python 3.11 or newer is required")
    if not (ROOT / "tgstation.dme").is_file() or not (ROOT / "_horizon").is_dir():
        parser.error("Script must be located in _horizon/tools/dev-assist-kit of a Horizon checkout")
    if KIT.is_symlink() or not KIT.resolve().is_relative_to(ROOT):
        parser.error("Unsafe kit directory")
    if not KIT.exists():
        if args.check:
            parser.error("Dev-Assist-Kit is not installed; run without --check")
        git("clone", "--branch", "main", "--depth", "1", URL, str(KIT))
    else:
        if not (KIT / ".git").is_dir():
            parser.error(".horizon-dev-assist-kit exists but is not a kit clone")
        remote = git("-C", str(KIT), "config", "--get", "remote.origin.url", capture=True).strip()
        if remote != URL:
            parser.error("Unexpected Dev-Assist-Kit remote; review it manually")
        if not args.check:
            branch = git("-C", str(KIT), "branch", "--show-current", capture=True).strip()
            dirty = git("-C", str(KIT), "status", "--porcelain", capture=True).strip()
            if branch != "main" or dirty:
                parser.error("Kit has local changes or is not on main; review manually")
            git("-C", str(KIT), "pull", "--ff-only", "origin", "main")
    command = [sys.executable, str(KIT / "install.py"), str(ROOT)]
    if args.check:
        command.append("--check")
    subprocess.run(command, check=True)


if __name__ == "__main__":
    try:
        main()
    except (subprocess.CalledProcessError, FileNotFoundError) as error:
        print(f"Dev-Assist-Kit setup failed: {error}", file=sys.stderr)
        sys.exit(1)
