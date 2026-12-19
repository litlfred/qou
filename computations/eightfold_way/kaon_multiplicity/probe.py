import sympy as sp
q = sp.symbols('q', positive=True)
qi = lambda n: sp.cancel((q**n - q**-n)/(q - 1/q))
T = sp.cancel(qi(3)*qi(4)); r = sp.cancel(2*T - 1)
print('R1 check (1+r)/2 == [3][4]:', sp.cancel((1 + r)/2 - T) == 0, '; r at q=1 =', r.subs(q, 1))
d3 = lambda b1, b2: sp.cancel(qi(b1+1)*qi(b2+1)*qi(b1+b2+2)/qi(2))
irr = [(a, (b1, b2), (c1, c2)) for a in range(4) for b1 in range(4) for b2 in range(4)
       for c1 in range(4) for c2 in range(4) if a+b1+b2+c1+c2 <= 3]
dq = {x: sp.cancel(qi(x[0]+1)*d3(*x[1])*d3(*x[2])) for x in irr}
pr = [(x, y) for x in irr for y in irr if sp.cancel(dq[x]/dq[y] - r) == 0]
pk = [(x, y) for x in irr for y in irr if sp.cancel((1 + dq[x]/dq[y])/2 - T) == 0]
print('R2 pairs with ratio r_q:', len(pr), 'of', len(irr)**2, pr[:4])
print('R2 pairs with (1+ratio)/2 = [3][4]:', len(pk), 'of', len(irr)**2, pk[:4])
