#!/usr/bin/env python3
"""Ground-state multiplicity of homonuclear diatomics; O2 sign bit (bean qou-zf1d, milestone qou-zfm0).

Route fixed in computations/benchmarks/PREREGISTRATION_diatomic_multiplicity_zf1d.md (committed
before this script). Route MO+H1: valence MO order is a Selected input (textbook order, fixed by
the atom); Hund's first rule inside the open degenerate shell is Conditional on
conj:shell-filling-pairing-gap.

Comparison target: NIST Chemistry WebBook (SRD 69), "Constants of diatomic molecules" (Huber and
Herzberg 1979 as compiled there), ground-state term symbol, page
https://webbook.nist.gov/cgi/cbook.cgi?ID=<CAS>&Units=SI&Mask=1000 , accessed 2026-12-19.
Only the X-state term symbol is kept, per molecule. Integers only.
"""
from __future__ import annotations
import json
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)

HERE = Path(__file__).resolve().parent
# molecule -> (valence electrons per atom, CAS, NIST X-state term symbol)
NIST = {
    "Li2": (1, "14452-59-6", "X 1Σg+"), "Be2": (2, "14452-60-9", "X 1Σg+"),
    "B2": (3, "14452-61-0", "X 3Σg-"), "C2": (4, "12070-15-4", "X 1Σg+"),
    "N2": (5, "7727-37-9", "X 1Σg+"), "O2": (6, "7782-44-7", "X 3Σg-"),
    "F2": (7, "7782-41-4", "X 1Σg+"), "Ne2": (8, "12185-05-6", "X 1Σg+"),
    "Na2": (1, "25681-79-2", "X 1Σg+"), "Mg2": (2, "29904-79-8", "X 1Σg+"),
    "Al2": (3, "32752-94-6", "X 3Σg-"), "Si2": (4, "12597-35-2", "X 3Σg-"),
    "P2": (5, "12185-09-0", "X 1Σg+"), "S2": (6, "23550-45-0", "X 3Σg-"),
    "Cl2": (7, "7782-50-5", "X 1Σg+"), "Ar2": (8, "12595-59-4", "X 1Σg+"),
}
# (name, number of orbitals); order fixed by the atom (preregistration, step 1)
EARLY = [("sg", 1), ("su", 1), ("pu", 2), ("sg'", 1), ("pg", 2), ("su'", 1)]
LATE = [("sg", 1), ("su", 1), ("sg'", 1), ("pu", 2), ("pg", 2), ("su'", 1)]
LATE_ATOMS = {"O2", "F2", "Ne2", "S2", "Cl2", "Ar2"}


def predict(mol: str, n_val: int):
    left, cfg, mult = 2 * n_val, [], 1
    for name, g in (LATE if mol in LATE_ATOMS else EARLY):
        k = min(left, 2 * g)
        if k:
            cfg.append(f"{name}{k}")
        left -= k
        if 0 < k < 2 * g:
            mult = min(k, 2 * g - k) + 1
    return " ".join(cfg), mult


rows = []
for mol, (nv, cas, term) in NIST.items():
    cfg, m = predict(mol, nv)
    t = int(term.split()[1][0])
    rows.append(dict(molecule=mol, predicted_config=cfg, predicted_2S1=m, nist_term=term, nist_2S1=t,
                     match=m == t, nist_ref=f"WebBook ID=C{cas.replace('-', '')}, Mask=1000"))
o2 = next(r for r in rows if r["molecule"] == "O2")
out = dict(bean="qou-zf1d", preregistration="computations/benchmarks/PREREGISTRATION_diatomic_multiplicity_zf1d.md",
           route="MO+H1 (MO order Selected input; Hund 1 Conditional on conj:shell-filling-pairing-gap)",
           S1_O2_triplet=o2["predicted_2S1"] == 3 and o2["match"],
           C1_count=f"{sum(r['match'] for r in rows)}/{len(rows)}",
           misses=[r["molecule"] for r in rows if not r["match"]], rows=rows)
(HERE / "diatomic-multiplicity-zf1d.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "independent",
    reason="reads no value of q0: MO filling order and Hund counting on integers"), script_path=__file__, engine=None, q0_anchor=False), indent=2, ensure_ascii=False) + "\n")
print({k: v for k, v in out.items() if k != "rows"})
for r in rows:
    print(r["molecule"], r["predicted_config"], r["predicted_2S1"], r["nist_term"], r["match"])
