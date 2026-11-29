"""Exact: the connecting braid g = mu e^-1 is conjugate in B_3 to L = s0 s1^-1.

B_3 -> SL(2,Z): s0 -> R = [[1,1],[0,1]], s1 -> [[1,0],[-1,1]] (so s1^-1 -> L = [[1,0],[1,1]]),
kernel <Delta^4>, central, exponent sum 12. Equal SL2Z image + equal exponent sum
=> equal in B_3. Independently verified with the reduced Burau representation
(faithful on B_3), t symbolic. Integer / exact symbolic arithmetic only.
"""
import itertools
import sympy as sp

R = sp.Matrix([[1, 1], [0, 1]]); S1 = sp.Matrix([[1, 0], [-1, 1]])
Z = {(0, 1): R, (0, -1): R.inv(), (1, 1): S1, (1, -1): S1.inv()}
t = sp.symbols('t')
B0 = sp.Matrix([[-t, 1], [0, 1]]); B1 = sp.Matrix([[1, 0], [t, -t]])
Bu = {(0, 1): B0, (0, -1): B0.inv(), (1, 1): B1, (1, -1): B1.inv()}

def img(w, rep):
    M = sp.eye(2)
    for x in w:
        M = M * rep[x]
    return M

def inv(w):
    return [(i, -s) for (i, s) in reversed(w)]

s0, s1, S0, S1w = (0, 1), (1, 1), (0, -1), (1, -1)
e = [s0, s1, s0]; mu = [s0]*4 + [S1w]; tau = [s0, s0, S1w, s0, S1w]; L = [s0, S1w]
g = mu + inv(e)
print('img e  ', img(e, Z).tolist(), ' img mu ', img(mu, Z).tolist(), ' img tau', img(tau, Z).tolist())
print('img g = mu e^-1:', img(g, Z).tolist(), 'trace', img(g, Z).trace())
print('img L          :', img(L, Z).tolist(), 'trace', img(L, Z).trace())
for name, w in [('tau mu^-1', tau + inv(mu)), ('tau e^-1', tau + inv(e)), ('mu^-1 tau', inv(mu) + tau)]:
    M = img(w, Z); print(f'img {name}: {M.tolist()} trace {M.trace()}')

target = img(L, Z)
letters = [s0, s1, S0, S1w]
found = None
for n in range(0, 7):
    for c in itertools.product(letters, repeat=n):
        c = list(c)
        if img(c + g + inv(c), Z) == target:
            found = c; break
    if found is not None:
        break
print('conjugator c (SL2Z search):', found)
w = found + g + inv(found)
exp_sum = sum(s for _, s in w)
print('exponent sum of c g c^-1:', exp_sum, ' of L:', sum(s for _, s in L))
diff = (img(w, Bu) - img(L, Bu)).applyfunc(sp.simplify)
print('Burau(c g c^-1) == Burau(L) (t symbolic):', diff == sp.zeros(2))
# squares: closure of g^2 has the Alexander polynomial of 4_1
def alex(word):
    M = img(word, Bu)
    return sp.factor(sp.simplify((sp.eye(2) - M).det() * (1 - t) / (1 - t**3)))
print('Alexander(closure g^2):', alex(g + g))
