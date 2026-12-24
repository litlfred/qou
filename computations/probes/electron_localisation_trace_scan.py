"""Exact scan: is the localisation coefficient L a Markov trace of the electron word?

Requirement (ElectronInertiaBalance.lean): L * W = 1/(2 q^2).
Electron word e = s1 s2 s1 in H_3(q); Markov trace at z_D = q^3/(q^2+1).
Candidates: tr_D(e^k), k in {-3..-1, 1..3}; weights W in {U-1, U-2, T5}.
Exact symbolic algebra over Q(q) (sympy); no floats, no empirical input.
Post-hoc scan (not preregistered); 18 cells, an exact hit would be an identity.
"""
import sympy as sp

q = sp.symbols("q", positive=True)
qi = 1 / q
s1 = sp.diag(q, -qi)
a = -1 / (q * (q**2 + 1))
c = sp.sqrt(q**4 + q**2 + 1) / (q**2 + 1)
s2 = sp.Matrix([[a, c], [c, q - qi - a]])
assert sp.simplify(s1 * s2 * s1 - s2 * s1 * s2) == sp.zeros(2)


def chi(word):
    p3, p111, P = sp.Integer(1), sp.Integer(1), sp.eye(2)
    for g in word:
        e = 1 if g > 0 else -1
        m = s1 if abs(g) == 1 else s2
        p3 *= q**e
        p111 *= (-qi) ** e
        P = P * (m if e == 1 else m.inv())
    return [p3, sp.simplify(P.trace()), p111]


zD = q**3 / (q**2 + 1)
Y = sp.symbols("Y0:3")
c0, cs, css = chi([]), chi([1]), chi([1, 2])
w = sp.solve(
    [sum(Y[i] * c0[i] for i in range(3)) - 1,
     sum(Y[i] * cs[i] for i in range(3)) - zD,
     sum(Y[i] * css[i] for i in range(3)) - zD**2], Y, dict=True)[0]


def tr(word):
    ch = chi(word)
    return sp.factor(sp.simplify(sum(w[Y[i]] * ch[i] for i in range(3))))


E = [1, 2, 1]
W = {"U-1": q * (q - 1), "U-2": tr(E),
     "T5": q**5 * (q - 1) * (q + 1) / (q**2 + 1) ** 2}
assert sp.simplify(W["U-2"] - q**3 * (q**4 + 1) / (q**2 + 1) ** 2) == 0
print("Ocneanu weights at z_D:", {str(k): sp.factor(v) for k, v in w.items()})
hits = 0
for k in [-3, -2, -1, 1, 2, 3]:
    t = tr((E if k > 0 else [-1, -2, -1]) * abs(k))
    for name, Wn in W.items():
        target = 1 / (2 * q**2 * Wn)
        ok = sp.simplify(t - target) == 0
        hits += ok
        print(f"tr_D(e^{k}) = {t}  vs L[{name}]: {'HIT' if ok else 'miss'}")
print("hits:", hits, "of 18")
