"""N12 / O1 round 2, probe A: exact divisors of the C5-eigendifferentials of Bring's curve.

PREREGISTRATION (written 2026-12-18 before the first run).
Claim (A): for rho = (x_k -> x_{k+1}), P_a = (zeta^{ak})_k and omega_j = sum_k zeta^{-jk} x_k,
    ord_{P_a} omega_j = (j * a^{-1} mod 5) - 1      (j, a in {1,2,3,4}),
and div(omega_j) = sum_a ((j a^{-1} mod 5) - 1) P_a exactly (no zeros off the fixed points).
Method (all exact, over Q and Q[z]/Phi_5):
 1. Substitute x_k = sum_{b=1..4} u_b z^{bk} and reduce mod Phi_5(z): expect
    sum x = 0,  sum x^2 = 10 (u1 u4 + u2 u3),  sum x^3 = 15 (u1^2 u3 + u1 u2^2 + u2 u4^2 + u3^2 u4),
    and omega_j = 5 u_j.  So Bring's curve is G2 = G3 = 0 in P^3_u (a model over Q),
    P_a is the coordinate point e_a and omega_j is the coordinate form u_j.
 2. Exact local power series at each e_a (u_a = 1, the two other coordinates solved as series
    in a local parameter, coefficients in Q) up to order 8; read off ord_{e_a} u_j.
 3. Check the four orders for each j sum to 6 = deg K, so the divisor has no other support.
Pass = the 16 orders equal the closed form and each row sums to 6.  Fail = any mismatch.
Proof independent of the computation (recorded in the round-2 report): rho acts on T_{P_a}C by zeta^a
(tangent direction e_{2a} modulo e_a), f = omega_j/omega_a is regular at P_a with f o rho =
zeta^{j-a} f, so zeta^{a n} = zeta^{j-a}, n = ord, giving n = j a^{-1} - 1 mod 5; these residues
are {0,1,2,3} (sum 6 = deg K) so the orders equal the residues.
"""
import sympy as sp, json, sys
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-rlqb)
z = sp.Symbol('z'); Phi5 = sp.Poly(z**4 + z**3 + z**2 + z + 1, z)
u = sp.symbols('u1:5')
x = [sum(u[b-1]*z**(b*k) for b in range(1, 5)) for k in range(5)]
def red(e):
    P = sp.Poly(sp.expand(e), z)
    return sp.expand(P.rem(Phi5).as_expr())
G2 = u[0]*u[3] + u[1]*u[2]
G3 = u[0]**2*u[2] + u[0]*u[1]**2 + u[1]*u[3]**2 + u[2]**2*u[3]
res = {}
res['p1'] = red(sum(x)) == 0
res['p2'] = sp.expand(red(sum(t**2 for t in x)) - 10*G2) == 0
res['p3'] = sp.expand(red(sum(t**3 for t in x)) - 15*G3) == 0
res['omega_j_eq_5u_j'] = all(sp.expand(red(sum(z**((-j*k) % 5)*x[k] for k in range(5))) - 5*u[j-1]) == 0
                             for j in range(1, 5))
# multiplicative automorphisms u_b -> u_{mb}
def act(m, f):
    return sp.expand(f.subs({u[b-1]: sp.Symbol(f'w{(m*b) % 5}') for b in range(1, 5)}, simultaneous=True)
                     .subs({sp.Symbol(f'w{c}'): u[c-1] for c in range(1, 5)}))
res['mult_automorphisms_preserve_model'] = all(act(m, G2) == sp.expand(G2) and act(m, G3) == sp.expand(G3)
                                               for m in range(1, 5))
# exact local series at e_a: fixed point coordinates, choose a local parameter among the others
N = 9
s = sp.Symbol('s')
def local_orders(a):
    # coordinates: u_a = 1; parameter = u_{2a} (the tangent direction is e_{2a} in x-space, which is
    # the coordinate u_{2a} in the u-model); solve the remaining two coordinates by fixed-point iteration
    idx = {b: None for b in range(1, 5)}
    others = [b for b in range(1, 5) if b not in (a, (2*a) % 5)]
    sub = {u[a-1]: 1, u[(2*a) % 5 - 1]: s}
    unk = [u[b-1] for b in others]
    # Jacobian of (G2,G3) wrt unk at the point must be invertible: then series solution is unique
    F = sp.Matrix([G2, G3]).subs(sub)
    Jm = F.jacobian(unk).subs({v: 0 for v in unk}).subs(s, 0)
    assert Jm.det() != 0, (a, Jm)
    sol = {v: sp.Integer(0) for v in unk}
    Jinv = Jm.inv()
    for _ in range(N + 1):   # Newton with frozen Jacobian: gains >= 1 order per step
        r = F.subs(sol)
        corr = Jinv * r
        sol = {v: sp.series(sp.expand(sol[v] - corr[i]), s, 0, N + 1).removeO() for i, v in enumerate(unk)}
    chk = [sp.series(sp.expand(e), s, 0, N + 1).removeO() for e in F.subs(sol)]
    assert all(c == 0 for c in chk), chk
    pt = {**{u[a-1]: sp.Integer(1), u[(2*a) % 5 - 1]: s}, **sol}
    out = {}
    for j in range(1, 5):
        e = sp.Poly(sp.expand(pt[u[j-1]]), s)
        out[j] = min(m[0] for m in e.monoms()) if not e.is_zero else None
    return out, {str(k): str(v) for k, v in pt.items()}
orders = {}; series = {}
for a in range(1, 5):
    orders[a], series[a] = local_orders(a)
closed = {a: {j: (j*pow(a, -1, 5)) % 5 - 1 for j in range(1, 5)} for a in range(1, 5)}
res['orders_match_closed_form'] = all(orders[a][j] == closed[a][j] for a in range(1, 5) for j in range(1, 5))
res['row_sums_eq_6'] = {j: sum(orders[a][j] for a in range(1, 5)) for j in range(1, 5)}
res['divisor_supported_on_fixed_points'] = all(v == 6 for v in res['row_sums_eq_6'].values())
res['orders_ord_Pa_omega_j'] = {f'a={a}': orders[a] for a in range(1, 5)}
res['local_series_at_e1_to_order_9'] = series[1]
res['pass'] = all([res['p1'], res['p2'], res['p3'], res['omega_j_eq_5u_j'], res['orders_match_closed_form'],
                   res['divisor_supported_on_fixed_points'], res['mult_automorphisms_preserve_model']])
json.dump(_WB.stamp_staleness_metadata(q0_stamped(res, "independent", 'exact algebra on the Bring curve (sympy/flint); reads no q0'), script_path=__file__, engine="sympy", q0_anchor=False), open(sys.argv[1] if len(sys.argv) > 1 else 'bring-c5-orders-exact.witness.json', 'w'), indent=1, default=str)
print(json.dumps({k: v for k, v in res.items() if k != 'local_series_at_e1_to_order_9'}, indent=1, default=str))
