"""Mirror test of the Ocneanu/Markov trace on H_3(q) for the corpus knot words. Exact sympy, no measured input.
Run: python3 -I chirality_audit_probe.py   (prints; writes chirality-audit.witness.json beside it)"""
import json, os
import sympy as sp

u = sp.symbols('u', positive=True)   # u = q^(1/2)
q = u**2
h = q - 1/q
# basis of H_3: 1, s1, s2, s1s2, s2s1, s1s2s1
B = ['1', 's1', 's2', 's1s2', 's2s1', 's1s2s1']
L1 = {  # s1 * basis
 '1': {'s1': 1}, 's1': {'1': 1, 's1': h}, 's2': {'s1s2': 1},
 's1s2': {'s2': 1, 's1s2': h}, 's2s1': {'s1s2s1': 1}, 's1s2s1': {'s2s1': 1, 's1s2s1': h}}
L2 = {  # s2 * basis
 '1': {'s2': 1}, 's1': {'s2s1': 1}, 's2': {'1': 1, 's2': h},
 's1s2': {'s1s2s1': 1}, 's2s1': {'s1': 1, 's2s1': h}, 's1s2s1': {'s1s2': 1, 's1s2s1': h}}
def lmul(L, el):
    out = {}
    for k, c in el.items():
        for k2, c2 in L[k].items():
            out[k2] = out.get(k2, 0) + c*c2
    return {k: sp.simplify(v) for k, v in out.items()}
def lmul_inv(L, el):  # sigma^-1 = sigma - h
    a = lmul(L, el); out = dict(a)
    for k, c in el.items():
        out[k] = out.get(k, 0) - h*c
    return out
def word_el(word):  # word: list of (gen, sign), applied right to left to 1
    el = {'1': 1}
    for g, s in reversed(word):
        L = L1 if g == 0 else L2
        el = lmul(L, el) if s > 0 else lmul_inv(L, el)
    return el
def trace(el, z):
    tv = {'1': 1, 's1': z, 's2': z, 's1s2': z**2, 's2s1': z**2, 's1s2s1': h*z**2 + z}
    return sp.simplify(sum(c*tv[k] for k, c in el.items()))
def f(word, z):
    e = sum(s for _, s in word)
    a, b = z, z - h
    return sp.simplify(trace(word_el(word), z) * (a/b)**sp.Rational(-e, 2) * (a*b)**sp.Rational(-(3-1), 2))
def mirror(word): return [(g, -s) for g, s in word]
words = {
 'trefoil s0^3 s1':  [(0,1)]*3 + [(1,1)],
 'Hopf s0^2 s1':     [(0,1)]*2 + [(1,1)],
 'electron s0 s1 s0':[(0,1),(1,1),(0,1)],
 'fig-8 (s0 s1^-1)^2':[(0,1),(1,-1)]*2,
 'Borromean V^3':    [(0,1),(1,-1)]*3,
}
zD = q**3/(q**2+1)
zS = 1/(u + 1/u)
res = {}; ok = {'P1': True, 'P2': True, 'P3': True}
amph = {'fig-8 (s0 s1^-1)^2', 'Borromean V^3'}
for name, w in words.items():
    row = {}
    for zn, z in (('zD', zD), ('zS', zS)):
        d = sp.simplify(f(w, z) - f(mirror(w), z))
        row[zn+'_equal'] = bool(d == 0)
        row[zn+'_diff_at_q1'] = str(sp.simplify(d.subs(u, 1)))
        row[zn+'_diff_at_q=11/10'] = str(sp.N(d.subs(u, sp.sqrt(sp.Rational(11,10))), 20))
        if not d.subs(u, 1) == 0: ok['P3'] = False
        if zn == 'zS' and (d == 0) != (name in amph): ok['P1'] = False
        if zn == 'zD' and name in amph and d == 0: ok['P2'] = False
    res[name] = row
    print(name, row)
# P4: trefoil ratio
w = words['trefoil s0^3 s1']
r4 = sp.simplify(f(mirror(w), zD)/f(w, zD))
print('trefoil f(mirror)/f at zD =', sp.factor(r4))
print('predictions held:', ok)
json.dump({'results': res, 'predictions_held': ok, 'trefoil_ratio_zD': str(sp.factor(r4)),
           'scope': '(a) exact, no measured input, nothing wired'},
          open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'chirality-audit.witness.json'), 'w'), indent=1)
