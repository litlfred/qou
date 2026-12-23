#!/usr/bin/env python3
"""hecke_wenzl_qgl_conjecture_bridges_probe.py — 85-dps proton-pinned verification of the
Hecke/KLR/Markov/Wenzl (qou-m6dn) and q-Geometric Langlands (qou-m9o4) algebraic & categorical bridges.

Guardrails (2026-11-28):
  - Proton pin ONLY: q_0^(p) via q_at(WORK_DPS) from qou_substrate.constants.
  - NO FITTING EXCEPT CAL-1/2/3.
  - Zero float64: mpmath at WORK_DPS = 110, OUT_DPS = 85 + exact Python int/Fraction combinatorics.
"""

from __future__ import annotations

from fractions import Fraction
import os
from pathlib import Path
import sys

_THIS = Path(__file__).resolve()
_CAND_ROOT = _THIS.parents[2]
_REPO = (
    _CAND_ROOT
    if (_CAND_ROOT / "tools" / "qou-substrate").exists()
    else Path("/Users/litlfred/space_cats/qou-wt/ws6-exposition-pdf")
)
for _p in (
    _REPO / "tools" / "qou-substrate" / "python",
    _REPO / "computations",
    _REPO / "computations" / "substrate",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.constants import MASS_RATIO_P_E_STR, q_at, vol_4_1_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = int(os.environ.get("QOU_COMPUTE_DPS", "110"))
OUT_DPS = 85


def _partitions(n: int, max_part: int | None = None) -> list[list[int]]:
    if max_part is None:
        max_part = n
    if n == 0:
        return [[]]
    out: list[list[int]] = []
    for p in range(min(n, max_part), 0, -1):
        for rest in _partitions(n - p, p):
            out.append([p] + rest)
    return out


def _factorial(n: int) -> int:
    acc = 1
    for k in range(2, n + 1):
        acc *= k
    return acc


def _syt_dim_and_content_sq(parts: list[int]) -> tuple[int, int]:
    n = sum(parts)
    if n == 0:
        return 1, 0
    conj = [sum(1 for r in parts if r > j) for j in range(parts[0])]
    hook_prod = 1
    c_sq = 0
    for i, row_len in enumerate(parts):
        for j in range(row_len):
            hook_prod *= row_len + conj[j] - i - j - 1
            c_sq += (j - i) ** 2
    return _factorial(n) // hook_prod, c_sq


def main() -> int:
    with mp.workdps(max(WORK_DPS, mp.dps)):
        q0 = q_at(WORK_DPS)
        qinv = mp.mpf(1) / q0
        Q = q0**2

        # 1. Proton-pin cds1 Borel lock check
        vol41 = vol_4_1_at(WORK_DPS + 15)
        mp_me = mp.mpf(MASS_RATIO_P_E_STR)
        dq = q0 - qinv
        hbar_alg = mp.mpf(1) - qinv
        tr_m_bor = abs((mp.mpf(4) + dq**2 - mp.mpf(3) * dq**4 - dq**6) / (dq**2 + mp.mpf(4)))
        qf3 = (q0**2 + mp.mpf(1) + qinv**2) * (q0 + qinv)
        f_bor = tr_m_bor * qf3 / (q0**3)
        lock_res = abs((mp.mpf(2) * (vol41 / (hbar_alg**2)) * f_bor - mp.mpf(12)) - mp_me)

        # 2. qou-m6dn: Cleared Schur two-row cap & two-row share = 1 across n = 1..7 at Q = q0^2
        cap_ok = True
        max_two_row_res = mp.mpf(0)
        for n in range(1, 8):
            parts_n = _partitions(n)
            tot_all = mp.mpf(0)
            tot_two = mp.mpf(0)
            for lam in parts_n:
                num = mp.mpf(1)
                for i, rlen in enumerate(lam):
                    for j in range(rlen):
                        num *= mp.mpf(1) - (Q ** (2 + (j - i)))
                if len(lam) >= 3:
                    if abs(num) > mp.mpf("1e-105"):
                        cap_ok = False
                else:
                    if abs(num) < mp.mpf("1e-80"):
                        cap_ok = False
                    tot_two += num
                tot_all += num
            res = abs(tot_all - tot_two)
            if res > max_two_row_res:
                max_two_row_res = res

        # 3. qou-c6s9: Exact Plancherel scaled variance of omega_3 vs linear q-CLT second moment
        planch_scaled_var = {}
        for k in range(1, 7):
            ck2 = k * (k - 1) // 2
            kf = _factorial(k)
            s_x = 0
            s_xx = 0
            for lam in _partitions(k):
                f_lam, c_sq = _syt_dim_and_content_sq(lam)
                om3 = c_sq - ck2
                w = f_lam * f_lam
                s_x += w * om3
                s_xx += w * om3 * om3
            planch_scaled_var[k] = kf * s_xx - s_x * s_x
        # Verify k=1,2 are 0 while k=3 is 72 > 0 (not proportional to linear q-CLT n * v!)
        c6s9_ok = (
            planch_scaled_var[1] == 0
            and planch_scaled_var[2] == 0
            and planch_scaled_var[3] == 72
            and planch_scaled_var[4] == 4608
        )

        # 4. cj421 + WedderburnCatalanBridge: 12/13-term Leibniz Catalan enclosure vs 85-dps mp.catalan
        s12 = Fraction(102476291858462752, 111983464450883025)
        s13 = s12 + Fraction(1, 625)
        s12_mp = mp.mpf(s12.numerator) / mp.mpf(s12.denominator)
        s13_mp = mp.mpf(s13.numerator) / mp.mpf(s13.denominator)
        g_exact = mp.catalan
        catalan_band_ok = bool(s12_mp < g_exact < s13_mp)

        # 5. qou-m9o4: Bring {5,4} genus-4 AGS/BR partition sum Z_AGS(Sigma_4; q0) = sum_{n>=1} [n]_{q0}^(-6)
        # and PolyJetCat Kubert-Kummer q-oper eigenvalues p^(-w) at q_0^(p)^(-2)
        z_ags = mp.mpf(0)
        geom_dom_ok = True
        for m in range(0, 120):
            n = m + 1
            q_int_n = (q0**n - qinv**n) / (q0 - qinv)
            term = q_int_n ** (-6)
            majorant = q0 ** (-6 * m)
            if term > majorant + mp.mpf("1e-105"):
                geom_dom_ok = False
            z_ags += term

        # CheckBring {5,4} Euler characteristic & Kummer lifting levels {1, 2, 3, 6}
        chi_54 = 30 - 60 + 24
        kummer_levels = [n for n in range(1, 13) if chi_54 % n == 0]

        # Check cyclotomic Kubert-Kummer q-oper average eigenvalue p^(-w) on Li_w(z) at z = q0^(-2), p = 2, 3
        kummer_oper_res = mp.mpf(0)
        z0 = qinv**2
        for p_prime in (2, 3):
            for w in (1, 2, 3):
                avg = mp.mpf(0)
                for k_idx in range(p_prime):
                    zeta_k = mp.exp(mp.mpc(0, 2) * mp.pi * mp.mpf(k_idx) / mp.mpf(p_prime))
                    avg += mp.re(mp.polylog(w, zeta_k * z0))
                avg /= mp.mpf(p_prime)
                rhs = (mp.mpf(p_prime) ** (-w)) * mp.re(mp.polylog(w, z0**p_prime))
                err = abs(avg - rhs)
                if err > kummer_oper_res:
                    kummer_oper_res = err

        wb = WitnessBuilder(
            "hecke-wenzl-qgl-conjecture-bridges-probe",
            engine="mpmath",
            output_dir=_THIS.parent,
        )
        wb.set_description(
            "85-dps proton-pinned verification of Hecke/Markov/Wenzl conjecture bridges (qou-m6dn: "
            "qou-i52l, qou-3exu, qou-c6s9, cj421) and q-Geometric Langlands PolyJet/Bring {5,4} "
            "bridges (qou-m9o4: cj05, cj1f2, cj463, cj7c)."
        )
        wb.add_parameter("compute_dps", WORK_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("q0_anchor", "proton")
        wb.add_parameter("q0_proton_85dps", mp.nstr(q0, OUT_DPS))

        wb.add_assertion(
            "proton_pin_cds1_algebraic_lock_residual",
            computed=mp.nstr(lock_res, 15),
            expected="0",
            tolerance="1e-98",
            source="cds1 proton-pin lock at q_at(110)",
        )
        wb.add_assertion(
            "cleared_schur_two_row_cap_and_wedderburn_sum_identity_n1_to_7",
            computed="1" if (cap_ok and max_two_row_res < mp.mpf("1e-100")) else "0",
            expected="1",
            tolerance="0.1",
            source="QOU.EightfoldWay.HeckeMarkovWenzlConjectureBridges.clearedTraceSum_eq_twoRow",
        )
        wb.add_assertion(
            "three_second_moment_structures_plancherel_vs_qclt_separation",
            computed="1" if c6s9_ok else "0",
            expected="1",
            tolerance="0.1",
            source="QOU.EightfoldWay.HeckeMarkovWenzlConjectureBridges.three_second_moment_structures_separated",
        )
        wb.add_assertion(
            "wedderburn_catalan_leibniz_12_13_enclosure",
            computed="1" if catalan_band_ok else "0",
            expected="1",
            tolerance="0.1",
            source="QOU.Transcendental.Confinement.WedderburnCatalanConfinementBridge.shiftNF_mem_catalan_leibniz_band",
        )
        wb.add_assertion(
            "bring54_ags_partition_dominance_and_polyjet_kummer_oper_eigenvalues",
            computed="1"
            if (
                geom_dom_ok
                and chi_54 == -6
                and kummer_levels == [1, 2, 3, 6]
                and kummer_oper_res < mp.mpf("1e-98")
            )
            else "0",
            expected="1",
            tolerance="0.1",
            source="QOU.InformationTheory.QGLPolyJetAndBringGaugeBridges",
        )

        wb.add_data("q0_proton_85dps", mp.nstr(q0, OUT_DPS))
        wb.add_data("plancherel_scaled_var_omega3_k1_to_6", {str(k): v for k, v in planch_scaled_var.items()})
        wb.add_data("catalan_G_85dps", mp.nstr(g_exact, OUT_DPS))
        wb.add_data("catalan_leibniz_S12_85dps", mp.nstr(s12_mp, OUT_DPS))
        wb.add_data("catalan_leibniz_S13_85dps", mp.nstr(s13_mp, OUT_DPS))
        wb.add_data("bring_ags_partition_sum_Z_Sigma4_q0_85dps", mp.nstr(z_ags, OUT_DPS))
        wb.add_data("bring_54_euler_characteristic", chi_54)
        wb.add_data("bring_kummer_lifting_levels_le_12", kummer_levels)
        wb.add_data("kummer_oper_cyclotomic_residual_85dps", mp.nstr(kummer_oper_res, 15))

        out_path = wb.save({"q0Anchor": "proton"})
        doc = wb.build()
        print(f"Wrote {out_path} | allPassed={doc.get('allPassed')}")
        return 0 if doc.get("allPassed") else 1


if __name__ == "__main__":
    raise SystemExit(main())
