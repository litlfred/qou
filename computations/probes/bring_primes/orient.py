"""Exact check of the sense of rotation of x = a a b ā b̄ and y = a b ā b̄ at the real place phi.

Representation of A = (-1, phi): i -> (0 -1; 1 0), j -> diag(s, -s), k = ij -> (0 s; s 0), s = sqrt(phi) > 0.
w + x i + y j + z k -> (w + y s, -x + z s; x + z s, w - y s). For an elliptic g with trace 2w > 0 and lower-left
entry c, g'(z0) = (c z0 + d)^(-2) with Re(c z0 + d) = w > 0 and Im = c Im z0, so g turns counterclockwise by
2 arccos(w / sqrt(nrd)) exactly when c < 0. All arithmetic is exact: Z[phi] integers, signs decided by squaring.
"""
from fractions import Fraction as F
exec(open('q8.py').read().split("print('nrd a,b'")[0])
inv = lambda w: ''.join(c.swapcase() for c in reversed(w))
def sgn_q5(p, q):  # sign of p + q sqrt5, p, q rational
    if p >= 0 and q >= 0: return (p > 0 or q > 0) and 1 or 0
    if p <= 0 and q <= 0: return -1
    return (1 if p * p > 5 * q * q else -1) if p > 0 else (1 if 5 * q * q > p * p else -1)
def phi_to_q5(x):  # a + b phi = (a + b/2) + (b/2) sqrt5
    a, b = x; return (F(a) + F(b, 2), F(b, 2))
def sgn_phi(x): return sgn_q5(*phi_to_q5(x))
def sgn_u_plus_v_s(u, v):  # u + v sqrt(phi), u, v in Z[phi]
    su, sv = sgn_phi(u), sgn_phi(v)
    if su >= 0 and sv >= 0: return 1 if (su or sv) else 0
    if su <= 0 and sv <= 0: return -1
    d = s(m(u, u), n(m(P, m(v, v))))  # u^2 - phi v^2
    return su * sgn_phi(d) if sgn_phi(d) != 0 else 0
for name, w in [('x', 'aabAB'), ('y', 'abAB'), ('xy', 'aabABabAB')]:
    q = W(w); nr = W(w + inv(w))[0]
    sign_tr = sgn_phi(q[0])
    c = sgn_u_plus_v_s(q[1], q[3]) * sign_tr
    print(name, 'trace sign', sign_tr, 'normalised lower-left sign', c,
          '->', 'counterclockwise' if c < 0 else ('clockwise' if c > 0 else 'half-turn or degenerate'))
