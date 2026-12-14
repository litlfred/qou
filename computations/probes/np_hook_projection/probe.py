"""n–p second-order remainder on the (2,1) hook block. Preregistration: PREREGISTRATION.md (8d7707c8e).
sympy exact; numbers at the proton pin with set_compute_dps(). CODATA: comparison only."""
import json
import pathlib
import sys

import mpmath as mp
import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent
COMP = next(p for p in HERE.parents if p.name == "computations")
sys.path.insert(0, str(COMP))
import derived_masses as dm  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps()
q, l = sp.symbols("q ell", positive=True)
qi = 1 / q
h = q - qi
three = q**2 + 1 + qi**2
two = q + qi
T = q**2 / (2 * q - 1)
P = q**12 - 3 * q**10 + 3 * q**8 - 5 * q**6 + 3 * q**4 - 3 * q**2 + 1
t = -P / q**6  # plain trace of V^3 on a nucleon weight space (main)

# 2-dim (2,1) representation of PR #14113
a = sp.Matrix([[q, 1], [0, -qi]])
b = sp.Matrix([[-qi, 0], [1, q]])
V = a * b.inv()
chi21 = sp.simplify((V**3).trace())
out = {"chi21_V3": str(sp.factor(chi21)),
       "chi21_eq_2_minus_h4_[3]": sp.simplify(chi21 - (2 - h**4 * three)) == 0,
       "chi21_eq_t_minus_1": sp.simplify(chi21 - (t - 1)) == 0,
       "3chi21_minus_2t": str(sp.factor(sp.simplify(3 * chi21 - 2 * t)))}

# Hook idempotent in the 8-dim Jimbo model is not needed for H1: for any trace tau,
# tau(e X)/tau(e) = chi21(X)/2 because e A e is a 2x2 matrix block. Checked here on the
# regular-type functional tr_M = y3 chi3 + y21 chi21 under convention D.
z = q**3 / (q**2 + 1)
y3, y21 = sp.symbols("y3 y21")
sol = sp.solve([y3 + 2 * y21 - 1, q * y3 + h * y21 - z], [y3, y21], dict=True)[0]
out["D_y21"] = str(sp.factor(sol[y21]))
out["D_y3"] = str(sp.factor(sol[y3]))
out["D_y21_times_[2]^2"] = str(sp.simplify(sol[y21] * two**2))

wired = two * q**2 * (t / 3) * T
readings = {
    "wired": wired,
    "H1_per_state_hook": two * q**2 * (chi21 / 2) * T,
    "H2_markov_share": two * q**2 * (chi21 / 2) * (4 * sol[y21]) * T,
    "H3_mixed_inverse_decoy": two * q**2 * (chi21 / 2) / (4 * sol[y21]) * T,
}
ser = {}
for k, e in readings.items():
    s = sp.series(sp.log((e / wired).subs(q, sp.exp(l))), l, 0, 6).removeO()
    ser[k] = str(sp.expand(s))
out["log_ratio_to_wired_series_ell"] = ser

# H4: Form B second-row readout on the block
out["H4_chi21_sigma"] = str(sp.simplify(a.trace()))
out["H4_chi21_sigma_inv"] = str(sp.simplify(a.inv().trace()))
out["H4_ratio"] = str(sp.simplify(a.trace() / a.inv().trace()))

q0 = dm._q_0()
me = dm.M_E_MEV
TARGET = mp.mpf("1.29333205")
L = mp.log(q0)
out["q0"] = mp.nstr(q0, 15)
out["ln_F_need_over_ell2"] = None
nums = {}
for k, e in readings.items():
    v = me * sp.lambdify(q, e, "mpmath")(q0)
    nums[k] = {"m_n_minus_m_p_MeV": mp.nstr(v, 10), "vs_target_pct": mp.nstr((v / TARGET - 1) * 100, 6)}
out["cells"] = nums
wv = me * sp.lambdify(q, wired, "mpmath")(q0)
out["ln_F_need_over_ell2"] = mp.nstr(mp.log(TARGET / wv) / L**2, 6)
hits = [k for k, v in nums.items() if k != "wired" and abs(mp.mpf(v["vs_target_pct"])) < mp.mpf("0.1")]
out["hits_within_0.1pct"] = hits
for k, v in out.items():
    print(k, v)
(HERE / "result.json").write_text(json.dumps(out, indent=1, default=str) + "\n")
