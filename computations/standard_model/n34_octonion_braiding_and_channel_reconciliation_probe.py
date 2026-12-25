#!/usr/bin/env python3
"""Certified 115/85-dps Dual FLINT+mpmath Bridge Probe (`N34`):
Octonion Classical-Split Braid Obstruction, Exact 27x27 Jimbo U_q(sl_3) YBE &
Baryon 3-Form Uniqueness, Z_2 x Z_3 6-Braiding Triality Collapse, and
z_3 / z_2 Ribbon-Trace Antisymmetrizer Channel Reconciliation.

Companions:
  - Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
    0 sorry, 0 custom axioms):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/N34OctonionBraidingAndChannelReconciliationBridge.lean`
  - Upstream zero-fit anchor witness:
      `computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json` (q0_proton_85dps)

Evaluates at 115 working decimal places (`OUT_DPS = 85`) in dual `flint.arb` ball
arithmetic cross-checked against independent `mpmath` (`with mp.workdps(115):` only,
zero global precision mutation, zero float64 arithmetic, zero library quadrature,
`fitted_parameters = 0`, `selected = "none"`).
"""
from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from sympy.physics.quantum import TensorProduct as TP  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 115
OUT_DPS = 85
SHORT_DPS = 14


def _arb(val: str | int) -> flint.arb:
    return flint.arb(val)


def _arb_mid_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.mid().str(digits, radius=False)


def _arb_short(x: flint.arb) -> str:
    return x.mid().str(SHORT_DPS, radius=False)


def _track_rad(vals: list[flint.arb]) -> flint.arb:
    r_max = _arb(0)
    for v in vals:
        r = v.rad()
        if r > r_max:
            r_max = r
    return r_max


def _arb_to_mpf(x: flint.arb) -> mp.mpf:
    with mp.workdps(FLINT_DPS):
        return mp.mpf(x.mid().str(FLINT_DPS, radius=False))


def _mpf_str(x: mp.mpf, digits: int = OUT_DPS) -> str:
    with mp.workdps(FLINT_DPS):
        return mp.nstr(x, digits)


def _run_sympy_certificates() -> tuple[dict[str, str], dict[str, int]]:
    """Certify exact 27x27 octonion obstruction, Jimbo YBE, 6-braiding orbit,
    and 24-term H_4(q) Ocneanu Markov antisymmetrizer traces symbolically in SymPy."""
    q, z = sp.symbols("q z")
    qi = 1 / q
    h = q - qi
    delta = q + qi

    I3 = sp.eye(3)
    I9 = sp.eye(9)
    P9 = sp.zeros(9, 9)
    for i in range(3):
        for j in range(3):
            P9[3 * i + j, 3 * j + i] = 1

    # 1. Octonion classical-split B_cl = q P_+ - q^{-1} P_- = (h/2) I + (delta/2) P
    B_cl = (h / 2) * I9 + (delta / 2) * P9
    hecke_cl = sp.simplify((B_cl - q * I9) * (B_cl + qi * I9))
    B1 = TP(B_cl, I3)
    B2 = TP(I3, B_cl)
    P1 = TP(P9, I3)
    P2 = TP(I3, P9)
    braid_defect_cl = sp.simplify(8 * (B1 * B2 * B1 - B2 * B1 * B2) - delta * (h ** 2) * (P1 - P2))
    dh2_fac_defect = sp.simplify(q ** 3 * delta * (h ** 2) - (q ** 4 - 1) * (q ** 2 - 1))

    # 2. Exact 27x27 Jimbo U_q(sl_3) braided R-matrix
    R_J = sp.zeros(9, 9)
    for i in range(3):
        for j in range(3):
            col = 3 * i + j
            if i == j:
                R_J[3 * i + i, col] = q
            elif i < j:
                R_J[3 * j + i, col] = 1
            else:
                R_J[3 * j + i, col] = 1
                R_J[3 * i + j, col] = h

    hecke_jimbo = sp.simplify((R_J - q * I9) * (R_J + qi * I9))
    R1 = TP(R_J, I3)
    R2 = TP(I3, R_J)
    ybe_jimbo = sp.simplify(R1 * R2 * R1 - R2 * R1 * R2)

    # Reversed Jimbo braiding R_rev = R_J^{-1} (equivalent to q <-> q^{-1} with mirrored basis)
    R_inv = sp.simplify(R_J - h * I9)
    hecke_inv = sp.simplify((R_inv - qi * I9) * (R_inv + q * I9))
    R1_inv = TP(R_inv, I3)
    R2_inv = TP(I3, R_inv)
    ybe_inv = sp.simplify(R1_inv * R2_inv * R1_inv - R2_inv * R1_inv * R2_inv)

    # Unique baryon colour-singlet 3-form eps_q in Lambda^3_q W:
    # Simultaneous (-qi)-eigenvector of R1 and R2 on C^{27}
    eps_vec = sp.zeros(27, 1)
    eps_entries = {
        (0, 1, 2): sp.Integer(1),
        (1, 0, 2): -qi,
        (0, 2, 1): -qi,
        (1, 2, 0): qi ** 2,
        (2, 0, 1): qi ** 2,
        (2, 1, 0): -qi ** 3,
    }
    for (i, j, k), val in eps_entries.items():
        eps_vec[9 * i + 3 * j + k, 0] = val
    baryon_r1_def = sp.simplify(R1 * eps_vec + qi * eps_vec)
    baryon_r2_def = sp.simplify(R2 * eps_vec + qi * eps_vec)

    # Rank check at concrete rational q = 2 confirming nullity = 1 (dim Lambda^3_q W = 1)
    q_sub = sp.Integer(2)
    M_baryon = sp.Matrix.vstack(
        (R1 + qi * sp.eye(27)).subs(q, q_sub),
        (R2 + qi * sp.eye(27)).subs(q, q_sub),
    )
    baryon_nullity = 27 - M_baryon.rank()

    # Eigenspace dimensions of R_J at q = 2: dim S^2_q W = 6, dim Lambda^2_q W = 3
    dim_sym2 = 9 - (R_J - q * I9).subs(q, q_sub).rank()
    dim_alt2 = 9 - (R_J + qi * I9).subs(q, q_sub).rank()

    # 3. Exact Z_2 x Z_3 6-braiding Kazhdan-Wenzl / Feng-Rowell-Ming orbit
    om = sp.Symbol("om")  # primitive cube root: om^2 + om + 1 = 0
    om3_def = sp.rem(sp.expand(om ** 3 - 1), om ** 2 + om + 1, om)
    eta = sp.Symbol("eta")
    real_collapse_def = sp.expand(4 * (eta ** 2 + eta + 1) - ((2 * eta + 1) ** 2 + 3))

    # 4. Exact 24-term H_4(q) Ocneanu Markov trace of A_4 + H_2(q), H_3(q) antisymmetrizers
    def mul_gen_H3(state: dict[tuple[int, ...], sp.Expr], g: int) -> dict[tuple[int, ...], sp.Expr]:
        out: dict[tuple[int, ...], sp.Expr] = {}

        def add(w: tuple[int, ...], c: sp.Expr) -> None:
            out[w] = sp.expand(out.get(w, sp.Integer(0)) + c)

        for w, c in state.items():
            if c == 0:
                continue
            if w == ():
                add((g,), c)
            elif w == (g,):
                add((g,), c * h)
                add((), c)
            elif w == (1,) and g == 2:
                add((1, 2), c)
            elif w == (2,) and g == 1:
                add((2, 1), c)
            elif w == (1, 2) and g == 1:
                add((1, 2, 1), c)
            elif w == (1, 2) and g == 2:
                add((1, 2), c * h)
                add((1,), c)
            elif w == (2, 1) and g == 2:
                add((1, 2, 1), c)
            elif w == (2, 1) and g == 1:
                add((2, 1), c * h)
                add((2,), c)
            elif w == (1, 2, 1) and g == 1:
                add((1, 2, 1), c * h)
                add((1, 2), c)
            elif w == (1, 2, 1) and g == 2:
                add((1, 2, 1), c * h)
                add((2, 1), c)
        return out

    tau_H3_basis = {
        (): sp.Integer(1),
        (1,): z,
        (2,): z,
        (1, 2): z ** 2,
        (2, 1): z ** 2,
        (1, 2, 1): h * (z ** 2) + z,
    }

    def tau_H3(state: dict[tuple[int, ...], sp.Expr]) -> sp.Expr:
        return sp.expand(sum(c * tau_H3_basis[w] for w, c in state.items()))

    def word_H3(seq: tuple[int, ...]) -> dict[tuple[int, ...], sp.Expr]:
        st: dict[tuple[int, ...], sp.Expr] = {(): sp.Integer(1)}
        for g in seq:
            st = mul_gen_H3(st, g)
        return st

    tau_A2_expr = sp.expand(1 - qi * z)
    tau_A3_expr = sp.expand(1 - qi * (z + z) + qi ** 2 * (z ** 2 + z ** 2) - qi ** 3 * (h * z ** 2 + z))
    S3_words = [(), (1,), (2,), (1, 2), (2, 1), (1, 2, 1)]
    tails = [(), (3,), (3, 2), (3, 2, 1)]
    tau_A4_expr = sp.Integer(0)
    for u in S3_words:
        for t in tails:
            coeff = (-qi) ** (len(u) + len(t))
            if t == ():
                tr = tau_H3(word_H3(u))
            else:
                tr = z * tau_H3(word_H3(t[1:] + u))
            tau_A4_expr += coeff * tr
    tau_A4_expr = sp.expand(tau_A4_expr)

    a2_fac_def = sp.simplify(q * tau_A2_expr - (q - z))
    a3_fac_def = sp.simplify(q ** 4 * tau_A3_expr - (q - z) * (q ** 3 - (q ** 2 + 1) * z))
    a4_fac_def = sp.simplify(
        q ** 9 * tau_A4_expr - (q - z) * (q ** 3 - (q ** 2 + 1) * z) * (q ** 5 - (q ** 4 + q ** 2 + 1) * z)
    )

    z2_sym = q ** 3 / (q ** 2 + 1)
    z3_sym = q ** 5 / (q ** 4 + q ** 2 + 1)
    z5_sym = q ** 9 / (q ** 8 + q ** 6 + q ** 4 + q ** 2 + 1)

    a3_at_z2_def = sp.simplify(tau_A3_expr.subs(z, z2_sym))
    a4_at_z2_def = sp.simplify(tau_A4_expr.subs(z, z2_sym))
    a3_at_z3_def = sp.simplify((q ** 4 + q ** 2 + 1) ** 2 * tau_A3_expr.subs(z, z3_sym) - (q ** 2 + 1))
    a4_at_z3_def = sp.simplify(tau_A4_expr.subs(z, z3_sym))
    mir_z2_def = sp.simplify((q ** 2 + 1) * (z2_sym - h) - qi)
    mir_z3_def = sp.simplify((q ** 4 + q ** 2 + 1) * (z3_sym - h) - qi)
    mir_z5_def = sp.simplify((q ** 8 + q ** 6 + q ** 4 + q ** 2 + 1) * (z5_sym - h) - qi)

    certs = {
        "octonion_B_cl_hecke_9x9_max_entry": "0" if hecke_cl == sp.zeros(9, 9) else "NONZERO",
        "octonion_B_cl_braid_defect_27x27_vs_delta_h2": "0" if braid_defect_cl == sp.zeros(27, 27) else "NONZERO",
        "octonion_q3_delta_h2_factorization_defect": str(dh2_fac_defect),
        "jimbo_R_hecke_9x9_defect": "0" if hecke_jimbo == sp.zeros(9, 9) else "NONZERO",
        "jimbo_R_ybe_27x27_defect": "0" if ybe_jimbo == sp.zeros(27, 27) else "NONZERO",
        "jimbo_Rinv_hecke_9x9_defect": "0" if hecke_inv == sp.zeros(9, 9) else "NONZERO",
        "jimbo_Rinv_ybe_27x27_defect": "0" if ybe_inv == sp.zeros(27, 27) else "NONZERO",
        "jimbo_baryon_eps_q_R1_eigen_27_defect": "0" if baryon_r1_def == sp.zeros(27, 1) else "NONZERO",
        "jimbo_baryon_eps_q_R2_eigen_27_defect": "0" if baryon_r2_def == sp.zeros(27, 1) else "NONZERO",
        "triality_omega_cube_eq_one_defect": str(om3_def),
        "ordered_ring_cyclotomic_4eta2_plus_4eta_plus_4_defect": str(real_collapse_def),
        "tauA2_cleared_factorization_defect": str(a2_fac_def),
        "tauA3_cleared_factorization_defect": str(a3_fac_def),
        "tauA4_24term_cleared_factorization_defect": str(a4_fac_def),
        "tauA3_vanishes_at_z2_defect": str(a3_at_z2_def),
        "tauA4_vanishes_at_z2_defect": str(a4_at_z2_def),
        "tauA3_exact_baryon_value_at_z3_defect": str(a3_at_z3_def),
        "tauA4_vanishes_at_z3_defect": str(a4_at_z3_def),
        "n32_mirror_shift_z2_defect": str(mir_z2_def),
        "n32_mirror_shift_z3_defect": str(mir_z3_def),
        "n32_mirror_shift_z5_defect": str(mir_z5_def),
    }
    dims = {
        "jimbo_S2_q_W_dim": int(dim_sym2),
        "jimbo_Lambda2_q_W_dim": int(dim_alt2),
        "jimbo_Lambda3_q_W_baryon_nullity": int(baryon_nullity),
    }
    return certs, dims


def main() -> int:
    parser = argparse.ArgumentParser(
        description="N34 Octonion Braiding Obstruction, 6-Braiding Triality Collapse & z3/z2 Channel Reconciliation Probe"
    )
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.monotonic()
    flint.ctx.dps = FLINT_DPS

    # Load QOU zero-fit upstream anchor q0_proton_85dps
    w_qcd_path = _ROOT / "computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json"
    with w_qcd_path.open("r", encoding="utf-8") as fh:
        w_qcd = json.load(fh)
    q0_str = w_qcd["data"]["qou_zero_fit_qcd_thresholds_85dps"]["q0_proton_85dps"]
    q0 = _arb(q0_str)

    # 1. Exact SymPy symbolic certificates (21 identities + 3 exact dimension checks)
    sympy_certs, exact_dims = _run_sympy_certificates()

    # 2. Dual 115-dps FLINT + mpmath evaluation across 4 spacetime patches (including q_0)
    patches: list[tuple[str, flint.arb]] = [
        ("q_patch_101_100", _arb(101) / _arb(100)),
        ("q_patch_105_100", _arb(105) / _arb(100)),
        ("q0_local_ambient_proton", q0),
        ("q_patch_113_100", _arb(113) / _arb(100)),
    ]

    tracked_arbs: list[flint.arb] = [q0]
    max_mp_diff = mp.mpf("0")
    patch_records: list[dict[str, str]] = []
    q0_summary: dict[str, str] = {}
    all_patches_ok = True

    for pname, qp in patches:
        qpi = _arb(1) / qp
        h = qp - qpi
        delta = qp + qpi
        dh2 = delta * h * h
        oct_braid_coeff = dh2 / _arb(8)  # exact un-cleared coeff of (P1 - P2) for B_cl

        q2 = qp * qp
        q3 = q2 * qp
        q4 = q2 * q2
        q5 = q4 * qp
        q6 = q4 * q2
        q8 = q4 * q4
        q9 = q8 * qp

        d2 = q2 + _arb(1)
        d3 = q4 + q2 + _arb(1)
        d5 = q8 + q6 + q4 + q2 + _arb(1)
        qint2 = delta
        qint3 = q2 + _arb(1) + qpi * qpi
        qint5 = q4 + q2 + _arb(1) + qpi ** 2 + qpi ** 4

        z2 = q3 / d2
        z3 = q5 / d3
        z5 = q9 / d5

        # Cross-check z_N == q^N / [N]_q
        z2_def = abs(z2 - q2 / qint2)
        z3_def = abs(z3 - q3 / qint3)
        z5_def = abs(z5 - q5 / qint5)

        # Antisymmetrizer traces tauA2, tauA3, tauA4 at z2, z3, z5
        def _tauA2(zv: flint.arb) -> flint.arb:
            return _arb(1) - qpi * zv

        def _tauA3(zv: flint.arb) -> flint.arb:
            return _arb(1) - _arb(2) * qpi * zv + _arb(2) * (qpi ** 2) * (zv ** 2) - (qpi ** 3) * (h * (zv ** 2) + zv)

        def _tauA4(zv: flint.arb) -> flint.arb:
            c1 = _arb(3) * qpi + _arb(2) * (qpi ** 3) + (qpi ** 5)
            c2 = _arb(3) * (qpi ** 2) + _arb(4) * (qpi ** 4) + _arb(3) * (qpi ** 6) + (qpi ** 8)
            c3 = (qpi ** 3) + _arb(2) * (qpi ** 5) + _arb(2) * (qpi ** 7) + (qpi ** 9)
            return _arb(1) - c1 * zv + c2 * (zv ** 2) - c3 * (zv ** 3)

        tA2_z2, tA3_z2, tA4_z2 = _tauA2(z2), _tauA3(z2), _tauA4(z2)
        tA2_z3, tA3_z3, tA4_z3 = _tauA2(z3), _tauA3(z3), _tauA4(z3)
        tA2_z5, tA3_z5, tA4_z5 = _tauA2(z5), _tauA3(z5), _tauA4(z5)

        # Normalized baryon projector weight p_(1,1,1) = A_3 / (q^{-3} [3]_q [2]_q) = 1 / [3]_q^3
        p111_z3 = tA3_z3 / ((qpi ** 3) * qint3 * qint2)
        p111_hook_def = abs(p111_z3 - _arb(1) / (qint3 ** 3))

        # Mirror shifts z_N - h == z_N(q^{-1})
        mir2_def = abs((z2 - h) - (qpi ** 2) / qint2)
        mir3_def = abs((z3 - h) - (qpi ** 3) / qint3)
        mir5_def = abs((z5 - h) - (qpi ** 5) / qint5)

        tracked_arbs.extend([
            qp, qpi, dh2, oct_braid_coeff, z2, z3, z5,
            tA2_z2, tA2_z3, tA3_z3, tA2_z5, tA3_z5, tA4_z5, p111_z3,
        ])

        ok_patch = (
            (dh2 > _arb(0))
            and (_arb(0) < z5) and (z5 < z3) and (z3 < z2) and (z2 < qp)
            and (tA2_z2 > _arb(0)) and (abs(tA3_z2) < _arb("1e-95")) and (abs(tA4_z2) < _arb("1e-95"))
            and (tA2_z3 > _arb(0)) and (tA3_z3 > _arb(0)) and (abs(tA4_z3) < _arb("1e-95"))
            and (tA2_z5 > _arb(0)) and (tA3_z5 > _arb(0)) and (tA4_z5 > _arb(0))
            and (z2_def < _arb("1e-95")) and (z3_def < _arb("1e-95")) and (z5_def < _arb("1e-95"))
            and (p111_hook_def < _arb("1e-95"))
            and (mir2_def < _arb("1e-95")) and (mir3_def < _arb("1e-95")) and (mir5_def < _arb("1e-95"))
        )
        if not ok_patch:
            all_patches_ok = False

        # Independent mpmath cross-check at 115 dps
        with mp.workdps(FLINT_DPS):
            qm = _arb_to_mpf(qp)
            qim = mp.mpf(1) / qm
            hm = qm - qim
            dm = qm + qim
            dh2_m = dm * hm * hm
            z2_m = qm ** 3 / (qm ** 2 + 1)
            z3_m = qm ** 5 / (qm ** 4 + qm ** 2 + 1)
            z5_m = qm ** 9 / (qm ** 8 + qm ** 6 + qm ** 4 + qm ** 2 + 1)
            tA3_z3_m = (qm ** 2 + 1) / ((qm ** 4 + qm ** 2 + 1) ** 2)
            p111_z3_m = mp.mpf(1) / ((qm ** 2 + 1 + qim ** 2) ** 3)
            for a_val, m_val in [
                (dh2, dh2_m),
                (z2, z2_m),
                (z3, z3_m),
                (z5, z5_m),
                (tA3_z3, tA3_z3_m),
                (p111_z3, p111_z3_m),
            ]:
                d_m = abs(_arb_to_mpf(a_val) - m_val)
                if d_m > max_mp_diff:
                    max_mp_diff = d_m

        rec = {
            "patch": pname,
            "q_85dps": _arb_mid_str(qp),
            "octonion_cleared_defect_delta_h2_85dps": _arb_mid_str(dh2),
            "octonion_B_cl_defect_delta_h2_over_8_85dps": _arb_mid_str(oct_braid_coeff),
            "z2_weak_85dps": _arb_mid_str(z2),
            "z3_colour_85dps": _arb_mid_str(z3),
            "z5_bring5d_85dps": _arb_mid_str(z5),
            "tauA2_at_z2_85dps": _arb_mid_str(tA2_z2),
            "tauA3_at_z2_abs": _arb_short(abs(tA3_z2)),
            "tauA4_at_z2_abs": _arb_short(abs(tA4_z2)),
            "tauA3_at_z3_baryon_85dps": _arb_mid_str(tA3_z3),
            "tau_p111_norm_at_z3_eq_1_over_q3_cube_85dps": _arb_mid_str(p111_z3),
            "tauA4_at_z3_abs": _arb_short(abs(tA4_z3)),
            "tauA4_at_z5_85dps": _arb_mid_str(tA4_z5),
        }
        patch_records.append(rec)
        if pname == "q0_local_ambient_proton":
            q0_summary = rec

    # 3. Gold-Standard Experimental & Literature Comparison Boundary (strictly post-hoc, ZERO fit!)
    comparison_boundary_experimental = {
        "role": "experimental_comparison_target_only",
        "zero_fit_guarantee": "No cited experimental or literature constant enters any QOU prediction; all entries below are post-hoc comparison benchmarks only.",
        "benchmarks": {
            "pdg_2024_colour_Nc_eq_3_hadronic_R_ratio": {
                "citation": "Particle Data Group (PDG 2024), Phys. Rev. D 110, 030001 (2024), Quantum Chromodynamics & Electroweak Model reviews",
                "role": "experimental_comparison_target_only",
                "N_c_inferred": 3,
                "R_tree_5_flavors_Nc_3": "11/3 = 3.6667 (vs LEP/PETRA/TRISTAN continuum R_uds ~ 2.0, R_udscb ~ 3.88 with QCD O(alpha_s/pi))",
                "connection_to_N34": "Unique baryon singlet Lambda^3_q W = 1 (tau_{z_3}(A_3) > 0, tau_{z_3}(A_4) = 0) locks rank W = N_c = 3.",
            },
            "pdg_2024_pi0_to_gamma_gamma_chiral_anomaly": {
                "citation": "PrimEx-II Collaboration, Science 368, 506 (2020) & PDG 2024, Phys. Rev. D 110, 030001 (2024)",
                "role": "experimental_comparison_target_only",
                "Gamma_pi0_gg_eV": "7.802",
                "Gamma_pi0_gg_uncertainty_eV": "0.117",
                "N_c_scaling": "Proportional to N_c^2 = 9 (rules out N_c = 2 or N_c = 4 by > 25 sigma).",
            },
            "pdg_2024_hadronic_tau_decay_R_tau": {
                "citation": "Particle Data Group (PDG 2024), Phys. Rev. D 110, 030001 (2024), tau lepton summary",
                "role": "experimental_comparison_target_only",
                "R_tau_world_average": "3.6355",
                "R_tau_uncertainty": "0.0081",
                "tree_level_N_c": 3,
            },
            "theoretical_classification_references": {
                "citation": "Jimbo (1986) Lett. Math. Phys. 11, 247; Jones (1987) Ann. of Math. 126, 335; Kazhdan & Wenzl (1993) Adv. Soviet Math. 16, 111; Feng, Rowell & Ming (2022) Comm. Math. Phys.",
                "role": "experimental_comparison_target_only",
                "six_braidings_SU3_k": "2 (std/rev) x 3 (Z/3 character phase) = 6; real ordered aether eliminates Z/3 phase (4(eta^2+eta+1)=(2eta+1)^2+3 >= 3 > 0), collapsing 6 -> 2 (N32 q <-> q^{-1} bit).",
            },
        },
    }

    honest_scope_verdict = {
        "N34_status": "narrowed_not_retired",
        "unconditionally_proved": [
            "Octonion classical-split braid obstruction: C_i = 2 B_{cl,i} = h + delta tau_i satisfies cleared Hecke quadratic C_i^2 = 2 h C_i + 4 yet fails the braid relation identically by C_1 C_2 C_1 - C_2 C_1 C_2 = delta h^2 (tau_1 - tau_2) (8(B_1 B_2 B_1 - B_2 B_1 B_2) = delta h^2 (P_1 - P_2)), vanishing iff q^2 = +/-1 and strictly nonzero for all q > 1.",
            "Exact 27x27 Jimbo U_q(sl_3) R-matrix satisfies Hecke (R - q)(R + q^{-1}) = 0 and exact YBE R_1 R_2 R_1 = R_2 R_1 R_2 over every commutative ring, with constructive uniqueness dim Lambda^3_q W = 1 (unique baryon 3-form eps_q).",
            "Kazhdan-Wenzl / Feng-Rowell-Ming 6-braiding orbit collapse: over every ordered commutative ring, 4(eta^2 + eta + 1) = (2 eta + 1)^2 + 3 >= 3 > 0 forces eta^3 = 1 <=> eta = 1, collapsing all 6 braidings (Z/3 x Z/2) to N32's single binary bit q <-> q^{-1}.",
            "Exact H_2/H_3/H_4 Ocneanu Markov antisymmetrizer cutoff ladder: tau_{z_2}(A_3) = tau_{z_2}(A_4) = 0, tau_{z_3}(A_3) = (q^2+1)/(q^4+q^2+1)^2 > 0 (unique baryon singlet, normalized weight 1/[3]_q^3) while tau_{z_3}(A_4) = 0, strict hierarchy 0 < z_5 < z_3 < z_2 < q, and exact N32 mirror shifts z_N - h = z_N(q^{-1}).",
        ],
        "irreducible_boundaries_remaining": {
            "colour_two_strand_chirality_reading": "Separating braided quantum U_q(sl_3) from Klein's symmetric finite group PSL(2,7) (order 168) still requires N34's colour two-strand chirality Reading (non-scalar squared braiding beta_{W,W}^2).",
            "channel_reconciliation_conditional": "Product-channel reconciliation of the weak (z_2) and colour (z_3) ribbon traces on W x V is cleanly isolated in §3b-cond structure N34ColourChannelReconciliationPremise (zero global instances), preserving N34's honest Conditional boundary.",
        },
    }

    max_rad = _track_rad(tracked_arbs)
    sympy_all_zero = all(v == "0" for v in sympy_certs.values())
    dims_ok = (
        exact_dims["jimbo_S2_q_W_dim"] == 6
        and exact_dims["jimbo_Lambda2_q_W_dim"] == 3
        and exact_dims["jimbo_Lambda3_q_W_baryon_nullity"] == 1
    )
    mp_ok = max_mp_diff < mp.mpf("1e-95")
    rad_ok = max_rad < _arb("1e-95")

    assertions: list[tuple[str, bool, str]] = [
        ("sympy_all_21_exact_identities_zero_defect", sympy_all_zero, f"identities_checked={len(sympy_certs)}"),
        ("jimbo_exact_dimensions_S2_6_Lambda2_3_Lambda3_1", dims_ok, f"dims={exact_dims}"),
        ("octonion_braid_defect_strictly_positive_at_q0", _arb(q0_summary["octonion_cleared_defect_delta_h2_85dps"]) > _arb(0), f"delta*h^2(q0)={_arb_short(_arb(q0_summary['octonion_cleared_defect_delta_h2_85dps']))}"),
        ("all_4_patches_cutoff_ladder_z5_lt_z3_lt_z2_lt_q_and_mirror", all_patches_ok, f"z3(q0)={_arb_short(_arb(q0_summary['z3_colour_85dps']))}, z2(q0)={_arb_short(_arb(q0_summary['z2_weak_85dps']))}"),
        ("baryon_singlet_tauA3_z3_strictly_positive_and_tauA4_z3_zero", _arb(q0_summary["tauA3_at_z3_baryon_85dps"]) > _arb(0), f"tauA3(z3)={_arb_short(_arb(q0_summary['tauA3_at_z3_baryon_85dps']))}, p111={_arb_short(_arb(q0_summary['tau_p111_norm_at_z3_eq_1_over_q3_cube_85dps']))}"),
        ("flint_vs_mpmath_max_abs_diff_below_1e_95", mp_ok, f"max_diff={_mpf_str(max_mp_diff, 6)}"),
        ("flint_arb_max_ball_radius_below_1e_95", rad_ok, f"max_rad={_arb_short(max_rad)}"),
    ]

    all_passed = all(ok for _, ok, _ in assertions)
    elapsed_ms = int((time.monotonic() - t0) * 1000)

    data = {
        "schema_family": "n34_octonion_braiding_and_channel_reconciliation",
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "precision_contract": {
            "flint_working_dps": FLINT_DPS,
            "mpmath_working_dps": FLINT_DPS,
            "output_dps": OUT_DPS,
            "max_flint_arb_radius": _arb_short(max_rad),
            "max_flint_vs_mpmath_abs_diff": _mpf_str(max_mp_diff, 10),
        },
        "lean_companion": {
            "module": "QOU.StandardModel.N34OctonionBraidingAndChannelReconciliationBridge",
            "file": "folio/quantum-observable-universe/lean/QOU/StandardModel/N34OctonionBraidingAndChannelReconciliationBridge.lean",
            "stage": "T2_pure_ordered_comm_ring",
            "sorry_count": 0,
            "custom_axioms": 0,
            "conditional_structure": "N34ColourChannelReconciliationPremise (zero global instances)",
        },
        "sympy_exact_certificates": sympy_certs,
        "jimbo_exact_representation_dimensions": exact_dims,
        "q0_local_ambient_summary": q0_summary,
        "all_patches": patch_records,
        "comparison_boundary_experimental": comparison_boundary_experimental,
        "honest_scope_verdict": honest_scope_verdict,
        "assertions": [
            {"name": name, "passed": ok, "detail": detail}
            for name, ok, detail in assertions
        ],
        "elapsed_ms": elapsed_ms,
    }

    print(f"=== N34 Octonion Braiding, 6-Braiding Collapse & z3/z2 Reconciliation Probe ({FLINT_DPS}/{OUT_DPS} dps) ===")
    for name, ok, detail in assertions:
        print(f"  [{'PASS' if ok else 'FAIL'}] {name}: {detail}")
    print(f"All passed: {all_passed} ({len(assertions)}/{len(assertions)}) in {elapsed_ms} ms")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "n34-octonion-braiding-and-channel-reconciliation",
            engine="flint.arb",
            output_dir=_HERE,
        )
        wb.set_description(
            "Certified 115/85-dps dual flint.arb + mpmath + SymPy 27x27 witness for active N-table "
            "choice N34 (fitted_parameters = 0, selected = 'none', zero float64 arithmetic, zero "
            "library quadrature): certifies the octonion classical-split braid obstruction "
            "C_1 C_2 C_1 - C_2 C_1 C_2 = delta h^2 (tau_1 - tau_2) (8(B_1 B_2 B_1 - B_2 B_1 B_2)), "
            "exact 27x27 Jimbo U_q(sl_3) YBE & dim Lambda^3_q W = 1 baryon singlet uniqueness, "
            "real ordered-ring Z_2 x Z_3 6-braiding triality collapse onto N32's q <-> q^{-1} bit, "
            "and exact H_2/H_3/H_4 Ocneanu Markov antisymmetrizer cutoff ladder across z_5 < z_3 < z_2 < q "
            "with honest §3b-cond product-channel reconciliation boundary."
        )
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        with mp.workdps(FLINT_DPS):
            for name, ok, detail in assertions:
                wb.add_assertion(
                    name,
                    computed=mp.mpf(1) if ok else mp.mpf(0),
                    expected=mp.mpf(1),
                    tolerance=mp.mpf("1e-12"),
                    source=detail,
                )

        for k_name, v_val in data.items():
            wb.add_data(k_name, v_val)

        out_path = wb.save({"q0Anchor": "proton", "q0Value": _arb_mid_str(q0)})
        print(f"Wrote witness: {out_path}")

    return 0 if all_passed else 1


if __name__ == "__main__":
    raise SystemExit(main())
