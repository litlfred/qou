"""Exact checks for 2027-01-02-what-the-photon-sees.md. [k] is the closed value of k - 1 symmetric strands."""
import sympy as sp
q = sp.symbols('q')
nb = lambda n: sum(q**(n-1-2*i) for i in range(n))
for a in range(0, 11):
    for b in range(a, 11):       # all inner edges x in V_a x V_b
        assert sp.expand(sum(nb(x+1) for x in range(b-a, a+b+1, 2))-nb(a+1)*nb(b+1)) == 0
print('sum over the inner edge x of [x+1]/([a+1][b+1]) = 1, a, b <= 10')
for b in range(1, 14): assert sp.expand(nb(b)+nb(b+2)-nb(2)*nb(b+1)) == 0
print('b strands and one V: [b]/([2][b+1]) + [b+2]/([2][b+1]) = 1, b <= 13')
for n in range(2, 13): assert sp.expand(nb(n)*nb(n+1)-nb(2)) != 0
print('the single edge V keeps [2]/([n][n+1]), not 1, n = 2..12')
