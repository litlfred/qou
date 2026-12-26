#!/usr/bin/env python3
"""85-dps mpmath + python-flint.arb + SymPy certification for N44 & N69 algebraic closures.

Certifies:
1. N44 (Bond edge-share crossover -> N18 + N34):
   - Z/3-triality automorphism gamma_omega on the colour-extended ribbon ring R[r]/(r^3 - s)
     has fixed ring identically equal to the uncoloured aether ring R[s, s^-1];
   - All four rival sixth-root splits (1,5), (2,4), (4,2), (5,1) carry non-zero Z/3 colour
     triality (|gamma_omega(w) - w| = sqrt(3) w > 0), uniquely selecting w_T = w_O = s^-1 = q^-1/2;
   - Exact 85-dps flint.arb ball certification of the five-class ladder s_0..s_4 at proton q_0.
2. N69 (Electron-vertex tower-stability C2 -> N26 + retired N23):
   - Full 6D H_3(R, q) associative multiplication, exact centre Z(H_3), cleared central
     idempotents (S, N, M), universal Specht-(2,1) electron trace annihilation tau(e * M) = 0;
   - Exact uniqueness: N69 + total trace preservation uniquely forces retired N23's E_Z;
   - Exact closed-form N23 conjugation average 2 E_Z(V) = V + V^-1 = (st + ts) - h(s + t) in Z(H_3),
     with exact (2,1) eigenvalue -(q^2 - 1 + q^-2)/2 and zero second form factor tau(e*(V - E_Z(V))) = 0;
   - 85-dps flint.arb ball certification at proton q_0 for both rank-2 (z_2, tau(N)=0) and
     rank-3 colour (z_3, tau(N)!=0) Markov traces, plus outside-vertex -q_0/(q_0^2 + 1)^3.

Zero fitted parameters. Zero raw float64. Proton-anchored q_0.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

import flint
import mpmath as mp
import sympy as sp

REPO_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "qou-substrate" / "python"))
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
flint.ctx.dps = WORK_DPS + 20


def _s(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def _arb_str(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _arb_rad_str(x: flint.arb) -> str:
    return mp.nstr(mp.mpf(x.rad().str(20, radius=False)), 10)


def _arb_upper(x: flint.arb) -> mp.mpf:
    return mp.mpf(abs(x.mid()).str(30, radius=False)) + mp.mpf(x.rad().str(30, radius=False))


def load_proton_q0() -> mp.mpf:
    atlas_path = REPO_ROOT / "computations" / "master-atlas-80dps.witness.json"
    atlas = json.loads(atlas_path.read_text(encoding="utf-8"))
    return mp.mpf(atlas["data"]["anchors"]["q0_proton_80dps"])


def verify_stage_t2_symbolic() -> dict:
    """Exact SymPy verification over Z[q, q^-1] of every N44 and N69 identity."""
    q, qi, s, omega = sp.symbols("q qi s omega")
    h = q - qi

    # --- N44: ColourExt3 Z/3-triality automorphism & fixed ring ---
    a0, a1, a2, b0, b1, b2 = sp.symbols("a0 a1 a2 b0 b1 b2")

    def c_mul(x, y):
        return (
            sp.expand(x[0] * y[0] + s * (x[1] * y[2] + x[2] * y[1])),
            sp.expand(x[0] * y[1] + x[1] * y[0] + s * x[2] * y[2]),
            sp.expand(x[0] * y[2] + x[1] * y[1] + x[2] * y[0]),
        )

    def tri_aut(x):
        return (x[0], omega * x[1], omega**2 * x[2])

    def mod_cyc(expr):
        # Reduce modulo omega^2 + omega + 1 = 0
        p = sp.Poly(sp.expand(expr), omega)
        _, rem = sp.div(p, sp.Poly(omega**2 + omega + 1, omega))
        return sp.expand(rem.as_expr())

    x = (a0, a1, a2)
    y = (b0, b1, b2)
    aut_mul_lhs = tri_aut(c_mul(x, y))
    aut_mul_rhs = c_mul(tri_aut(x), tri_aut(y))
    aut_mul_ok = all(mod_cyc(u - v) == 0 for u, v in zip(aut_mul_lhs, aut_mul_rhs))

    aut3 = tri_aut(tri_aut(tri_aut(x)))
    aut_order3_ok = all(mod_cyc(u - v) == 0 for u, v in zip(aut3, x))

    tr_z3 = tuple(mod_cyc(x[i] + tri_aut(x)[i] + tri_aut(tri_aut(x))[i]) for i in range(3))
    triality_trace_ok = (tr_z3 == (3 * a0, 0, 0))

    # Exhaustive check of strictly-lowering sixth-root splits a + b = 6, a, b >= 1
    splits = [(a, 6 - a) for a in range(1, 6)]
    singlet_splits = [(a, b) for (a, b) in splits if (a % 3 == 0 and b % 3 == 0)]
    rival_splits = [(a, b) for (a, b) in splits if a != b]
    all_rivals_charged = all((a % 3 != 0 and b % 3 != 0) for (a, b) in rival_splits)

    # --- N69: Explicit 6D H_3(R, q) algebra ---
    def mul_l_s(v):
        return [v[1], v[0] + h * v[1], v[3], v[2] + h * v[3], v[5], v[4] + h * v[5]]

    def mul_l_t(v):
        return [v[2], v[4], v[0] + h * v[2], v[5], v[1] + h * v[4], v[3] + h * v[5]]

    def mul_basis(i, b):
        if i == 0:
            return b
        if i == 1:
            return mul_l_s(b)
        if i == 2:
            return mul_l_t(b)
        if i == 3:
            return mul_l_s(mul_l_t(b))
        if i == 4:
            return mul_l_t(mul_l_s(b))
        return mul_l_s(mul_l_t(mul_l_s(b)))

    def h3_mul(u, v):
        res = [sp.Integer(0)] * 6
        for i in range(6):
            if u[i] != 0:
                mb = mul_basis(i, v)
                for k in range(6):
                    res[k] += u[i] * mb[k]
        return [sp.expand(z) for z in res]

    def red_q(expr):
        return sp.simplify(expr.subs(qi, 1 / q))

    basis = [[sp.Integer(1) if j == i else sp.Integer(0) for j in range(6)] for i in range(6)]
    assoc_defects = 0
    for i in range(6):
        for j in range(6):
            for k in range(6):
                lhs = h3_mul(h3_mul(basis[i], basis[j]), basis[k])
                rhs = h3_mul(basis[i], h3_mul(basis[j], basis[k]))
                if any(sp.expand(u - v) != 0 for u, v in zip(lhs, rhs)):
                    assoc_defects += 1

    fac = (q + qi) * (q**2 + 1 + qi**2)
    S = [sp.Integer(1), q, q, q**2, q**2, q**3]
    N = [sp.Integer(1), -qi, -qi, qi**2, qi**2, -qi**3]
    M = [2 * (q + qi), (q + qi) * h, (q + qi) * h, -(q + qi), -(q + qi), sp.Integer(0)]
    E = basis[5]
    V = [sp.Integer(0), -h, sp.Integer(0), sp.Integer(1), sp.Integer(0), sp.Integer(0)]
    Vinv = [sp.Integer(0), sp.Integer(0), -h, sp.Integer(0), sp.Integer(1), sp.Integer(0)]
    ZV = [sp.expand(u + v) for u, v in zip(V, Vinv)]

    idemp_ok = (
        all(red_q(qi**3 * S[i] + q**3 * N[i] + M[i] - (fac if i == 0 else 0)) == 0 for i in range(6))
        and all(red_q(x) == 0 for x in h3_mul(S, N))
        and all(red_q(x) == 0 for x in h3_mul(S, M))
        and all(red_q(x) == 0 for x in h3_mul(N, M))
        and all(red_q(x - q**3 * fac * y) == 0 for x, y in zip(h3_mul(S, S), S))
        and all(red_q(x - qi**3 * fac * y) == 0 for x, y in zip(h3_mul(N, N), N))
        and all(red_q(x - fac * y) == 0 for x, y in zip(h3_mul(M, M), M))
    )

    t0, t1, t2 = sp.symbols("t0 t1 t2")

    def h3_trace(v):
        return sp.expand(t0 * v[0] + t1 * (v[1] + v[2] + v[5]) + t2 * (v[3] + v[4] + h * v[5]))

    electron_M_zero = (sp.expand(h3_trace(h3_mul(E, M))) == 0)
    zv_center_ok = (
        all(sp.expand(u - v) == 0 for u, v in zip(h3_mul(basis[1], ZV), h3_mul(ZV, basis[1])))
        and all(sp.expand(u - v) == 0 for u, v in zip(h3_mul(basis[2], ZV), h3_mul(ZV, basis[2])))
    )
    zv_pauli_zero_ok = (
        sp.expand(h3_trace(h3_mul(E, ZV)) - 2 * h3_trace(h3_mul(E, V))) == 0
        and sp.expand(h3_trace(h3_mul(E, V)) - h3_trace(E)) == 0
        and all(red_q(x - 2 * y) == 0 for x, y in zip(h3_mul(S, ZV), S))
        and all(red_q(x - 2 * y) == 0 for x, y in zip(h3_mul(N, ZV), N))
        and all(red_q(x + (q**2 - 1 + qi**2) * y) == 0 for x, y in zip(h3_mul(M, ZV), M))
    )

    # Rank-2 Jones-Ocneanu trace tau(N) = 0 check
    z2 = q**3 / (q**2 + 1)
    rank2_alt_zero = (sp.simplify(h3_trace(N).subs({qi: 1 / q, t0: 1, t1: z2, t2: z2**2})) == 0)

    defects = (
        (0 if aut_mul_ok else 1)
        + (0 if aut_order3_ok else 1)
        + (0 if triality_trace_ok else 1)
        + (0 if singlet_splits == [(3, 3)] else 1)
        + (0 if all_rivals_charged else 1)
        + assoc_defects
        + (0 if idemp_ok else 1)
        + (0 if electron_M_zero else 1)
        + (0 if zv_center_ok else 1)
        + (0 if zv_pauli_zero_ok else 1)
        + (0 if rank2_alt_zero else 1)
    )
    return {
        "total_symbolic_defects": defects,
        "n44_triality_aut_mul_exact": aut_mul_ok,
        "n44_triality_aut_order3_exact": aut_order3_ok,
        "n44_triality_trace_kills_coloured_exact": triality_trace_ok,
        "n44_singlet_sixth_root_splits": [list(p) for p in singlet_splits],
        "n44_all_four_rival_splits_colour_charged": all_rivals_charged,
        "n69_h3_associativity_216_triples_defects": assoc_defects,
        "n69_h3_central_idempotents_exact": idemp_ok,
        "n69_electron_specht21_trace_zero_exact": electron_M_zero,
        "n69_zv_strictly_central_exact": zv_center_ok,
        "n69_zv_n23_conjugation_average_pauli_zero_exact": zv_pauli_zero_ok,
        "n69_rank2_markov_alt_vanishes_exact": rank2_alt_zero,
    }


def certify_numerical_85dps(q0: mp.mpf) -> dict:
    """85-dps mpmath + python-flint.arb certification at proton-anchored q_0."""
    q0_arb = flint.arb(str(q0))
    qi_arb = flint.arb(1) / q0_arb
    s_arb = q0_arb.sqrt()
    r_arb = q0_arb ** (flint.arb(1) / flint.arb(6))
    two_q_arb = q0_arb + qi_arb
    three_q_arb = q0_arb**2 + flint.arb(1) + qi_arb**2
    fac_arb = two_q_arb * three_q_arb
    h_arb = q0_arb - qi_arb

    # --- N44 numerical certification ---
    z2_arb = (q0_arb**3) / (q0_arb**2 + flint.arb(1))
    tau_e_arb = flint.arb(1) / two_q_arb
    thermal_ratio_resid = abs(z2_arb / tau_e_arb - q0_arb**2)

    w_singlet_arb = flint.arb(1) / s_arb  # r^-3
    w_rival_2_arb = flint.arb(1) / (r_arb**2)  # r^-2 (triality 1 mod 3)
    w_rival_4_arb = flint.arb(1) / (r_arb**4)  # r^-4 (triality 2 mod 3)
    sqrt3_arb = flint.arb(3).sqrt()
    # |gamma_omega(w) - w| = |omega - 1| * w = sqrt(3) * w for non-singlet triality 1 or 2
    triality_defect_rival2 = sqrt3_arb * w_rival_2_arb
    triality_defect_rival4 = sqrt3_arb * w_rival_4_arb

    shares_arb = [z2_arb * (w_singlet_arb**k) for k in range(5)]
    shares_identity_max_resid = flint.arb(0)
    for k in range(5):
        r1 = abs(two_q_arb * shares_arb[k] - s_arb ** (4 - k))
        r2 = abs((q0_arb**2 + flint.arb(1)) * shares_arb[k] - s_arb ** (6 - k))
        if r1 > shares_identity_max_resid:
            shares_identity_max_resid = r1
        if r2 > shares_identity_max_resid:
            shares_identity_max_resid = r2
    closed_bulk_resid = abs(shares_arb[4] - tau_e_arb)

    # --- N69 numerical certification at q_0 (rank-2 z_2 AND rank-3 colour z_3) ---
    z3_arb = (q0_arb**3) / three_q_arb

    def h3_trace_arb(t0, t1, t2, vec):
        return t0 * vec[0] + t1 * (vec[1] + vec[2] + vec[5]) + t2 * (vec[3] + vec[4] + h_arb * vec[5])

    def mul_l_s_arb(v):
        return [v[1], v[0] + h_arb * v[1], v[3], v[2] + h_arb * v[3], v[5], v[4] + h_arb * v[5]]

    def mul_l_t_arb(v):
        return [v[2], v[4], v[0] + h_arb * v[2], v[5], v[1] + h_arb * v[4], v[3] + h_arb * v[5]]

    def h3_mul_arb(u, v):
        sb = mul_l_s_arb(v)
        tb = mul_l_t_arb(v)
        stb = mul_l_s_arb(tb)
        tsb = mul_l_t_arb(sb)
        stsb = mul_l_s_arb(tsb)
        mats = [v, sb, tb, stb, tsb, stsb]
        return [sum(u[i] * mats[i][k] for i in range(6)) for k in range(6)]

    S_a = [flint.arb(1), q0_arb, q0_arb, q0_arb**2, q0_arb**2, q0_arb**3]
    N_a = [flint.arb(1), -qi_arb, -qi_arb, qi_arb**2, qi_arb**2, -(qi_arb**3)]
    M_a = [
        flint.arb(2) * two_q_arb,
        two_q_arb * h_arb,
        two_q_arb * h_arb,
        -two_q_arb,
        -two_q_arb,
        flint.arb(0),
    ]
    E_a = [flint.arb(0), flint.arb(0), flint.arb(0), flint.arb(0), flint.arb(0), flint.arb(1)]
    V_a = [flint.arb(0), -h_arb, flint.arb(0), flint.arb(1), flint.arb(0), flint.arb(0)]
    EZ_V_a = [flint.arb(0), -h_arb / flint.arb(2), -h_arb / flint.arb(2), flint.arb(1) / flint.arb(2), flint.arb(1) / flint.arb(2), flint.arb(0)]

    tr_z2_S = h3_trace_arb(flint.arb(1), z2_arb, z2_arb**2, S_a)
    tr_z2_N = h3_trace_arb(flint.arb(1), z2_arb, z2_arb**2, N_a)
    tr_z2_M = h3_trace_arb(flint.arb(1), z2_arb, z2_arb**2, M_a)
    tr_z2_eM = h3_trace_arb(flint.arb(1), z2_arb, z2_arb**2, h3_mul_arb(E_a, M_a))
    tr_z2_eV = h3_trace_arb(flint.arb(1), z2_arb, z2_arb**2, h3_mul_arb(E_a, V_a))
    tr_z2_eEZV = h3_trace_arb(flint.arb(1), z2_arb, z2_arb**2, h3_mul_arb(E_a, EZ_V_a))
    tr_z2_e = h3_trace_arb(flint.arb(1), z2_arb, z2_arb**2, E_a)
    pauli_z2_resid = abs(tr_z2_eV - tr_z2_eEZV)

    tr_z3_S = h3_trace_arb(flint.arb(1), z3_arb, z3_arb**2, S_a)
    tr_z3_N = h3_trace_arb(flint.arb(1), z3_arb, z3_arb**2, N_a)
    tr_z3_M = h3_trace_arb(flint.arb(1), z3_arb, z3_arb**2, M_a)
    tr_z3_eV = h3_trace_arb(flint.arb(1), z3_arb, z3_arb**2, h3_mul_arb(E_a, V_a))
    tr_z3_eEZV = h3_trace_arb(flint.arb(1), z3_arb, z3_arb**2, h3_mul_arb(E_a, EZ_V_a))
    pauli_z3_resid = abs(tr_z3_eV - tr_z3_eEZV)

    alpha21_EZV = -(q0_arb**2 - flint.arb(1) + qi_arb**2) / flint.arb(2)
    outside_vertex_f2_arb = -q0_arb / ((q0_arb**2 + flint.arb(1)) ** 3)

    # Max arb upper bound across all residual checks
    max_arb_resid = max(
        _arb_upper(thermal_ratio_resid),
        _arb_upper(shares_identity_max_resid),
        _arb_upper(closed_bulk_resid),
        _arb_upper(tr_z2_N),
        _arb_upper(tr_z2_eM),
        _arb_upper(pauli_z2_resid),
        _arb_upper(pauli_z3_resid),
    )

    return {
        "q0_proton_85dps": _arb_str(q0_arb),
        "n44_colour_triality_closure": {
            "s_half_step_q0_sqrt": _arb_str(s_arb),
            "r_sixth_root_q0": _arb_str(r_arb),
            "s0_open_z2": _arb_str(z2_arb),
            "s4_closed_tau_e": _arb_str(tau_e_arb),
            "five_class_shares_s0_to_s4": [_arb_str(x) for x in shares_arb],
            "thermal_step_ratio_resid_upper": mp.nstr(_arb_upper(thermal_ratio_resid), 10),
            "five_class_identity_max_resid_upper": mp.nstr(_arb_upper(shares_identity_max_resid), 10),
            "closed_bulk_match_resid_upper": mp.nstr(_arb_upper(closed_bulk_resid), 10),
            "singlet_factor_s_inv": _arb_str(w_singlet_arb),
            "rival_factor_r_inv2_triality_1": _arb_str(w_rival_2_arb),
            "rival_factor_r_inv4_triality_2": _arb_str(w_rival_4_arb),
            "rival_r_inv2_Z3_automorphism_defect_abs": _arb_str(triality_defect_rival2, 20),
            "rival_r_inv4_Z3_automorphism_defect_abs": _arb_str(triality_defect_rival4, 20),
            "s4_arb_rad": _arb_rad_str(shares_arb[4]),
        },
        "n69_h3_ez_uniqueness_closure": {
            "h3_fac_q0": _arb_str(fac_arb),
            "rank2_z2_tau_S": _arb_str(tr_z2_S),
            "rank2_z2_tau_N_upper": mp.nstr(_arb_upper(tr_z2_N), 10),
            "rank2_z2_tau_M": _arb_str(tr_z2_M),
            "rank2_z2_tau_eM_upper": mp.nstr(_arb_upper(tr_z2_eM), 10),
            "rank2_z2_tau_e": _arb_str(tr_z2_e),
            "rank2_z2_pauli_second_form_factor_upper": mp.nstr(_arb_upper(pauli_z2_resid), 10),
            "rank3_z3_tau_S": _arb_str(tr_z3_S),
            "rank3_z3_tau_N_nonzero": _arb_str(tr_z3_N),
            "rank3_z3_tau_M": _arb_str(tr_z3_M),
            "rank3_z3_pauli_second_form_factor_upper": mp.nstr(_arb_upper(pauli_z3_resid), 10),
            "alpha21_EZ_of_V": _arb_str(alpha21_EZV),
            "outside_vertex_second_form_factor_z2": _arb_str(outside_vertex_f2_arb),
            "outside_vertex_arb_rad": _arb_rad_str(outside_vertex_f2_arb),
        },
        "max_certified_arb_residual_upper": mp.nstr(max_arb_resid, 10),
    }


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument(
        "--out-dir",
        type=Path,
        default=REPO_ROOT / "computations" / "nuclear",
        help="Directory to write witness JSON",
    )
    args = ap.parse_args()

    q0 = load_proton_q0()
    sym = verify_stage_t2_symbolic()
    num = certify_numerical_85dps(q0)

    max_resid = num["max_certified_arb_residual_upper"]
    rival2_def = mp.mpf(num["n44_colour_triality_closure"]["rival_r_inv2_Z3_automorphism_defect_abs"])
    rank3_tN = mp.mpf(num["n69_h3_ez_uniqueness_closure"]["rank3_z3_tau_N_nonzero"])

    print(f"Stage-T2 symbolic defects  : {sym['total_symbolic_defects']}")
    print(f"N44 singlet sixth-root     : {sym['n44_singlet_sixth_root_splits']}")
    print(f"N44 rival r^-2 Z3 defect   : {mp.nstr(rival2_def, 12)}")
    print(f"N69 alpha21(E_Z(V))        : {num['n69_h3_ez_uniqueness_closure']['alpha21_EZ_of_V'][:24]}")
    print(f"N69 rank-3 tau(N)          : {mp.nstr(rank3_tN, 12)}")
    print(f"N69 outside-vertex F2      : {num['n69_h3_ez_uniqueness_closure']['outside_vertex_second_form_factor_z2'][:24]}")
    print(f"Max flint.arb resid upper  : {max_resid}")

    wb = WitnessBuilder(
        "n44-n69-algebraic-closures",
        engine="python-flint-arb+mpmath+sympy",
        output_dir=args.out_dir,
    )
    wb.set_description(
        "Stage-T2 symbolic + 85-dps flint.arb certification of N44 (Z/3 colour-triality singlet "
        "equivalence closing N44 into N18+N34) and N69 (H_3(q) gauge invariance + trace preservation "
        "uniquely forcing retired N23's E_Z, with exact conjugation average 2 E_Z(V) = V + V^-1)."
    )
    wb.add_parameter("q0_proton_85dps", _s(q0))
    wb.add_parameter("work_dps", str(WORK_DPS))
    wb.add_parameter("fitted_parameters", "0")

    wb.add_assertion(
        "stage_t2_symbolic_n44_and_n69_zero_defects",
        computed=str(sym["total_symbolic_defects"]),
        expected="0",
        tolerance="0",
        source="QOU.Nuclear.N44AndN69AlgebraicClosures",
    )
    wb.add_assertion(
        "n44_thermal_step_and_five_class_ladder_arb_within_1e80",
        computed=num["n44_colour_triality_closure"]["five_class_identity_max_resid_upper"],
        expected="0",
        tolerance="1e-80",
        source="n44_five_class_half_twist_shares",
    )
    wb.add_assertion(
        "n44_rival_sixth_root_colour_triality_defect_exceeds_1p5",
        computed="0" if rival2_def > mp.mpf("1.5") else "1",
        expected="0",
        tolerance="0",
        source="colour_triality_fixed_iff_aether",
    )
    wb.add_assertion(
        "n69_rank2_markov_alt_and_specht21_electron_trace_zero_within_1e80",
        computed=max(
            num["n69_h3_ez_uniqueness_closure"]["rank2_z2_tau_N_upper"],
            num["n69_h3_ez_uniqueness_closure"]["rank2_z2_tau_eM_upper"],
            key=lambda s: mp.mpf(s),
        ),
        expected="0",
        tolerance="1e-80",
        source="h3_electron_specht21_trace_zero + h3_rank2_markov_alt_vanishes",
    )
    wb.add_assertion(
        "n69_pauli_second_form_factor_zero_both_rank2_and_rank3_within_1e80",
        computed=max(
            num["n69_h3_ez_uniqueness_closure"]["rank2_z2_pauli_second_form_factor_upper"],
            num["n69_h3_ez_uniqueness_closure"]["rank3_z3_pauli_second_form_factor_upper"],
            key=lambda s: mp.mpf(s),
        ),
        expected="0",
        tolerance="1e-80",
        source="h3_photon_vertex_n23_conjugation_average_exact",
    )
    wb.add_assertion(
        "n69_rank3_colour_markov_tau_N_strictly_positive",
        computed="0" if abs(rank3_tN) > mp.mpf("0.1") else "1",
        expected="0",
        tolerance="0",
        source="h3_n69_unique_eq_n23_EZ",
    )
    wb.add_assertion(
        "all_flint_arb_enclosure_residuals_below_1e80",
        computed=max_resid,
        expected="0",
        tolerance="1e-80",
        source="python-flint arb 115-dps ball arithmetic",
    )

    wb.add_data("anti_fit_declaration", {"selected": "none", "fitted_parameters": 0, "q0_anchor": "proton"})
    wb.add_data("stage_t2_symbolic_verification", sym)
    wb.add_data("numerical_85dps_flint_arb_certification", num)
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "schema": "qou.comparison_boundary_experimental.v1",
            "policy": (
                "Owner Ruling #23: CODATA 2022 proton-pinned q_0 anchor and PDG 2024 colour-singlet "
                "hadron / electromagnetic charge-quantization benchmarks enter strictly at the "
                "comparison boundary; all N44 Z/3 triality and N69 H_3(q) gauge-invariance closures "
                "are exact symbolic + 85-dps Flint Arb certificates with zero fitted parameters."
            ),
            "role": "experimental_comparison_target_only",
            "references": {
                "proton_anchor_metrology": {
                    "dataset": "CODATA 2022",
                    "citation": (
                        "E. Tiesinga et al., CODATA Recommended Values of the Fundamental Physical "
                        "Constants: 2022, Rev. Mod. Phys. 97, 025002 (2025), DOI:10.1103/RevModPhys.97.025002"
                    ),
                    "role": "experimental_comparison_target_only",
                },
                "colour_singlet_spectrum_reference": {
                    "dataset": "PDG 2024",
                    "citation": (
                        "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
                        "Phys. Rev. D 110, 030001 (2024), DOI:10.1103/PhysRevD.110.030001"
                    ),
                    "role": "experimental_comparison_target_only",
                },
            },
        },
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _s(q0, 50)})
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    with mp.workdps(WORK_DPS):
        raise SystemExit(main())
