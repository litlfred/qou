#!/usr/bin/env python3
"""gram_transfer_quadratic — EXACT, d_λ-free "doubled-Bratteli" transfer for the
QUADRATIC Markov/Frobenius Gram norm of the atom braid word,

    G(W) = tr_M(W · W^♯) = Σ_λ y_λ(q) · tr(ρ_λ(W) ρ_λ(W^♯))
                         = Σ_λ y_λ(q) · ‖ρ_λ(W)‖_F² ,

clearing the dense n = 12 (⁴He) wall that `probes/gram_norm_binding_probe.py`
hits (Σ_λ d_λ² = (3A)! ; d_max = 7700 at n = 12, ~1 GB / minutes; infeasible
at n ≥ 15). This is the EXACT (mpmath ≥50-dps) drop-in replacement for that
float64 dense probe — same word, same ♯ convention, same aggregates — computed
by a transfer matrix over PAIRS of fine-Bratteli edges, never materialising
d_λ.

EXPLORATORY / AUDIT-ONLY. No production consumer, no fit. `set_audit_only`
points at the q-bar-norm re-pitch assessment
(`docs/audits/2026-07-03-qbar-norm-repitch-assessment.md`) whose diagnostic
this compute makes scalable.

Anchor discipline (owner ruling 2026-11-28): pinned unconditionally to the
physical proton anchor (`qou_substrate.constants.q_at`); the muon pin is on
hold until rederivation.

Block-monotone generalisation (bean `qou-hu1f`, 2026-11-28): following the
2026-09-05 intra-nucleon ordering ruling, `atom_braid_word_3A(Z, N)` defaults
to `intra_order="borromean"`, whose per-nucleon 11-letter block alternates
adjacent generators `{3k, 3k+1}` before advancing monotonically to the
inter-nucleon crossing `3k+2` and the next nucleon `{3k+3, 3k+4}`. Width-1
blocks `{g}` advance `(a_{g+1}, b_g) → (a_{g+2}, b_{g+1})` on skew shapes of
size 2 (`≤ 2×2` Hoefsmit block); width-2 blocks `{g, g+1}` reduce the block
word exactly in `H_3(q)` (`dim = 6`) and advance `(a_{g+1}, b_g) → (a_{g+3},
b_{g+2})` on skew shapes `a_{g+3} \\ b_g` of size 3 (`≤ 6×6` Hoefsmit block).
Both paths are 100% exact at arbitrary `mpmath` precision and float64-free.

Usage:
    python3 -u gram_transfer_quadratic.py 2>&1 | tee /tmp/gram_transfer_quadratic.log
    python3 -u gram_transfer_quadratic.py --max-dense 9   # skip the ~min n=12 dense check
    python3 -u gram_transfer_quadratic.py --with-5he      # also reach + validate n=15
    python3 -u gram_transfer_quadratic.py --with-5he --hutchinson-samples 200
    python3 -u gram_transfer_quadratic.py --no-hutchinson # skip stochastic cross-check
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)
import argparse  # noqa: E402
import sys  # noqa: E402
import time  # noqa: E402
from collections import defaultdict  # noqa: E402
from pathlib import Path  # noqa: E402

import mpmath as mp  # noqa: E402

from qou_substrate.constants import q_at  # noqa: E402
from chi_monotone_transfer import (  # noqa: E402
    _addable, _add, word_to_mpfr,
)
from mass_at_3A_proper import atom_braid_word_3A  # noqa: E402
from schur_principal_mpmath import y_lambda_at_q0_mpmath  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from _precision import set_compute_dps  # noqa: E402

HERE = Path(__file__).resolve().parent

# 3A-strand isotopes; A = Z+N, n = 3A.
ISOTOPES = [(_lab, *_nuclide(_lab).zn) for _lab in ("2H", "3H", "3He", "4He")]
ISO_5HE = ("5He", 2, 3)   # n = 15, beyond the dense wall (transfer only)


def _proton_q0(dps: int = 50) -> "mp.mpf":
    """Physical proton-pin aether parameter q₀ at ≥50 dps (owner ruling
    2026-11-28; muon pin is on hold until rederivation)."""
    return q_at(max(int(dps), 50))


# ── Young-lattice geometry (contents / interleaved middles) ────────────────
def _subset(s: tuple, t: tuple) -> bool:
    """Young-diagram containment s ⊆ t (both descending partitions)."""
    return len(s) <= len(t) and all(s[i] <= t[i] for i in range(len(s)))


def _added_box(small: tuple, big: tuple) -> tuple[int, int]:
    """The single cell (r, c) of big \\ small (big = small + one box)."""
    for r in range(len(big)):
        s = small[r] if r < len(small) else 0
        if big[r] == s + 1:
            return (r, big[r] - 1)
    raise ValueError(f"{small} → {big} is not a single-box extension")


def _content(rc: tuple[int, int]) -> int:
    return rc[1] - rc[0]


def _axial(lo: tuple, mid: tuple, hi: tuple) -> int:
    """Axial distance δ = content(box mid→hi) − content(box lo→mid) for the
    two boxes added along lo ⊂ mid ⊂ hi (|hi| = |lo| + 2)."""
    return _content(_added_box(mid, hi)) - _content(_added_box(lo, mid))


def _middles(lo: tuple, hi: tuple) -> list[tuple]:
    """Shapes m with lo ⊂ m ⊂ hi and |m| = |lo|+1 (|hi| = |lo|+2): the ≤ 2
    intermediate shapes of the seminormal block with endpoints (lo, hi)."""
    out = []
    for box in _addable(lo):
        m = _add(lo, box)
        if _subset(m, hi) and sum(hi) == sum(m) + 1:
            out.append(m)
    return out


def _lift_word_mpfr(word, q: "mp.mpf") -> list[tuple["mp.mpf", "mp.mpf", int]]:
    """Lift `(c, d, gen0)` letters to exact `(mpf, mpf, int)` without float64.

    Words built by `atom_braid_word_3A` already carry exact `mp.mpf` `(c, d)`
    coefficients and are preserved directly; legacy float-template words fall
    back to `chi_monotone_transfer.word_to_mpfr`."""
    if all(isinstance(c, (int, mp.mpf)) and isinstance(d, (int, mp.mpf))
           for c, d, _ in word):
        return [(mp.mpf(c), mp.mpf(d), int(g)) for c, d, g in word]
    return [(mp.mpf(1), d_mp, int(g)) for d_mp, g in word_to_mpfr(word, q)]


def _segment_block_monotone(
    lifted: list[tuple["mp.mpf", "mp.mpf", int]], n: int
) -> list[tuple[str, int, list[tuple["mp.mpf", "mp.mpf", int]]]]:
    """Partition `lifted` into monotone non-overlapping width-1 `{g}` and
    width-2 `{g, g+1}` generator blocks covering `g = 0 .. n - 2`.

    Purely monotone words stay width-1 at every generator; interleaved adjacent
    pairs (such as `atom_braid_word_3A`'s Borromean nucleons on `{3k, 3k+1}`)
    merge on demand into width-2 `H_3(q)` blocks. Genuinely non-block-monotone
    words (e.g. `gen 0` after `gen 2`, or returning to an earlier block) still
    raise `ValueError`."""
    raw_segs: list[list] = []
    for c_mp, d_mp, g in lifted:
        if g < 0 or g >= n - 1:
            raise ValueError(f"generator index {g} out of range for n={n}")
        if not raw_segs:
            raw_segs.append([g, g, [(c_mp, d_mp, g)]])
            continue
        lo, hi, letters = raw_segs[-1]
        if lo <= g <= hi:
            letters.append((c_mp, d_mp, g))
        elif lo == hi and g == lo - 1:
            if (len(raw_segs) >= 2
                    and raw_segs[-2][0] == raw_segs[-2][1] == g):
                raw_segs.pop()
                raw_segs[-1][1] = lo
                raw_segs[-1][2].extend(letters)
                raw_segs[-1][2].append((c_mp, d_mp, g))
            elif len(raw_segs) == 1 or raw_segs[-2][1] < g:
                raw_segs[-1][0] = g
                letters.append((c_mp, d_mp, g))
            else:
                raise ValueError(
                    f"non-monotone word: gen {g} after block [{lo}, {hi}]"
                )
        elif g > hi:
            raw_segs.append([g, g, [(c_mp, d_mp, g)]])
        else:
            raise ValueError(
                f"non-monotone word: gen {g} after block [{lo}, {hi}]"
            )

    seg_at = {lo: (hi, letters) for lo, hi, letters in raw_segs}
    schedule: list[tuple[str, int, list[tuple["mp.mpf", "mp.mpf", int]]]] = []
    g = 0
    while g < n - 1:
        if g in seg_at and seg_at[g][0] == g + 1:
            schedule.append(("w2", g, seg_at[g][1]))
            g += 2
        else:
            letters = seg_at[g][1] if g in seg_at else []
            schedule.append(("w1", g, letters))
            g += 1
    return schedule


def _alpha_beta_letters(
    letters: list[tuple["mp.mpf", "mp.mpf", int]], hq: "mp.mpf"
) -> tuple["mp.mpf", "mp.mpf"]:
    """Reduce `Π_t (c_t·σ_g + d_t·1)` in `H_2(q)` (`σ_g² = hq·σ_g + 1`) to
    `(α, β)` with `O_g = α·σ_g + β·1`."""
    alpha = mp.mpf(0)
    beta = mp.mpf(1)
    for c_mp, d_mp, _g in letters:
        alpha, beta = (
            alpha * (c_mp * hq + d_mp) + beta * c_mp,
            alpha * c_mp + beta * d_mp,
        )
    return alpha, beta


def _h3_coeffs(
    letters: list[tuple["mp.mpf", "mp.mpf", int]], g_base: int, hq: "mp.mpf"
) -> list["mp.mpf"]:
    """Reduce `Π_t (c_t·σ_{g_t} + d_t·1)` (`g_t ∈ {g_base, g_base+1}`,
    left-to-right product matching `fwd = fwd @ L_t`) in `H_3(q)` to its 6
    coefficients `[v_id, v_0, v_1, v_01, v_10, v_010]` in the basis
    `[1, T_0, T_1, T_0 T_1, T_1 T_0, T_0 T_1 T_0]` (`T_k² = hq·T_k + 1`,
    `T_0 T_1 T_0 = T_1 T_0 T_1`)."""
    z = mp.mpf(0)
    v = [mp.mpf(1), z, z, z, z, z]
    for c_mp, d_mp, g in letters:
        if g == g_base:
            t = [
                v[1],
                v[0] + hq * v[1],
                v[4],
                v[5],
                v[2] + hq * v[4],
                v[3] + hq * v[5],
            ]
        elif g == g_base + 1:
            t = [
                v[2],
                v[3],
                v[0] + hq * v[2],
                v[1] + hq * v[3],
                v[5],
                v[4] + hq * v[5],
            ]
        else:
            raise ValueError(f"unexpected generator {g} outside {{{g_base}, {g_base + 1}}}")
        v = [c_mp * t[k] + d_mp * v[k] for k in range(6)]
    return v


def _matmul_small(
    A: list[list["mp.mpf"]], B: list[list["mp.mpf"]]
) -> list[list["mp.mpf"]]:
    k = len(A)
    z = mp.mpf(0)
    out = [[z] * k for _ in range(k)]
    for r in range(k):
        ar = A[r]
        orow = out[r]
        for m in range(k):
            arm = ar[m]
            if arm == 0:
                continue
            bm = B[m]
            for c in range(k):
                if bm[c] != 0:
                    orow[c] += arm * bm[c]
    return out


# ── the doubled-Bratteli transfer sweep ────────────────────────────────────
def gram_all_lambda(word, n: int, *, dps: int = 50, q=None):
    """`{λ ⊢ n: ‖ρ_λ(W)‖_F²}` (mpf) for a block-monotone `(c, d, gen0)` Hecke
    `word` (including both `intra_order="borromean"` and `"grouped"` atom
    words), via the doubled fine-Bratteli transfer matrix. NO d_λ
    materialisation.

    State before generator `g = i - 1` (`i = 1..n-1`) is `(a_i, b_{i-1})`: the
    S-chain shape at level `i` and the T-chain shape at level `i-1` (`b_{i-1}
    ⊂ a_i`). Width-1 steps advance `i → i + 1` via `2×2` skew blocks; width-2
    `H_3(q)` steps on `{g, g+1}` advance `i → i + 2` via `≤ 6×6` 3-box skew
    blocks between `b_{i-1}` and `a_{i+2}`. Terminal states `(a_n = λ,
    b_{n-1})` are summed by `λ` (`b_n = λ` forced)."""
    with mp.workdps(max(mp.mp.dps, int(dps), 50)):
        if q is None:
            q = _proton_q0(dps)
        elif not isinstance(q, mp.mpf):
            q = mp.mpf(str(q))
        if n == 0:
            return {(): mp.mpf(1)}
        if n == 1:
            if word:
                raise ValueError("non-empty generator word on n=1 strands")
            return {(1,): mp.mpf(1)}

        qi = mp.mpf(1) / q
        hq = q - qi
        lifted = _lift_word_mpfr(word, q)
        schedule = _segment_block_monotone(lifted, n)

        Dc: dict[int, "mp.mpf"] = {1: q, -1: -qi}        # D(δ): self-diagonal

        def D(delta: int) -> "mp.mpf":
            v = Dc.get(delta)
            if v is None:
                v = hq / (1 - q ** (-2 * delta)) if q != 1 else mp.mpf(1) / delta
                Dc[delta] = v
            return v

        Bc: dict[int, "mp.mpf"] = {}                      # b(δ): off-diagonal

        def Boff(delta: int) -> "mp.mpf":
            v = Bc.get(delta)
            if v is None:
                v = mp.sqrt(D(delta) * D(-delta) + 1)
                Bc[delta] = v
                Bc[-delta] = v
            return v

        def block_w1(lo, hi, m_in, m_out, alpha, beta):
            delta = _axial(lo, m_in, hi)
            if m_in == m_out:
                return alpha * D(delta) + beta
            return alpha * Boff(delta)

        def build_u2_w2(lo: tuple, hi: tuple, coeffs: list["mp.mpf"]):
            paths: list[tuple[tuple, tuple]] = []
            for box1 in _addable(lo):
                m1 = _add(lo, box1)
                if not _subset(m1, hi):
                    continue
                for box2 in _addable(m1):
                    m2 = _add(m1, box2)
                    if _subset(m2, hi):
                        paths.append((m1, m2))
            k = len(paths)
            idx_of = {p: idx for idx, p in enumerate(paths)}
            z = mp.mpf(0)
            S0 = [[z] * k for _ in range(k)]
            S1 = [[z] * k for _ in range(k)]
            for p_idx, (m1, m2) in enumerate(paths):
                d0 = _axial(lo, m1, m2)
                S0[p_idx][p_idx] = D(d0)
                for q_idx, (qm1, qm2) in enumerate(paths):
                    if q_idx != p_idx and qm2 == m2:
                        S0[p_idx][q_idx] = Boff(d0)
                d1 = _axial(m1, m2, hi)
                S1[p_idx][p_idx] = D(d1)
                for q_idx, (qm1, _qm2) in enumerate(paths):
                    if q_idx != p_idx and qm1 == m1:
                        S1[p_idx][q_idx] = Boff(d1)
            S01 = _matmul_small(S0, S1)
            S10 = _matmul_small(S1, S0)
            S010 = _matmul_small(S01, S0)
            v0, v1, v2, v3, v4, v5 = coeffs
            U2 = [[z] * k for _ in range(k)]
            for r in range(k):
                for c in range(k):
                    u_rc = (
                        (v0 if r == c else z)
                        + v1 * S0[r][c]
                        + v2 * S1[r][c]
                        + v3 * S01[r][c]
                        + v4 * S10[r][c]
                        + v5 * S010[r][c]
                    )
                    U2[r][c] = u_rc * u_rc
            return idx_of, paths, U2

        # state before g=0 (i=1): a_1 = (1,), b_0 = ∅
        amp = {((1,), ()): mp.mpf(1)}
        for kind, g, letters in schedule:
            new = defaultdict(mp.mpf)
            if kind == "w1":
                alpha, beta = _alpha_beta_letters(letters, hq)
                for (a_i, b_prev), A in amp.items():
                    lo = b_prev
                    if not _subset(lo, a_i):
                        continue
                    for box in _addable(a_i):
                        hi = _add(a_i, box)
                        for b_i in _middles(lo, hi):
                            f = block_w1(lo, hi, a_i, b_i, alpha, beta)
                            if f != 0:
                                new[(hi, b_i)] += A * f * f
            else:
                coeffs = _h3_coeffs(letters, g, hq)
                u2_cache: dict[tuple[tuple, tuple], tuple] = {}
                for (a_i, b_prev), A in amp.items():
                    lo = b_prev
                    if not _subset(lo, a_i):
                        continue
                    for box1 in _addable(a_i):
                        a_next1 = _add(a_i, box1)
                        for box2 in _addable(a_next1):
                            hi = _add(a_next1, box2)
                            key = (lo, hi)
                            blk = u2_cache.get(key)
                            if blk is None:
                                blk = build_u2_w2(lo, hi, coeffs)
                                u2_cache[key] = blk
                            idx_of, paths, U2 = blk
                            row_u2 = U2[idx_of[(a_i, a_next1)]]
                            for c_out, (_b_i, b_next1) in enumerate(paths):
                                w = row_u2[c_out]
                                if w != 0:
                                    new[(hi, b_next1)] += A * w
            amp = dict(new)

        out: dict[tuple, "mp.mpf"] = defaultdict(mp.mpf)
        for (a_n, _b_prev), A in amp.items():
            out[a_n] += A
        return dict(out)


def gram_norm_zn(
    Z: int,
    N: int,
    *,
    include_inter: bool,
    q=None,
    dps: int = 50,
    intra_order: str = "borromean",
):
    """`(G, per_lam, norms)` for isotope `(Z, N)` on the proton pin (default):
    aggregate `G = Σ_λ y_λ·‖ρ_λ(W)‖_F²`, per-λ contribution map `{λ:
    y_λ·‖ρ_λ(W)‖_F²}`, and `y`-independent norms `{λ: ‖ρ_λ(W)‖_F²}`."""
    with mp.workdps(max(mp.mp.dps, int(dps), 50)):
        n = 3 * (Z + N)
        qm = (_proton_q0(dps) if q is None
              else (q if isinstance(q, mp.mpf) else mp.mpf(str(q))))
        word = atom_braid_word_3A(
            Z, N, include_inter=include_inter, intra_order=intra_order, q=qm
        )
        y = y_lambda_at_q0_mpmath(n, qm)
        norms = gram_all_lambda(word, n, dps=dps, q=qm)
        per_lam = {lam: y[lam] * norms[lam] for lam in norms}
        G = mp.fsum(per_lam.values())
        return G, per_lam, norms


# ── dense float64 reference (the method being superseded) ──────────────────
def _dense_gram_per_lambda(word, n, *, q=None):
    """`{λ: ‖ρ_λ(W)‖_F²}` (float) via the dense seminormal einsum of
    `gram_norm_binding_probe` — the float64 method this transfer replaces.
    Used only for validation. Imports numpy/scipy lazily so the transfer path
    has no float64 dependency."""
    import numpy as np  # float64-ok: dense float64 reference comparator only
    import scipy.sparse as sps  # float64-ok: dense float64 reference comparator only
    from hecke.hecke_characters import build_seminormal_matrices, partitions_of
    qf = float(_proton_q0(50)) if q is None else float(q)  # float64-ok: dense float64 reference comparator
    word_f64 = [(float(c), float(d), int(g)) for c, d, g in word]  # float64-ok: dense float64 reference comparator
    out = {}
    for lam in partitions_of(n):
        res = build_seminormal_matrices(tuple(lam), q=qf)
        sigmas, dim = res[0], res[1]
        if dim == 0:
            continue
        is_sparse = sps.issparse(sigmas[0])
        eye = sps.identity(dim, format="csr") if is_sparse else np.eye(dim)
        fwd = np.eye(dim)
        for cf, df, g in word_f64:                        # ρ(W) = Π (c·σ_g + d·I)
            fwd = np.asarray(fwd @ (cf * sigmas[g] + df * eye))
        # ‖ρ(W)‖_F² = tr(ρ(W)·ρ(W)^♯) with ρ(W)^♯ = ρ(W)^T (symmetric letters)
        out[tuple(lam)] = float(np.einsum("ij,ji->", fwd, fwd.T))  # float64-ok: dense float64 reference comparator
    return out


# ── stochastic Hutchinson cross-check (independent estimator) ──────────────
HUTCH_ISOS = {"3He", "4He", "5He"}
HUTCH_EXACT_DIM = 3000   # n=15: blocks with d ≤ this computed exactly, rest sampled


def _hutchinson_gram_atom(Z, N, n, *, q0f, exact_dim, samples):
    """(G_hutch, stderr, wall_sec) — Hutchinson estimate of the SAME aggregate
    G_atom the transfer computes exactly, apples-to-apples on the proton pin.
    The probe is imported lazily so the transfer path stays float64-free unless
    the cross-check runs."""
    import gram_qtrace_hutchinson_probe as _hutch
    q0_mp = _proton_q0(50)
    y_mp = y_lambda_at_q0_mpmath(n, q0_mp)
    word = atom_braid_word_3A(Z, N, include_inter=True, q=q0_mp)
    t0 = time.time()
    G, se = _hutch.gram_qtrace(word, n, y_mp, q=q0f, exact_dim=exact_dim,
                               samples=samples, label=f"{Z}p{N}n")
    return G, se, time.time() - t0


def main() -> int:
    run_start = time.monotonic()  # duration baseline (full compute, not just serialize)
    ap = argparse.ArgumentParser()
    ap.add_argument("--max-dense", type=int, default=12,
                    help="max n to cross-check against the dense float64 einsum "
                         "(default 12 = ⁴He wall; set 9 to skip the ~min n=12 run)")
    ap.add_argument("--with-5he", action="store_true",
                    help="also compute + validate ⁵He (n=15); dense infeasible, "
                         "so validated stochastically vs the Hutchinson estimator")
    ap.add_argument("--hutchinson-samples", type=int, default=120,
                    help="Rademacher probes for the stochastic transfer-vs-"
                         "Hutchinson cross-check (default 120 → rel std err ≲1e-2)")
    ap.add_argument("--no-hutchinson", action="store_true",
                    help="skip the stochastic Hutchinson cross-check entirely")
    args = ap.parse_args()
    if (not args.no_hutchinson) and args.hutchinson_samples < 2:
        ap.error("--hutchinson-samples must be >= 2: a stochastic standard "
                 "error is undefined for < 2 samples, which would collapse the "
                 "z-score to 0 and pass the 3-sigma gate trivially (a false "
                 "validation). Use --no-hutchinson to skip the cross-check.")

    set_compute_dps()
    q0 = _proton_q0(50)
    qi0 = mp.mpf(1) / q0
    isotopes = list(ISOTOPES) + ([ISO_5HE] if args.with_5he else [])

    # α (= E₀, MeV) for the B_gram diagnostic, mirroring the dense probe.
    from mass_binding_dashboard import _constants, _ame_table
    _me, _q0f, alpha = _constants()
    ame = _ame_table()

    rows = []
    max_dense_rel = mp.mpf(0)
    dense_checked = []
    hutch_checks = []       # per-isotope transfer(exact) vs Hutchinson(stochastic)
    max_hutch_z = 0.0
    for name, Z, N in isotopes:
        n = 3 * (Z + N)
        t0 = time.time()
        print(f"  {name}: n={n} …", flush=True)
        Ga, pl_a, norms_atom = gram_norm_zn(Z, N, include_inter=True, q=q0)
        Gf, pl_f, _ = gram_norm_zn(Z, N, include_inter=False, q=q0)
        wall = time.time() - t0

        # transfer ≡ dense (float64 einsum), per-λ, y-independent norms
        # (isolates the transfer's block algebra from the y_λ weights)
        drow = None
        if n <= args.max_dense:
            wa = atom_braid_word_3A(Z, N, include_inter=True, q=q0)
            td = time.time()
            dref = _dense_gram_per_lambda(wa, n, q=q0)
            iso_rel = mp.mpf(0)
            worst = None
            for lam, dv in dref.items():
                tv = norms_atom.get(lam, mp.mpf(0))
                rel = abs(tv - mp.mpf(dv)) / (1 + abs(mp.mpf(dv)))
                if rel > iso_rel:
                    iso_rel = rel
                    worst = (lam, mp.nstr(tv, 16), dv)
            max_dense_rel = max(max_dense_rel, iso_rel)
            dense_checked.append(n)
            drow = {"n": n, "n_lambda": len(dref),
                    "max_rel_transfer_vs_dense": mp.nstr(iso_rel, 4),
                    "worst_lambda": list(worst[0]) if worst else None,
                    "dense_wall_sec": f"{time.time() - td:.2f}"}
            print(f"      dense n={n}: max_rel(transfer,dense)="
                  f"{mp.nstr(iso_rel, 4)}  ({time.time()-td:.1f}s)", flush=True)

        hrow = None
        if (not args.no_hutchinson) and name in HUTCH_ISOS:
            edim = 0 if n <= 12 else HUTCH_EXACT_DIM
            Gh, se, hwall = _hutchinson_gram_atom(
                Z, N, n, q0f=float(q0), exact_dim=edim,  # float64-ok: stochastic float64 Hutchinson comparator
                samples=args.hutchinson_samples)
            z = float(abs(float(Ga) - Gh) / se) if se > 0 else 0.0  # float64-ok: stochastic z-score summary
            max_hutch_z = max(max_hutch_z, z)
            relse = (se / abs(Gh)) if Gh != 0 else None
            hrow = {
                "n": n,
                "transfer_exact": mp.nstr(Ga, 16),
                "hutchinson": Gh, "hutchinson_stderr": se,
                "rel_stderr": relse,
                "deviation_sigma": z,
                "samples": args.hutchinson_samples,
                "exact_dim": edim,
                "mode": ("fully-stochastic" if edim == 0
                         else f"stochastic(d>{edim})"),
                "hutch_wall_sec": f"{hwall:.2f}",
            }
            hutch_checks.append(hrow)
            print(f"      hutch n={n}: transfer={mp.nstr(Ga, 10)} "
                  f"hutch={Gh:.6f} ± {se:.6f}  z={z:.2f}  "
                  f"relse={relse:.2e}  ({hwall:.1f}s)", flush=True)

        # bar-parity split of G at q₀ / q₀⁻¹ (q-parameterised word for both legs,
        # matching gram_norm_binding_probe --qbar internal consistency)
        Ga0, _, _ = gram_norm_zn(Z, N, include_inter=True, q=q0)
        Gai, _, _ = gram_norm_zn(Z, N, include_inter=True, q=qi0)
        Gf0, _, _ = gram_norm_zn(Z, N, include_inter=False, q=q0)
        Gfi, _, _ = gram_norm_zn(Z, N, include_inter=False, q=qi0)
        qbar = {
            "G_atom_even": Ga0 + Gai, "G_atom_odd": Ga0 - Gai,
            "G_free_even": Gf0 + Gfi, "G_free_odd": Gf0 - Gfi,
        }
        for k in list(qbar):
            qbar[k] = qbar[k] / 2

        B_gram = (mp.mpf("0.5") * alpha * mp.log(Gf / Ga)
                  if (Gf > 0 and Ga > 0) else None)
        bame = ame.get((Z, Z + N), (None,))[0]
        rows.append({
            "iso": name, "n": n,
            "G_atom": mp.nstr(Ga, 30), "G_free": mp.nstr(Gf, 30),
            "B_gram": (mp.nstr(B_gram, 12) if B_gram is not None else None),
            "B_AME": bame,
            "err_gram": (mp.nstr(bame / B_gram, 6)
                         if (bame is not None and B_gram) else None),
            "qbar": {k: mp.nstr(v, 30) for k, v in qbar.items()},
            "per_lambda_atom": [
                {"lam": list(lam), "c_lambda": mp.nstr(pl_a[lam], 24)}
                for lam in sorted(pl_a, key=lambda L: (-abs(pl_a[L]),))],
            "per_lambda_free": [
                {"lam": list(lam), "c_lambda": mp.nstr(pl_f[lam], 24)}
                for lam in sorted(pl_f, key=lambda L: (-abs(pl_f[L]),))],
            "dense_crosscheck": drow,
            "hutchinson_crosscheck": hrow,
            "wall_sec": round(wall, 3),
        })
        print(f"      G_atom={mp.nstr(Ga, 8)} G_free={mp.nstr(Gf, 8)} "
              f"B_gram={mp.nstr(B_gram, 6) if B_gram is not None else '—'} "
              f"({wall:.2f}s)", flush=True)

    # ── summary tables ──
    print("\n| iso | n | B_AME | B_gram | err_gram | G_atom | G_free |")
    print("|---|--:|--:|--:|--:|--:|--:|")
    for r in rows:
        print(f"| {r['iso']} | {r['n']} | "
              f"{r['B_AME'] if r['B_AME'] is not None else '—'} | "
              f"{r['B_gram'] or '—'} | {r['err_gram'] or '—'} | "
              f"{mp.nstr(mp.mpf(r['G_atom']), 8)} | "
              f"{mp.nstr(mp.mpf(r['G_free']), 8)} |")

    print("\n| iso | dense n | #λ | max_rel(transfer,dense) | dense wall |")
    print("|---|--:|--:|--:|--:|")
    for r in rows:
        d = r["dense_crosscheck"]
        if d:
            print(f"| {r['iso']} | {d['n']} | {d['n_lambda']} | "
                  f"{d['max_rel_transfer_vs_dense']} | {d['dense_wall_sec']}s |")

    if hutch_checks:
        print("\n| iso n | transfer (exact) | Hutchinson ± σ | dev (σ) | "
              "rel σ | samples | mode | wall |")
        print("|---|--:|--:|--:|--:|--:|---|--:|")
        for r in rows:
            h = r["hutchinson_crosscheck"]
            if h:
                print(f"| {r['iso']} n={h['n']} | "
                      f"{mp.nstr(mp.mpf(h['transfer_exact']), 10)} | "
                      f"{h['hutchinson']:.6f} ± {h['hutchinson_stderr']:.6f} | "
                      f"{h['deviation_sigma']:.2f} | {h['rel_stderr']:.2e} | "
                      f"{h['samples']} | {h['mode']} | {h['hutch_wall_sec']}s |")

    max_n = max(r["n"] for r in rows)

    # ── witness ──
    builder = WitnessBuilder("gram-transfer-quadratic", engine="mpmath",
                             start_time=run_start)
    builder.set_description(
        "EXACT d_λ-free doubled-Bratteli transfer for the quadratic Markov/"
        "Frobenius Gram norm G(W)=tr_M(W·W^♯)=Σ y_λ‖ρ_λ(W)‖_F² on the proton "
        "pin (supporting Borromean width-2 H_3 intra-nucleon blocks); drop-in "
        "exact replacement for the float64 dense gram_norm_binding_probe, "
        f"clearing the n=12 dense wall (this run: max_n_reached={max_n}; n=15 "
        "optional via --with-5he). Exploratory, no fit.")
    builder.add_parameter("q0_anchor", "proton")
    builder.add_parameter("q0_muon_note",
                          "muon pin on hold per 2026-11-28 owner ruling until rederivation")
    builder.add_parameter("q0", mp.nstr(q0, 50))
    builder.add_parameter("q0_inverse", mp.nstr(qi0, 50))
    builder.add_parameter("alpha_MeV", alpha)
    builder.add_parameter("dps", 50)
    builder.add_parameter("precision", "mpmath 50-dps (EXACT; no float64 on the "
                          "transfer path)")
    builder.add_parameter("isotopes", [r["iso"] for r in rows])
    builder.add_parameter("max_n_reached", max_n)
    builder.add_parameter(
        "sharp_involution",
        "word reversal; fixes q and each letter c·σ_g + d·1 (⇒ ρ(W^♯)=ρ(W)^T)")
    builder.add_parameter(
        "method",
        "block-monotone doubled fine-Bratteli transfer over pairs of edges "
        "(width-1 state=(a_{i+1}, b_i) on ≤2×2 skew blocks; width-2 H_3(q) "
        "blocks on ≤6×6 3-box skew blocks for interleaved Borromean nucleons); "
        "‖ρ_λ(W)‖_F²=Σ_{S,T} ρ_λ(W)_{ST}²")
    builder.add_data("rows", rows)
    builder.add_data("dense_validated_n", dense_checked)
    builder.add_data("hutchinson_crosschecks", hutch_checks)
    builder.add_parameter(
        "hutchinson_estimator",
        "probes/gram_qtrace_hutchinson_probe: tr(F·R)=E_z[(Fᵀz)·(Rz)], "
        "Rademacher z; float64 + stochastic. Same word, same ♯ (reversal), "
        "same y_λ as the transfer — only exact-vs-stochastic differs.")
    hutch_validated_n = sorted({h["n"] for h in hutch_checks})
    builder.add_data("hutchinson_validated_n", hutch_validated_n)

    builder.add_assertion(
        name="exact_transfer_matches_dense_gram",
        computed=float(max_dense_rel), expected=0.0, tolerance=mp.mpf("1e-8"),  # float64-ok: JSON assertion scalar vs float64 dense floor
        unit=f"max rel diff per-λ ‖ρ_λ(W)‖_F² transfer(50dps) vs dense einsum "
             f"(float64) over n∈{dense_checked}",
        source="doubled-Bratteli transfer ≡ dense ρ(W)·ρ(W)^T of "
               "gram_norm_binding_probe; agreement at the float64 floor of the "
               "dense reference (the transfer carries 50 dps).",
    )
    builder.add_assertion(
        name="n12_wall_cleared_by_transfer",
        computed=(1.0 if max_n >= 12 else 0.0), expected=1.0, tolerance=0.5,
        unit="transfer reached ⁴He n=12 (and beyond) without d_λ materialisation",
        source="Σ_λ d_λ²=(3A)! caps the dense probe at A≤3 (opt-in ⁴He); the "
               "transfer is edge-count bound, not d_λ bound.",
    )
    if hutch_checks:
        builder.add_assertion(
            name="transfer_matches_hutchinson_within_error",
            computed=max_hutch_z, expected=0.0, tolerance=3.0,
            unit=f"max |transfer(exact 50dps) − Hutchinson(float64 stochastic)| "
                 f"/ σ_hutch over n∈{hutch_validated_n} (units of Hutchinson "
                 f"standard errors; 3 = 3σ)",
            source="INDEPENDENT stochastic estimator "
                   "probes/gram_qtrace_hutchinson_probe on the SAME word/♯/y_λ. "
                   "Convention parity confirmed at n=9,12 (fully stochastic, "
                   "exact_dim=0) where the transfer is ALSO pinned to the exact "
                   "dense value; this is the ONLY validation at n=15 (⁵He), "
                   "where dense is infeasible. Not an exact match — agreement "
                   "within propagated sampling error.",
        )
    builder.set_audit_only(
        "docs/audits/2026-07-03-qbar-norm-repitch-assessment.md")
    out = builder.save()
    print(f"\nWitness: {out}")
    hutch_ok = (not hutch_checks) or (max_hutch_z <= 3.0)
    all_passed = (bool(max_dense_rel <= mp.mpf("1e-8")) and max_n >= 12
                  and hutch_ok)
    print(f"Max Hutchinson deviation: {max_hutch_z:.2f}σ  "
          f"(over n∈{hutch_validated_n})" if hutch_checks
          else "Hutchinson cross-check: skipped")
    print(f"All assertions pass: {all_passed}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
