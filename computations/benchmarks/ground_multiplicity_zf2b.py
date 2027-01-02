#!/usr/bin/env python3
"""Ground-term spin multiplicity count, Z = 1..36 (bean qou-zf2b, milestone qou-zfm0).

Route fixed in computations/benchmarks/PREREGISTRATION_ground_multiplicity_zf2b.md
(committed before this script). Route M+H1: Madelung fill order (Selected input;
rem:shell-filling-rule-aufbau-hund calls it an open derivation target), inner shells
full first (Conditional on conj:shell-filling-cost-separation), unpaired electrons
first in the open subshell (Conditional on conj:shell-filling-pairing-gap).
Hund's second and third rules (L, J) have no QOU route and are not counted.

Comparison target: NIST Atomic Spectra Database (SRD 78), Ionization Energies form,
neutral rows H-Kr, columns "Ground Shells" and "Ground Level", query
https://physics.nist.gov/cgi-bin/ASD/ie.pl?spectra=H-Kr&units=1&format=3&order=0&at_num_out=on&sp_name_out=on&ion_charge_out=on&shells_out=on&conf_out=on&level_out=on&e_out=0
accessed 2026-12-19. Only the multiplicity digit of the ground level and the
ground-shell string are kept, per Z, as cited comparison values. Integers only.
"""
from __future__ import annotations
import json
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)

HERE = Path(__file__).resolve().parent

# NIST ASD: Z -> (symbol, Ground Shells, Ground Level)
NIST = {
    1: ("H", "1s", "2S<1/2>"), 2: ("He", "1s2", "1S0"), 3: ("Li", "1s2.2s", "2S<1/2>"),
    4: ("Be", "1s2.2s2", "1S0"), 5: ("B", "1s2.2s2.2p", "2P*<1/2>"), 6: ("C", "1s2.2s2.2p2", "3P0"),
    7: ("N", "1s2.2s2.2p3", "4S*<3/2>"), 8: ("O", "1s2.2s2.2p4", "3P<2>"), 9: ("F", "1s2.2s2.2p5", "2P*<3/2>"),
    10: ("Ne", "1s2.2s2.2p6", "1S0"), 11: ("Na", "[Ne].3s", "2S<1/2>"), 12: ("Mg", "[Ne].3s2", "1S0"),
    13: ("Al", "[Ne].3s2.3p", "2P*<1/2>"), 14: ("Si", "[Ne].3s2.3p2", "3P0"), 15: ("P", "[Ne].3s2.3p3", "4S*<3/2>"),
    16: ("S", "[Ne].3s2.3p4", "3P<2>"), 17: ("Cl", "[Ne].3s2.3p5", "2P*<3/2>"), 18: ("Ar", "[Ne].3s2.3p6", "1S0"),
    19: ("K", "[Ar].4s", "2S<1/2>"), 20: ("Ca", "[Ar].4s2", "1S0"), 21: ("Sc", "[Ar].3d.4s2", "2D<3/2>"),
    22: ("Ti", "[Ar].3d2.4s2", "3F<2>"), 23: ("V", "[Ar].3d3.4s2", "4F<3/2>"), 24: ("Cr", "[Ar].3d5.4s", "7S<3>"),
    25: ("Mn", "[Ar].3d5.4s2", "6S<5/2>"), 26: ("Fe", "[Ar].3d6.4s2", "5D<4>"), 27: ("Co", "[Ar].3d7.4s2", "4F<9/2>"),
    28: ("Ni", "[Ar].3d8.4s2", "3F<4>"), 29: ("Cu", "[Ar].3d10.4s", "2S<1/2>"), 30: ("Zn", "[Ar].3d10.4s2", "1S0"),
    31: ("Ga", "[Ar].3d10.4s2.4p", "2P*<1/2>"), 32: ("Ge", "[Ar].3d10.4s2.4p2", "3P0"),
    33: ("As", "[Ar].3d10.4s2.4p3", "4S*<3/2>"), 34: ("Se", "[Ar].3d10.4s2.4p4", "3P<2>"),
    35: ("Br", "[Ar].3d10.4s2.4p5", "2P*<3/2>"), 36: ("Kr", "[Ar].3d10.4s2.4p6", "1S0"),
}
MADELUNG = ["1s", "2s", "2p", "3s", "3p", "4s", "3d", "4p"]
CAP = {"s": 2, "p": 6, "d": 10}
CORE = {"[Ne]": "1s2.2s2.2p6", "[Ar]": "1s2.2s2.2p6.3s2.3p6"}


def occ(shells: str) -> dict[str, int]:
    for k, v in CORE.items():
        shells = shells.replace(k, v)
    out = {}
    for t in shells.split("."):
        n = 1 if len(t) == 2 else int(t[2:])
        out[t[:2]] = n
    return out


def predict(z: int) -> tuple[dict[str, int], int]:
    left, cfg, mult = z, {}, 1
    for sub in MADELUNG:
        k = min(left, CAP[sub[1]])
        if k:
            cfg[sub] = k
        left -= k
        if 0 < k < CAP[sub[1]]:
            mult = min(k, CAP[sub[1]] - k) + 1  # unpaired first (Hund 1)
    return cfg, mult


rows, n_mult, n_cfg = [], 0, 0
for z, (sym, shells, level) in NIST.items():
    cfg, m = predict(z)
    m_nist = int(level[0])
    ok_m, ok_c = m == m_nist, cfg == occ(shells)
    n_mult += ok_m
    n_cfg += ok_c
    rows.append(dict(Z=z, symbol=sym, predicted_config=".".join(f"{s}{n}" for s, n in cfg.items()),
                     nist_shells=shells, predicted_2S1=m, nist_2S1=m_nist, nist_level=level,
                     mult_match=ok_m, config_match=ok_c))
out = dict(bean="qou-zf2b", preregistration="computations/benchmarks/PREREGISTRATION_ground_multiplicity_zf2b.md",
           route="M+H1 (Madelung Selected input; cost separation and Hund 1 Conditional)",
           multiplicity_matches=f"{n_mult}/36", config_matches=f"{n_cfg}/36",
           multiplicity_misses=[r["symbol"] for r in rows if not r["mult_match"]],
           config_misses=[r["symbol"] for r in rows if not r["config_match"]],
           L_and_J="no route (Hund 2 and 3 not in corpus); not counted", rows=rows)
(HERE / "ground-multiplicity-zf2b.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "independent",
    reason="reads no value of q0: Madelung fill order and Hund counting on integers"), script_path=__file__, engine=None, q0_anchor=False), indent=2) + "\n")
print({k: v for k, v in out.items() if k != "rows"})
