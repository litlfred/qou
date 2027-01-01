"""Additive offset on the muon law, from words and from missing states. Preregistration: PREREGISTRATION.md.
Exact rational arithmetic, standard library.
"""
from fractions import Fraction as F

Q = F("1.109978582751380807591669")
P, H = 1 / Q, 1 - 1 / Q
GAP, SIG = F("2.1121e-7"), F("0.222e-7")  # comparison only
RATIO = F("206.7682827")


def qint(n):
    return sum(Q ** (n - 1 - 2 * k) for k in range(n))


def mul(a, b):
    return [[sum(a[i][k] * b[k][j] for k in range(2)) for j in range(2)] for i in range(2)]


# Two-dimensional block of H_3(q), eigenvalues q and -1/q.
S = {1: [[Q, F(1)], [F(0), -1 / Q]], 2: [[-1 / Q, F(0)], [F(1), Q]]}
for i in (1, 2):
    S[-i] = [[S[i][a][b] - (Q - 1 / Q) * (a == b) for b in range(2)] for a in range(2)]


def traces(word):
    m = [[F(1), F(0)], [F(0), F(1)]]
    for g in word:
        m = mul(m, S[g])
    e = sum(1 if g > 0 else -1 for g in word)
    plain = (qint(4) * Q**e + qint(2) * (m[0][0] + m[1][1])) / qint(2) ** 3
    return plain, plain * Q ** (-2 * e)


def inv(w):
    return [-g for g in reversed(w)]


def loss_bounds(d):
    return P**d, P**d * (1 + d * H)


def main():
    assert mul(mul(S[1], S[2]), S[1]) == mul(mul(S[2], S[1]), S[2])
    assert traces([1, -2] * 3)[0] == 1 - (Q - 1 / Q) ** 4 * qint(3) / qint(2) ** 2  # corpus value of tr_M(V^3)
    e, mu, tau = [1, 2, 1], [1] * 4 + [-2], [1] * 6 + [-2]
    words = {"e": e, "mu": mu, "tau": tau, "mu e^-1": mu + inv(e), "tau e^-1": tau + inv(e), "tau mu^-1": tau + inv(mu),
             "V^2": [1, -2] * 2, "V^3": [1, -2] * 3}
    need = RATIO * GAP
    print(f"offset needed {float(need):.3e} m_e (1 sigma up to {float(RATIO*(GAP+SIG)):.2e})")
    for k, w in words.items():
        a, b = (abs(t - 1) for t in traces(w))
        print(f"{k:10} plain {float(a):.3e} ({float(a/need):8.0f} x)   framed {float(b):.3e} ({float(b/need):8.0f} x)")
    print(f"\none missing state in degree 0: relative loss {float(H**2):.3e}, {float(H**2/GAP):.0f} x the gap")
    for name, g in (("gap - 1 sigma", GAP - SIG), ("gap", GAP), ("gap + 1 sigma", GAP + SIG)):
        ok = [d for d in range(1, 400) if loss_bounds(d)[0] <= g <= loss_bounds(d)[1]]
        print(f"{name:14} relation degree {ok[0]} to {ok[-1]}")
    for d in (2, 5, 61, 493):
        lo, hi = loss_bounds(d)
        print(f"degree {d:3}: loss from {float(lo):.2e} to {float(hi):.2e}")


if __name__ == "__main__":
    main()
