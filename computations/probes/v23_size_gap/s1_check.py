import json, mpmath as mp
from sympy import sympify, symbols, series, log, Rational, simplify, factor, Poly
q, h = symbols('q h')
R = json.load(open(__import__('pathlib').Path(__file__).parent / 's1-channel-ratios.result.json')); r0 = sympify(R['0']); r1 = sympify(R['1'])
W = json.load(open(__import__('pathlib').Path(__file__).parents[1] / 'edge_isospin_channels/edge-isospin-channels.witness.json'))
mp.mp.dps = 60
q0 = mp.mpf(W['q0']); row = W['edge']['V(2)^3 [ruled B]']
for T, r in ((0, r0), (1, r1)):
    v = mp.mpf(str(r.evalf(80, subs={q: sympify(W['q0'])})))
    print(T, mp.nstr(v, 45), 'diff', mp.nstr(abs(v - mp.mpf(row[f'r_{T}'])), 3))
ratio = simplify(r0 / r1)
s = series(log(ratio.subs(q, 1 + h)), h, 0, 7).removeO()
print('ln(r0/r1) =', s)
print('r0 at q=1:', r0.subs(q, 1), ' r1 at q=1:', r1.subs(q, 1))
print('1-r0 series:', series((1 - r0).subs(q, 1 + h), h, 0, 6))
print('1-r1 series:', series((1 - r1).subs(q, 1 + h), h, 0, 6))
dw = mp.log(mp.mpf(row['r_0']) / mp.mpf(row['r_1']))
print('Dw(q0) =', mp.nstr(dw, 20), ' h0 =', mp.nstr(q0 - 1, 20))
