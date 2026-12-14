"""Operator-valued Wenzl branching combiner — |tr_M(β_atom)| via
recursive per-nucleon ρ_μ + per-interface A^λ_{ξν}(I).

## Recursion

For an A-nucleon atom with canonical braid

    β_atom = β_p^Z · I_{1,2} · β_n^N · I_{2,3} · ... · I_{A-1,A} · β_block_A

the operator-valued Wenzl 1988 branching identity peels one nucleon
at a time:

    χ^λ(W_inner · I · β_block) = Σ_{ξ ⊢ n-3, ν ⊢ 3} c^λ_{ξν}
        · Tr_{V_ξ ⊗ V_ν}( A^λ_{ξν}(I) · (ρ_ξ(W_inner) ⊗ ρ_ν(β_block)) )

Recursively unwound: for each (ξ_outer, ν_outer) pair at the outer
peel level, ρ_ξ(W_inner) is itself a Wenzl branching of the (A-1)-
nucleon prefix. At the base case (A=2), W_inner is the leftmost
nucleon's intra-block at H_3, computed directly.

## Cost

Per atom A with interfaces at levels {n_2, n_3, ..., n_A}:

    Σ_{level k} Σ_{(ξ, ν)} cost(A^λ_{ξν}) · dim(ξ) · dim(ν)

A^λ_{ξν}(I) extracts are pre-cached on disk (this branch's
`A-operator-extract-h{n}-{iface}.witness.json`). Per-nucleon ρ_μ
at H_3 is dim ≤ 2 (instant). Total wall: ~seconds per atom once
all extracts are available.

Compare to direct Hoefsmit:
  - ⁴He H_12: 12s (Hoefsmit f64) → < 1s (branching) expected
  - ⁵Li H_15: timeout >1500s → ~seconds (branching) expected
  - ⁶Li H_18: 22 min (markov_peel)  → ~seconds (branching) expected

## Status

Extracts present (this branch):
  - H_6 pn  (deuteron)
  - H_9 pp / pn / nn  (full trio)
  - H_12 pp / pn / nn  IN FLIGHT (background task b1pwlz1gf)

A=2 (deuteron) runs via the operator-valued branching end-to-end. A≥3
tr_M is computed via the fine-Bratteli transfer matrix
(tr_m_atom_via_transfer.tr_m_atom_zn → chi_monotone_transfer): a lossless
Σ_{λ⊢3A} y_λ χ^λ over ALL p(3A) partitions at 50 dps in one sweep, with
no d_λ wall and no pyhecke_native dependency. This replaced the earlier
native-Hoefsmit-kernel delegation (which required the Rust wheel and
formed χ per-partition); same canonical color-weighted p-n convention, so
the value is identical (transfer ≡ char_fast to 4.7e-15). ~5000× the
markov_peel symbolic path — ⁶Li in ~0.16 s vs ~17 min. The operator-
valued branching recursion above (compute_chi_lambda_via_branching) is
retained as the A=2 path and as a structural cross-check; see
compute_tr_m_via_branching.
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)
import argparse
import json
import sys
import time
from pathlib import Path

import mpmath as mp
import numpy as np

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

from _precision import set_compute_dps, fmt  # noqa: E402
from char_fast import _compiled_sigmas  # noqa: E402
from lr_coefficients import get_lr_table, partitions_of  # noqa: E402
from q_parameter import Q as Q_FLOAT  # noqa: E402
from q_parameter import Q_MP  # noqa: E402 — exact mpf, not the f64 twin
from wedderburn_jones_markov import y_lambda_at  # noqa: E402

set_compute_dps()

# Extract lookup: (n_outer, interface) → witness filename
EXTRACT_FILENAMES = {
    (6, "pn"): "sublemma-2-1-A-operator-extract.witness.json",     # deuteron
    (9, "nn"): "sublemma-2-1-A-operator-extract-h9-nn.witness.json",
    (9, "pp"): "A-operator-extract-h9-pp.witness.json",
    (9, "pn"): "A-operator-extract-h9-pn.witness.json",
    (12, "pp"): "A-operator-extract-h12-pp.witness.json",
    (12, "pn"): "A-operator-extract-h12-pn.witness.json",
    (12, "nn"): "A-operator-extract-h12-nn.witness.json",
    (15, "pp"): "A-operator-extract-h15-pp.witness.json",
    (15, "pn"): "A-operator-extract-h15-pn.witness.json",
    (15, "nn"): "A-operator-extract-h15-nn.witness.json",
    (18, "pp"): "A-operator-extract-h18-pp.witness.json",
    (18, "pn"): "A-operator-extract-h18-pn.witness.json",
    (18, "nn"): "A-operator-extract-h18-nn.witness.json",
}


def _extract_anchor_q(extract: dict):
    """The q an A^λ extract was generated at, or None if it records none.

    TWO SPELLINGS, both live, which is the whole reason this exists. The H_6 pn
    deuteron extract records `q0Value` at top level (50 digits); the H_9 nn
    extract records `data.q_0` (float64). Same fact, different key, different
    nesting, different precision — and a guard keying on only the first reads
    the second as "no provenance at all".

    I reported the H_9 extract as UNSTAMPED on that basis, in a bean and in a
    commit message. It is not; it carries `data.q_0 = 1.1099785827513808`
    alongside `h = 0.20906029879563937`. The provenance was there and the reader
    was looking for the wrong key — so this returns the value rather than
    letting an absent key stand in for an absent fact.
    """
    v = extract.get("q0Value")
    if v is None:
        v = (extract.get("data") or {}).get("q0Value")
    if v is None:
        v = (extract.get("data") or {}).get("q_0")
    if v is None:
        return None
    q = mp.mpf(str(v))
    return q if q > 0 else None


def build_A_extract_at_q(n_outer: int, interface: str, q_val, dps: int = 50):
    """Build the A^λ_{ξν}(I) extract AT `q_val` from the categorical closed form.

    The drop-in replacement for `load_A_extract`'s frozen JSON. Returns the same
    shape the consumer expects (`results_per_lambda[str(tuple(lam))]
    ["A_per_pair"][pair_key]` with `matrix_re` / `matrix_im` / `c_lr` / `d_mu` /
    `d_nu`), so `compute_chi_lambda_via_branching` is untouched.

    WHY THIS EXISTS (bean `qou-8chw`). `load_A_extract` reads a JSON stamped at
    one q and never re-evaluates it, so `compute_tr_m_via_branching(Z, N, q_val)`
    returned a HYBRID off-anchor — a frozen operator at q_0 against weights and
    blocks at q_val. At the bar image that was +0.0332 versus the fine-Bratteli
    transfer's -0.00148, not even the same sign, and it degenerated to the right
    answer exactly at q_0, so it failed TOWARD agreement where it is tested.

    THE GAUGE QUESTION IS SETTLED, MEASURED NOT ASSUMED. The closure-b design
    doc only ever claimed the categorical A matches the fitted extract "modulo
    the V_ξ⊗V_ν basis gauge", which would have made this swap silently change
    tr_M. It does not: building both ways at q_0 and comparing ENTRYWISE over
    all 11 λ ⊢ 6 and all 35 (ξ,ν) pairs (0 missing) gives a worst difference of
    **7.05e-51**. Same gauge, no transform needed.

    Only `interface == "pn"` is built here: `gauge_aligned_A_combiner_general`
    constructs the physical p-n bridge `I_pn = σ_{n_inner-1} − h(1/2 − δ/4)·1`,
    the colour-weighted form (qou-gdtb). The frozen extract agrees — it records
    `interface_ctype: "averaged_weighted"` — which is why the entrywise match
    above is meaningful rather than a coincidence of conventions.
    """
    if interface != "pn" or n_outer % 3 != 0:
        return None
    n_block = 3
    n_inner = n_outer - n_block
    if n_inner < 3:
        return None
    try:
        import a_operator_gauge_align as _ga
    except ImportError:
        return None
    q_str = mp.nstr(mp.mpf(str(q_val)), dps)
    out: dict = {}
    for lam in partitions_of(n_outer):
        try:
            blocks = _ga.gauge_aligned_A_combiner_general(
                lam, n_inner, n_block, q_str, dps)
        except Exception:
            return None
        if not blocks:
            continue
        per_pair: dict = {}
        for (xi, nu), info in blocks.items():
            M = info["A"]
            rows, cols = M.rows, M.cols
            re = [[mp.nstr(M[i, j].real if hasattr(M[i, j], "real") else M[i, j],
                           dps) for j in range(cols)] for i in range(rows)]
            im = [[mp.nstr(M[i, j].imag, dps) if hasattr(M[i, j], "imag")
                   else "0.0" for j in range(cols)] for i in range(rows)]
            per_pair[f"({tuple(xi)},{tuple(nu)})"] = {
                "matrix_re": re,
                "matrix_im": im,
                "c_lr": info["c"],
                "d_mu": info["d_mu"],
                "d_nu": info["d_nu"],
            }
        out[str(tuple(lam))] = {"A_per_pair": per_pair}
    if not out:
        return None
    return {"results_per_lambda": out,
            "built_at_q": q_str,
            "provenance": "categorical closed form via "
                          "a_operator_gauge_align.gauge_aligned_A_combiner_general"}


def load_A_extract(n_outer: int, interface: str) -> dict | None:
    """Load the A^λ_{ξν}(I) extract for (n_outer, interface). Returns
    None if not yet cached."""
    fname = EXTRACT_FILENAMES.get((n_outer, interface))
    if fname is None:
        return None
    path = HERE / fname
    if not path.exists():
        return None
    return json.loads(path.read_text())


def evaluate_word_matrix_np(shape: tuple, word: list,
                            q_val: float = None) -> np.ndarray:
    """ρ_shape(W) at q_val as a NumPy complex matrix."""
    if q_val is None:
        q_val = float(Q_FLOAT)
    sigmas, dim = _compiled_sigmas(shape, "double")
    sigma_mats = [np.asarray(fn(q_val), dtype=complex) for fn in sigmas]
    M = np.eye(dim, dtype=complex)
    Iden = np.eye(dim, dtype=complex)
    for (c, d, g) in word:
        if g >= len(sigma_mats):
            raise ValueError(f"gen {g} out of range for shape {shape}")
        M = M @ (complex(c) * sigma_mats[g] + complex(d) * Iden)
    return M


def per_nucleon_intra_word(nucleon_type: str, q_val=None) -> list[tuple]:
    """Return the H_3 intra-block braid word for a single nucleon.

    Matches the convention used in mass_at_3A_proper.atom_braid_word_3A
    for the per-nucleon block at base 3k, 3k+1:
      - proton:   σ_0 σ_1   (with sign +1)
      - neutron:  σ_0⁻¹ σ_1⁻¹  (Hecke negative: (1, -h, g))
    """
    from canonical_braid_crossings import atom_canonical_crossings
    # Inspect a single-nucleon atom (Z=1,N=0) or (Z=0,N=1) to extract
    # the canonical intra-block — its full word IS the intra block at H_3.
    if nucleon_type == "p":
        ops = atom_canonical_crossings(1, 0)
    elif nucleon_type == "n":
        ops = atom_canonical_crossings(0, 1)
    else:
        raise ValueError(f"unknown nucleon {nucleon_type!r}")
    # Convert to (c, d, gen_idx) tuples.
    #
    # h MUST come from `q_val`, not from the module constant (2026-08-24,
    # bean `qou-8chw`). `hecke_core.h` is a float64 `q_0 - 1/q_0` frozen at the
    # proton pin, so calling this with `q_val != q_0` built the per-nucleon word
    # at q_0 while the caller evaluated it at `q_val` — the SECOND frozen input
    # on this path, and much the larger of the two. At the bar image the true
    # `h(1/q_0) = -(q_0 - 1/q_0)` is SIGN-FLIPPED, so the neutron's Hecke-negative
    # letters `(1, -h, g)` carried the wrong sign entirely.
    #
    # Measured, tr_M^atom(D) at 1/q_0 against the fine-Bratteli transfer's
    # -0.0014808531711619370338:
    #
    #     frozen A^λ  + frozen h   ->  +0.0332037   (21x off, wrong sign)
    #     built  A^λ  + frozen h   ->  +0.0331943   (A^λ freeze is only ~3e-4)
    #     built  A^λ  + threaded h ->  -0.00148039  (3.2e-4, sign now agrees)
    #
    # So the A^λ freeze was real but small; THIS was the one that inverted the
    # sign. At q_0 the two are identical (h(q_0) is what the constant holds), so
    # neither showed up where the path is normally tested.
    from hecke_core import h as h_val
    if q_val is not None:
        _q = mp.mpf(str(q_val))
        h_val = float(_q - 1 / _q)
    word = []
    # `d_for_ctype` rather than a private table: the if/elif this replaces
    # raised on `averaged_weighted`, i.e. on every Z≥1,N≥1 atom.
    from canonical_braid_crossings import d_for_ctype
    for gen, ctype in ops:
        word.append((1.0, float(d_for_ctype(ctype, h_val)), int(gen)))
    return word


def interface_type_for_pair(nuc_a: str, nuc_b: str) -> str:
    if nuc_a == "p" and nuc_b == "p":
        return "pp"
    if nuc_a == "n" and nuc_b == "n":
        return "nn"
    return "pn"


def compute_chi_lambda_via_branching(
    Z: int, N: int, lam: tuple[int, ...],
    extract_cache: dict[tuple[int, str], dict],
    q_val: float = None,
    rho_cache_h3: dict[tuple, dict[str, np.ndarray]] | None = None,
) -> complex | None:
    """Compute χ^λ(β_atom) at q=q_val via recursive Wenzl branching.

    Returns the complex χ^λ value, or None if any required extract
    is missing.

    Algorithm (peel-from-right):

      Given β_atom of A nucleons at H_{3A}, the outermost interface I_A
      connects nucleons (A-1) → A. So:

        χ^λ(β_atom) = Σ_{(ξ, ν)} c^λ_{ξν}
                       · Tr( A^λ_{ξν}(I_A) · (ρ_ξ(β_{atom-A}) ⊗ ρ_ν(β_block_A)) )

      where β_{atom-A} is the (A-1)-nucleon prefix at H_{3(A-1)} and
      β_block_A is the A-th nucleon's intra at H_3.

      ρ_ξ(β_{atom-A}) is itself a Wenzl branching of the (A-1) atom.
      Base case A=1: ρ_ξ(β_intra) at H_3 directly.
    """
    if q_val is None:
        q_val = float(Q_FLOAT)
    if rho_cache_h3 is None:
        rho_cache_h3 = {}

    A = Z + N
    n = 3 * A
    if A < 2:
        return None  # branching needs at least 2 nucleons

    ordering = ["p"] * Z + ["n"] * N

    # Per-nucleon ρ_μ(β_intra) at H_3 — small (dim ≤ 2). Cache.
    def get_rho_h3(nuc: str, mu: tuple) -> np.ndarray:
        key = (nuc, mu)
        if key not in rho_cache_h3:
            rho_cache_h3[key] = evaluate_word_matrix_np(
                mu, per_nucleon_intra_word(nuc, q_val), q_val
            )
        return rho_cache_h3[key]

    # rho_xi(β_{A-1 atom}) for each ξ ⊢ 3(A-1):
    #   - If A=2: ξ ⊢ 3, ρ_ξ(β_intra_first) at H_3 directly
    #   - If A>2: recurse — ρ_ξ is computed by another branching layer.
    #     For now we use the SIMPLE base case: only A=2 implemented
    #     end-to-end; for A>2 we recurse into _build_rho_recursive.
    n_inner = 3 * (A - 1)
    rho_xi: dict[tuple, np.ndarray] = {}
    if A == 2:
        # β_inner is the first nucleon's intra block at H_3
        first_nuc = ordering[0]
        for xi in partitions_of(3):
            rho_xi[xi] = get_rho_h3(first_nuc, xi)
    else:
        # A ≥ 3: ρ_ξ(β_inner) for the (A-1)-nucleon prefix.
        #
        # NAIVE direct-eval at H_{n_inner} (evaluate_word_matrix_np on
        # atom_braid_word_3A(Z_inner, N_inner)) does NOT work with the
        # current A^λ_{ξν}(I_A) extracts at H_9 / H_12 / H_15 / H_18.
        #
        # ROOT CAUSE: the H_9+ extracts are produced by least-squares
        # fitting over a small set of H_3 test words for the inner
        # family. For every partition λ ⊢ 9 with d_λ > 1 the bilinear
        # system is RANK-DEFICIENT (e.g. λ=[8,1] has n_unknowns=30,
        # n_equations=144, rank=14; λ=[4,3,1,1] has n_unknowns=3390,
        # rank=66). The fitted A matrix is the min-norm solution for
        # H_3 inner-test-words, NOT a universal interface operator.
        # When the inner braid is a 2-nucleon deuteron at H_6 instead
        # of a single nucleon at H_3, the same A matrix gives wrong
        # χ^λ. Empirically: A=2 deuteron matches markov_peel at 7e-15
        # (H_6 extract IS full-rank); A=3 tritium/³He differ from
        # markov_peel by 21-42 % (H_9 extracts are under-fitted).
        #
        # CLOSURE PATHS (documented for follow-up):
        #
        #   (a) Regenerate H_9 / H_12 / H_15 / H_18 extracts with a
        #       test-word set large enough to make rank ≥ n_unknowns
        #       for every λ. For H_9 [4,3,1,1] this requires
        #       ≥ 3390 test words; for H_18 [3,3,3,3,3,3] it explodes.
        #
        #   (b) Build a TRULY recursive ρ_ξ via the matrix-form Wenzl
        #       branching identity (requires the operator-form A^λ
        #       reconstruction, not just the trace form).
        #       IMPLEMENTED (2026-06-17, PR #2403): the operator-form
        #       A^λ_{ξν}(I) is built in the Young/GT basis by
        #       a_operator/a_operator_recursive.py (no d_λ ambient, no
        #       fit), and a_operator/canonical_tr_m_combiner_crosscheck.py
        #       reconstructs tr_M this way — matching THIS transfer path at
        #       7.8e-17 (D), 1.1e-16 (³He), 2.2e-16 (⁴He). It is a
        #       *cross-check* of the transfer, not a replacement: per the
        #       χ_eff(k)=p(3k) bond-dimension verdict the combiner cannot
        #       beat the transfer asymptotically, so A≥3 production stays on
        #       the transfer (below) and this branch keeps return None.
        #
        #   (c) Fall back to canonical markov_peel.tr_M_atomic for the
        #       inner — gives the correct |tr_M| symbolically at any q,
        #       at the cost of bypassing the branching combiner's
        #       speedup.
        #
        # A≥3 production does NOT reach here — compute_tr_m_via_branching
        # routes A≥3 through the transfer matrix directly (see below). This
        # per-λ branching path is the A=2 route; return None for A≥3 so any
        # stray caller fails loudly rather than using a fitted extract.
        return None

    # Outer interface: between nucleon (A-1) (=first nucleon for A=2)
    # and nucleon A (=second)
    outer_iface = interface_type_for_pair(ordering[-2], ordering[-1])
    A_extract = extract_cache.get((n, outer_iface))
    if A_extract is None:
        return None  # extract missing

    data = A_extract.get("data", A_extract)
    results = data.get("results_per_lambda", {})
    # The extract files use two key conventions:
    #   - deuteron (sublemma_2_1): str(tuple(lam))  → '(6,)' or '(3, 2, 1)'
    #   - H_9+ (A_operator_extract_*): str(list(lam))  → '[9]' or '[3, 2, 1]'
    # Try both.
    candidates = [str(list(lam)), str(tuple(lam))]
    lam_data = None
    for key in candidates:
        if key in results:
            lam_data = results[key]
            break
    if lam_data is None:
        return None

    # Per-block ρ_ν at H_3 for the last nucleon
    last_nuc = ordering[-1]
    rho_nu_h3: dict[tuple, np.ndarray] = {}
    for nu in partitions_of(3):
        rho_nu_h3[nu] = get_rho_h3(last_nuc, nu)

    # Apply the branching sum
    # Pre-parse pair keys ONCE before the loop (Gemini review #708 —
    # ast.literal_eval inside a hot inner loop was a measurable cost).
    import ast
    a_per_pair = lam_data.get("A_per_pair", {})
    parsed_pairs: list[tuple[tuple, tuple, dict]] = []
    for pair_key, pair_info in a_per_pair.items():
        try:
            parsed = ast.literal_eval(pair_key)
            xi, nu = parsed[0], parsed[1]
            if not isinstance(xi, tuple):
                xi = tuple(xi)
            if not isinstance(nu, tuple):
                nu = tuple(nu)
            parsed_pairs.append((xi, nu, pair_info))
        except (ValueError, SyntaxError):
            continue

    chi_total = 0.0 + 0.0j
    for xi, nu, pair_info in parsed_pairs:

        # Field-name compat: deuteron extract uses d_mu/d_nu;
        # H_9+ extracts use d_xi/d_nu.
        d_xi = pair_info.get("d_xi", pair_info.get("d_mu"))
        d_nu = pair_info["d_nu"]
        c_lr = pair_info["c_lr"]

        # A matrix.
        #
        # `dtype=float` is load-bearing, not decorative. The extract witnesses
        # are migrating off raw float64 JSON numbers onto full-precision
        # decimal STRINGS (`_precision.fmt`) as each producer is ported —
        # `sublemma_2_1_A_operator_extract.py` did so under bean `qou-zck8`.
        # A bare `np.array(["0.0", ...])` builds a `<U3` string array, and the
        # `1j * im` below then raises
        #     UFuncNoLoopError: ufunc 'multiply' did not contain a loop with
        #     signature matching types (complex128, <U3)
        # which this file's caller catches and reports as a per-atom row
        # ERROR — i.e. the deuteron silently drops out of the canonical mass
        # table rather than failing loudly.
        #
        # Spelling the dtype makes numpy parse the decimal strings, and is a
        # no-op for the extracts that still carry numbers (H_9+), so both
        # witness generations work while the migration is in flight.
        #
        # This truncates to float64, which is what this path already was
        # (np.kron / complex128 below, and `q_val=float(Q_FLOAT)` at the entry
        # point) — so no precision is lost relative to the numeric witnesses.
        # It does mean the extra digits in the strings are discarded here; that
        # is a property of this branching path, not of the serialization.
        re = np.array(pair_info["matrix_re"], dtype=float)
        im = np.array(pair_info["matrix_im"], dtype=float)
        A_mat = re + 1j * im   # shape (d_xi*d_nu, d_xi*d_nu)

        # ρ_ξ ⊗ ρ_ν
        rho_x = rho_xi.get(xi)
        rho_n = rho_nu_h3.get(nu)
        if rho_x is None or rho_n is None:
            continue
        rho_kron = np.kron(rho_x, rho_n)

        # Tr( A · (ρ_ξ ⊗ ρ_ν) )
        # Note: c_lr is already absorbed into the extracted A matrix
        # (the bilinear-system M does NOT multiply by c_lr, so the
        # least-squares A absorbs the c_lr factor). Do NOT multiply
        # by c_lr here — verified by per-λ cross-check against
        # chi_lambda_fast on the deuteron.
        prod = A_mat @ rho_kron
        chi_total += np.trace(prod)
    return complex(chi_total)


def compute_tr_m_via_branching(
    Z: int, N: int, q_val: float = None,
) -> tuple[mp.mpf | None, float, str | None]:
    """Compute |tr_M(β_atom, q_0)| at the canonical color-weighted p-n
    convention.

    For A=2 (deuteron) this runs the operator-valued Wenzl branching
    end-to-end (H_6 extract). For A ≥ 3 the value is computed via the
    fine-Bratteli transfer matrix (tr_m_atom_via_transfer.tr_m_atom_zn):
    a lossless Σ_{λ⊢3A} y_λ χ^λ over ALL p(3A) partitions at 50 dps in
    one sweep — no d_λ wall, no pyhecke_native dependency. This replaced
    the earlier native-kernel delegation; the value is identical (same
    convention and y_λ; transfer ≡ char_fast full Hoefsmit to 4.7e-15)
    while running ~5000× faster than the markov_peel symbolic path.
    """
    if q_val is None:
        q_val = float(Q_FLOAT)
    A = Z + N
    n = 3 * A
    if A < 2:
        # Return None rather than 0 — branching combiner doesn't apply to
        # single-nucleon (no inter-nucleon interface). Caller should use
        # the H_3 Hoefsmit direct path. Copilot review #708.
        return None, 0.0, "A < 2: branching combiner inapplicable (use direct H_3 path)"
    if A >= 3:
        # A≥3 via the fine-Bratteli transfer matrix (chi_monotone_transfer
        # → tr_m_atom_via_transfer.tr_m_atom_zn): lossless Σ_{λ⊢3A} y_λ χ^λ
        # over ALL p(3A) partitions at 50 dps, computed in ONE sweep — no
        # d_λ wall and NO pyhecke_native (Rust wheel) dependency.
        #
        # This replaces the former native path
        # (pyhecke_native.chi_lambda_all_partitions_mpfr per signed word),
        # which required the wheel and formed χ per-partition. The transfer
        # gives every χ^λ at once via the monotone-word seminormal transfer
        # (Cayley–Hamilton per generator, content-gap weights), so the
        # color-weighted p-n identity-term split the native path did by hand
        # is handled internally by chi_monotone_transfer.word_to_mpfr.
        #
        # Same canonical color-weighted p-n convention (atom_braid_word_3A
        # default include_inter=True, pn_convention="bring_color_weighted")
        # and same y_λ Jones–Markov weights, so the value is identical:
        # transfer ≡ char_fast (full Hoefsmit) to 4.7e-15, and
        # The A=2 cross-check figure once quoted here was tr_M_atom(D) =
        # 0.388357; BOTH sides of that comparison have since moved. The live
        # value is 0.5751722439177719, agreed by the transfer, the Hoefsmit /
        # markov-peel arbiter, the chi-cache combiner, and -- since qou-zck8
        # regenerated this file's own A-operator extract off float64 -- by this
        # combiner too, to the float64 floor its NumPy rho factor permits.
        # ~5000× the markov_peel symbolic path (⁶Li 0.16 s vs ~17 min).
        #
        # Honours the no-truncation precision ruling — ALL partitions kept
        # (the active-set truncation is a ~10⁻³ error, rejected for 1-ppQ);
        # the speedup is the transfer sweep, not dropping partitions. See
        # docs/audits/2026-06-10-binding-active-set-compute-optimization.md.
        from tr_m_atom_via_transfer import tr_m_atom_zn
        t0 = time.time()
        # Forward a custom q_val (q-sensitivity probes) to the transfer.
        # When q_val is the canonical substrate Q0 (the default), pass
        # q=None so the transfer uses the full 50-digit Q_50_DIGIT_STR
        # rather than the ~16-digit float q_val — preserving the validated
        # default precision (the canonical production path).
        q_arg = (None if abs(float(q_val) - float(Q_FLOAT)) < 1e-30
                 else mp.mpf(str(q_val)))
        try:
            tr_atom_mp, _tr_free, _chi, _wall = tr_m_atom_zn(
                Z, N, dps=mp.mp.dps, q=q_arg, max_rows=2)
        except ValueError as e:
            # CORRECTED 2026-08-23 (bean `qou-e58e`): this comment used to
            # say the word is "q0-baked" and can only re-lift at q0. That is
            # WRONG and was believed on the strength of a stale docstring --
            # the word re-lifts fine at q≠q0 (12 of the deuteron's 23 letters
            # change at 1/q0), and tr_m_atom_zn threads q through. The guard
            # below is kept because a ValueError from the transfer must not be
            # silently swallowed, but it is a real error path, not a statement
            # about q0-baking. NOTE this is the A>=3 branch; the A=2 branching
            # path below has its own, unrelated q defect -- see
            # branching_q_threading_probe.py (bean `qou-8chw`).
            return None, time.time() - t0, (
                f"transfer raised at q_val={q_val}; not a q0-baking limit "
                f"(the word re-lifts off q0) — see the note above: {e}"
            )
        return abs(tr_atom_mp), time.time() - t0, None

    # Load required extracts
    ordering = ["p"] * Z + ["n"] * N
    extract_cache: dict[tuple[int, str], dict] = {}
    iface = interface_type_for_pair(ordering[-2], ordering[-1])
    # Build A^λ AT q_val when the categorical closed form covers this
    # (n_outer, interface); fall back to the frozen JSON otherwise, where the
    # guard below still refuses off-anchor q. See `build_A_extract_at_q`.
    extract = build_A_extract_at_q(n, iface, q_val)
    if extract is None:
        extract = load_A_extract(n, iface)
    if extract is None:
        return None, 0.0, (
            f"Missing A^λ_{{ξν}}(I_{iface}) extract at H_{n}. "
            f"Generate via: python3 A_operator_extract_at_level.py "
            f"--n-outer {n} --interface {iface}"
        )
    extract_cache[(n, iface)] = extract

    # ── q GUARD, now FALLBACK-ONLY (2026-08-24, bean `qou-8chw`) ────────────
    # HISTORY. `load_A_extract` reads a JSON stamped at one q (`q0Value`, the
    # proton pin) and never re-evaluates it, while two of this path's three
    # q-carrying inputs DO receive `q_val`:
    #
    #     y_lambda_at(n, q_val)                     <- q_val  (and bar-even)
    #     evaluate_word_matrix_np(mu, intra, q_val) <- q_val
    #     A^λ_{ξν}(I)                               <- WAS FROZEN
    #
    # So off-anchor the return was a HYBRID — a frozen operator at q_0 against
    # weights and per-nucleon blocks at q_val. At the bar image it gave +0.0332
    # against the fine-Bratteli transfer's -0.00148: not even the same sign.
    # Worse than merely wrong: at q_val = q_0 the hybrid degenerates to the
    # correct value, so the function was right exactly where it is usually
    # tested and silently wrong everywhere else — failing TOWARD agreement with
    # an independent path at the anchor, which reads as corroboration.
    #
    # THE FIX LANDED. `build_A_extract_at_q` above now constructs A^λ at
    # `q_val` from `a_operator_gauge_align.gauge_aligned_A_combiner_general`,
    # so the (n_outer % 3 == 0, pn) case — every Z≥1,N≥1 atom this path
    # serves — threads q end to end. The gauge precondition was MEASURED, not
    # assumed: both constructions at q_0 over all 11 λ ⊢ 6 and all 35 (ξ,ν)
    # pairs agree entrywise to 7.05e-51.
    #
    # THIS GUARD SURVIVES for the fallback. When the builder declines (a
    # (n_outer, interface) it does not cover — e.g. the H_9 nn extract), the
    # frozen JSON is loaded and the frozen-q hazard is exactly as it was, so
    # the loud refusal still beats a silent hybrid. A built extract carries no
    # `q0Value`, so `_q_anchor` is 0 and the guard is inert on that path.
    #
    # Tolerance 1e-12, not 1e-30, and the reason matters: the DEFAULT path sets
    # `q_val = float(Q_FLOAT)`, a float64 truncation of the 50-digit q_0, so it
    # sits ~1e-16 from the extract's stamp. A 1e-30 gate refused production's
    # own default — caught by testing the default path, which is the one case
    # it would have been easy not to test. 1e-12 separates cleanly: the float64
    # truncation is ~1e-16, while the bar image is ~2e-1 away.
    # FAIL-CLOSED on an UNSTAMPED frozen extract (2026-08-24). Keying the guard
    # on `q0Value` alone is quiet exactly where provenance is least known: an
    # extract with no stamp gives `_q_anchor = 0`, the `> 0` test is false, and
    # a hybrid sails through.
    #
    # THIS IS FORWARD-LOOKING HARDENING, NOT A LIVE-BUG FIX — stated plainly
    # because I first wrote it up as the latter, twice, and it is neither time.
    #
    # First error: I called `(9, "nn")` a live hybrid risk here. `A >= 3`
    # returns via the fine-Bratteli transfer well before this point, so `n` is
    # ALWAYS 6 and no H_9 entry is reachable from this function at all.
    #
    # Second error: I then called that extract UNSTAMPED. It is not. It records
    # `data.q_0 = 1.1099785827513808` next to `h = 0.20906029879563937`; the
    # H_6 deuteron records the same fact as a top-level 50-digit `q0Value`. Two
    # spellings of one stamp, and the reader only knew the first — so "key
    # absent" was being read as "provenance absent". `_extract_anchor_q` now
    # accepts both, which is why this branch is close to unreachable in
    # practice: both extracts on disk DO record their q.
    #
    # Its two real consumers, `sublemma_2_1_h9_tritium_verify` and
    # `sublemma_2_1_h12_helium_4_framework`, take no q parameter at all — they
    # are anchor-only verification scripts, for which a frozen extract is
    # correct. There is no q-threading defect there either.
    #
    # What this change actually buys: an extract that genuinely records nothing,
    # or an n = 6 entry added without a stamp, now refuses off-anchor instead of
    # going silent.
    #
    # A BUILT extract legitimately carries no `q0Value` — it carries
    # `built_at_q` instead — so key on that to tell "built at q_val" from
    # "frozen at an unrecorded q", rather than on the absence of a stamp.
    if "built_at_q" not in extract:
        _q_anchor = _extract_anchor_q(extract)
        _q_here = mp.mpf(str(q_val))
        if _q_anchor is None:
            # Records no q under any spelling `_extract_anchor_q` knows.
            # Presume the package anchor and refuse anywhere else — the
            # conservative reading, since a wrong presumption costs a refusal
            # while the alternative costs a silent hybrid.
            _q_anchor = Q_MP
            _why = ("records no generation q (checked `q0Value`, `data.q0Value`,"
                    " `data.q_0`), so it is presumed to be at the package"
                    " anchor")
        else:
            _why = f"is frozen at q={mp.nstr(_q_anchor, 12)}"
        if abs(_q_here - _q_anchor) > mp.mpf("1e-12"):
            return None, 0.0, (
                f"A^λ extract {_why} and is not re-evaluated; "
                f"q_val={mp.nstr(_q_here, 12)} would return a hybrid, not tr_M "
                f"at either q. Use tr_m_atom_via_transfer.tr_m_atom_zn for "
                f"q ≠ q_0 (bean qou-8chw)."
            )

    # Loop over λ ⊢ n
    t0 = time.time()
    y_table = y_lambda_at(n, q_val)
    tr_m = mp.mpf(0)
    rho_cache: dict = {}
    for lam in partitions_of(n):
        chi = compute_chi_lambda_via_branching(
            Z, N, lam, extract_cache, q_val=q_val, rho_cache_h3=rho_cache
        )
        if chi is None:
            continue
        y = mp.mpf(str(y_table.get(lam, 0)))
        chi_mp = mp.mpf(str(chi.real)) + mp.mpc(0, str(chi.imag))
        tr_m += y * chi_mp.real
    wall = time.time() - t0
    return abs(tr_m), wall, None


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--atoms", default="D",
        help="Comma-separated atoms (default: D). A=2 via operator-valued "
             "branching; A>=3 via the fine-Bratteli transfer matrix.",
    )
    parser.add_argument(
        "--verify-against-markov-peel", action="store_true",
        help="Cross-check vs markov_peel.tr_M_atomic (only valid for the "
             "strict_averaged convention; markov_peel cannot represent the "
             "color-weighted p-n default, so this reports 'verify failed' "
             "for the production atoms — A>=3 is cross-checked against an "
             "independent native Σ y_λ χ^λ in the verify witnesses instead).",
    )
    args = parser.parse_args()

    label_to_ZN = {_lab: _nuclide(_lab).zn for _lab in ("p", "n", "D", "T", "3He", "4He", "5Li", "6Li", "7Li")}

    print("=" * 80)
    print("  Operator-valued Wenzl branching combiner")
    print("=" * 80)
    print()
    print(f"  {'atom':<6} {'A':>2} {'n':>3} {'|tr_M|_branching':<22} "
          f"{'wall (s)':>10} {'status':<30}")
    print("  " + "-" * 90)

    for atom_str in args.atoms.split(","):
        atom_str = atom_str.strip()
        if atom_str not in label_to_ZN:
            print(f"  {atom_str:<6} (unknown)")
            continue
        Z, N = label_to_ZN[atom_str]
        A = Z + N
        n = 3 * A
        tr_m, wall, err = compute_tr_m_via_branching(Z, N)
        if err:
            print(f"  {atom_str:<6} {A:>2} {n:>3} {'—':<22} {wall:>10.2f} {err[:30]}")
            continue
        tr_str = fmt(tr_m, dps=15)
        verdict = "OK"
        if args.verify_against_markov_peel:
            try:
                import sympy as sp
                from markov_peel import tr_M_atomic
                ref_sym = tr_M_atomic(Z, N)
                q_sym = sp.Symbol("q", positive=True)
                for f in ref_sym.free_symbols:
                    if f.name == "q":
                        q_sym = f; break
                ref = mp.mpf(str(sp.N(ref_sym.subs(q_sym, sp.Float(str(Q_FLOAT), 50)), 50)))
                rel = abs(tr_m - abs(ref)) / abs(ref) if abs(ref) > 0 else mp.mpf(0)
                verdict = f"vs markov_peel rel_err={float(rel):.2e}"
            except Exception as e:  # noqa: BLE001
                verdict = f"verify failed: {type(e).__name__}"
        print(f"  {atom_str:<6} {A:>2} {n:>3} {tr_str:<22} {wall:>10.2f} {verdict}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
