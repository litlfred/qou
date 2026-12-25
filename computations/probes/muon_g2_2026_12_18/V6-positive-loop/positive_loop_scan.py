# Within Carl's convention delta = q + 1/q (> 0): sign of the one-cup magnetic coefficient under each readout.
import sympy as sp
q=sp.symbols('q',positive=True)
d=q+1/q
a=q
b=sp.solve(sp.Symbol('B')**2+a*sp.Symbol('B')*d+a**2,sp.Symbol('B'))
print('braid-relation solutions b (a = q):',b)
for bb in b:
    bp=sp.simplify(-bb/(a*(a+bb*d)))
    S=sp.simplify(a*bp+bb/a)          # letter sum of V (first order, per cup)
    el=sp.simplify(bb/a)              # first-order per cup of sigma_0 relative to its tree value
    rows={'Markov  (t_e/t1 = 1/d)':1/d,'spin-1/2 block (t_e/t1 = d/2)':d/2,'per cup (t_e = 1)':sp.Integer(1)}
    print(f'\nb = {bb}: letter sum S = {sp.factor(S)}  (= -d: {sp.simplify(S+d)==0})')
    for k,w in rows.items():
        mag=sp.simplify(S*w); ele=sp.simplify(el*w)
        print(f'  {k:32s} magnetic {sp.factor(mag)} -> {sp.limit(mag,q,1)};  magnetic - electric {sp.factor(sp.simplify(mag-ele))} -> {sp.limit(mag-ele,q,1)}')
