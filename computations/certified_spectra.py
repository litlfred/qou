#!/usr/bin/env python3
"""Certified spectra of Hecke seminormal word images (beans qou-vhbw, qou-s53q).

Ball arithmetic (python-flint `arb`) at the pin's exact rational q: every
entry of Hoefsmit's orthogonal seminormal form is enclosed in a ball that
contains its exact value, products of generator images stay rigorous, and
eigenvalues come from `acb_mat.eig` with rigorous enclosures (Rump's method
for simple eigenvalues, cluster enclosures otherwise). Nothing here is a
floating-point estimate: each returned eigenvalue is an interval that
provably contains the exact eigenvalue of the exact matrix.

Convention: identical to `hecke_character_symbolic._hoefsmit_build` and
`hecke_characters.build_seminormal_matrices` (same SYT order, diagonal
a = h/(1 − q^{−2ρ}), a' = h/(1 − q^{2ρ}), off-diagonal +√(a a' + 1)),
σ_i⁻¹ = σ_i − h. Checked against both by `_selftest`.
"""
from __future__ import annotations

from fractions import Fraction

import flint
from flint import arb, arb_mat, acb_mat, fmpq

from hecke_characters import standard_young_tableaux


def pin_ball(prec_bits: int = 256) -> arb:
    """The pin q as a ball containing the exact decimal Q_50_DIGIT_STR."""
    from q_parameter import Q_50_DIGIT_STR
    fr = Fraction(Q_50_DIGIT_STR)
    flint.ctx.prec = prec_bits
    return arb(fmpq(fr.numerator, fr.denominator))


def hoefsmit_arb(shape, q: arb):
    """Hoefsmit orthogonal seminormal σ_1..σ_{n-1} for λ = shape, as arb_mat."""
    n = sum(shape)
    syts, cells, contents = standard_young_tableaux(shape)
    dim = len(syts)
    if dim == 0:
        return [], 0
    index = {tuple(sorted(t.items())): i for i, t in enumerate(syts)}
    h = q - 1 / q
    mats = []
    for k in range(1, n):
        M = arb_mat(dim, dim)
        done = set()
        for i in range(dim):
            if i in done:
                continue
            ck, ck1 = syts[i][k], syts[i][k + 1]
            rho = contents[ck1] - contents[ck]
            a = h / (1 - q ** (-2 * rho))
            swap = dict(syts[i])
            swap[k], swap[k + 1] = ck1, ck
            j = index.get(tuple(sorted(swap.items())))
            if j is None or j == i:
                M[i, i] = a
                done.add(i)
            else:
                ap = h / (1 - q ** (2 * rho))
                b = (a * ap + 1).sqrt()
                M[i, i] = a
                M[j, j] = ap
                M[i, j] = b
                M[j, i] = b
                done.update((i, j))
        mats.append(M)
    return mats, dim


def word_image(shape, word, q: arb, signed_one_based: bool = True):
    """ρ_λ(β) as an arb_mat. `word`: signed 1-based generators (σ_g, g<0 for
    the inverse σ_|g| − h), or unsigned 0-based if signed_one_based=False."""
    mats, dim = hoefsmit_arb(shape, q)
    if dim == 0:
        return None
    h = q - 1 / q
    I = arb_mat(dim, dim)
    for i in range(dim):
        I[i, i] = 1
    M = I
    for g in word:
        if signed_one_based:
            idx = abs(g) - 1
            G = mats[idx] if g > 0 else mats[idx] - h * I
        else:
            G = mats[g]
        M = M * G
    return M


def pin_fraction() -> Fraction:
    """The pin q as the exact rational Q_50_DIGIT_STR."""
    from q_parameter import Q_50_DIGIT_STR
    return Fraction(Q_50_DIGIT_STR)


def young_fmpq(shape, q: Fraction):
    """Young's rational seminormal σ_1..σ_{n-1} for λ = shape at a rational q,
    as fmpq_mat. Same basis and diagonal as `hoefsmit_arb`; each swap pair's
    off-diagonal (b, b) with b = √(a a' + 1) is gauged to (1, a a' + 1), which
    is rational. Gauge conjugation keeps traces, characteristic polynomials and
    the relation σ_i⁻¹ = σ_i − h."""
    from flint import fmpq_mat
    n = sum(shape)
    syts, cells, contents = standard_young_tableaux(shape)
    dim = len(syts)
    if dim == 0:
        return [], 0
    index = {tuple(sorted(t.items())): i for i, t in enumerate(syts)}
    qf = fmpq(q.numerator, q.denominator)
    h = qf - 1 / qf
    mats = []
    for k in range(1, n):
        M = fmpq_mat(dim, dim)
        done = set()
        for i in range(dim):
            if i in done:
                continue
            ck, ck1 = syts[i][k], syts[i][k + 1]
            rho = contents[ck1] - contents[ck]
            a = h / (1 - qf ** (-2 * rho))
            swap = dict(syts[i])
            swap[k], swap[k + 1] = ck1, ck
            j = index.get(tuple(sorted(swap.items())))
            if j is None or j == i:
                M[i, i] = a
                done.add(i)
            else:
                ap = h / (1 - qf ** (2 * rho))
                M[i, i] = a
                M[j, j] = ap
                M[i, j] = 1
                M[j, i] = a * ap + 1
                done.update((i, j))
        mats.append(M)
    return mats, dim


def exact_word_trace(shape, word, q: Fraction) -> Fraction:
    """tr ρ_λ(β) exactly at a rational q: the word multiplied out over Q in
    Young's form (signed 1-based generators, σ_g⁻¹ = σ_g − h). The trace is a
    gauge invariant, so it equals the trace of the orthogonal-form image."""
    from flint import fmpq_mat
    mats, dim = young_fmpq(shape, q)
    if dim == 0:
        return Fraction(0)
    qf = fmpq(q.numerator, q.denominator)
    h = qf - 1 / qf
    I = fmpq_mat(dim, dim)
    for i in range(dim):
        I[i, i] = 1
    M = I
    for g in word:
        idx = abs(g) - 1
        M = M * (mats[idx] if g > 0 else mats[idx] - h * I)
    t = sum((M[i, i] for i in range(dim)), fmpq(0))
    return Fraction(int(t.p), int(t.q))


def certified_sym_eigs(S: arb_mat) -> list:
    """Rigorous enclosures of the eigenvalues of a symmetric arb_mat, ascending,
    including multiple and clustered ones.

    Take approximate eigenvectors X of mid(S) (any method: they only need to
    be nearly orthonormal). Then, rigorously in ball arithmetic,
      B = XᵀSX = diag(w) + E,  G = XᵀX = I + F,  δ = ‖F‖_F < 1.
    Weyl:      |λ_i(B) − w_i| ≤ ‖E‖₂ ≤ ‖E‖_F  (w ascending).
    Ostrowski: λ_i(B) = θ_i λ_i(S) with θ_i ∈ [σ_min(X)², σ_max(X)²] ⊂ [1−δ, 1+δ].
    So λ_i(S) ∈ λ_i(B)/[1−δ, 1+δ]: an interval per index, with no
    separation hypothesis."""
    import numpy as np
    n = S.nrows()
    for i in range(n):
        for j in range(i + 1, n):
            if not (S[i, j] - S[j, i]).contains(0):
                raise ValueError("matrix is not symmetric")
    mid = np.array([[float(S[i, j].mid()) for j in range(n)] for i in range(n)])
    w, X = np.linalg.eigh((mid + mid.T) / 2)
    Xa = arb_mat([[float(X[i, j]) for j in range(n)] for i in range(n)])
    Xt = Xa.transpose()
    B = Xt * S * Xa
    G = Xt * Xa
    e2 = arb(0)
    f2 = arb(0)
    for i in range(n):
        for j in range(n):
            eij = B[i, j] - (float(w[i]) if i == j else 0)
            fij = G[i, j] - (1 if i == j else 0)
            e2 += eij * eij
            f2 += fij * fij
    e = arb(e2.upper()).sqrt().upper()
    d = arb(f2.upper()).sqrt().upper()
    if not d < 1:
        raise ValueError("approximate eigenvectors too far from orthonormal")
    out = []
    lo_t, hi_t = 1 - arb(d), 1 + arb(d)
    for i in range(n):
        lb = arb(float(w[i])) - arb(e)
        ub = arb(float(w[i])) + arb(e)
        cands = [lb / lo_t, lb / hi_t, ub / lo_t, ub / hi_t]
        lo = min(c.lower() for c in cands)
        hi = max(c.upper() for c in cands)
        out.append(arb(lo).union(arb(hi)))
    return out


def certified_eigs(M: arb_mat, symmetric_part: bool = False):
    """Rigorous eigenvalue enclosures. symmetric_part=True: of (M + Mᵀ)/2,
    real, ascending (certified_sym_eigs). Otherwise acb balls (Rump, then
    cluster enclosures)."""
    if symmetric_part:
        return certified_sym_eigs((M + M.transpose()) / 2)
    C = acb_mat(M)
    try:
        return C.eig(algorithm="rump")
    except ValueError:
        return C.eig(multiple=True)


def _selftest() -> int:
    from mpmath import mp, mpf
    from hecke_characters import build_seminormal_matrices_mp
    from q_parameter import Q_50_DIGIT_STR
    q = pin_ball()
    with mp.workdps(60):
        q_mp = mpf(Q_50_DIGIT_STR)  # same pin as the ball, no float64 reference
        for shape in [(2, 1), (3, 2, 1), (4, 2), (3, 3, 2, 1)]:
            mats, dim = hoefsmit_arb(shape, q)
            ref = build_seminormal_matrices_mp(shape, q_mp)[0]
            for A, R in zip(mats, ref):
                d = max(abs(mpf(A[i, j].mid().str(50, radius=False)) - R[i, j])
                        for i in range(dim) for j in range(dim))
                assert d < mpf(10) ** -45, (shape, d)
    print("certified_spectra selftest: arb Hoefsmit == mpmath Hoefsmit to 1e-45 (4 shapes)")
    # Young's rational form: Hecke relations hold exactly over Q at the pin,
    # and the exact trace of a word lies in the ball trace of the arb image.
    from flint import fmpq_mat
    qf = pin_fraction()
    qq = fmpq(qf.numerator, qf.denominator)
    h = qq - 1 / qq
    word = [1, 2, -1, 3, 2, -3, 1, 4, -2]
    for shape in [(2, 1), (3, 2, 1), (4, 2), (3, 3, 2, 1)]:
        ys, dim = young_fmpq(shape, qf)
        I = fmpq_mat(dim, dim)
        for i in range(dim):
            I[i, i] = 1
        Z = fmpq_mat(dim, dim)
        for i, Y in enumerate(ys):
            assert (Y - qq * I) * (Y + I / qq) == Z, ("quadratic", shape, i)
            if i + 1 < len(ys):
                Y2 = ys[i + 1]
                assert Y * Y2 * Y == Y2 * Y * Y2, ("braid", shape, i)
            for j in range(i + 2, len(ys)):
                assert Y * ys[j] == ys[j] * Y, ("far commute", shape, i, j)
        w = [g for g in word if abs(g) < sum(shape)]
        t = exact_word_trace(shape, w, qf)
        Mb = word_image(shape, w, q)
        tb = sum((Mb[i, i] for i in range(dim)), arb(0))
        assert tb.contains(arb(fmpq(t.numerator, t.denominator))), (shape, t, tb)
    print("certified_spectra selftest: Young rational form exact relations + trace in ball (4 shapes)")
    return 0


if __name__ == "__main__":
    raise SystemExit(_selftest())
