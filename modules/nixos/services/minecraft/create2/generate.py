import subprocess
import sys
import csv

expressions = []

reader = csv.reader(sys.stdin, delimiter=";")
for name, id in reader:
    print(f"Fetching {name} ({id})...", file=sys.stderr)
    result = subprocess.run(["nix-modrinth-prefetch", id], capture_output=True, text=True, check=True)
    expression = result.stdout.strip()
    expressions.append(f"\"{name}\" = {expression};")

result = f"""
pkgs:
let
  inherit (pkgs) fetchurl;
in
pkgs.linkFarmFromDrvs "mods" (
  builtins.attrValues {{
    {"\n\n".join(f"    {e}" for e in expressions)}
  }}
)
""".strip()
print(result)
