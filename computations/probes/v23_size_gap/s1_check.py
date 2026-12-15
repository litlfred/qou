import json
from pathlib import Path
from sympy import sympify, symbols, series, log, Rational, simplify
q, h = symbols('q h')
R = json.load(open(Path(__file__).parent / 's1-channel-ratios.result.json')); r0 = sympify(R['0']); r1 = sympify(R['1'])
W = json.load(open(Path(__file__).parents[1] / 'edge_isospin_channels/edge-isospin-channels.witness.json'))
q0 = Rational(W['q0']); row = W['edge']['V(2)^3 [ruled B]']   # exact rationals from the witness decimals
for T, r in ((0, r0), (1, r1)):
    v = r.subs(q, q0)                                          # exact rational value at q0
    print(T, v.evalf(45), 'diff', abs(v - Rational(row[f'r_{T}'])).evalf(3))
ratio = simplify(r0 / r1)
s = series(log(ratio.subs(q, 1 + h)), h, 0, 7).removeO()
print('ln(r0/r1) =', s)
print('r0 at q=1:', r0.subs(q, 1), ' r1 at q=1:', r1.subs(q, 1))
print('1-r0 series:', series((1 - r0).subs(q, 1 + h), h, 0, 6))
print('1-r1 series:', series((1 - r1).subs(q, 1 + h), h, 0, 6))
dw = log(ratio.subs(q, q0))                                    # exact symbol, printed only
print('Dw(q0) =', dw.evalf(20), ' h0 =', (q0 - 1).evalf(20))
