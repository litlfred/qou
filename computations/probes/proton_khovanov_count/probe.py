"""Rules G(w) from the Khovanov complex of the closure, on V and V^3. PREREGISTRATION.md.
Exact identities in Q(q), with the rational functions of ../proton_slope_gluing/probe.py. Standard library only.
"""
import importlib.util
from decimal import Decimal
from fractions import Fraction
from pathlib import Path

spec = importlib.util.spec_from_file_location("slope", Path(__file__).resolve().parents[1] / "proton_slope_gluing/probe.py")
s = importlib.util.module_from_spec(spec)
spec.loader.exec_module(s)
K, P, Q2, Q3 = s.K, s.P, s.Q2, s.Q3
V, BOR, TAU = [1, -2], [1, -2] * 3, [1, 1, 1, -2]
Q0 = Fraction("1.109978582751380807591669")


def power(x, n):
    out = K(1)
    for _ in range(n):
        out = out * x
    return out


def components(word):
    pos = [0, 1, 2]
    for g in word:
        i = abs(g) - 1
        pos[i], pos[i + 1] = pos[i + 1], pos[i]
    seen, c = set(), 0
    for a in range(3):
        c += a not in seen
        while a not in seen:
            seen.add(a)
            a = pos[a]
    return c


def jones(word):
    """Unnormalised Jones polynomial of the closure, framing removed: [2]^3 tr(w) q^(-2 writhe)."""
    e = sum(1 if g > 0 else -1 for g in word)
    return s.trace(word) * power(Q2, 3) * power(P if e > 0 else s.Q, 2 * abs(e))


def flag(n):
    """[n]!/q^(n(n-1)/2) for n = 1, 2, 3."""
    return {1: K(1), 2: P * Q2, 3: P * P * P * Q2 * Q3}[n]


def value(r, q):
    p = 1 / q
    return sum(c * p**i for i, c in enumerate(r.n)) / sum(c * p**i for i, c in enumerate(r.d))


def main():
    fbor = s.trace(BOR) * flag(3)
    inv = Q2.inv()
    red = jones(BOR) * inv
    low, cs = red.series(13)
    print("components: V", components(V), " V^3", components(BOR), " tau connector", components(TAU))
    print("reduced Jones of the Borromean rings, powers of q from", low, "in p:", cs)
    print("thin homology: homological degree = (power of q)/2, ranks", [abs(c) for c in cs[::2]], "total", sum(map(abs, cs)))
    assert all((c > 0) == ((low + i) // 2 % 2 == 0) for i, c in enumerate(cs) if c)
    print("signs alternate with the homological degree: yes")
    exps = {"R1 J/[2]": lambda c: 1, "R2 J": lambda c: 0, "R3 J/[2]^n": lambda c: 3, "R4 J/[2]^c": lambda c: c}
    facs = {"S0": lambda c: K(1), "Sn": lambda c: flag(3), "Sc": flag}
    print(f"\n{'rule':16} G(V) = 1  G(V^3) = F_Bor")
    for a, e in exps.items():
        for b, f in facs.items():
            g = [jones(w) * power(inv, e(components(w))) * f(components(w)) for w in (V, BOR)]
            print(f"{a + ' ' + b:16} {str(g[0] == K(1)):>8}  {str(g[1] == fbor):>8}")
    g = jones(TAU) * power(inv, components(TAU)) * flag(components(TAU))
    val_q0 = value(g, Q0)
    val_scaled = val_q0 * Fraction("1.47256")
    print("\nR4 Sc on the tau connector (closure is a trefoil): series", g.series(8), " at q0",
          f"{Decimal(val_q0.numerator) / Decimal(val_q0.denominator):.5f}".rstrip("0").rstrip("."),
          " times its volume over Vol(4_1), 1.47256:",
          f"{Decimal(val_scaled.numerator) / Decimal(val_scaled.denominator):.4f}".rstrip("0").rstrip("."),
          "(16.82 measured)")
    print("two-component check, word s0^2 s1: R4 Sc gives", (jones([1, 1, 2]) * power(inv, 2) * flag(2)).series(8))
    need = "1, 2"
    vols = {"torus bundle": (1, 3), "three-strand bundle": (2, 6), "torus bundle of the letter": (1, 1), "three-strand bundle of the letter": (2, 2),
            "connector": (1, 0), "K3 crossings of two different components": (0, 2), "K7 rotations of the word": (len({tuple(V[i:] + V[:i]) for i in range(2)}),
            len({tuple(BOR[i:] + BOR[:i]) for i in range(6)})), "dimension of the (2,1) block": (2, 2),
            "ordered pairs per component, c - 1": (components(V) - 1, components(BOR) - 1)}
    print(f"\nwhole number v, needed {need}:")
    for k, x in vols.items():
        print(f"  {k:42} {x}  {'passes' if x == (1, 2) else 'fails'}")


if __name__ == "__main__":
    main()
