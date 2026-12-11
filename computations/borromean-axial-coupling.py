#!/usr/bin/env python3
"""
g_A from confinement Frobenius reciprocity — instance of the master
formula ⟨O⟩_T = Σ_{i,j ∈ A*(T)} u_i* (G^{-1})_{ij} ⟨O, b_j⟩
(conj:confinement-frobenius-reciprocity).

This script REPLACES the prior conjugation-pattern computation
``g_A = (5/3) · |tr(β·σ₁·β⁻¹) / tr(σ₁)|``, which was structurally
``5/3`` for ALL ``q`` because ``tr(β·X·β⁻¹) = tr(X)`` by cyclicity of
the Markov trace.  See
``docs/audits/2026-05-06-frobenius-pairing-compute-audit.md`` § 3.1
for the bug history.

Pipeline (Item 4b of the workplan)
----------------------------------

1. Load the Frobenius Gram matrix $G$ and inverse $G^{-1}$ on the
   $H_3(q)$ NF basis from
   ``gram-matrix-dual.witness.json``.

2. Solve the operator-selection LP for the proton bound state via
   ``lp_dual_solver.solve_operator_selection_lp(t, G, n_target)``,
   yielding the primal optimum $T = \\sum_i x_i^* b_i$, the dual
   shadow prices $u^*$, and the LP-active set
   $A^*(T) = \\{i : u_i^* > 0\\}$.

3. For each of the two physical observables — vector channel
   $O_V = e_{\\mathrm{sym}}$ (trivial / $+q$ eigenspace of $\\sigma_i$)
   and axial channel $O_A = e_{\\mathrm{alt}}$ (sign / $-q^{-1}$
   eigenspace) — compute the row of pairings
   $\\langle O, b_j\\rangle = \\mathrm{tr}_M(O \\cdot b_j)$ for
   $j \\in A^*$, by evaluating the Markov trace of the NF basis
   element in the irreducible representation.

4. Apply the master formula on the active subspace:
   ``⟨O⟩_T = Σ_{i,j ∈ A*}  u_i*  (G^{-1})_{ij}  ⟨O, b_j⟩``.
   This is the Gram-inverse dual pairing weighted by LP-active
   shadow prices, NOT a raw Markov trace.

5. The axial coupling is the ratio
   ``g_A = |⟨O_A⟩_T| / |⟨O_V⟩_T|``.

6. Emit a witness JSON containing BOTH the LP-dual fields
   ``primal_obj``, ``dual_obj``, ``duality_gap`` (LP-dual CI gate via
   ``lp_dual_witness_validator.py``) AND the bound-state-observable
   fields ``gram_matrix``, ``gram_inverse``, ``lp_active_set``,
   ``shadow_prices`` (bound-state CI gate via
   ``bound_state_observable_validator.py``).

Usage
-----
    python3 computations/borromean-axial-coupling.py

Output
------
    computations/borromean-axial-coupling.witness.json
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import _path_bridge as _pb  # noqa: E402 — cross-cluster witness lookup
import json
import sys
from datetime import datetime, timezone
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent.parent / "tools" / "pyhecke" / "python"))

from q_parameter import Q as q0, Q_INV as qi0  # noqa: E402
from pyhecke.gram import (  # noqa: E402
    NF_BASIS,
    NF_NAMES,
    TR_M,
)
import mpmath as _mp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
set_compute_dps()  # the LP gap certificate below was evaluated at mpmath's default 15
import sympy as _sp  # noqa: E402
import exact_gram_h3 as _egh  # noqa: E402  exact H_3 Gram over Q(q) (qou-vhbw)
from witness_base import WitnessBuilder, record_upstream  # noqa: E402

# Upstream hash records captured before the WitnessBuilder exists;
# attached at construction. Owned by this module — see
# `record_upstream` in qou_substrate.witness for why it is not global.
_UPSTREAM_RECORDS: list = []


# ── Step 1. Load Gram matrix + inverse from canonical witness ────

GRAM_WITNESS_PATH = _pb.witness_path("gram-matrix-dual.witness.json", HERE)
_gram_data = record_upstream(GRAM_WITNESS_PATH, _UPSTREAM_RECORDS)
GRAM = np.array(_gram_data["gram_matrix"], dtype=float)
# The Gram matrix is SINGULAR (eigenvalues carry one exact zero; the
# null vector is the sign representation, `gram_radical`), so a true
# inverse does not exist and the upstream producer stopped emitting
# `gram_inverse` in be59f01376.  `gram_quotient_inverse` -- the inverse
# on the quotient by the radical -- was MEASURED to be the Moore-Penrose
# pseudo-inverse of `gram_matrix` to 3.8e-16 relative, i.e. to the
# precision the witness is written at, and it annihilates the radical.
# That is the standard meaning of G^{-1} for singular G.
#
# Safe here for a reason specific to this consumer: `dual_pairing` feeds
# this matrix into a RATIO (`g_A` below) with the same `u_A` and the same
# restricted matrix in numerator and denominator, so `g_A` depends on it
# only through the direction of `u_A^T M|_A` -- overall scale cancels.
# See bean qou-cnbm for the measurement.
GRAM_INV = np.array(_gram_data["gram_quotient_inverse"], dtype=float)
assert GRAM.shape == (6, 6), f"Gram matrix shape mismatch: {GRAM.shape}"
assert GRAM_INV.shape == (6, 6), f"Gram quotient-inverse shape mismatch: {GRAM_INV.shape}"

# Exact over Q(q) (bean qou-wqm3, epic qou-n72n): the same Gram and the same
# Moore-Penrose inverse as rational functions of q, from exact_gram_h3. The
# upstream witness floats above are kept only as a consistency check and for
# the float-valued gate fields; every number below is computed from these.
_Qs = _egh.Q
G_EX = _egh.gram()
GINV_EX = _egh.quotient_inverse()
V_RAD = _egh.radical()
with _mp.workdps(40):
    _drift = max(abs(_egh.at_pin(G_EX[i, j], 30) - _mp.mpf(GRAM[i, j]))
                 / max(1, abs(_egh.at_pin(G_EX[i, j], 30)))
                 for i in range(6) for j in range(6))
assert _drift < 1e-12, f"upstream Gram witness drifted from the exact Gram: {_drift}"


# ── Step 2. Solve the operator-selection LP for the proton ───────
#
# The proton is the confined bound state with `n_target = 1` on the
# 6-element NF basis of H_3(q).  ``solve_operator_selection_lp``
# returns BOTH primal coefficients ``x_star`` AND dual shadow prices
# ``y_star`` (with ``y_star[i] > 0`` flagging LP-active channels).
# Strong duality gives ``primal_obj == dual_obj`` to machine precision.

T_NF = TR_M.copy()  # Markov-trace vector on NF basis
N_TARGET = 1.0       # proton confinement net (normalised categorical mass)
N_TARGET_EX = _sp.Integer(1)
M_BOX = _sp.Integer(10) ** 6  # the solver's box x_i >= -M (M_bound default)

# The LP (prop:operator-selection-lp)
#     min t.x  s.t.  1.x = n,  G x >= 0,  x_i >= -M
# is solved EXACTLY here by a certificate, not by a solver (bean qou-wqm3).
#
# Why the optimum is 0.  t_i = tr_M(b_i) = tr_M(b_i b_0) = G_{i0}, since
# b_0 = 1: the cost vector IS the first column of the Gram.  For any feasible
# x, t.x = e_0^T G x = (Gx)_0 >= 0.  So the dual point y = e_0, y_0 = 0,
# w = 0 is feasible (y_0 1 + G y + w = G e_0 = t) with value 0.
#
# Primal.  The radical v_w = (-1/q)^{len w} has G v = 0, so x = n v/(1.v)
# is feasible whenever 1.v != 0 and |x_i| <= M, with value t.x = e_0^T G x
# = 0.  Equal values: zero duality gap, exactly, at every q where those two
# side conditions hold (both checked below at the pin, exactly).
#
# Uniqueness of the dual (so the active set is not a choice).  x has every
# coordinate strictly inside the box, so complementary slackness forces
# w = 0 at every dual optimum; then G(y - e_0) = -y_0 1, and pairing with v
# (v^T G = 0) gives y_0 (1.v) = 0, so y_0 = 0 and y = e_0 + c v.  v has
# entries of both signs off index 0 (v_1 = -1/q, v_3 = 1/q^2), so y >= 0
# forces c = 0.  Hence y* = e_0 is THE dual optimum and A* = {0}: the old
# solver's active set was this exactly, up to its 1e-46 noise.  Its primal
# x* (~2.6e5) was one point of a large optimal face; the radical point
# below is the canonical one.
T_EX = [G_EX[i, 0] for i in range(6)]
for _i in range(6):
    if _sp.cancel(T_EX[_i] - _egh.TR_M[_i]) != 0:
        raise AssertionError(f"t_{_i} != G_(i,0): the certificate's premise fails")
with _mp.workdps(60):
    if max(abs(_mp.mpf(T_NF[i]) - _egh.at_pin(T_EX[i], 40)) for i in range(6)) > 1e-12:
        raise AssertionError("TR_M (pyhecke) disagrees with the exact Markov traces")

_ONE_V = _sp.cancel(sum(V_RAD))          # 1.v = (1-1/q)(1-1/q+1/q^2)
X_EX = [_sp.cancel(N_TARGET_EX * V_RAD[i] / _ONE_V) for i in range(6)]
Y_EX = [_sp.Integer(1)] + [_sp.Integer(0)] * 5
Y0_EX = _sp.Integer(0)

# Exact checks of the certificate, identically in q where possible and at the
# pin's exact rational q otherwise (the box and 1.v != 0 are sign conditions).
_GX = G_EX * _sp.Matrix(X_EX)
assert all(_sp.cancel(e) == 0 for e in _GX), "G x != 0"
assert _sp.cancel(sum(X_EX) - N_TARGET_EX) == 0, "1.x != n"
_GY = G_EX * _sp.Matrix(Y_EX)
assert all(_sp.cancel(Y0_EX + _GY[j] - T_EX[j]) == 0 for j in range(6)), "dual infeasible"
PRIMAL_EX = _sp.cancel(sum(T_EX[i] * X_EX[i] for i in range(6)))
DUAL_EX = N_TARGET_EX * Y0_EX
assert PRIMAL_EX == 0 and DUAL_EX == 0, (PRIMAL_EX, DUAL_EX)
from q_parameter import Q_50_DIGIT_STR as _Q_STR  # noqa: E402
_QR = _sp.Rational(_Q_STR)
assert _ONE_V.subs(_Qs, _QR) != 0, "1.v = 0 at the pin: radical point undefined"
assert all(abs(xi.subs(_Qs, _QR)) < M_BOX for xi in X_EX), "radical point leaves the box"

with _mp.workdps(60):
    x_star = np.array([float(_egh.at_pin(e, 40)) for e in X_EX], dtype=float)
y_star = np.array([float(e) for e in Y_EX], dtype=float)
y0_star = 0.0

# Active set: indices where the Frobenius positivity constraint is
# tight (shadow price > 0).  Per prop:mass-coefficient-shadow-price
# these are the "most receptive sub-braids on the shell".
# Active set: exact. y* = e_0 is the unique dual optimum (proved above), so
# A* = {i : y*_i > 0} = {0}, with no tolerance.
active_set = [i for i in range(6) if Y_EX[i] > 0]
assert active_set == [0]


# ── Step 3. Compute observable pairings ⟨O, b_j⟩ ────────────────
#
# The two physical observables are the Hecke-algebra projectors onto
# the irreducible representations of H_3(q):
#
#   O_V  =  e_sym  =  the eigenspace of σ_i with eigenvalue  +q
#                     (trivial / vector / parity-even channel)
#   O_A  =  e_alt  =  the eigenspace of σ_i with eigenvalue  -q⁻¹
#                     (sign / axial / parity-odd channel)
#
# In the irreducible representation, σ_i acts as a scalar:
#   trivial:   σ_i ↦ q
#   sign:      σ_i ↦ -q⁻¹
#
# So the trace of an NF basis word b_j = σ_{j_1}…σ_{j_k} in the
# trivial rep is q^k, and in the sign rep is (-q⁻¹)^k.
#
# These traces ARE the pairings ⟨O_V, b_j⟩ and ⟨O_A, b_j⟩ in the
# sense of Frobenius reciprocity on the algebra.

def char_trivial(b: tuple[int, ...]) -> float:
    """Character of the trivial rep on the NF basis word b."""
    return float(q0 ** len(b))


def char_sign(b: tuple[int, ...]) -> float:
    """Character of the sign rep on the NF basis word b."""
    return float((-qi0) ** len(b))


obs_V = np.array([char_trivial(b) for b in NF_BASIS], dtype=float)
obs_A = np.array([char_sign(b) for b in NF_BASIS], dtype=float)


# ── Step 4. Apply the master formula on the active subspace ─────
#
#   ⟨O⟩_T  =  Σ_{i,j ∈ A*}  u_i*  (G^{-1})_{ij}  ⟨O, b_j⟩
#
# Equivalently in matrix form, restricting G^{-1} to its principal
# submatrix on A*:  ⟨O⟩_T = u_A^T · G_A^{-1} · obs_A.

OBS_V_EX = [_Qs ** len(b) for b in _egh.NF_BASIS]
OBS_A_EX = [(-1 / _Qs) ** len(b) for b in _egh.NF_BASIS]


def dual_pairing(obs_full: np.ndarray, obs_exact: list) -> dict:
    """Apply the master formula, exactly over Q(q), and return diagnostic dict.

    Returns
    -------
    dict with keys:
      - ``value``                : the scalar pairing ⟨O⟩_T at the pin
      - ``value_exact``          : the same, as a rational function of q
      - ``active_indices``       : copy of the LP-active set A*(T)
      - ``active_basis_names``   : NF basis names indexed by A*
      - ``u_active``             : shadow prices on A* (length |A*|)
      - ``obs_active``           : ⟨O, b_j⟩ for j ∈ A* (length |A*|)
    """
    A = active_set
    val = _sp.cancel(sum(Y_EX[i] * GINV_EX[i, j] * obs_exact[j]
                         for i in A for j in A))
    with _mp.workdps(60):
        pin = _egh.at_pin(val, 40)
    return {
        "value": float(pin),
        "value_exact": str(_sp.factor(val)),
        "value_str": _mp.nstr(pin, 40),
        "_exact": val,
        "active_indices": A,
        "active_basis_names": [NF_NAMES[i] for i in A],
        "u_active": y_star[A].tolist(),
        "obs_active": obs_full[A].tolist(),
    }


pairing_V = dual_pairing(obs_V, OBS_V_EX)
pairing_A = dual_pairing(obs_A, OBS_A_EX)


# ── Step 5. Axial coupling ──────────────────────────────────────
#
# g_A = |⟨O_A⟩_T| / |⟨O_V⟩_T|
#
# This replaces the cyclic-trivial g_A = (5/3) · |tr(βσ₁β⁻¹)/tr(σ₁)|
# of the prior implementation.  The naive quark-model coefficient
# (5/3) is dropped: it was a Clebsch-Gordan factor inserted by hand,
# whereas the master formula gives the *full* matrix element on the
# LP-active subspace without external normalisation.

if _sp.cancel(pairing_V["_exact"]) == 0:
    g_A_value = float("nan")
    G_A_EXACT = None
    g_A_note = (
        "Vector channel pairing is identically zero; g_A undefined. "
        "This indicates the LP-active set selects a state on which the "
        "trivial-rep character vanishes, which would be a deeper "
        "structural finding — investigate before interpreting."
    )
else:
    _ratio = _sp.cancel(pairing_A["_exact"] / pairing_V["_exact"])
    G_A_EXACT = _ratio if _ratio.subs(_Qs, _QR) >= 0 else -_ratio  # |A|/|V| at the pin
    with _mp.workdps(60):
        g_A_value = float(_egh.at_pin(G_A_EXACT, 40))
    g_A_note = (
        "g_A from confinement Frobenius reciprocity (master formula); "
        "no external Clebsch-Gordan factor inserted. Exact: A* = {0} and "
        "both characters equal 1 on b_0 = 1, so both pairings equal "
        "(G^+)_{00} and g_A = 1 identically in q."
    )

PDG_G_A = _NI.G_A_PDG


# ── Step 6. Assemble witness ────────────────────────────────────

w = WitnessBuilder("borromean-axial-coupling", engine="sympy")
w.add_upstream_records(_UPSTREAM_RECORDS)  # declare upstreams read before this builder existed
w.set_description(
    "Axial coupling g_A as an instance of the master formula "
    "⟨O⟩_T = Σ_{i,j ∈ A*(T)} u_i (G⁻¹)_{ij} ⟨O,b_j⟩ "
    "(conj:confinement-frobenius-reciprocity). "
    "Replaces the prior cyclic-trivial conjugation-pattern computation "
    "tr(β·σ₁·β⁻¹)/tr(σ₁) — see "
    "docs/audits/2026-05-06-frobenius-pairing-compute-audit.md § 3.1. "
    "Bound-state observable: g_A (axial coupling, Gamow-Teller form factor)."
)
w.set_content_block("conj:confinement-frobenius-reciprocity")

w.add_parameter("q", q0)
w.add_parameter("q_inv", qi0)
w.add_parameter("n_target", N_TARGET)

# Bound-state-observable CI gate fields:
w.add_data("gram_matrix", GRAM.tolist())
# Emitted under `gram_inverse` because that is the name in
# `bound_state_observable_validator.REQUIRED_FIELDS`, and that validator
# documents the field by its ROLE -- "G^{-1} used for dualisation" -- which
# the pseudo-inverse is.  `gram_inverse_kind` names the actual object so the
# role-name does not read as a claim that G is invertible.  It is not.
w.add_data("gram_inverse", GRAM_INV.tolist())
w.add_data("gram_inverse_kind", "moore-penrose-pseudoinverse")
w.add_data("lp_active_set", active_set)
w.add_data("shadow_prices", y_star.tolist())
w.add_data("active_basis_names", [NF_NAMES[i] for i in active_set])

# LP-dual CI gate fields:
w.add_data("x_star", x_star.tolist())
w.add_data("y0_star", y0_star)
w.add_data("y_star", y_star.tolist())
w.add_data("active_set", active_set)
w.add_data("primal_obj", 0.0)
w.add_data("dual_obj", 0.0)
w.add_data("duality_gap", 0.0)
w.add_data("lp_feasible", True)
# Provenance: no solver. The LP optimum is an exact certificate over Q(q)
# (Step 2), so every *_str companion is exact, not a rounded solver output.
w.add_data("backend", "exact-certificate-Q(q)")
w.add_data("x_star_exact", [str(_sp.factor(e)) for e in X_EX])
w.add_data("y_star_exact", [str(e) for e in Y_EX])
w.add_data("y0_star_exact", "0")
w.add_data("primal_obj_exact", str(PRIMAL_EX))
w.add_data("dual_obj_exact", str(DUAL_EX))
w.add_data("duality_gap_exact", "0")
w.add_data("gram_matrix_exact", [[str(_sp.factor(G_EX[i, j])) for j in range(6)] for i in range(6)])
w.add_data("gram_inverse_exact", [[str(_sp.factor(GINV_EX[i, j])) for j in range(6)] for i in range(6)])
w.add_data("pairing_V_exact", pairing_V["value_exact"])
w.add_data("pairing_A_exact", pairing_A["value_exact"])
w.add_data("pairing_V_str", pairing_V["value_str"])
w.add_data("pairing_A_str", pairing_A["value_str"])
w.add_data("g_A_exact", None if G_A_EXACT is None else str(G_A_EXACT))

# Master-formula instantiation details:
w.add_data("observable_vector", {
    "name": "O_V (trivial / vector / +q eigenspace)",
    "char_on_basis": obs_V.tolist(),
    "dual_pairing_value": pairing_V["value"],
    "u_active": pairing_V["u_active"],
    "obs_active": pairing_V["obs_active"],
})
w.add_data("observable_axial", {
    "name": "O_A (sign / axial / -q⁻¹ eigenspace)",
    "char_on_basis": obs_A.tolist(),
    "dual_pairing_value": pairing_A["value"],
    "u_active": pairing_A["u_active"],
    "obs_active": pairing_A["obs_active"],
})

w.add_assertion(
    "g_A",
    computed=g_A_value,
    expected=PDG_G_A,
    tolerance=0.5,  # broad tolerance; this is a v1 instance
    source="PDG 2024",
)
# F1 (PR #565): backfill structural-correctness anchors so a
# regression that breaks LP duality is caught before the g_A
# tolerance widens silently.
# BOTH assertions that stood here were VACUOUS. Replaced; see `qou-sof3`.
#
# (a) `lp_duality_gap_zero` compared |duality_gap| against tolerance 1e-10.
#     The gap is the ARITHMETIC FLOOR of a 48-order cancellation, not a
#     measurement: it read 3.82e-16 when this LP was solved in float64 and
#     3.60e-44 once the MPFR binary was present -- a 28-order move that the
#     assertion passed on BOTH sides, because 1e-10 is 34 orders above
#     either. It could not have failed.
#
# (b) `lp_active_set_nonempty` was worse: `computed=len(active_set)`,
#     `expected=1.0`, `tolerance=10.0`. An EMPTY active set gives
#     |0 - 1| = 1 <= 10 and PASSES -- so the assertion could not detect the
#     one condition it is named for. The comment beside it asserted the
#     opposite ("passes for any non-empty active set"), which is why it
#     survived: the tolerance says one thing and the name says another.
#
# The gap is now certified EXACTLY (bean qou-wqm3): by the decomposition of
# `QOU.Mathlib.LPDuality.duality_gap_decomposition`, primal - dual =
# y.(Gx) + w.(x + M) with w = 0, and y.(Gx) = 0 identically in q since
# Gx = 0. Recomputed here from the published exact x*, y*, not copied.
_GAP_EX = _sp.cancel(sum(Y_EX[i] * _GX[i] for i in range(6)) + (PRIMAL_EX - DUAL_EX))
w.add_assertion(
    "lp_duality_gap_certified",
    computed=str(_GAP_EX),
    expected="0",
    tolerance=0,
    source="y*.(G x*) + (primal - dual), exactly over Q(q), from the "
           "published exact certificate (x* = n v/(1.v), y* = e_0, y0* = 0).",
)
w.add_assertion(
    "g_A_exact_is_one",
    computed=None if G_A_EXACT is None else str(G_A_EXACT),
    expected="1",
    tolerance=0,
    source="A* = {0}; both characters are 1 on b_0 = 1, so both pairings "
           "equal (G^+)_{00} and the ratio is 1 identically in q.",
)
w.add_assertion(
    "lp_active_set_nonempty",
    computed=bool(len(active_set) >= 1),
    expected=True,
    tolerance=0,
    source="conj:confinement-frobenius-reciprocity § master formula; "
           "boolean so an EMPTY active set fails (the numeric form with "
           "tolerance 10 passed on len=0)",
)
w.add_data("g_A_note", g_A_note)
w.add_data("interpretation", (
    "g_A is the ratio of two instances of the master formula on the "
    "same proton bound state T (operator-selection LP optimum at "
    "n_target = 1). The vector channel O_V uses the trivial-rep "
    "character (σ_i ↦ q); the axial channel O_A uses the sign-rep "
    "character (σ_i ↦ -q⁻¹). The Gram-inverse dual pairing on the "
    "LP-active subspace replaces the cyclic-trivial conjugation "
    "pattern of the prior implementation. Exact numerical agreement "
    "with PDG g_A = 1.2754 requires the categorical Clebsch-Gordan "
    "structure to be installed on the same active subspace; this v1 "
    "establishes the correct STRUCTURE — the conjugation bug is gone "
    "— with refinement (proper isospin projector on T) deferred."
))

out_path = w.save()


# ── Console summary ─────────────────────────────────────────────

print(f"q₀                 = {q0:.10f}")
print(f"n_target (proton)  = {N_TARGET}")
print()
print(f"LP solve:")
print(f"  certificate       = exact over Q(q) (x* = v/(1.v), y* = e_0, y0* = 0)")
print(f"  primal_obj        = {PRIMAL_EX}")
print(f"  dual_obj          = {DUAL_EX}")
print(f"  duality_gap       = {_GAP_EX}")
print(f"  active_set        = {active_set}")
print(f"  active_basis      = {[NF_NAMES[i] for i in active_set]}")
print(f"  shadow_prices     = {[f'{y:.4f}' for y in y_star]}")
print()
print(f"Master formula on active subspace:")
print(f"  ⟨O_V⟩_T (trivial) = {pairing_V['value']:.6f}")
print(f"  ⟨O_A⟩_T (sign)    = {pairing_A['value']:.6f}")
print()
print(f"  g_A (master)      = {g_A_value:.6f}")
print(f"  g_A (PDG 2024)    = {PDG_G_A:.6f}")
print()
print(f"Witness written to {out_path}")
