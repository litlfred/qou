#!/usr/bin/env python3
"""The chain 1 -> V -> V^2 -> V^3 -> ... from photon pairs, and all short paths to V_0^3 on 3, 4, 5 strands. Exact."""
import itertools

from sympy import Rational, cancel, expand, factor, symbols

x = symbols("x")  # h^2
chi = [2, -(1 + x)]
while len(chi) < 10:
    chi.append(expand(-(1 + x) * chi[-1] - chi[-2]))
print("k  chi_(2,1)(V^k) at h^2 = 1/100   confined   muon multiplicity B_k        B_k at q = 1")
for k, c in enumerate(chi):
    # V^k is neutral: characters are (1, chi, 1), so [V^k] lies in the span of [1], [V^2]; electron coefficient 0
    B = factor(cancel((c - 2) / (chi[2] - 2)))
    v = expand(c).subs(x, Rational(1, 100)) if k else 2
    print(f"{k}  {float(v):+.5f}   {'yes' if v >= 0 else 'no ':3s}   {B}   {B.subs(x, 0) if k else 0}")

# photon pair: gamma_+ gamma_- = (1 + a V)(1 + b V), a = q h, b = -h/q
q, V = symbols("q V")
h = q - 1 / q
print("gamma_+ gamma_- =", {str(m): factor(c) for m, c in
      zip(("1", "V", "V^2"), reversed(expand((1 + q * h * V) * (1 - h * V / q)).as_poly(V).all_coeffs()))})


def red(w):
    out = []
    for a in w:
        if out and out[-1] == -a:
            out.pop()
        else:
            out.append(a)
    return tuple(out)


def gen(n, s):
    """Artin action of sigma_|s|^sign(s) on the free group: images of the n generators."""
    i, im = abs(s), {j: (j,) for j in range(1, n + 1)}
    if s > 0:
        im[i], im[i + 1] = (i, i + 1, -i), (i,)
    else:
        im[i], im[i + 1] = (i + 1,), (-(i + 1), i, i + 1)
    return im


def act(f, g):
    """Substitute f into g."""
    r = {}
    for j, w in g.items():
        o = []
        for a in w:
            o.extend(f[a] if a > 0 else tuple(-b for b in reversed(f[-a])))
        r[j] = red(o)
    return r


def element(n, word, start=None):
    f = start or {j: (j,) for j in range(1, n + 1)}
    for s in word:
        f = act(f, gen(n, s))
    return f


key = lambda f: tuple(sorted(f.items()))
for n in (3, 4, 5):
    assert key(element(n, [1, 2, 1])) == key(element(n, [2, 1, 2])) and key(element(n, [1, -1])) == key(element(n, []))
    verts = {(i, e): ([i, -(i + 1)] if e > 0 else [i + 1, -i]) for i in range(1, n - 1) for e in (1, -1)}
    target, muon = key(element(n, [1, -2] * 3)), key(element(n, [1, -2] * 2))
    layer = {key(element(n, [])): (1, 0)}  # element -> (paths, paths through the muon word)
    for L in range(1, 6):
        new = {}
        for k, (p, m) in layer.items():
            for w in verts.values():
                kk = key(element(n, w, dict(k)))
                a, b = new.get(kk, (0, 0))
                new[kk] = (a + p, b + (p if kk == muon else m))
        layer = new
        p, m = layer.get(target, (0, 0))
        print(f"{n} strands, {L} vertices: {len(layer):5d} elements, paths to the proton {p}, through the figure-eight {m}")
