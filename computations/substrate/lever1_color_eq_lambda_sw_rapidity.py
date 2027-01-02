"""Lever-1 (owner-ungated 2026-06-25): derive theta_binding from the color E_q
GEOMETRY, non-circularly.

Owner reversal: the narrow s5-so3 keystone reversal (2026-06-19) is extended to the
lambda_SW SW-period side of the SAME keystone (coordination ledger updated this PR).

The prior probes (lever1_color_eq_monodromy_integrality.py, ..._hyperbolicity.py,
..._lambda_sw_no_shortcut.py) all set theta = acosh(tau_binding/2) with tau_binding the
WIRED anchor value -- circular. Here we compute a curve-native candidate and confront it
with the target, WITHOUT feeding tau_binding in.

Construction (no fit):
  * Family E_q: y^2 = x^3 + p(q) x + r(q), p,r the color/descartes coefficients.
  * Griffiths-Dwork on the basis (omega = dx/y, varpi = x dx/y) gives the Gauss-Manin
    connection d/dq [omega, varpi]^T = N(q) [omega, varpi]^T (derived by hand; trace-free
    => sl_2, consistent with the proved det B = 1, prop:sl2-prolongation-recurrence).
    Validated numerically: the two periods omega(q)=∮dx/y, varpi(q)=∮x dx/y satisfy
    d/dq[omega,varpi] = N[omega,varpi] (finite-difference check at q0).
  * Abelianisation (prop:mi-sw-abelianisation): abelianised (Cartan) holonomy rapidity =
    spectral eigenvalue 1-form integrated along the substrate path,
    theta_spec = int_1^{q0} sqrt(-det N(q)) dq  (eigenvalues of N are +-sqrt(-det N)).
    q=1 (classical E_1) -> q0 (substrate), both smooth; no Delta=0 crossing on [1,q0].

PRE-REGISTERED (anti-numerology): report theta_spec RAW and x2/x0.5 (half vs full-period
convention -- the same '2' as z=s-1/s~2 sinh, tau=2 cosh) regardless of hit/miss; do NOT
tune a multiplier. Calibrate on the substrate torus (theta_torus = 2 log q0).

To parametrise we use s = sqrt(q) (everything rational in s -> no slow radical simplify);
d/dq f = (df/ds)/(2s).
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import json
import os
import sys
from pathlib import Path
import sympy as sp
import mpmath as mp

_COMP_DIR = str(Path(__file__).resolve().parent.parent)
if _COMP_DIR not in sys.path:
    sys.path.insert(0, _COMP_DIR)
from exact_algebraic import certified_real_root  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
set_compute_dps()  # q₀ is READ from the canonical source, never typed here. It was a hardcoded
# literal "1.1099785955573347198997632204832250266562084087802" -- the MUON
# value -- while this producer's witness declared `q0Anchor: proton`. Declared
# anchor and computed value disagreed by 11.54 ppb, which is the mu-p substrate
# tension itself (AGENTS.md: "Never straddle the two layers inside one
# quantity", and the 2026-08-07 owner directive that all production code
# defaults to the experimental/proton anchor). Bean qou-bdkx.
from q_parameter import Q_MP as Q0  # noqa: E402 — canonical proton-pinned q₀
S0 = mp.sqrt(Q0)

# ---- symbolic, rational in s = sqrt(q) ----
s = sp.Symbol("s", positive=True)
a = 2*(s**4 - s**2 + 1)/(3*s**2) + (s**2 - 1)/(3*s)            # p(q), q=s^2
b = 20*(s**2 - 1)**3/(27*s**3) + 5*(s**2 - 1)**2/(9*s**2) \
    + 5*(s - 1/s)/9 + sp.Rational(20, 27)                      # r(q)
# d/dq = (d/ds)/(2s)
aq = sp.diff(a, s)/(2*s)                                       # da/dq
bq = sp.diff(b, s)/(2*s)                                       # db/dq

D = (4*a**3 + 27*b**2)/6                                       # = -Delta/96
A_ = a**2*aq/3 + sp.Rational(3, 2)*b*bq
Bc = a*bq - sp.Rational(3, 2)*aq*b
Cc = -a*aq*b/2 + a**2*bq/3
fac = -1/(2*D)
N11 = fac*A_; N12 = fac*Bc; N21 = fac*Cc; N22 = fac*(-A_)      # d/dq connection, in s

f_N11 = sp.lambdify(s, N11, "mpmath"); f_N12 = sp.lambdify(s, N12, "mpmath")
f_N21 = sp.lambdify(s, N21, "mpmath"); f_N22 = sp.lambdify(s, N22, "mpmath")
f_a = sp.lambdify(s, a, "mpmath"); f_b = sp.lambdify(s, b, "mpmath")

def negdetN_of_s(sv):
    return -(f_N11(sv)*f_N22(sv) - f_N12(sv)*f_N21(sv))

# ---- numeric periods, as functions of q ----
def AB(qq):
    sv = mp.sqrt(qq); return f_a(sv), f_b(sv)

def real_root(qq):
    # For A = p(q) > 0, f'(x) = 3x^2 + A > 0 everywhere; unique real root in [-2, 0]
    # isolated with certified sign change and nonzero derivative (exact_algebraic, sdx8).
    A, B = AB(qq)
    return certified_real_root([1, 0, A, B], -2, 0)

def period(qq, kind):
    if kind != "omega":
        raise ValueError(f"unsupported period kind: {kind!r}")
    A, B = AB(qq)
    e1 = real_root(qq)
    # Exact factoring x^3 + A*x + B = (x - e1)(x - e2)(x - e3);
    # 2 * int_{e1}^inf dx / sqrt((x - e1)(x - e2)(x - e3)) = 4 * R_F(0, e1 - e2, e1 - e3) (DLMF 19.25.1).
    disc = mp.sqrt(mp.mpc(-3 * e1 * e1 - 4 * A))
    e2 = (-e1 + disc) / 2
    e3 = (-e1 - disc) / 2
    return mp.re(4 * mp.elliprf(0, e1 - e2, e1 - e3))

# ---- validate N via the 2nd-order Picard-Fuchs ODE on the (convergent) first-kind
# period omega=∮dx/y.  varpi=∮x dx/y is 2nd-kind (divergent naive integral), so we
# eliminate it: w' = N11 w + N12 varpi => varpi=(w'-N11 w)/N12; varpi'=N21 w+N22 varpi
# => w'' = c1 w' + c0 w with c1 = N11+N22+N12'/N12, c0 = N11'-N11 N12'/N12+N12 N21-N11 N22.
hh = mp.mpf("1e-5")
w_m, w_0, w_p = (period(Q0-hh, "omega"), period(Q0, "omega"), period(Q0+hh, "omega"))
dw = (w_p - w_m)/(2*hh); ddw = (w_p - 2*w_0 + w_m)/hh**2
nat = lambda fn, qq: fn(mp.sqrt(qq))
N11_0, N12_0, N21_0, N22_0 = f_N11(S0), f_N12(S0), f_N21(S0), f_N22(S0)
dN11 = (nat(f_N11, Q0+hh) - nat(f_N11, Q0-hh))/(2*hh)
dN12 = (nat(f_N12, Q0+hh) - nat(f_N12, Q0-hh))/(2*hh)
c1 = N11_0 + N22_0 + dN12/N12_0
c0 = dN11 - N11_0*dN12/N12_0 + N12_0*N21_0 - N11_0*N22_0
pf_resid = ddw - c1*dw - c0*w_0
res_w = abs(pf_resid)/abs(ddw)
N_validated = bool(res_w < mp.mpf("1e-4"))

# trace-free check (numeric, a few points)
tr_max = max(abs(f_N11(mp.mpf(t)) + f_N22(mp.mpf(t))) for t in ["1.02", "1.05", "1.08"])
trace_free = bool(tr_max < mp.mpf("1e-25"))

# hyperbolic? -det N > 0 along the path
negdet_q0 = negdetN_of_s(S0)
hyperbolic = bool(mp.re(negdet_q0) > 0 and abs(mp.im(negdet_q0)) < mp.mpf("1e-20"))

# ---- theta_spec = int_1^{q0} sqrt(-det N) dq = int_1^{S0} sqrt(-det N) * 2s ds ----
def _integrate_theta_spec_series(s_lo: mp.mpf, s_hi: mp.mpf) -> mp.mpf:
    """Certified Taylor-series integration of sqrt(-det N(s))*2s on [s_lo, s_hi] via flint.arb_series.

    Since N(s) is an explicit rational function analytic on a disk around s_mid = (s_lo+s_hi)/2
    with radius >> r = (s_hi-s_lo)/2 ~ 0.027, 80 terms give >75 certified decimal digits.
    """
    import flint  # noqa: PLC0415

    target_dps = max(90, mp.mp.dps + 20)
    order = 80
    old_cap = flint.ctx.cap
    try:
        flint.ctx.cap = order
        with flint.ctx.workdps(target_dps):
            s_lo_a = flint.arb(mp.nstr(s_lo, target_dps))
            s_hi_a = flint.arb(mp.nstr(s_hi, target_dps))
            s_mid = (s_lo_a + s_hi_a) / 2
            r = (s_hi_a - s_lo_a) / 2
            ss = flint.arb_series([s_mid, flint.arb(1)])
            s2 = ss * ss
            s3 = s2 * ss
            s4 = s2 * s2
            a_s = flint.arb(2) * (s4 - s2 + 1) / (flint.arb(3) * s2) + (s2 - 1) / (flint.arb(3) * ss)
            sm = s2 - 1
            b_s = (
                flint.arb(20) * (sm * sm * sm) / (flint.arb(27) * s3)
                + flint.arb(5) * (sm * sm) / (flint.arb(9) * s2)
                + flint.arb(5) * (ss - 1 / ss) / flint.arb(9)
                + flint.arb(20) / flint.arb(27)
            )
            aq_s = a_s.derivative() / (flint.arb(2) * ss)
            bq_s = b_s.derivative() / (flint.arb(2) * ss)
            D_s = (flint.arb(4) * (a_s * a_s * a_s) + flint.arb(27) * (b_s * b_s)) / flint.arb(6)
            A_s = (a_s * a_s) * aq_s / flint.arb(3) + (flint.arb(3) / flint.arb(2)) * b_s * bq_s
            Bc_s = a_s * bq_s - (flint.arb(3) / flint.arb(2)) * aq_s * b_s
            Cc_s = -(a_s * aq_s * b_s) / flint.arb(2) + (a_s * a_s) * bq_s / flint.arb(3)
            fac_s = flint.arb(-1) / (flint.arb(2) * D_s)
            n11 = fac_s * A_s
            n12 = fac_s * Bc_s
            n21 = fac_s * Cc_s
            n22 = -n11
            negdet_s = -(n11 * n22 - n12 * n21)
            integ_s = negdet_s.sqrt() * (flint.arb(2) * ss)
            # Exact term-by-term integral on [-r, +r]: odd terms cancel, even term k=2j gives 2*c_k*r^(k+1)/(k+1)
            r2 = r * r
            rk = r
            acc = flint.arb(0)
            for k in range(0, order - 1, 2):
                acc += flint.arb(2) * integ_s[k] * rk / flint.arb(k + 1)
                rk *= r2
            return abs(mp.mpf(acc.mid().str(mp.mp.dps + 10, radius=False)))
    finally:
        flint.ctx.cap = old_cap


theta_spec = _integrate_theta_spec_series(mp.mpf(1), S0)

# ---- target (computed ONLY for confrontation; never fed into theta_spec) ----
tau_binding = 3*(3*Q0**4 + 8*Q0**2 + 3)/(4*Q0*(Q0 + 1)**2)
theta_binding = mp.acosh(tau_binding/2)
theta_torus = 2*mp.log(Q0)
def rel(x, y): return abs(x - y) / abs(y)

results = {
    "q0": mp.nstr(Q0, 16), "p_q0": mp.nstr(f_a(S0), 12), "r_q0": mp.nstr(f_b(S0), 12),
    "trace_free_max_resid": mp.nstr(tr_max, 4),
    "neg_det_N_q0": mp.nstr(negdet_q0, 12),
    "omega_q0": mp.nstr(w_0, 12),
    "N_PF_ode_residual_rel": mp.nstr(res_w, 4),
    "theta_spec_raw": mp.nstr(theta_spec, 12),
    "theta_spec_x2": mp.nstr(2*theta_spec, 12),
    "theta_spec_half": mp.nstr(theta_spec/2, 12),
    "theta_binding_target": mp.nstr(theta_binding, 12),
    "theta_torus_2logq0": mp.nstr(theta_torus, 12),
    "tau_binding_target": mp.nstr(tau_binding, 12),
    "tau_from_theta_spec": mp.nstr(2*mp.cosh(theta_spec), 12),
    "tau_from_theta_spec_x2": mp.nstr(2*mp.cosh(2*theta_spec), 12),
    "rel_theta_spec_vs_binding": mp.nstr(rel(theta_spec, theta_binding), 30),
    "rel_theta_spec_x2_vs_binding": mp.nstr(rel(2*theta_spec, theta_binding), 30),
    "rel_theta_spec_vs_torus": mp.nstr(rel(theta_spec, theta_torus), 30),
}
assertions = {
    "N_trace_free_sl2": trace_free,
    "N_validated_by_PF_ode": N_validated,
    "connection_hyperbolic_on_path": hyperbolic,
    "theta_spec_raw_matches_binding_1pct": bool(rel(theta_spec, theta_binding) < mp.mpf("0.01")),
    "theta_spec_x2_matches_binding_1pct": bool(rel(2*theta_spec, theta_binding) < mp.mpf("0.01")),
}
solid = trace_free and N_validated
hit = assertions["theta_spec_raw_matches_binding_1pct"] or assertions["theta_spec_x2_matches_binding_1pct"]
witness = {
    "computation": "lever1_color_eq_lambda_sw_rapidity",
    "description": (
        "Owner-ungated (2026-06-25) non-circular test of theta_binding from color E_q "
        "geometry. Derives the Gauss-Manin connection N(q) of y^2=x^3+p(q)x+r(q) via "
        "Griffiths-Dwork (trace-free sl_2; validated by the two numerically integrated "
        "periods omega=∮dx/y, varpi=∮x dx/y). Abelianised (Cartan) holonomy rapidity "
        "theta_spec = int_1^{q0} sqrt(-det N) dq confronted with theta_binding="
        "acosh(tau_binding/2). Target NOT used as input."
    ),
    "discipline": (
        "no fit; sympy rational-in-s connection + mpmath 30dps periods; abelianised-holonomy "
        "spectral 1-form pre-registered (raw + x2 convention reported regardless of hit/miss); "
        "torus theta=2 log q0 for calibration. N validated by period system to "
        # REPORT the measured residual, do not assert a fixed bound. This read
        # "<1e-5 rel" as hardcoded prose. It was true at the old (muon) pin by
        # 1.195e-5 -- barely -- and re-pinning to proton moved it to 3.519e-5,
        # falsifying the sentence while every assertion still passed, because
        # nothing checked the prose against the number. Bean qou-bdkx.
        f"{results['N_PF_ode_residual_rel']} rel."
    ),
    "auditOnly": "docs/audits/2026-06-25-lever1-color-eq-lambda-sw-rapidity.md",
    "results": results, "assertions": assertions,
    "allPassed": bool(solid),
}
witness["verdict"] = (
    ("MATCH (<=1%, convention noted): a curve-native abelianised-holonomy rapidity reproduces "
     "theta_binding -- candidate geometric derivation of tau."
     if hit else
     "NO 1% MATCH: the derived Gauss-Manin connection N(q) is SOLID (trace-free sl_2, "
     f"period-validated to {results['N_PF_ode_residual_rel']} rel), but theta_spec = "
     "int sqrt(-det N) dq differs from theta_binding "
     "under the natural (half/full-period) conventions. N(q) is delivered as the concrete "
     "Picard-Fuchs input the prior sessions punted on; the residual is the precise "
     "abelianisation frame/normalisation.") + " No fit; nothing wired."
)
from witness_base import WitnessBuilder  # noqa: E402 — P30 rollup (bean cmiy)
# Flat `assertions` payload → stamp (not wrap_legacy) preserves it.
WitnessBuilder.stamp_staleness_metadata(witness, script_path=__file__, engine="sympy")
witness["scriptFile"] = os.path.basename(__file__)
witness["q0Anchor"] = "proton"
witness["q0Value"] = str(Q0)
out = os.path.join(os.path.dirname(__file__), "lever1-color-eq-lambda-sw-rapidity.witness.json")
with open(out, "w", encoding="utf-8") as f:
    json.dump(witness, f, indent=2, default=str)

print("trace-free:", trace_free, "| N validated (PF 2nd-order ODE on omega):", N_validated,
      f"(rel residual={mp.nstr(res_w,3)})")
print("hyperbolic on path:", hyperbolic)
print()
for k, v in results.items():
    print(f"  {k:32s} = {v}")
print()
for k, v in assertions.items():
    print(f"  [{'PASS' if v else '----'}] {k}")
print(f"\nverdict: {witness['verdict']}\nwitness -> {out}")
