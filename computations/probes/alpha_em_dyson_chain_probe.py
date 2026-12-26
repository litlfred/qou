"""80-dps probe: Form B as a Dyson chain; full vs truncated ladder; Delta_B3 integral form.
No measured value enters any computed quantity; CODATA appears only in the final
comparison remark."""
import sys
import pathlib; sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[2] / "tools/qou-substrate/python"))
import mpmath as mp
from qou_substrate.constants import q_at
from qou_substrate.precision import set_compute_dps
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
from exact_algebraic import certified_real_root, schwinger_branch  # noqa: E402
set_compute_dps(80)
q = mp.mpf(q_at(80))
def qi(n): return (q**n - q**-n)/(q - 1/q)
T0 = q*qi(9)*qi(10); z = mp.mpf(2)/(3*mp.pi); T = T0 + z
H = qi(2)/(8*mp.pi); h = q - 1/q; h2 = h*h
# Form B (truncated ladder)
# certified root of the fixed-point cubic, branch continuing 1/T (exact_algebraic, sdx8)
aB = schwinger_branch(T, H, h2, 1)
# full ladder Pi_loop = H a/(1+h2 a)
# 1/a = T + H a/(1 + h2 a)  <=>  (T h2 + H) a^2 + (T - h2) a - 1 = 0; certified root near 1/T
_eF = 4*abs(H)/T**2 + 4*h2/T
aF = certified_real_root([T*h2 + H, T - h2, -1], (1 - _eF)/T, (1 + _eF)/T)
a0 = 1/T0
PiB = z + aB*H*(1 - h2*aB)
dyson = a0/(1 + a0*PiB)
# Direct geometric series sum_{n>=0} a0 (-a0 PiB)^n with proved tail bound <= a0 |a0 PiB|^{N+1} / (1 - |a0 PiB|).
_tol_s = mp.mpf(10) ** (-(mp.mp.dps + 5))
_r_geo = -a0 * PiB
_ar_geo = abs(_r_geo)
geo = mp.mpf(0)
_term_geo = a0
while True:
    geo += _term_geo
    _term_geo *= _r_geo
    if abs(_term_geo) / (1 - _ar_geo) < _tol_s:
        break
x = q**-2
dB3 = mp.zeta(3) - mp.polylog(3, x)
# Direct series sum_{n>=1} (1 - x^n)/n^3 = zeta(3) - sum_{n>=1} x^n / n^3,
# with proved tail bound <= x^{N+1} / ((N + 1)^3 (1 - x)) for 0 < x < 1.
_sum_li3 = mp.mpf(0)
_xn = x
_n_li3 = 1
while True:
    _sum_li3 += _xn / (_n_li3 ** 3)
    _n_li3 += 1
    _xn *= x
    if _xn / ((_n_li3 ** 3) * (1 - x)) < _tol_s:
        break
dB3_series = mp.zeta(3) - _sum_li3
dB3_int = mp.quad(lambda t: mp.polylog(2, t)/t, [x, 1])
dB3_prop = mp.quad(lambda s: mp.polylog(2, mp.e**-s), [0, 2*mp.log(q)])
# Form C
c2C = H*dB3/(8*mp.pi)
# 1/a = T + aH(1 - h2 a) + c2C a^2 is the Schwinger cubic with c = h2 - c2C/H
aC = schwinger_branch(T, H, h2 - c2C/H, 1)
out = {
 "q0": q, "T_tree": T0, "zero_mode": z, "H": H, "h2": h2,
 "invalpha_formB": 1/aB, "invalpha_fullLadder": 1/aF,
 "fullLadder_minus_formB": 1/aF - 1/aB,
 "trunc_remainder_exact": H*h2**2*aB**3/(1+h2*aB),
 "a0_Pi_formB": a0*PiB, "dyson_minus_alpha": dyson - aB, "geom_minus_alpha": geo - aB,
 "dB3": dB3, "dB3_series_minus": dB3_series - dB3, "dB3_int_minus": dB3_int - dB3,
 "dB3_propertime_minus": dB3_prop - dB3,
 "c2_formC": c2C, "invalpha_formC": 1/aC,
 "twoLog_q": 2*mp.log(q),
}
for k, v in out.items(): print(f"{k:24s} {mp.nstr(v, 30)}")
# --- comparison remark only (not used above) ---
codata = mp.mpf("137.035999177")
for k in ("invalpha_formB", "invalpha_fullLadder", "invalpha_formC"):
    print("REMARK", k, "ppb vs CODATA-2022:", mp.nstr((out[k]-codata)/codata*1e9, 6))
