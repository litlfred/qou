"""Structural differences of the muon and proton words, with size on the muon and share on the proton.
Preregistration: PREREGISTRATION.md. Exact rational arithmetic, standard library. Measured constants are comparison data only.
"""
from fractions import Fraction as F

Q = F("1.109978582751380807591669")
NEED, LO, HI, CMAX = F("2.1121e-7"), F("2.1e-8"), F("2.1e-6"), F("0.0067")
E, MU, V3 = [1, 2, 1], [1] * 4 + [-2], [1, -2] * 3


def qint(n, q):
    return sum(q ** (n - 1 - 2 * k) for k in range(n))


def trace(word, q):
    """Markov trace on H_3 (rank 2, tr 1 = 1) and the same with the framing removed."""
    gen = {1: [[q, F(1)], [F(0), -1 / q]], 2: [[-1 / q, F(0)], [F(1), q]]}
    for i in (1, 2):
        gen[-i] = [[gen[i][a][b] - (q - 1 / q) * (a == b) for b in range(2)] for a in range(2)]
    m = [[F(1), F(0)], [F(0), F(1)]]
    for g in word:
        m = [[sum(m[i][k] * gen[g][k][j] for k in range(2)) for j in range(2)] for i in range(2)]
    e = writhe(word)
    t = (qint(4, q) * q**e + qint(2, q) * (m[0][0] + m[1][1])) / qint(2, q) ** 3
    return t, t * q ** (-2 * e)


def writhe(w):
    return sum(1 if g > 0 else -1 for g in w)


def strands(w):
    """Permutation and pairwise linking numbers (twice the value, by pairs of strands)."""
    pos, lk = [0, 1, 2], {}
    for g in w:
        i = abs(g) - 1
        a, b = pos[i], pos[i + 1]
        k = tuple(sorted((a, b)))
        lk[k] = lk.get(k, 0) + (1 if g > 0 else -1)
        pos[i], pos[i + 1] = b, a
    return pos, lk


def odd(word, framed):
    """(f(q) - f(1/q)) / (f(q) + f(1/q)): zero exactly when the word's trace equals that of its mirror image."""
    a, b = trace(word, Q)[framed], trace(word, 1 / Q)[framed]
    return (a - b) / (a + b)


def row(name, mu, p):
    c = abs(p / mu) if mu else None
    size = LO <= abs(mu) <= HI
    spare = c is not None and c <= CMAX
    print(f"{name:44} {float(mu):+10.2e} {float(abs(mu)/NEED):10.2e} {'yes' if size else 'no':>5}"
          f"   {'-' if c is None else format(float(c), '.3g'):>9} {'yes' if spare else 'no':>5}")


def main():
    for n, w in (("electron", E), ("muon", MU), ("proton", V3)):
        print(n, "writhe", writhe(w), "strand order", strands(w)[0], "crossings by pair", strands(w)[1])
    h2 = (Q - 1 / Q) ** 2
    w1 = Q + 1 / Q - 2
    print("powers of h in the window:", [n for n in range(1, 20) if LO**2 <= h2**n <= HI**2])
    print(f"\n{'difference':44} {'muon':>10} {'/ needed':>10} {'order':>5}   {'share c':>9} {'spares':>5}")
    row("1 writhe, relative to the electron: q^3 - 1", F(0), Q**-3 - 1)
    row("2 linking, lk h^2", 2 * h2, F(0))
    row("4 components, [2]/2 - 1 each", 2 * (w1 / 2), 3 * (w1 / 2))
    for fr in (0, 1):
        row(f"5 mirror-odd part, {'framing removed' if fr else 'plain trace'}", odd(MU, fr), odd(V3, fr))
        me = (1 + odd(MU, fr)) / (1 + odd(E, fr)) - 1
        row("  same, relative to the electron", me, odd(V3, fr))
    row("6 trace minus 1, framing removed", trace(MU, Q)[1] - 1, trace(V3, Q)[1] - 1)
    x = F("0.381966011250105151795")  # (3 - sqrt 5)/2
    row("7 monodromy, ((3+sqrt5)/2)^-n", x, x**3)
    al, r, rp = 1 / F("137.035999177"), F("206.7682827"), F("1836.152673426")
    row("10 charge, alpha^3", al**3, al**3)
    row("11 alpha^2 m_e/m", al**2 / r, al**2 / rp)
    gf, mm, mp = F("1.1663788e-5"), F("0.1056583755"), F("0.93827208816")
    row("12 G_F m^2", gf * mm**2, gf * mp**2)
    row("13 width over mass", F("6.582119569e-25") / F("2.1969811e-6") / mm, F(0))


if __name__ == "__main__":
    main()
