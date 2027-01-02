#!/usr/bin/env python3
"""Pick a natural point on the degree-8 solution line and verify the whole associator.

Usage: python3 even_associator.py 8 even_associator_N8.json   (about 4 minutes)
       python3 natural_choice.py even_associator_N8.json even_natural_associator_deg8.json

Natural (Alekseev–Podkopaeva–Ševera, arXiv:1002.2331): the degree-n coefficients of Phi have
denominators dividing D(n) = prod_{p <= n+1} p^{b_p(n)}, b_p(n) = floor((p n - (p-1))/(p-1)^2).
Degree-8 solutions form a line psi_8 = part + t * null (grt_1 direction). Scans t = a/den by
increasing den, keeps the natural t of least height, then checks pentagon, hexagon and inversion
exactly modulo degree 9. Exact rationals throughout; no floating point, no fitting.
"""
import json, sys
from fractions import Fraction as Fr

def _int_gcd(a: int, b: int) -> int:
    a, b = abs(a), abs(b)
    while b:
        a, b = b, a % b
    return a


def lcm(*args: int) -> int:
    out = 1
    for a in args:
        a = abs(a)
        if a == 0:
            return 0
        out = out // _int_gcd(out, a) * a
    return out
IN, OUT = sys.argv[1], sys.argv[2]
sys.argv = [sys.argv[0]]
import even_associator as E

def b(p, n): return (p * n - (p - 1)) // (p - 1) ** 2
def primes(m): return [p for p in range(2, m + 1) if all(p % q for q in range(2, p))]
def D(n):
    r = 1
    for p in primes(n + 1): r *= p ** b(p, n)
    return r

d = json.load(open(IN))
lw8 = E.lyndon(8)
null = [Fr(x) for x in d['psi_lyndon']['8']['null'][0]]
part8 = [Fr(x) for x in d['psi_lyndon']['8']['coeffs']]

def build_psi(t):
    psi = {}
    for n, rec in d['psi_lyndon'].items():
        n = int(n)
        if 'coeffs' not in rec: continue
        x = [Fr(c) for c in rec['coeffs']]
        if n == 8: x = [a + t * c for a, c in zip(part8, null)]
        for wv, c in zip(E.lyndon(n), x):
            if c:
                for w, v in E.lyndon_bracket(wv).items(): psi[w] = psi.get(w, 0) + c * v
    return {w: c for w, c in psi.items() if c}

phi0 = E.fa_exp(build_psi(Fr(0)), 8)
Nv = {}
for wv, c in zip(lw8, null):
    if c:
        for w, x in E.lyndon_bracket(wv).items(): Nv[w] = Nv.get(w, 0) + c * x
words = [w for w in set(phi0) | set(Nv) if len(w) == 8]
def natural(t):
    return all(((phi0.get(w, 0) + t * Nv.get(w, 0)) * D(8)).denominator == 1 for w in words)
best = None
for den in range(1, 2001):
    sols = [Fr(a, den) for a in range(-3 * den, 3 * den + 1) if Fr(a, den).denominator == den and natural(Fr(a, den))]
    if sols:
        best = min(sols, key=lambda t: (abs(t.numerator), t)); break
print('natural t:', best)
psi = build_psi(best)
phi = E.fa_exp(psi, 8)
P = E.pentagon_defect(phi, 8); H = E.hexagon_defect(phi, 8)
sw = {tuple(1 - i for i in w): c for w, c in phi.items()}
inv = E.fa_add(E.fa_mul(sw, phi, 8), {(): Fr(1)}, -1)
print('defects (pentagon, hexagon, inversion):', len(P), len(H), len(inv))
assert not P and not H and not inv
out = {'convention': 'Drinfeld pentagon Phi(t12,t23+t24)Phi(t13+t23,t34)=Phi(t23,t34)Phi(t12+t13,t24+t34)Phi(t12,t23); hexagon exp((t13+t23)/2)=Phi(t13,t12)e^{t13/2}Phi(t23,t13)e^{t23/2}Phi(t12,t23); Phi=exp(psi), psi Lie, even degrees only',
       'D': {n: D(n) for n in range(1, 9)}, 'psi_lyndon_coeffs': {}, 'phi_by_degree': {}}
for n in (2, 4, 6, 8):
    rec = d['psi_lyndon'][str(n)]
    cs = [str(a + best * c) for a, c in zip(part8, null)] if n == 8 else rec['coeffs']
    out['psi_lyndon_coeffs'][n] = dict(zip(rec['lyndon'], cs))
    partn = {w: c for w, c in phi.items() if len(w) == n}
    den = 1
    for c in partn.values(): den = lcm(den, c.denominator)
    out['phi_by_degree'][n] = {'common_denominator': den, 'D(n)': D(n),
        'integer_numerators': {''.join('XY'[i] for i in w): int(c * den) for w, c in sorted(partn.items())}}
    print(n, 'common denominator', den, 'D(n)', D(n))
out['degree8_free_parameter'] = {'note': 'degree-8 solutions: a line along the grt_1 direction; natural points are t0 + (1/5)Z on the null vector below (relative to the solver particular solution)', 't0': str(best), 'null_vector_lyndon': d['psi_lyndon']['8']['null'][0]}
json.dump(out, open(OUT, 'w'), indent=1)
