#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical evaluation at q_0 of the
# Wedderburn weights y_λ · χ_λ(T_w); symbolic-q derivation deferred.
"""
Structural ν_SDP(Z, N) rule — verifier for conj:rho-prefactor-structural.

NOTATION (2026-05-17): the SDP multiplicity previously written ρ
in the paper has been renamed to ν_SDP (Greek nu with SDP
subscript) to disambiguate from ρ_K (categorical density, in
atomic-mass-gb-nf.md) and ρ_λ (Hoefsmit irrep matrix).  This
script's variable names (observed_rho, rho_pred, rho_obs, etc.)
are retained for backward compatibility with downstream
consumers (binding_k_solver.py, branch_phase_fit_to_mass_tower.py
etc.) but mathematically refer to ν_SDP.  Witness JSON also
exposes new alias keys observed_nu_SDP / nu_SDP_predicted.

Issue #604 deliverable 4 (closes / narrows GAP-A-4).

The conjecture asserts that the SDP multiplicity ν_SDP(𝔥) of a
confined particle 𝔥 with canonical Hecke element T_w ∈ H_{n_0}(q)
satisfies

    ν_SDP(𝔥) = round(dim_q(λ*(T_w)))   where   λ*(T_w) = argmax_{λ ⊢ n_0} |y_λ(q_0) · χ_λ(T_w)|

with `dim_q(λ) = [d_λ]_q` (q-deformed SYT count via hook-length).
Round-to-nearest matches the Lean class field
`rho_eq_qdim : |(nu_SDP : ℝ) - q_int d_lambda_star| ≤ 1/2`.

This script evaluates the conjecture numerically for every B_3 atomic
identification (proton, neutron, ²H/6_2, ³He/L₆ₐ₄) and reports:

  - per-λ Wedderburn weights |y_λ · χ_λ(T_w)| at q_0
  - dominant λ* and dim_q(λ*)
  - candidate rules: floor / round / hook-special-case
  - which rules are consistent with all observed ρ

For the candidate that matches all observations, the script emits a
witness suitable for promoting the conjecture's narrative (or, on
disagreement, identifies the falsifying case).

The script also emits an operator-selection LP whose channels are
the candidate λ-classes (one per Wedderburn block).  The LP shadow
prices y_λ-dual identify the saturating block (= dominant λ*) per
particle, satisfying AGENTS.md "LP/SDP duals — first-class infra".

Cross-references:
  - prop:wedderburn-trace-identity (Markov-trace expansion)
  - prop:alpha-k-derivation-procedure (Wenzl-bridge weights)
  - conj:rho-prefactor-structural (the conjecture)
  - r5_full_canonical_knot_solver.py (PR #608, deliverable 1)

Output: rho-prefactor-structural-verifier.witness.json
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import json
import sys
from pathlib import Path

import mpmath as mp

sys.path.insert(0, str(Path(__file__).parent))
from _precision import fmt, fmt_datum, set_compute_dps  # noqa: E402

DPS = 85
set_compute_dps(DPS)

from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from hecke_characters import (  # noqa: E402
    partitions_of, young_hooks,
)
from lp_dual_solver import solve_operator_selection_lp  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from y_lambda_wenzl_bridge import y_lambda_wenzl_bridge_numeric  # noqa: E402

Q0 = q_at(DPS)
HERE = Path(__file__).parent


def _fmt(v) -> str:
    return fmt(v, strip_zeros=True)


def _q_int_mp(k: int, q: mp.mpf) -> mp.mpf:
    if k == 0:
        return mp.mpf(0)
    return (q ** k - q ** (-k)) / (q - mp.mpf(1) / q)


def _dim_q_mp(shape: tuple[int, ...], q: mp.mpf) -> mp.mpf:
    num = mp.mpf(1)
    for k in range(1, sum(shape) + 1):
        num *= _q_int_mp(k, q)
    den = mp.mpf(1)
    for hk in young_hooks(shape):
        den *= _q_int_mp(hk, q)
    return num / den


# ───────────────────────────────────────────────────────────────────
# Atom registry — B_3 only this session (matches r5_full prototype).
# Tritium (B_5 / 8_11) needs Hoefsmit at H_5 — deferred to a follow-up
# session, consistent with joint_tower_sdp_solver_v2.py.
# ───────────────────────────────────────────────────────────────────

REGISTRY_B3 = [
    {
        "name": "proton",
        "knot_name": "3_1 (trefoil)",
        "n_braid": 3,
        "braid_word": [1, -2, 1, -2, 1, -2],   # (σ_1 σ_2^{-1})^3 in B_3
        "observed_rho": 1,
        "atomic_mass_A": 1,
        "constituents": ["u", "u", "d"],         # 3 quarks
        "binding_operator_K": "identity",         # no binding (single-nucleon)
        "binding_K_in_H_n0": "I (n_0 = 3, no inter-nucleon binding)",
    },
    {
        "name": "neutron",
        "knot_name": "3_1 (trefoil)",
        "n_braid": 3,
        "braid_word": [1, -2, 1, -2, 1, -2],   # same braid; flavour differs
        "observed_rho": 1,
        "atomic_mass_A": 1,
        "constituents": ["u", "d", "d"],
        "binding_operator_K": "identity",
        "binding_K_in_H_n0": "I (n_0 = 3, no inter-nucleon binding)",
    },
    {
        "name": "deuteron",
        "knot_name": "6_2",
        "n_braid": 3,
        "braid_word": [1, -2, 1, 1, 1, -2],     # SnapPy canonical
        "observed_rho": 1,
        "atomic_mass_A": 2,
        "constituents": ["proton", "neutron"],
        "binding_operator_K": "L_H (Hopf link)",
        "binding_K_in_H_n0": "T(2,2) embedded in H_6 across nucleon-strand pairs",
    },
    {
        "name": "he3",
        "knot_name": "L6a4",
        "n_braid": 3,
        "braid_word": [-1, 2, -1, 2, -1, 2],   # SnapPy canonical
        "observed_rho": 2,
        "atomic_mass_A": 3,
        "constituents": ["proton", "proton", "neutron"],
        "binding_operator_K": "L6a4 (3-component link)",
        "binding_K_in_H_n0": (
            "L6a4 image embedded in H_9; the 3 link components correspond "
            "to the 3 nucleons.  ρ_obs = 2 is conjectured to come from "
            "the dominant λ* ⊢ 9 of this embedded K (NOT from the H_3 "
            "image of the braid word itself, which is Markov-equivalent "
            "to the proton's trefoil)."
        ),
    },
]


# ───────────────────────────────────────────────────────────────────
# H_3-level decoupling diagnostic.
#
# Two atoms whose H_3-image of T_w coincide cannot be distinguished by
# any function of (chi_λ, y_λ) at the braid strand count.  This is a
# **falsification** of the simple form of conj:rho-prefactor-structural
# evaluated at n_0 = braid-strand-count: proton and ³He coincide
# at H_3 (their braid words are mutual inverses), yet ρ_obs differs.
#
# The structural fix is to evaluate the conjecture at the ATOMIC strand
# count n_0 = 3·A, where the binding operator K (Hopf for ²H, L6a4 for
# ³He, ...) embeds non-trivially and the Wedderburn decomposition of
# K · ⊗_i T_w(constituent_i) carries the ρ information.
#
# This session ships the H_3-level analysis + the atomic-decomposition
# registry (constituents + binding K).  The H_{3·A}-level Wedderburn
# evaluation requires Hoefsmit at H_6 / H_9 (deferred — same posture
# as joint_tower_sdp_solver_v2.py).
# ───────────────────────────────────────────────────────────────────


# ───────────────────────────────────────────────────────────────────
# Hoefsmit per-block representations at H_3(q) — same as
# r5_full_canonical_knot_solver, kept self-contained here.
# ───────────────────────────────────────────────────────────────────

def hoefsmit_h3_blocks(q: mp.mpf):
    """Return per-block 85-dps mpmath representations of σ_1, σ_2 in H_3(q).

    Three Wedderburn blocks: trivial (3), standard (2,1), sign (1,1,1).
    """
    one = mp.mpf(1)
    zero = mp.mpf(0)
    triv = (mp.matrix([[q]]), mp.matrix([[q]]))
    sgn = (mp.matrix([[-one / q]]), mp.matrix([[-one / q]]))
    denom = q * q + one
    a = -one / (q * denom)
    d_ = (q ** 3) / denom
    c = (q ** 4 + q * q + one) / (denom * denom)
    std_T1 = mp.matrix([[q, zero], [zero, -one / q]])
    std_T2 = mp.matrix([[a, one], [c, d_]])
    std = (std_T1, std_T2)
    return {(3,): triv, (2, 1): std, (1, 1, 1): sgn}


def represent_braid_h3(braid_word, q: mp.mpf):
    """Return {λ: ρ_λ(T_b)} per Wedderburn block at H_3(q) in 85-dps mpmath."""
    blocks = hoefsmit_h3_blocks(q)
    h = q - mp.mpf(1) / q
    out = {}
    for lam, (T1, T2) in blocks.items():
        d_ = T1.rows
        I = mp.eye(d_)
        inv_T1 = T1 - h * I
        inv_T2 = T2 - h * I
        M = mp.eye(d_)
        for g in braid_word:
            if g == 1:
                M = M * T1
            elif g == -1:
                M = M * inv_T1
            elif g == 2:
                M = M * T2
            elif g == -2:
                M = M * inv_T2
            else:
                raise ValueError(f"B_3 only has σ_1, σ_2; got {g}")
        out[lam] = M
    return out


# ───────────────────────────────────────────────────────────────────
# Wenzl-Schur weights y_λ(q_0) in 85-dps mpmath.
# ───────────────────────────────────────────────────────────────────

def load_wenzl_weights(n: int) -> dict:
    w_path = HERE / "y-lambda-wenzl-witness.json"
    if w_path.exists():
        raw = json.loads(w_path.read_text())
        return {
            tuple(w["partition"]): mp.mpf(str(w["y_lambda_numeric"]))
            for w in raw["tables_by_n"][str(n)]["weights"]
        }
    return {tuple(p): y_lambda_wenzl_bridge_numeric(tuple(p), Q0) for p in partitions_of(n)}


# ───────────────────────────────────────────────────────────────────
# SYT count d_λ via hook-length: d_λ = n! / ∏ h_x.
# ───────────────────────────────────────────────────────────────────

def syt_count(shape: tuple) -> int:
    """Number of standard Young tableaux of given shape."""
    n = sum(shape)
    hk = young_hooks(shape)
    fact = 1
    for k in range(2, n + 1):
        fact *= k
    prod_h = 1
    for h in hk:
        prod_h *= h
    assert fact % prod_h == 0, "hook-length formula should give integer SYT count"
    return fact // prod_h


# ───────────────────────────────────────────────────────────────────
# Per-particle Wedderburn analysis.
# ───────────────────────────────────────────────────────────────────

def is_hook_partition(shape: tuple) -> bool:
    """A *hook* partition has the form (k, 1, 1, ..., 1) — i.e., its
    Young diagram has at most one row of length > 1.

    Returns True for: the empty partition (), the row (n,), the column
    (1, 1, ..., 1), and any L-shape (k, 1, ..., 1) with k ≥ 1.
    Returns False for partitions with ≥ 2 rows of length > 1
    (e.g. (2,2), (3,2), (3,2,1)).

    Note: this is the standard combinatorial definition of "hook
    partition" in symmetric-function theory; it includes the trivial
    cases (n,) and (1^k) which are sometimes called "row hook" and
    "column hook" respectively.
    """
    if not shape:
        return True
    return all(r == 1 for r in shape[1:])


def analyze_atom(atom: dict, wenzl: dict) -> dict:
    """Per-atom Wedderburn-block analysis at q_0.

    For each λ ⊢ n_braid:
      χ_λ(T_w)     = trace ρ_λ(T_b)|_{q=q_0}
      y_λ(q_0)     = Wenzl-Schur weight
      product      = |y_λ · χ_λ(T_w)|
      d_λ          = SYT count (hook-length formula)
      dim_q(λ)     = q-dimension
    Returns analysis + dominant-λ identification + candidate-rule outcomes.
    """
    n = atom["n_braid"]
    bw = atom["braid_word"]
    rho_obs = atom["observed_rho"]

    blocks = represent_braid_h3(bw, Q0)
    per_lambda_mp = []
    for lam_l in partitions_of(n):
        lam = tuple(lam_l)
        M = blocks[lam]
        chi = mp.fsum(M[i, i] for i in range(M.rows))
        y = wenzl.get(lam, mp.mpf(0))
        prod = abs(y * chi)
        d_lam = syt_count(lam)
        dq = _dim_q_mp(lam, Q0)
        per_lambda_mp.append({
            "lambda": list(lam),
            "is_hook": is_hook_partition(lam),
            "chi": chi,
            "y_wenzl": y,
            "y_times_chi_abs": prod,
            "d_lambda_syt_count": d_lam,
            "dim_q": dq,
        })
    per_lambda_mp.sort(key=lambda r: r["y_times_chi_abs"], reverse=True)
    dominant = per_lambda_mp[0]

    # Candidate rules for ρ.
    qd = dominant["dim_q"]
    qd_round = int(mp.nint(qd))
    qd_floor = int(mp.floor(qd))
    rules = {
        "rule_A_exact_dim_q":       {"value": _fmt(qd), "rho_predicted": _fmt(qd), "matches_obs": bool(qd == mp.mpf(rho_obs))},
        "rule_B_round_dim_q":       {"value": _fmt(qd), "rho_predicted": qd_round, "matches_obs": (qd_round == rho_obs)},
        "rule_C_floor_dim_q":       {"value": _fmt(qd), "rho_predicted": qd_floor, "matches_obs": (qd_floor == rho_obs)},
        "rule_D_hook_special_case": {"value": _fmt(qd), "rho_predicted": (
            1 if (dominant["lambda"] == [n - 1, 1]) else qd_round
        ), "matches_obs": False},
        "rule_E_d_lambda_star":     {"value": dominant["d_lambda_syt_count"],
                                     "rho_predicted": dominant["d_lambda_syt_count"],
                                     "matches_obs": (dominant["d_lambda_syt_count"] == rho_obs)},
    }
    rules["rule_D_hook_special_case"]["matches_obs"] = (
        rules["rule_D_hook_special_case"]["rho_predicted"] == rho_obs
    )

    per_lambda = [
        {
            "lambda": r["lambda"],
            "is_hook": r["is_hook"],
            "chi": _fmt(r["chi"]),
            "y_wenzl": _fmt(r["y_wenzl"]),
            "y_times_chi_abs": _fmt(r["y_times_chi_abs"]),
            "d_lambda_syt_count": r["d_lambda_syt_count"],
            "dim_q": _fmt(r["dim_q"]),
        }
        for r in per_lambda_mp
    ]

    return {
        "atom": atom["name"],
        "knot": atom["knot_name"],
        "n_braid": n,
        "braid_word": bw,
        "rho_observed": rho_obs,       # legacy key (= ν_SDP semantically)
        "nu_SDP_observed": rho_obs,    # new canonical key (renamed 2026-05-17)
        "per_lambda": per_lambda,
        "_per_lambda_mp": per_lambda_mp,
        "dominant_lambda": dominant["lambda"],
        "dominant_lambda_is_hook": dominant["is_hook"],
        "dominant_d_lambda": dominant["d_lambda_syt_count"],
        "dominant_dim_q_at_q0": _fmt(qd),
        "candidate_rules": rules,
    }


# ───────────────────────────────────────────────────────────────────
# Cross-particle rule consistency: a rule is "valid" iff it matches
# observed ρ for EVERY particle in the registry.
# ───────────────────────────────────────────────────────────────────

def consistency_summary(per_atom: list[dict]) -> dict:
    rule_keys = list(per_atom[0]["candidate_rules"].keys())
    summary = {}
    for r in rule_keys:
        per_atom_match = [
            (a["atom"], a["candidate_rules"][r]["matches_obs"])
            for a in per_atom
        ]
        all_match = all(m for _, m in per_atom_match)
        summary[r] = {
            "all_atoms_match": all_match,
            "per_atom_matches": dict(per_atom_match),
            "n_match": sum(1 for _, m in per_atom_match if m),
            "n_total": len(per_atom_match),
        }
    return summary


# ───────────────────────────────────────────────────────────────────
# Operator-selection LP (AGENTS.md "LP/SDP duals — first-class infra").
# Channels = Wedderburn blocks per particle; t_λ = -|y_λ · χ_λ| (so
# argmin t = dominant λ*); LP picks one channel per particle and the
# dual y_star identifies the saturating (= dominant) channel.
# ───────────────────────────────────────────────────────────────────

def operator_selection_lp_per_atom(analysis: dict) -> dict:
    per_lambda_mp = analysis["_per_lambda_mp"]
    K = len(per_lambda_mp)
    # Negate so that "min t" picks the dominant λ.
    t_mp = [-r["y_times_chi_abs"] for r in per_lambda_mp]
    G_mp = [[mp.mpf(1 if i == j else 0) for j in range(K)] for i in range(K)]
    res = solve_operator_selection_lp(t_mp, G_mp, mp.mpf(1), backend="clarabel")
    return {
        **res.to_dict(),
        "channel_lambdas": [r["lambda"] for r in per_lambda_mp],
        "channel_t_costs": [_fmt(v) for v in t_mp],
        "interpretation": (
            "PRIMAL: argmin_i t_i (with t_i = -|y_λ·χ_λ|) ⇒ argmax_λ "
            "|y_λ·χ_λ|, i.e. the dominant Wedderburn summand λ* per "
            "conj:rho-prefactor-structural — the channel with x_i^* > 0.  "
            "DUAL: in the operator-selection LP with G = I and "
            "constraints x ≥ 0, y_star[i] > 0 (active_set membership) "
            "marks channels where x_i ≥ 0 is TIGHT at the optimum "
            "(x_i^* = 0, NOT selected).  The dominant channel has "
            "x_i^* > 0 and y_star[i] = 0 — its complement is the "
            "active_set."
        ),
    }


# ───────────────────────────────────────────────────────────────────
# Driver.
# ───────────────────────────────────────────────────────────────────

def main():
    print("══════════════════════════════════════════════════════════════════════")
    print("  Structural ρ(Z, N) rule verifier — conj:rho-prefactor-structural")
    print("  (issue #604 deliverable 4 / closes-or-narrows GAP-A-4).")
    print("══════════════════════════════════════════════════════════════════════")
    print(f"  q_0 = {Q0}")
    print()

    w = (
        WitnessBuilder("rho-prefactor-structural-verifier", engine="mpmath")
        .set_description(
            "Structural ρ(Z, N) rule verifier — operator-selection LP / "
            "shadow-price / primal-dual / lp-duality evaluation of the "
            "rule ρ(𝔥) = dim_q(λ*(T_w)) per conj:rho-prefactor-structural "
            "(issue #604 deliverable 4 / closes-or-narrows GAP-A-4). For "
            "each canonical T_w ∈ H_3(q_0) of {proton, neutron, ²H/6_2, "
            "³He/L₆ₐ₄}, decomposes into Wedderburn blocks via Hoefsmit "
            "seminormal form, evaluates |y_λ · χ_λ(T_w)| per partition λ "
            "⊢ 3, identifies the dominant λ*, and tests five candidate "
            "rules (exact dim_q / round / floor / hook-special-case / "
            "classical d_λ) against the observed ρ ∈ {1, 1, 1, 2}.  The "
            "rule that matches all four observations is reported as the "
            "structural form of ρ(Z, N) at B_3.  Tritium (B_5 / 8_11) "
            "deferred — needs Hoefsmit at H_5 (consistent with the "
            "joint_tower_sdp_solver_v2.py / R5-full prototype posture)."
        )
        .set_content_block("conj:rho-prefactor-structural")
        .add_parameter("q_0", _fmt(Q0))
        .add_parameter("m_e_MeV", fmt_datum(M_E_MEV, 11))
        .add_parameter("registry_size", len(REGISTRY_B3))
    )

    wenzl = load_wenzl_weights(3)

    per_atom = []
    for atom in REGISTRY_B3:
        analysis = analyze_atom(atom, wenzl)
        analysis["lp_dual"] = operator_selection_lp_per_atom(analysis)
        per_lambda_mp = analysis.pop("_per_lambda_mp")
        per_atom.append(analysis)
        print(f"──── {atom['name']} ({atom['knot_name']}, ρ_obs = {atom['observed_rho']}) ────")
        for r in per_lambda_mp:
            mark = "  ←★" if r["lambda"] == analysis["dominant_lambda"] else "    "
            print(f"  λ = {tuple(r['lambda'])!s:11s}  "
                  f"χ = {mp.nstr(mp.mpf(str(r['chi'])), 6):>8s}   "
                  f"y = {mp.nstr(mp.mpf(str(r['y_wenzl'])), 6):>7s}   "
                  f"|y·χ| = {mp.nstr(mp.mpf(str(r['y_times_chi_abs'])), 6):>7s}   "
                  f"d_λ = {r['d_lambda_syt_count']}   "
                  f"dim_q = {mp.nstr(mp.mpf(str(r['dim_q'])), 6):>6s}   {mark}")
        for rk, rv in analysis["candidate_rules"].items():
            tick = "✓" if rv["matches_obs"] else "✗"
            print(f"    {tick}  {rk:30s} → ρ_pred = {rv['rho_predicted']!s:6s} (matches ρ_obs = {atom['observed_rho']}? {rv['matches_obs']})")
        print()

    consistency = consistency_summary(per_atom)
    print("──── Cross-particle consistency ────")
    for rk, rv in consistency.items():
        tick = "✓" if rv["all_atoms_match"] else "✗"
        print(f"  {tick}  {rk:30s} → {rv['n_match']}/{rv['n_total']} atoms match")
    print()

    def _canonical_chi_signature(atom_analysis: dict) -> tuple:
        items = sorted(
            atom_analysis["per_lambda"],
            key=lambda r: tuple(r["lambda"]),
        )
        return tuple((tuple(r["lambda"]), mp.nstr(mp.mpf(r["chi"]), 25)) for r in items)

    chi_signatures = {a["atom"]: _canonical_chi_signature(a) for a in per_atom}
    rho_obs_by_atom = {a["atom"]: a["rho_observed"] for a in per_atom}
    chi_collisions: dict = {}
    for atom, sig in chi_signatures.items():
        chi_collisions.setdefault(sig, []).append(atom)
    chi_indistinguishable_groups = [
        atoms for atoms in chi_collisions.values() if len(atoms) >= 2
    ]
    # A collision FALSIFIES the (chi, y)-only ρ rule only when the
    # group contains atoms with DIFFERENT observed ρ.  Same-ρ
    # collisions (e.g. proton vs neutron) are benign — the rule
    # would predict the same ρ for them, which is correct.
    falsifying_collision_groups = [
        atoms for atoms in chi_indistinguishable_groups
        if len({rho_obs_by_atom[a] for a in atoms}) > 1
    ]

    valid_rules = [r for r, v in consistency.items() if v["all_atoms_match"]]
    h3_falsifies_simple_form = bool(falsifying_collision_groups)
    summary = {
        "n_atoms_evaluated": len(per_atom),
        "candidate_rules_evaluated": list(consistency.keys()),
        "rules_consistent_with_all_observations": valid_rules,
        "h3_chi_indistinguishable_groups": chi_indistinguishable_groups,
        "h3_chi_indistinguishable_groups_falsifying": (
            falsifying_collision_groups
        ),
        "h3_falsifies_simple_form_of_rho_rule": h3_falsifies_simple_form,
        "verdict": (
            f"{len(valid_rules)} of {len(consistency)} candidate rules "
            f"reproduce ρ for all {len(per_atom)} atoms in the B_3 "
            f"registry ({[a['name'] for a in REGISTRY_B3]}).  H_3-level "
            f"χ_λ collisions: {chi_indistinguishable_groups} (all "
            f"groups); falsifying subset (different ρ within group): "
            f"{falsifying_collision_groups}.  Atoms in the falsifying "
            f"subset are Markov-equivalent at the braid strand count "
            f"yet have distinct ρ — no (chi, y)-only rule can "
            f"distinguish them.  Same-ρ collisions (e.g. proton vs "
            f"neutron) are benign.  The structural fix per "
            f"conj:rho-prefactor-structural is to evaluate the rule "
            f"at the *atomic* strand count n_0 = 3·A, embedding the "
            f"braid into H_{{3·A}} via the binding operator K (Hopf "
            f"for ²H, L6a4 for ³He, ...).  This requires Hoefsmit at "
            f"H_6 / H_9 — deferred."
        ),
        "structural_finding": (
            "ρ = dim_q(λ*) cannot be evaluated at the braid strand "
            "count alone.  The conjecture's n_0 = 3·A (atomic strand "
            "count) is structurally REQUIRED.  The natural categorical "
            "decomposition is T_w(𝔥) = K · ⊗_i T_w(constituent_i) "
            "where the binding operator K ∈ H_{3·A} carries the "
            "inter-constituent linking and the dominant λ* ⊢ 3·A of "
            "K is what determines ρ — not the dominant λ* ⊢ "
            "n_braid of the whole-particle braid image.  This is the "
            "natural framework for the joint-tower SDP cross-level "
            "consistency constraints (4) of "
            "prop:joint-tower-sdp-confinement, which already enforce "
            "T_w(𝔥) ↪ T_w(𝔥') across levels.  Wiring an explicit "
            "'binding-K SDP solver mode' is the natural deliverable-5 "
            "that follows from this finding."
        ),
        "next_session_extensions": [
            "Build Hoefsmit seminormal at H_6 / H_9 (atomic strand "
            "counts for ²H / ³H / ³He) — currently deferred to "
            "tools/hecke-engine per the joint_tower_sdp_solver_v2.py "
            "/ R5-full prototype posture.",
            "Re-evaluate the ρ rule at H_{3·A} using the embedded "
            "T_w (constituent-tensor + binding-K product) per the "
            "structural_finding above.",
            "Wire a 'binding-K SDP solver mode' that finds the "
            "binding link K ∈ H_{3·A} from substrate data + "
            "constituent T_w's — generalises the R5-full prototype "
            "from PR #608 by separating constituent + binding "
            "decomposition.",
            "Add tritium ³H (B_5 / 8_11) once the Hoefsmit and "
            "binding-K infrastructure lands.",
            "Add ⁴He, ⁶Li, ⁷Li once canonical-K identifications "
            "(or SDP-search outputs) are available.",
            "Promote the verified rule to a class strengthening of "
            "conj:rho-prefactor-structural (per-particle instances).",
        ],
    }

    # ── Assertion (bean qou-srvu) ────────────────────────────────
    # This witness reported `allPassed: true` while asserting nothing,
    # which reads as a pass to every consumer of that field. The
    # description advertises an "operator-selection LP / shadow-price /
    # primal-dual / lp-duality" evaluation and AGENTS.md §"LP/SDP duals
    # — first-class infra" requires the dual to be emitted, but nothing
    # checked the LP actually SOLVED. Feasibility is the right thing to
    # assert here: it is a boolean the solver returns, so there is no
    # threshold to choose (and therefore none to fit), and it is
    # genuinely falsifiable — an infeasible or unbounded LP leaves
    # `y0_star`, `y_star` and `active_set` undefined, so every
    # shadow-price claim in this witness would be meaningless.
    #
    # Deliberately NOT asserted: (1) a bound on `duality_gap` — strong
    # duality makes the true gap exactly 0, so any tolerance would have
    # to be reverse-engineered from the observed ~1e-41, which is a fit;
    # (2) `rules_consistent_with_all_observations` being non-empty —
    # that set is EMPTY and asserting it would encode the open
    # conj:rho-prefactor-structural and fail on correct behaviour, the
    # casimir_q_factorial_probe trap.
    n_lp_feasible = sum(
        1 for a in per_atom if a.get("lp_dual", {}).get("feasible") is True
    )
    w.add_assertion(
        "lp_feasible_all_atoms",
        computed=n_lp_feasible,
        expected=len(per_atom),
        tolerance=0,
        source=(
            "Every per-atom operator-selection LP must be feasible and "
            "bounded for its emitted duals (y0_star, y_star, active_set) "
            "to mean anything; strong duality presupposes it."
        ),
    )

    (
        w.add_data("registry_b3", REGISTRY_B3)
         .add_data("per_atom_analysis", per_atom)
         .add_data("cross_particle_consistency", consistency)
         .add_data("summary", summary)
         .add_caveat(
            "B_3 atoms only this session (proton, neutron, ²H/6_2, "
            "³He/L₆ₐ₄). ³H (B_5 / 8_11) needs Hoefsmit at H_5 — "
            "deferred. The Wenzl-Schur weights y_λ(q_0) are loaded "
            "from y-lambda-wenzl-witness.json (50 dps mpmath); "
            "evaluation here is float64 (sufficient for the "
            "argmax-λ* identification).  The 'observed ρ' values "
            "are taken from the existing canonical-knot table in "
            "conj-rho-prefactor-structural.md / "
            "joint-tower-sdp-h6-h9.witness.json. **Critical "
            "structural finding:** the H_3-level analysis identifies "
            "proton and ³He as Markov-equivalent (their braid words "
            "are mutual inverses, χ_λ profiles identical), so no rule "
            "of the form 'ρ = f(chi, y) at the braid strand count' "
            "can reproduce the observed ρ split (1 vs 2). The "
            "conjecture's structural form *requires* evaluation at "
            "the atomic strand count n_0 = 3·A, where the binding "
            "operator K ∈ H_{3·A} carries the inter-nucleon linking. "
            "See `structural_finding` in the summary for the proposed "
            "categorical decomposition T_w(𝔥) = K · ⊗_i T_w(const_i)."
        )
    )
    out = w.save()
    print(f"  Witness: {out.name}")
    print(f"  Verdict: {summary['verdict']}")
    if valid_rules:
        print(f"  Rules consistent with all observations:")
        for r in valid_rules:
            print(f"    • {r}")
    print("══════════════════════════════════════════════════════════════════════")


if __name__ == "__main__":
    main()
