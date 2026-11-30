"""Build the bare-metal MLP test application with the Vitis 2025.2 Python API.

Run from the repo root after vivado/build_bd.tcl has written vivado/mlp_system.xsa
and scripts/gen_test_data.py has written sw/test_data.h:

    vitis -s vitis/build_app.py

Creates vitis/workspace with:
    mlp_platform  - standalone platform for ps7_cortexa9_0 from the XSA
    mlp_app       - application (sw/main.c, sw/test_data.h, mlp_bin.h)
The ELF ends up in vitis/workspace/mlp_app/build/mlp_app.elf.
"""
import os
import shutil

import vitis

here = os.path.dirname(os.path.abspath(__file__))
repo = os.path.dirname(here)
ws = os.path.join(here, "workspace")
xsa = os.path.join(repo, "vivado", "mlp_system.xsa")
sw = os.path.join(repo, "sw")

PLATFORM = "mlp_platform"
APP = "mlp_app"
CPU = "ps7_cortexa9_0"
DOMAIN = "standalone_" + CPU

for f in (xsa, os.path.join(sw, "test_data.h")):
    if not os.path.exists(f):
        raise SystemExit(f"missing {f} (see README, Part (c))")

if os.path.isdir(ws):
    shutil.rmtree(ws)
os.makedirs(ws)

client = vitis.create_client()
client.set_workspace(path=ws)

platform = client.create_platform_component(
    name=PLATFORM,
    hw_design=xsa,
    os="standalone",
    cpu=CPU,
    domain_name=DOMAIN,
)
platform.build()

xpfm = client.find_platform_in_repos(PLATFORM)
app = client.create_app_component(
    name=APP,
    platform=xpfm,
    domain=DOMAIN,
    template="empty_application",
)
app.import_files(from_loc=sw, files=["main.c", "test_data.h"], dest_dir_in_cmp="src")
app.import_files(from_loc=repo, files=["mlp_bin.h"], dest_dir_in_cmp="src")
app.build()

print("ELF:", os.path.join(ws, APP, "build", APP + ".elf"))
vitis.dispose()
