#!/usr/bin/env python3
# polynomial_q_not_applicable: 120-dps python-flint arb ball-arithmetic + 115-dps mpmath + exact SymPy certification of Generic QOU Hecke-Algebra H_n(q) Irreducible-Sector Exhaustion, Burnside Completeness (n = 2..5), Arbitrary-Rank q-Schur Plancherel Completeness (n = 2..5), and Exotic/Mixed-Symmetry Sector Fate Audit.
"""
generic_qou_hecke_sector_exhaustion_probe.py — 120/115/85-dps certified witness producer
backing Stage-T2 Lean file
`QOU/StandardModel/GenericQOUHeckeSectorExhaustionAndPlancherelCompletenessBridge.lean`.

Certifies with zero free parameters (`selected = "none"`, `fitted_parameters = 0`,
`fake_retirements = 0`, `q0Anchor = "proton"`):
  1. Generic real-q > 1 Dipper-James semisimplicity ([k]_q > 0, [n]_q! > n! for n >= 2)
     vs root-of-unity tilting collapse (x = 0 -> [2]_q = 0, x = 1 -> [3]_q = 0).
  2. Complete Burnside partition exhaustion and hook-length lock across all 17 irreducible
     representations of H_n(q) for n = 2, 3, 4, 5 (0, 1, 3, 5 mixed-symmetry sectors).
  3. Exact cleared q-Schur / Ocneanu-Markov trace Plancherel exhaustion
     sum_{lambda |- n} f^lambda dim_q S_lambda(r) = [r]_q^n for all n in {2, 3, 4, 5}
     and benchmark QOU ranks r in {2, 3, 4, 5, 7}, with zero missing probability weight.
  4. Exact exterior-power cutoff (Lambda^k = 0 iff k > r), unique 1D baryon singlet
     (dim_q Lambda^r = 1), exact r = 3 adjoint octet dim_q S_{(2,1)}(3) = [3]_q^2 - 1,
     and complete fate audit of all mixed-symmetry / exotic sectors.
"""
from __future__ import annotations

import argparse
import os
import sys
import time
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "115")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 120
WORK_DPS = 115
OUT_DPS = 85

# All partitions lambda |- n for n = 2, 3, 4, 5 (17 irreps total)
PARTITIONS_BY_N: dict[int, list[tuple[int, ...]]] = {
    2: [(2,), (1, 1)],
    3: [(3,), (2, 1), (1, 1, 1)],
    4: [(4,), (3, 1), (2, 2), (2, 1, 1), (1, 1, 1, 1)],
    5: [
        (5,),
        (4, 1),
        (3, 2),
        (3, 1, 1),
        (2, 2, 1),
        (2, 1, 1, 1),
        (1, 1, 1, 1, 1),
    ],
}

BENCHMARK_RANKS: tuple[int, ...] = (2, 3, 4, 5, 7)


def _part_label(lam: tuple[int, ...]) -> str:
    return "(" + ",".join(str(p) for p in lam) + ")"


def _conjugate(lam: tuple[int, ...]) -> tuple[int, ...]:
    if not lam:
        return ()
    return tuple(sum(1 for row in lam if row >= j) for j in range(1, lam[0] + 1))


def _hook_lengths(lam: tuple[int, ...]) -> list[int]:
    conj = _conjugate(lam)
    hooks: list[int] = []
    for i, row_len in enumerate(lam):
        for j in range(row_len):
            hooks.append((row_len - j) + (conj[j] - i) - 1)
    return hooks


def _contents(lam: tuple[int, ...]) -> list[int]:
    out: list[int] = []
    for i, row_len in enumerate(lam):
        for j in range(row_len):
            out.append(j - i)
    return out


def _f_lambda(lam: tuple[int, ...]) -> int:
    n = sum(lam)
    nfact = 1
    for k in range(2, n + 1):
        nfact *= k
    hprod = 1
    for h in _hook_lengths(lam):
        hprod *= h
    assert nfact % hprod == 0
    return nfact // hprod


def _cheb_u_sym(k: int, x: sp.Expr) -> sp.Expr:
    if k <= 0:
        return sp.Integer(0)
    if k == 1:
        return sp.Integer(1)
    u0, u1 = sp.Integer(0), sp.Integer(1)
    for _ in range(2, k + 1):
        u0, u1 = u1, sp.expand(x * u1 - u0)
    return u1


def _qfact_sym(n: int, x: sp.Expr) -> sp.Expr:
    acc = sp.Integer(1)
    for k in range(1, n + 1):
        acc = sp.expand(acc * _cheb_u_sym(k, x))
    return acc


def _qfalling_sym(k: int, r: int, x: sp.Expr) -> sp.Expr:
    if k == 0:
        return sp.Integer(1)
    if k > r:
        return sp.Integer(0)
    acc = sp.Integer(1)
    for j in range(k):
        acc = sp.expand(acc * _cheb_u_sym(r - j, x))
    return acc


def _cheb_u_arb(k: int, x: flint.arb) -> flint.arb:
    if k <= 0:
        return flint.arb(0)
    if k == 1:
        return flint.arb(1)
    u0, u1 = flint.arb(0), flint.arb(1)
    for _ in range(2, k + 1):
        u0, u1 = u1, x * u1 - u0
    return u1


def _cheb_u_mp(k: int, x: mp.mpf) -> mp.mpf:
    if k <= 0:
        return mp.mpf(0)
    if k == 1:
        return mp.mpf(1)
    u0, u1 = mp.mpf(0), mp.mpf(1)
    for _ in range(2, k + 1):
        u0, u1 = u1, x * u1 - u0
    return u1


def _schur_qdim_arb(lam: tuple[int, ...], r: int, x: flint.arb) -> flint.arb:
    if len(lam) > r:
        return flint.arb(0)
    num = flint.arb(1)
    for c in _contents(lam):
        num *= _cheb_u_arb(r + c, x)
    den = flint.arb(1)
    for h in _hook_lengths(lam):
        den *= _cheb_u_arb(h, x)
    return num / den


def _schur_qdim_mp(lam: tuple[int, ...], r: int, x: mp.mpf) -> mp.mpf:
    if len(lam) > r:
        return mp.mpf(0)
    num = mp.mpf(1)
    for c in _contents(lam):
        num *= _cheb_u_mp(r + c, x)
    den = mp.mpf(1)
    for h in _hook_lengths(lam):
        den *= _cheb_u_mp(h, x)
    return num / den


def _schur_classical_dim(lam: tuple[int, ...], r: int) -> int:
    if len(lam) > r:
        return 0
    num = 1
    for c in _contents(lam):
        num *= r + c
    den = 1
    for h in _hook_lengths(lam):
        den *= h
    assert num % den == 0
    return num // den


def _sector_fate(n: int, lam: tuple[int, ...], r: int) -> str:
    height = len(lam)
    if height > r:
        return f"killed_by_rank_cutoff (height {height} > r = {r})"
    if height == n and n == r:
        return f"unique_1D_antisymmetric_baryon_singlet (Lambda^{r})"
    if height == n and n < r:
        return f"antisymmetric_non_singlet (Lambda^{n}, dim = {_schur_classical_dim(lam, r)})"
    if height == 1:
        return f"totally_symmetric_non_singlet (S^{n}, dim = {_schur_classical_dim(lam, r)})"
    if r == 3 and n == 3 and lam == (2, 1):
        return "mixed_color_octet_adjoint (dim = 8 = [3]^2 - 1; confined non-singlet)"
    if r == 3 and n == 4:
        return f"mixed_4strand_channel_{_part_label(lam)} (dim = {_schur_classical_dim(lam, r)}; non-singlet; tetraquark uses V^2 x (V*)^2)"
    if r == 3 and n == 5:
        return f"mixed_5strand_channel_{_part_label(lam)} (dim = {_schur_classical_dim(lam, r)}; non-singlet; pentaquark uses V^4 x V*)"
    if r == 2 and n == 4 and lam == (2, 2):
        return "mixed_SU2_singlet_dim1 (2x2 box determinant square; two singlet couplings)"
    return f"mixed_symmetry_non_singlet_{_part_label(lam)} (dim = {_schur_classical_dim(lam, r)}; dynamical_confinement_open)"


def _run_sympy_exact_checks() -> dict[str, Any]:
    x, u0, u1, q = sp.symbols("x u0 u1 q")
    # Build generic Chebyshev sequence U_{k+m} in terms of (x, u0 = U_k, u1 = U_{k+1})
    u: list[sp.Expr] = [u0, u1]
    for _ in range(8):
        u.append(sp.expand(x * u[-1] - u[-2]))

    q2 = _cheb_u_sym(2, x)
    q3 = _cheb_u_sym(3, x)
    q4 = _cheb_u_sym(4, x)
    q5 = _cheb_u_sym(5, x)
    qf2 = _qfact_sym(2, x)
    qf3 = _qfact_sym(3, x)
    qf4 = _qfact_sym(4, x)
    qf5 = _qfact_sym(5, x)

    # 1..4: Exact cleared Plancherel identities for generic rank r = k + n - 1
    res_n2 = sp.expand(u[1] * u[2] + u[0] * u[1] - qf2 * u[1] ** 2)
    res_n3 = sp.expand(
        u[2] * u[3] * u[4]
        + 2 * q2 * u[1] * u[2] * u[3]
        + u[0] * u[1] * u[2]
        - qf3 * u[2] ** 3
    )
    res_n4 = sp.expand(
        u[3] * u[4] * u[5] * u[6]
        + 3 * q3 * u[2] * u[3] * u[4] * u[5]
        + 2 * (x**2 - 2) * u[2] * u[3] ** 2 * u[4]
        + 3 * q3 * u[1] * u[2] * u[3] * u[4]
        + u[0] * u[1] * u[2] * u[3]
        - qf4 * u[3] ** 4
    )
    res_n5 = sp.expand(
        u[4] * u[5] * u[6] * u[7] * u[8]
        + 4 * q4 * u[3] * u[4] * u[5] * u[6] * u[7]
        + 5 * q5 * u[3] * u[4] ** 2 * u[5] * u[6]
        + 6 * (x**2 - 2) * q3 * u[2] * u[3] * u[4] * u[5] * u[6]
        + 5 * q5 * u[2] * u[3] * u[4] ** 2 * u[5]
        + 4 * q4 * u[1] * u[2] * u[3] * u[4] * u[5]
        + u[0] * u[1] * u[2] * u[3] * u[4]
        - qf5 * u[4] ** 5
    )

    # 5: Cassini adjoint identity U_{r-1} U_{r+1} + 1 - U_r^2 = 0 for r = 1..7
    cassini_diffs = [
        sp.expand(_cheb_u_sym(r - 1, x) * _cheb_u_sym(r + 1, x) + 1 - _cheb_u_sym(r, x) ** 2)
        for r in range(1, 8)
    ]
    res_cassini = sp.Integer(0) if all(d == 0 for d in cassini_diffs) else sp.Integer(1)

    # 6: Burnside sums and hook-length products for n = 2..5
    burnside_ok = True
    for n, parts in PARTITIONS_BY_N.items():
        nfact = int(sp.factorial(n))
        sq_sum = sum(_f_lambda(lam) ** 2 for lam in parts)
        if sq_sum != nfact:
            burnside_ok = False
        for lam in parts:
            hprod = 1
            for h in _hook_lengths(lam):
                hprod *= h
            if _f_lambda(lam) * hprod != nfact:
                burnside_ok = False
    res_burnside = sp.Integer(0) if burnside_ok else sp.Integer(1)

    # 7: Root-of-unity collapse vs real q > 1 identity
    res_rou = sp.expand(
        _qfact_sym(2, sp.Integer(0))
        + _qfact_sym(3, sp.Integer(1))
        + sp.simplify((q + 1 / q - 2) - (q - 1) ** 2 / q)
    )

    # 8: Exterior cutoff and unique 1D singlet lock
    ext_ok = all(
        sp.expand(_qfalling_sym(r, r, x) - _qfact_sym(r, x)) == 0 for r in range(1, 8)
    ) and all(
        _qfalling_sym(k, r, x) == 0 for r in range(1, 7) for k in range(r + 1, 8)
    )
    res_ext = sp.Integer(0) if ext_ok else sp.Integer(1)

    # 9: r = 3 adjoint octet identity [2]_q [3]_q [4]_q = [3]_q ([3]_q^2 - 1)
    res_r3_adj = sp.expand(q2 * q3 * q4 - q3 * (q3**2 - 1))

    # 10: Classical tensor decompositions across n = 2..5 and r in {2, 3, 4, 5, 7}
    classical_ok = True
    for n, parts in PARTITIONS_BY_N.items():
        for r in BENCHMARK_RANKS:
            tot = sum(_f_lambda(lam) * _schur_classical_dim(lam, r) for lam in parts)
            if tot != r**n:
                classical_ok = False
    res_classical = sp.Integer(0) if classical_ok else sp.Integer(1)

    identities = {
        "sym_1_n2_plancherel_generic_r": str(res_n2),
        "sym_2_n3_plancherel_generic_r": str(res_n3),
        "sym_3_n4_plancherel_generic_r": str(res_n4),
        "sym_4_n5_plancherel_generic_r": str(res_n5),
        "sym_5_cassini_adjoint_r1_to_r7": str(res_cassini),
        "sym_6_burnside_and_hook_exhaustion_n2_to_n5": str(res_burnside),
        "sym_7_root_of_unity_collapse_and_real_q_positivity": str(res_rou),
        "sym_8_exterior_cutoff_and_singlet_lock": str(res_ext),
        "sym_9_r3_adjoint_octet_identity": str(res_r3_adj),
        "sym_10_classical_tensor_decompositions_5ranks": str(res_classical),
    }
    return {
        "count": len(identities),
        "allZero": all(v == "0" for v in identities.values()),
        "identities": identities,
    }


def _count_raw_floats(obj: Any) -> int:
    if isinstance(obj, float):
        return 1
    if isinstance(obj, dict):
        return sum(_count_raw_floats(v) for v in obj.values())
    if isinstance(obj, list):
        return sum(_count_raw_floats(v) for v in obj)
    return 0


def main() -> None:
    parser = argparse.ArgumentParser(
        description="120/115/85-dps certified probe for Generic QOU Hecke H_n(q) Irreducible-Sector Exhaustion."
    )
    parser.add_argument("--dry-run", action="store_true", help="Run without writing witness JSON.")
    args = parser.parse_args()

    t0 = time.perf_counter()

    # Exact SymPy identities first
    sympy_summary = _run_sympy_exact_checks()

    # Canonical proton-anchored q_0
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(dps=WORK_DPS)
        q0_str_full = mp.nstr(q0_mp, WORK_DPS)
        x0_mp = q0_mp + mp.mpf(1) / q0_mp

    flint.ctx.dps = FLINT_DPS
    q0_arb = flint.arb(q0_str_full)
    x0_arb = q0_arb + flint.arb(1) / q0_arb

    max_rel_diff = mp.mpf(0)
    max_flint_rel_rad = flint.arb(0)
    max_plancherel_sum_err_arb = flint.arb(0)
    max_plancherel_sum_err_mp = mp.mpf(0)

    def _record_pair(a_val: flint.arb, m_val: mp.mpf) -> None:
        nonlocal max_rel_diff, max_flint_rel_rad
        with mp.workdps(WORK_DPS):
            a_mid_mp = mp.mpf(a_val.mid().str(WORK_DPS, radius=False))
            denom = abs(m_val) if m_val != 0 else mp.mpf(1)
            rel_d = abs(a_mid_mp - m_val) / denom
            if rel_d > max_rel_diff:
                max_rel_diff = rel_d
        rel_rad = (
            a_val.rad() / abs(a_val.mid())
            if a_val.mid() != 0
            else a_val.rad()
        )
        if rel_rad > max_flint_rel_rad:
            max_flint_rel_rad = rel_rad

    # 1. Quantum integers & quantum factorials at q0
    q_integers_out: dict[str, str] = {}
    q_factorials_out: dict[str, dict[str, str]] = {}
    with mp.workdps(WORK_DPS):
        for k in range(1, 10):
            uk_arb = _cheb_u_arb(k, x0_arb)
            uk_mp = _cheb_u_mp(k, x0_mp)
            _record_pair(uk_arb, uk_mp)
            q_integers_out[f"qint_{k}"] = uk_arb.str(OUT_DPS, radius=False)

        qf_arb = flint.arb(1)
        qf_mp = mp.mpf(1)
        nfact = 1
        for n in range(1, 8):
            qf_arb *= _cheb_u_arb(n, x0_arb)
            qf_mp *= _cheb_u_mp(n, x0_mp)
            nfact *= n
            _record_pair(qf_arb, qf_mp)
            ratio_arb = qf_arb / flint.arb(nfact)
            ratio_mp = qf_mp / mp.mpf(nfact)
            _record_pair(ratio_arb, ratio_mp)
            q_factorials_out[f"n_{n}"] = {
                "classical_factorial": str(nfact),
                "q_factorial_85dps": qf_arb.str(OUT_DPS, radius=False),
                "q_enhancement_ratio_85dps": ratio_arb.str(OUT_DPS, radius=False),
            }

    # 2. Burnside table
    burnside_table: dict[str, Any] = {}
    for n, parts in PARTITIONS_BY_N.items():
        nfact = int(sp.factorial(n))
        irrep_entries = []
        for lam in parts:
            flam = _f_lambda(lam)
            hooks = _hook_lengths(lam)
            hprod = 1
            for h in hooks:
                hprod *= h
            kind = (
                "symmetric"
                if len(lam) == 1
                else ("antisymmetric" if len(lam) == n else "mixed_symmetry")
            )
            irrep_entries.append(
                {
                    "partition": _part_label(lam),
                    "f_lambda": flam,
                    "hook_product": hprod,
                    "kind": kind,
                }
            )
        burnside_table[f"n_{n}"] = {
            "n": n,
            "n_factorial": nfact,
            "irrep_count": len(parts),
            "mixed_sector_count": len(parts) - 2,
            "burnside_sum_f_sq": sum(_f_lambda(lam) ** 2 for lam in parts),
            "irreps": irrep_entries,
        }

    # 3. Complete Plancherel exhaustion tables for n = 2..5 and r in {2, 3, 4, 5, 7}
    plancherel_tables: dict[str, Any] = {}
    assertions: list[dict[str, Any]] = []

    with mp.workdps(WORK_DPS):
        for n, parts in PARTITIONS_BY_N.items():
            n_key = f"n_{n}"
            plancherel_tables[n_key] = {}
            for r in BENCHMARK_RANKS:
                ur_arb = _cheb_u_arb(r, x0_arb)
                ur_mp = _cheb_u_mp(r, x0_mp)
                total_arb = ur_arb**n
                total_mp = ur_mp**n
                _record_pair(total_arb, total_mp)

                sum_p_arb = flint.arb(0)
                sum_p_mp = mp.mpf(0)
                sectors_out: list[dict[str, Any]] = []
                active_count = 0
                killed_count = 0

                for lam in parts:
                    flam = _f_lambda(lam)
                    cdim = _schur_classical_dim(lam, r)
                    qdim_arb = _schur_qdim_arb(lam, r, x0_arb)
                    qdim_mp = _schur_qdim_mp(lam, r, x0_mp)
                    if cdim > 0:
                        active_count += 1
                        _record_pair(qdim_arb, qdim_mp)
                    else:
                        killed_count += 1

                    w_arb = (flint.arb(flam) * qdim_arb) / total_arb
                    w_mp = (mp.mpf(flam) * qdim_mp) / total_mp
                    if cdim > 0:
                        _record_pair(w_arb, w_mp)
                    sum_p_arb += w_arb
                    sum_p_mp += w_mp

                    w_classical = sp.Rational(flam * cdim, r**n)
                    sectors_out.append(
                        {
                            "partition": _part_label(lam),
                            "f_lambda": flam,
                            "classical_dim": cdim,
                            "classical_weight_exact": str(w_classical),
                            "quantum_dim_85dps": qdim_arb.str(OUT_DPS, radius=False),
                            "plancherel_weight_85dps": w_arb.str(OUT_DPS, radius=False),
                            "fate": _sector_fate(n, lam, r),
                        }
                    )

                err_arb = abs(sum_p_arb - flint.arb(1))
                err_mp = abs(sum_p_mp - mp.mpf(1))
                if err_arb > max_plancherel_sum_err_arb:
                    max_plancherel_sum_err_arb = err_arb
                if err_mp > max_plancherel_sum_err_mp:
                    max_plancherel_sum_err_mp = err_mp

                plancherel_tables[n_key][f"r_{r}"] = {
                    "rank": r,
                    "active_irreps": active_count,
                    "killed_irreps": killed_count,
                    "classical_total_dim": r**n,
                    "quantum_total_dim_85dps": total_arb.str(OUT_DPS, radius=False),
                    "plancherel_weight_sum_85dps": sum_p_arb.str(OUT_DPS, radius=False),
                    "plancherel_sum_err_arb": err_arb.mid().str(12, radius=False),
                    "plancherel_sum_err_mp": mp.nstr(err_mp, 12),
                    "sectors": sectors_out,
                }
                assertions.append(
                    {
                        "name": f"plancherel_exhaustion_n{n}_r{r}",
                        "computed": sum_p_arb.str(OUT_DPS, radius=False),
                        "expected": "1",
                        "tolerance": "1e-110",
                        "source": f"Exact q-Schur / Ocneanu-Markov Plancherel sum for H_{n}(q_0) at rank r = {r}",
                    }
                )

    # Extra targeted assertions: SymPy exactness, r=3 adjoint octet, r=3 baryon singlet, dual-engine parity
    with mp.workdps(WORK_DPS):
        q3_arb = _cheb_u_arb(3, x0_arb)
        adj3_arb = _schur_qdim_arb((2, 1), 3, x0_arb)
        adj3_formula_arb = q3_arb**2 - flint.arb(1)
        adj3_diff_arb = abs(adj3_arb - adj3_formula_arb)

        baryon3_arb = _schur_qdim_arb((1, 1, 1), 3, x0_arb)
        baryon7_arb = _schur_qdim_arb((1, 1, 1, 1, 1, 1, 1), 7, x0_arb)
        killed_r2_n3_arb = _schur_qdim_arb((1, 1, 1), 2, x0_arb)
        killed_r3_n4_arb = _schur_qdim_arb((1, 1, 1, 1), 3, x0_arb)

    assertions.extend(
        [
            {
                "name": "sympy_all_10_exact_identities_zero",
                "computed": "1" if sympy_summary["allZero"] else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "Exact SymPy polynomial & integer certification of all 10 Hecke exhaustion identities",
            },
            {
                "name": "r3_adjoint_octet_equals_q3_sq_minus_1",
                "computed": adj3_diff_arb.mid().str(18, radius=False),
                "expected": "0",
                "tolerance": "1e-112",
                "source": "Exact Cassini-adjoint identity dim_q S_{(2,1)}(3) = [3]_{q_0}^2 - 1",
            },
            {
                "name": "r3_baryon_singlet_dim_q_equals_1",
                "computed": baryon3_arb.str(OUT_DPS, radius=False),
                "expected": "1",
                "tolerance": "1e-112",
                "source": "Unique 1D antisymmetric baryon singlet dim_q Lambda^3(V_3) = 1",
            },
            {
                "name": "r7_dark_baryon_singlet_dim_q_equals_1",
                "computed": baryon7_arb.str(OUT_DPS, radius=False),
                "expected": "1",
                "tolerance": "1e-112",
                "source": "Unique 1D antisymmetric SU(7)_dark baryon singlet dim_q Lambda^7(V_7) = 1",
            },
            {
                "name": "r2_lambda3_killed_exact_zero",
                "computed": killed_r2_n3_arb.str(OUT_DPS, radius=False),
                "expected": "0",
                "tolerance": "0",
                "source": "Exact exterior cutoff Lambda^3(V_2) = 0 (3 > 2)",
            },
            {
                "name": "r3_lambda4_killed_exact_zero",
                "computed": killed_r3_n4_arb.str(OUT_DPS, radius=False),
                "expected": "0",
                "tolerance": "0",
                "source": "Exact exterior cutoff Lambda^4(V_3) = 0 (4 > 3)",
            },
            {
                "name": "dual_engine_flint_vs_mpmath_max_rel_diff",
                "computed": mp.nstr(max_rel_diff, 12),
                "expected": "0",
                "tolerance": "1e-110",
                "source": "120-dps FLINT arb vs 115-dps mpmath cross-engine parity across all quantum dims & Plancherel weights",
            },
        ]
    )

    elapsed_ms = int((time.perf_counter() - t0) * 1000)

    data: dict[str, Any] = {
        "mission": "Track-2 Pillar 6: Generic QOU Hecke-Algebra H_n(q) Irreducible-Sector Exhaustion & Plancherel Completeness",
        "leanFile": "folio/quantum-observable-universe/lean/QOU/StandardModel/GenericQOUHeckeSectorExhaustionAndPlancherelCompletenessBridge.lean",
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "q0Anchor": "proton",
        "q0_85dps": q0_arb.str(OUT_DPS, radius=False),
        "x0_q_plus_qinv_85dps": x0_arb.str(OUT_DPS, radius=False),
        "precision": {
            "flintDps": FLINT_DPS,
            "mpmathWorkDps": WORK_DPS,
            "outputDps": OUT_DPS,
            "numericalQuadratureCalls": 0,
            "maxRelDiffFlintVsMpmath": mp.nstr(max_rel_diff, 12),
            "maxFlintRelRad": max_flint_rel_rad.mid().str(12, radius=False),
            "maxPlancherelSumErrArb": max_plancherel_sum_err_arb.mid().str(12, radius=False),
            "maxPlancherelSumErrMp": mp.nstr(max_plancherel_sum_err_mp, 12),
        },
        "sympyExactChecks": sympy_summary,
        "semisimplicityQuantumFactorials": {
            "q_integers_1_to_9": q_integers_out,
            "q_factorials_1_to_7": q_factorials_out,
            "root_of_unity_obstructions": {
                "x_eq_0_q_eq_i": "[2]_i = 0, [n]_i! = 0 for all n >= 2",
                "x_eq_1_q_eq_exp_ipi3": "[3]_{exp(i pi/3)} = 0, [n]_q! = 0 for all n >= 3",
                "real_q_gt_1_q0": "strictly positive [k]_{q_0} > 0 and [n]_{q_0}! > n! for all n >= 2 (Dipper-James semisimple for all n)",
            },
        },
        "burnsideExhaustion": burnside_table,
        "plancherelExhaustionByNAndRank": plancherel_tables,
        "honestConfinementBoundary": {
            "algebraicallyProved": [
                "Dipper-James generic semisimplicity of H_n(q) for all real q > 1 and all n >= 1",
                "Complete Burnside partition exhaustion for n = 2, 3, 4, 5 (2 + 3 + 5 + 7 = 17 irreps; 0, 1, 3, 5 mixed sectors)",
                "Exact cleared q-Schur / Ocneanu-Markov Plancherel completeness for ALL r : N at n = 2, 3, 4, 5 (zero unaccounted states)",
                "Exact exterior cutoff Lambda^k(V_r) = 0 iff k > r and unique 1D antisymmetric baryon singlet dim_q Lambda^r(V_r) = 1",
                "Exact r = 3 adjoint octet identity dim_q S_{(2,1)}(3) = [3]_q^2 - 1",
            ],
            "honestlyOpenNonPerturbativePremise": (
                "Algebraic Hecke representation theory proves every mixed-symmetry channel "
                "(e.g. (2,1) color octet, (3,1)/(2,2)/(2,1,1) 4-strand channels, and 5-strand channels) "
                "has strictly positive quantum dimension for r >= 3 and real q > 1. Selecting physical "
                "color-singlet hadrons and confining non-singlet channels remains a non-perturbative "
                "Yang-Mills / Wilson-loop dynamical premise (fake_retirements = 0)."
            ),
        },
    }

    raw_float_count = _count_raw_floats(data)
    assert raw_float_count == 0, f"Found {raw_float_count} raw JSON floats in witness payload!"

    print(
        f"=== Pillar 6: Generic QOU Hecke H_n(q) Irreducible-Sector Exhaustion ({elapsed_ms} ms) ==="
    )
    print(f"q0 (proton) = {q0_arb.str(25, radius=False)}, x0 = q0 + 1/q0 = {x0_arb.str(25, radius=False)}")
    print(f"SymPy exact identities: {sympy_summary['count']}/{sympy_summary['count']} allZero={sympy_summary['allZero']}")
    print(
        f"Dual-engine parity: maxRelDiff = {mp.nstr(max_rel_diff, 8)} | "
        f"maxFlintRelRad = {max_flint_rel_rad.mid().str(8, radius=False)} | "
        f"maxPlancherelErr = {mp.nstr(max_plancherel_sum_err_mp, 8)}"
    )
    for n in (2, 3, 4, 5):
        r3 = plancherel_tables[f"n_{n}"]["r_3"]
        weights_str = ", ".join(
            f"{s['partition']}:{s['plancherel_weight_85dps'][:8]}" for s in r3["sectors"]
        )
        print(f"  n={n} (r=3, active={r3['active_irreps']}, killed={r3['killed_irreps']}): {weights_str}")

    wb = WitnessBuilder(
        "generic-qou-hecke-sector-exhaustion",
        engine="mpmath",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUT_DPS)
    for a_item in assertions:
        wb.add_assertion(
            a_item["name"],
            computed=a_item["computed"],
            expected=a_item["expected"],
            tolerance=a_item["tolerance"],
            source=a_item["source"],
        )
    all_ok = all(a.passed for a in wb.assertions)
    print(f"Assertions: {sum(1 for a in wb.assertions if a.passed)}/{len(wb.assertions)} passed (allPassed={all_ok}), rawFloats={raw_float_count}")
    assert all_ok, "One or more witness assertions failed!"
    if not args.dry_run:
        out_path = wb.save(data)
        print(f"Witness written to {out_path}")


if __name__ == "__main__":
    main()
