"""Test whether the h-degree of the Ocneanu trace reproduces p + m invariantly.

Preregistration: preregistration.md (same directory). Exact sympy arithmetic over Z[a, z, 1/z];
no float, no measured input.

Hecke algebra H_n with T_i^2 = z T_i + 1, T_i = a sigma_i. The HOMFLY polynomial of the closure is
P = a^{-w} F(T-word), where F is the Ocneanu trace with F(1_n) = delta^{n-1},
delta = (a - 1/a)/z, and F(x T_{n-1} y) = a F(x y) for x, y in H_{n-1}.
"""
from functools import lru_cache

import sympy as sp

a, z = sp.symbols("a z")
DELTA = (a - 1 / a) / z


def compose(u, v):
    """(u v)(i) = u(v(i))."""
    return tuple(u[v[i]] for i in range(len(v)))


def length(w):
    return sum(1 for i in range(len(w)) for j in range(i + 1, len(w)) if w[i] > w[j])


def s(i, n):
    p = list(range(n))
    p[i], p[i + 1] = p[i + 1], p[i]
    return tuple(p)


def right_mult(elem, i, n):
    """elem * T_i, elem a dict perm -> coefficient."""
    out = {}
    si = s(i, n)
    for w, c in elem.items():
        ws = compose(w, si)
        if length(ws) > length(w):
            out[ws] = out.get(ws, 0) + c
        else:
            out[w] = out.get(w, 0) + z * c
            out[ws] = out.get(ws, 0) + c
    return {k: sp.expand(v) for k, v in out.items() if sp.expand(v) != 0}


def word_element(word, n):
    """Product of T_i^{+-1} (left to right) as an element of H_n."""
    elem = {tuple(range(n)): sp.Integer(1)}
    for i, sign in word:
        nxt = right_mult(elem, i, n)
        if not sign:  # T^{-1} = T - z
            for w, c in elem.items():
                nxt[w] = sp.expand(nxt.get(w, 0) - z * c)
        elem = {k: v for k, v in nxt.items() if v != 0}
    return elem


@lru_cache(maxsize=None)
def trace_basis(w):
    """Ocneanu trace of T_w, w in S_n (n = len(w))."""
    n = len(w)
    if n == 1:
        return sp.Integer(1)
    if w[n - 1] == n - 1:
        return sp.expand(DELTA * trace_basis(w[: n - 1]))
    # w = u * (s_{n-2} s_{n-3} ... s_j), u fixes n-1, lengths add
    for j in range(n - 2, -1, -1):
        c = tuple(range(n))
        letters = list(range(n - 2, j - 1, -1))
        for i in letters:
            c = compose(c, s(i, n))
        cinv = tuple(sorted(range(n), key=lambda k: c[k]))
        u = compose(w, cinv)
        if u[n - 1] == n - 1 and length(u) + len(letters) == length(w):
            # T_w = T_u T_{n-2} T_{n-3} ... T_j ; F = a F_{n-1}(T_u T_{n-3}...T_j)
            elem = {u[: n - 1]: sp.Integer(1)}
            for i in letters[1:]:
                elem = right_mult(elem, i, n - 1)
            return sp.expand(a * sum(cf * trace_basis(p) for p, cf in elem.items()))
    raise ValueError(w)


def homfly(word, n):
    elem = word_element(word, n)
    wr = sum(1 if sg else -1 for _, sg in word)
    return sp.expand(a ** (-wr) * sum(c * trace_basis(p) for p, c in elem.items()))


def zdeg(P):
    P = sp.expand(P)
    return max(sp.Poly(sp.expand(t * z ** 20), z).degree() - 20 for t in sp.Add.make_args(P))


def homogeneous(word):
    signs = {}
    for i, sg in word:
        if signs.setdefault(i, sg) != sg:
            return False
    return True


def report(name, word, n):
    P = homfly(word, n)
    d = zdeg(P) + n - 1
    pm = len(word)
    print(f"{name:28s} n={n} p+m={pm:2d} d={d:2d} homogeneous={homogeneous(word)!s:5s} "
          f"{'EQUAL' if d == pm else 'd<p+m' if d < pm else 'd>p+m'}")
    return d, pm, P


S0, S0i, S1, S1i = (0, True), (0, False), (1, True), (1, False)
results = {}
print("Prediction 1 (homogeneous words):")
for g in (1, 2, 3):
    results[f"sigma0^{2*g}"] = report(f"sigma0^{2*g}", [S0] * (2 * g), 2)
results["electron s0s1s0"] = report("electron s0s1s0", [S0, S1, S0], 3)
results["V^3 Borromean"] = report("V^3 Borromean", [S0, S1i] * 3, 3)
results["s0s1"] = report("s0s1 (unknot)", [S0, S1], 3)

print("\nPrediction 2 (cancelling pair / conjugation):")
results["s0^2 + pair"] = report("s0^2 with s1 s1^-1 ins.", [S0, S1, S1i, S0], 3)
results["s0^2 in B3"] = report("s0^2 in B3", [S0, S0], 3)
results["conj V^3"] = report("s1^-1 V^3 s1", [S1i] + [S0, S1i] * 3 + [S1], 3)
results["conj e"] = report("s1 (s0s1s0) s1^-1", [S1, S0, S1, S0, S1i], 3)

print("\nPrediction 3 (non-homogeneous):")
results["nh1"] = report("s0^2 s1 s0^-1 s1", [S0, S0, S1, S0i, S1], 3)
results["nh2"] = report("s0 s1 s0^-1 s1^-1", [S0, S1, S0i, S1i], 3)

# checks
ok1 = all(results[k][0] == results[k][1] for k in
          ["sigma0^2", "sigma0^4", "sigma0^6", "electron s0s1s0", "V^3 Borromean", "s0s1"])
ok2 = (results["s0^2 + pair"][0] == results["s0^2 in B3"][0]
       and results["conj V^3"][0] == results["V^3 Borromean"][0]
       and sp.simplify(results["conj V^3"][2] - results["V^3 Borromean"][2]) == 0
       and results["conj e"][0] == results["electron s0s1s0"][0])
ok3 = all(results[k][0] <= results[k][1] for k in ["nh1", "nh2"]) and any(
    results[k][0] < results[k][1] for k in ["nh1", "nh2"])
print("\nP1", ok1, "P2", ok2, "P3", ok3)
print("Hopf P:", sp.factor(results["sigma0^2"][2]))
print("Borromean P:", sp.expand(results["V^3 Borromean"][2]))
