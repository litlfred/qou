"""Recompute the invariants used by the 2026-12-18 tau-word sweep.

Ruled tau word  tau = s0^6 s1^-1 in B3 (closure T(2,6)); excluded Whitehead word
C0 = s0^2 s1^-1 s0 s1^-1 (closure 5^2_1).  Exact arithmetic (sympy) for every
algebraic quantity; SnapPy (optional, numerical) only for the braid-union-axis
and bundle volumes, which are tabulated, never used in a proof.

Audit: docs/audits/2026-12-18-tau-word-sweep.md
Run:   python3 -I computations/tau_word_sweep_2026_12_18/recompute.py
"""
import itertools
import sympy as sp

q, t, t1, t2, A = sp.symbols("q t t1 t2 A")
WORDS = {  # (generator index, sign)
    "e": [(0, 1), (1, 1), (0, 1)],
    "mu": [(0, 1)] * 4 + [(1, -1)],
    "tau": [(0, 1)] * 6 + [(1, -1)],
    "C0": [(0, 1), (0, 1), (1, -1), (0, 1), (1, -1)],
}
inv = lambda w: [(g, -s) for g, s in reversed(w)]
mirror = lambda w: [(g, -s) for g, s in w]


def components_lk(w):
    pos, cross = [0, 1, 2], []
    for g, s in w:
        a, b = pos[g], pos[g + 1]
        cross.append((a, b, s))
        pos[g], pos[g + 1] = b, a
    nxt = {pos[j]: j for j in range(3)}
    comp, c = {}, 0
    for i in range(3):
        if i in comp:
            continue
        j = i
        while j not in comp:
            comp[j] = c
            j = nxt[j]
        c += 1
    ncomp = len(set(comp.values()))
    lk = sp.Rational(sum(s for a, b, s in cross if comp[a] != comp[b]), 2)
    return ncomp, sum(s for *_, s in cross), lk


def hecke_chi(w):
    r = [sp.Matrix([[q, 1], [0, -1 / q]]), sp.Matrix([[-1 / q, 0], [1, q]])]
    M = sp.eye(2)
    for g, s in w:
        M = M * (r[g] if s == 1 else r[g].inv())
    return sp.factor(sp.simplify(M.trace()))


def burau_minor(w, cols):
    col, M = list(cols), sp.eye(3)
    for g, s in w:
        B = sp.eye(3)
        if s == 1:
            c = col[g + 1]
            B[g:g + 2, g:g + 2] = sp.Matrix([[1 - c, c], [1, 0]])
        else:
            c = col[g]
            B[g:g + 2, g:g + 2] = sp.Matrix([[0, 1], [1 / c, 1 - 1 / c]])
        M = M * B
        col[g], col[g + 1] = col[g + 1], col[g]
    assert col == list(cols), "colouring does not close"
    return sp.factor(sp.simplify((sp.eye(3) - M)[1:, 1:].det()))


def jones(w, n=3):
    total, L = 0, len(w)
    for st in itertools.product([0, 1], repeat=L):
        par = {}

        def f(x):
            while par.setdefault(x, x) != x:
                x = par[x]
            return x

        def u(a, b):
            par[f(a)] = f(b)

        for k, ((g, s), a_sm) in enumerate(zip(w, st)):
            for p in range(n):
                if p not in (g, g + 1):
                    u((k, p), (k + 1, p))
            vertical = (a_sm == 0) if s == 1 else (a_sm == 1)
            if vertical:
                u((k, g), (k + 1, g)); u((k, g + 1), (k + 1, g + 1))
            else:
                u((k, g), (k, g + 1)); u((k + 1, g), (k + 1, g + 1))
        for p in range(n):
            u((L, p), (0, p))
        loops = len({f((k, p)) for k in range(L + 1) for p in range(n)})
        na = st.count(0)
        total += A ** (na - (L - na)) * (-A ** 2 - A ** -2) ** (loops - 1)
    wr = sum(s for _, s in w)
    return sp.expand(sp.expand((-A ** 3) ** (-wr) * total).subs(A, t ** sp.Rational(-1, 4)))


def sl2(w):
    R, L = sp.Matrix([[1, 1], [0, 1]]), sp.Matrix([[1, 0], [1, 1]])
    gens = [R, L.inv()]
    M = sp.eye(2)
    for g, s in w:
        M = M * gens[g] ** s
    return M


if __name__ == "__main__":
    for k, w in WORDS.items():
        print(k, "components/writhe/lk:", components_lk(w))
        print("   chi:", hecke_chi(w), "| mirror:", hecke_chi(mirror(w)))
        print("   Jones:", jones(w))
    print("Burau M00 tau (cols t1,t2,t2):", burau_minor(WORDS["tau"], [t1, t2, t2]))
    print("Burau M00 C0  (cols t1,t2,t1):", burau_minor(WORDS["C0"], [t1, t2, t1]))
    for name, w in [("tau e^-1", WORDS["tau"] + inv(WORDS["e"])), ("tau mu^-1", WORDS["tau"] + inv(WORDS["mu"])),
                    ("C0 e^-1", WORDS["C0"] + inv(WORDS["e"])), ("C0 mu^-1", WORDS["C0"] + inv(WORDS["mu"]))]:
        M = sl2(w)
        print(f"rho({name}) =", M.tolist(), "trace", M.trace())
    try:
        import snappy
        for name, br in [("mu", [1, 1, 1, 1, -2]), ("tau", [1] * 6 + [-2]), ("C0", [1, 1, -2, 1, -2])]:
            print("braid u axis volume", name, snappy.ManifoldHP("Braid:" + str(br)).volume())
        print("bundle R^3 L volume", snappy.ManifoldHP("b++RRRL").volume(), snappy.ManifoldHP("b++RRRL").identify())
    except ImportError:
        print("snappy not installed: numerical volumes skipped")
