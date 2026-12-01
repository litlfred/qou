"""F14k: particle catalogue by level (register: briefs/f14k_particle_catalogue_register.md).

TL_n cell modules W(n, k) (two-row shape (n−k, k)) on planar link states with k cups and no defect under a cup;
e_i acts diagrammatically with loop value δ = −A² − A⁻²; σ_i^{±1} = A^{±1} + A^{∓1} e_i (corpus Kauffman convention).
Exact arithmetic over ℚ at A = 2. For each block: G1 (do words reach rank d², i.e. generate End(block)), G2 (minimal
word length L* whose words span M_d; a greedy lexicographically-first shortest spanning set), and the particle words.
No float arithmetic anywhere (fractions.Fraction; sympy only for exact eigenvalues).

Run from the repository root:  python3 computations/probes/mtower/f14k_particle_catalogue_probe.py
"""
import itertools
from fractions import Fraction
from math import comb

import sympy as sp

A = Fraction(2)
DELTA = -A * A - 1 / (A * A)
NMAX = 6


def link_states(n, k):
    """Planar partial matchings of 0..n-1 with k arcs and no defect nested under an arc.
    State: tuple p with p[i] = partner index or -1 (defect)."""
    out = []

    def rec(pos, state, open_stack, arcs):
        if pos == n:
            if not open_stack and arcs == k:
                out.append(tuple(state))
            return
        # defect: allowed only if no open arc (defects not under arcs)
        if not open_stack:
            state.append(-1)
            rec(pos + 1, state, open_stack, arcs)
            state.pop()
        # open an arc
        if arcs + len(open_stack) < k:
            state.append(None)
            rec(pos + 1, state, open_stack + [pos], arcs)
            state.pop()
        # close the innermost open arc
        if open_stack:
            a = open_stack[-1]
            state.append(a)
            saved = state[a]
            state[a] = pos
            rec(pos + 1, state, open_stack[:-1], arcs + 1)
            state[a] = saved
            state.pop()
    rec(0, [], [], 0)
    return out


def e_action(state, i):
    """e_i on a link state: returns (coeff, new_state) or (0, None)."""
    s = list(state)
    a, b = s[i], s[i + 1]
    if a == i + 1:
        return DELTA, tuple(s)
    if a == -1 and b == -1:
        return Fraction(0), None
    if a != -1 and b != -1:
        s[a], s[b] = b, a
        s[i], s[i + 1] = i + 1, i
        return Fraction(1), tuple(s)
    if a != -1:          # i in arc with a, i+1 defect -> a becomes defect
        s[a] = -1
    else:                # i+1 in arc with b, i defect -> b becomes defect
        s[b] = -1
    s[i], s[i + 1] = i + 1, i
    return Fraction(1), tuple(s)


def mat_e(states, i):
    idx = {s: j for j, s in enumerate(states)}
    d = len(states)
    M = [[Fraction(0)] * d for _ in range(d)]
    for c, s in enumerate(states):
        coef, t = e_action(s, i)
        if t is not None:
            M[idx[t]][c] += coef
    return M


def mmul(X, Y):
    d = len(X)
    return [[sum(X[r][t] * Y[t][c] for t in range(d)) for c in range(d)] for r in range(d)]


def madd(X, Y, a, b):
    d = len(X)
    return [[a * X[r][c] + b * Y[r][c] for c in range(d)] for r in range(d)]


def ident(d):
    return [[Fraction(int(r == c)) for c in range(d)] for r in range(d)]


def key(M):
    return tuple(x for row in M for x in row)


class SpanTracker:
    """Incremental rank of a set of vectors over ℚ (reduced row echelon by pivot)."""

    def __init__(self):
        self.rows = {}  # pivot -> row (normalised)

    def add(self, v):
        v = list(v)
        for p, r in self.rows.items():
            if v[p] != 0:
                f = v[p]
                v = [x - f * y for x, y in zip(v, r)]
        piv = next((j for j, x in enumerate(v) if x != 0), None)
        if piv is None:
            return False
        f = v[piv]
        v = [x / f for x in v]
        for p in list(self.rows):
            r = self.rows[p]
            if r[piv] != 0:
                g = r[piv]
                self.rows[p] = [x - g * y for x, y in zip(r, v)]
        self.rows[piv] = v
        return True

    def rank(self):
        return len(self.rows)


def word_str(w):
    return "".join(f"σ{i}" + ("" if s > 0 else "⁻¹") for i, s in w) or "1"


def block_report(n, k, lines):
    states = link_states(n, k)
    d = len(states)
    assert d == comb(n, k) - (comb(n, k - 1) if k > 0 else 0), (n, k, d)
    E = [mat_e(states, i) for i in range(n - 1)]
    I = ident(d)
    gens = {}
    for i in range(n - 1):
        gens[(i, 1)] = madd(I, E[i], A, 1 / A)
        gens[(i, -1)] = madd(I, E[i], 1 / A, A)
    tracker = SpanTracker()
    tracker.add(key(I))
    spanning = [()]
    frontier = {(): I}
    seen = {key(I)}
    L = 0
    while tracker.rank() < d * d and L < 8:
        L += 1
        new_frontier = {}
        for w, M in sorted(frontier.items(), key=lambda kv: (len(kv[0]), kv[0])):
            for g in sorted(gens):
                if w and w[-1][0] == g[0] and w[-1][1] == -g[1]:
                    continue  # skip free cancellation
                W = w + (g,)
                X = mmul(M, gens[g])
                kx = key(X)
                if kx in seen:
                    continue
                seen.add(kx)
                new_frontier[W] = X
                if tracker.add(kx):
                    spanning.append(W)
        frontier = new_frontier
    full = tracker.rank() == d * d
    lines.append(f"  n={n} block ({n - k},{k}) size {d}: span of words reaches rank {tracker.rank()}/{d * d} "
                 f"at length L* = {L} ({'generates End(block)' if full else 'NOT full'}); distinct images ≤ L*: "
                 f"{len(seen)}; greedy shortest spanning set ({len(spanning)} words): "
                 + ", ".join(word_str(w) for w in spanning[: min(len(spanning), 12)])
                 + (" …" if len(spanning) > 12 else ""))
    return states, gens, E, d, L, full


def sym(M):
    return sp.Matrix([[sp.Rational(x.numerator, x.denominator) for x in row] for row in M])


def main():
    lines = [f"A = {A}, δ = −A² − A⁻² = {DELTA}; σ_i^±1 = A^±1 + A^∓1 e_i (corpus Kauffman convention)"]
    lines.append("\n== Blocks, sizes, Catalan check ==")
    cat = {}
    for n in range(1, NMAX + 1):
        sizes = [(k, comb(n, k) - (comb(n, k - 1) if k > 0 else 0)) for k in range(n // 2 + 1)]
        s2 = sum(d * d for _, d in sizes)
        cat[n] = comb(2 * n, n) // (n + 1)
        lines.append(f"  n={n}: blocks " + ", ".join(f"({n - k},{k})×{d}" for k, d in sizes)
                     + f"; Σ size² = {s2}; Catalan({n}) = {cat[n]}  {'OK' if s2 == cat[n] else 'MISMATCH'}")
    lines.append("\n== G1/G2: words spanning each block (ALL words — the corpus confinement filter is non-discriminating) ==")
    blocks = {}
    for n in range(2, NMAX + 1):
        for k in range(n // 2 + 1):
            blocks[(n, k)] = block_report(n, k, lines)
    lines.append("  (n = 1: TL_1 = ℂ, the single block (1) of size 1; no generators.)")

    lines.append("\n== Particle words (the lead's list) ==")
    # meson: Hopf σ0^{±2} at n = 2
    for k in (0, 1):
        _, gens, _, d, _, _ = blocks[(2, k)]
        for s in (1, -1):
            M = mmul(gens[(0, s)], gens[(0, s)])
            lines.append(f"  meson σ0^{2 * s:+d} on n=2 block ({2 - k},{k}): scalar {M[0][0]}")
    # electron σ0σ1σ0 at n = 3
    for k in (0, 1):
        _, gens, _, d, _, _ = blocks[(3, k)]
        M = mmul(mmul(gens[(0, 1)], gens[(1, 1)]), gens[(0, 1)])
        ev = sym(M).eigenvals()
        lines.append(f"  electron σ0σ1σ0 on n=3 block ({3 - k},{k}) (size {d}): eigenvalues {dict(ev)}")
    # photon span {1, σ0, σ1, σ0σ1⁻¹} at n = 3
    for k in (0, 1):
        _, gens, _, d, _, _ = blocks[(3, k)]
        t = SpanTracker()
        for M in (ident(d), gens[(0, 1)], gens[(1, 1)], mmul(gens[(0, 1)], gens[(1, -1)])):
            t.add(key(M))
        lines.append(f"  photon span {{1, σ0, σ1, σ0σ1⁻¹}} on n=3 block ({3 - k},{k}): rank {t.rank()} of {d * d}")
    # gluon: Jucys-Murphy on (3,1) at n = 4
    _, gens, _, d, _, _ = blocks[(4, 1)]
    s = {i: gens[(i, 1)] for i in range(3)}
    L2 = mmul(s[0], s[0])
    L3 = mmul(mmul(s[1], L2), s[1])
    L4 = mmul(mmul(s[2], L3), s[2])
    JM = [sym(L2), sym(L3), sym(L4)]
    comm = all((X * Y - Y * X) == sp.zeros(d) for X in JM for Y in JM)
    lines.append(f"  gluon block (3,1), n=4, size {d}: JM elements L2=σ0², L3=σ1L2σ1, L4=σ2L3σ2 commute: {comm}")
    for nm, X in zip(("L2", "L3", "L4"), JM):
        lines.append(f"    {nm} eigenvalues {dict(X.eigenvals())}")
    # joint eigenbasis: generic combination
    C = JM[0] + 3 * JM[1] + 7 * JM[2]
    evs = C.eigenvects()
    simple = all(m == 1 for _, m, _ in evs)
    lines.append(f"    joint (Gelfand–Tsetlin) spectrum simple: {simple} -> eigenbasis of {d} vectors; End(block) = M_{d}: "
                 f"diagonal (Cartan) traceless part dim {d - 1}, off-diagonal (root) part dim {d * d - d}; "
                 f"traceless total {d * d - 1} = octet" if d == 3 else "")

    lines.append("\n== Catalogue (level, block, size, shortest spanning length, known particle) ==")
    assign = {(2, 0): "meson σ0^±2 (scalar here)", (2, 1): "meson σ0^±2 (scalar here)",
              (3, 0): "electron σ0σ1σ0 / photon span (scalar here)",
              (3, 1): "electron σ0σ1σ0; photon span {1,σ0,σ1,σ0σ1⁻¹}",
              (4, 1): "gluon octet (JM eigenbasis, su(3) traceless part)"}
    for (n, k), (_, _, _, d, L, full) in sorted(blocks.items()):
        lines.append(f"  n={n} ({n - k},{k}) size {d}: L* = {L}{'' if full else ' (not full)'}; "
                     f"{assign.get((n, k), 'unassigned')}")
    lines.append("  Confinement filter: NOT applied (corpus predicate feasible for every word; see register).")
    print("\n".join(lines))


if __name__ == "__main__":
    main()
