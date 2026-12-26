#!/usr/bin/env python3
"""EXPLORATORY probe (see PREREGISTRATION.md), T4: rerun the N43/N44/N47 probes that read g_rho_KSRF1 with each
candidate value of g_rho, in scratch copies, and compare every numeric leaf and every assertion verdict.

Usage: t4_rerun.py SCRATCH_DIR   (the repository itself is never written, except t4_rerun.json)
"""
import json
import os
import shutil
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor
from decimal import Decimal
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
VM = "computations/standard_model/vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json"
PROBES = ["n47_n44_nuclear_eos_causality_and_skin", "n47_brueckner_src_and_nuclear_eos",
          "n47_chiral_boguta_bodmer_and_qmc_eos", "n44_singlet_ring_and_braid_cubic",
          "n43_n47_microscopic_sigma_omega_and_he5", "n47_fcc_two_pion_and_touching_bag"]
scratch = Path(sys.argv[1]).resolve()

import sympy as sp  # noqa: E402

# The candidates are closed forms over the decimal inputs, read as exact rationals. The probes take a decimal
# string, so each closed form is written out to 86 digits only where it is handed to them.
up = json.loads((ROOT / VM).read_text())["data"]["upstream_qou_inputs_85dps"]
f, m = sp.Rational(up["f_pi_hbar_q0_Mp_MeV"]), sp.Rational(up["M_p_MeV"])
CANDS = {"K0": None, "K1": 2 * sp.pi, "K2": sp.sqrt(sp.Rational(2, 3)) * m / (sp.sqrt(2) * f),
         "K3": sp.sqrt(8 * sp.pi), "K4": sp.pi * sp.sqrt(8 * sp.sqrt(6) / 5)}
TOLERANCE = Fraction(1, 10**30)


def prepare(k):
    d = scratch / k
    for sub in ("computations", "tools", "schemas"):
        shutil.copytree(ROOT / sub, d / sub, symlinks=True, ignore=shutil.ignore_patterns("__pycache__"))
    if CANDS[k] is not None:
        w = json.loads((d / VM).read_text())
        w["data"]["ksrf_and_sakurai_vmd_sector"]["g_rho_KSRF1_85dps"] = str(sp.N(CANDS[k], 86))
        (d / VM).write_text(json.dumps(w))
    return d


def run(job):
    k, p = job
    env = dict(os.environ, OMP_NUM_THREADS="1")
    r = subprocess.run([sys.executable, f"computations/nuclear/{p}_probe.py"], cwd=scratch / k, env=env,
                       capture_output=True, text=True, timeout=900)
    return k, p, r.returncode, (r.stdout + r.stderr)[-400:]


def leaves(o, path=""):
    if isinstance(o, dict):
        for a, b in o.items():
            if a == "elapsed_ms":
                continue
            yield from leaves(b, f"{path}.{a}")
    elif isinstance(o, list):
        for i, b in enumerate(o):
            yield from leaves(b, f"{path}[{i}]")
    else:
        yield path, o


def show(x):
    return f"{Decimal(x.numerator) / Decimal(x.denominator):.7g}"


def num(x):
    try:
        return Fraction(str(x))
    except ValueError:
        return None


with ThreadPoolExecutor(4) as ex:
    list(ex.map(prepare, CANDS))
    results = list(ex.map(run, [(k, p) for p in PROBES for k in CANDS]))
report = {}
for p in PROBES:
    rel = f"computations/nuclear/{p.replace('_', '-')}.witness.json"
    codes = {k: (c, t if c else "") for k, q, c, t in results if q == p}
    base = json.loads((scratch / "K0" / rel).read_text())
    committed = json.loads((ROOT / rel).read_text())
    b = dict(leaves(base["data"]))
    com = dict(leaves(committed["data"]))
    entry = {"exit": {k: v[0] for k, v in codes.items()}, "errors": {k: v[1] for k, v in codes.items() if v[0]},
             "leaves": len(b), "K0_leaves_differing_from_committed": sum(1 for a in b if b[a] != com.get(a))}
    for k in CANDS:
        if k == "K0":
            continue
        w = json.loads((scratch / k / rel).read_text())
        moved = {}
        for a, x in leaves(w["data"]):
            u, v = num(b.get(a)), num(x)
            if u is None or v is None:
                if b.get(a) != x:
                    moved[a] = [b.get(a), x]
            elif abs(u - v) > TOLERANCE * (1 + abs(u)):
                moved[a] = [show(u), show(v)]
        av = {x["name"]: str(x.get("computed")) for x in base.get("assertions", [])}
        flips = {x["name"]: [av.get(x["name"]), str(x.get("computed"))] for x in w.get("assertions", [])
                 if av.get(x["name"]) != str(x.get("computed"))}
        entry[k] = {"moved": len(moved), "assertion_changes": flips, "moved_values": moved}
    report[p] = entry
(Path(__file__).parent / "t4_rerun.json").write_text(json.dumps(report, indent=1) + "\n")
for p, e in report.items():
    print(p, e["exit"], "leaves", e["leaves"], "K0!=committed", e["K0_leaves_differing_from_committed"], e["errors"])
    for k in ("K1", "K2", "K3", "K4"):
        print("  ", k, e[k]["moved"], list(e[k]["assertion_changes"].items())[:6])
