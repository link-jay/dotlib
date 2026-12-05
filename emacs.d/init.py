from pathlib import Path
import sys

FILES = [
    "init.el",
    "config/config.el",
    "config/emacs.el",
    "config/custom.el",
    "config/compilation.el",
    "snippets/",
]

SOURCE_DIR = Path(__file__).resolve().parent
TARGET_DIR = Path.home() / ".emacs.d"

def link(file_name: str) -> bool:
    src = SOURCE_DIR / file_name
    dst = TARGET_DIR / file_name
    if not src.exists():
        print(f"skip: {src} 不存在", file=sys.stderr)
        return False
    dst.parent.mkdir(parents=True, exist_ok=True)
    if dst.is_symlink() or dst.exists():
        dst.unlink()
    dst.symlink_to(src, target_is_directory=src.is_dir())
    print(f"{dst} -> {src}")
    return True

def main() -> int:
    TARGET_DIR.mkdir(parents=True, exist_ok=True)
    ok = sum(link(f) for f in FILES)
    print(f"完成: {ok}/{len(FILES)}")
    return 0 if ok == len(FILES) else 1

if __name__ == "__main__":
    sys.exit(main())
