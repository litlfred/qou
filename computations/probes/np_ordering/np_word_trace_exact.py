"""Why the nucleon words put the neutron below the proton: exact traces over Q(q).

The 11-letter nucleon word (pyhecke.atom.nucleon_word_letters, intra_order="borromean") is
the core (s0 s1^-1)^3, then the three quark-pair letters (pairs (0,1),(0,2) on s0 and (1,2)
on s1), then two gluon s0.  Pair rule: uu -> s (d = 0), dd -> s^-1 (d = -h), mixed ->
s - h/2.  Proton uud has pair letters (s0, s0 - h/2, s1 - h/2); neutron udd has
(s0 - h/2, s0 - h/2, s1^-1).  This probe computes tr(x) exactly for both, for the
isospin-symmetric variant (uu and dd both s - h/2, so p = n), and for the mirror rule
(uu -> s^-1, dd -> s), and expands tr(p) - tr(n) in h.  Convention D, z = q^3/(q^2+1).
The mirror rule is shown only to locate the sign; picking it because it matches the measured
sign would be a fit.  Run: python3 computations/probes/np_ordering/np_word_trace_exact.py
"""
from functools import lru_cache
import sympy as sp

q = sp.symbols('q', positive=True)
h = q - 1/q
z = q**3/(q**2 + 1)
Q0 = sp.Rational('1.109978582751380808')


def rmul(x, g):
    out = {}
    for w, c in x.items():
        ws = list(w); ws[g], ws[g+1] = ws[g+1], ws[g]; ws = tuple(ws)
        out[ws] = out.get(ws, 0) + c
        if w[g] > w[g+1]:
            out[w] = out.get(w, 0) + h*c
    return out


@lru_cache(maxsize=None)
def tb(w):
    n = len(w)
    if n <= 1:
        return sp.Integer(1)
    if w[-1] == n-1:
        return tb(w[:-1])
    p = w.index(n-1); u = list(w)
    for j in range(p, n-1):
        u[j], u[j+1] = u[j+1], u[j]
    x = {tuple(u[:-1]): sp.Integer(1)}
    for j in range(n-3, p-1, -1):
        x = rmul(x, j)
    return z*sum(c*tb(v) for v, c in x.items())


def trace(word):
    x = {(0, 1, 2): sp.Integer(1)}
    for d, g in word:  # letter s_g + d
        y = rmul(x, g)
        x = {k: sp.expand(y.get(k, 0) + d*x.get(k, 0)) for k in set(x) | set(y)}
    return sp.cancel(sp.together(sum(c*tb(w) for w, c in x.items())))


S, INV, AVG = 0, -h, -h/2
CORE = [(S, 0), (INV, 1)]*3
GLUON = [(S, 0), (S, 0)]


def nucleon(pair):
    return CORE + [(pair[0], 0), (pair[1], 0), (pair[2], 1)] + GLUON


def pairs(quarks, uu, dd):
    out = []
    for i, j in ((0, 1), (0, 2), (1, 2)):
        a, b = quarks[i], quarks[j]
        out.append(uu if a == b == 'u' else dd if a == b == 'd' else AVG)
    return out


def main():
    rows = {
        "production (uu=s, dd=s^-1)": (S, INV),
        "isospin-symmetric (uu=dd=s-h/2)": (AVG, AVG),
        "mirror (uu=s^-1, dd=s)": (INV, S),
    }
    t = sp.symbols('t')
    for name, (uu, dd) in rows.items():
        tp = trace(nucleon(pairs("uud", uu, dd)))
        tn = trace(nucleon(pairs("udd", uu, dd)))
        diff = sp.factor(sp.cancel(tp - tn))
        ser = sp.series(diff.subs(q, (t + sp.sqrt(t**2 + 4))/2), t, 0, 6).removeO()
        print(f"{name}:")
        print(f"   tr p = {sp.N(tp.subs(q, Q0), 12)}   tr n = {sp.N(tn.subs(q, Q0), 12)}"
              f"   n/p = {sp.N((tn/tp).subs(q, Q0), 10)}")
        print(f"   tr p - tr n = {diff}")
        print(f"   in h:  {sp.expand(ser)}")


if __name__ == "__main__":
    main()
