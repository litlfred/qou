#!/usr/bin/env python3
"""N12 O6/O7: oriented symmetry types (reverse R, mirror M, both RM) of the Higgs candidates,
identification of the belted link, and the bar/mirror check on the sigma^8 slot.

Exploratory probe (2026-12-18). It was written after an interactive run with the same
expectations; no measured value enters anywhere. Requires `pip install snappy` (pure pip, no Sage).

Conventions. A braid word is a list of nonzero ints, +-(i+1) for sigma_i^{+-1} (0-indexed sigma_i).
  M(w)  = [-a for a in w]       mirror (letters kept in order): the closure's mirror image, with
                                component orientations kept. Word part of def:antiparticle (CP image).
  R(w)  = w[::-1]                word reversal: the closure with every component reversed
                                (corpus: time reversal).
  RM(w) = [-a for a in w[::-1]]

Certificate method (sections 1-2). For hyperbolic closures we triangulate the exteriors of L and
X(L), retriangulate both canonically, and look for a combinatorial isomorphism whose cusp maps are
the identity on (meridian, longitude) of every cusp. Such an isomorphism is exact (combinatorics),
whatever the numerics used to find the triangulation, and it is a homeomorphism of exteriors taking
oriented meridians and longitudes to their counterparts, so it extends to an orientation-preserving
homeomorphism of S^3 carrying L onto X(L) with orientations. Absence of such an isomorphism is a
numerical (non-verified) statement and is used only on the controls.

Controls: 5_2 (invertible, chiral: R only), 8_17 (negative amphichiral, non-invertible: RM only),
4_1 (fully amphichiral: R, M, RM).
"""
import itertools
import sympy as sp

BELTED = [1, 1, 2, 2, 1, -3, -2, -2, -2, -3]       # sigma0^2 sigma1^2 sigma0 sigma2^-1 sigma1^-3 sigma2^-1
FIG8 = [1, -2, 1, -2]
C52 = [-1, 2, -3, 2, 1, 2, 3, 2, 2]
C817 = [-1, 2, -3, 2, -4, 3, 2, 1, -2, -2, 3, 4, -3, -2]
OPS = {"R": lambda w: w[::-1], "M": lambda w: [-a for a in w], "RM": lambda w: [-a for a in w[::-1]]}
ID = [[1, 0], [0, 1]]


def snappy_section():
    import spherogram  # noqa: F401  (pulled in by snappy)
    import snappy  # noqa: F401
    from spherogram import Link

    def can(w):
        return Link(braid_closure=w).exterior().canonical_retriangulation()

    def has_oriented_iso(w, w2):
        A, B = can(w), can(w2)
        for iso in A.isomorphisms_to(B):
            mats = [[list(r) for r in m] for m in iso.cusp_maps()]
            if all(m == ID for m in mats):
                return True, iso.cusp_images()
        return False, None

    print("== 1. oriented symmetry certificates (identity cusp maps) ==")
    expect = {"5_2": {"R": True, "M": False, "RM": False},
              "8_17": {"R": False, "M": False, "RM": True},
              "4_1": {"R": True, "M": True, "RM": True},
              "belted": {"R": True, "M": True, "RM": True}}
    for name, w in [("5_2", C52), ("8_17", C817), ("4_1", FIG8), ("belted", BELTED)]:
        for op, f in OPS.items():
            ok, perm = has_oriented_iso(w, f(w))
            tag = "" if ok == expect[name][op] else "   <-- UNEXPECTED"
            print(f"  {name:7s} {op:3s} invariant: {ok}  cusp perm {perm}{tag}")

    print("== 2. identification of the belted closure ==")
    L = Link(braid_closure=BELTED)
    M = L.exterior()
    print("  components", len(L.link_components), "linking matrix", L.linking_matrix())
    print("  volume", M.volume(), " 2*vol(Whitehead L5a1) =", 2 * snappy.Manifold("L5a1").volume())
    print("  identify", M.identify())
    T = Link("L10n36").exterior().canonical_retriangulation()
    isos = [[[list(r) for r in m] for m in i.cusp_maps()] for i in M.canonical_retriangulation().isomorphisms_to(T)]
    print("  isomorphisms to the L10n36 table exterior, cusp maps:", isos)
    print("  (+-identity on each cusp: same unoriented link as L10n36; table orientation differs on one component)")
    G = M.symmetry_group()
    print("  symmetry group", G, "amphicheiral", G.is_amphicheiral())
    print("== 3. is the loop a belt around the connected-sum band? (1/n fillings on the loop cusp) ==")
    for i in range(2):
        S = L.sublink([i]); S.simplify("global")
        print(f"  component {i}: {S}")
    for c in range(2):
        N = M.copy(); N.dehn_fill((1, 0), c)
        print(f"  cusp {c} filled (1,0): pi_1 relators {N.fundamental_group().relators()}"
              "  (trivial => that cusp is the knot; non-abelian => it is the loop)")
    for s in [(1, 0), (1, 1), (1, 3), (1, 10), (1, -10)]:
        N = M.copy(); N.dehn_fill(s, 1)
        print(f"  loop filling {s}: volume {N.volume()}  ({N.solution_type()})")
    print("  If the loop bounded the band disk of 3_1 # 3_1*, every 1/n twist would return the square knot")
    print("  (rotate one summand back), whose exterior is not hyperbolic. Hyperbolic 1/n fillings with")
    print("  volume -> 7.33 refute that reading (numerical, not interval-verified).")


# ---------- Artin representation (faithful, Artin 1925): exact conjugacy search ----------
def red(w):
    out = []
    for a in w:
        if out and out[-1] == -a:
            out.pop()
        else:
            out.append(a)
    return tuple(out)


def inv(w):
    return tuple(-a for a in reversed(w))


def artin(n, w):
    img = [(k + 1,) for k in range(n)]
    for g in w:
        i = abs(g) - 1
        a, b = img[i], img[i + 1]
        if g > 0:
            img[i], img[i + 1] = red(a + b + inv(a)), a
        else:
            img[i], img[i + 1] = b, red(inv(b) + a + b)
    return tuple(img)


def delta(n):
    w = []
    for k in range(n - 1, 0, -1):
        w += list(range(1, k + 1))
    return w


def conj_search(n, b, target, L):
    T = artin(n, target)
    gens = [g for k in range(1, n) for g in (k, -k)]
    for D in (False, True):
        for l in range(L + 1):
            for c in itertools.product(gens, repeat=l):
                c = list(c) + (delta(n) if D else [])
                if artin(n, c + b + [-g for g in reversed(c)]) == T:
                    return c
    return None


def artin_section(L=6):
    print("== 4. word-level conjugacy to the mirror (Artin action on F_n) ==")
    assert artin(3, [1, 2, 1]) == artin(3, [2, 1, 2]) and artin(3, [1, 2]) != artin(3, [2, 1])
    print("  4_1 mirror conjugator:", conj_search(3, FIG8, OPS["M"](FIG8), 3))
    print("  belted mirror conjugator:", conj_search(4, BELTED, OPS["M"](BELTED), L))
    print("  (R and RM are not conjugations of the word; their closures are certified in section 1)")


# ---------- Bar / mirror on the sigma^8 slot ----------
def bar_section():
    print("== 5. spin involution (channel swap) vs mirror on the generator slot R[s] ==")
    q, s = sp.symbols("q s")
    rel = s**2 - (q - 1/q) * s - 1          # Hecke quadratic relation, eigenvalues q and -1/q
    sinv = s - (q - 1/q)                    # s^{-1}

    def nf(expr):                            # normal form a + b s
        r = sp.rem(sp.expand(expr), rel, s)
        return sp.Poly(sp.simplify(r), s)

    def coeffs(expr):
        p = nf(expr)
        return [sp.simplify(p.coeff_monomial(s**k)) for k in (0, 1)]

    def channels(expr):                      # (sym, alt) eigenvalues
        a, b = coeffs(expr)
        return sp.simplify(a + b * q), sp.simplify(a - b / q)

    def mirror(expr):                        # semilinear bar: q -> 1/q, s -> s^{-1}
        a, b = coeffs(expr)
        return a.subs(q, 1/q) + b.subs(q, 1/q) * sinv

    for m in (8, 7):
        x = s**m
        sw = tuple(reversed(channels(x)))
        mi = channels(mirror(x))
        print(f"  s^{m}: channels {channels(x)}; swap {sw}; mirror {mi}; agree: "
              f"{all(sp.simplify(u - v) == 0 for u, v in zip(sw, mi))}")
    Ap = s**8 + sinv**8
    Am = s**8 - sinv**8
    print("  A+ part s^8 + s^-8 =", coeffs(Ap), " (a + b s); mirror-fixed:",
          all(sp.simplify(u - v) == 0 for u, v in zip(coeffs(mirror(Ap)), coeffs(Ap))))
    print("  A- part s^8 - s^-8 =", [sp.factor(c) for c in coeffs(Am)], "; mirror-odd:",
          all(sp.simplify(u + v) == 0 for u, v in zip(coeffs(mirror(Am)), coeffs(Am))))


if __name__ == "__main__":
    import sys
    bar_section()
    artin_section(int(sys.argv[1]) if len(sys.argv) > 1 else 6)
    snappy_section()
