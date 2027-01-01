#!/usr/bin/env python3
# ANCHOR NOTE — CORRECTED 2026-08-23. The 2026-06-22 boilerplate that stood
# here had the two anchors INVERTED, in all 13 files carrying it. Measured:
#   • 1.10997858275… is NOT "the RETIRED pre-2026-05-28 proton anchor" — it is
#     the CURRENT proton pin. q_at() returns 1.10997858275138…
#   • "the CURRENT canonical proton q0 is ≈ 1.1099785955573347" named the MUON
#     value; q_at() never returns it.
#   • "q_muon_at() ≈ 1.10997859555418" named the SUPERSEDED (CODATA-2018) muon
#     value; q_muon_at() returns 1.10997859564274… See
#     computations/audits/muon_pin_three_values_probe.py for the three values.
# An agent trusting it would read the two-layer discipline backwards.
#
# What is true: the 1.10997858275… occurrences below ARE the current proton
# pin, and this probe is preserved as-is by design — its cross-anchor
# comparison is the point, so it must NOT be migrated.
"""qbeta_c3_hopf_habiro_profile_probe.py — Step 4 (corrected) probe:
the Q_β c_3 residue A on the **Hopf-link substructure**, via the Step 3
`trace_formal` roots-of-unity machinery (PR #1811).

EXPLORATORY / NEGATIVE — NOT a wire decision and NOT a derivation.

## Why the Hopf link (corrected knot assignment, 2026-06-04)

The fibre-composite-4 implementation spec
(`docs/scope/2026-06-04-fibre-composite4-implementation-spec.md`, Step 4)
verified that the c_3 rung is **NOT** the cinquefoil T(2,5) — that is the
*muon* particle-knot (`lepton_t2n_torus_tower.py`). The structural source
of c_3 is the **Hopf link**: `c_3 = J_Hopf(q=1) = -2`, proven
categorically in
`folio/meqou-standard-model/mass-habiro-plancherel/q-beta-c3-hopf-three-fold-markov.md`
(2-strand sub-braid windings; Facts 1-4). The shared `/25` is a
coincident *fibre constant* `[5]_q²|_{q=1}`, not a shared knot.

So this probe replaces the retired cinquefoil attack with the Hopf one,
and stays at the **fibre / root-of-unity** level (the real-q route is
closed by the 2026-06-04 rigidity falsification — a smooth real-q `f(q)`
cannot track `dc_3/dq ≈ 4.6×10⁶`).

## What it does (uses all three Step-3 primitives)

1. Builds the Hopf-link Jones in ℚ(s) (s = q^½) in the two framings the
   corpus uses, and confirms `classical_limit → -2` for BOTH via the
   Step-3 `classical_limit` — i.e. the new machinery recovers the proven
   `c_3 = J_Hopf(1) = -2` (framing-independent at q=1).
2. Exhibits the clean identity `J_bal = -[2]_q = -quantum_int(4)/quantum_int(2)`
   symbolically (Step-3 `quantum_int`).
3. Maps `habiro_profile(J_bal, N_max)` (Step-3) over the roots of unity:
   the family is REAL and pole-free, and **only N=1 (= q=1) returns -2**
   — the #1811 lesson, now on the Hopf object.
4. Cross-anchor NEGATIVE: shows the bare real-q Hopf framing `J_Hopf(q₀)`
   is RIGID — it reproduces the residue at one anchor scale but cannot
   produce the proton-vs-muon residue spread (q₀ differ by ~1e-8, the
   residues by ~7×). Re-confirms
   `docs/audits/2026-06-04-c3-habiro-3rung-crossanchor-rigidity-falsification.md`
   via the Hopf object.

## Conclusion / Δ_λ-gate

NEGATIVE, bounding. The proven `c_3 = -2` stays the production structural
value (112× residual tightening at N=3, per the Hopf doc). The *residue A*
(the sub-ppm correction beyond -2) is NOT recovered by any single real-q
Hopf framing nor any finite root of unity. The genuine open object is a
**non-trivial cyclotomic (colored-Jones) Habiro element** on the Hopf
substructure whose τ-evaluation gives the residue across anchors — still
open. Nothing is wired; c_3 = -2 unchanged.

## Requires

`pyhecke` (+ `sympy`) for the Step-3 `trace_formal` machinery, and
`mpmath` for the anchor arithmetic. (Unlike the self-contained sibling
`qbeta_composite4_fibre_root_of_unity_probe.py`, this one demonstrates
the pyhecke machinery, so it is not pyhecke-free.)
"""
from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import atomic_write_json  # noqa: E402
import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
_sys.path.insert(0, str(_Path(__file__).resolve().parent))
import _path_bridge as _bridge  # noqa: F401,E402

from decimal import Decimal
import json
import sys
from datetime import datetime, timezone
from pathlib import Path

import sympy as sp
from mpmath import mp, mpf


def _d(x) -> Decimal:
    return Decimal(mp.nstr(x, 25))

from pyhecke.trace_formal import (
    s,
    quantum_int,
    classical_limit,
    eval_at_root_of_unity,
    habiro_profile,
)
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()

# ── Pinned anchor data (verified against the corpus) ──────────────────
# Cross-anchor q₀ + empirical c_3, from
# docs/audits/2026-06-04-c3-habiro-3rung-crossanchor-rigidity-falsification.md
Q0_PROTON = "1.10997858275"     # RETIRED pre-re-pin proton anchor (see top note); kept for this cross-anchor c_3 profile
Q0_MUON = "1.10997859555"       # muon anchor (≈ current proton re-pin too, within ~3e-12)
C3_PROTON = str(__import__("qbeta.qbeta_utils",fromlist=["x"]).c3_proton_extracted(60))           # empirical c_3 at proton anchor
C3_MUON = "-2.0097"             # empirical c_3 at muon anchor
C3_STRUCTURAL = -2              # proven J_Hopf(q=1) = -2 (production)


def _close(a, b, tol=1e-9) -> bool:
    return abs(mp.mpc(a) - mp.mpc(b)) < mp.mpf(str(tol))


def main() -> int:
    # ── 1. Hopf Jones in ℚ(s), two corpus framings ───────────────────
    # balanced: J_bal = -(q + q⁻¹) = -(s² + s⁻²)   [c3_hopf_habiro_analysis.py]
    # writhe  : J_wr  = -q²(1 + q²) = -s⁴(1 + s⁴)   [hopf doc Fact 4]
    J_bal = -(s ** 2 + s ** (-2))
    J_wr = -s ** 4 * (1 + s ** 4)

    cl_bal_sp = sp.simplify(classical_limit(J_bal))
    cl_wr_sp = sp.simplify(classical_limit(J_wr))
    cl_bal = mp.mpc(str(sp.re(sp.N(cl_bal_sp, 50))), str(sp.im(sp.N(cl_bal_sp, 50))))
    cl_wr = mp.mpc(str(sp.re(sp.N(cl_wr_sp, 50))), str(sp.im(sp.N(cl_wr_sp, 50))))
    cl_bal_out = int(cl_bal_sp) if cl_bal_sp.is_integer else mp.nstr(cl_bal.real, 30)
    cl_wr_out = int(cl_wr_sp) if cl_wr_sp.is_integer else mp.nstr(cl_wr.real, 30)
    assert _close(cl_bal, C3_STRUCTURAL), cl_bal
    assert _close(cl_wr, C3_STRUCTURAL), cl_wr

    # ── 2. quantum_int identity: J_bal = -[2]_q = -[4]/[2] ────────────
    # [4]_q/[2]_q = (s⁴-s⁻⁴)/(s²-s⁻²) = s²+s⁻², so J_bal = -that.
    qint_identity = sp.simplify(
        J_bal - (-quantum_int(4) / quantum_int(2))
    )
    assert qint_identity == 0, qint_identity

    # ── 3. habiro_profile of the Hopf object over roots of unity ──────
    # J_bal is a Laurent polynomial in s → pole-free → every N kept.
    # At ζ_N = exp(2πi/N): J_bal = -2cos(2π/N), REAL. Only N=1 (=q=1)
    # gives -2.
    prof = habiro_profile(J_bal, 12)
    prof_serialized = []
    n1_value = None
    only_n1_hits_structural = True
    max_im = mpf(0)
    for N, _ in prof:
        val_sp = eval_at_root_of_unity(J_bal, N, 1, dps=50)
        re_mp = mpf(str(sp.re(val_sp)))
        im_mp = mpf(str(sp.im(val_sp)))
        val_mp = mp.mpc(re_mp, im_mp)
        max_im = max(max_im, abs(im_mp))
        prof_serialized.append({
            "N": N,
            "re": mp.nstr(re_mp, 30),
            "im": mp.nstr(im_mp, 30),
        })
        if N == 1:
            n1_value = re_mp
        elif _close(val_mp, C3_STRUCTURAL):
            only_n1_hits_structural = False
    assert n1_value is not None and _close(n1_value, C3_STRUCTURAL)
    assert only_n1_hits_structural, "a finite root N>1 unexpectedly hit -2"
    # family is real (sin/cos ratios), no imaginary residue
    assert max_im < mpf("1e-12"), max_im
    n1_value_out = int(mp.nint(n1_value)) if abs(n1_value - mp.nint(n1_value)) < mpf("1e-40") else mp.nstr(n1_value, 30)
    max_im_out = mp.nstr(max_im, 30)

    # ── 4. Cross-anchor rigidity NEGATIVE (real-q Hopf framing) ───────
    def j_bal_num(q0_str):
        q0 = mpf(q0_str)
        return -(q0 + 1 / q0)

    jp = j_bal_num(Q0_PROTON)         # J_Hopf(q₀_proton), real-q
    jm = j_bal_num(Q0_MUON)
    res_p = mpf(C3_PROTON) - C3_STRUCTURAL   # empirical residue, proton
    res_m = mpf(C3_MUON) - C3_STRUCTURAL     # empirical residue, muon
    model_res_p = jp - C3_STRUCTURAL          # Hopf real-q residue model
    model_res_m = jm - C3_STRUCTURAL
    empirical_swing = res_p - res_m           # ~ -0.0596 (7× spread)
    model_swing = model_res_p - model_res_m   # ~ 1e-8 (rigid)
    swing_ratio = model_swing / empirical_swing

    # The model residue (~ -0.011) sits near the muon residue but is rigid:
    # it cannot reach the proton residue (~ -0.069). That is the NEGATIVE.
    rigidity_factor = abs(empirical_swing / model_swing)

    # ── witness (self-contained schema, mirrors the sibling probe) ────
    here = Path(__file__).resolve().parent
    assertions = [
        {
            "name": "hopf_classical_limit_is_minus_2_both_framings",
            "computed": [cl_bal_out, cl_wr_out],
            "expected": [C3_STRUCTURAL, C3_STRUCTURAL],
            "passed": _close(cl_bal, C3_STRUCTURAL) and _close(cl_wr, C3_STRUCTURAL),
            "source": "Step-3 classical_limit of both corpus framings of "
                      "J_Hopf (balanced -(q+q⁻¹), writhe -q²(1+q²)) returns -2 "
                      "= the proven c_3 = J_Hopf(q=1) (framing-independent at q=1).",
        },
        {
            "name": "j_bal_equals_minus_quantum_int_4_over_2",
            "computed": int(qint_identity == 0),
            "expected": 1,
            "passed": bool(qint_identity == 0),
            "source": "Symbolic identity J_bal = -[2]_q = "
                      "-quantum_int(4)/quantum_int(2) (Step-3 quantum_int); "
                      "residual simplifies to 0 in ℚ(s).",
        },
        {
            "name": "habiro_profile_real_only_N1_hits_structural",
            "computed": {"n1": n1_value_out, "only_N1": only_n1_hits_structural,
                         "max_im": max_im_out},
            "expected": "only N=1 (=q=1) → -2; family real",
            "passed": bool(only_n1_hits_structural and max_im < mpf("1e-12")
                           and _close(n1_value, C3_STRUCTURAL)),
            "source": "Step-3 habiro_profile(J_bal, 12): the root-of-unity "
                      "family is REAL (max|Im|<1e-12) and pole-free; only N=1 "
                      "(which is q=1) returns -2 — the #1811 lesson on the Hopf "
                      "object. No finite root N>1 reproduces the structural -2.",
        },
        {
            "name": "real_q_hopf_framing_rigid_across_anchors",
            "computed": mp.nstr(rigidity_factor, 30),
            "expected": ">1e6 (rigid)",
            "passed": bool(rigidity_factor > mpf("1e6")),
            "source": "Bare real-q Hopf framing J_Hopf(q₀) swings "
                      f"{_d(1/rigidity_factor):.2e} of the empirical proton-vs-muon "
                      "residue spread → residue A is fibre-level, not real-q. "
                      "Re-confirms docs/audits/"
                      "2026-06-04-c3-habiro-3rung-crossanchor-rigidity-falsification.md.",
        },
    ]
    witness = {
        "engine": "pyhecke.trace_formal",
        "engineVersion": f"sympy-{sp.__version__}+mpmath",
        "computedAt": datetime.now(timezone.utc).isoformat(),
        "computation": "qbeta-c3-hopf-habiro-profile",
        "scriptFile": "qbeta_c3_hopf_habiro_profile_probe.py",
        "tier": "NEGATIVE/exploratory",
        "precisionMetadata": {"compute_dps": 50},
        "assertions": assertions,
        "data": {
            "classical_limit": {
                "J_bal_minus_q_plus_qinv": cl_bal_out,
                "J_wr_minus_q2_1_plus_q2": cl_wr_out,
                "proven_value": C3_STRUCTURAL,
            },
            "quantum_int_identity": "J_bal = -[2]_q = -quantum_int(4)/quantum_int(2)",
            "habiro_profile_J_bal": {
                "N_max": 12,
                "n1_equals_q1_value": n1_value_out,
                "only_N1_hits_structural_minus2": only_n1_hits_structural,
                "max_imaginary_part": max_im_out,
                "samples": prof_serialized,
            },
            "cross_anchor_rigidity": {
                "q0_proton": Q0_PROTON,
                "q0_muon": Q0_MUON,
                "empirical_residue_proton": str(res_p),
                "empirical_residue_muon": str(res_m),
                "model_residue_proton": str(model_res_p),
                "model_residue_muon": str(model_res_m),
                "empirical_swing": str(empirical_swing),
                "model_swing": str(model_swing),
                "swing_ratio_model_over_empirical": mp.nstr(swing_ratio, 30),
                "rigidity_factor": mp.nstr(rigidity_factor, 30),
            },
        },
        "deltaLambdaGate": {
            "fittedForms": False,
            "wiredToProduction": False,
            "productionC3": "c_3 = -2 (proven J_Hopf(1), 112× tightening)",
        },
    }
    witness["allPassed"] = all(a["passed"] for a in assertions)
    out = here / "qbeta-c3-hopf-habiro-profile.witness.json"
    import os as _os, sys as _sys  # noqa: E402 — P30 rollup (bean cmiy)
    _dir = _os.path.dirname(_os.path.abspath(__file__))
    while _dir != _os.path.dirname(_dir) and not _os.path.isdir(_os.path.join(_dir, "substrate")):
        _dir = _os.path.dirname(_dir)
    _sys.path.insert(0, _os.path.join(_dir, "substrate"))
    from witness_base import WitnessBuilder  # noqa: E402
    WitnessBuilder.stamp_staleness_metadata(witness, script_path=__file__, engine="sympy")
    witness["scriptFile"] = _os.path.basename(__file__)
    atomic_write_json(out, witness, indent=2, ensure_ascii=True)

    print("✓ qbeta-c3-hopf-habiro-profile.witness.json")
    print(f"  classical_limit(J_bal) = {_d(cl_bal.real):+.6f}  (proven c_3 = -2)")
    print(f"  classical_limit(J_wr)  = {_d(cl_wr.real):+.6f}  (framing-independent)")
    print(f"  J_bal = -[2]_q = -[4]/[2]  (symbolic identity): OK")
    print(f"  habiro_profile: only N=1 (=q=1) returns -2; max|Im| = {_d(max_im):.1e}")
    print(f"  cross-anchor rigidity factor = {_d(rigidity_factor):.3e}× "
          f"(model swings {_d(1/rigidity_factor):.2e} of empirical) → residue A fibre-level")
    return 0


if __name__ == "__main__":
    sys.exit(main())
