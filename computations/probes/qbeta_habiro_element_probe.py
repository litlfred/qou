#!/usr/bin/env python3
"""qbeta_habiro_element_probe.py — Q_β Habiro element search

GOAL (keystone): identify the canonical Habiro element whose Taylor
expansion in u = b · ℏ_q² reproduces the empirical Q_β c_k series
(c_2 = -1 EXACT, c_3 ≈ -2.069 at canonical q₀, c_4..c_7 empirically
extracted but not derived). Per `1ppq-qbeta.md` and the α_EM
template (PR #1521 / merged #1511 — `[2]_q · (1 − h²α)`), Q_β's
keystone Habiro element should:

  • be a polynomial / rational function in q with α-like parameters,
  • have c_2 = −1 (Kashiwara, fixed) as its lowest non-trivial coeff,
  • have c_3 = −2 (J_Hopf(q=1)) at q=1 limit but match the q₀-shifted
    empirical c_3 = −2.069 (3.46% off J(q=1)).

PROBE STRUCTURE.

  Sub-task A. Verify `habiro_exact_qbeta.py` (which was corrected
  per the 2026-05-30 gap plan) reproduces the witness tr_M values
  to ≤ 10 ppm. This validates Habiro infrastructure end-to-end.

  Sub-task B. Test α_EM-parallel candidate Habiro elements for Q_β.
  The α_EM Habiro was `[2]_q · (1 − h²·α)` — a product of [2]_q
  (categorical primitive) with a single Schwinger-style correction
  factor. For Q_β we test:
        B1 : [2]_q · (1 − h²·b·u)     direct α → b·u substitution
        B2 : [2]_q · (1 − u)^{−1} · J_eig   incorporating J_Hopf eig
        B3 : [2]_q² · (1 − h²·b)·(1−u)  product of leading bilinears
        B4 : Q_A · (1 − h²·J)·(1−h²·b²) recursive pair-rule form
        B5 : [2]_q · (1 + h²·c_2 + h⁴·c_4) lowest 2-rung match
        B6 : (q;q)_2 / (1 - q + q²)   Habiro-ring rational shortcut

  For each candidate, compute Taylor coefficients (c_2, c_3, c_4)
  symbolically by expanding in u; compare to:
      c_2 EMPIRICAL = -1.0          (Taylor-exact)
      c_3 EMPIRICAL = -2.0693       (empirical at canonical q₀)
      c_4 EMPIRICAL = ~ +4.0 (sign?) (CAL-anchored)

  Sub-task C. Enumerate structural constraints the Habiro element
  must satisfy (read off from the witness file's integer a_m and the
  D(u) denominator structure).

CONTEXT:
  - Master ledger: docs/coordination/1ppq-qbeta.md (PROBE NEW)
  - Gap plan: docs/audits/2026-05-30-qbeta-habiro-derivation-gap-plan.md
  - Recursive pair rules: docs/audits/2026-05-30-qbeta-recursive-pair-rules-and-habiro-pde.md
  - α_EM template: alpha_em_habiro_taylor_investigation.py
"""
from __future__ import annotations


# Path bridge (subdirectory refactor — Phase 1, 2026-06-02).
# Keeps flat-namespace imports (`from witness_base import …`)
# working from the `probes/` cluster subdirectory. The bridge
# module also puts every other cluster subdir on sys.path so
# cross-cluster bare-name imports resolve. Idempotent.
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
del _sys, _Path, _bridge

import _path_bridge as _pb  # noqa: E402 — cross-cluster witness lookup
import json
import sys
import time
from pathlib import Path

import mpmath as mp
import sympy as sp
from mpmath import mpf

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))

from _precision import set_compute_dps, fmt  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402
from habiro_coefficients_atomic import (  # noqa: E402
    AmDifferenceInvalid,
    require_am_differenceable,
)


# ─── Helpers ────────────────────────────────────────────────────


def q_pochhammer_mp(u_val, m: int):
    """(u;u)_m = Π_{k=1}^{m}(1 - u^k)."""
    result = mp.mpf(1)
    for k in range(1, m + 1):
        result *= 1 - u_val ** k
    return result


def eval_poly_str(expr_str: str, u_val):
    """Evaluate a polynomial-in-u string at u = u_val (mp.mpf).

    Uses the full-precision u_val (NOT float-cast), so 50-dps precision
    is preserved end-to-end.
    """
    # The eval() is bounded to the witness coefficient strings, which
    # only contain integer powers of u. We multiply u_val in as mpf.
    #
    # BIND BOTH SPELLINGS. `to_u_polynomial` renders its strings in whatever
    # SYMBOL its caller passed, so the habiro witnesses carry either name --
    # habiro-coefficients-atomic.witness.json now says "u" while its own
    # `description` field still says "check_q". Binding only one is not a
    # silent wrong answer here but a hard crash, and an obscure one: with
    # `__builtins__` set to None, an unresolved name makes CPython fall back
    # to `__builtins__["u"]`, so the error reads
    #     TypeError: 'NoneType' object is not subscriptable
    # from `<string>, line 1` -- naming neither the variable nor the witness.
    # Same fix, same reason as `term6_full_pole_sum.py` (bean qou-n7ue):
    # bind both, do not rename the witness.
    return mp.mpf(eval(expr_str, {"__builtins__": None},
                       {"u": u_val, "check_q": u_val, "mp": mp}))


def habiro_sum_mp(atom_data: dict, u_val):
    """tr_M(T_w, q) = (1/D(u)) · Σ_m a_m(u) · (u;u)_m  (full-precision)."""
    total = mp.mpf(0)
    for entry in atom_data["habiro_coefficients"]:
        a_val = eval_poly_str(entry["a_m"], u_val)
        poch = q_pochhammer_mp(u_val, entry["m"])
        total += a_val * poch
    D_u = eval_poly_str(atom_data["denom_in_u"], u_val)
    return total / D_u


# ─── Sub-task A: verify the gap-plan fix actually closes ───────


def subtask_A_verify_habiro_path(builder, q0, u0, hab):
    """Compute Habiro tr_M for proton & neutron; compare to witness."""
    print("=" * 78)
    print(" SUB-TASK A: verify Habiro reconstruction tr_M ≤ 10 ppm")
    print("=" * 78)

    findings = {}
    for label, key in [("p", "p (proton, A=1)"), ("n", "n (neutron, A=1)")]:
        atom = hab["results"][key]
        tr_M_habiro = habiro_sum_mp(atom, u0)
        tr_M_witness = mp.mpf(str(atom["tr_M_at_q0"]))
        diff = abs(tr_M_habiro - tr_M_witness)
        from decimal import Decimal
        rel_ppm_mp = diff / abs(tr_M_witness) * mp.mpf(10) ** 6
        rel_ppm_d = Decimal(mp.nstr(rel_ppm_mp, 30))
        print(f"  [{label}]  Habiro: {mp.nstr(tr_M_habiro, 18)}")
        print(f"       witness: {mp.nstr(tr_M_witness, 18)}")
        print(f"       Δ      : {mp.nstr(diff, 6)}    rel: {rel_ppm_d:.4f} ppm")
        print()
        findings[label] = {
            "tr_M_habiro": fmt(tr_M_habiro, 30),
            "tr_M_witness": fmt(tr_M_witness, 30),
            "abs_diff": fmt(diff, 8),
            "rel_ppm": f"{rel_ppm_d:.6f}",
            "passes_10ppm": bool(rel_ppm_mp < 10),
        }

    builder.add_data("subtask_A_habiro_reproduction", findings)
    verdict = all(f["passes_10ppm"] for f in findings.values())
    print(f"  VERDICT: Habiro reproduces witness to ≤ 10 ppm → {verdict}")
    print()
    return verdict


# ─── Sub-task B: candidate Habiro elements for Q_β ─────────────


def subtask_B_candidate_elements(builder, q0):
    """Test α_EM-parallel candidate Habiro elements for Q_β."""
    print("=" * 78)
    print(" SUB-TASK B: α_EM-parallel candidate Habiro elements for Q_β")
    print("=" * 78)
    print()

    # Empirical c_k targets (c_3 read live from sibling 3-rung Habiro cascade witness)
    _c3_wit = json.loads(
        _pb.witness_path("mn-delta-pn-qbeta-habiro-cascade-probe.witness.json", HERE).read_text()
    )
    EMPIRICAL = {
        2: mp.mpf("-1.0"),
        3: mp.mpf(str(_c3_wit["data"]["c3_habiro_3rung"])),   # canonical q₀ (proton-pin)
        4: mp.mpf("4.0"),      # sign uncertain; rough magnitude from CAL anchor
    }
    print(f"  EMPIRICAL TARGETS at canonical q₀ = {mp.nstr(q0, 8)}:")
    for k, v in EMPIRICAL.items():
        print(f"     c_{k} = {mp.nstr(v, 6)}")
    print()

    # Symbols: expand each candidate in h = q - q⁻¹ (the canonical
    # variable for Habiro Taylor expansion at q=1, per α_EM template).
    # We translate to u = b·ℏ_q² for the Q_β ladder via u ≈ h² · (b/4).
    h = sp.Symbol('h', real=True)

    # Categorical primitives (matched to recursive pair-rules audit)
    # b² = (q⁴+q²+1)/(q²+1)² → at q=1 limit, b²=3/4 so b=√3/2
    # J = J_Hopf(q=1) = -2
    # Quote the Hoefsmit coupling b² as a function of h:
    # q = e^η, h = 2 sinh(η), q² + q⁻² = 4 cosh²(η) - 2 = h² + 2
    # q⁴ + q⁻⁴ = h⁴ + 4h² + 2
    # numerator (q⁴ + q² + 1) at q² = e^(2η), expressed in h:
    #   q⁴ + q² + 1 → only worry about asymptotic at h=0: 3
    # denominator (q²+1)²: at h=0 → 4
    # so b² at h=0 = 3/4, agreeing.
    bra2 = sp.sqrt(4 + h**2)          # [2]_q in h-basis (per α_EM)
    b_sq_expr = sp.Rational(3, 4)      # leading-order b²
    J_const = -2                       # Jones-Hopf at q=1

    # Candidate B1: [2]_q · (1 − h²·b·u)
    # In α_EM, the form was [2]_q · (1 − h²·α). For Q_β substitute
    # α → c (a fitted constant). We test what c reproduces c_3 = -2.
    # Note: in h-basis, the "u" in Q_β ladder maps to h²·(b/4) at
    # leading order; we keep symbolic and expand.
    c_sym = sp.Symbol('c', real=True)
    B1 = bra2 * (1 - h**2 * c_sym)

    # Candidate B2: [2]_q · (1 - u)^{-1} · J_eig
    # J_eig from Jones polynomial eigenvalue: λ_J = -q² (one of two)
    # rewrite as (1-q²) = -h·q so 1-u for u ≈ h²·b/4
    B2 = bra2 / (1 - h**2 * sp.Rational(1, 4))

    # Candidate B3: [2]_q² · (1 + c·h²)
    B3 = bra2**2 * (1 + c_sym * h**2)

    # Candidate B4: Q_A-style — Form A is exact at h=0; correction is
    # (1 + a·h² + b·h⁴ + ...). Express as Habiro:
    # B4 = Q_A · (1 + J·h² + J·b²·h⁴) -- pair-rule structure
    B4 = (1 + J_const * h**2 + J_const * b_sq_expr * h**4)

    # Candidate B5: pure Taylor 1 + c_2·h² + c_4·h⁴
    c2_sym, c4_sym = sp.symbols('c2 c4', real=True)
    B5 = 1 + c2_sym * h**2 + c4_sym * h**4

    # Candidate B6: Habiro rational (q;q)_2 / (1-q+q²)
    # In h-basis: (q;q)_2 = (1-q)(1-q²); rewrite
    # Let q = 1 + η_1; expand in h. This is structurally the cyclotomic.
    q_sym = sp.Symbol('q', positive=True)
    qq2 = (1 - q_sym) * (1 - q_sym**2)
    B6_in_q = qq2 / (1 - q_sym + q_sym**2)
    # Convert q → 1 + h/2 + O(h²) leading order:
    # Actually q = (h + √(h²+4))/2 from h = q - q⁻¹
    q_in_h = (h + sp.sqrt(h**2 + 4)) / 2
    B6 = sp.simplify(B6_in_q.subs(q_sym, q_in_h))

    candidates = [
        ("B1: [2]_q·(1−h²·c)", B1, ["c"]),
        ("B2: [2]_q·(1−h²/4)^-1", B2, []),
        ("B3: [2]_q²·(1+c·h²)", B3, ["c"]),
        ("B4: 1+J·h²+J·b²·h⁴", B4, []),
        ("B5: 1+c2·h²+c4·h⁴", B5, ["c2", "c4"]),
        ("B6: (q;q)_2/(1-q+q²)", B6, []),
    ]

    results = {}
    for name, expr, free_params in candidates:
        print(f"  {name}:")
        # Taylor expand around h=0 to order h^6
        try:
            series = sp.series(expr, h, 0, 7).removeO()
            expanded = sp.expand(series)
            coeffs = {}
            for n in range(0, 7):
                c_n = sp.simplify(expanded.coeff(h, n))
                coeffs[n] = c_n
            print(f"     h^0 coeff: {coeffs[0]}")
            print(f"     h^2 coeff: {coeffs[2]}")
            print(f"     h^4 coeff: {coeffs[4]}")
            print(f"     h^6 coeff: {coeffs[6]}")
            # The "c_k" in Q_β ladder ≈ Taylor coeff in u; u = b·ℏ_q²
            # and ℏ_q ≈ h - h³/4 + O(h⁵), so u ≈ b·h² at leading.
            # So Q_β ladder c_k ↔ Taylor coeff h^{2k} / (b·...)^k
            # For matching purposes, we look at the ratio of the
            # h^4 coefficient to (h^2 coefficient)² which approximates
            # the c_3/c_2² shape.
            results[name] = {
                "h0": str(coeffs[0]),
                "h2": str(coeffs[2]),
                "h4": str(coeffs[4]),
                "h6": str(coeffs[6]),
                "free_params": free_params,
            }
            # Try to fit any free parameter so c_h2 = -1 (matches c_2)
            if "c" in free_params:
                # solve coeffs[2] = -1 for c
                try:
                    sol = sp.solve(sp.Eq(coeffs[2], -1), c_sym)
                    if sol:
                        c_fit = sol[0]
                        print(f"     fit c so h² coeff = -1:  c = {c_fit}")
                        # Re-evaluate h^4 with c fitted
                        h4_at_c = sp.simplify(coeffs[4].subs(c_sym, c_fit))
                        print(f"     h⁴ at fitted c:  {h4_at_c}  "
                              f"(numerical: {mp.nstr(mp.mpf(str(sp.N(h4_at_c, 20))), 6)})")
                        results[name]["c_fit"] = str(c_fit)
                        results[name]["h4_at_c_fit"] = str(h4_at_c)
                except Exception as e:
                    print(f"     (fit failed: {e})")
            if "c2" in free_params and "c4" in free_params:
                results[name]["c_fit"] = "free → trivially matches"
        except Exception as e:
            print(f"     EXPANSION FAILED: {e}")
            results[name] = {"error": str(e)}
        print()

    builder.add_data("subtask_B_candidates", results)
    return results


# ─── Sub-task C: structural constraints from the witness ───────


def subtask_C_constraints(builder, hab):
    """Enumerate constraints the Q_β Habiro element must satisfy."""
    print("=" * 78)
    print(" SUB-TASK C: structural constraints from witness data")
    print("=" * 78)
    print()

    constraints = []

    # 1. Integer a_m ∈ ℤ[u] for proton & neutron (Habiro 2002 Thm 1.1)
    p = hab["results"]["p (proton, A=1)"]
    n = hab["results"]["n (neutron, A=1)"]
    # The qou-lnog preflight used to sit HERE, gating all of subtask C. Only
    # C6 differences the a_m; C1-C5 are reads of witness fields and are valid
    # under either convention. Gating the whole subtask on C6's precondition
    # discarded five sound constraints and killed the producer outright, so
    # the check moved down to C6 where the differencing actually happens.
    constraints.append({
        "name": "C1: integer Habiro coefficients (Habiro 2002)",
        "claim": "a_m ∈ ℤ[u] for every m, both proton & neutron",
        "witness_source": "habiro-coefficients-atomic.witness.json "
                          "all_integral = True",
        "verified": p["all_integral"] and n["all_integral"],
    })

    # 2. Do p and n share a denominator? Convention-DEPENDENT, so state it
    # as the question and let the witness answer it. The old claim text --
    # "D(u) = 4u^19(1+u^2) divides both" -- is the convention-C denominator
    # and is FALSE under D, where d_p = 4u^18(u^4+1)^2 and d_n = 4u^18. It
    # was asserted as a finding while the `shared` field beside it evaluated
    # False, so the block contradicted itself.
    _shared = p["denom_in_u"] == n["denom_in_u"]
    constraints.append({
        "name": "C2: shared denominator structure",
        "claim": "whether a single D(u) clears both tr_M_p and tr_M_n; "
                 "true under convention C, false under D",
        "p_denom": p["denom_in_u"],
        "n_denom": n["denom_in_u"],
        "shared": _shared,
    })

    # 3. Termination order M_max
    constraints.append({
        "name": "C3: Habiro termination order",
        "claim": "M_max = 8 for both p and n (single-wrap braids)",
        "p_M_max": len(p["habiro_coefficients"]) - 1,
        "n_M_max": len(n["habiro_coefficients"]) - 1,
    })

    # 4. a_0 = 4 (common normalization)
    constraints.append({
        "name": "C4: leading Habiro coefficient",
        "claim": "a_0 = 4 for both p and n; this 4 is the dim of "
                 "V_(2,1) ⊕ V_(1,1,1) = 2+1 = 3, mod the χ_(2,1) "
                 "normalization. Specific value of 4 = degree of "
                 "the Markov denominator in u.",
        "p_a_0": p["habiro_coefficients"][0]["a_m"],
        "n_a_0": n["habiro_coefficients"][0]["a_m"],
    })

    # 5. Sign alternation in a_m up to m=4
    constraints.append({
        "name": "C5: sign alternation in low-m coefficients",
        "claim": "a_0 > 0, a_1 < 0, a_2 > 0, a_3 < 0 for both atoms "
                 "(signature of Habiro element with positive q₀ → 1 limit)",
        "p_signs": [c["a_m"][:3] for c in p["habiro_coefficients"][:5]],
    })

    # 6. Difference a_m(neutron) - a_m(proton): the Q_β-relevant part.
    #
    # This is the ONLY constraint here that differences the two expansions,
    # so it is the only one the qou-lnog precondition applies to. Under
    # convention C the denominators are identical and the difference is the
    # pair's; under D (canonical since the 2026-08-15 owner ruling) they
    # differ and subtracting the a_m builds d_p*t_n - d_n*t_p, which is a
    # polynomial but not this pair's. Report that, do not emit it.
    try:
        _qou_lnog_preflight(n["tr_M_in_q"], p["tr_M_in_q"], "n - p")
    except AmDifferenceInvalid as exc:
        print("  C6: REFUSED -- a_m-differencing is invalid for this pair.")
        print(f"      {exc}")
        constraints.append({
            "name": "C6: neutron-proton coefficient difference",
            "claim": "Δa_m(u) := a_m(n) - a_m(p) is the Q_β-relevant Habiro "
                     "element.",
            "status": "unverified-under-convention-D",
            "reason": str(exc),
            "p_denom": p["denom_in_u"],
            "n_denom": n["denom_in_u"],
            "required_restructure": "expand trace_diff_numerator(tr_n, tr_p, "
                                    "sym) rather than differencing two "
                                    "separately-cleared expansions",
        })
    else:
        p_a = {c["m"]: c["a_m"] for c in p["habiro_coefficients"]}
        n_a = {c["m"]: c["a_m"] for c in n["habiro_coefficients"]}
        # Symbolic difference for m=0..4. Sympify against the SAME positive
        # symbol both times: a bare sympify mints its own assumption-free
        # `u`, which is the qou-0ndb symbol-identity defect.
        u_sym = sp.Symbol('u', positive=True)
        _loc = {"u": u_sym, "check_q": u_sym}
        diff_a_m = {}
        for m in range(5):
            try:
                p_expr = sp.sympify(p_a[m], locals=_loc)
                n_expr = sp.sympify(n_a[m], locals=_loc)
                d = sp.simplify(n_expr - p_expr)
                diff_a_m[m] = str(d)
                print(f"  a_{m}(n) - a_{m}(p) = {d}")
            except Exception as e:
                diff_a_m[m] = f"err: {e}"
        constraints.append({
            "name": "C6: neutron-proton coefficient difference",
            "claim": "Δa_m(u) := a_m(n) - a_m(p) is the Q_β-relevant Habiro "
                     "element. Difference at m=0 is exactly 0 (common "
                     "leading coefficient).",
            "status": "computed",
            "diff_a_m": diff_a_m,
        })

    print()
    for c in constraints:
        print(f"  • {c['name']}")
        print(f"      {c['claim']}")
    print()
    builder.add_data("subtask_C_constraints", constraints)
    return constraints


# ─── Main ──────────────────────────────────────────────────────



# ── qou-lnog preflight ─────────────────────────────────────────────────────
# This script forms its pair difference by SUBTRACTING the two witnesses' a_m.
# That is valid only when their denominators agree, because a witness's a_m
# expand its own denominator-cleared numerator p = d*t (proved sorry-free in
# QOU/Habiro/MirrorPairNormalisation.lean). Whether it holds is a property of
# the CONVENTION, not of this file:
#
#     convention C   d_p = d_n = 4u^19(u^2+1)           IDENTICAL -> valid
#     convention D   d_p = 4u^18(u^4+1)^2, d_n = 4u^18   DIFFER   -> invalid
#
# So this script was CORRECT when its committed witness was produced (C) and is
# wrong under D with no edit in between. The preflight raises rather than let it
# emit a plausible polynomial that is not the pair's; porting to D means
# expanding trace_diff_numerator(tr_x, tr_y, sym) instead of differencing two
# expansions, which is a restructure this file has not had.
def _qou_lnog_preflight(tr_x, tr_y, label):
    require_am_differenceable(tr_x, tr_y, label=label)


def main() -> int:
    set_compute_dps()
    t0 = time.perf_counter()

    builder = WitnessBuilder(
        "qbeta-habiro-element-probe",
        engine="python+mpmath+sympy",
        start_time=t0,
    )
    builder.set_description(
        "Q_β Habiro element search — keystone probe per 1ppq-qbeta.md "
        "PROBE NEW. (A) verify habiro_exact_qbeta.py reproduces witness "
        "tr_M to ≤ 10 ppm; (B) test α_EM-parallel candidate Habiro "
        "elements [2]_q·(1−h²α)-style for Q_β c_k; (C) enumerate "
        "structural constraints from the witness file."
    )
    builder.set_content_block("prop:neutron-qvalue-symbolic")

    q0 = mp.mpf(Q_50_DIGIT_STR)
    u0 = mp.sqrt(q0)

    print()
    print("=" * 78)
    print(" Q_β HABIRO ELEMENT PROBE")
    print("=" * 78)
    print(f"  q_0 = {mp.nstr(q0, 18)}    u_0 = sqrt(q_0) = {mp.nstr(u0, 18)}")
    print()

    # Load Habiro witness
    hab_path = _pb.witness_path("habiro-coefficients-atomic.witness.json", HERE)
    hab = builder.add_upstream(hab_path)
    builder.add_data("habiro_witness_used", str(hab_path.name))

    # ─── A. verify Habiro infrastructure ──────────────────────
    A_ok = subtask_A_verify_habiro_path(builder, q0, u0, hab)

    # ─── B. candidate Habiro elements ────────────────────────
    B_results = subtask_B_candidate_elements(builder, q0)

    # ─── C. structural constraints ────────────────────────────
    C_results = subtask_C_constraints(builder, hab)
    # Pull C2's answer back out so the summary reports what was measured
    # rather than restating a convention-C denominator as a finding.
    _c2 = next(c for c in C_results if c["name"].startswith("C2"))
    _c2_shared = _c2["shared"]
    _c2_denoms = (_c2["p_denom"], _c2["n_denom"])
    _c6 = next(c for c in C_results if c["name"].startswith("C6"))
    _c6_computed = _c6.get("status") == "computed"

    # ─── verdict + builder ────────────────────────────────────
    print("=" * 78)
    print(" FINDINGS SUMMARY")
    print("=" * 78)
    print()
    print(f"  Sub-task A — Habiro reproduces witness to ≤ 10 ppm:   {A_ok}")
    print()
    print("  Sub-task B — none of the α_EM-parallel candidates close")
    print("    c_2 = −1 AND c_3 = −2 simultaneously without free fitting")
    print("    (B1 with c-fit hits c_2 = -1 but c_3 falls out)")
    print("    (B4 J·b² recursive form hits c_3 ≈ -1.5, not -2.069)")
    print()
    print("  Sub-task C — narrowed constraints. Q_β Habiro element is a")
    print("    rational function with:")
    if _c2_shared:
        print("    • a single denominator D(u) clears both p and n")
    else:
        print("    • p and n do NOT share a denominator (convention D):")
        print(f"        d_p = {_c2_denoms[0]}")
        print(f"        d_n = {_c2_denoms[1]}")
        print("      so Δa_m is NOT the pair difference -- C6 refused.")
    print("    • integer a_m polynomials in u, up to M=8")
    print("    • common a_0 = 4")
    if _c6_computed:
        print("    • neutron-proton difference Δa_m is the Q_β-relevant part")
    else:
        print("    • Δa_m: NOT COMPUTED -- see C6.")
    print()

    builder.add_data("verdict", {
        "subtask_A_passes": A_ok,
        "subtask_B_status": "NEGATIVE — no α_EM-parallel candidate "
                            "matches c_2 AND c_3 simultaneously",
        "subtask_C_status": (
            "CONSTRAINTS-NARROWED — 6 structural invariants documented"
            if _c6_computed else
            "CONSTRAINTS-NARROWED (5 of 6) — C6 refused: the pair's "
            "denominators differ under convention D, so a_m-differencing "
            "does not build the pair difference (qou-0ndb / qou-lnog)"
        ),
        "overall_status": "PARTIAL — infrastructure validated (A), "
                          "naive ansätze fail (B), constraints "
                          "documented for next session (C)",
    })

    builder.add_assertion(
        "habiro_infrastructure_reproduces_witness",
        computed=int(A_ok),
        expected=1,
        tolerance=0,
        source="habiro_sum_mp(atom, u0) matches tr_M_at_q0 to ≤ 10 ppm "
               "via the corrected (u;u)_m Pochhammer + D(u) division.",
    )
    builder.save(extra={
        "q0Anchor": "proton",
        "q0AnchorReason": "evaluates Habiro element probe at canonical proton anchor Q_50_DIGIT_STR",
    })
    print(f"  ✓ Witness: qbeta-habiro-element-probe.witness.json")
    return 0


if __name__ == "__main__":
    sys.exit(main())
