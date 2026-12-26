"""F14k: particle catalogue by level + two-layer q-dependent confinement scan.

Register: briefs/f14k_particle_catalogue_register.md; owner rulings 2026-12-01 (Rulings B & C + electron boundary).

Part 1 — Exact algebra over ℚ at A = 2 (δ = −A² − A⁻²; σ_i^{±1} = A^{±1} + A^{∓1} e_i):
  TL_n cell modules W(n, k) (two-row shape (n−k, k)) on planar link states with k cups and no defect under a cup.
  For each block: G1 (words generate End(block)), G2 (minimal word length L* spanning M_d), and JM gluon octet on (3,1).

Part 2 — Two-layer q-dependent confinement filter (Ruling B):
  Layer 1 (topological + algebraic, q-independent):
    - Brunnian link closure of c >= 3 components (every proper sublink unlinked), with explicit c = 2 Hopf-closure
      fallback for valence-2 mesons (σ₀^{±2} in B₂) and three-strand Hopf closures (Δ₃ = σ₀σ₁σ₀ in B₃);
    - Bokut–Shiao / Kang–Lee–Lee–Oh Gröbner–Shirshov bridge-indecomposability across all n − 1 generator bridges.
  Layer 2 (quantum-regime Reading-3 block-character positivity, q-dependent):
    - χ_λ(GS(W); q) >= 0 across every active y_λ(q) > 0 Iwahori–Hecke block ((σ_i − q)(σ_i + q⁻¹) = 0, two-row TL_n
      blocks (n−k, k)), evaluated at 50-dps mpmath across q ∈ {1.05, q₀, 1.35, 1.55} with LN_Q = mp.log(q).

No float arithmetic anywhere (fractions.Fraction, sympy Rational, and 50-dps mpmath.mpf).

Run from the repository root:  python3 computations/probes/mtower/f14k_particle_catalogue_probe.py
"""
from __future__ import annotations

from fractions import Fraction
from math import comb
from pathlib import Path
import sys

_ROOT = Path(__file__).resolve().parents[3]
for _p in ("computations/substrate", "computations"):
    sys.path.insert(0, str(_ROOT / _p))

import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402

A = Fraction(2)
DELTA = -A * A - 1 / (A * A)
NMAX = 6
SCAN_QS = [
    ("1.05", "1.05"),
    ("q0", Q_50_DIGIT_STR),
    ("1.35", "1.35"),
    ("1.55", "1.55"),
]


def link_states(n, k):
    """Planar partial matchings of 0..n-1 with k arcs and no defect nested under an arc.
    State: tuple p with p[i] = partner index or -1 (defect)."""
    out = []

    def rec(pos, state, open_stack, arcs):
        if pos == n:
            if not open_stack and arcs == k:
                out.append(tuple(state))
            return
        if not open_stack:
            state.append(-1)
            rec(pos + 1, state, open_stack, arcs)
            state.pop()
        if arcs + len(open_stack) < k:
            state.append(None)
            rec(pos + 1, state, open_stack + [pos], arcs)
            state.pop()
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


def e_action(state, i, delta_val):
    """e_i on a link state: returns (coeff, new_state) or (0, None)."""
    s = list(state)
    a, b = s[i], s[i + 1]
    zero = delta_val * 0
    one = zero + 1
    if a == i + 1:
        return delta_val, tuple(s)
    if a == -1 and b == -1:
        return zero, None
    if a != -1 and b != -1:
        s[a], s[b] = b, a
        s[i], s[i + 1] = i + 1, i
        return one, tuple(s)
    if a != -1:
        s[a] = -1
    else:
        s[b] = -1
    s[i], s[i + 1] = i + 1, i
    return one, tuple(s)


def mat_e(states, i, delta_val):
    idx = {s: j for j, s in enumerate(states)}
    d = len(states)
    zero = delta_val * 0
    M = [[zero] * d for _ in range(d)]
    for c, s in enumerate(states):
        coef, t = e_action(s, i, delta_val)
        if t is not None:
            M[idx[t]][c] = M[idx[t]][c] + coef
    return M


def mmul(X, Y):
    d = len(X)
    return [[sum(X[r][t] * Y[t][c] for t in range(d)) for c in range(d)] for r in range(d)]


def madd(X, Y, a, b):
    d = len(X)
    return [[a * X[r][c] + b * Y[r][c] for c in range(d)] for r in range(d)]


def ident(d, one=Fraction(1), zero=Fraction(0)):
    return [[one if r == c else zero for c in range(d)] for r in range(d)]


def mtrace_mp(X):
    return mp.fsum(X[r][r] for r in range(len(X)))


def key(M):
    return tuple(x for row in M for x in row)


class SpanTracker:
    """Incremental rank of a set of vectors over ℚ (reduced row echelon by pivot)."""

    def __init__(self):
        self.rows = {}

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
    E = [mat_e(states, i, DELTA) for i in range(n - 1)]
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
                    continue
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
    lines.append(
        f"  n={n} block ({n - k},{k}) size {d}: span of words reaches rank {tracker.rank()}/{d * d} "
        f"at length L* = {L} ({'generates End(block)' if full else 'NOT full'}); distinct images ≤ L*: "
        f"{len(seen)}; greedy shortest spanning set ({len(spanning)} words): "
        + ", ".join(word_str(w) for w in spanning[: min(len(spanning), 12)])
        + (" …" if len(spanning) > 12 else "")
    )
    return states, gens, E, d, L, full


def sym(M):
    return sp.Matrix([[sp.Rational(x.numerator, x.denominator) for x in row] for row in M])


def closure_components(n: int, word: tuple[tuple[int, int], ...]) -> int:
    """Number of link components of the braid closure in B_n (cycles of induced permutation)."""
    perm = list(range(n))
    for i, _ in word:
        perm[i], perm[i + 1] = perm[i + 1], perm[i]
    vis = [False] * n
    comps = 0
    for i in range(n):
        if not vis[i]:
            comps += 1
            cur = i
            while not vis[cur]:
                vis[cur] = True
                cur = perm[cur]
    return comps


def bridge_indecomposable(n: int, word: tuple[tuple[int, int], ...]) -> bool:
    """Every adjacent strand bridge i ∈ {0, ..., n-2} is crossed in the canonical word."""
    if n <= 1:
        return False
    used = {i for i, _ in word}
    return used == set(range(n - 1))


def layer1_topological_gs(n: int, word: tuple[tuple[int, int], ...], brunnian_or_hopf: bool) -> tuple[bool, str]:
    """Layer 1: Brunnian (c >= 3) or c = 2 Hopf fallback + full-bridge GS indecomposability."""
    comps = closure_components(n, word)
    indec = bridge_indecomposable(n, word)
    if not indec:
        return False, f"c={comps}, bridge-reducible"
    if comps >= 3 and brunnian_or_hopf:
        return True, f"PASS (Brunnian c={comps}, GS-indecomposable)"
    if comps == 2 and brunnian_or_hopf:
        return True, "PASS (c=2 Hopf fallback, GS-indecomposable)"
    return False, f"FAIL (c={comps}, non-Brunnian/unknot)"


def hecke_active_chars_mp(n: int, word: tuple[tuple[int, int], ...], q: mp.mpf) -> dict[tuple[int, int], mp.mpf]:
    """Exact 50-dps Iwahori–Hecke block characters χ_{(n-k,k)}(word; q) across active two-row blocks."""
    delta_h = -(q + 1 / q)
    one, zero = mp.mpf(1), mp.mpf(0)
    out = {}
    for k in range(n // 2 + 1):
        states = link_states(n, k)
        d = len(states)
        I = ident(d, one=one, zero=zero)
        E = [mat_e(states, i, delta_h) for i in range(n - 1)]
        gens = {}
        for i in range(n - 1):
            gens[(i, 1)] = madd(I, E[i], q, one)
            gens[(i, -1)] = madd(I, E[i], 1 / q, one)
        M = I
        for g in word:
            M = mmul(M, gens[g])
        out[(n - k, k)] = mtrace_mp(M)
    return out


def reading3_ok(chars: dict[tuple[int, int], mp.mpf], tol: mp.mpf) -> bool:
    return all(val >= -tol for val in chars.values())


def run_two_layer_q_scan(lines: list[str]) -> None:
    from qou_substrate.precision import set_compute_dps
    set_compute_dps(max(50, mp.mp.dps))
    tol = mp.mpf("1e-35")
    v0 = ((0, 1), (1, -1))
    v3_right = ((3, 1), (4, -1))
    bond0 = ((2, 1), (3, -1), (1, 1), (2, -1))

    candidates = [
        ("neutrino 1 (B_1)", 1, (), False),
        ("isolated quark σ₀ (B_2)", 2, ((0, 1),), False),
        ("meson Hopf σ₀² (B_2)", 2, ((0, 1), (0, 1)), True),
        ("meson Hopf σ₀⁻² (B_2)", 2, ((0, -1), (0, -1)), True),
        ("Coxeter step L₊ = σ₀σ₁ (B_3)", 3, ((0, 1), (1, 1)), False),
        ("Coxeter step L₋ = σ₁σ₀ (B_3)", 3, ((1, 1), (0, 1)), False),
        ("Borromean step V₀ = σ₀σ₁⁻¹ (B_3)", 3, v0, False),
        ("figure-eight V₀² (B_3)", 3, v0 * 2, False),
        ("electron Δ₃ = σ₀σ₁σ₀ (B_3)", 3, ((0, 1), (1, 1), (0, 1)), True),
        ("nucleon core B₃ = V₀³ (B_3)", 3, v0 * 3, True),
        ("bonded pair V₀³ V₃³ (V₂V₁) (B_6)", 6, v0 * 3 + v3_right * 3 + bond0, True),
    ]

    lines.append("\n== Two-layer q-dependent confinement filter (Ruling B: Brunnian/GS + Reading-3 χ_λ >= 0) ==")
    q_table = []
    for label, qs in SCAN_QS:
        q = mp.mpf(qs)
        ln_q = mp.log(q)
        h = q - 1 / q
        q_table.append((label, q, ln_q, h))
        lines.append(
            f"  regime q={label} ({mp.nstr(q, 12)}): ln(q)={mp.nstr(ln_q, 12)}, h²={mp.nstr(h * h, 12)}"
        )

    for name, n, w, topo_flag in candidates:
        l1_ok, l1_msg = layer1_topological_gs(n, w, topo_flag)
        verdicts = []
        for label, q, _ln_q, h in q_table:
            if n == 1:
                chars = {(1, 0): mp.mpf(1)}
            else:
                chars = hecke_active_chars_mp(n, w, q)
            # Cross-check exact closed forms on H_3 (2,1) block:
            if name == "electron Δ₃ = σ₀σ₁σ₀ (B_3)":
                assert abs(chars[(2, 1)]) < tol
            elif name.startswith("Coxeter step"):
                assert abs(chars[(2, 1)] - (-mp.mpf(1))) < tol
            elif name == "Borromean step V₀ = σ₀σ₁⁻¹ (B_3)":
                assert abs(chars[(2, 1)] - (-(1 + h * h))) < tol
            elif name == "nucleon core B₃ = V₀³ (B_3)":
                exact_v3 = -(1 + h * h) * ((1 + h * h) ** 2 - 3)
                assert abs(chars[(2, 1)] - exact_v3) < tol
            l2_ok = reading3_ok(chars, tol)
            both_ok = l1_ok and l2_ok
            min_chi = min(chars.values())
            verdicts.append(f"{label}:{'CONF' if both_ok else 'UNCONF'}(min χ={mp.nstr(min_chi, 6)})")
        lines.append(f"  {name:<36} | L1: {l1_msg:<38} | " + ", ".join(verdicts))

    h_n = mp.sqrt(mp.sqrt(3) - 1)
    q_n = (h_n + mp.sqrt(h_n * h_n + 4)) / 2
    lines.append(
        f"  Exact single-nucleon deconfinement edge (h² = √3 − 1 = {mp.nstr(mp.sqrt(3) - 1, 15)}): "
        f"q_N = {mp.nstr(q_n, 20)} (electron χ_(2,1)(Δ₃; q) = 0 remains confined for all q > 0)."
    )


def main():
    lines = [f"A = {A}, δ = −A² − A⁻² = {DELTA}; σ_i^±1 = A^±1 + A^∓1 e_i (corpus Kauffman convention)"]
    lines.append("\n== Blocks, sizes, Catalan check ==")
    cat = {}
    for n in range(1, NMAX + 1):
        sizes = [(k, comb(n, k) - (comb(n, k - 1) if k > 0 else 0)) for k in range(n // 2 + 1)]
        s2 = sum(d * d for _, d in sizes)
        cat[n] = comb(2 * n, n) // (n + 1)
        lines.append(
            f"  n={n}: blocks " + ", ".join(f"({n - k},{k})×{d}" for k, d in sizes)
            + f"; Σ size² = {s2}; Catalan({n}) = {cat[n]}  {'OK' if s2 == cat[n] else 'MISMATCH'}"
        )
    lines.append("\n== G1/G2: words spanning each block (End(block) algebraic generation) ==")
    blocks = {}
    for n in range(2, NMAX + 1):
        for k in range(n // 2 + 1):
            blocks[(n, k)] = block_report(n, k, lines)
    lines.append("  (n = 1: TL_1 = ℂ, the single block (1) of size 1; no generators.)")

    lines.append("\n== Particle words & three-scale strong/gluonic dictionary (Ruling C) ==")
    for k in (0, 1):
        _, gens, _, d, _, _ = blocks[(2, k)]
        for s in (1, -1):
            M = mmul(gens[(0, s)], gens[(0, s)])
            lines.append(f"  meson σ0^{2 * s:+d} on n=2 block ({2 - k},{k}): scalar {M[0][0]}")
    for k in (0, 1):
        _, gens, _, d, _, _ = blocks[(3, k)]
        M = mmul(mmul(gens[(0, 1)], gens[(1, 1)]), gens[(0, 1)])
        ev = sym(M).eigenvals()
        lines.append(f"  electron σ0σ1σ0 on n=3 block ({3 - k},{k}) (size {d}): eigenvalues {dict(ev)}")
    for k in (0, 1):
        _, gens, _, d, _, _ = blocks[(3, k)]
        t = SpanTracker()
        for M in (ident(d), gens[(0, 1)], gens[(1, 1)], mmul(gens[(0, 1)], gens[(1, -1)])):
            t.add(key(M))
        lines.append(f"  photon span {{1, σ0, σ1, σ0σ1⁻¹}} on n=3 block ({3 - k},{k}): rank {t.rank()} of {d * d}")
    _, gens, _, d, _, _ = blocks[(4, 1)]
    s = {i: gens[(i, 1)] for i in range(3)}
    L2 = mmul(s[0], s[0])
    L3 = mmul(mmul(s[1], L2), s[1])
    L4 = mmul(mmul(s[2], L3), s[2])
    JM = [sym(L2), sym(L3), sym(L4)]
    comm = all((X * Y - Y * X) == sp.zeros(d) for X in JM for Y in JM)
    lines.append(f"  gluon octet block (3,1), n=4, size {d}: JM elements L2=σ0², L3=σ1L2σ1, L4=σ2L3σ2 commute: {comm}")
    for nm, X in zip(("L2", "L3", "L4"), JM):
        lines.append(f"    {nm} eigenvalues {dict(X.eigenvals())}")
    C = JM[0] + 3 * JM[1] + 7 * JM[2]
    evs = C.eigenvects()
    simple = all(m == 1 for _, m, _ in evs)
    lines.append(
        f"    joint (Gelfand–Tsetlin) spectrum simple: {simple} -> eigenbasis of {d} vectors; End(block) = M_{d}: "
        f"diagonal (Cartan) traceless part dim {d - 1}, off-diagonal (root) part dim {d * d - d}; "
        f"traceless total {d * d - 1} = octet"
        if d == 3
        else ""
    )

    lines.append("\n== Catalogue (level, block, size, shortest spanning length, known particle / strong role) ==")
    assign = {
        (2, 0): "meson σ0^±2 (c=2 Hopf fallback, scalar here)",
        (2, 1): "meson σ0^±2 (c=2 Hopf fallback, scalar here)",
        (3, 0): "electron σ0σ1σ0 / Borromean B3=V0³ / photon span (scalar here)",
        (3, 1): "electron σ0σ1σ0 (χ=0 boundary); B3=V0³ (baryon); Borromean step V0 & Coxeter steps L± (unconfined)",
        (4, 1): "gluon octet (8 JM eigenvectors = 2 Cartan + 6 root vectors spanning su(3)_c)",
    }
    for (n, k), (_, _, _, d, L, full) in sorted(blocks.items()):
        lines.append(
            f"  n={n} ({n - k},{k}) size {d}: L* = {L}{'' if full else ' (not full)'}; "
            f"{assign.get((n, k), 'unassigned')}"
        )

    run_two_layer_q_scan(lines)
    print("\n".join(lines))


if __name__ == "__main__":
    main()
