"""Oscillator-orbit contact pair element; trials fixed in PREREGISTRATION_ORBIT.md. Diagnostic only."""
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB
from qou_substrate.witness import q0_stamped
import sys, os, json, itertools
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.abspath(os.path.join(HERE, "..", "..")))
import _path_bridge  # noqa: E402, F401
import sympy as sp
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
from q_parameter import q_at
from codata_constants import M_E_MEV
prev = json.load(open(os.path.join(HERE, "pairing-scale.witness.json")))
q = q_at(85)
y11 = q**2/(q**2+1)**2; th = (q**2-q**-2)/(q**2+q**-2)
x = sp.symbols("x", real=True)
def psi2_poly(n):  # psi_n^2 * sqrt(pi) 2^n n! = H_n(x)^2 e^{-x^2}  (b=1)
    return sp.hermite(n, x)**2 / (2**n * sp.factorial(n))
_J = {}
def J(m, n):  # int psi_m^2 psi_n^2 dx * sqrt(2 pi) (b=1), exact algebraic: psi_n^2 = p_n e^{-x^2}/sqrt(pi)
    key = (min(m, n), max(m, n))
    if key not in _J:
        val = sp.integrate(sp.expand(psi2_poly(m)*psi2_poly(n))*sp.exp(-2*x**2), (x, -sp.oo, sp.oo))  # includes sqrt(pi/2)*...
        _J[key] = sp.nsimplify(sp.simplify(val/ sp.pi * sp.sqrt(2*sp.pi)))  # rational * 1 after normalisation (J*sqrt(2pi))
    return _J[key]
def shell_orbits(k): return [(a, b, k-a-b) for a in range(k+1) for b in range(k+1-a)]
def I_mean(k):
    orb = shell_orbits(k); tot = 0; diag = 0
    for a in orb:
        for b in orb:
            v = J(a[0], b[0])*J(a[1], b[1])*J(a[2], b[2]); tot += v
            if a == b: diag += v
    n = len(orb)
    return sp.Rational(tot)/n**2, sp.Rational(diag)/n   # in units (2 pi)^{-3/2} b^-3
def shell_info(A):
    cap_c = 0; k = 0; S = 0; filled_species = 0; n = mp.mpf(A)/2
    while True:
        cap = (k+1)*(k+2)
        if cap_c + cap >= n: S += 2*(n-cap_c)*(k+1.5); return k, S
        S += 2*cap*(k+1.5); cap_c += cap; k += 1
mpi, mN = mp.mpf("139.57"), mp.mpf("938.690")
tgt = {b: mp.mpf(prev["target_Delta3_median"][str(b)]) for b in [(17,56),(57,150),(151,400)]}
ame = json.load(open(os.path.join(HERE, "..", "..", "data", "ame2020.json")), parse_float=str)["entries"]
Bm = {(int(e["Z"]), int(e["N"])): 1 for e in ame if int(e["A"]) >= 4 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None}
_pa = [Z+N for (Z, N) in Bm if (N % 2 == 1 and (Z, N-1) in Bm and (Z, N+1) in Bm) or (Z % 2 == 1 and (Z-1, N) in Bm and (Z+1, N) in Bm)]
def _med(lo, hi):
    v = sorted(a for a in _pa if lo <= a <= hi); return v[len(v)//2]
Am = {b: _med(*b) for b in [(17,56),(57,150),(151,400)]}
assert J(0, 0) == 1 and J(0, 1) == sp.Rational(1, 2), (J(0,0), J(0,1))
import re
# bands' median A: reuse those printed implicitly; recompute from the AME points would repeat prior code, so read the medians
# stored by the first probe if present
for b in Am: pass
res = {"trials": {}, "slopes": {}}
rows = {}
for eps_name, eps in (("eps_0.449", mp.mpf("0.449")), ("eps_L_1.7955", mp.mpf("1.7955"))):
    for tr in ("D1", "D2", "D3", "D4"):
        vals = []
        for b, A in Am.items():
            k, S = shell_info(A); Om = (k+1)*(k+2)//2
            hw = mpi**2*S/(mN*mp.mpf("0.6")*mp.mpf(A)**(mp.mpf(5)/3))   # MeV, lambda_pi = 1 units: b^2 = mpi^2/(mN hw)
            b2 = mpi**2/(mN*hw); bb3 = b2**mp.mpf("1.5")
            Imean, Idiag = I_mean(k)
            _r = Idiag if tr == "D4" else Imean
            I = mp.mpf(_r.p)/_r.q*(2*mp.pi)**mp.mpf("-1.5")/bb3
            D = mp.mpf("0.5")*Om*eps*(4*mp.pi/3)*I
            D *= {"D1": 1, "D2": y11, "D3": th, "D4": 1}[tr]
            vals.append((A, D, D/tgt[b]))
        slope = mp.log(vals[2][1]/vals[0][1])/mp.log(mp.mpf(vals[2][0])/vals[0][0])
        ok = all(mp.mpf("0.5") <= v[2] <= 2 for v in vals) and mp.mpf("-0.40") <= slope <= mp.mpf("-0.15")
        res["trials"][f"{tr}@{eps_name}"] = {"ratio_to_target": [mp.nstr(v[2], 6) for v in vals], "slope": mp.nstr(slope, 6), "passes": ok}
res["bands_A"] = {str(k): v for k, v in Am.items()}
res["D1_over_T1_check_0.449"] = None
_stamped = q0_stamped(res, "proton")
_WB.stamp_staleness_metadata(_stamped, script_path=__file__, engine=None)
print(json.dumps(res, indent=1, default=_mpf_strict_json_default)); json.dump(_stamped, open(os.path.join(HERE, "orbit-pair.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
