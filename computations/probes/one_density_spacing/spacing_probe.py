"""Exact tests T1-T4 of PREREGISTRATION.md (site spacing d = 3a, a = lambda_pi/2). sympy only."""
import json, sympy as sp
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped, WitnessBuilder as _WB  # noqa: E402,F401

r, k, a, s = sp.symbols('r k a s', positive=True)

def radial_ft(f):
    # 3D Fourier transform of a radial function: (4π/k) ∫ r f(r) sin(kr) dr
    return sp.simplify(4*sp.pi/k*sp.integrate(r*f*sp.sin(k*r), (r, 0, sp.oo)))

def radial_ift(F):
    return sp.simplify(1/(2*sp.pi**2*r)*sp.integrate(k*F*sp.sin(k*r), (k, 0, sp.oo)))

Y = sp.exp(-r/a)/(4*sp.pi*a**2*r)
rho2_claim = sp.exp(-r/a)/(8*sp.pi*a**3)
out = {}
Yhat = radial_ft(Y)
out['T1_Yhat'] = str(Yhat)
out['T1_Yhat_ok'] = sp.simplify(Yhat - 1/(1 + a**2*k**2)) == 0
rho2hat = radial_ft(rho2_claim)
out['T1_rho2hat_ok'] = sp.simplify(rho2hat - 1/(1 + a**2*k**2)**2) == 0  # FT is injective
mass = sp.integrate(4*sp.pi*r**2*rho2_claim, (r, 0, sp.oo))
mean = sp.integrate(4*sp.pi*r**3*rho2_claim, (r, 0, sp.oo))
out['T2_mass'] = str(sp.simplify(mass)); out['T2_mean'] = str(sp.simplify(mean))
out['T2_ok'] = sp.simplify(mass - 1) == 0 and sp.simplify(mean - 3*a) == 0
# T3: potential of rho2 at distance r from a point charge (Gauss): Q(<r)/r + ∫_r^∞ 4π s ρ(s) ds
rho_s = rho2_claim.subs(r, s)
Qin = sp.integrate(4*sp.pi*s**2*rho_s, (s, 0, r))
outer = sp.integrate(4*sp.pi*s*rho_s, (s, r, sp.oo))
phi = sp.simplify(Qin/r + outer)
target = (1 - sp.exp(-r/a)*(1 + r/(2*a)))/r
out['T3_phi'] = str(phi); out['T3_ok'] = sp.simplify(phi - target) == 0
# T4 side by side
p = 4*sp.pi*r**2*rho2_claim
mode = sp.solve(sp.diff(p, r), r)
inv = sp.integrate(p/r, (r, 0, sp.oo))
rms = sp.sqrt(sp.integrate(p*r**2, (r, 0, sp.oo)))
x = sp.symbols('x', positive=True)
cdf = sp.simplify(sp.integrate(p, (r, 0, x*a)))
out['T4'] = {'mode': str(mode), 'inv_mean_inverse': str(sp.simplify(1/inv)), 'rms': str(sp.simplify(rms)),
             'median_equation_in_x=r/a': f'{cdf} = 1/2'}
out['verdict'] = 'reduction' if (out['T1_Yhat_ok'] and out['T1_rho2hat_ok'] and out['T2_ok'] and out['T3_ok']) else 'negative'
print(json.dumps(out, indent=1, default=str))
_awj('spacing.witness.json', _WB.stamp_staleness_metadata(q0_stamped(out, "independent", 'exact sympy tests of the site spacing d = 3a in symbols; no q pin is read'), script_path=__file__, engine=None, q0_anchor=False), indent=1, default=str)
