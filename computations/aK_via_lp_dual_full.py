#!/usr/bin/env python3
"""Item B (B.1a-rev.4) — full LP-dual extraction for a_K.

Solves the operator-selection LP per
[`prop:mass-coefficient-shadow-price`](../../folio/quantum-observable-universe/braids-and-knots/mass-coefficient-shadow-price.md)
explicitly via `lp_dual_solver.solve_operator_selection_lp` and
reads off the literal dual variables `u_λ*`.

## LP setup (per-atom)

For each atom (Z, N) with n = 3A strands:

  Basis: Wedderburn projectors {π_λ : λ ⊢ n}
  t_λ = w_λ · χ^λ(W_atom)      (Markov trace of π_λ-projected atom braid)
  G_λλ' = w_λ · δ_λλ'           (block-diagonal Frobenius Gram)
  n_target = |tr_M(W_atom)|     (target categorical mass)

The LP becomes:
  min Σ_λ x_λ · w_λ · χ^λ
  s.t.  Σ_λ x_λ = 1   (net normalisation)
        x_λ · w_λ ≥ 0  (Frobenius positivity per block)

Note: the second constraint is automatically satisfied for x_λ ≥ 0
since w_λ ≥ 0 (Plancherel-like weights at q_0 — verified
empirically in chi-cache). So the LP reduces to a 1-constraint
problem with d=n_partitions variables.

The dual variables u_λ^* satisfy complementary slackness:
  u_λ^* · (w_λ · x_λ*) = 0
i.e. u_λ^* > 0 iff x_λ^* = 0 (block is binding-active).

## Output

Witness `a-K-via-lp-dual-full.witness.json` with required LP-dual
fields per AGENTS.md §LP/SDP duals.
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import _path_bridge as _pb  # noqa: E402 — cross-cluster witness lookup
import json
import sys
from pathlib import Path

import numpy as np
import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from witness_base import WitnessBuilder, record_upstream  # noqa: E402

# Upstream hash records captured before the WitnessBuilder exists;
# attached at construction. Owned by this module — see
# `record_upstream` in qou_substrate.witness for why it is not global.
_UPSTREAM_RECORDS: list = []
from lp_dual_solver import provenance, solve_operator_selection_lp  # noqa: E402
from _precision import set_compute_dps, fmt  # noqa: E402

set_compute_dps(85)

Q_PIN = _pb.witness_path("q-pinning-50-digit.witness.json", HERE)
# 🛑 PROTON PIN (migrated 2026-08-29, bean `qou-cds3`). AGENTS.md
# §"q₀ anchor convention": the experimental (proton) anchor is the default
# for all production compute, and the owner authorisation recorded there
# covers this sweep ("we want proton unless for an explicit reason ... fix
# all, even if not visible").
#
# This read `q-pinning-50-digit.witness.json` -> `derived_50_digit.q`, the
# MUON value, which NO manifest entry and NO `QOU_Q0_ANCHOR` could reach: a
# direct read of the anchor-defining witness computes at muon whatever the
# configuration says. The two pins differ by 11.54 ppb, the μ–p substrate
# tension itself.
#
# The upstream record is KEPT — that witness remains the canonical 3-CAL
# (muon) pin document, it is simply no longer the source of this
# computation's q₀. Idiom copied from `alpha/alpha_k_jones_markov_h12.py`.
record_upstream(Q_PIN, _UPSTREAM_RECORDS)
from q_parameter import Q_50_DIGIT_STR as _Q50_PROTON  # noqa: E402
Q = mp.mpf(_Q50_PROTON)
H = Q - mp.mpf(1) / Q

ATOM_CHI = {
    "proton":   (1, 0, 3,  "chi-proton-h3-at-q0-50dps.witness.json"),
    "neutron":  (0, 1, 3,  "chi-neutron-h3-at-q0-50dps.witness.json"),
    "deuteron": (1, 1, 6,  "chi-deuteron-h6-at-q0-50dps.witness.json"),
    "tritium":  (1, 2, 9,  "chi-tritium-h9-at-q0-50dps.witness.json"),
    "helium-3": (2, 1, 9,  "chi-helium-3-h9-at-q0-50dps.witness.json"),
    "helium-4": (2, 2, 12, "chi-helium-4-h12-at-q0-50dps.witness.json"),
}


def conjugate_partition(lam: list[int]) -> list[int]:
    if not lam:
        return []
    return [sum(1 for p in lam if p > i) for i in range(lam[0])]


def is_self_conjugate(lam: list[int]) -> bool:
    return lam == conjugate_partition(lam)


def content_sum(lam: list[int]) -> int:
    return sum(j - i for i, part in enumerate(lam) for j in range(part))


def a_K_closed(A: int) -> float:
    """Closed-form BW per conjecture Step 4."""
    h = float(H)
    if A == 1: return 1.0
    if A == 2: return 1.0 + h
    if A == 3: return 1.0 - h * h
    if A == 4: return (1.0 - h * h) ** 2
    return float("nan")


def _a_K_closed_mpf(A: int):
    """``a_K_closed`` carried in mpf (the float version stays for the full arm)."""
    h = mp.mpf(H)
    if A == 1: return mp.mpf(1)
    if A == 2: return 1 + h
    if A == 3: return 1 - h * h
    if A == 4: return (1 - h * h) ** 2
    return None


def _exact_quotient_row(r: dict) -> dict:
    """Serialise a quotient-arm row without raw float64 (NO-FLOAT64 rule).

    The solver returns each value twice, as a float and as an MPFR string
    (``*_str``). The quotient arm publishes the string: float fields are
    replaced by their ``*_str`` twin, and ``a_K`` / ``dual_vs_C_ppm`` are
    recomputed in mpf from those strings. The full arm is left as it was.
    """
    if "error" in r:
        return r
    out = dict(r)
    for k in ("y0_star", "primal_obj", "dual_obj", "duality_gap",
              "chirality_dual_sum", "self_conjugate_dual_sum",
              "x_star", "y_star"):
        if out.get(k + "_str") is not None:
            out[k] = out[k + "_str"]
    out["u0_star"] = out.get("y0_star_str", out.get("u0_star"))
    out["per_partition"] = [
        {**p, **{k: p[k + "_str"] for k in ("x_star", "u_lambda_star")
                 if p.get(k + "_str") is not None}}
        for p in r["per_partition"]]
    y0 = mp.mpf(out["y0_star_str"])
    chir = mp.mpf(out["chirality_dual_sum_str"])
    if abs(y0) > mp.mpf("1e-12"):
        ak = 1 + chir / abs(y0)
        out["a_K_via_lp_dual"] = mp.nstr(ak, 50)
        akc = _a_K_closed_mpf(r["A"])
        out["a_K_C_closed"] = mp.nstr(akc, 50) if akc is not None else None
        out["dual_vs_C_ppm"] = (mp.nstr((ak / akc - 1) * 10**6, 30)
                                if akc is not None else None)
    else:
        akc = _a_K_closed_mpf(r["A"])
        out["a_K_C_closed"] = mp.nstr(akc, 50) if akc is not None else None
    return out



# ── Unidentified dual coordinates: publish intervals (owner ruling 2026-11-25)
#
# Owner ruling, card 3 on bean `qou-fu8c`, answer "1 intervals": a dual value
# the LP leaves undetermined is published as an INTERVAL, not as whatever point
# the solver happened to return.
#
# Why the LP leaves some undetermined (probe `probes/ak_lp_dual_face/`, exact
# rational simplex, PR #9420): `G = diag(|c|)`, so on a row with
# `c_lambda = y_lambda * chi^lambda = 0` the dual `u_lambda` appears in no dual
# constraint and not in the dual objective. Its only constraint is its own bound
# `u_lambda >= 0`, so it ranges over [0, +inf) on the optimal dual face. The
# 2026-11-24 move of those values by exactly x1e-4 (#9395) was the solver
# picking a different point of that face. On `c != 0` rows `u = 1` is
# identified, as are `y0_star` (= 0), the degeneracy flag and `a_K` (null).
#
# The primal is degenerate the same way: with k >= 2 zero-cost rows the mass may
# sit on any of them, so each such `x_lambda` ranges over [-M, n + M(k-1)]
# (the solver's box `x >= -M`, `n = tr_M`). With k = 1 it is identified, x = n.
UNIDENTIFIED_DUAL = ["0", "+inf"]
M_BOUND = mp.mpf(10) ** 6  # passed to the solver explicitly so the interval's M is the solver's

# Under convention D every weight with l(lambda) >= 3 is EXACTLY zero:
# `QOU.SchurWeyl.ocneanuWeight_conventionD_eq_zero_of_three_rows` (sorry-free,
# general n, any field with q^2 + 1 != 0; bean `qou-u2jg`). The helium-4 chi
# cache was computed at 50 dps and carries residues of 1e-73 .. 1e-149 there
# instead of exact zeros (the other five caches, at 80 dps, carry 0.0). Those
# rows are therefore set to exact zero here, on the strength of the theorem,
# and the dropped residue is reported per atom (`l3_residue_*`), not hidden.
# A residue above this guard would not be residue, and the producer refuses.
CONVENTION_D_WEIGHT_FAMILY = "markov_y_lambda_convention_D"
L3_RESIDUE_GUARD = mp.mpf(10) ** -40


def _dual_sum_companions(per_partition) -> dict:
    """50-dps companions for the two `u_lambda_star` sums, when available.

    Summed over IDENTIFIED rows only (owner ruling 2026-11-25, see
    `UNIDENTIFIED_DUAL` below): an unidentified row carries
    `u_lambda_star_str = None` and `is_active = None`, and is skipped.
    """
    if not any(r.get("u_lambda_star_str") is not None for r in per_partition):
        return {}
    with mp.workdps(50):
        chi = mp.mpf(0)
        sc = mp.mpf(0)
        for r in per_partition:
            s = r.get("u_lambda_star_str")
            if s is None or not r.get("u_identified") or not r.get("is_active"):
                continue
            v = mp.mpf(s)
            if r.get("self_conjugate"):
                sc += v
            else:
                chi += v
        return {
            "chirality_dual_sum_str": mp.nstr(chi, 50),
            "self_conjugate_dual_sum_str": mp.nstr(sc, 50),
        }


def solve_atom_lp(atom: str, quotient: bool = False) -> dict:
    """Build + solve the per-atom operator-selection LP, return full witness.

    ``quotient=True`` is the two-row quotient arm (owner card 2026-12-27,
    bean ``qou-kvs7``: "Add a quotient arm, keep both"): the same LP, posed
    only on the rows with ``l(lambda) <= 2``. Under convention D the rows with
    ``l(lambda) >= 3`` span the radical (their weights are exactly zero), and
    on the full set they absorb the mass at zero cost, which is the degeneracy
    of ``qou-fu8c``. The full arm (``quotient=False``) is unchanged.
    Predictions: ``computations/probes/ak_lp_quotient_arm/PREREGISTRATION.md``.
    """
    Z, N, n, fname = ATOM_CHI[atom]
    A = Z + N
    data = json.loads((HERE / fname).read_text())
    # Keep substrate values at mpmath precision through the LP solve.
    # Drop the outer float() — was flagged by compute_no_mpf_to_float_cast.
    tr_M_atom = mp.mpf(data["tr_M_at_q0"])

    # Build LP arrays from chi-cache.
    partitions = []
    y_lams = []
    chi_lams = []
    contribs = []
    conv_D = data.get("weight_family") == CONVENTION_D_WEIGHT_FAMILY
    l3_residue_max = mp.mpf(0)
    l3_residue_rows = 0
    for row in data["by_partition"]:
        lam = list(row["partition"])
        partitions.append(lam)
        y_l = mp.mpf(row["y_lambda"])
        c_l = mp.mpf(row["contribution"])
        if conv_D and len(lam) >= 3 and (y_l != 0 or c_l != 0):
            res = max(abs(y_l), abs(c_l))
            if res > L3_RESIDUE_GUARD:
                raise ValueError(
                    f"{atom}: l(lambda)>=3 row {lam} carries |value| "
                    f"{mp.nstr(res, 5)} > {mp.nstr(L3_RESIDUE_GUARD, 2)} in a "
                    "convention-D cache; that is not residue, refusing to zero it")
            l3_residue_max = max(l3_residue_max, res)
            l3_residue_rows += 1
            y_l = mp.mpf(0)
            c_l = mp.mpf(0)
        y_lams.append(y_l)
        chi_lams.append(mp.mpf(row["chi_lambda"]))
        contribs.append(c_l)

    if quotient:
        keep = [i for i, lam in enumerate(partitions) if len(lam) <= 2]
        partitions = [partitions[i] for i in keep]
        y_lams = [y_lams[i] for i in keep]
        chi_lams = [chi_lams[i] for i in keep]
        contribs = [contribs[i] for i in keep]

    d = len(partitions)
    # t_λ = y_λ · χ^λ (the Wedderburn block contribution to tr_M)
    # We solve a slightly non-trivial LP by choosing a SECOND
    # constraint that breaks the degeneracy: forcing the active
    # set to align with the chirality stratum.
    #
    # min  Σ_λ |contrib_λ| · x_λ
    # s.t.  Σ_λ contrib_λ · x_λ = tr_M_atom    (reproduce trace)
    #       x_λ ≥ 0
    #
    # This is the dual-feasibility frame from
    # `prop:operator-selection-lp`: minimise total weight subject
    # to reproducing the observable. Active (x_λ > 0) blocks are
    # the ones the LP commits to using.
    t = np.array([abs(c) for c in contribs], dtype=object)  # mpf, not float64 (qou-lpf6)
    # Use contrib as the Gram-like vector: G[i][j] = contrib[i] * δ_ij
    # for the simple block-diagonal LP.
    G = np.diag([abs(c) for c in contribs])
    n_target = tr_M_atom

    # Pin clarabel-MPFR (50 dps). This was `backend="scipy"`, pinned for
    # byte-determinism. Measured 2026-08-23: clarabel-MPFR is byte-
    # deterministic too (6 identical solves, 1 output hash), so that reason
    # never distinguished the two. The real concern was `backend="auto"`
    # silently choosing by whether the Rust binary happened to be built;
    # pinning `clarabel` answers it, and QOU_REQUIRE_CLARABEL=1 makes a
    # missing binary an error instead of a changed answer. Bean `qou/ftuv`.
    result = solve_operator_selection_lp(
        t, G, n_target, backend="clarabel", M_bound=float(M_BOUND))

    # Rows the LP does not determine (see UNIDENTIFIED_DUAL above).
    zero_rows = {i for i, c in enumerate(contribs) if c == 0}
    k_zero = len(zero_rows)
    x_unidentified = zero_rows if k_zero >= 2 else set()
    x_interval = [
        mp.nstr(-M_BOUND, 20),
        mp.nstr(n_target + M_BOUND * (k_zero - 1), 50),
    ]

    # Map LP dual back to partition labels.
    per_partition = []
    for i, lam in enumerate(partitions):
        u_id = i not in zero_rows
        x_id = i not in x_unidentified
        per_partition.append({
            "partition": lam,
            "self_conjugate": is_self_conjugate(lam),
            "content_sum": content_sum(lam),
            "y_lambda": y_lams[i],
            "chi_lambda": chi_lams[i],
            "contribution": contribs[i],
            "x_star": result.x_star[i] if x_id else None,
            "x_identified": x_id,
            **({} if x_id else {"x_star_interval": x_interval}),
            "u_lambda_star": result.y_star[i] if u_id else None,
            "u_identified": u_id,
            **({} if u_id else {"u_lambda_star_interval": UNIDENTIFIED_DUAL}),
            # The per-partition SLICE needs its own companion. The row-level
            # `x_star`/`y_star` are shadowed by `provenance()` above, but
            # re-slicing them per partition drops the digits again — the same
            # truncation one level deeper, and 308 of this witness's carved
            # f64s were exactly this. `x_star_str`/`y_star_str` hold the
            # solver's 50-dps decimals, so the slice is free.
            **({"x_star_str": result.x_star_str[i] if x_id else None}
               if result.x_star_str is not None else {}),
            **({"u_lambda_star_str": result.y_star_str[i] if u_id else None}
               if result.y_star_str is not None else {}),
            # Activity is `u > dual_tol`, so on an unidentified row it is a
            # property of the solver's point, not of the LP: null.
            "is_active": (i in result.active_set) if u_id else None,
        })

    # a_K extraction: dual sum on chirality-active blocks.
    # Over IDENTIFIED rows only (owner ruling 2026-11-25). An unidentified
    # row's `u` is any point of [0, +inf), so including it would publish the
    # solver's choice; the scope is stated in `dual_sums_scope`.
    chirality_dual_sum = sum(
        r["u_lambda_star"]
        for r in per_partition
        if r["u_identified"] and not r["self_conjugate"] and r["is_active"]
    )
    sc_dual_sum = sum(
        r["u_lambda_star"]
        for r in per_partition
        if r["u_identified"] and r["self_conjugate"] and r["is_active"]
    )
    active_identified = [i for i in result.active_set if i not in zero_rows]

    def _mask(vals, unid):
        return None if vals is None else [
            None if i in unid else v for i, v in enumerate(vals)]

    def _intervals(n_rows, unid, iv):
        return [iv if i in unid else None for i in range(n_rows)]
    u0_star = result.y0_star

    # `a_K` is recovered by normalising the chirality dual sum by the net
    # constraint's shadow price, so it exists only while that price is nonzero.
    #
    # Under convention D it is not. Every `ℓ(λ) ≥ 3` weight vanishes
    # identically (`qou-u2jg`), so the blocks this LP was posed over collapse
    # and the solve returns the trivial point: `primal_obj = 0`,
    # `dual_obj = 0`, `y0_star = -0.0`. The guard below then fires on EVERY
    # row, where under convention C it fired on none.
    #
    # That is a finding, not a formatting problem, and it is the same shape as
    # the two other convention-D degeneracies: the Gram form going singular
    # (`tools/pyhecke/python/pyhecke/gram.py`) and `y-lambda-sdp`'s positivity
    # question changing its answer. The probe is posed over the full partition
    # set; under D the live content is the two-row block, so the LP needs
    # re-posing on the quotient rather than reporting a degenerate solve.
    # Tracked as a bean; NOT silently repaired here, because inventing a
    # nonzero normaliser would manufacture an `a_K` the data does not support.
    #
    # Emitted as `null`, never `float("nan")`. Bare NaN is not valid JSON
    # (RFC 8259) — `json.dump` writes the bare token `NaN`, which Python reads
    # back but strict parsers reject, so it was a landmine for every non-Python
    # consumer of this witness. It also poisons any downstream comparison: the
    # impact report scored this file at 2.1e21 ppm purely from differencing
    # against NaN. `null` says "no value" to every reader, and the reason lives
    # in `a_K_dual_status` beside it instead of in a magic float.
    degenerate = abs(u0_star) <= 1e-12
    aK_via_dual = None if degenerate else 1.0 + chirality_dual_sum / abs(u0_star)
    aK_dual_status = (
        "degenerate: |y0_star| <= 1e-12, the LP collapsed to the trivial point; "
        "under convention D the l(lambda)>=3 blocks vanish identically, so this "
        "LP needs re-posing on the two-row quotient"
        if degenerate else "ok"
    )
    aK_C = a_K_closed(A)
    dual_vs_C_ppm = float((aK_via_dual / aK_C - 1) * 1e6) if (
        aK_via_dual is not None and aK_C and not (aK_C != aK_C)  # not NaN
    ) else None

    quotient_fields = {}
    if quotient:
        nonzero = [abs(c) for c in contribs if c != 0]
        quotient_fields = {
            "arm": "two-row-quotient",
            "arm_scope": (
                "the full arm's LP restricted to the rows with l(lambda) <= 2; "
                "owner card 2026-12-27 (bean qou-kvs7). a_K here is set by the "
                "smallest block |c_lambda|, so it is a property of this LP on "
                "the quotient, not a derivation of a_K; it feeds no accuracy row"),
            "quotient_min_abs_contribution": (
                mp.nstr(min(nonzero), 50) if nonzero else None),
            "quotient_zero_contribution_rows": sorted(zero_rows),
        }

    return {
        **quotient_fields,
        "atom": atom,
        "Z": Z, "N": N, "A": A,
        "tr_M_atom": tr_M_atom,
        # LP fields per AGENTS.md §LP/SDP duals first-class infra
        # `x_star` / `y_star` carry null where the LP does not determine the
        # coordinate; the matching `*_interval` list gives its range there
        # (null where identified). Owner ruling 2026-11-25, bean `qou-fu8c`.
        "x_star": _mask(list(result.x_star), x_unidentified),
        "x_star_interval": _intervals(d, x_unidentified, x_interval),
        "y0_star": result.y0_star,
        "y_star": _mask(list(result.y_star), zero_rows),
        "y_star_interval": _intervals(d, zero_rows, UNIDENTIFIED_DUAL),
        "active_set": active_identified,
        "active_set_scope": (
            "identified rows only: rows with c_lambda = 0 have u in [0, +inf) "
            "on the optimal dual face, so their activity is undetermined and "
            "they are listed in unidentified_dual_rows instead"),
        "unidentified_dual_rows": sorted(zero_rows),
        "unidentified_primal_rows": sorted(x_unidentified),
        "l3_residue_rows_zeroed": l3_residue_rows,
        "l3_residue_max_abs": mp.nstr(l3_residue_max, 20),
        "primal_obj": result.primal_obj,
        "dual_obj": result.dual_obj,
        "duality_gap": result.duality_gap,
        "feasible": result.feasible,
        # Which solver, at what precision, and the full-precision decimals
        # behind the f64 fields above. Without this the row is silent about
        # its own provenance, so a clarabel-MPFR solve is indistinguishable
        # from a scipy one in the committed artifact.
        **provenance(result),
        # provenance() re-emits the solver's full-precision decimals for every
        # coordinate; mask the unidentified ones there too, or the solver's
        # point leaks back in through the `_str` companions.
        **{k: _mask(v, unid)
           for k, unid in (("x_star_str", x_unidentified),
                           ("y_star_str", zero_rows))
           for v in [provenance(result).get(k)] if v is not None},
        # Item B extraction
        "u0_star": u0_star,
        "chirality_dual_sum": chirality_dual_sum,
        "self_conjugate_dual_sum": sc_dual_sum,
        "dual_sums_scope": "identified active rows only (c_lambda != 0)",
        # Both sums are over `u_lambda_star`, which carries a 50-dps
        # companion per partition, so the sum has one too — summing the f64
        # view and recording only that would drop the digits at the last step
        # for a quantity whose inputs still have them. Bean `qou/ftuv`.
        **_dual_sum_companions(per_partition),
        "a_K_via_lp_dual": aK_via_dual,
        "a_K_dual_status": aK_dual_status,
        "a_K_C_closed": aK_C,
        "dual_vs_C_ppm": dual_vs_C_ppm,
        "weight_family": CONVENTION_D_WEIGHT_FAMILY,
        "per_partition": per_partition,
        "n_partitions": d,
        "n_active": len(active_identified),
        "n_active_scope": "identified rows only",
    }


def main() -> int:
    w = WitnessBuilder("a-K-via-lp-dual-full", engine="numpy")
    w.add_upstream_records(_UPSTREAM_RECORDS)  # declare upstreams read before this builder existed
    w.set_description(
        "Item B (B.1a-rev.4) — full LP-dual extraction for a_K. "
        "Solves the operator-selection LP per "
        "`prop:mass-coefficient-shadow-price` for each of "
        "proton/neutron/D/T/³He/⁴He at f64 precision (scipy linprog "
        "via lp_dual_solver.solve_operator_selection_lp) and extracts "
        "literal u_λ^* dual variables. Compares the chirality-active "
        "dual sum to closed-form C = (1+h, 1-h², (1-h²)²) at A=2,3,4. "
        "Emits witness with all required LP-dual fields per AGENTS.md "
        "§LP/SDP duals first-class infra. Note: this is f64-precision "
        "verification; MPFR-50dps follow-on would be a future iteration."
    )
    w.set_content_block("conj:knot-factor-frobenius-pairing")
    w.add_parameter("q0_50dps", mp.nstr(Q, 20))
    w.add_parameter("h_q", mp.nstr(H, 20))
    w.add_parameter("precision", "f64 (scipy linprog highs)")
    w.add_parameter("lp_method", "highs")
    w.add_caveat(
        "B.1a-rev.4 PROBE-ONLY: the LP basis used here is the "
        "Wedderburn-block projector basis {π_λ : λ ⊢ n}, giving a "
        "block-DIAGONAL Frobenius Gram G_λλ' = w_λ · δ_λλ'. This is "
        "too coarse for the operator-selection LP — the duals come "
        "out DEGENERATE (y0^* = 0 for A ≥ 2; chirality dual sum "
        "diverges in the limit). The full operator-selection LP "
        "per `prop:mass-coefficient-shadow-price` requires the full "
        "Hecke algebra basis {b_i : i = 1..[n]_q!} with non-diagonal "
        "Gram G_ij = tr_M(b_i b_j). That setup is an open R&D item "
        "(per Item B audit §7c B.1a-rev.4); the present script "
        "wires the SDP-attribution path and surfaces the "
        "block-diagonal LP's degeneracy as an empirical finding."
    )

    w.add_caveat(
        "Unidentified dual coordinates are published as intervals (owner "
        "ruling 2026-11-25, bean qou-fu8c, answer '1 intervals'). On every "
        "row with c_lambda = 0 the LP leaves u_lambda free on [0, +inf): "
        "u_lambda_star is null, u_lambda_star_interval = ['0', '+inf'], "
        "u_identified = false, is_active = null. active_set, n_active and the "
        "two dual sums are computed over identified rows only. x_star is null "
        "with an interval on zero-cost rows when an atom has two or more. "
        "Helium-4's l>=3 cache residues (<= ~1e-73) are set to exact zero per "
        "ocneanuWeight_conventionD_eq_zero_of_three_rows; see "
        "l3_residue_max_abs. Probe: computations/probes/ak_lp_dual_face/."
    )
    w.add_parameter("M_bound", mp.nstr(M_BOUND, 20))

    rows = []
    for atom in ATOM_CHI:
        try:
            row = solve_atom_lp(atom)
            rows.append(row)
        except Exception as exc:  # noqa: BLE001
            rows.append({
                "atom": atom,
                "error": f"{type(exc).__name__}: {exc}",
            })

    w.add_data("rows", rows)

    # Two-row quotient arm (owner card 2026-12-27, bean qou-kvs7: "Add a
    # quotient arm, keep both"). Stored beside `rows`; every field above and
    # every top-level aggregate below still come from the full arm only.
    q_rows = []
    for atom in ATOM_CHI:
        try:
            q_rows.append(_exact_quotient_row(solve_atom_lp(atom, quotient=True)))
        except Exception as exc:  # noqa: BLE001
            q_rows.append({
                "atom": atom,
                "arm": "two-row-quotient",
                "error": f"{type(exc).__name__}: {exc}",
            })
    w.add_data("rows_two_row_quotient", q_rows)

    # Aggregate the y0_star, y_star, active_set fields at the top
    # level for the witness validator (per AGENTS.md infra rule).
    w.add_data("y0_star", [r.get("y0_star") for r in rows])
    w.add_data("y_star", [r.get("y_star") for r in rows])
    w.add_data("active_set", [r.get("active_set") for r in rows])
    w.add_data("primal_obj", [r.get("primal_obj") for r in rows])
    w.add_data("dual_obj", [r.get("dual_obj") for r in rows])
    w.add_data(
        "duality_gap",
        max((r.get("duality_gap") or 0) for r in rows if "duality_gap" in r),
    )
    # The aggregates re-list values the rows already carry companions for.
    # Re-listing without them is the same truncation as re-slicing, one level
    # up: the digits are in `rows`, and dropping them here is what left these
    # top-level mirrors bare. `duality_gap` takes the companion of whichever
    # row supplied the max, so the pair still describes one solve.
    for _k in ("y0_star", "y_star", "primal_obj", "dual_obj"):
        _sk = _k + "_str"
        if any(_sk in r for r in rows):
            w.add_data(_sk, [r.get(_sk) for r in rows])
    _gap_rows = [r for r in rows if "duality_gap" in r]
    if _gap_rows:
        _wm = max(_gap_rows, key=lambda r: r.get("duality_gap") or 0)
        if "duality_gap_str" in _wm:
            w.add_data("duality_gap_str", _wm["duality_gap_str"])

    for r in rows:
        if "error" in r:
            w.add_assertion(
                f"lp_solve_ok[{r['atom']}]",
                computed=f"FAILED: {r['error']}",
                expected="success",
                source="LP solve via scipy linprog",
            )
            continue
        _undet = [i for i, p in enumerate(r["per_partition"])
                  if not p["u_identified"]]
        _zero = [i for i, p in enumerate(r["per_partition"])
                 if p["contribution"] == 0]
        w.add_assertion(
            f"unidentified_dual_rows_eq_zero_cost_rows[{r['atom']}]",
            computed=_undet == _zero,
            expected=True,
            source="probes/ak_lp_dual_face (PR #9420): u is free on c=0 rows only",
        )
        w.add_assertion(
            f"lp_feasible[{r['atom']}]",
            computed=r["feasible"],
            expected=True,
        )
        w.add_assertion(
            f"lp_duality_gap_small[{r['atom']}]",
            computed=r["duality_gap"],
            expected=0.0,
            tolerance=1e-6,
            unit="absolute",
            source="strong-duality assertion",
        )

    for r in q_rows:
        if "error" in r:
            w.add_assertion(
                f"quotient_lp_solve_ok[{r['atom']}]",
                computed=f"FAILED: {r['error']}",
                expected="success",
                source="quotient arm, bean qou-kvs7",
            )
            continue
        m_str = r["quotient_min_abs_contribution"]
        # P1 of the pre-registration: y0* equals the smallest |c_lambda| on
        # the quotient, so the degeneracy of qou-fu8c does not occur there.
        w.add_assertion(
            f"quotient_y0_star_eq_min_abs_c[{r['atom']}]",
            computed=r["y0_star_str"],
            expected=m_str,
            tolerance=1e-9,
            unit="relative",
            source="probes/ak_lp_quotient_arm/PREREGISTRATION.md P1",
        )
        w.add_assertion(
            f"quotient_lp_duality_gap_small[{r['atom']}]",
            computed=r["duality_gap_str"],
            expected="0",
            tolerance=1e-6,
            unit="absolute",
            source="strong-duality assertion",
        )

    out_path = w.save()
    print(f"Witness emitted: {out_path.name}")
    print()
    print(f"{'atom':12s} {'A':>2s}  {'tr_M':>10s}  {'#active':>7s}  "
          f"{'y0*':>10s}  {'a_K^dual':>10s}  {'a_K^C':>10s}  {'dual-C ppm':>12s}")
    for r in rows:
        if "error" in r:
            print(f"  {r['atom']:12s}  ERROR: {r['error']}")
            continue
        ppm = r['dual_vs_C_ppm']
        ppm_s = f"{ppm:+.4e}" if ppm is not None else "n/a"
        # `a_K^dual` is None on a degenerate solve (see the extraction above),
        # so it cannot go through `:.4f`. Printed as `degen` rather than
        # `n/a`: the distinction is the point, since a degenerate LP is a
        # result about convention D and not a missing datum.
        ak = r['a_K_via_lp_dual']
        ak_s = f"{float(ak):10.4f}" if ak is not None else f"{'degen':>10s}"
        # Coerced through float() for display ONLY. These fields arrive as
        # mpmath.mpf (the witness carries them at full precision, which is the
        # point), and `mpf.__format__` does not accept an `f` presentation
        # type — the summary table crashed with `unsupported format string
        # passed to mpf.__format__` AFTER `w.save()` had already written the
        # witness, so the producer exited 1 having actually succeeded. The
        # harness records that as a producer failure and the witness gets
        # re-run forever. Nothing here feeds the witness; it is a console table.
        print(f"  {r['atom']:12s} {r['A']:>2d}  {float(r['tr_M_atom']):>10.6f}  "
              f"{r['n_active']:>7d}  {float(r['y0_star']):>10.4f}  "
              f"{ak_s}  {float(r['a_K_C_closed']):>10.4f}  "
              f"{ppm_s:>12s}")
    print()
    print("two-row quotient arm (bean qou-kvs7):")
    for r in q_rows:
        if "error" in r:
            print(f"  {r['atom']:12s}  ERROR: {r['error']}")
            continue
        ak = r['a_K_via_lp_dual']
        ak_s = mp.nstr(mp.mpf(ak), 12) if ak is not None else "degen"
        ppm = r['dual_vs_C_ppm']
        ppm_s = mp.nstr(mp.mpf(ppm), 6) if ppm is not None else "n/a"
        print(f"  {r['atom']:12s} {r['A']:>2d}  rows={r['n_partitions']:>3d}  "
              f"y0*={mp.nstr(mp.mpf(r['y0_star_str']), 12)}  "
              f"a_K^quot={ak_s}  a_K^C={r['a_K_C_closed']}  dual-C ppm={ppm_s}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
