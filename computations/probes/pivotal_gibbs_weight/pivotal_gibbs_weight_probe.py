#!/usr/bin/env python3
"""Exact (sympy) check: Gibbs weight p+ = (1+o)/2, o = tanh(ln q), is the normalised pivotal
(quantum-trace) weight q/[2] on the fundamental of U_q(sl2); and (1+o)^-2 = (d/(2q))^2.
Scope (a): symbolic identities only; no numerics, no CODATA. Convention flag: which of
p+ / p- carries q^{+1} swaps with g -> g^-1 (left vs right pivot)."""
import json
import sympy as sp
q = sp.symbols("q", positive=True)
o = (q**2 - 1) / (q**2 + 1)                    # tanh(ln q)
d = q + 1/q                                    # [2] = tr(g | V_1/2), g = diag(q, q^-1)
pp, pm = q/d, (1/q)/d                          # normalised pivotal weights
res = {
 "o_equals_tanh_ln_q": sp.simplify(o - sp.tanh(sp.log(q)).rewrite(sp.exp)) == 0,
 "p_plus_equals_(1+o)/2": sp.simplify(pp - (1+o)/2) == 0,
 "p_minus_equals_(1-o)/2": sp.simplify(pm - (1-o)/2) == 0,
 "p_plus_over_p_minus_equals_q2": sp.simplify(pp/pm - q**2) == 0,
 "(1+o)^-2_equals_(d/(2q))^2": sp.simplify((1+o)**-2 - (d/(2*q))**2) == 0,
 "(1+o)^-2_equals_1/(2 p+)^2": sp.simplify((1+o)**-2 - 1/(2*pp)**2) == 0,
 "q->1 limit of (1+o)^-2": str(sp.limit((1+o)**-2, q, 1)),
 "weights_sum_to_1": sp.simplify(pp + pm - 1) == 0,
 "z_D_equals_q_p_plus": sp.simplify(q**3/(q**2+1) - q*pp) == 0,
 # global dimension of Rep(U_q sl2) truncated to V_{1/2}: d d* = d^2 ; vertex count N reading gives (d/2q)^N
 "d_V_dual_equals_d_V": sp.simplify(sum(1/q if i == 0 else q for i in range(2)) - d) == 0,
}
print(json.dumps(res, indent=1))
open(__file__.replace(".py", ".out.json"), "w").write(json.dumps(res, indent=1))
