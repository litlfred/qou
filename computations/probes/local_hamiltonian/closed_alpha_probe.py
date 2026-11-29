"""Closed alpha wirings vs the chain: does closing the bonds of 4He single it out?

Bean `qou-n93b`, owner card "D: B, then C" (2026-11-29). A side probe, not a model change: the
production atom word is unchanged.

The production word is a chain: block k is bonded only to block k+1 by one interface letter
c s + d at generator 3k+2. On a chain, every trace is a product over pieces (Lean
`QOU.Brings.ChainTrace.chain_trace_prod`, `chain_paired_prod`), so binding cannot single out
4He. Here a bond between non-adjacent blocks j < k is the same letter conjugated onto strands
(3j+2, 3k) by the band word R = s_{3k-1} ... s_{3j+3}:  R (c s_{3j+2} + d) R^{-1}, with
s^{-1} = s - h. Its trace equals the plain letter's, so a single closing bond changes nothing on
its own; only its interplay with the rest of the word can.

Wirings: chain (production), ring (adds the bond last-first), complete graph (every pair).
Bond letters follow the production rule by type: pp d = 0, pn d = d_pn, nn d = -h, c = 1.
Closing bonds are appended after the chain. The order of appended bonds is a choice.

Traces are computed as sum over two-row shapes (n-k, k) of w_k chi_k, with chi_k from the
seminormal representation and w_k = [n-2k+1]_t / delta^n, delta^2 = 1/tau(P_-). This is the
Temperley-Lieb factorization of the Markov trace at z = q^3/(q^2+1); the script checks it
against the exact Ocneanu trace of exact_atom_trace.py on n = 3..6 before using it, and checks
the chain against the factorized evaluator at n = 12. Floats (numpy float64): a screening
probe, not a precision result.

Run from the repository root:
    python3 computations/probes/local_hamiltonian/closed_alpha_probe.py
"""
import itertools
import sys
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import exact_atom_trace as E  # noqa: E402  (sets precision, q, h, z)
import mass_at_3A_proper as M  # noqa: E402

q = float(E.q); h = float(E.h); z = float(E.z)
tauPm = (q - z) / (q + 1 / q)
delta = 1 / np.sqrt(tauPm)


def qint(m):
    a, b = 0.0, 1.0  # [0], [1]
    if m == 0:
        return 0.0
    for _ in range(m - 1):
        a, b = b, delta * b - a
    return b


def tableaux(n, k):
    """Standard tableaux of shape (n-k, k) as tuples row_of[i]."""
    out = []
    for second in itertools.combinations(range(n), k):
        s = set(second); r0 = r1 = 0; ok = True
        for i in range(n):
            if i in s:
                r1 += 1
                if r1 > r0:
                    ok = False; break
            else:
                r0 += 1
        if ok:
            out.append(tuple(1 if i in s else 0 for i in range(n)))
    return out


def contents(T):
    cnt = [0, 0]; c = []
    for r in T:
        c.append(cnt[r] - r); cnt[r] += 1
    return c


def a_of(d):
    return h / (1 - q ** (-2 * d))


def gen_matrices(n, k):
    Ts = tableaux(n, k); idx = {T: i for i, T in enumerate(Ts)}; D = len(Ts)
    mats = []
    for i in range(n - 1):
        S = np.zeros((D, D))
        for T in Ts:
            c = contents(T); j = idx[T]
            if T[i] == T[i + 1]:
                S[j, j] = q            # same row
            else:
                d = c[i + 1] - c[i]
                if abs(d) == 1 and False:
                    pass
                Tp = list(T); Tp[i], Tp[i + 1] = Tp[i + 1], Tp[i]; Tp = tuple(Tp)
                if Tp in idx:
                    S[j, j] = a_of(d)
                    jp = idx[Tp]
                    # pair (T, T'): T' gets 1, T gets 1 + a(d) a(-d), ordered by row of i
                    S[jp, j] = 1.0 if T[i] == 0 else 1 + a_of(d) * a_of(-d)
                else:
                    S[j, j] = -1 / q   # same column (axial distance 1, T' not standard)
        mats.append(S)
    return mats


_cache = {}


def reps(n):
    if n not in _cache:
        _cache[n] = [(k, gen_matrices(n, k)) for k in range(n // 2 + 1)]
    return _cache[n]


def trace(word, n):
    tot = 0.0
    for k, S in reps(n):
        D = S[0].shape[0]; X = np.eye(D)
        for c, d, g in word:
            X = X @ (c * S[g] + d * np.eye(D))
        tot += qint(n - 2 * k + 1) / delta ** n * np.trace(X)
    return tot


def check_reps():
    worst = 0.0
    for n in (3, 4, 5, 6):
        for k, S in reps(n):
            I = np.eye(S[0].shape[0])
            for i in range(n - 1):
                worst = max(worst, abs(S[i] @ S[i] - h * S[i] - I).max())
                if i + 1 < n - 1:
                    worst = max(worst, abs(S[i] @ S[i + 1] @ S[i] - S[i + 1] @ S[i] @ S[i + 1]).max())
                for j in range(i + 2, n - 1):
                    worst = max(worst, abs(S[i] @ S[j] - S[j] @ S[i]).max())
    rng = np.random.default_rng(3); werr = 0.0
    for n in (3, 4, 5, 6):
        for _ in range(4):
            w = [(rng.random(), rng.random() - .5, int(rng.integers(n - 1))) for _ in range(9)]
            ex = float(E.tr_word([(E.mp.mpf(c), E.mp.mpf(d), g) for c, d, g in w], n))
            werr = max(werr, abs(trace(w, n) - ex))
    return worst, werr


D_PN = None


def bond_letter(t1, t2):
    if t1 == t2 == "p":
        return 1.0, 0.0
    if t1 == t2 == "n":
        return 1.0, -h
    return 1.0, D_PN


def band(j, k, c, d):
    """R (c s_{3j+2} + d) R^{-1}, R = s_{3k-1} ... s_{3j+3}, as a letter list."""
    R = [(1.0, 0.0, g) for g in range(3 * k - 1, 3 * j + 2, -1)]
    Rinv = [(1.0, -h, g) for g in range(3 * j + 3, 3 * k)]
    return R + [(c, d, 3 * j + 2)] + Rinv


def word(Z, N, wiring):
    base = [(float(c), float(d), g) for c, d, g in M.atom_braid_word_3A(Z, N, q=E.q)]
    free = [(float(c), float(d), g) for c, d, g in M.atom_braid_word_3A(Z, N, q=E.q,
                                                                         include_inter=False)]
    A = Z + N; types = ["p"] * Z + ["n"] * N   # production order: protons first
    extra = []
    pairs = []
    if wiring == "ring" and A >= 3:
        pairs = [(0, A - 1)]
    if wiring == "complete":
        pairs = [(j, k) for j in range(A) for k in range(j + 2, A)]
    for j, k in pairs:
        extra += band(j, k, *bond_letter(types[j], types[k]))
    return base + extra, free, len(pairs)


def main():
    global D_PN
    w = M.atom_braid_word_3A(1, 1, q=E.q)
    D_PN = float([d for c, d, g in w if g == 2][0])
    rel, terr = check_reps()
    print(f"delta = {delta:.12f}; Hecke relations in the 2-row reps: {rel:.1e}; "
          f"2-row trace vs exact Ocneanu, n=3..6: {terr:.1e}")
    ch = [(float(c), float(d), g) for c, d, g in M.atom_braid_word_3A(2, 2, q=E.q)]
    ex_tr, ex_trp, _ = E.trace_factored(M.atom_braid_word_3A(2, 2, q=E.q))
    print(f"4He chain, 2-row vs factorized: tr {abs(trace(ch, 12) - float(ex_tr)):.1e}, "
          f"tr x^dag x {abs(trace(ch[::-1] + ch, 12) - float(ex_trp)):.1e}")
    print()
    print(" nucleus  wiring    extra bonds  ln|tr x| atom-free /A   ln tr(x^dag x) atom-free /A")
    for name, Z, N in [("2H", 1, 1), ("3H", 1, 2), ("3He", 2, 1), ("4He", 2, 2)]:
        for wiring in ("chain", "ring", "complete"):
            x, f, nb = word(Z, N, wiring)
            if wiring != "chain" and nb == 0:
                continue
            n = 3 * (Z + N); A = Z + N
            ta, tf = trace(x, n), trace(f, n)
            pa, pf = trace(x[::-1] + x, n), trace(f[::-1] + f, n)
            print(f"  {name:>4}   {wiring:>8}   {nb:>5}        {np.log(abs(ta) / abs(tf)) / A:+.6f}"
                  f"                {np.log(pa / pf) / A:+.6f}")
    print()
    print("placement of the closing bonds (complete graph), ln tr(x^dag x) atom-free /A:")
    for name, Z, N in [("3H", 1, 2), ("3He", 2, 1), ("4He", 2, 2)]:
        x, f, _ = word(Z, N, "complete"); n = 3 * (Z + N); A = Z + N
        nbase = len(M.atom_braid_word_3A(Z, N, q=E.q))
        y = x[nbase:] + x[:nbase]
        pf = trace(f[::-1] + f, n)
        print(f"  {name:>4}   closing first {np.log(trace(y[::-1] + y, n) / pf) / A:+.6f}"
              f"   closing last {np.log(trace(x[::-1] + x, n) / pf) / A:+.6f}")


if __name__ == "__main__":
    main()
