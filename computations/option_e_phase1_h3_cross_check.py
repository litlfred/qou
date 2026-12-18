#!/usr/bin/env python3
"""option_e_phase1_h3_cross_check.py — Option E Phase 1 H_3 cross-check.

Verifies that the per-block Hoefsmit-seminormal data from
`gram_matrix_seminormal_block` reassembles to the published H_3 NF-basis
6×6 Gram matrix from
`tools/pyhecke/python/pyhecke/gram.py` (`G` and `TR_M`).

**Wedderburn isomorphism cross-check** at H_3:

    tr_M(b_i · b_j) = Σ_{λ ⊢ 3} y_λ · tr(ρ_λ(b_i) · ρ_λ(b_j))

where:
- {b_0, ..., b_5} is the H_3 NF basis {1, σ_1, σ_2, σ_1σ_2, σ_2σ_1, σ_1σ_2σ_1}
  (= {γ, σ₀, σ₁, L₊, L₋, e⁻} in `pyhecke.gram` naming)
- λ ∈ {(3), (2,1), (1,1,1)}, dim_λ ∈ {1, 2, 1}
- y_λ = Jones-Markov weights at q_0 (derived by solving the Wedderburn
  linear system from known TR_M values)
- ρ_λ(b) = Hoefsmit-seminormal block representation of b

The cross-check produces:
1. y_λ at H_3 solved from TR_M ↔ per-block χ_λ system
2. The 6×6 reassembled Gram G_reassembled[i, j]
3. The 6×6 published Gram G_NF[i, j] from pyhecke.gram (numerical at q_0)
4. Max |G_reassembled − G_NF| per entry

Everything is exact (qou-qyks, 2026-12-11): ρ_λ is the symbolic Hoefsmit form
over Q(q)(√·); every trace used lies in Q(q). The 6×3 Wedderburn system is
solved exactly over Q(q) (it is consistent: three rows fix y_λ, the other
three are identities), and the 36 residuals G_reassembled − G_NF are reduced
to 0 as rational functions of q, so the check holds for every q, not just at
q_0. The published side G_NF is rebuilt over Q(q) from the same NF
structure constants and Markov weights as `pyhecke.gram` (Convention D,
z = q³/(q²+1)); it is checked against `pyhecke.gram.gram_matrix_mp` at q_0.
Values at q_0 are written at 80 digits. No float64 enters the value path.

Exact result: y_(3) = (q⁴+1)/(q²+1)², y_(2,1) = q²/(q²+1)², y_(1,1,1) = 0.
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import _path_bridge as _pb  # noqa: E402 — cross-cluster witness lookup
import json
import sys
from pathlib import Path

import mpmath as mp
import sympy as sp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent.parent / "tools" / "pyhecke" / "python"))

from _precision import set_compute_dps  # noqa: E402

set_compute_dps()  # canonical compute precision per qou_substrate.precision

from gram_matrix_seminormal_n import (  # noqa: E402
    _hoefsmit_with_module_q,
    partitions_of_descending,
)
from hoefsmit_symbolic import Q as Q_SYM  # noqa: E402
from _precision import fmt  # noqa: E402
from witness_base import WitnessBuilder, record_upstream  # noqa: E402

# Upstream hash records captured before the WitnessBuilder exists;
# attached at construction. Owned by this module — see
# `record_upstream` in qou_substrate.witness for why it is not global.
_UPSTREAM_RECORDS: list = []

# Canonical NF-basis Gram (50-dps, no float64) + names from pyhecke.gram
from pyhecke.gram import gram_matrix_mp  # noqa: E402
from pyhecke.gram import NF_BASIS, NF_NAMES  # noqa: E402


# Take q0 from `q_parameter`, NOT by reading the pin witness directly.
#
# This cross-check compares a q0-REASSEMBLED Gram matrix against the PUBLISHED
# `pyhecke.gram` table. Both sides must sit on the same pin or the comparison
# measures the pin gap instead of the reassembly.
#
# Reading `q-pinning-50-digit.witness.json` for the value BYPASSES THE MANIFEST
# ENTIRELY: that witness is the muon anchor DEFINITION, so this producer took
# the muon q0 no matter what any manifest said, while `pyhecke.gram` follows
# the resolved pin. Under the old manifest both happened to be muon and the
# check passed by coincidence. The 2026-08-19 proton migration moved
# `pyhecke.gram` and left this line behind, and the check began failing at
# ~1.6e-8 -- the order of the 11.5 ppb mu-p gap, which is the straddle
# signature rather than a reassembly error.
#
# AGENTS.md: "move the WHOLE quantity to proton rather than leaving one input
# on each layer." `q_parameter` is the accessor that respects the manifest;
# the witness is still recorded as an upstream for provenance.
Q_PIN = _pb.witness_path("q-pinning-50-digit.witness.json", HERE)
record_upstream(Q_PIN, _UPSTREAM_RECORDS)   # provenance only — NOT the value
from q_parameter import Q_50_DIGIT_STR as _Q50  # noqa: E402
WORK_DPS = 100
SERIAL_DIGITS = 80
GRAM_MP_DPS = 50
Q0_SYM = sp.Rational(_Q50)   # the pin's decimal string, exactly

# NF basis indexing: σ_1 = matrices[0], σ_2 = matrices[1] in Hoefsmit
# convention. The pyhecke.gram NF_BASIS uses {γ=1, σ_0, σ_1, L_+, L_-, e^-}
# where σ_0/σ_1 (pyhecke) = σ_1/σ_2 (algebra).
# NF basis as products of σ_1, σ_2:
NF_AS_PRODUCTS = [
    [],            # b_0 = 1
    [1],           # b_1 = σ_1   (pyhecke σ_0)
    [2],           # b_2 = σ_2   (pyhecke σ_1)
    [1, 2],        # b_3 = σ_1 σ_2 = L_+
    [2, 1],        # b_4 = σ_2 σ_1 = L_-
    [1, 2, 1],     # b_5 = σ_1 σ_2 σ_1 = e^-  (longest word in S_3)
]


# NF structure constants of H_3 (pyhecke.gram `_hm_mp`, c = 1, d = 0),
# over Q(q): right-multiplying NF element `src` by σ_gen gives Σ coef·b_tgt.
_H = Q_SYM - 1 / Q_SYM
_NF_RIGHT_MUL = {
    0: [(0, [(1, 1)]), (1, [(1, _H), (0, 1)]), (2, [(3, 1)]),
        (3, [(3, _H), (2, 1)]), (4, [(5, 1)]), (5, [(5, _H), (4, 1)])],
    1: [(0, [(2, 1)]), (1, [(4, 1)]), (2, [(2, _H), (0, 1)]),
        (3, [(5, 1)]), (4, [(4, _H), (1, 1)]), (5, [(5, _H), (3, 1)])],
}
_Z = Q_SYM ** 3 / (Q_SYM ** 2 + 1)                       # Convention D
TR_M_SYM = [sp.Integer(1), _Z, _Z, _Z ** 2, _Z ** 2, _H * _Z ** 2 + _Z]


def nf_of_word_sym(word):
    nf = [sp.Integer(1)] + [sp.Integer(0)] * 5
    for g in word:
        out = [sp.Integer(0)] * 6
        for src, tgts in _NF_RIGHT_MUL[g]:
            for tgt, co in tgts:
                out[tgt] += nf[src] * co
        nf = out
    return nf


def gram_nf_sym():
    """G_NF[i][j] = tr_M(b_i·b_j) over Q(q)."""
    return [[sp.cancel(sum(c * t for c, t in zip(
        nf_of_word_sym(NF_BASIS[i] + NF_BASIS[j]), TR_M_SYM)))
        for j in range(6)] for i in range(6)]


def matrix_for_word(sigmas, word_1based, dim):
    """ρ_λ(σ_{k_1} · σ_{k_2} · ... · σ_{k_m}), symbolic."""
    M = sp.eye(dim)
    for k in word_1based:
        M = M * sigmas[k - 1]
    return M


def _rat(e):
    """Reduce an element of Q(q)(√·) known to lie in Q(q)."""
    r = sp.cancel(sp.radsimp(sp.expand(e)))
    if r.free_symbols - {Q_SYM} or r.has(sp.Pow) and any(
            p.exp.is_Rational and not p.exp.is_Integer for p in r.atoms(sp.Pow)):
        raise ValueError(f"trace left Q(q): {r}")
    return r


def _at_q0(e):
    """Evaluate a rational function of q at the pin, WORK_DPS digits."""
    return sp.N(e.subs(Q_SYM, Q0_SYM), WORK_DPS)


def _s(e):
    with mp.workdps(WORK_DPS):
        return fmt(mp.mpf(str(_at_q0(e))), dps=SERIAL_DIGITS)


def main() -> None:
    # Witness builder created up front so durationMs measures actual
    # solve/reassembly time, not just JSON serialisation.
    w = WitnessBuilder(name="option-e-phase1-h3-cross-check", engine="python")
    w.add_upstream_records(_UPSTREAM_RECORDS)  # declare upstreams read before this builder existed
    w.set_description(
        "Option E Phase 1 cross-check: verify that the per-block "
        "Hoefsmit-seminormal data from `gram_matrix_seminormal_block` "
        "reassembles to the published H_3 NF-basis 6×6 Gram from "
        "pyhecke.gram via the Wedderburn isomorphism "
        "tr_M(b_i·b_j) = Σ_λ y_λ · tr(ρ_λ(b_i)·ρ_λ(b_j))."
    )

    print("=" * 78)
    print(f"Option E Phase 1 — H_3 NF-basis Gram cross-check, exact over Q(q); q_0 = {_Q50[:14]}")
    print("=" * 78)
    print()

    lams = list(partitions_of_descending(3))
    rho = {}
    for lam in lams:
        sigmas, dim = _hoefsmit_with_module_q(lam)
        rho[lam] = [matrix_for_word(sigmas, w, dim) for w in NF_AS_PRODUCTS]
        print(f"  λ = {lam}: dim = {dim}")
    print()

    # Wedderburn system TR_M[i] = Σ_λ y_λ χ_λ(b_i), exactly over Q(q).
    chi = sp.Matrix(6, 3, lambda i, j: _rat(rho[lams[j]][i].trace()))
    ys = sp.symbols("y0:3")
    sols = sp.solve([sum(chi[i, j] * ys[j] for j in range(3)) - TR_M_SYM[i]
                     for i in range(6)], ys, dict=True)
    if len(sols) != 1 or set(sols[0]) != set(ys):
        raise RuntimeError(f"Wedderburn system not uniquely solvable: {sols}")
    y_lambda = [sp.factor(sols[0][y]) for y in ys]
    print("  Wedderburn weights y_λ over Q(q) (exact solve, consistent 6×3):")
    for lam, y in zip(lams, y_lambda):
        print(f"    y_{lam} = {y}")
    print()

    # Reassemble and compare as rational functions of q.
    G_nf = gram_nf_sym()
    G_re = [[_rat(sum(y_lambda[k] * (rho[lams[k]][i] * rho[lams[k]][j]).trace()
                      for k in range(3))) for j in range(6)] for i in range(6)]
    residual = [[sp.cancel(G_re[i][j] - G_nf[i][j]) for j in range(6)]
                for i in range(6)]
    n_nonzero = sum(1 for row in residual for r in row if r != 0)
    print(f"  Residual entries not identically 0 in Q(q): {n_nonzero} of 36")

    # Tie the Q(q) Gram to pyhecke's published 50-dps Gram at q_0.
    G_pub = gram_matrix_mp(dps=GRAM_MP_DPS)
    with mp.workdps(WORK_DPS):
        pub_gap = max(abs(mp.mpf(str(_at_q0(G_nf[i][j]))) - G_pub[i][j])
                      for i in range(6) for j in range(6))
        pub_ok = pub_gap < mp.mpf(10) ** (-(GRAM_MP_DPS - 5))
        print(f"  max |G_NF(Q(q)) at q_0 − pyhecke.gram_matrix_mp| = "
              f"{mp.nstr(pub_gap, 5)}  ({'✓' if pub_ok else '✗'}, gate 1e-{GRAM_MP_DPS - 5})")
    print()
    for i in range(6):
        for j in range(i, 6):
            print(f"  G[{NF_NAMES[i]:>3},{NF_NAMES[j]:>3}] = {G_nf[i][j]}"
                  f"  ≈ {mp.nstr(mp.mpf(str(_at_q0(G_nf[i][j]))), 16)}")
    print()
    ok = n_nonzero == 0 and pub_ok
    print(f"  Verdict: {'✓ PASS' if ok else '✗ FAIL'}  (exact identity in Q(q))")
    print()

    w.add_data("q_0", _Q50)
    w.add_data("method", "exact over Q(q): symbolic Hoefsmit blocks, exact "
               "6x3 Wedderburn solve, residuals reduced to 0 as rational "
               "functions; values at q_0 written at 80 digits")
    w.add_data("nf_basis_names", list(NF_NAMES))
    w.add_data("y_lambda_rational_function",
               {str(lam): str(y) for lam, y in zip(lams, y_lambda)})
    w.add_data("y_lambda_solved",
               {str(lam): _s(y) for lam, y in zip(lams, y_lambda)})
    w.add_data("G_reassembled", [[_s(e) for e in row] for row in G_re])
    w.add_data("G_published", [[fmt(e, dps=GRAM_MP_DPS) for e in row]
                               for row in G_pub])
    w.add_data("residual_matrix_rational_function",
               [[str(r) for r in row] for row in residual])
    with mp.workdps(WORK_DPS):
        w.add_data("published_gram_max_abs_gap_at_q0", fmt(pub_gap, dps=10))
    w.add_assertion(
        "h3_nf_gram_reassembly_residual_identically_zero",
        computed=n_nonzero,
        expected=0,
        tolerance=0,
        source="Σ_λ y_λ · tr(ρ_λ(b_i)·ρ_λ(b_j)) − tr_M(b_i·b_j) reduces to 0 "
               "in Q(q) for all 36 (i, j): exact, for every q",
    )
    w.add_assertion(
        "h3_nf_gram_matches_pyhecke_gram_matrix_mp_at_q0",
        computed=1 if pub_ok else 0,
        expected=1,
        tolerance=0,
        source=f"Q(q) Gram at q_0 agrees with pyhecke.gram.gram_matrix_mp "
               f"({GRAM_MP_DPS} dps) to < 1e-{GRAM_MP_DPS - 5}",
    )
    w.save()
    print("Witness saved: option-e-phase1-h3-cross-check.witness.json")
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
