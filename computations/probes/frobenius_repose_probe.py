#!/usr/bin/env python3
"""Re-posed Frobenius admissibility test for the knot-assignment SDP (bean qou-vd7j).

CONTEXT. `all_nuclides_sdp_admissibility.py` reports 0/3558 nuclei feasible under
the Frobenius per-nucleus test, while the weak scalar LP reports 2221/3558. The
diagnostic (`frobenius_admissibility_diagnostic.py`) showed this is an
OVER-DETERMINATION artifact, not a Gram/knot obstruction: the Frobenius LP
imposes 7 equalities

    1ᵀx = A          (net, 1 row)
    G x = nf         (Frobenius demand, 6 rows)

on 6 unknowns.

CORRECTED 2026-08-23 (bean `qou/ftuv`): this file was written on the premise
that G (the H_3 NF Gram at q_0) is invertible with rank 6. **It is not.** Its
determinant tracks the working precision rather than converging — -2.0e-57 at
60 dps, +5.7e-117 at 120 dps, sign flip included — which is an exactly-zero
determinant seen through floating point. G has a one-dimensional kernel, G⁻¹
does not exist, and the census `nf` vectors are not in range(G) (kernel
component 0.21–0.32 of ‖nf‖). Everything below that reasons from `x = G⁻¹nf`
is describing a solution that does not exist; the shadow prices are recovered
instead as the minimum-norm `G⁺t`, which IS well defined because `t` is in
range(G). The probe's negative verdict is unaffected — it never depended on
the values.

Historical text follows, kept because the argument's SHAPE is still the record
of what was tried:

Since G is invertible (rank 6), `G x = nf`
already fixes x = G⁻¹nf uniquely, so the implied net `1ᵀG⁻¹nf` is O(1) — never the
mass number A. The net row is therefore inconsistent for every nucleus.

THIS PROBE re-poses the test WITHOUT the inconsistent net row, in two variants:

  (a) DROP the `1ᵀx = A` net constraint entirely.
      LP becomes:  min t·x  s.t.  G x = nf.
      Feasibility ⟺ nf ∈ range(G). G has exact rank 5, so this holds only
      when nf has no kernel component (see the 2026-08-23 correction below).

  (b) REPLACE the net RHS A with the consistent value 1ᵀG⁻¹nf.
      LP becomes:  min t·x  s.t.  G x = nf  AND  1ᵀx = 1ᵀG⁻¹nf.
      The net row is now implied by the Frobenius rows ⇒ redundant ⇒ still the
      unique point x = G⁻¹nf, feasible for any finite nf.

CRITICAL QUESTION (anti-fit discipline, AGENTS.md): does re-posing RECOVER a
selective ν_SDP for the census atoms (deuteron→1, tritium→2, ³He→2)? Or does it
just make the test trivially feasible (no selective power)? We report what the
math actually gives — a trivially-feasible non-selective LP is an honest NEGATIVE,
reported as such, not spun as success. We do NOT tune the net normalization to hit
ν_SDP∈{1,2}.

Output: frobenius-repose.witness.json + stdout table.
Requires: pyhecke, numpy, scipy. Set PYTHONPATH per the bean instructions.
"""
from __future__ import annotations

import json
import sys
import time
from collections import Counter
from pathlib import Path

import mpmath as mp

_ROOT = Path(__file__).resolve().parents[2]
for _p in ("tools/pyhecke/python", "tools/qou-substrate/python",
           "computations", "computations/substrate"):
    sys.path.insert(0, str(_ROOT / _p))

from pyhecke import atom, gram  # noqa: E402
from convolution_provenance import CONVOLUTION  # noqa: E402
from pyhecke.lp_dual_solver import (  # noqa: E402
    gram_pseudo_inverse_solve,
    solve_frobenius_dual_lp,
)
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2] / "tools" / "qou-substrate" / "python"))
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

try:
    from qou_substrate.witness import WitnessBuilder  # noqa: E402
    _HAS_WITNESS = True
except Exception:  # pragma: no cover
    _HAS_WITNESS = False

NF_NAMES = list(gram.NF_NAMES)

# Census atoms with the ν_SDP targets the knot-assignment program must reproduce
# (from conj:canonical-knot-id-sdp / the ρ_F·Vol binding route). '4He' has no
# assigned knot in the corpus (marked None).
CENSUS = {"2H": 1, "3H": 2, "3He": 2, "4He": None}

# Light census + a heavy-A sample to exercise both the finite and overflow paths.
SAMPLE = [(*_nuclide(_lab).zn, _lab) for _lab in ("p", "n", "2H", "3H", "3He", "4He", "7Li", "12C", "16O", "40Ca", "56Fe")]

DUAL_TOL = 1e-9

# The Gram and cost vector as 50-dps decimal STRINGS. `variant_a`'s shadow
# prices are a minimum-norm solve against an exactly-singular G, so they must
# not enter through the f64 view: `gram.gram_matrix()` rounds the entries
# before the pseudo-inverse ever sees them.
_G_MP_STR = gram.gram_matrix_mp_strings()
_T_MP_STR = gram.tr_m_mp_strings()
_KERNEL_DIM = gram_pseudo_inverse_solve(_G_MP_STR, _T_MP_STR)[2]
# Exact-route arithmetic (bean qou-ad4t, issue #20958): the NF is built by the
# float64-free twin `atom.build_atom_nf_mp`, every residual and objective is
# computed in mpf from the 50-dps strings above, and the LP goes through the
# exact rational simplex inside `solve_frobenius_dual_lp` (bean qou-lpdr).
from qou_substrate.precision import set_compute_dps  # noqa: E402
_DPS = 60
set_compute_dps(_DPS)
_G_MP = [[mp.mpf(v) for v in row] for row in _G_MP_STR]
_T_MP = [mp.mpf(v) for v in _T_MP_STR]


def _s(v):
    return None if v is None else mp.nstr(v, _DPS - 5)


def _norm(v):
    return mp.sqrt(mp.fsum(x * x for x in v))


def _G_times(x):
    return [mp.fsum(_G_MP[i][j] * x[j] for j in range(len(x))) for i in range(len(_G_MP))]


def _build_nf(Z: int, N: int):
    nf = atom.build_atom_nf_mp(Z, N, _DPS)
    return [mp.mpf(v) for v in nf] if all(mp.isfinite(v) for v in nf) else None


def _nf_str(nf):
    return [mp.nstr(v, _DPS - 5) for v in nf]


def _variant_a(t, G, Ginv, nf):
    """Drop the net row: min t·x s.t. Gx = nf.

    **G is EXACTLY SINGULAR, and this function used to invert it.** Measured
    2026-08-23 (bean `qou/ftuv`): the determinant tracks the working precision
    instead of converging, sign flip included —

        dps= 60   det(G) = -2.008684335e-57    |eig|min = 1.478983446e-57
        dps=120   det(G) = +5.724314033e-117   |eig|min = 4.215451518e-117

    — which is what an exactly-zero determinant looks like in floating point.
    `G` has a one-dimensional kernel
    `v ≈ (-0.4727, 0.4259, 0.4259, -0.3837, -0.3837, 0.3457)`, confirmed by
    `‖Gv‖∞ = 3.4e-76` at 80 dps.

    Two consequences, and the docstring here previously asserted the opposite
    of both:

    1. *"G is invertible ⇒ nf ∈ range(G) is mathematically guaranteed"* is
       false. `range(G)` is the kernel-perp, and the census `nf` vectors are
       NOT in it: `v·nf / ‖nf‖` is 0.32 (2H), 0.22 (3He), 0.21 (4He) — O(1),
       not round-off. `Gx = nf` has no solution, which is why every sampled
       nucleus reports `rel_resid` between 0.33 and 3.15. That verdict was
       always right; the `x_star` recorded beside it was not.
    2. *"the known infra ceiling (needs mpfr)"* is false for `y`. Precision
       cannot invert a singular matrix — at 120 dps the condition number is
       1e117 and an inverse-based solve still has zero correct digits.

    `y` is nonetheless well defined, because `t` IS in `range(G)`
    (`v·t = -3.4e-76`). It solves `Gy = t` up to a kernel vector, and the
    minimum-norm representative is canonical. `gram_pseudo_inverse_solve`
    computes it. The old inverse-based `y` was not an approximation of it:

        via G⁻¹      0.75,  0.5,   0.25,  0.5,   0.154, -0.311
        minimum-norm 0.777, 0.201, 0.201, -0.181, -0.181, 0.163

    off by 1e7–1e8 relative, and breaking the exact symmetry
    `y[1] = y[2]`, `y[3] = y[4]` that the true solution has — independent
    evidence the old row was round-off rather than a nearby answer.

    The probe's CONCLUSION is unchanged: `y` does not depend on `nf`, so the
    active channels still cannot discriminate nuclei. Only the numbers were
    wrong.
    """
    del Ginv  # the inverse does not exist; kept in the signature for callers
    n_t = len(t)
    # x: `Gx = nf` is unsolvable whenever nf has a kernel component, which is
    # every census nucleus. Report that instead of a vector — an unsolvable
    # system has no solution to record, and writing one presents "no solution"
    # as an answer.
    resid = None
    try:
        _x_str, _x_f64, _k = gram_pseudo_inverse_solve(_G_MP_STR, _nf_str(nf))
        kernel_frac = 0          # in range(G): no kernel component by definition
        kernel_frac_str = "0"
        x = [mp.mpf(v) for v in _x_str]
        resid = _norm([a - b for a, b in zip(_G_times(x), nf)])
        rel = resid / (_norm(nf) + 1)
        feasible = bool(rel < mp.mpf("1e-40"))
        x_out, x_str_out, obj = _x_str, _x_str, mp.fsum(a * b for a, b in zip(_T_MP, x))
    except ValueError as exc:
        # Not in range(G) — genuinely no solution.
        kernel_frac = getattr(exc, "kernel_fraction", None)
        kernel_frac_str = getattr(exc, "kernel_fraction_str", None)
        x_out, x_str_out, obj = None, None, None
        # Residual of the best possible fit: for symmetric G the least-squares
        # residual of Gx = nf is nf's component along ker(G), i.e.
        # kernel_fraction · ‖nf‖ (was numpy lstsq in float64).
        feasible = False
        resid = mp.mpf(kernel_frac_str) * _norm(nf)
        rel = resid / (_norm(nf) + 1)
        _ = exc

    y_str, _y_f64, kernel_dim = gram_pseudo_inverse_solve(_G_MP_STR, _T_MP_STR)
    active = [i for i in range(n_t) if mp.fabs(mp.mpf(y_str[i])) > DUAL_TOL]
    out = {
        "feasible": feasible, "overflow": False,
        "resid": _s(resid), "rel_resid": _s(rel),
        "x_star": x_out, "primal_obj": _s(obj),
        "y_star": y_str, "y_star_str": y_str,
        "active_set": active, "active_count": len(active),
        "gram_kernel_dim": kernel_dim,
        # |v·nf| / ‖nf‖ — how far nf lies outside range(G). Zero would mean
        # solvable. This VARIES by nucleus (0.0027 for ¹⁶O to 0.41 for n,
        # falling with A) where the old constant active-count did not, so it
        # is the one nucleus-dependent quantity the test produces. It does not
        # reproduce the census: ²H (target 1) is 0.323 and ³H (target 2) is
        # 0.332. Recorded as an observable, not as a selectivity claim.
        "nf_out_of_range_fraction": kernel_frac,
        "nf_out_of_range_fraction_str": kernel_frac_str,
        "y_method": "minimum-norm G+ t at 50 dps (G is exactly singular)",
        "arithmetic": "mpf/exact throughout (atom.build_atom_nf_mp, 60 dps)",
    }
    if x_str_out is not None:
        out["x_star_str"] = x_str_out
    return out


def _variant_b(t, G, Ginv, nf):
    """Replace the net RHS with the value consistent with `Gx = nf`, and solve
    the 7-equation LP via the canonical Frobenius-dual solver.

    The consistent net was `1ᵀG⁻¹nf`, which is not computable: `G` is exactly
    singular (see `_variant_a`). It also cannot be rescued by a pseudo-inverse
    here, because `nf` is not in `range(G)` for any census nucleus — kernel
    component 0.21–0.32 of ‖nf‖ — so `Gx = nf` has no solution and no net
    value makes the pair consistent. The old code computed the quantity anyway
    and got `-5.14e14` for the deuteron, an artefact of inverting a matrix
    with no inverse; the LP then reported infeasible, which was the right
    verdict reached for the wrong reason.

    Now the range test comes first and says so directly. Bean `qou/ftuv`.
    """
    del Ginv  # the inverse does not exist
    try:
        x_str, _x_f64, _k = gram_pseudo_inverse_solve(_G_MP_STR, _nf_str(nf))
    except ValueError as exc:
        return {
            "feasible": False, "overflow": False,
            "net_rhs_used": None,
            "x_star": None, "primal_obj": None,
            "y0_star": None, "y_star": None,
            "active_set": [], "active_count": 0,
            "duality_gap": None,
            "nf_out_of_range_fraction": getattr(exc, "kernel_fraction", None),
            "nf_out_of_range_fraction_str": getattr(exc, "kernel_fraction_str", None),
            "solution_undefined_reason": (
                f"Gx = nf has no solution: {exc}. No net RHS can make the "
                f"stacked system consistent."),
        }
    net_consistent = mp.fsum(mp.mpf(v) for v in x_str)
    if not mp.isfinite(net_consistent):
        return {"feasible": False, "overflow": True, "active_count": None}
    res = solve_frobenius_dual_lp(_T_MP_STR, _G_MP_STR, mp.nstr(net_consistent, _DPS - 5),
                                  _nf_str(nf), dual_tol=DUAL_TOL)
    # An INFEASIBLE LP has no solution, and the solver signals that by filling
    # x_star / y_star / the objectives with NaN. Those were published verbatim,
    # which did two bad things: it wrote bare `NaN` tokens (JSON has none, so
    # this witness did not parse under a strict loader), and it presented "no
    # solution exists" as if it were a computed vector.
    #
    # null, not a "nan" marker: an infeasible LP is a MISSING value, not a pole.
    # `feasible`, `active_set` and `net_rhs_used` carry the real information and
    # are kept.
    if not res.feasible:
        return {
            "feasible": False, "overflow": False,
            "net_rhs_used": _s(net_consistent),
            "x_star": None, "primal_obj": None,
            "y0_star": None, "y_star": None,
            "active_set": list(res.active_set),
            "active_count": len(res.active_set),
            "duality_gap": None,
            "solution_undefined_reason": "LP infeasible — no primal/dual point",
        }
    return {
        "feasible": True, "overflow": False,
        "net_rhs_used": _s(net_consistent),
        "x_star": list(res.x_star_str),
        "primal_obj": res.primal_obj_str,
        "y0_star": res.y0_star_str,
        "y_star": list(res.y_star_str),
        "active_set": list(res.active_set),
        "active_count": len(res.active_set),
        "duality_gap": getattr(res, "duality_gap_str", None),
    }


def _full_chart_feasibility(t, G, Ginv):
    """Count feasible nuclei over the whole AME chart for each variant."""
    ame = _ROOT / "qou-mass" / "src" / "qou_mass" / "data" / "ame2020.json"
    entries = json.loads(ame.read_text())["entries"]
    n_total = n_finite = n_overflow = a_feas = b_feas = 0
    a_active = Counter()
    b_active = Counter()
    for e in entries:
        Z, N, A = int(e["Z"]), int(e["N"]), int(e["A"])
        if A < 1:
            continue
        n_total += 1
        try:
            nf = _build_nf(Z, N)
        except Exception:
            n_overflow += 1
            continue
        if nf is None:
            n_overflow += 1
            continue
        ra = _variant_a(t, G, Ginv, nf)
        rb = _variant_b(t, G, Ginv, nf)
        if ra.get("overflow") or rb.get("overflow"):
            # finite nf but G⁻¹nf overflowed in f64 — same heavy-A infra ceiling
            n_overflow += 1
            continue
        n_finite += 1
        if ra["feasible"]:
            a_feas += 1
            a_active[ra["active_count"]] += 1
        if rb["feasible"]:
            b_feas += 1
            b_active[rb["active_count"]] += 1
    return {
        "n_total": n_total, "n_finite_f64": n_finite,
        "n_overflow_heavy": n_overflow,
        "variant_a_feasible": a_feas, "variant_b_feasible": b_feas,
        "variant_a_active_count_hist": {str(k): v for k, v in sorted(a_active.items())},
        "variant_b_active_count_hist": {str(k): v for k, v in sorted(b_active.items())},
    }


def main() -> int:
    t0 = time.monotonic()
    t = _T_MP
    G = _G_MP
    # Exact rank from the MPFR kernel dimension (was np.linalg.matrix_rank on
    # the float64 Gram, which reported 6 for a matrix whose kernel is 1-dim).
    rank = len(_T_MP) - _KERNEL_DIM
    # NOT `np.linalg.inv(G)`. G is exactly singular (kernel dimension 1); see
    # `_variant_a`. The name is kept only because the two variant helpers take
    # it positionally, and neither uses it any more.
    Ginv = None
    yA_str, yA_list, kernel_dim = gram_pseudo_inverse_solve(_G_MP_STR, _T_MP_STR)
    yA = [mp.mpf(v) for v in yA_str]
    print(f"G is 6x6, numerical rank {rank}, kernel dimension {kernel_dim} "
          f"— EXACTLY SINGULAR, so Gx=nf has no unique solution and G⁻¹ does not exist")
    print(f"eigs(G) = {[mp.nstr(e, 6) for e in mp.eigsy(mp.matrix(_G_MP))[0]]}")
    print(f"\nVariant (a) Frobenius shadow prices y = G⁺t, minimum-norm at 50 dps "
          f"(nucleus-INDEPENDENT):")
    print(f"  {dict(zip(NF_NAMES, [mp.nstr(v, 6) for v in yA]))}")
    print(f"  active channels (|y|>tol): "
          f"{[NF_NAMES[i] for i in range(6) if abs(yA[i]) > DUAL_TOL]}  "
          f"(count {sum(1 for v in yA if abs(v) > DUAL_TOL)}) — SAME for every nucleus")

    print(f"\n{'nucleus':8}{'A':>3}  {'ν_SDP tgt':>9}  "
          f"{'(a) feas':>8} {'(a) #chan':>9}  {'(b) feas':>8} {'(b) #chan':>9}")
    per_nucleus = []
    for Z, N, lab in SAMPLE:
        A = Z + N
        nf = None
        try:
            nf = _build_nf(Z, N)
        except Exception:
            pass
        tgt = CENSUS.get(lab)
        tgt_s = "—" if tgt is None else str(tgt)
        if nf is None:
            print(f"{lab:8}{A:>3}  {tgt_s:>9}  {'OVERFLOW (f64 build_atom_nf)':>40}")
            per_nucleus.append({"nucleus": lab, "Z": Z, "N": N, "A": A,
                                "nu_sdp_target": tgt, "overflow": True})
            continue
        ra = _variant_a(t, G, Ginv, nf)
        rb = _variant_b(t, G, Ginv, nf)
        if ra.get("overflow") or rb.get("overflow"):
            print(f"{lab:8}{A:>3}  {tgt_s:>9}  "
                  f"{'G⁻¹nf OVERFLOW (f64 heavy-A ceiling; needs mpfr)':>40}")
            per_nucleus.append({"nucleus": lab, "Z": Z, "N": N, "A": A,
                                "nu_sdp_target": tgt, "overflow": True})
            continue
        ac = "None" if ra["active_count"] is None else str(ra["active_count"])
        bc = "None" if rb["active_count"] is None else str(rb["active_count"])
        print(f"{lab:8}{A:>3}  {tgt_s:>9}  "
              f"{str(ra['feasible']):>8} {ac:>9}  "
              f"{str(rb['feasible']):>8} {bc:>9}")
        per_nucleus.append({
            "nucleus": lab, "Z": Z, "N": N, "A": A, "nu_sdp_target": tgt,
            "variant_a": ra, "variant_b": rb,
        })

    print("\nRunning full-AME-chart feasibility count (both variants)...")
    chart = _full_chart_feasibility(t, G, Ginv)
    print(f"  chart total (A≥1): {chart['n_total']}  "
          f"f64-finite: {chart['n_finite_f64']}  "
          f"heavy overflow: {chart['n_overflow_heavy']}")
    print(f"  variant (a) feasible: {chart['variant_a_feasible']} / {chart['n_total']}  "
          f"active-count hist {chart['variant_a_active_count_hist']}")
    print(f"  variant (b) feasible: {chart['variant_b_feasible']} / {chart['n_total']}  "
          f"active-count hist {chart['variant_b_active_count_hist']}")

    # Selectivity verdict — did either variant reproduce the census {2H:1,3H:2,3He:2}?
    census_rows = {r["nucleus"]: r for r in per_nucleus if r.get("nucleus") in CENSUS}
    a_counts = {k: census_rows[k]["variant_a"]["active_count"]
                for k in ("2H", "3H", "3He") if k in census_rows}
    b_counts = {k: census_rows[k]["variant_b"]["active_count"]
                for k in ("2H", "3H", "3He") if k in census_rows}
    target = {"2H": 1, "3H": 2, "3He": 2}
    a_match = a_counts == target
    b_match = b_counts == target
    a_selective = len(set(chart["variant_a_active_count_hist"].keys())) > 1
    b_selective = len(set(chart["variant_b_active_count_hist"].keys())) > 1
    verdict = {
        "census_target": target,
        "variant_a_census_active_counts": a_counts,
        "variant_b_census_active_counts": b_counts,
        "variant_a_reproduces_census": a_match,
        "variant_b_reproduces_census": b_match,
        "variant_a_has_selective_power": bool(a_selective),
        "variant_b_has_selective_power": bool(b_selective),
        "recovers_selective_nu_sdp": bool((a_match and a_selective)
                                          or (b_match and b_selective)),
    }
    print("\n=== SELECTIVITY VERDICT ===")
    print(f"  census ν_SDP target: {target}")
    print(f"  variant (a) census active-counts: {a_counts}  "
          f"(reproduces={a_match}, chart-selective={a_selective})")
    print(f"  variant (b) census active-counts: {b_counts}  "
          f"(reproduces={b_match}, chart-selective={b_selective})")
    print(f"  RECOVERS A SELECTIVE ν_SDP?  {verdict['recovers_selective_nu_sdp']}")

    findings = [
        "G (H_3 NF Gram at q_0) is 6x6 with exact rank 5 (kernel dimension 1, "
        "det(G) tracks working precision). So Gx=nf is solvable only when nf has "
        "no component along ker(G), and then only up to a kernel vector.",
        "Variant (a) [drop net], solved in mpmath at 60 dps (2026-12-27, issue "
        f"20958): {chart['variant_a_feasible']}/{chart['n_total']} nuclei pass, "
        f"{chart['n_overflow_heavy']} overflow (the old float64 run overflowed on "
        "1336 and passed 0). A pass means the kernel component of nf is below "
        "the solver's cutoff 10^(-0.8*50) = 1e-40 of ||nf||, not that it is "
        "exactly zero. Measured: that fraction is 0.32 at A=2, 2.7e-3 at A=16, "
        "5.8e-29 at A=56 (the same at 60 and 100 dps), and below working "
        "precision from about A=120 on. So the light nuclei fail and the heavy "
        "ones pass on a threshold, which is a statement about how fast the "
        "kernel component decays with A, not about selectivity. The shadow "
        "prices y=G^+t do not depend on nf, so every passing nucleus has the "
        "same 6 active channels: zero selective power.",
        "Variant (b) [net RHS = 1^T x]: solved by pyhecke's exact rational "
        f"simplex (solve_frobenius_dual_lp), {chart['variant_b_feasible']}/"
        f"{chart['n_total']} feasible. Exact arithmetic on 60-digit inputs has no "
        "tolerance, so any kernel component, however small, makes Gx=nf "
        "infeasible. Non-selective either way.",
        "VERDICT (honest NEGATIVE, and STRONGER after the 2026-08-23 correction): "
        "re-posing does NOT recover a selective ν_SDP. G is exactly singular "
        "(kernel dimension 1), so the Frobenius test is not an invertible linear "
        "solve — and the census nf vectors are not in range(G) (kernel component "
        "0.17–0.41 of ‖nf‖), so `Gx = nf` has NO solution for any of them. The "
        "test was previously reported as feasible for 20 of them; that was a "
        "false positive, not selectivity: `|G⁻¹| ~ 7.6e15` made x large enough "
        "that `Gx` reproduced nf to 2e-16 through round-off alone, and the "
        "relative-residual check passed on it. Either way the test cannot "
        f"discriminate the census {target}: it now admits nothing rather than "
        "everything. ν_SDP stays underived. No fit wired. Bean `qou/ftuv`.",
    ]
    for f in findings:
        print(f"\n- {f}")

    if _HAS_WITNESS:
        w = WitnessBuilder("frobenius-repose", engine="mpmath", start_time=t0)
        w.set_description(
            "Re-posed Frobenius per-nucleus admissibility (bean qou-vd7j): removes "
            "the inconsistent net row two ways — (a) drop 1ᵀx=A, (b) replace its "
            "RHS with the net consistent with Gx=nf. CORRECTED 2026-08-23 "
            "(bean qou/ftuv): G is EXACTLY SINGULAR (kernel dimension 1), so "
            "Gx=nf is not a unique linear solve and the census nf vectors are "
            "not in range(G) at all. Both variants are NON-SELECTIVE either "
            "way. Honest negative: re-posing does not recover ν_SDP."
        )
        w.add_data("gram_rank", rank)
        w.add_data("convolution", CONVOLUTION)
        # `rank` is numpy's f64 estimate; the real answer is the MPFR kernel
        # dimension, which is 1. Record both rather than the f64 verdict alone.
        w.add_data("gram_invertible", False)
        w.add_data("gram_kernel_dim", _KERNEL_DIM)
        w.add_data("gram_singular_evidence",
                   "det(G) tracks working precision: -2.008684335e-57 at 60 dps, "
                   "+5.724314033e-117 at 120 dps (sign flip) — an exactly-zero "
                   "determinant seen through floating point.")
        w.add_data("variant_a_shadow_prices_G_invT_t", list(yA_str))
        w.add_data("per_nucleus_sample", per_nucleus)
        w.add_data("full_chart", chart)
        w.add_data("selectivity_verdict", verdict)
        w.add_data("findings", findings)
        w.add_assertion(
            name="gram_exactly_singular",
            computed=_KERNEL_DIM, expected=1, tolerance=0,
            source="MPFR kernel dimension of gram_matrix; replaces gram_full_rank_forces_unique_solve (expected rank 6), which the 2026-08-23 correction in this file's docstring already showed false",
        )
        w.add_assertion(
            name="repose_is_non_selective",
            computed=int(verdict["recovers_selective_nu_sdp"]), expected=0, tolerance=0,
            source="neither variant reproduces the census AND is chart-selective",
        )
        out = w.save()
        print(f"\nWitness: {out}")
    else:
        out = _ROOT / "computations" / "frobenius-repose.witness.json"
        out.write_text(json.dumps({
            "gram_rank": rank, "per_nucleus_sample": per_nucleus,
            "full_chart": chart, "selectivity_verdict": verdict,
            "findings": findings}, indent=2))
        print(f"\nWitness (no WitnessBuilder): {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
