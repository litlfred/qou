#!/usr/bin/env python3
"""Normalised α formation with the production arm's own level energies (bean qou-o6v0).

Rule and predictions: PREREGISTRATION-levels.md (committed first). The needed S enter the comparison
only; nothing is fitted.
"""
from __future__ import annotations

import json
import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "50")
_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
for _p in ("tools/qou-substrate/python", "computations", "computations/substrate",
           "computations/nuclear", "computations/probes"):
    sys.path.insert(0, str(_ROOT / _p))
sys.path.insert(0, str(_HERE))

import mpmath as mp  # noqa: E402
from alpha_formation_budget_probe import brackets, singlet  # noqa: E402
from bcs_alpha_preformation_probe import solve_bcs_fermi_pair_amplitude, twice_nilsson_centroid  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
from simplicial_regime_topological_splice_probe import CHAMBER_ORDERED_SUBSHELLS_30  # noqa: E402
from tetrahedral_3d_simplicial_binding import compute_k2_slot1_invariants  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

DPS = 50
# Needed S, flat interior and nuclear Q (docs/audits/2026-12-23-alpha-barrier-radius.md).
NEEDED = {"210Po": (84, 126, "0.0091"), "212Po": (84, 128, "0.118"), "214Po": (84, 130, "0.172"),
          "222Rn": (86, 136, "0.235"), "226Ra": (88, 138, "0.217"), "238U": (92, 146, "0.280")}
SHELLS = (5, 6)


def rat(x) -> mp.mpf:
    return mp.mpf(int(x.p)) / int(x.q)


def arm_scale() -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    """ħω unit (MeV), spin-orbit C, orbit-orbit D and the tetrahedral pair weight (MeV) of the arm."""
    q = q_at(DPS)
    h = q - 1 / q

    def qn(m: int) -> mp.mpf:
        return (q**m - q**-m) / h

    hbar_c = codata("Planck constant").value * codata("speed of light in vacuum").value / (
        2 * mp.pi * codata("elementary charge").value) * mp.mpf(10) ** 9
    r0 = mp.cbrt(3 / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2 * hbar_c / mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    m_p, _ = proton_neutron_mass_mev()
    hw = mp.mpf(5) / 4 * hbar_c**2 / (m_p * r0**2) * mp.cbrt(mp.mpf(3) / 2)
    rho = mp.sqrt(qn(2) * qn(3) / qn(4))
    c_so, d_ll = rho * (q - 1) / 2, (q - 1) / (4 * q**2)
    w_tet = (mp.mpf(str(M_E_MEV)) * (1 + q) / (1 - 1 / q) ** 3
             * compute_k2_slot1_invariants(q, work_dps=DPS)["b1_k2_markov"] * rho**2)
    return hw, c_so, d_ll, w_tet


def main() -> int:
    with mp.workdps(DPS):
        hw, c_so, d_ll, w_tet = arm_scale()
        subs = CHAMBER_ORDERED_SUBSHELLS_30
        unit = [twice_nilsson_centroid(mp.mpf(1), c_so, d_ll, s) / 2 for s in subs]
        pairs = [(l + 1) if up else l for _, l, up in subs]
        br = {s: {l: rat(v) for l, v in brackets(s).items()} for s in SHELLS}
        weight = {s: sum(br[s].values()) for s in SHELLS}

        def share(a: int, b: int) -> mp.mpf:
            return mp.mpf(a + b + 1) / ((a + 1) * (b + 1))

        def normalised(count: int, mass: int, gap: mp.mpf) -> tuple[dict[int, mp.mpf], dict[str, str]]:
            """F_s²/P_s per shell, and the occupations v_j² near the Fermi level."""
            lev = [(e * hw / mp.cbrt(mass), om) for e, om in zip(unit, pairs)]
            mu, _, _ = solve_bcs_fermi_pair_amplitude(lev, count, gap)
            amp, occ = dict.fromkeys(SHELLS, mp.mpf(0)), {}
            for (n, l, up), (e, om) in zip(subs, lev):
                uv = gap / (2 * mp.sqrt((e - mu) ** 2 + gap**2))
                if uv > mp.mpf("0.05"):
                    occ[f"N{n} l{l} {'+' if up else '-'}"] = mp.nstr(
                        (1 - (e - mu) / mp.sqrt((e - mu) ** 2 + gap**2)) / 2, 5)
                if n in amp:
                    j2 = 2 * l + (1 if up else -1)
                    sing = mp.mpf(j2 + 1) / (2 * (2 * l + 1))
                    amp[n] += mp.sqrt(om * sing * br[n][l]) * uv
            return {s: amp[s] ** 2 / weight[s] for s in SHELLS}, occ

        def formation(z: int, n: int, scale: mp.mpf) -> tuple[mp.mpf, dict]:
            gap = scale * mp.mpf(3) / 2 * w_tet / mp.sqrt(z + n)
            p, occ_p = normalised(z, z + n, gap)
            m, occ_n = normalised(n, z + n, gap)
            s = mp.fsum(share(2 * a, 2 * b) * p[a] * m[b] for a in SHELLS for b in SHELLS)
            return s, {"gap_MeV": mp.nstr(gap, 8), "proton_v2": occ_p, "neutron_v2": occ_n}

        assert singlet(5, mp.mpf(9) / 2) == mp.mpf(10) / 22
        rows, size = {}, {}
        for k, (z, n, need) in NEEDED.items():
            s, info = formation(z, n, mp.mpf(1))
            size[k] = s
            rows[k] = {"S": mp.nstr(s, 10), "needed": need, "dex": mp.nstr(mp.log10(s / mp.mpf(need)), 5), **info}
            for label, scale in (("half_gap", mp.mpf(1) / 2), ("double_gap", mp.mpf(2))):
                alt = formation(z, n, scale)[0]
                rows[k][label] = {"S": mp.nstr(alt, 8), "dex": mp.nstr(mp.log10(alt / mp.mpf(need)), 5)}
        p, m = (normalised(c, 212, mp.mpf(3) / 2 * w_tet / mp.sqrt(212))[0] for c in (84, 128))
        part_56 = share(10, 12) * p[5] * m[6]
        dex = {k: mp.log10(size[k] / mp.mpf(v[2])) for k, v in NEEDED.items()}
        ratio = size["212Po"] / size["210Po"]
        checks = {"E1_210Po_down_by_0.3_dex": mp.log10(size["210Po"] / mp.mpf("0.070")) < mp.mpf("-0.3"),
                  "E2_212_214_within_0.5_dex": max(abs(dex["212Po"]), abs(dex["214Po"])) < mp.mpf("0.5"),
                  "E3_ratio_between_3_and_30": 3 < ratio < 30,
                  "E4_all_within_1_dex": max(abs(v) for v in dex.values()) < 1}
        # Exploratory, not preregistered: does any single gap size give both 210Po and 212Po?
        scan = {}
        for k in (1, 2, 3, 4, 6, 8, 12, 16):
            a, b = (formation(*NEEDED[x][:2], mp.mpf(k) / 2)[0] for x in ("210Po", "212Po"))
            scan[f"{k}/2"] = {"S_210": mp.nstr(a, 6), "S_212": mp.nstr(b, 6), "ratio": mp.nstr(b / a, 6)}
        ceiling = share(10, 12)
        out = {"id": "alpha-formation-arm-levels", "bean": "qou-o6v0", "prereg": "PREREGISTRATION-levels.md",
               "hbar_omega_unit_MeV": mp.nstr(hw, 10), "C": mp.nstr(c_so, 10), "D": mp.nstr(d_ll, 10),
               "part_p5_n6_212Po": mp.nstr(part_56, 10),
               "ratio_212_210": mp.nstr(ratio, 8), "rows": rows,
               "exploratory_gap_scan": scan, "uncorrelated_pair_ceiling_212Po": mp.nstr(ceiling, 10),
               "checks": {k: bool(v) for k, v in checks.items()}}
        (_HERE / "arm-levels.witness.json").write_text(
            json.dumps(q0_stamped(out, "proton"), indent=1, default=_mpf_strict_json_default) + "\n", encoding="utf-8")
        print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
        return 0

if __name__ == "__main__":
    raise SystemExit(main())
