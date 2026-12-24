"""Bean qou-pdix, owner's plan rank 2: is alpha = (z-1)h/2 the eigenphase of a conditional
Markov wrap?  Phi_{e,e'}(x) = E_{n-1}(sigma_{n-1}^e x sigma_{n-1}^e') on H_{n-1}(q), n = 3, 4.

Exact over Q(q) (sympy), Hecke relation T^2 = h T + 1 with h = q - 1/q, Ocneanu conditional
expectation with z = z_D = q^3/(q^2+1).  Reports the characteristic polynomial of each map and
whether any eigenvalue is non-real at q0 (only then does it carry a phase).  Also checks the two
clasp identities from the plan: (tau(s^2) - (1+h))/2 = (z-1)h/2 and tau(s^2 - s + s^-1) = 1+(z-1)h.
No measured value is used.  Run: python3 computations/probes/qbeta/pdix_conditional_wrap_probe.py
"""
import itertools
import sympy as sp

q = sp.symbols('q', positive=True)
h = q - 1/q
z = q**3/(q**2 + 1)
Q0 = sp.Rational('1.109978582751380808')


def length(w):
    return sum(1 for i in range(len(w)) for j in range(i+1, len(w)) if w[i] > w[j])


def smul(i, w):  # s_i * w  (permutations as tuples, acting on positions)
    w = list(w); a, b = w.index(i), w.index(i+1)
    # left multiplication by s_i swaps values i and i+1
    w[a], w[b] = i+1, i
    return tuple(w)


class Hecke:
    def __init__(self, n):
        self.n = n
        self.basis = list(itertools.permutations(range(n)))

    def gen_left(self, i, x):  # T_i * x
        out = {}
        for w, c in x.items():
            sw = smul(i, w)
            if length(sw) > length(w):
                out[sw] = out.get(sw, 0) + c
            else:
                out[sw] = out.get(sw, 0) + c
                out[w] = out.get(w, 0) + h*c
        return {k: sp.cancel(v) for k, v in out.items() if sp.cancel(v) != 0}

    def word(self, w):  # T_w via a reduced word
        x = {tuple(range(self.n)): sp.Integer(1)}
        for i in reversed(self.reduced(w)):
            x = self.gen_left(i, x)
        return x

    def reduced(self, w):
        w = list(w); word = []
        while True:
            for i in range(self.n - 1):
                if w.index(i) > w.index(i+1):  # left descent
                    w = list(smul(i, tuple(w))); word.append(i); break
            else:
                return word

    def mul(self, x, y):
        out = {}
        for w, c in x.items():
            t = dict(y)
            for i in reversed(self.reduced(w)):
                t = self.gen_left(i, t)
            for k, v in t.items():
                out[k] = out.get(k, 0) + c*v
        return {k: sp.cancel(v) for k, v in out.items() if sp.cancel(v) != 0}

    def E(self, x):
        """Ocneanu conditional expectation H_n -> H_{n-1} (top strand n-1)."""
        n = self.n; out = {}
        for w, c in x.items():
            red = self.reduced(w)
            if n-2 not in red:
                out[w] = out.get(w, 0) + c; continue
            # w = v * s_{n-2} * s_{n-3} ... s_k with v in S_{n-1}; replace s_{n-2} by z
            k = red.index(n-2)
            pre, post = red[:k], red[k+1:]
            elt = {tuple(range(n)): z*c}
            for i in reversed(pre + post):
                elt = self.gen_left(i, elt)
            for kk, v in elt.items():
                out[kk] = out.get(kk, 0) + v
        return {k: sp.cancel(v) for k, v in out.items() if sp.cancel(v) != 0}


def tau(x, n):
    H = Hecke(n); y = x
    for m in range(n, 1, -1):
        Hm = Hecke(m)
        y = {w: c for w, c in Hm.E({w if len(w) == m else w: c for w, c in y.items()}).items()}
        y = {w[:m-1]: c for w, c in y.items()}  # now in S_{m-1}
    return sp.cancel(sum(y.values()))


def main():
    # clasp identities in H_2
    H2 = Hecke(2); s = {(1, 0): sp.Integer(1)}; one = {(0, 1): sp.Integer(1)}
    s2 = H2.mul(s, s); sinv = {(1, 0): sp.Integer(1), (0, 1): -h}
    t = lambda x: tau(x, 2)
    a = sp.simplify((t(s2) - (1 + h))/2 - (z - 1)*h/2)
    comb = {k: s2.get(k, 0) - s.get(k, 0) + sinv.get(k, 0) for k in set(s2) | set(s) | set(sinv)}
    b = sp.simplify(t(comb) - (1 + (z - 1)*h))
    print(f"clasp identity (tau(s^2)-(1+h))/2 - (z-1)h/2 = {a};  tau(s^2-s+s^-1) - (1+(z-1)h) = {b}")
    alpha0 = ((z - 1)*h/2).subs(q, Q0)
    print(f"alpha(q0) = {sp.N(alpha0, 20)}  (convention D)")
    for n in (3, 4):
        Hn = Hecke(n); Hsub = [w + (n-1,) for w in itertools.permutations(range(n-1))]
        g = {tuple(smul(n-2, tuple(range(n)))): sp.Integer(1)}
        ginv = dict(g); ginv[tuple(range(n))] = -h
        for name, L, R in (("s x s", g, g), ("s x s^-1", g, ginv), ("s^-1 x s", ginv, g)):
            M = sp.zeros(len(Hsub))
            for j, w in enumerate(Hsub):
                y = Hn.E(Hn.mul(Hn.mul(L, {w: sp.Integer(1)}), R))
                for i, u in enumerate(Hsub):
                    M[i, j] = y.get(u, 0)
            lam = sp.symbols('lam')
            cp = sp.factor(M.charpoly(lam).as_expr())
            ev = []
            for fac, mult in sp.factor_list(sp.numer(sp.together(cp)), lam)[1]:
                if sp.degree(fac, lam) < 1:
                    continue
                for r in sp.solve(fac, lam):
                    ev.append((sp.factor(r), mult))
            print(f"n={n} {name:9s} charpoly = {cp}")
            for r, mult in ev:
                val = sp.N(r.subs(q, Q0), 25)
                print(f"     eigenvalue {r}  (x{mult}),  real: {sp.im(r) == 0},  at q0: {val}")
    print("tau(s^2) = 1 + h z =", sp.factor(1 + h*z), "; h z =", sp.factor(h*z))


if __name__ == "__main__":
    main()
