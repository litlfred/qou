"""C3 proof attempt, steps P2-P5 (preregistration in this folder, commit 8bdcd8f26).

Exact sympy on the Jimbo weight space of V^{(x)3}; no measured value enters.
"""
import json, itertools, pathlib
import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1/q
two = q + 1/q
# basis of V: index 0 = u (K = q^-1), 1 = d (K = q)   (label ruling 2026-12-05: d on K = q)
Kw = {0: 1/q, 1: q}

def Rcheck():
    """Hecke-normalised Jimbo braiding on V(x)V: (s - q)(s + 1/q) = 0."""
    R = sp.zeros(4, 4)
    idx = lambda a, b: 2*a + b
    R[idx(0,0), idx(0,0)] = q
    R[idx(1,1), idx(1,1)] = q
    R[idx(0,1), idx(1,0)] = 1
    R[idx(1,0), idx(0,1)] = 1
    R[idx(1,0), idx(1,0)] = h
    return R

R = Rcheck()
assert sp.simplify((R - q*sp.eye(4))*(R + sp.eye(4)/q)) == sp.zeros(4, 4)
I2 = sp.eye(2)
s0 = sp.kronecker_product(R, I2)
s1 = sp.kronecker_product(I2, R)
assert sp.simplify(s0*s1*s0 - s1*s0*s1) == sp.zeros(8, 8)
V = s0 * s1.inv()
V3 = sp.simplify(V**3)

states = list(itertools.product([0, 1], repeat=3))
def sector(nd):
    return [i for i, s in enumerate(states) if sum(s) == nd]
def Kweight(i):
    w = 1
    for a in states[i]:
        w *= Kw[a]
    return w

def tr_sector(M, nd, pivotal=True):
    return sp.simplify(sum((Kweight(i) if pivotal else 1) * M[i, i] for i in sector(nd)))

uud, udd = 1, 2   # number of d quarks: proton uud has one d, neutron udd has two
t_p = tr_sector(V3, uud, pivotal=False)
t_n = tr_sector(V3, udd, pivotal=False)
eps_hat = sp.simplify((tr_sector(V3, udd) - tr_sector(V3, uud)) / 3)   # per state, dim W = 3, F_colour = 1

# corpus closed form (derived_masses.eps_flavour_v3_per_state)
P = q**12 - 3*q**10 + 3*q**8 - 5*q**6 + 3*q**4 - 3*q**2 + 1
eps_flavour = (q**2 - 1)*P/(q**4*(q**2 + 1)**3)
eps_ps_corpus = (q**2 + 1)**3/(3*q**3)*eps_flavour

out = {}
out["t_p_equals_t_n"] = bool(sp.simplify(t_p - t_n) == 0)
t = sp.factor(t_p)
out["t"] = str(t)
out["t_budget_form_holds"] = bool(sp.simplify(t - (3 - h**4*(q**2 + 1 + 1/q**2))) == 0)
out["eps_hat"] = str(sp.factor(eps_hat))
out["eps_hat_matches_corpus_up_to_sign"] = str(sp.simplify(eps_hat / eps_ps_corpus))

# P2: channel identity
m_rw = two * h / q**2
out["P2_eps_over_h"] = str(sp.factor(eps_hat / h))
out["P2_eps_is_h_times_t_over_3"] = bool(sp.simplify(eps_hat - h*t/3) == 0)
out["P2_mrw_over_h"] = str(sp.factor(m_rw / h))
cell_no_tower = sp.simplify(abs(1) * eps_hat * two**2 / m_rw)
out["P2_cell_no_tower"] = str(sp.factor(cell_no_tower))
out["P2_cell_equals_2_q2_t_over_3"] = bool(sp.simplify(cell_no_tower - two*q**2*t/3) == 0)

# P3: the production functional sums the four sectors (whole-space pivotal trace), label-blind
whole = sp.simplify(sum(Kweight(i)*V3[i, i] for i in range(8)))
four = sp.simplify(sum(tr_sector(V3, k) for k in range(4)))
out["P3_four_sectors_sum_to_whole"] = bool(sp.simplify(whole - four) == 0)
out["P3_whole_space_trace"] = str(sp.factor(whole))
out["P3_production_split"] = "0 (the whole-space functional takes no sector label)"

# P4/P5: classical limits of the cell with each electron channel as denominator
m_e_cl = (q**2 + 1)*(q**4 + 1)/q**6          # [4]/q^3
m_free = (q**2 + 1)**2/q**6
out["T12b_split_holds"] = bool(sp.simplify(m_e_cl - m_rw - m_free) == 0)
lims = {}
for name, X in [("whole [4]/q^3 (literal H)", m_e_cl), ("rewrite m_rw", m_rw), ("free m_free", m_free)]:
    lims[name] = {
        "cell_at_q1_count_1": str(sp.limit(eps_hat / X, q, 1)),
        "cell_at_q1_count_[2]^2": str(sp.limit(eps_hat * two**2 / X, q, 1)),
        "order_of_zero_of_X_at_q1": int(sp.Poly(sp.numer(sp.together(X)), q).as_expr().subs(q, 1) == 0),
    }
out["P4_P5_classical_limits"] = lims
out["eps_hat_order_of_zero_at_q1"] = str(sp.limit(eps_hat/(q - 1), q, 1))

path = pathlib.Path(__file__).with_name("result.json")
path.write_text(json.dumps(out, indent=2, ensure_ascii=False) + "\n")
print(json.dumps(out, indent=2, ensure_ascii=False))
