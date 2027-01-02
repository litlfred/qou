"""
LP-dual solver — first-class infrastructure for operator-selection LPs.

Per `prop:operator-selection-lp`, every knot-operator-selection block
must compute BOTH primal and dual:

    primal: min Σ t_i x_i  s.t.  Σ x_i = n_target,  Gx ≥ 0,  x_i ≥ -M
    dual:   max n_target · y_0 − M Σ w_j  s.t.  y_0 + Σ G_{ij} y_i + w_j = t_j,
            y_i ≥ 0, w_j ≥ 0   (equalities: x is free apart from the box)

The dual variables are the SHADOW PRICES:
    y_0^*  = marginal cost of unit target mass (binding-energy density)
    y_i^*  = saturation price of channel i (zero if slack, positive if tight)

The active demand channels are A = {i : y_i^* > 0} — the
"most receptive sub-braids on the shell".

Strong duality (no LP duality gap):
    Σ t_i x_i^*  =  n_target · y_0^* − M Σ w_j^*
(= n_target · y_0^* when no box constraint is active).

This module is the canonical entry point. Any operator-selection
compute SHOULD use `solve_operator_selection_lp` to get a witness
that includes BOTH primal (coefficients) and dual (shadow prices).

The `verify_dual_present` validator checks that any operator-selection
witness JSON includes the required dual fields, so the LP dual
computation cannot be silently omitted again.
"""
from __future__ import annotations

import json
import os
import warnings
from dataclasses import dataclass
from pathlib import Path
from typing import Optional

import numpy as np


@dataclass
class LpDualResult:
    """Both sides of the operator-selection LP, with strong-duality check.

    Required fields per `prop:operator-selection-lp`:
      x_star          — primal optimum (knot operator coefficients)
      y0_star         — dual: shadow price of net constraint
      y_star          — dual: shadow prices of Frobenius constraints (≥ 0)
      active_set      — indices i with y_star[i] > tol
      primal_obj      — Σ t_i x_i^*
      dual_obj        — n_target · y0^*
      duality_gap     — |primal_obj - dual_obj|  (should be ~0)
    """
    x_star: list[float]
    y0_star: float
    y_star: list[float]
    active_set: list[int]
    primal_obj: float
    dual_obj: float
    duality_gap: float
    feasible: bool
    # Full-precision decimal strings, populated ONLY by the clarabel-MPFR
    # backend. The solver already works at `prec_bits` (~50 dps) and already
    # returns its answer as decimal strings; until now `_lp_result_from_dict`
    # ran them through `float()` and threw ~35 digits away at the very last
    # step, so no caller could get a float64-free result no matter how the
    # inputs were supplied (bean qou-t0rf). `None` on the scipy path, which
    # genuinely has nothing beyond f64 to report.
    x_star_str: Optional[list] = None
    y0_star_str: Optional[str] = None
    y_star_str: Optional[list] = None
    primal_obj_str: Optional[str] = None
    dual_obj_str: Optional[str] = None
    duality_gap_str: Optional[str] = None
    # CERTIFIED RESIDUALS — the gap recomputed from the published certificate.
    #
    # `duality_gap` above is the SOLVER's own arithmetic: it computes the
    # answer and then grades itself, so a witness asserting `duality_gap ~ 0`
    # asserts nothing an independent reader could check. These three fields
    # are `duality_gap_residuals()` applied to (t, G, n_target) and the
    # returned x*/y*, in mpmath, at the precision of the inputs — i.e. the
    # instantiation of `QOU.Mathlib.LPDuality.duality_gap_decomposition`
    # (sorry-free) at this LP. `None` when the residuals could not be formed
    # (infeasible solve, or mpmath unavailable).
    residual_primal_str: Optional[str] = None
    residual_dual_str: Optional[str] = None
    gap_recomputed_str: Optional[str] = None
    kkt_primal_residual_str: Optional[str] = None
    kkt_dual_residual_str: Optional[str] = None
    min_slack_str: Optional[str] = None
    # `qou-fu8c` (2026-11-25) identifiability masks for zero-cost / unconstrained
    # dual rows (`u_identified[i] is False` => `y_star_masked_str[i] is None` and
    # `y_star_intervals[i] == ["0", "+inf"]`).
    u_identified: Optional[list] = None
    y_star_masked_str: Optional[list] = None
    y_star_intervals: Optional[list] = None
    #: Set only when the false-infeasible rescue fired: the power of two the
    #: cost vector was scaled by before re-solving. `None` on a normal solve.
    #: Present so a witness records that the raw solve was rejected rather
    #: than the rescue happening silently.
    rescaled_by_pow2: Optional[int] = None
    #: Set when the Rust tolerance ladder had to loosen to converge; carries
    #: the full ladder so a witness records the tolerance its numbers actually
    #: meet rather than the one that was requested.
    loosened_status: Optional[str] = None
    # WHICH SOLVER PRODUCED THIS, and at what width.
    #
    # `backend="auto"` picks clarabel-MPFR when the Rust binary is on disk and
    # falls through to scipy f64 when it is not — silently, by default. So the
    # same producer run in CI, in a fresh container, and on a developer box
    # could write witnesses differing by ~28 orders of magnitude in residual
    # with nothing in the file saying which had happened. A witness that does
    # not record how it was solved cannot be told apart from one solved the
    # other way.
    #
    # `"clarabel-mpfr"` with `precision_bits` set, or `"scipy-highs"` with
    # `precision_bits = 53`. Always emitted by `to_dict()`.
    backend: Optional[str] = None
    precision_bits: Optional[int] = None
    #: Exact backend only (bean qou-lpdr): the four KKT checks of the exact
    #: rational simplex, each verified in Q (a failed check raises instead),
    #: and the solver status when the LP is infeasible / unbounded.
    exact_certificate: Optional[dict] = None
    exact_status: Optional[str] = None

    def to_dict(self) -> dict:
        """Serialize both sides of the LP.

        The numeric fields are kept verbatim: every existing consumer does
        arithmetic on them (`sum(r["y_star"] ...)`, `r["duality_gap"] < 1e-6`),
        so turning them into strings here would break readers silently rather
        than loudly.

        When the clarabel-MPFR backend supplied full-precision decimals, they
        are emitted ALONGSIDE as `*_str`. Before this, `_lp_result_from_dict`
        kept them on the dataclass (bean `qou-t0rf`) but `to_dict` dropped them
        again, so a ~50-dps solve still reached its witness as f64 — the same
        truncation qou-t0rf fixed one layer up, re-applied at the last step.
        `None` on the scipy path, which has nothing beyond f64 to report; the
        key is omitted rather than emitted as null, so a reader can use
        `"y_star_str" in d` to ask "was this solved at precision?".
        """
        d = {
            "x_star": list(self.x_star),
            "y0_star": float(self.y0_star),
            "y_star": list(self.y_star),
            "active_set": list(self.active_set),
            "primal_obj": float(self.primal_obj),
            "dual_obj": float(self.dual_obj),
            "duality_gap": float(self.duality_gap),
            "feasible": bool(self.feasible),
        }
        if self.backend is not None:
            d["backend"] = self.backend
        if self.precision_bits is not None:
            d["precision_bits"] = int(self.precision_bits)
        if self.rescaled_by_pow2 is not None:
            d["rescaled_by_pow2"] = int(self.rescaled_by_pow2)
        if self.loosened_status is not None:
            d["loosened_status"] = str(self.loosened_status)
        if self.exact_certificate is not None:
            d["exact_certificate"] = dict(self.exact_certificate)
        if self.exact_status is not None:
            d["exact_status"] = str(self.exact_status)
        for key, val in (
            ("x_star_str", self.x_star_str),
            ("y0_star_str", self.y0_star_str),
            ("y_star_str", self.y_star_str),
            ("primal_obj_str", self.primal_obj_str),
            ("dual_obj_str", self.dual_obj_str),
            ("duality_gap_str", self.duality_gap_str),
            ("residual_primal_str", self.residual_primal_str),
            ("residual_dual_str", self.residual_dual_str),
            ("gap_recomputed_str", self.gap_recomputed_str),
            ("kkt_primal_residual_str", self.kkt_primal_residual_str),
            ("kkt_dual_residual_str", self.kkt_dual_residual_str),
            ("min_slack_str", self.min_slack_str),
            ("u_identified", self.u_identified),
            ("y_star_masked_str", self.y_star_masked_str),
            ("y_star_intervals", self.y_star_intervals),
        ):
            if val is not None:
                d[key] = list(val) if isinstance(val, (list, tuple)) else str(val)
        return d


#: Every full-precision companion either result class can carry. Kept as one
#: tuple so a new `*_str` field is picked up by `provenance()` automatically
#: rather than needing a matching edit in ten producers.
PROVENANCE_STR_FIELDS = (
    "x_star_str", "y0_star_str", "y_star_str",
    "X_star_str", "Z_star_str", "eigenvalues_str",
    "primal_obj_str", "dual_obj_str", "duality_gap_str",
    "residual_primal_str", "residual_dual_str", "gap_recomputed_str",
    "kkt_primal_residual_str", "kkt_dual_residual_str", "min_slack_str",
)


def provenance(res) -> dict:
    """Solver provenance + full-precision companions, to spread into a witness row.

    Producers do not all serialize via `to_dict()`. Most cherry-pick the
    numeric fields off the result and `float()`-cast each one, which drops
    `backend`, `precision_bits` and every `*_str` companion at the last
    step. That is the *same* truncation `qou-t0rf` fixed on the dataclass
    and this module's `to_dict` docstring describes fixing again one layer
    up — recurring a third time, in the producers. Spreading `provenance(res)`
    into the row keeps "which solver, at what precision, with what digits"
    attached to the numbers it describes.

    Keys are omitted rather than emitted as null, so a reader can ask
    `"backend" in row` / `"y_star_str" in row` and get a truthful answer;
    an all-f64 scipy solve contributes `backend`/`precision_bits` only.
    """
    # Accepts either a result dataclass or its `to_dict()`: producers hold
    # both forms, and a helper that silently returned `{}` for the dict form
    # would be an absent check indistinguishable from a passing one.
    if isinstance(res, dict):
        def _get(key):
            return res.get(key)
    else:
        def _get(key):
            return getattr(res, key, None)

    out: dict = {}
    backend = _get("backend")
    if backend is not None:
        out["backend"] = str(backend)
    bits = _get("precision_bits")
    if bits is not None:
        out["precision_bits"] = int(bits)
    resc = _get("rescaled_by_pow2")
    if resc is not None:
        out["rescaled_by_pow2"] = int(resc)
    loose = _get("loosened_status")
    if loose is not None:
        out["loosened_status"] = str(loose)
    for key in PROVENANCE_STR_FIELDS:
        val = _get(key)
        if val is not None:
            out[key] = list(val) if isinstance(val, (list, tuple)) else str(val)
    for key in ("u_identified", "y_star_masked_str", "y_star_intervals"):
        val = _get(key)
        if val is not None:
            out[key] = list(val)
    # An SdpDualResult names its strings after the SDP (X_star_str,
    # Z_star_str = [y0, *y]), but producers surface its numbers under the
    # LP contract's names (x_star, y0_star, y_star). Emit the LP-named
    # companions too, so each float in the row has its string beside it.
    # Never overwrite a companion the result already carries.
    if "x_star_str" not in out and "X_star_str" in out:
        out["x_star_str"] = list(out["X_star_str"])
    z_str = out.get("Z_star_str")
    if z_str and "y0_star_str" not in out and "y_star_str" not in out:
        out["y0_star_str"] = z_str[0]
        out["y_star_str"] = list(z_str[1:])
    return out


#: Backend label of the exact rational simplex (bean qou-lpdr). Replaces the
#: scipy-HiGHS float64 solves this module used to fall back to.
EXACT_BACKEND = "exact-rational-simplex"


def _exact_lp_result(res: dict, d: int, *, y0, y, x_dual_obj, active_set,
                     certificate) -> LpDualResult:
    """Wrap an exact `simplex_lp` solve as an `LpDualResult`.

    The float fields are the f64 VIEW of exact rationals (callers do f64
    arithmetic on them); the `*_str` companions carry 60 significant digits
    of the same exact values.
    """
    from .exact_simplex import frac_str
    x = res["x"]
    primal = res["fun"]
    gap = abs(primal - x_dual_obj)
    out = LpDualResult(
        x_star=[float(v) for v in x],
        y0_star=float(y0),
        y_star=[float(v) for v in y],
        active_set=active_set,
        primal_obj=float(primal),
        dual_obj=float(x_dual_obj),
        duality_gap=float(gap),
        feasible=True,
        x_star_str=[frac_str(v) for v in x],
        y0_star_str=frac_str(y0),
        y_star_str=[frac_str(v) for v in y],
        primal_obj_str=frac_str(primal),
        dual_obj_str=frac_str(x_dual_obj),
        duality_gap_str=frac_str(gap),
        backend=EXACT_BACKEND,
        precision_bits=None,
    )
    out.exact_certificate = dict(certificate)
    return out


def _infeasible_result(d: int, backend: str, why: str = "") -> LpDualResult:
    out = LpDualResult(
        x_star=[float("nan")] * d, y0_star=float("nan"),
        y_star=[float("nan")] * d, active_set=[],
        primal_obj=float("nan"), dual_obj=float("nan"),
        duality_gap=float("nan"), feasible=False,
        backend=backend, precision_bits=None,
    )
    if why:
        out.exact_status = why
    return out


def _as_rows(t, G):
    """`t`, `G` as plain nested lists (keeps strings / mpf / Fraction intact)."""
    t_l = t.tolist() if hasattr(t, "tolist") else list(t)
    G_l = G.tolist() if hasattr(G, "tolist") else [list(r) for r in G]
    return t_l, G_l


def solve_frobenius_dual_lp(
    t: np.ndarray,
    G: np.ndarray,
    n_target: float,
    u_demand: np.ndarray,
    *,
    M_bound: float = 1e6,
    dual_tol: float = 1e-9,
) -> LpDualResult:
    """Frobenius-dual minimum-action LP — TIGHTER than the basic
    Gx ≥ 0 inequality formulation.

    Problem:
        min t · x
        s.t. 1ᵀ x = n_target
             G x = u_demand          (equality, not inequality)

    The equality on G x = u_demand selects the unique x whose
    Frobenius pairing with the basis matches a target "demand
    vector" u_demand (typically the demand profile at the magic
    shell). This is the closed-form Frobenius-dual minimum-action
    formulation per `confinement-operator-selection.py`.

    Dual:
        max n_target · y_0 + u_demand · y
        s.t. y_0 · 1 + Gᵀ y = t      (no positivity on y here)

    Both y_0 and the y vector are returned; strong duality verified.
    """
    # Exact rational simplex with a verified KKT certificate (bean qou-lpdr);
    # was scipy `linprog(method="highs")` in float64. Inputs are read without
    # rounding (`exact_simplex.to_fraction`: a float64 as its repr decimal,
    # as the clarabel path reads it), so an equality system that is
    # consistent only up to rounding is reported INFEASIBLE here rather than
    # accepted within HiGHS's 1e-7 tolerance. Compute a derived right-hand
    # side from the same rationals (see phase_b_lr_branching_constraint_probe).
    from .exact_simplex import simplex_lp, to_fraction

    t_l, G_l = _as_rows(t, G)
    u_l = u_demand.tolist() if hasattr(u_demand, "tolist") else list(u_demand)
    d = len(t_l)
    # The net row goes LAST: when it is implied by G x = u (e.g. G diagonal
    # and n_target = Σ u_j/G_jj), the equality duals form a one-parameter
    # family, and the simplex then leaves the LAST dependent row's artificial
    # basic, i.e. reports the dual point with y0 = 0 (what HiGHS's presolve
    # reported too). The certificate holds for any point of the family.
    res = simplex_lp(
        t_l, A_eq=G_l + [[1] * d], b_eq=u_l + [n_target],
        bounds=[(-to_fraction(M_bound), None)] * d,
    )
    if not res["success"]:
        return _infeasible_result(d, EXACT_BACKEND, res["status"])
    y0 = res["eqlin"][d]
    y = res["eqlin"][:d]
    tol = to_fraction(dual_tol)
    active_set = [i for i, v in enumerate(y) if abs(v) > tol]
    dual_obj = to_fraction(n_target) * y0 + sum(
        (to_fraction(u_l[i]) * y[i] for i in range(d)), 0)
    return _exact_lp_result(res, d, y0=y0, y=y, x_dual_obj=dual_obj,
                            active_set=active_set,
                            certificate=res["certificate"])


def _find_qou_gg_cli_bin(explicit: Optional[str] = None) -> Optional[str]:
    """Locate the ``qou-gg-cli`` binary (built by default workspace builds).

    ``qou-gg-cli`` links ``crates/qou-clarabel`` (`Clarabel.rs` @ `37f06c3` MPFR)
    and supports bounded-RSS TLS-isolated single (`--lp-single`), batch JSON
    (`--lp-batch`), and streaming JSONL (`--lp-batch-jsonl`) modes.
    """
    if explicit and os.path.exists(explicit):
        return explicit
    env = os.environ.get("QOU_GG_CLI_BIN")
    if env and os.path.exists(env):
        return env
    for tdir in (
        os.environ.get("CARGO_TARGET_DIR"),
        "/tmp/qou-shared-cargo-target",
    ):
        if tdir:
            cand = Path(tdir) / "release" / "qou-gg-cli"
            if cand.exists():
                return str(cand)
    for parent in Path(__file__).resolve().parents:
        cand = parent / "target" / "release" / "qou-gg-cli"
        if cand.exists():
            return str(cand)
    return None


def _find_clarabel_lp_bin(explicit: Optional[str] = None) -> str:
    """Locate the ``clarabel-operator-selection-lp`` binary.

    Search order: explicit arg, ``$QOU_CLARABEL_LP_BIN``,
    ``$CARGO_TARGET_DIR/release/``, workspace ``target/release/``,
    ``crates/hecke-engine/target/release/``, then legacy
    ``tools/hecke-engine/target/release/``.
    """
    import os

    if explicit:
        return explicit
    env = os.environ.get("QOU_CLARABEL_LP_BIN")
    if env:
        return env
    cargo_target = os.environ.get("CARGO_TARGET_DIR")
    if cargo_target:
        cand = Path(cargo_target) / "release" / "clarabel-operator-selection-lp"
        if cand.exists():
            return str(cand)
    rels = (
        Path("target") / "release" / "clarabel-operator-selection-lp",
        Path("crates") / "hecke-engine" / "target" / "release" / "clarabel-operator-selection-lp",
        Path("tools") / "hecke-engine" / "target" / "release" / "clarabel-operator-selection-lp",
    )
    for parent in Path(__file__).resolve().parents:
        for rel in rels:
            cand = parent / rel
            if cand.exists():
                return str(cand)
    raise FileNotFoundError(
        "clarabel-operator-selection-lp not found. Build it via\n"
        "  cargo build --release -p hecke-engine "
        "--features clarabel-mpfr --bin clarabel-operator-selection-lp\n"
        "or set $QOU_CLARABEL_LP_BIN."
    )


def _mpf_or_float(x):
    """Decimal string / mpf / number -> mpmath mpf when available, else float."""
    try:
        import mpmath as mp
    except ImportError:
        return float(x)
    return mp.mpf(x) if not isinstance(x, mp.mpf) else x


def _rescale_mpfr_result(out: dict, s, G_str, d: int, *, dps: int = 50) -> dict:
    """Undo the objective normalisation, and re-derive the active set.

    TWO DISTINCT DEFECTS, both found on the H_9 (triton, 28-pair) LP of
    `wedderburn_lp_ew_wiring.py` while porting it off float64 (bean qou-q7f1).

    (1) ACCURACY — the objective was normalised before the solve because
        `operator_selection_lp.rs` hardcodes ABSOLUTE Clarabel tolerances
        (`tol_gap_abs = tol_feas = 1e-12`). On an LP whose optimum is
        1.67e-9 that is a *relative* tolerance of 6e-4, so the solver
        returns `Solved` four significant figures short — measured 1.4e-5
        relative on the primal, 6.4e-6 on the dual, i.e. WORSE than the f64
        scipy answer it was supposed to improve on. `prec_bits` never helped
        (identical results from 167 to 384 bits) because the arithmetic was
        never the limit; the stopping rule was. Scaling `t -> t*s` leaves
        the argmin `x` and the active set invariant and scales the objective
        and every dual by `s`, so it is an exact reformulation. Measured on
        that LP: 6.4e-6 -> 4.7e-11 relative dual error.

    (2) CORRECTNESS — `active_set` came back as ALL 28 indices where scipy
        reported none. It is thresholded as `y_i > dual_tol` with an
        absolute `dual_tol` (default 1e-9), and an interior-point method
        never drives `y` to exactly zero: the residual centring terms were
        ~4e-8, above the threshold, so every constraint was labelled
        binding. Complementary slackness settles it — `min (Gx)_i = 2.4e-9`
        with `(Gx)_i / sum_j |G_ij x_j| = 0.96..0.997`, i.e. no cancellation
        at all, so every Frobenius row is genuinely strictly slack and the
        true `y` is zero. Per AGENTS.md the active set IS the deliverable
        ("the active demand channels are the most receptive sub-braids"), so
        shipping 28 false ones as a precision upgrade would have been a
        substantive wrong claim dressed as a refinement.

        The active set is therefore re-derived from PRIMAL SLACK — a row is
        active iff `(Gx)_i` is negligible against its own term scale — which
        is what "tight Frobenius constraint" means, and is scale-free. This
        corrects an IPM artifact on the clarabel path only; the scipy path
        is a vertex method whose `y` is exactly zero or genuinely positive,
        and is left alone.
    """
    try:
        import mpmath as mp
    except ImportError:
        return out

    with mp.workdps(max(50, dps + 8)):
        inv = 1 / _mpf_or_float(s)
        # (1) unscale every quantity carrying one power of the objective.
        for key in ("y0_star", "primal_obj", "dual_obj", "duality_gap"):
            if key in out:
                out[key] = float(_mpf_or_float(out[key]) * inv)
            ks = key + "_str"
            if ks in out and out[ks] is not None:
                out[ks] = mp.nstr(_mpf_or_float(out[ks]) * inv, max(50, dps))
        if "y_star" in out:
            out["y_star"] = [float(_mpf_or_float(v) * inv) for v in out["y_star"]]
        if out.get("y_star_str"):
            out["y_star_str"] = [mp.nstr(_mpf_or_float(v) * inv, max(50, dps))
                                 for v in out["y_star_str"]]

        # (2) active set from the DUAL, gated on the dual being non-zero.
        #
        # SUPERSEDES the primal-slack rule described in (2) above, 2026-08-24,
        # by owner ruling after the primal rule was measured against scipy's
        # vertex method on 27 constructed LPs:
        #
        #     primal slack   9/27      (0 of 18 with a DIAGONAL G)
        #     dual           27/27
        #
        # The primal rule is not merely inaccurate for a diagonal `G`, it is
        # VACUOUS: row `i` then has exactly one non-zero term, so
        # `|(Gx)_i| / sum_j |G_ij x_j|` is identically 1 whenever `x_i != 0`
        # and 0/0 otherwise. It can never report a row tight. On `G = I` with
        # d=12, where the truth is that the eleven zero components of `x` are
        # binding, scipy reports eleven and the primal rule reports none.
        # The `x_i` sit at ~1e-42 rather than 0 (an IPM never reaches the
        # bound exactly), which is what makes the ratio 1 instead of 0/0.
        #
        # THE GATE IS NOT OPTIONAL, and this is the subtle half. A bare
        # relative dual test -- active iff `|y_i| > 1e-8 * max_j |y_j|` --
        # scores 27/27 on that suite and still REINTRODUCES the exact bug
        # defect (2) was written to fix, because normalising `y` by its own
        # maximum turns an all-noise dual into an all-active answer. Measured
        # on the committed corpus: `wedderburn-lp-ew-wiring` carries
        # `max|y| = 1.19e-105` against `y0_star = 5.24e-06`, i.e. the row
        # duals ARE zero and no Frobenius row is binding (scipy agrees, and
        # `active_set: []` is what ships) -- yet the bare relative rule calls
        # all 28 rows active. Six other blocks behave the same way
        # (`r5-full-canonical-knot-solver` x2, `option-b-proton-mass-full-chain`
        # x2, `two-quark-active-set-mahler-sweep`, and a second wedderburn
        # deliverable block).
        #
        # So the row duals are first compared against `y0_star`, the NET-row
        # dual, which prices the one constraint that is always binding and is
        # therefore the natural scale for "is `y` anything at all". If the
        # whole row-dual vector is negligible against it, nothing is active.
        # Only then does the relative test choose among the rows.
        #
        # Both constants are `1e-8`, and it is the solver's own
        # `reduced_tol_feas` from `operator_selection_lp.rs` -- its statement
        # of what it will not distinguish -- not a fitted value. Separation is
        # not marginal in either direction: on the ground-truth suite the
        # active rows sit at 1e-2..1e0 of `max|y|` and the inactive at 1e-42.
        ys = out.get("y_star_str") or out.get("y_star")
        if ys is not None and len(ys) == d:
            y = [abs(_mpf_or_float(v)) for v in ys]
            y0 = abs(_mpf_or_float(out.get("y0_star_str")
                                   or out.get("y0_star") or 0))
            ymax = max(y) if y else mp.mpf(0)
            tol = mp.mpf("1e-8")
            if ymax == 0 or ymax <= tol * y0:
                active = []          # the dual is numerically zero: nothing binds
            else:
                active = [i for i, v in enumerate(y) if v > tol * ymax]
            out["active_set"] = active

    return out


def _lp_result_from_dict(out: dict, d: int) -> LpDualResult:
    """Build an ``LpDualResult`` from the clarabel binding/CLI output dict."""
    if not out or "error" in out or not out.get("feasible", False):
        return LpDualResult(
            x_star=[float("nan")] * d, y0_star=float("nan"),
            y_star=[float("nan")] * d, active_set=[],
            primal_obj=float("nan"), dual_obj=float("nan"),
            duality_gap=float("nan"), feasible=False,
            # An infeasible verdict is a claim about the LP, and which solver
            # made it matters — clarabel returns false infeasibles on
            # badly-conditioned costs where HiGHS succeeds. Recording the
            # backend is what let that be diagnosed rather than believed.
            backend="clarabel-mpfr", precision_bits=None,
        )
    return LpDualResult(
        x_star=[float(v) for v in out["x_star"]],
        y0_star=float(out["y0_star"]),
        y_star=[float(v) for v in out["y_star"]],
        active_set=[int(i) for i in out["active_set"]],
        primal_obj=float(out["primal_obj"]),
        dual_obj=float(out["dual_obj"]),
        duality_gap=float(out["duality_gap"]),
        feasible=True,
        # Keep what the solver actually computed, alongside the f64 view.
        #
        # This used to read `str(out["y0_star"])` -- the *f64* key -- while
        # the genuine MPFR decimals sat right beside it under `y0_star_str`.
        # Both transports emit them (the CLI formats them from the MPFR
        # values; the PyO3 binding returns them as `str`/`list[str]`
        # alongside its f64 convenience view), so the digits were always
        # there and always discarded:
        #
        #   y0_star      0.9999999999997836                    (f64, 17 sig)
        #   y0_star_str  9.999999999997835691118368666860018…e-1  (52 sig)
        #
        # So `qou-t0rf` -- which added these fields to stop `float()`
        # throwing ~35 digits away -- fixed the storage and kept the wrong
        # source, and every `*_str` since has been f64 wearing a string.
        # That is worse than an absent field: a reader takes `*_str` as the
        # authoritative value precisely because it is a string.
        **_str_fields_if_decimal(out),
        u_identified=list(out["u_identified"]) if out.get("u_identified") is not None else None,
        y_star_masked_str=list(out["y_star_masked_str"]) if out.get("y_star_masked_str") is not None else None,
        y_star_intervals=list(out["y_star_intervals"]) if out.get("y_star_intervals") is not None else None,
        kkt_primal_residual_str=str(out["kkt_primal_residual_str"]) if out.get("kkt_primal_residual_str") is not None else None,
        kkt_dual_residual_str=str(out["kkt_dual_residual_str"]) if out.get("kkt_dual_residual_str") is not None else None,
        min_slack_str=str(out["min_slack_str"]) if out.get("min_slack_str") is not None else None,
        backend="clarabel-mpfr",
        precision_bits=int(out["precision_bits"]) if out.get("precision_bits") else None,
    )


_STR_KEYS = ("x_star", "y0_star", "y_star", "primal_obj", "dual_obj",
             "duality_gap")


def _str_fields_if_decimal(out: dict) -> dict:
    """`*_str` kwargs, taken only from a source that really sent decimals.

    Reads the solver's own `*_str` key first -- that is the MPFR value, and
    reading the f64 key instead was the defect this replaces. Falls back to
    the plain key only when it is itself a string. A float is DROPPED rather
    than stringified: `str(0.9999999999997836)` fabricates an authoritative
    -looking field carrying no digits beyond f64. Absent is honest.
    """
    def _pick(key):
        val = out.get(f"{key}_str", out.get(key))
        if isinstance(val, str):
            return val
        if isinstance(val, (list, tuple)):
            return list(val) if all(isinstance(v, str) for v in val) else None
        return None

    return {f"{k}_str": v for k in _STR_KEYS if (v := _pick(k)) is not None}




def _input_dps(rows) -> int:
    """Significant decimal digits actually present in a decimal-string matrix.

    Rank determination cannot be sharper than the data. Returns at least 15 so
    an all-integer matrix (``"1"``, ``"0"``) is not treated as one-digit data.
    """
    best = 0
    for row in rows:
        cells = row if isinstance(row, (list, tuple)) else [row]
        for cell in cells:
            digits = str(cell).lstrip("-").replace(".", "")
            # strip a leading exponent-free zero run, then drop any exponent
            digits = digits.split("e")[0].split("E")[0].lstrip("0")
            best = max(best, len(digits))
    return max(best, 15)


def gram_pseudo_inverse_solve(G_str, rhs_str, *, dps: int = 50,
                              cutoff_rel_dps: float = 0.8):
    """Minimum-norm solve of ``G y = rhs`` for a SYMMETRIC, possibly SINGULAR G.

    Use this instead of an inverse whenever `G` is a Gram matrix that may be
    rank-deficient. Measured 2026-08-23 on the H_3 six-channel Gram (bean
    `qou/ftuv`), `G` is **exactly singular**: its determinant tracks the
    working precision rather than converging to a value ---

        dps= 60   det(G) = -2.008684335e-57   |eig|min = 1.478983446e-57
        dps=120   det(G) = +5.724314033e-117  |eig|min = 4.215451518e-117

    --- sign flip included, which is what a determinant of exactly zero looks
    like when it is computed in floating point. `G` has a one-dimensional
    kernel, so `G^-1` does not exist and no amount of precision creates it:
    at 120 dps the condition number is 1e117 and an inverse-based solve still
    has zero correct digits.

    What that cost: `frobenius_repose_probe.py` computed `y = G^-T t` through
    `numpy.linalg.inv` and recorded the result. The committed values

        f64 (via the nonexistent inverse)   0.75, 0.5,    0.25,  0.5,    0.154, -0.311
        minimum-norm (this function)        0.777, 0.201, 0.201, -0.181, -0.181, 0.163

    differ by factors of 1e7--1e8, and the f64 row BREAKS a symmetry the true
    solution has exactly (`y[1] == y[2]`, `y[3] == y[4]`) --- independent
    evidence that it is round-off, not an approximation.

    The minimum-norm solution IS well defined whenever `rhs` lies in
    `range(G)`, which for symmetric `G` means orthogonal to the kernel; `t` is
    (`v . t = -3.4e-76` at 80 dps). It is unique only up to a kernel vector,
    and this returns the representative with no kernel component.

    Raises `ValueError` when `rhs` is NOT in `range(G)`, because then no
    solution exists and returning a vector would present "no solution" as an
    answer --- the failure this whole arc keeps finding.
    """
    from mpmath import mp as _mp

    with _mp.workdps(dps):
        G = _mp.matrix([[_mp.mpf(str(v)) for v in row] for row in G_str])
        b = _mp.matrix([_mp.mpf(str(v)) for v in rhs_str])
        d = G.rows
        E, V = _mp.eigsy(G)
        # RELATIVE rank cutoff, scaled by the working precision. An absolute
        # threshold is wrong twice: it is not scale-invariant (a Gram scaled
        # by 1e-6 would read as all-kernel), and a fixed 1e-40 is TIGHTER than
        # the arithmetic below ~50 dps, so a genuinely zero eigenvalue
        # computed as 1e-31 at dps=30 would be classified as nonzero and the
        # kernel missed entirely. Caught by
        # `test_pseudo_inverse_refuses_an_out_of_range_rhs`.
        emax = max((abs(E[j]) for j in range(G.rows)), default=_mp.mpf(1))
        if emax == 0:
            emax = _mp.mpf(1)
        # Bound the cutoff by the precision of the INPUT, not just the working
        # precision. Rank is a property of the data: asking for 80 dps from
        # 50-dps decimal strings invents 30 digits, and the exactly-zero
        # eigenvalue then reads as ~1e-50 input noise rather than zero — so
        # the kernel is missed, and the H_3 solve silently returned
        # `y[0] = 1.0` with its exact `y[1] == y[2]` symmetry broken. A helper
        # that answers a question its inputs cannot support is the same absent
        # check this whole arc keeps turning up, so cap it and mean it.
        eff_dps = min(dps, _input_dps(G_str))
        cut = emax * _mp.mpf(10) ** (-cutoff_rel_dps * eff_dps)

        kernel = [j for j in range(d) if abs(E[j]) < cut]
        # Range test: for symmetric G, range(G) = kernel-perp.
        nb = _mp.sqrt(sum(x ** 2 for x in b))
        for j in kernel:
            ip = sum(V[r, j] * b[r] for r in range(d))
            frac = abs(ip) / nb if nb > 0 else _mp.mpf(0)
            if nb > 0 and frac > _mp.mpf(10) ** (-cutoff_rel_dps * eff_dps):
                exc = ValueError(
                    f"right-hand side is not in range(G): kernel component "
                    f"{_mp.nstr(frac, 6)} of ||rhs||. No solution "
                    f"exists; do not record one."
                )
                # The size of the violation is the evidence behind the verdict,
                # and it is the only nucleus-dependent quantity this test
                # yields — carry it rather than making a caller re-derive it.
                exc.kernel_fraction = float(frac)
                # ...and its full-precision companion. It is computed in MPFR
                # here, so emitting only the f64 view would be the same
                # truncation-at-the-last-step this module exists to stop.
                exc.kernel_fraction_str = _mp.nstr(frac, dps)
                raise exc

        y = _mp.matrix(d, 1)
        for j in range(d):
            if abs(E[j]) < cut:
                continue
            coeff = sum(V[r, j] * b[r] for r in range(d)) / E[j]
            for r in range(d):
                y[r] += coeff * V[r, j]
        return ([_mp.nstr(y[i], dps) for i in range(d)],
                [float(y[i]) for i in range(d)],
                len(kernel))


def _certifies_optimality(t_str, G_str, n_str, m_str, res) -> tuple[bool, str]:
    """Check `(x*, y*)` against the ORIGINAL data, for a loosened solve.

    A rescaled or tolerance-loosened solve answers a problem that is NOT
    quite the one asked about, and it answers it *well* — so its own reported
    `duality_gap` is small and cannot detect the substitution. Measured
    2026-08-23 (bean `qou/ftuv`) on two solves the rescue accepted:

        uniform 1e6 costs   primal 104901.11715303971  rel gap 3.3e-41  CORRECT
        rho_k 1e15 range    primal      1.4571747644   rel gap 1.2e-30  WRONG
                                        (scipy: 1.2745481388661641)

    Both gaps are tiny; only one answer is right. What separates them is DUAL
    FEASIBILITY in the original `t`: the LP dual requires `y0·1 + Gᵀy ≤ t`
    with `y ≥ 0`, and a `y` optimal for a rescaled `t` violates it. Measured
    on the same pair, normalised by the objective the duality theorem ties it
    to:

        max(y0·1 + Gᵀy − t) / max(|primal_obj|, 1)   =  1.4e-16   vs   1.1e-01

    Eight orders apart, so this is a discriminating test rather than a
    threshold fitted to two points. Returns `(ok, reason)`.
    """
    import numpy as _np

    try:
        t = _np.array([float(x) for x in t_str], dtype=float)
        G = _np.array([[float(v) for v in row] for row in G_str], dtype=float)
        n_target = float(n_str)
        m_bound = float(m_str)
        x = _np.asarray(res.x_star, dtype=float)
        y = _np.asarray(res.y_star, dtype=float)
        y0 = float(res.y0_star)
    except (TypeError, ValueError):
        return False, "certificate unreadable"
    if not (_np.all(_np.isfinite(x)) and _np.all(_np.isfinite(y))
            and _np.isfinite(y0)):
        return False, "certificate non-finite"

    d = len(t)
    scale = max(abs(float(res.primal_obj)), 1.0)
    tol = 1e-9 * scale

    dual_viol = float(_np.max(y0 * _np.ones(d) + G.T @ y - t))
    if dual_viol > tol:
        return False, (f"dual infeasible in the original t: "
                       f"max(y0·1 + Gᵀy − t) = {dual_viol:.3e} > {tol:.3e}")
    if float(_np.min(y)) < -tol:
        return False, f"dual sign violated: min(y) = {float(_np.min(y)):.3e}"
    if abs(float(x.sum()) - n_target) > tol:
        return False, "primal net constraint violated"
    if float(_np.min(G @ x)) < -tol:
        return False, "primal Frobenius positivity violated"
    if float(_np.min(x)) < -m_bound - tol:
        return False, "primal bound violated"
    return True, "ok"


def _lp_input_str(x, dps: int) -> str:
    """Decimal string for one LP input entry, without passing through float64.

    A str passes unchanged. A float (incl. np.floating) is written by its
    repr, the only value it has. An int is written exactly. Anything else
    (mpmath mpf, Fraction, sympy Rational) is read exactly by
    `exact_simplex.to_fraction` and written to `dps` significant digits.
    With QOU_LP_REJECT_FLOAT64=1 a float entry raises instead (bean qou-lpf6).
    """
    import os as _os
    if isinstance(x, str):
        return x
    if isinstance(x, (bool, int, np.integer)):
        return str(int(x))
    if isinstance(x, (float, np.floating)):
        if _os.environ.get("QOU_LP_REJECT_FLOAT64") == "1":
            raise TypeError(
                f"float64 LP input {x!r}: pass an mpf, Fraction or decimal "
                "string (QOU_LP_REJECT_FLOAT64=1, bean qou-lpf6)")
        return repr(float(x))
    from .exact_simplex import to_fraction
    import mpmath as _mp
    fr = to_fraction(x)
    with _mp.workdps(dps + 10):
        return _mp.nstr(_mp.mpf(fr.numerator) / fr.denominator, dps)


def _solve_operator_selection_lp_clarabel(
    t: np.ndarray,
    G: np.ndarray,
    n_target: float,
    *,
    M_bound: float = 1e6,
    dual_tol: float = 1e-9,
    prec_bits: int = 167,
    clarabel_bin: Optional[str] = None,
) -> LpDualResult:
    """EXPERIMENTAL: solve at ``prec_bits`` MPFR precision (≈50 dps) via
    Clarabel — the in-process ``pyhecke_native.operator_selection_lp`` PyO3
    binding when the installed wheel carries it (built with
    ``--features clarabel-lp``), else the ``clarabel-operator-selection-lp``
    CLI (subprocess).

    Values cross the boundary as decimal strings, so the marshalling adds no
    f64 truncation (the *inputs* are still f64 here because callers pass
    ``np.ndarray``; pass 50-dps strings upstream for full precision).

    CROSS-CHECKED 2026-08-23 (bean ``qou/ftuv``), and it passes by 20 orders
    of margin.  On the H_3 operator-selection LP with 50-dps string inputs,
    against ``backend="scipy"`` at ``n_target`` in {1.0, 0.6614, 3.0}::

        |Δ y0_star|   ≤ 7.5e-46          active_set   identical, [0]
        max |Δ y_star| ≤ 2.8e-47
        primal_obj     scipy 1.07e-10    clarabel 3.6e-44

    The stated precondition — "that needs a scipy+numpy environment" — was
    stale; both install from PyPI.

    Reaching that needed a fix in ``operator_selection_lp.rs``: the solver
    tolerance was hardcoded ``1e-12``/``1e-8``, so ``prec_bits`` widened the
    arithmetic and never tightened termination.  The residual sat at
    3.81482e-16 identically at 167 and 333 bits.  It now derives from ``F``'s
    probed working precision and tracks it: 3.6e-44 at 167 bits, 3.8e-84 at
    333, 3.8e-124 at 500.

    The scipy backend nonetheless REMAINS the default, and changing it is an
    owner call rather than a consequence of this fix: ``to_dict()``'s f64
    fields feed arithmetic in 56 producers, and switching the default moves
    every LP/SDP witness in the corpus at once.  This path stays opt-in via
    ``backend="clarabel"``.
    """
    # STRINGS IN, not just strings out. Callers may pass decimal strings (or
    # mpmath mpf) for `t`, `G` and `n_target` — e.g. from
    # `gram.gram_matrix_mp_strings()` / `gram.tr_m_mp_strings()`, which exist
    # for precisely this boundary — and they now reach the MPFR solver intact.
    # Every entry is read by its own type (bean qou-lpf6). An mpf, Fraction,
    # int or sympy rational, alone or inside an object-dtype np.ndarray,
    # reaches the solver at the solver's precision. Only a float (float64)
    # enters as float64, by its repr. Before, any np.ndarray or any
    # non-string list was cast to float64 whole, so `np.diag(mpf list)` and
    # lists of mpf lost everything past 1e-16.
    d = len(t)
    assert len(G) == d and all(len(G[i]) == d for i in range(d)), \
        f"Gram matrix shape ≠ ({d},{d})"
    _in_dps = max(50, (prec_bits * 30103) // 100000 - 6) + 10
    t_str = [_lp_input_str(x, _in_dps) for x in t]
    G_str = [[_lp_input_str(G[i][j], _in_dps) for j in range(d)] for i in range(d)]

    n_str = _lp_input_str(n_target, _in_dps)
    m_str = repr(float(M_bound))
    dt_str = repr(float(dual_tol))

    # OBJECTIVE NORMALISATION (from `origin/main`, bean `qou-q7f1`) — see
    # `_rescale_mpfr_result` for the two defects it fixes: an absolute
    # Clarabel tolerance that is a *relative* 6e-4 on an LP whose optimum is
    # 1.67e-9, and an active set of all-28 rows that an IPM's non-zero
    # centring residuals produced against a `dual_tol` threshold.
    #
    # This branch reached the SAME LP (`wedderburn_lp_ew_wiring`, H_9 triton)
    # from the other side and fixed the tolerance in the Rust solver instead —
    # a ladder that loosens on `InsufficientProgress` rather than reporting an
    # LP infeasible. The two are complementary and BOTH are kept: normalising
    # makes the tolerance mean what it says, so the ladder should rarely fire;
    # the ladder catches what normalisation does not. Note that
    # `_rescale_mpfr_result`'s docstring describes the Rust tolerances as
    # hardcoded `1e-12` — true of `main`, no longer true here.
    t_str_orig = list(t_str)
    _target_dps = max(50, (prec_bits * 30103) // 100000 - 6)

    # Fast, zero-roundoff path via `qou-gg-cli --lp-single` (`crates/qou-clarabel`,
    # built by default workspace builds): performs exact power-of-two objective
    # conditioning, TLS-isolated `MpfrFloat` arena reclamation, KKT certification,
    # and `qou-fu8c` zero-cost dual masking directly in Rust MPFR.
    if clarabel_bin is None:
        _gg_cli = _find_qou_gg_cli_bin()
    elif os.path.basename(clarabel_bin) == "qou-gg-cli":
        _gg_cli = clarabel_bin
    else:
        _gg_cli = None

    if _gg_cli is not None:
        import json as _json
        import subprocess as _subp

        _payload = {
            "t": t_str_orig,
            "G": G_str,
            "n_target": n_str,
            "m_bound": m_str,
            "dual_tol": dt_str,
            "prec_bits": int(prec_bits),
            "out_dps": int(_target_dps),
        }
        _proc = _subp.run(
            [_gg_cli, "--lp-single"],
            input=_json.dumps(_payload),
            capture_output=True,
            text=True,
        )
        _out = _json.loads(_proc.stdout) if _proc.stdout.strip() else {}
        if _out.get("feasible", False):
            _res = _lp_result_from_dict(_out, d)
            _ok, _why = _certifies_optimality(t_str_orig, G_str, n_str, m_str, _res)
            if not _ok:
                return _lp_result_from_dict(
                    {"feasible": False, "error": f"solve failed certification: {_why}"},
                    d,
                )
            if _out.get("loosened_status"):
                _res.loosened_status = str(_out["loosened_status"])
            if _out.get("rescaled_by_pow2") is not None:
                _res.rescaled_by_pow2 = int(_out["rescaled_by_pow2"])
            return _res
        return _lp_result_from_dict(_out, d)

    _scale = None
    try:
        import mpmath as _mp
        with _mp.workdps(_target_dps + 10):
            _tmax = max((abs(_mp.mpf(v)) for v in t_str), default=_mp.mpf(0))
            if _tmax > 0:
                # Normalise the OBJECTIVE, not `t`: the tolerance is absolute
                # and applies to the gap, so what must reach O(1) is
                # `t . x ~ n_target * t`. `n_target` is NOT scaled — it is the
                # equality right-hand side, and moving it would change the
                # feasible set rather than the units.
                _nt = abs(_mp.mpf(n_str))
                _scale = 1 / (_tmax * _nt) if _nt > 0 else 1 / _tmax
                t_str = [_mp.nstr(_mp.mpf(v) * _scale, _target_dps) for v in t_str]
    except ImportError:
        _scale = None

    def _finish(out: dict) -> LpDualResult:
        out = _rescale_mpfr_result(
            out, _scale if _scale is not None else 1, G_str, d, dps=_target_dps
        )
        return _lp_result_from_dict(out, d)

    def _solve(t_vals: list) -> dict:
        """One trip through the binding, else the CLI."""
        try:
            import pyhecke_native
            _binding = getattr(pyhecke_native, "operator_selection_lp", None)
        except ImportError:
            _binding = None
        if _binding is not None:
            return dict(_binding(t_vals, G_str, n_str, m_str, dt_str,
                                 int(prec_bits)))

        import json as _json
        import subprocess

        payload = {
            "t": t_vals, "G": G_str, "n_target": n_str,
            "m_bound": m_str, "dual_tol": dt_str, "prec_bits": int(prec_bits),
        }
        binp = _find_clarabel_lp_bin(clarabel_bin)
        proc = subprocess.run(
            [binp], input=_json.dumps(payload), capture_output=True, text=True,
        )
        return _json.loads(proc.stdout) if proc.stdout.strip() else {}

    out = _solve(t_str)
    if out.get("feasible", False):
        res = _finish(out)
        # A solve the Rust tolerance ladder had to loosen answers a slightly
        # different question than the one asked. Verify it like a rescued one,
        # against the ORIGINAL (un-normalised) cost vector.
        if "after [" in str(out.get("status", "")):
            ok, why = _certifies_optimality(t_str_orig, G_str, n_str, m_str, res)
            if not ok:
                return _lp_result_from_dict(
                    {"feasible": False,
                     "error": f"loosened solve failed certification: {why}"}, d)
            res.loosened_status = str(out.get("status"))
        return res
    # ── False-infeasible rescue ───────────────────────────────────────
    # `t` appears ONLY in the objective: the feasible set is
    # {x : Σx = n_target, G-positivity, x ≥ -M_bound} and does not mention
    # `t` at all. So rescaling the cost vector CANNOT change whether the
    # problem is feasible. If the unscaled solve says infeasible and a
    # scaled one says feasible, the unscaled verdict was a numerical
    # artifact, not a fact about the LP — this rescue corrects that and can
    # never manufacture a feasible answer for a genuinely infeasible LP.
    #
    # Measured 2026-08-23 (bean `qou/ftuv`): with the default M_bound=1e6,
    # cost magnitudes at or above ~1e6 drive the interior-point method to a
    # spurious infeasible. `rho_k_h3a_gg_trajectory.py` builds
    # t = 1/(dim_q · |y·χ|) with a 1e-15 floor, so its costs reach 1e15 and
    # every nucleon came back NaN under clarabel while scipy solved it.
    # Raising prec_bits does not help (167/333/500 all fail): it is
    # conditioning, not precision.
    #
    # The scale is a POWER OF TWO so both the f64 and the MPFR scaling are
    # exact — no rounding is introduced in either direction.
    _mags = [abs(float(v)) for v in t_str if float(v) != 0.0]
    if not _mags:
        return _lp_result_from_dict(out, d)
    import math as _math
    _k = -_math.frexp(max(_mags))[1]          # 2**_k · max|t| ∈ [0.5, 1)
    if _k == 0:
        return _lp_result_from_dict(out, d)

    from mpmath import mp as _mp_mod, mpf as _mpf
    _dps = max(60, (prec_bits * 30103) // 100000 + 10)
    with _mp_mod.workdps(_dps):
        _scale = _mpf(2) ** _k
        t_scaled = [_mp_mod.nstr(_mpf(v) * _scale, _dps) for v in t_str]
        out2 = _solve(t_scaled)
        if not out2.get("feasible", False):
            # Genuinely infeasible (or a failure the rescale cannot reach) —
            # return the ORIGINAL verdict rather than the rescaled one, so
            # the reported numbers match the inputs the caller passed.
            return _lp_result_from_dict(out, d)

        # Undo the scaling on every t-linear quantity. `x_star` and
        # `active_set` are scale-INVARIANT (the argmin does not move), so
        # they pass through untouched.
        _inv = _mpf(2) ** (-_k)
        for _key in ("y0_star", "primal_obj", "dual_obj", "duality_gap"):
            if _key in out2:
                out2[_key] = float(_mpf(str(out2[_key])) * _inv)
            _sk = _key + "_str"
            if _sk in out2 and out2[_sk] is not None:
                out2[_sk] = _mp_mod.nstr(_mpf(str(out2[_sk])) * _inv, _dps)
        if "y_star" in out2:
            out2["y_star"] = [float(_mpf(str(v)) * _inv) for v in out2["y_star"]]
        if out2.get("y_star_str") is not None:
            out2["y_star_str"] = [_mp_mod.nstr(_mpf(str(v)) * _inv, _dps)
                                  for v in out2["y_star_str"]]

    res = _finish(out2)

    # CERTIFY BEFORE ACCEPTING. Scaling `t` cannot change the feasible set,
    # but it can change which vertex a finite-precision solver lands on: on a
    # cost vector spanning 1.1 … 1e15, scaling the max to 1 pushes the small
    # entries to ~1e-15, where the solver treats them as zero and optimises a
    # DIFFERENT objective — returning 1.4572 where the true optimum is
    # 1.2745, with a reported duality gap of 1.2e-30 because it solved that
    # other problem well. The gap cannot catch this; dual feasibility in the
    # original `t` can, and does, by eight orders.
    ok, why = _certifies_optimality(t_str, G_str, n_str, m_str, res)
    if not ok:
        return _lp_result_from_dict(
            {"feasible": False,
             "error": f"rescaled solve failed certification: {why}"}, d)

    # Say so. A silent rescue is an absent check indistinguishable from a
    # passing one; the witness should record that the raw solve was rejected.
    res.rescaled_by_pow2 = _k
    return res


def duality_gap_residuals(t, G, n_target, x_star, y0_star, y_star, *,
                          dps: Optional[int] = None):
    """Recompute an operator-selection LP's duality gap from its certificate.

    This is `QOU.Mathlib.LPDuality.duality_gap_decomposition` — proved
    sorry-free in
    `folio/quantum-observable-universe/lean/QOU/Mathlib/LPDuality.lean`
    (`#print axioms` = [propext, Classical.choice, Quot.sound]) — instantiated
    at this module's LP. The Lean statement is

        Σ_j c_j x_j − Σ_i b_i y_i
          = Σ_j (c_j − (Aᵀy)_j)·x_j  +  Σ_i y_i·((Ax)_i − b_i)

    and carries **no feasibility hypothesis**: it holds for every A, b, c, x, y.
    That is what makes it usable as a check — a wrong x or y does not make the
    identity false, it makes the residuals large, which is exactly the signal.

    THE MAPPING, which is the only part that could be got wrong.
    `solve_operator_selection_lp` poses (see the scipy path, which states it
    plainly):

        min t·x   s.t.   Σ_i x_i = n_target      (dual y0, free sign)
                         G x ≥ 0                 (dual y ≥ 0)
                         x_i ≥ −M_bound          (bound multipliers, below)

    so  A = [𝟙ᵀ ; G],  b = [n_target ; 0],  c = t,  y = [y0 ; y_1..y_d],
    giving  (Aᵀy)_j = y0 + (Gᵀy)_j  and

        residual_primal = Σ_j (t_j − y0 − (Gᵀy)_j)·x_j     (reduced cost × x)
        residual_dual   = y0·(Σx − n_target) + Σ_i y_i·(Gx)_i

    The sign convention on `y` is the solver's own: the scipy path returns
    `y_star = −ineqlin.marginals` precisely so that `y ≥ 0` pairs with
    `Gx ≥ 0`, i.e. the `Ax ≥ b` orientation the Lean uses.

    🛑 THE BOUND ROWS ARE DELIBERATELY NOT INCLUDED, and that is a FEATURE.
    `x_i ≥ −M_bound` carries its own multiplier `w_i ≥ 0`, contributing
    `−M_bound·Σw` to the dual objective. Neither this function nor the solver's
    `dual_obj = n_target·y0` accounts for it. So when a bound is active, the
    recomputed gap is genuinely non-zero and says so — it is reporting that the
    solve hit the artificial box, which is a real defect in the LP's posing and
    not a defect in this check. Do not "fix" it by adding a `w` term inferred
    from which `x_i` sit at the bound; that would launder the diagnosis away.

    WHAT AGREEMENT TO EXPECT, so a real difference is not read as a bug.
    The recomputed gap will NOT match the solver's `duality_gap` to 50 digits,
    and that is arithmetic rather than error. Measured on a 3x3 solve:

        solver duality_gap   6.4441296085437079772...e-42
        recomputed gap       6.4441296012273399585...e-42
        agreement            9 significant digits (rel 1.14e-9)

    while the identity itself closes to **5.18e-62** against the objectives
    recomputed from the published certificate. The two facts sit together: the
    gap is a near-total cancellation of two objectives ~1e-2, so rounding x*
    and y0* to 50 published digits perturbs it at ~1e-51 absolute — about 1e-9
    relative on a 1e-42 gap. So a 50-digit certificate can certify a gap of
    this size to roughly 9 significant digits and no further, and a witness
    asserting `duality_gap ~ 0` at face value is asserting something ~8 digits
    below what its own published numbers support. Publish more digits, or
    quote the agreement rather than the gap.

    Returns `(residual_primal_str, residual_dual_str, gap_recomputed_str)` as
    decimal strings, or `(None, None, None)` if mpmath is unavailable or any
    input is non-finite (an infeasible solve returns NaNs).
    """
    try:
        import mpmath as _mp
    except ImportError:
        return (None, None, None)

    def _rows(x):
        return x.tolist() if hasattr(x, "tolist") else list(x)

    try:
        t_l = _rows(t)
        G_l = [_rows(r) for r in _rows(G)]
        x_l = _rows(x_star)
        y_l = _rows(y_star)
    except TypeError:
        return (None, None, None)
    d = len(t_l)
    if len(x_l) != d or len(y_l) != d or len(G_l) != d:
        return (None, None, None)

    # Work above the data: the residuals are a difference of like-sized
    # products, so they cancel to many digits and the answer is the
    # cancellation. Solving at the data's own width would report rounding.
    want = _input_dps(G_l) if dps is None else dps
    with _mp.workdps(max(60, want + 15)):
        try:
            T = [_mp.mpf(str(v)) for v in t_l]
            Gm = [[_mp.mpf(str(G_l[i][j])) for j in range(d)] for i in range(d)]
            X = [_mp.mpf(str(v)) for v in x_l]
            Y = [_mp.mpf(str(v)) for v in y_l]
            N = _mp.mpf(str(n_target))
            Y0 = _mp.mpf(str(y0_star))
        except (ValueError, TypeError):
            return (None, None, None)
        if not all(_mp.isfinite(v) for v in T + X + Y + [N, Y0]):
            return (None, None, None)

        # (Aᵀy)_j = y0 + Σ_i y_i G_ij
        ATy = [Y0 + _mp.fsum(Y[i] * Gm[i][j] for i in range(d))
               for j in range(d)]
        r_primal = _mp.fsum((T[j] - ATy[j]) * X[j] for j in range(d))
        r_dual = Y0 * (_mp.fsum(X) - N) + _mp.fsum(
            Y[i] * _mp.fsum(Gm[i][j] * X[j] for j in range(d))
            for i in range(d)
        )
        out_dps = max(50, want)
        return (_mp.nstr(r_primal, out_dps),
                _mp.nstr(r_dual, out_dps),
                _mp.nstr(r_primal + r_dual, out_dps))


def _attach_residuals(res, t, G, n_target):
    """Populate `res`'s certified-residual fields in place, then return it.

    Uses the solver's `*_str` companions when the clarabel-MPFR backend
    supplied them, so on that path the check runs entirely at ~50 dps and
    never round-trips through f64.
    """
    if res is None or not getattr(res, "feasible", False):
        return res
    x = res.x_star_str if res.x_star_str is not None else res.x_star
    y = res.y_star_str if res.y_star_str is not None else res.y_star
    y0 = res.y0_star_str if res.y0_star_str is not None else res.y0_star
    rp, rd, gap = duality_gap_residuals(t, G, n_target, x, y0, y)
    res.residual_primal_str = rp
    res.residual_dual_str = rd
    res.gap_recomputed_str = gap
    return res


def solve_operator_selection_lp(
    t: np.ndarray,
    G: np.ndarray,
    n_target: float,
    *,
    M_bound: float = 1e6,
    dual_tol: float = 1e-9,
    backend: str = "auto",
    prec_bits: int = 167,
    clarabel_bin: Optional[str] = None,
) -> LpDualResult:
    """Solve operator-selection LP per prop:operator-selection-lp.

    Args:
      t: Markov traces t_i = tr_M(b_i), shape (d,)
      G: Frobenius Gram G_{ij} = tr_M(b_i b_j), shape (d, d)
      n_target: target categorical mass
      M_bound: large bound on x_i for boundedness
      dual_tol: threshold for "active" dual variable
      backend: "auto" (default — clarabel MPFR at ~50 dps when its binary
        or wheel is available, else the exact rational simplex), "exact"
        (exact rational simplex with a verified KKT certificate, bean
        qou-lpdr; "scipy" is kept as an alias — the scipy-HiGHS float64
        solve it used to name is gone), or "clarabel" (force MPFR; raises if
        unavailable).
      prec_bits: MPFR precision for the clarabel backend (167 ≈ 50 dps).
      clarabel_bin: explicit path to the clarabel LP binary (else autodetect).

    Returns LpDualResult with BOTH primal coefficients AND dual shadow
    prices.  Strong duality is verified; mismatch raises ValueError.
    """
    if backend not in ("auto", "exact", "scipy", "clarabel"):
        raise ValueError(f"unknown backend {backend!r}; use 'auto', 'exact', or 'clarabel'")
    if backend in ("auto", "clarabel"):
        try:
            _res = _solve_operator_selection_lp_clarabel(
                t, G, n_target, M_bound=M_bound, dual_tol=dual_tol,
                prec_bits=prec_bits, clarabel_bin=clarabel_bin,
            )
        except (ImportError, FileNotFoundError) as _e:
            if backend == "clarabel":
                raise
            # clarabel unavailable. In strict mode (QOU_REQUIRE_CLARABEL=1)
            # raise so the missing MPFR binary surfaces. Otherwise fall
            # through to the exact rational simplex.
            if os.environ.get("QOU_REQUIRE_CLARABEL") == "1":
                raise RuntimeError(
                    "QOU_REQUIRE_CLARABEL=1 but the clarabel-MPFR binary is "
                    "unavailable; refusing to fall back to the exact simplex. "
                    f"Build it (see _find_clarabel_lp_bin). Cause: {_e!r}"
                ) from _e
            # Not strict — but say so: on a degenerate optimal face the two
            # backends may return different optimal vertices / dual points,
            # so the witness records `backend` and this makes the switch
            # visible at the moment it happens too.
            warnings.warn(
                "clarabel-MPFR unavailable — falling back to the exact "
                'rational simplex (backend="exact-rational-simplex"). Build '
                "the binary, or set QOU_REQUIRE_CLARABEL=1 to make this an "
                "error. "
                f"Cause: {_e!r}",
                RuntimeWarning,
                stacklevel=2,
            )
        else:
            # Return clarabel when forced, or in auto mode when it actually
            # solved; otherwise (auto + infeasible/error) fall back to the
            # exact simplex.
            if backend == "clarabel" or _res.feasible:
                return _attach_residuals(_res, t, G, n_target)

    # Exact rational simplex with a verified KKT certificate (bean qou-lpdr);
    # this was the scipy-HiGHS float64 fallback. `dual_obj` keeps this
    # module's convention `n_target * y0` (the box term is deliberately left
    # out; see `duality_gap_residuals`), while the exact certificate, which
    # does include the bound multipliers, is checked inside `simplex_lp`.
    from .exact_simplex import simplex_lp, to_fraction

    t_l, G_l = _as_rows(t, G)
    d = len(t_l)
    assert len(G_l) == d and all(len(r) == d for r in G_l), \
        f"Gram matrix shape ≠ ({d},{d})"
    res = simplex_lp(
        t_l, A_ub=[[-v for v in (to_fraction(c) for c in row)] for row in G_l],
        b_ub=[0] * d, A_eq=[[1] * d], b_eq=[n_target],
        bounds=[(-to_fraction(M_bound), None)] * d,
    )
    if not res["success"]:
        return _infeasible_result(d, EXACT_BACKEND, res["status"])
    y0 = res["eqlin"][0]
    y = [-v for v in res["ineqlin"]]
    tol = to_fraction(dual_tol)
    return _attach_residuals(
        _exact_lp_result(
            res, d, y0=y0, y=y, x_dual_obj=to_fraction(n_target) * y0,
            active_set=[i for i, v in enumerate(y) if v > tol],
            certificate=res["certificate"]),
        t, G, n_target,
    )


def solve_gram_cover_lp(c, G, b, *, dps: int = 50, dual_tol: str = "1e-30",
                        max_pivots: int = 20000) -> dict:
    """Exact-precision primal AND dual of the gram-cover LP (bean qou-4wlw).

        primal:  min c.x   s.t.  G x >= b,  x >= 0
        dual:    max b.y   s.t.  G^T y <= c, y >= 0

    This is the form the positive-sector probes solve (``b = G v``). It has no
    net row, so it has no ``y0_star``; the result says so with
    ``lp_form: "gram-cover"``, which ``verify_dual_present`` reads.

    Solved by a dense two-phase simplex in mpmath at ``2 dps + 10`` digits with
    Bland's rule, so degenerate programs (the rank-deficient Gram matrices
    these probes are ABOUT) cannot cycle. No float64 solver is involved:
    ``backend`` is ``"mpmath-simplex"``. Inputs may be strings, mpf or
    floats; ``input_precision`` records ``"float64"`` when any input was a
    float, because the solve is then exact for the float data, not for the
    quantity the float approximates.

    Returns a dict with ``x_star``, ``y_star`` (decimal strings),
    ``active_set`` = {i : y_i > dual_tol}, ``primal_obj``, ``dual_obj``,
    ``duality_gap`` and the three KKT residuals, all measured at ``dps``.
    Raises ``ValueError`` on an infeasible or unbounded program.
    """
    import mpmath as mp  # noqa: PLC0415

    def _is_float(v) -> bool:
        return isinstance(v, (float, np.floating))

    flat = [v for row in G for v in row] + list(c) + list(b)
    input_precision = "float64" if any(_is_float(v) for v in flat) else "exact-or-mpf"

    # Twice the target digits: nearly equal rows or columns (symmetric data known
    # to finitely many digits) make pivots as small as the data's own rounding, and
    # each one loses that many digits. The tolerance below must stay above the loss,
    # or a zero reduced cost reads as negative and the program as unbounded.
    with mp.workdps(2 * dps + 10):
        def M(v):
            return mp.mpf(repr(float(v))) if _is_float(v) else mp.mpf(v)

        Gm = [[M(v) for v in row] for row in G]
        cm = [M(v) for v in c]
        bm = [M(v) for v in b]
        m, n = len(Gm), len(cm)
        tol = mp.mpf(10) ** (-(dps + 5))

        # Standard form: G x - s + a = b (rows flipped so b >= 0), with
        # columns x (n), surplus s (m), artificial a (m).
        sign = [(-1 if bi < 0 else 1) for bi in bm]
        N = n + 2 * m
        T = []
        for i in range(m):
            row = [sign[i] * Gm[i][j] for j in range(n)]
            row += [(-sign[i] if k == i else mp.mpf(0)) for k in range(m)]
            row += [(mp.mpf(1) if k == i else mp.mpf(0)) for k in range(m)]
            row.append(sign[i] * bm[i])
            T.append(row)
        basis = [n + m + i for i in range(m)]

        def pivot(r, col):
            pv = T[r][col]
            T[r] = [v / pv for v in T[r]]
            for i in range(m):
                if i != r and T[i][col] != 0:
                    f = T[i][col]
                    T[i] = [vi - f * vr for vi, vr in zip(T[i], T[r])]
            basis[r] = col

        def run(cost, allowed):
            for _ in range(max_pivots):
                cb = [cost[j] for j in basis]
                red = [cost[j] - mp.fsum(cb[i] * T[i][j] for i in range(m))
                       for j in range(N)]
                enter = next((j for j in range(N)
                              if allowed(j) and j not in basis and red[j] < -tol), None)
                if enter is None:
                    return
                ratios = [(T[i][-1] / T[i][enter], basis[i], i)
                          for i in range(m) if T[i][enter] > tol]
                if not ratios:
                    raise ValueError("gram-cover LP is unbounded")
                best = min(r[0] for r in ratios)
                r = min((bi, i) for q, bi, i in ratios if q - best <= tol)[1]
                pivot(r, enter)
            raise ValueError(f"simplex did not terminate in {max_pivots} pivots")

        # Phase I: minimise the sum of artificials.
        cost1 = [mp.mpf(0)] * (n + m) + [mp.mpf(1)] * m
        run(cost1, lambda j: True)
        if mp.fsum(T[i][-1] for i in range(m) if basis[i] >= n + m) > tol:
            raise ValueError("gram-cover LP is infeasible")
        # Drive any (zero-level) artificial out of the basis where possible.
        for i in range(m):
            if basis[i] >= n + m:
                col = next((j for j in range(n + m) if abs(T[i][j]) > tol), None)
                if col is not None:
                    pivot(i, col)
        # Phase II on x and s only.
        cost2 = list(cm) + [mp.mpf(0)] * (2 * m)
        run(cost2, lambda j: j < n + m)

        x = [mp.mpf(0)] * n
        for i, j in enumerate(basis):
            if j < n:
                x[j] = T[i][-1]
        # Duals from the final basis. Row i was multiplied by sign_i and its
        # surplus column is -sign_i e_i, so the surplus reduced cost is
        # sign_i * pi_i with pi = c_B B^-1 for the flipped rows, and the dual
        # of the ORIGINAL row is sign_i * pi_i: the reduced cost itself.
        cb = [cost2[j] for j in basis]
        y = []
        for k in range(m):
            col = n + k
            red = cost2[col] - mp.fsum(cb[i] * T[i][col] for i in range(m))
            y.append(red)

        primal = mp.fsum(ci * xi for ci, xi in zip(cm, x))
        dual = mp.fsum(bi * yi for bi, yi in zip(bm, y))
        gap = abs(primal - dual)
        primal_res = max([mp.mpf(0)] + [bm[i] - mp.fsum(Gm[i][j] * x[j] for j in range(n))
                                       for i in range(m)] + [-xi for xi in x])
        dual_res = max([mp.mpf(0)] + [mp.fsum(Gm[i][j] * y[i] for i in range(m)) - cm[j]
                                     for j in range(n)] + [-yi for yi in y])
        comp = max([mp.mpf(0)] + [abs(y[i] * (mp.fsum(Gm[i][j] * x[j] for j in range(n)) - bm[i]))
                                 for i in range(m)])
        dt = mp.mpf(dual_tol)
        nstr = lambda v: mp.nstr(v, dps)  # noqa: E731
        return {
            "lp_form": "gram-cover",
            "lp_statement": "min c.x s.t. G x >= b, x >= 0; dual max b.y s.t. G^T y <= c, y >= 0",
            "backend": "mpmath-simplex",
            "precision_bits": int(mp.ceil(dps * mp.log(10, 2))),
            "input_precision": input_precision,
            "x_star": [nstr(v) for v in x],
            "y_star": [nstr(v) for v in y],
            "active_set": [i for i in range(m) if y[i] > dt],
            "primal_obj": nstr(primal),
            "dual_obj": nstr(dual),
            "duality_gap": mp.nstr(gap, 5),
            "primal_infeasibility": mp.nstr(primal_res, 5),
            "dual_infeasibility": mp.nstr(dual_res, 5),
            "complementary_slackness": mp.nstr(comp, 5),
        }


def _has_gram_cover(obj) -> bool:
    if isinstance(obj, dict):
        if obj.get("lp_form") == "gram-cover":
            return True
        return any(_has_gram_cover(v) for v in obj.values())
    if isinstance(obj, list):
        return any(_has_gram_cover(v) for v in obj)
    return False


def verify_dual_present(witness_path: str | Path) -> dict:
    """Validate that an operator-selection witness JSON includes dual.

    Required keys (anywhere in the JSON, recursive search):
      y0_star  — shadow price of net constraint
      y_star   — shadow prices of Frobenius constraints
      active_set OR active_constraints  — indices of tight Frobenius constraints
      primal_obj
      dual_obj
      duality_gap

    Returns:
      {"ok": bool, "missing": [list of required keys not found],
       "found": [keys found]}

    Use this as a content-validation hook on any block whose
    `tags` include "operator-selection" or "shadow-price".
    """
    REQUIRED = {"y0_star", "y_star", "primal_obj", "dual_obj", "duality_gap"}
    OPTIONAL_ALIASES = {"active_set", "active_constraints", "active_channels"}

    p = Path(witness_path)
    if not p.exists():
        return {"ok": False, "missing": list(REQUIRED), "found": [],
                "reason": f"witness file not found: {p}"}
    data = json.loads(p.read_text())

    found = set()

    def _meaningful(v) -> bool:
        # A dual field is "present" only if it carries a real value.
        # A null, or an empty list/dict, is a hollow placeholder that
        # passed the old presence-only check while computing no dual
        # (the devils-advocate class-3 / witness-hollowness pattern).
        if v is None:
            return False
        if isinstance(v, (list, dict, str)) and len(v) == 0:
            return False
        return True

    # Records where an empty active set CONTRADICTS a nonzero y_star.
    inconsistent: list[str] = []

    def _nonzero_shadow_prices(y) -> list[int]:
        """Indices with a shadow price above tolerance."""
        if isinstance(y, list):
            items = enumerate(y)
        elif isinstance(y, dict):
            items = y.items()
        else:
            return []
        out = []
        for i, x in items:
            if isinstance(x, bool) or not isinstance(x, (int, float)):
                continue
            if abs(float(x)) > 1e-12:
                out.append(i)
        return out

    def _scan(obj, path="<root>"):
        if isinstance(obj, dict):
            # ── active-set / y_star CONSISTENCY, checked pairwise ──────────
            #
            # An EMPTY active set is a legitimate dual result *on its own*: it
            # means no Frobenius constraint is tight (every shadow price is
            # sub-tolerance), i.e. an interior LP/SDP optimum. Corpus evidence
            # backs this — of 3096 witnesses, 14 carry an empty active set and
            # ALL of them pair it with an absent or all-zero `y_star`. So
            # rejecting emptiness outright would reject 11 well-formed duals.
            #
            # What is NEVER legitimate is an empty active set sitting next to a
            # NONZERO `y_star`, because the active set is *defined* as
            # {i : y_star[i] > 0}. Those two fields then contradict each other,
            # and one of them is wrong. No corpus witness has that shape; the
            # null-hardening test does, which is what it was really pinning.
            #
            # Hence a pairwise consistency check rather than a presence check:
            # it accepts every real interior optimum and still fails the
            # contradictory shape. Presence-only checks (in either direction)
            # cannot separate the two, which is why the previous
            # implementation and its test disagreed.
            akey = next(
                (k for k in OPTIONAL_ALIASES
                 if k in obj and isinstance(obj[k], list)),
                None,
            )
            if akey is not None and len(obj[akey]) == 0:
                hot = _nonzero_shadow_prices(obj.get("y_star"))
                if hot:
                    inconsistent.append(
                        f"{path}: {akey} is empty but y_star has "
                        f"{len(hot)} nonzero entr"
                        f"{'y' if len(hot) == 1 else 'ies'} at "
                        f"{hot[:5]} — the active set is by definition "
                        "{i : y_star[i] > 0}, so these contradict"
                    )

            for k, v in obj.items():
                if k in REQUIRED and _meaningful(v):
                    found.add(k)
                elif k in OPTIONAL_ALIASES and isinstance(v, list):
                    found.add(k)
                _scan(v, f"{path}.{k}")
        elif isinstance(obj, list):
            for i, item in enumerate(obj):
                _scan(item, f"{path}[{i}]")

    _scan(data)
    # A gram-cover LP (`min c.x s.t. Gx >= b, x >= 0`, from
    # `solve_gram_cover_lp`) has no net row, so it has no y0_star to report.
    # Only a witness that SAYS it is that form is excused; the excuse is not
    # a default (bean qou-4wlw).
    if _has_gram_cover(data):
        missing = (REQUIRED - {"y0_star"}) - found
    else:
        missing = REQUIRED - found
    has_active = bool(found & OPTIONAL_ALIASES)
    if not has_active:
        missing.add("active_set OR active_constraints OR active_channels")
    return {
        "ok": not missing and not inconsistent,
        "missing": sorted(missing),
        "found": sorted(found),
        "inconsistent": inconsistent,
    }


@dataclass
class SdpDualResult:
    """SDP version: primal + dual + strong-duality check.

    The SDP relaxes Frobenius positivity G x ≥ 0 (componentwise) to
    a Positive-Semidefinite Programming constraint M(x) ≽ 0 where
    M(x) is some PSD matrix linearly depending on x. Use when the
    LP relaxation is too loose (e.g., higher-strand cases where
    the Gram matrix has indefinite cross-block structure).

    Required fields:
      X_star          — primal optimum (matrix or vector, depending on problem)
      Z_star          — dual PSD certificate
      primal_obj
      dual_obj
      duality_gap
      eigenvalues     — of the optimum's PSD matrix (all should be ≥ -tol)
    """
    X_star: list  # may be vector or matrix
    Z_star: list
    primal_obj: float
    dual_obj: float
    duality_gap: float
    eigenvalues: list[float]
    feasible: bool
    # Full-precision decimal companions, mirroring `LpDualResult`. Populated
    # by `_solve_psd_via_clarabel_lp` from the MPFR solve; `None` on the
    # cvxpy/SCS f64 path, so `X_star_str is not None` answers "was this
    # solved at precision?".
    X_star_str: Optional[list] = None
    Z_star_str: Optional[list] = None
    primal_obj_str: Optional[str] = None
    dual_obj_str: Optional[str] = None
    duality_gap_str: Optional[str] = None
    eigenvalues_str: Optional[list] = None
    # Which solver produced this, and at what width — same reason as
    # `LpDualResult`: `backend="auto"` silently picks clarabel-MPFR or
    # cvxpy/SCS f64 depending on whether a Rust binary happens to be built,
    # and a witness that does not say which cannot be told apart from one
    # solved the other way.
    backend: Optional[str] = None
    precision_bits: Optional[int] = None
    exact_certificate: Optional[dict] = None

    def to_dict(self) -> dict:
        """Serialize the SDP, f64 fields verbatim plus `*_str` companions.

        The f64 fields stay f64 for the same reason `LpDualResult.to_dict`
        gives: consumers do arithmetic on them, so replacing them with
        strings breaks readers silently.

        **The `*_str` half was missing entirely until 2026-08-23.** The
        diagonal-lift path solves through `_solve_operator_selection_lp_clarabel`
        at 167 bits, and every digit past f64 was discarded here — a ~50-dps
        solve reaching its witness as f64. That is exactly the defect
        `qou-t0rf` fixed for `LpDualResult` and never for this one, and it is
        why the LP-dual float64 carve-out looked structurally necessary on
        the SDP side (bean `qou/ftuv`).
        """
        out = {
            "X_star": self.X_star,
            "Z_star": self.Z_star,
            "primal_obj": float(self.primal_obj),
            "dual_obj": float(self.dual_obj),
            "duality_gap": float(self.duality_gap),
            "eigenvalues": list(self.eigenvalues),
            "feasible": bool(self.feasible),
        }
        if self.backend is not None:
            out["backend"] = self.backend
        if self.precision_bits is not None:
            out["precision_bits"] = int(self.precision_bits)
        for key, val in (
            ("X_star_str", self.X_star_str),
            ("Z_star_str", self.Z_star_str),
            ("primal_obj_str", self.primal_obj_str),
            ("dual_obj_str", self.dual_obj_str),
            ("duality_gap_str", self.duality_gap_str),
            ("eigenvalues_str", self.eigenvalues_str),
        ):
            if val is not None:
                out[key] = val
        if self.exact_certificate is not None:
            out["exact_certificate"] = dict(self.exact_certificate)
        return out


def _solve_psd_via_clarabel_lp(
    t: np.ndarray,
    G: np.ndarray,
    n_target: float,
    *,
    M_bound: float = 1e6,
    prec_bits: int = 167,
    clarabel_bin: Optional[str] = None,
) -> SdpDualResult:
    """Faithful Clarabel port of the *diagonal* PSD lift.

    ``solve_psd_operator_selection_sdp`` enforces ``M(x) = diag(Gx) ⪰ 0``,
    which is exactly the componentwise constraint ``Gx ≥ 0`` of the
    operator-selection LP.  So the faithful MPFR port delegates to the
    verified LP solver (`_solve_operator_selection_lp_clarabel`) and
    repackages the result as an ``SdpDualResult`` — the PSD matrix's
    eigenvalues are its diagonal entries ``(Gx)_i``.

    A genuine *dense* PSD lift (off-diagonal correlations / moment matrix)
    is NOT this function: it needs Clarabel's PSD cone (``clarabel-sdp``
    f64 + LAPACK, or an MPFR eigensolver) and is tracked as a follow-up.
    """
    lp = _solve_operator_selection_lp_clarabel(
        t, G, n_target, M_bound=M_bound, prec_bits=prec_bits,
        clarabel_bin=clarabel_bin,
    )
    if not lp.feasible:
        d = len(np.asarray(t, dtype=float))
        return SdpDualResult(
            X_star=[float("nan")] * d, Z_star=[],
            primal_obj=float("nan"), dual_obj=float("nan"),
            duality_gap=float("nan"), eigenvalues=[], feasible=False,
            backend=lp.backend, precision_bits=lp.precision_bits,
        )
    G_f = np.asarray(G, dtype=float)
    x_star = np.asarray(lp.x_star, dtype=float)
    gx = (G_f @ x_star).tolist()

    # The eigenvalues of `diag(Gx)` ARE `(Gx)_i`, and recomputing them through
    # numpy would re-truncate an MPFR solve to f64 — the second leak on this
    # path. When both `G` and `x*` are available as decimals, redo the product
    # with `mpmath` at the same working precision so `eigenvalues_str` is as
    # good as the solve that produced it.
    gx_str = None
    if lp.x_star_str is not None:
        try:
            import mpmath as _mp
            with _mp.workdps(max(60, (prec_bits * 30103) // 100000 + 10)):
                if isinstance(G[0][0], str):
                    G_m = [[_mp.mpf(G[i][j]) for j in range(len(G))]
                           for i in range(len(G))]
                else:
                    G_m = [[_mp.mpf(repr(float(G_f[i, j]))) for j in range(G_f.shape[1])]
                           for i in range(G_f.shape[0])]
                x_m = [_mp.mpf(v) for v in lp.x_star_str]
                gx_m = [sum((G_m[i][j] * x_m[j] for j in range(len(x_m))), _mp.mpf(0))
                        for i in range(len(G_m))]
                gx_str = [_mp.nstr(v, _mp.mp.dps) for v in sorted(gx_m)]
        except Exception:  # noqa: BLE001 — companions are best-effort
            gx_str = None

    z_str = None
    if lp.y0_star_str is not None and lp.y_star_str is not None:
        z_str = [lp.y0_star_str, *lp.y_star_str]

    return SdpDualResult(
        X_star=lp.x_star,
        Z_star=[lp.y0_star, *lp.y_star],
        primal_obj=lp.primal_obj,
        dual_obj=lp.dual_obj,
        duality_gap=lp.duality_gap,
        eigenvalues=sorted(gx),
        feasible=True,
        X_star_str=lp.x_star_str,
        Z_star_str=z_str,
        primal_obj_str=lp.primal_obj_str,
        dual_obj_str=lp.dual_obj_str,
        duality_gap_str=lp.duality_gap_str,
        eigenvalues_str=gx_str,
        backend=lp.backend,
        precision_bits=lp.precision_bits,
    )


def solve_psd_operator_selection_sdp(
    t: np.ndarray,
    G: np.ndarray,
    n_target: float,
    *,
    backend: str = "auto",
    prec_bits: int = 167,
    clarabel_bin: Optional[str] = None,
) -> SdpDualResult:
    """SDP version of operator-selection: enforce M(x) ≽ 0 instead of Gx ≥ 0.

    The PSD lift: build M(x) = diag(Gx) (positive-semidefinite ⇔
    componentwise non-negative for diagonal); equivalent to LP for
    diagonal but generalizable when off-diagonal correlations matter.

    For higher-strand cases where the LP relaxation is too loose
    (Frobenius constraints don't capture cross-channel correlation),
    replace M(x) with a denser SDP lift (e.g., the moment-matrix
    SDP from sdp_moment_lift.py).

    Args:
      backend: "auto" (default — clarabel MPFR via the diagonal-lift LP when
        available, else the exact rational simplex of the same diagonal-lift
        LP; falls back to it if clarabel is unavailable or infeasible),
        "exact" ("cvxpy" kept as an alias; the cvxpy/SCS float64 solve is
        gone, bean qou-lpdr), or "clarabel" (force; raises if
        unavailable). For the current diagonal lift clarabel is EXACT. The
        genuine dense-PSD cone is `operator_selection_sdp.rs`
        (Rust, clarabel-sdp) — not yet wired into this Python entry point.
      prec_bits: MPFR precision for the clarabel backend (167 ≈ 50 dps).
      clarabel_bin: explicit path to the clarabel LP binary (else autodetect).

    Returns SdpDualResult with both X*, Z* and strong-duality gap.
    """
    if backend not in ("auto", "exact", "cvxpy", "clarabel"):
        raise ValueError(f"unknown SDP backend {backend!r}; use 'auto', 'exact', or 'clarabel'")
    if backend in ("auto", "clarabel"):
        try:
            _res = _solve_psd_via_clarabel_lp(
                t, G, n_target, prec_bits=prec_bits, clarabel_bin=clarabel_bin,
            )
        except (ImportError, FileNotFoundError) as _e:
            if backend == "clarabel":
                raise
            # clarabel unavailable. Strict mode refuses the fallback so the
            # missing MPFR binary surfaces.
            if os.environ.get("QOU_REQUIRE_CLARABEL") == "1":
                raise RuntimeError(
                    "QOU_REQUIRE_CLARABEL=1 but the clarabel-MPFR binary is "
                    "unavailable; refusing to fall back to the exact simplex. "
                    f"Build it (see _find_clarabel_lp_bin). Cause: {_e!r}"
                ) from _e
        else:
            # Return clarabel when forced, or in auto mode when it solved;
            # otherwise (auto + infeasible/error) fall back to the exact LP.
            if backend == "clarabel" or _res.feasible:
                return _res

    # The diagonal lift IS the LP  min t.x, sum x = n_target, Gx >= 0 (x
    # free), so it is solved exactly by the rational simplex with a verified
    # KKT certificate (bean qou-lpdr). This was a cvxpy/SCS float64 solve.
    from .exact_simplex import simplex_lp, frac_str, to_fraction

    t_l, G_l = _as_rows(t, G)
    d = len(t_l)
    res = simplex_lp(
        t_l, A_ub=[[-to_fraction(c) for c in row] for row in G_l],
        b_ub=[0] * d, A_eq=[[1] * d], b_eq=[n_target],
        bounds=[(None, None)] * d,
    )
    if not res["success"]:
        return SdpDualResult(
            X_star=[float("nan")] * d, Z_star=[],
            primal_obj=float("nan"), dual_obj=float("nan"),
            duality_gap=float("nan"), eigenvalues=[], feasible=False,
            backend=EXACT_BACKEND,
        )
    x = res["x"]
    y0 = res["eqlin"][0]
    y = [-v for v in res["ineqlin"]]
    dual_obj = to_fraction(n_target) * y0
    gap = abs(res["fun"] - dual_obj)
    Gx = sorted(sum((to_fraction(G_l[i][j]) * x[j] for j in range(d)), 0)
                for i in range(d))
    return SdpDualResult(
        X_star=[float(v) for v in x],
        Z_star=[float(y0), *(float(v) for v in y)],
        primal_obj=float(res["fun"]),
        dual_obj=float(dual_obj),
        duality_gap=float(gap),
        eigenvalues=[float(v) for v in Gx],
        feasible=True,
        X_star_str=[frac_str(v) for v in x],
        Z_star_str=[frac_str(y0), *(frac_str(v) for v in y)],
        primal_obj_str=frac_str(res["fun"]),
        dual_obj_str=frac_str(dual_obj),
        duality_gap_str=frac_str(gap),
        eigenvalues_str=[frac_str(v) for v in Gx],
        backend=EXACT_BACKEND,
        exact_certificate=dict(res["certificate"]),
    )


def solve_operator_selection_lp_batch(
    t,
    G,
    n_targets,
    *,
    M_bound: float = 1e6,
    dual_tol: float = 1e-9,
    backend: str = "auto",
    prec_bits: int = 320,
    out_dps: int = 80,
    qou_gg_cli_bin: Optional[str] = None,
    return_metadata: bool = False,
):
    """Solve ``N`` operator-selection LPs in ONE bounded-RSS ``qou-gg-cli --lp-batch`` call.

    Eliminates both the ``~46 GB`` ``MpfrFloat`` thread-local arena retention across
    nuclide sweeps and the ``29`` Python / ``229`` CLI subprocess spawns in
    ``all_nuclides_sdp_admissibility_mp.py`` (`qou-cbot` Rank #5).

    Each item runs inside a fresh scoped OS thread inside ``qou-clarabel::batch``
    so ``Clarabel``'s TLS ``MpfrFloat`` arena drops to zero bytes after every row,
    keeping peak RSS ``< 80 MB``. Preserves ``qou-fu8c`` ``null`` + ``["0", "+inf"]``
    interval semantics (`u_identified`, `y_star_masked_str`, `y_star_intervals`) on
    any unconstrained zero-row Gram block and ``< 10^-76`` KKT/duality-gap residuals
    at ``prec_bits = 320`` (`out_dps = 80`).
    """
    if backend not in ("auto", "exact", "scipy", "clarabel"):
        raise ValueError(f"unknown backend {backend!r}; use 'auto', 'exact', or 'clarabel'")

    _in_dps = max(50, (prec_bits * 30103) // 100000 - 6) + 10

    def _s(x) -> str:
        # Each entry by its own type, never a whole-array float64 cast
        # (bean qou-lpf6; see `_lp_input_str`).
        return _lp_input_str(x, _in_dps)

    d = len(t)
    t_str = [_s(x) for x in t]
    G_str = [[_s(G[i][j]) for j in range(d)] for i in range(d)]

    m_str = _s(M_bound)
    dt_str = _s(dual_tol)
    targets_list = list(n_targets)

    gg_cli = _find_qou_gg_cli_bin(qou_gg_cli_bin) if backend not in ("scipy", "exact") else None
    if gg_cli is not None:
        import subprocess as _subp

        items = []
        for idx, item in enumerate(targets_list):
            if isinstance(item, dict):
                items.append({
                    "id": str(item.get("id", idx)),
                    "n_target": _s(item["n_target"]),
                    **({"t": [_s(v) for v in item["t"]]} if "t" in item and item["t"] is not None else {}),
                    **({"G": [[_s(v) for v in r] for r in item["G"]]} if "G" in item and item["G"] is not None else {}),
                    **({"m_bound": _s(item["m_bound"])} if "m_bound" in item and item["m_bound"] is not None else {}),
                })
            else:
                items.append({"id": str(item), "n_target": _s(item)})

        req_payload = {
            "prec_bits": int(prec_bits),
            "out_dps": int(out_dps),
            "m_bound": m_str,
            "dual_tol": dt_str,
            "t": t_str,
            "G": G_str,
            "items": items,
        }
        proc = _subp.run(
            [gg_cli, "--lp-batch", "--prec-bits", str(int(prec_bits)), "--dps", str(int(out_dps))],
            input=json.dumps(req_payload),
            capture_output=True,
            text=True,
            check=True,
        )
        resp = json.loads(proc.stdout)
        results: list[LpDualResult] = []
        for raw_item, req_it in zip(resp["results"], items):
            d_i = len(req_it.get("t", t_str))
            t_i = req_it.get("t", t_str)
            g_i = req_it.get("G", G_str)
            m_i = req_it.get("m_bound", m_str)
            r_obj = _lp_result_from_dict(raw_item, d_i)
            if r_obj.feasible:
                ok, why = _certifies_optimality(t_i, g_i, req_it["n_target"], m_i, r_obj)
                if not ok:
                    r_obj = _lp_result_from_dict(
                        {"feasible": False, "error": f"batch solve failed certification: {why}"},
                        d_i,
                    )
                else:
                    r_obj.residual_primal_str = raw_item.get("residual_primal_str")
                    r_obj.residual_dual_str = raw_item.get("residual_dual_str")
                    r_obj.gap_recomputed_str = raw_item.get("gap_recomputed_str")
                    if raw_item.get("loosened_status"):
                        r_obj.loosened_status = str(raw_item["loosened_status"])
                    if raw_item.get("rescaled_by_pow2") is not None:
                        r_obj.rescaled_by_pow2 = int(raw_item["rescaled_by_pow2"])
            results.append(r_obj)

        meta = {
            "backend": resp.get("backend", "qou-clarabel-mpfr@37f06c3"),
            "n_items": resp.get("n_items", len(results)),
            "peak_rss_bytes": int(resp.get("peak_rss_bytes", 0)),
            "subprocesses_spawned": 1,
        }
        return (results, meta) if return_metadata else results

    if backend == "clarabel":
        raise FileNotFoundError(
            "qou-gg-cli binary not found for batch Clarabel MPFR solve; "
            "build via `cargo build --release -p qou-gg-cli`."
        )

    # Fallback loop when `backend` is "exact"/"scipy" or `qou-gg-cli` is not built
    results_fb = [
        solve_operator_selection_lp(
            item.get("t", t) if isinstance(item, dict) else t,
            item.get("G", G) if isinstance(item, dict) else G,
            item["n_target"] if isinstance(item, dict) else item,
            M_bound=M_bound,
            dual_tol=dual_tol,
            backend=backend,
            prec_bits=prec_bits,
        )
        for item in targets_list
    ]
    meta_fb = {
        "backend": results_fb[0].backend if results_fb else backend,
        "n_items": len(results_fb),
        "peak_rss_bytes": 0,
        "subprocesses_spawned": len(results_fb),
    }
    return (results_fb, meta_fb) if return_metadata else results_fb


if __name__ == "__main__":
    # Quick smoke test on a 3-channel dummy LP.
    print("=" * 70)
    print("Smoke test: 3-channel dummy LP")
    print("=" * 70)
    t = np.array([1.0, 0.5, 0.3])
    G = np.array([[1.0, 0.2, 0.1],
                  [0.2, 1.0, 0.3],
                  [0.1, 0.3, 1.0]])
    n_target = 1.0
    res = solve_operator_selection_lp(t, G, n_target)
    print(f"  Primal x*  = {[f'{x:.4f}' for x in res.x_star]}")
    print(f"  Dual y0*   = {res.y0_star:.6f}  (shadow price of net constraint)")
    print(f"  Dual y*    = {[f'{y:.4f}' for y in res.y_star]}")
    print(f"  Active set = {res.active_set}")
    print(f"  Primal obj = {res.primal_obj:.6f}")
    print(f"  Dual obj   = {res.dual_obj:.6f}")
    print(f"  Gap        = {res.duality_gap:.2e}  (should be ~0)")
    print(f"  Feasible   = {res.feasible}")
    assert res.feasible
    assert res.duality_gap < 1e-6, f"Strong duality fails: gap = {res.duality_gap}"
    print()
    print("  ✓ LP strong duality verified")
    print()
    print("=" * 70)
    print("Smoke test: SDP version (same problem)")
    print("=" * 70)
    try:
        sdp = solve_psd_operator_selection_sdp(t, G, n_target)
        print(f"  Primal obj   = {sdp.primal_obj:.6f}")
        print(f"  Dual obj     = {sdp.dual_obj:.6f}")
        print(f"  Gap          = {sdp.duality_gap:.2e}")
        print(f"  Min eigenval = {min(sdp.eigenvalues):.4e}")
        print(f"  Feasible     = {sdp.feasible}")
        if sdp.feasible and sdp.duality_gap < 1e-4:
            print()
            print("  ✓ SDP strong duality verified")
    except ImportError as e:
        print(f"  (skipped — {e})")
