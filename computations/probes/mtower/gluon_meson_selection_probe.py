"""Gluon / meson word selection (owner: "how deriv gluon word/meson?"). Parameter-free, no measured masses.

Pre-registration: computations/probes/mtower/gluon_meson_selection_preregistration.md.
Part A: the corpus candidate words against the forced criteria (a) components, (c) Markov/link class,
(d) SL2(Z) trace class (corpus rho), (e) crossing length. Criterion (b) is a theorem (Lean), not a table.
Part B, criterion (f): H4(q) at exact q = 2 (balanced T_s^2 = h T_s + 1, h = q - 1/q); its two 3-dim
blocks (3,1), (2,1,1) via the Jucys-Murphy central element; whether psi: T_s -> h - T_s swaps them.
Exact arithmetic (sympy Rational); no floats.

Run from the repository root:
    python3 computations/probes/mtower/gluon_meson_selection_probe.py
"""
from itertools import permutations

import sympy as sp

# ---------------- Part A ----------------
R = sp.Matrix([[1, 1], [0, 1]]); Li = sp.Matrix([[1, 0], [-1, 1]])


def rho(word):
    M = sp.eye(2)
    for g, k in word:
        M = M * ({0: R, 1: Li}[g] ** k)
    return M


def perm_components(word, n):
    """Number of closure components = cycles of the underlying permutation."""
    pos = list(range(n))
    for g, k in word:
        if k % 2:
            pos[g], pos[g + 1] = pos[g + 1], pos[g]
    seen, c = set(), 0
    for i in range(n):
        if i not in seen:
            c += 1
            j = i
            while j not in seen:
                seen.add(j)
                j = pos.index(j)
    return c


CANDS = [
    # name, word, strands, link type (cited / Markov destabilisation), corpus role
    ("G1 σ₀² ∈ B₂", [(0, 2)], 2, "Hopf link T(2,2)", "gluon (borromean-quark), meson π± (gg table)"),
    ("G1' σ₀² ∈ B₃", [(0, 2)], 3, "Hopf ⊔ unknot (split)", "gluon record 'σ₀σ₀' (OR:123)"),
    ("G1'' σ₀²σ₁ ∈ B₃", [(0, 2), (1, 1)], 3, "Hopf link (stabilisation of σ₀²)", "Markov-equivalent of G1"),
    ("G2 L₊ = σ₀σ₁", [(0, 1), (1, 1)], 3, "unknot (destabilises to 1 strand)", "gluon (particle-nf-table)"),
    ("G2 L₋ = σ₁σ₀", [(1, 1), (0, 1)], 3, "unknot", "gluon (OR:123 record)"),
    ("G3 V = σ₀σ₁⁻¹", [(0, 1), (1, -1)], 3, "unknot", "'gluon unit' (hecke table) = photon term"),
    ("G4 σ₁ ∈ B₃", [(1, 1)], 3, "2-component unlink (split)", "gluon record (OR:123)"),
    ("G7 empty (no gluon)", [], 1, "unknot", "model A"),
    ("M1 (σ₀σ₁)²σ₁σ₀", [(0, 1), (1, 1), (0, 1), (1, 1), (1, 1), (0, 1)], 3, "T(2,5) knot (corpus, reduced Burau)", "def:categorical-meson"),
    ("M2 π± = σ₀^{±2} ∈ B₂", [(0, 2)], 2, "Hopf link (±)", "gg-hadron table"),
]


def partA():
    print("=== Part A: candidate words vs forced criteria ===")
    print("| word | strands | crossings | components (a) | link class (c) | SL2 tr word (d) | class | corpus role |")
    print("|---|---|---|---|---|---|---|---|")
    for name, w, n, link, role in CANDS:
        comp = perm_components(w, n)
        cr = sum(abs(k) for _, k in w)
        if n == 3:
            t = int(rho(w).trace())
            cls = "elliptic" if abs(t) < 2 else ("parabolic" if abs(t) == 2 else "hyperbolic")
            tr = str(t)
        elif n == 2:
            t = int((R ** w[0][1]).trace()) if w else 2
            tr, cls = f"{t} (B₂, R^k)", "parabolic"
        else:
            tr, cls = "—", "—"
        print(f"| {name} | {n} | {cr} | {comp} | {link} | {tr} | {cls} | {role} |")


# ---------------- Part B: H4 ----------------
q = sp.Rational(2)
h = q - 1 / q
S4 = list(permutations(range(4)))
IDX = {w: i for i, w in enumerate(S4)}


def length(w):
    return sum(1 for i in range(4) for j in range(i + 1, 4) if w[i] > w[j])


def rmul_s(w, s):
    """w * s_s as permutation (right action swaps positions s, s+1)."""
    l = list(w)
    l[s], l[s + 1] = l[s + 1], l[s]
    return tuple(l)


def right_mult_gen(vec, s):
    """(Σ v_w T_w) T_s, with T_w T_s = T_ws if ℓ(ws) > ℓ(w), else T_ws + h T_w."""
    out = [sp.Integer(0)] * 24
    for w, c in zip(S4, vec):
        if c == 0:
            continue
        ws = rmul_s(w, s)
        out[IDX[ws]] += c
        if length(ws) < length(w):
            out[IDX[w]] += h * c
    return out


def reduced_word(w):
    w = list(w)
    word = []
    while True:
        for s in range(3):
            if w[s] > w[s + 1]:
                w[s], w[s + 1] = w[s + 1], w[s]
                word.append(s)
                break
        else:
            return list(reversed(word))


def mul(a, b):
    """Product a * b in H4."""
    out = [sp.Integer(0)] * 24
    for w, c in zip(S4, b):
        if c == 0:
            continue
        v = list(a)
        for s in reduced_word(w):
            v = right_mult_gen(v, s)
        out = [o + c * x for o, x in zip(out, v)]
    return out


def gen(s):
    v = [sp.Integer(0)] * 24
    w = list(range(4)); w[s], w[s + 1] = w[s + 1], w[s]
    v[IDX[tuple(w)]] = sp.Integer(1)
    return v


ONE = [sp.Integer(1) if w == (0, 1, 2, 3) else sp.Integer(0) for w in S4]


def add(a, b, ca=1, cb=1):
    return [ca * x + cb * y for x, y in zip(a, b)]


def rmat(a):
    """Matrix of right multiplication by a on the basis."""
    cols = []
    for w in S4:
        e = [sp.Integer(0)] * 24; e[IDX[w]] = sp.Integer(1)
        cols.append(mul(e, a))
    return sp.Matrix(24, 24, lambda i, j: cols[j][i])


def partB():
    print("\n=== Part B: H4(q) at q = 2, the two 3-dimensional blocks ===")
    # check the model is a Hecke algebra
    for s in range(3):
        assert mul(gen(s), gen(s)) == add(ONE, gen(s), 1, h)
    assert mul(mul(gen(0), gen(1)), gen(0)) == mul(mul(gen(1), gen(0)), gen(1))
    # Jucys-Murphy: L1 = 1, L_{k+1} = T_k L_k T_k
    L = [ONE]
    for k in range(3):
        L.append(mul(mul(gen(k), L[-1]), gen(k)))
    z = [sum(x) for x in zip(*L)]
    for s in range(3):
        assert mul(gen(s), z) == mul(z, gen(s)), "z not central"
    Z = rmat(z)
    ev = Z.eigenvals()
    print("  central z = L1+L2+L3+L4, eigenvalues (multiplicity = dim² of the block):")
    blocks = sorted(ev.items(), key=lambda t: t[0])
    for val, mult in blocks:
        print(f"    {val}  ×{mult}")
    # idempotents
    vals = [v for v, _ in blocks]
    idem = {}
    for v, mult in blocks:
        e = ONE
        for u in vals:
            if u != v:
                e = mul(e, add(z, ONE, sp.Integer(1) / (v - u), -u / (v - u)))
        e = [sp.nsimplify(x) for x in e]
        assert mul(e, e) == e
        idem[v] = (e, mult)
    m3 = [v for v, (e, mult) in idem.items() if mult == 9]
    print(f"  the two 9-multiplicity (3×3 = M₃) blocks: z-eigenvalues {m3}")
    # psi: T_s -> h - T_s, extended multiplicatively along reduced words
    psi_gen = [add(ONE, gen(s), h, -1) for s in range(3)]

    def psi(a):
        out = [sp.Integer(0)] * 24
        for w, c in zip(S4, a):
            if c == 0:
                continue
            v = ONE
            for s in reduced_word(w):
                v = mul(v, psi_gen[s])
            out = [o + c * x for o, x in zip(out, v)]
        return out
    for s in range(3):
        assert mul(psi_gen[s], psi_gen[s]) == add(ONE, psi_gen[s], 1, h)
    e1, e2 = idem[m3[0]][0], idem[m3[1]][0]
    swaps = psi(e1) == e2 and psi(e2) == e1
    print(f"  ψ(T_s) = h − T_s satisfies the Hecke quadratic; ψ swaps the two M₃ idempotents: {swaps}")
    # Markov trace (convention D) weights of the two blocks: compare via the trace on T_w
    # (reported only as a datum that breaks ψ; nothing selected)
    # trace of the idempotent in the regular representation = dim² · (1/...) — use rank instead
    for v in m3:
        e = idem[v][0]
        print(f"    block z = {v}: rank of right-mult by e = {rmat(e).rank()} (= 3·3)")
    # photon test: is the image of span(σ0, σ1, σ0σ1^-1) in each M3 block abelian? (W is abelian only
    # infinitesimally; here: does e·W contain non-commuting pairs?)
    Tinv1 = add(gen(1), ONE, 1, -h)  # σ1^{-1} = σ1 - h
    V = mul(gen(0), Tinv1)
    for v in m3:
        e = idem[v][0]
        a, b = mul(e, gen(0)), mul(e, V)
        comm = add(mul(a, b), mul(b, a), 1, -1)
        print(f"    block z = {v}: [eσ₀, eV] = 0 ? {all(x == 0 for x in comm)}")


if __name__ == "__main__":
    partA()
    partB()
