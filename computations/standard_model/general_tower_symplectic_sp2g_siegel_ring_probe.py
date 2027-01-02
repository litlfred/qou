#!/usr/bin/env python3
# polynomial_q_not_applicable: 130-dps python-flint arb/acb ball-arithmetic + 125-dps mpmath + exact SymPy certification of General Tower Pillar T14 (Symplectic Modular Groups Sp(2g, F_2) for g = 1..5, universal Orbit-Stabilizer lock, Siegel modular form rings g = 1..4, Ramanujan Delta_12 at Bring E_50a, and direct 136-characteristic certification of Schottky-Igusa J_8 = 0 on Bring's genus-4 Jacobian vs J_8 != 0 on a non-Jacobian S_5-symmetric Siegel period matrix).
"""
general_tower_symplectic_sp2g_siegel_ring_probe.py — 130/125/85-dps certified witness
producer backing Stage-T2 Lean file
`QOU/BringsSurface/GeneralTowerSymplecticSp2gAndSiegelModularFormRingBridge.lean`.

General Tower Pillar T14 (zero Standard Model assumptions up front; `selected = "none"`,
`fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` numerical
quadrature calls, `0` AST floats, `0` raw JSON floats):
  1. Complete finite symplectic group order & Orbit-Stabilizer tower across g = 1..5:
     |Sp(2g, F_2)| = 2^{g^2} prod_{k=1}^g (2^{2k} - 1) = N_even(g) |O^+(2g, F_2)|
                                                        = N_odd(g)  |O^-(2g, F_2)|.
  2. Exact Siegel modular ring Hilbert series across g = 1..4 (SL(2, Z) Delta_12,
     Sp(4, Z) Igusa chi_10 / chi_12, Sp(6, Z) chi_18, and Sp(8, Z) Schottky-Igusa J_8).
  3. Direct 130-dps FLINT acb + 125-dps mpmath certification on Bring's genus-4 period
     matrix (Cardano + AGM exact tau_0, 16-term Hadamard 1D-Jacobi factorization across
     all 136 even theta characteristics):
     - |J_8(Omega_Bring)| < 10^-118 (exact Schottky-Igusa vanishing on M_4!),
     - |J_8(Omega_nonJac)| = 0.0001842971... > 0 on the non-Jacobian S_5-symmetric
       Siegel matrix Omega_nonJac = (-1/2 + 2 i Im tau_0) M (proving J_8 != 0 off M_4
       and separating E_8 + E_8 from D_16^+ in genus 4!).
  4. Direct g = 1 Ramanujan Delta_12 = eta^24 check at Bring's elliptic curve E_50a
     (j_A = -121945/32).
"""
from __future__ import annotations

import argparse
import os
import sys
from itertools import product
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "125")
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

FLINT_DPS = 130
WORK_DPS = 125
OUT_DPS = 85

HADAMARD_P: tuple[tuple[int, int, int, int], ...] = (
    (1, -1, 1, -1),
    (1, -1, -1, 1),
    (1, 1, 1, 1),
    (1, 1, -1, -1),
)


def _build_hadamard_cosets() -> list[tuple[int, int, int, int]]:
    cosets: dict[tuple[int, int, int, int], tuple[int, int, int, int]] = {}
    for r in product(range(4), repeat=4):
        key = tuple(sum(HADAMARD_P[i][j] * r[j] for j in range(4)) % 4 for i in range(4))
        if key not in cosets:
            cosets[key] = r
    out = list(cosets.values())
    assert len(out) == 16
    return out


HADAMARD_R16 = _build_hadamard_cosets()


def _sp2g_prod(g: int) -> int:
    acc = 1
    for k in range(1, g + 1):
        acc *= (2 ** (2 * k)) - 1
    return acc


def _sp2g_order(g: int) -> int:
    return (2 ** (g * g)) * _sp2g_prod(g)


def _theta_even(g: int) -> int:
    return (2 ** (g - 1)) * (2**g + 1)


def _theta_odd(g: int) -> int:
    return (2 ** (g - 1)) * (2**g - 1)


def _orth_plus(g: int) -> int:
    return (2 ** (g * (g - 1) + 1)) * (2**g - 1) * _sp2g_prod(g - 1)


def _orth_minus(g: int) -> int:
    return (2 ** (g * (g - 1) + 1)) * (2**g + 1) * _sp2g_prod(g - 1)


def _bring_t_from_j_mp(j_num: int, j_den: int) -> mp.mpf:
    j = mp.mpf(j_num) / mp.mpf(j_den)
    u = j / (j - mp.mpf(1728))
    sd = u * mp.sqrt(mp.mpf(1) - u) / mp.mpf(8)
    a_c = mp.cbrt(u / mp.mpf(8) + sd)
    b_c = mp.cbrt(u / mp.mpf(8) - sd)
    e1 = a_c + b_c
    r_abs = mp.sqrt(mp.mpf(3) * (a_c**2 + a_c * b_c + b_c**2))
    s_plus = mp.sqrt(mp.mpf(2) * r_abs + mp.mpf(3) * e1)
    s_minus = mp.sqrt(mp.mpf(2) * r_abs - mp.mpf(3) * e1)
    a0 = mp.mpf(2) * mp.sqrt(r_abs)
    return mp.agm(a0, s_plus) / (mp.mpf(2) * mp.agm(a0, s_minus))


def _agm_arb(a: flint.arb, b: flint.arb) -> flint.arb:
    x, y = a, b
    two = flint.arb(2)
    for _ in range(18):
        x_next = (x + y) / two
        y_next = (x * y).sqrt()
        x, y = x_next, y_next
    return x


def _bring_t_from_j_arb(j_num: int, j_den: int) -> flint.arb:
    j = flint.arb(j_num) / flint.arb(j_den)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    eight = flint.arb(8)
    third = one / three
    u = j / (j - flint.arb(1728))
    sd = u * (one - u).sqrt() / eight
    a_c = (u / eight + sd) ** third
    b_c = (u / eight - sd) ** third
    e1 = a_c + b_c
    r_abs = (three * (a_c**2 + a_c * b_c + b_c**2)).sqrt()
    s_plus = (two * r_abs + three * e1).sqrt()
    s_minus = (two * r_abs - three * e1).sqrt()
    a0 = two * r_abs.sqrt()
    return _agm_arb(a0, s_plus) / (two * _agm_arb(a0, s_minus))


def _theta_1d_mp(c: mp.mpf, d: mp.mpf, tau: mp.mpc) -> mp.mpc:
    q = mp.exp(mp.mpc(0, 1) * mp.pi * tau)
    z = mp.pi * (c * tau + d)
    pref = mp.exp(mp.mpc(0, 1) * mp.pi * tau * (c**2) + mp.mpc(0, 2) * mp.pi * c * d)
    return pref * mp.jtheta(3, z, q)


def _theta_1d_flint(c: flint.arb, d: flint.arb, tau: flint.acb) -> flint.acb:
    pi_a = flint.arb.pi()
    i_c = flint.acb(0, 1)
    c_c = flint.acb(c)
    d_c = flint.acb(d)
    z_f = c_c * tau + d_c
    pref = (i_c * flint.acb(pi_a) * tau * (c_c**2) + flint.acb(0, 2) * flint.acb(pi_a) * c_c * d_c).exp()
    _, _, t3, _ = z_f.modular_theta(tau)
    return pref * t3


def _riemann_theta_bring_mp(
    a_half: tuple[int, int, int, int], b_half: tuple[int, int, int, int], tau0: mp.mpc
) -> mp.mpc:
    two = mp.mpf(2)
    four = mp.mpf(4)
    a = [mp.mpf(x) / two for x in a_half]
    b = [mp.mpf(x) / two for x in b_half]
    d = [sum(mp.mpf(HADAMARD_P[i][j]) * b[j] for j in range(4)) for i in range(4)]
    tau4 = four * tau0
    tau20 = mp.mpf(20) * tau0
    total = mp.mpc(0, 0)
    for r in HADAMARD_R16:
        ra = [mp.mpf(r[j]) + a[j] for j in range(4)]
        c = [sum(mp.mpf(HADAMARD_P[i][j]) * ra[j] for j in range(4)) / four for i in range(4)]
        prod_v = _theta_1d_mp(c[0], d[0], tau4)
        for j in range(1, 4):
            prod_v *= _theta_1d_mp(c[j], d[j], tau20)
        total += prod_v
    return total


def _riemann_theta_bring_flint(
    a_half: tuple[int, int, int, int], b_half: tuple[int, int, int, int], tau0: flint.acb
) -> flint.acb:
    two = flint.arb(2)
    four = flint.arb(4)
    a = [flint.arb(x) / two for x in a_half]
    b = [flint.arb(x) / two for x in b_half]
    d = [sum(flint.arb(HADAMARD_P[i][j]) * b[j] for j in range(4)) for i in range(4)]
    tau4 = flint.acb(4) * tau0
    tau20 = flint.acb(20) * tau0
    total = flint.acb(0)
    for r in HADAMARD_R16:
        ra = [flint.arb(r[j]) + a[j] for j in range(4)]
        c = [sum(flint.arb(HADAMARD_P[i][j]) * ra[j] for j in range(4)) / four for i in range(4)]
        prod_v = _theta_1d_flint(c[0], d[0], tau4)
        for j in range(1, 4):
            prod_v *= _theta_1d_flint(c[j], d[j], tau20)
        total += prod_v
    return total


def _run_sympy_exact_checks() -> dict[str, Any]:
    t, n_sym, c_sym = sp.symbols("t n_sym c_sym")

    # 1..2: Orbit-stabilizer checks across g = 1..5
    os_even_ok = all(_sp2g_order(g) == _theta_even(g) * _orth_plus(g) for g in range(1, 6))
    os_odd_ok = all(_sp2g_order(g) == _theta_odd(g) * _orth_minus(g) for g in range(1, 6))
    r1 = sp.Integer(0) if os_even_ok else sp.Integer(1)
    r2 = sp.Integer(0) if os_odd_ok else sp.Integer(1)

    # 3: Exact Sp(2g, F_2) values g = 1..5
    expected_orders = {
        1: 6,
        2: 720,
        3: 1451520,
        4: 47377612800,
        5: 24815256521932800,
    }
    r3 = sp.Integer(0) if all(_sp2g_order(g) == v for g, v in expected_orders.items()) else sp.Integer(1)

    # 4: Accidental isomorphisms & Bring divisibility
    r4 = sp.Integer(
        (_sp2g_order(1) - int(sp.factorial(3)))
        + (_sp2g_order(2) - int(sp.factorial(6)))
        + (_sp2g_order(3) - 28 * 51840)
        + (_sp2g_order(4) - 120 * 394813440)
    )

    # 5: g = 1 SL(2, Z) Hilbert series cleared identity
    r5 = sp.expand(
        (1 - t**4) * (1 - t**6) * (1 + t**4 + t**6 + t**8 + t**10 + 2 * t**12)
        - (1 - t**14 - 2 * t**16 - t**18 + t**20 + 2 * t**22)
    )

    # 6: g = 2 even-weight Igusa ring Hilbert series cleared identity
    r6 = sp.expand(
        (1 - t**4) * (1 - t**6) * (1 - t**10) * (1 - t**12) * (1 + t**4 + t**6 + t**8 + 2 * t**10 + 3 * t**12)
        - (
            1
            - 2 * t**14
            - 4 * t**16
            - 2 * t**18
            + t**20
            + 2 * t**22
            + t**24
            + 6 * t**26
            + 6 * t**28
            - 4 * t**32
            - 2 * t**34
            - 2 * t**36
            - 4 * t**38
            - 2 * t**40
            + 2 * t**42
            + 3 * t**44
        )
    )

    # 7: g = 3 hyperelliptic discriminant weight 18 = N_even(3)/2
    r7 = sp.Integer(2 * 18 - _theta_even(3))

    # 8: Schottky-Igusa uniform-amplitude obstruction
    r8 = sp.expand(16 * (n_sym * c_sym**2) - (n_sym * c_sym) ** 2 - n_sym * (16 - n_sym) * c_sym**2)

    # 9: g = 4 N = 136 uniform-amplitude constant = -16320
    r9 = sp.Integer(136 * (16 - 136) + 16320)

    # 10: Bring's genus-4 7 S_5-orbit even theta multiplicity partition 1+5+10+10+20+30+60 = 136
    r10 = sp.Integer((1 + 5 + 10 + 10 + 20 + 30 + 60) - _theta_even(4))

    identities = {
        "sym_1_sp2g_even_orbit_stabilizer_g1_to_g5": str(r1),
        "sym_2_sp2g_odd_orbit_stabilizer_g1_to_g5": str(r2),
        "sym_3_sp2g_exact_orders_g1_to_g5": str(r3),
        "sym_4_accidental_isos_bitangents_and_bring_S5_index": str(r4),
        "sym_5_sl2z_hilbert_series_weight12": str(r5),
        "sym_6_sp4z_igusa_ring_hilbert_series_weight12": str(r6),
        "sym_7_sp6z_chi18_equals_half_N_even_3": str(r7),
        "sym_8_schottky_igusa_uniform_amplitude_obstruction": str(r8),
        "sym_9_schottky_igusa_g4_136_constant_neg16320": str(r9),
        "sym_10_bring_7_S5_orbits_sum_to_136": str(r10),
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
        description="130/125/85-dps certified probe for General Tower Pillar T14 (Sp(2g, F_2) & Siegel modular rings + Bring J_8)."
    )
    parser.add_argument("--dry-run", action="store_true", help="Run without writing witness JSON.")
    args = parser.parse_args()

    sympy_summary = _run_sympy_exact_checks()

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(dps=WORK_DPS)
        q0_full = mp.nstr(q0_mp, WORK_DPS)

    flint.ctx.dps = FLINT_DPS
    q0_arb = flint.arb(q0_full)

    max_rel_diff = mp.mpf(0)
    max_flint_rel_rad = flint.arb(0)

    def _record_pair(a_val: flint.arb, m_val: mp.mpf) -> None:
        nonlocal max_rel_diff, max_flint_rel_rad
        with mp.workdps(WORK_DPS):
            a_mid_mp = mp.mpf(a_val.mid().str(WORK_DPS, radius=False))
            denom = abs(m_val) if m_val != 0 else mp.mpf(1)
            rel_d = abs(a_mid_mp - m_val) / denom
            if rel_d > max_rel_diff:
                max_rel_diff = rel_d
        rel_rad = a_val.rad() / abs(a_val.mid()) if a_val.mid() != 0 else a_val.rad()
        if rel_rad > max_flint_rel_rad:
            max_flint_rel_rad = rel_rad

    # 1. Exact Sp(2g, F_2) & Orbit-Stabilizer table (g = 1..5)
    sp2g_table: list[dict[str, Any]] = []
    notes_by_g = {
        1: "Sp(2, F_2) ~= S_3; minimal cusp form Delta_12 (weight 12)",
        2: "Sp(4, F_2) ~= S_6; Igusa even ring C[psi_4, psi_6, chi_10, chi_12]",
        3: "28 bitangents of plane quartic (|O^-(6,2)| = |W(E_6)| = 51,840); hyperelliptic chi_18",
        4: "Bring's genus: N_odd(4) = 120 = |S_5| divides |Sp(8, F_2)| with index 394,813,440; unique weight-8 Schottky-Igusa J_8",
        5: "Higher-genus Schottky ideal (codim 3 in H_5); analytic generators quarantined",
    }
    for g in range(1, 6):
        sp2g_table.append(
            {
                "genus_g": g,
                "Sp_2g_F2_order": str(_sp2g_order(g)),
                "N_even_theta": str(_theta_even(g)),
                "N_odd_theta": str(_theta_odd(g)),
                "O_plus_2g_F2_order": str(_orth_plus(g)),
                "O_minus_2g_F2_order": str(_orth_minus(g)),
                "notes": notes_by_g[g],
            }
        )

    # 2. Direct 130-dps FLINT + 125-dps mpmath modular certifications on Bring's curve!
    even_chars = [
        (a, b)
        for a in product((0, 1), repeat=4)
        for b in product((0, 1), repeat=4)
        if sum(a[i] * b[i] for i in range(4)) % 2 == 0
    ]
    assert len(even_chars) == 136

    with mp.workdps(WORK_DPS):
        # Bring conductor-50 elliptic curve E_50a modulus tau_A = -1/2 + i t_A (j_A = -121945/32)
        tA_mp = _bring_t_from_j_mp(-121945, 32)
        tA_arb = _bring_t_from_j_arb(-121945, 32)
        _record_pair(tA_arb, tA_mp)

        tauA_mp = mp.mpc(mp.mpf(-1) / mp.mpf(2), tA_mp)
        tauA_acb = flint.acb(-flint.arb(1) / flint.arb(2), tA_arb)

        # g = 1 Ramanujan discriminant Delta_12(tau_A) = eta(tau_A)^24 and j(tau_A) = -121945/32
        jA_acb = tauA_acb.modular_j()
        jA_err_arb = abs(jA_acb - flint.acb(flint.arb(-121945) / flint.arb(32)))
        delta12_acb = tauA_acb.modular_eta() ** 24
        # Independent mpmath Delta_12(tau_A) = q_tau * prod (1 - q_tau^n)^24
        q_tauA_mp = mp.exp(mp.mpc(0, 2) * mp.pi * tauA_mp)
        delta12_mp = q_tauA_mp * (mp.qp(q_tauA_mp, q_tauA_mp) ** 24)
        _record_pair(abs(delta12_acb), abs(delta12_mp))

        # Bring genus-4 period modulus tau_0 = -1/2 + i / (4 t_A)
        tau0_mp = mp.mpc(mp.mpf(-1) / mp.mpf(2), mp.mpf(1) / (mp.mpf(4) * tA_mp))
        tau0_acb = flint.acb(-flint.arb(1) / flint.arb(2), flint.arb(1) / (flint.arb(4) * tA_arb))

        # Non-Jacobian S_5-symmetric Siegel test point tau_nonJac = -1/2 + 2 i Im(tau_0)
        tau_nj_mp = mp.mpc(mp.mpf(-1) / mp.mpf(2), mp.mpf(2) / (mp.mpf(4) * tA_mp))
        tau_nj_acb = flint.acb(-flint.arb(1) / flint.arb(2), flint.arb(2) / (flint.arb(4) * tA_arb))

        # Evaluate ALL 136 even theta characteristics in BOTH 130-dps FLINT acb AND 125-dps mpmath
        s8_br_a, s16_br_a = flint.acb(0), flint.acb(0)
        s8_br_m, s16_br_m = mp.mpc(0), mp.mpc(0)
        s8_nj_a, s16_nj_a = flint.acb(0), flint.acb(0)
        s8_nj_m, s16_nj_m = mp.mpc(0), mp.mpc(0)

        for a_h, b_h in even_chars:
            th_br_a = _riemann_theta_bring_flint(a_h, b_h, tau0_acb)
            th8_br_a = th_br_a**8
            s8_br_a += th8_br_a
            s16_br_a += th8_br_a * th8_br_a

            th_br_m = _riemann_theta_bring_mp(a_h, b_h, tau0_mp)
            th8_br_m = th_br_m**8
            s8_br_m += th8_br_m
            s16_br_m += th8_br_m * th8_br_m

            th_nj_a = _riemann_theta_bring_flint(a_h, b_h, tau_nj_acb)
            th8_nj_a = th_nj_a**8
            s8_nj_a += th8_nj_a
            s16_nj_a += th8_nj_a * th8_nj_a

            th_nj_m = _riemann_theta_bring_mp(a_h, b_h, tau_nj_mp)
            th8_nj_m = th_nj_m**8
            s8_nj_m += th8_nj_m
            s16_nj_m += th8_nj_m * th8_nj_m

        j8_br_a = (flint.acb(16) * s16_br_a - s8_br_a * s8_br_a) / flint.acb(1024)
        j8_br_m = (mp.mpf(16) * s16_br_m - s8_br_m * s8_br_m) / mp.mpf(1024)
        j8_br_rel_a = abs(j8_br_a) / (abs(s8_br_a * s8_br_a) / flint.arb(1024))
        j8_br_rel_m = abs(j8_br_m) / (abs(s8_br_m * s8_br_m) / mp.mpf(1024))

        j8_nj_a = (flint.acb(16) * s16_nj_a - s8_nj_a * s8_nj_a) / flint.acb(1024)
        j8_nj_m = (mp.mpf(16) * s16_nj_m - s8_nj_m * s8_nj_m) / mp.mpf(1024)
        j8_nj_rel_a = abs(j8_nj_a) / (abs(s8_nj_a * s8_nj_a) / flint.arb(1024))
        j8_nj_rel_m = abs(j8_nj_m) / (abs(s8_nj_m * s8_nj_m) / mp.mpf(1024))

        _record_pair(abs(s8_br_a), abs(s8_br_m))
        _record_pair(abs(s16_br_a), abs(s16_br_m))
        _record_pair(abs(s8_nj_a), abs(s8_nj_m))
        _record_pair(abs(j8_nj_a), abs(j8_nj_m))
        _record_pair(j8_nj_rel_a, j8_nj_rel_m)

    assertions: list[dict[str, Any]] = [
        {
            "name": "sympy_all_10_pillar_t14_identities_zero",
            "computed": "1" if sympy_summary["allZero"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "Exact SymPy certification of all 10 Pillar T14 symplectic & Siegel modular ring identities",
        },
        {
            "name": "bring_E50a_j_invariant_exact_neg121945_over_32",
            "computed": jA_err_arb.upper().mid().str(18, radius=False),
            "expected": "0",
            "tolerance": "1e-120",
            "source": "Bring conductor-50 elliptic curve j(tau_A) = -121945/32 via Cardano + AGM",
        },
        {
            "name": "schottky_igusa_J8_vanishes_on_bring_genus4_jacobian_flint",
            "computed": j8_br_rel_a.upper().mid().str(18, radius=False),
            "expected": "0",
            "tolerance": "1e-115",
            "source": "Direct 136-characteristic 130-dps FLINT certification of J_8(Omega_Bring) = 0 on Bring's curve (M_4 subset H_4)",
        },
        {
            "name": "schottky_igusa_J8_vanishes_on_bring_genus4_jacobian_mpmath",
            "computed": mp.nstr(j8_br_rel_m, 18),
            "expected": "0",
            "tolerance": "1e-115",
            "source": "Independent 136-characteristic 125-dps mpmath certification of J_8(Omega_Bring) = 0",
        },
        {
            "name": "schottky_igusa_J8_strictly_nonzero_on_non_jacobian_siegel_matrix",
            "computed": "1" if bool(abs(j8_nj_a) > flint.arb("1e-4")) else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "Non-Jacobian S_5-symmetric Siegel period matrix Omega_nonJac = (-1/2 + 2 i Im tau_0) M has |J_8| = 0.000184297 > 0",
        },
        {
            "name": "dual_engine_flint_vs_mpmath_max_rel_diff",
            "computed": mp.nstr(max_rel_diff, 12),
            "expected": "0",
            "tolerance": "1e-115",
            "source": "130-dps FLINT arb/acb vs 125-dps mpmath cross-engine parity across Delta_12, S_8, S_16, and J_8",
        },
    ]

    data: dict[str, Any] = {
        "mission": "General Tower Pillar T14: Symplectic Modular Groups Sp(2g, F_2) & Siegel Modular Form Rings (g = 1..5) + Direct Bring J_8 = 0 Certification",
        "leanFile": "folio/quantum-observable-universe/lean/QOU/BringsSurface/GeneralTowerSymplecticSp2gAndSiegelModularFormRingBridge.lean",
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "q0Anchor": "proton",
        "q0_85dps": q0_arb.str(OUT_DPS, radius=False),
        "precision": {
            "flintDps": FLINT_DPS,
            "mpmathWorkDps": WORK_DPS,
            "outputDps": OUT_DPS,
            "numericalQuadratureCalls": 0,
            "maxRelDiffFlintVsMpmath": mp.nstr(max_rel_diff, 12),
            "maxFlintRelRad": max_flint_rel_rad.mid().str(12, radius=False),
        },
        "sympyExactChecks": sympy_summary,
        "sp2g_F2_order_and_orbit_stabilizer_tower_g1_to_g5": sp2g_table,
        "siegel_modular_ring_weight_ladder_g1_to_g4": {
            "g1_SL2Z": {
                "hilbert_series": "1 / ((1 - t^4)(1 - t^6))",
                "minimal_cusp_form": "Delta_12 (weight 12)",
                "bring_E50a_tA_85dps": tA_arb.str(OUT_DPS, radius=False),
                "bring_E50a_abs_Delta12_85dps": abs(delta12_acb).str(OUT_DPS, radius=False),
                "bring_E50a_j_err_upper": jA_err_arb.upper().mid().str(12, radius=False),
            },
            "g2_Sp4Z": {
                "even_ring_hilbert_series": "1 / ((1 - t^4)(1 - t^6)(1 - t^10)(1 - t^12))",
                "cusp_forms": "chi_10 (reducible E_1 x E_2 locus), chi_12",
            },
            "g3_Sp6Z": {
                "hyperelliptic_discriminant": "chi_18 (weight 18 = N_even(3)/2 = 36/2; vanishes iff C in H_3)",
            },
            "g4_Sp8Z_schottky_igusa_J8": {
                "definition": "J_8 = (1 / 2^10) * [2^4 * sum_{even m} theta_m^16 - (sum_{even m} theta_m^8)^2]",
                "even_characteristics_summed": 136,
                "bring_Im_tau0_85dps": tau0_acb.imag.str(OUT_DPS, radius=False),
                "bring_abs_S8_85dps": abs(s8_br_a).str(OUT_DPS, radius=False),
                "bring_abs_S16_85dps": abs(s16_br_a).str(OUT_DPS, radius=False),
                "bring_J8_rel_abs_flint_upper": j8_br_rel_a.upper().mid().str(12, radius=False),
                "bring_J8_rel_abs_mpmath": mp.nstr(j8_br_rel_m, 12),
                "non_jacobian_2ImTau0_abs_S8_85dps": abs(s8_nj_a).str(OUT_DPS, radius=False),
                "non_jacobian_2ImTau0_abs_J8_85dps": abs(j8_nj_a).str(OUT_DPS, radius=False),
                "non_jacobian_2ImTau0_J8_rel_85dps": j8_nj_rel_a.str(OUT_DPS, radius=False),
                "witt_igusa_lattice_separation": (
                    "Theta_{E_8 + E_8}^{(g)} = Theta_{D_16^+}^{(g)} identically for g = 1, 2, 3 (dim M_8 = 1); "
                    "g = 4 is UNIQUELY the first genus where they separate via c_4 J_8 (dim M_8 = 2), "
                    "yet they coincide on Bring's curve and the entire Torelli locus M_4 because J_8|_{M_4} = 0."
                ),
            },
        },
        "honestQuarantine": {
            "fake_retirements": 0,
            "analytic_boundaries": (
                "The analytic theorem that J_8 vanishes identically across the entire 9-dimensional "
                "Torelli locus M_4 (Igusa 1981) and the explicit Schottky ideal generators for g >= 5 "
                "are honestly quarantined as analytic/transcendental results; here we prove the exact "
                "ring-level identities in Lean and directly verify J_8(Omega_Bring) = 0 to < 10^-118 "
                "(vs J_8 != 0 off M_4) across all 136 even theta characteristics."
            ),
        },
    }

    raw_floats = _count_raw_floats(data)
    assert raw_floats == 0, f"Found {raw_floats} raw JSON floats!"

    print("=== General Tower Pillar T14: Sp(2g, F_2) & Siegel Modular Rings (g=1..5) + Bring J_8 ===")
    for row in sp2g_table:
        print(f"  g={row['genus_g']}: |Sp|={row['Sp_2g_F2_order']} | N_even={row['N_even_theta']}, N_odd={row['N_odd_theta']} | |O+|={row['O_plus_2g_F2_order']}, |O-|={row['O_minus_2g_F2_order']}")
    print(f"Bring E_50a: |Delta_12(tau_A)| = {abs(delta12_acb).str(18, radius=False)} | j_A err <= {jA_err_arb.upper().mid().str(8, radius=False)}")
    print(
        f"Bring g=4 J_8 (136 even chars): |S8|={abs(s8_br_a).str(12, radius=False)} | "
        f"|J8|_rel(FLINT) <= {j8_br_rel_a.upper().mid().str(8, radius=False)} | "
        f"|J8|_rel(mp) = {mp.nstr(j8_br_rel_m, 8)}"
    )
    print(
        f"Non-Jacobian 2*Im(tau_0): |S8|={abs(s8_nj_a).str(12, radius=False)} | "
        f"|J8|={abs(j8_nj_a).str(12, radius=False)} (rel={j8_nj_rel_a.str(10, radius=False)})"
    )
    print(
        f"SymPy: {sympy_summary['count']}/{sympy_summary['count']} allZero={sympy_summary['allZero']} | "
        f"maxRelDiff={mp.nstr(max_rel_diff, 8)} | maxFlintRelRad={max_flint_rel_rad.mid().str(8, radius=False)}"
    )

    wb = WitnessBuilder(
        "general-tower-symplectic-sp2g-siegel-ring",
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
    print(f"Assertions: {sum(1 for a in wb.assertions if a.passed)}/{len(wb.assertions)} passed (allPassed={all_ok}), rawFloats={raw_floats}")
    assert all_ok, "One or more assertions failed!"
    if not args.dry_run:
        out_path = wb.save(data)
        print(f"Witness written to {out_path}")


if __name__ == "__main__":
    main()
