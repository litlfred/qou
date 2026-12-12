"""Probe for PREREGISTRATION.md. Run: python3 -I probe.py ; writes witness json."""
import json, sys
from mpmath import mp, mpf, mpc, log, sin, sinh, exp, nint, floor
mp.dps = 60
Q0 = mpf("1.1099785827513808")  # proton pin (package constant), data-free use
q = Q0; h = q - 1/q
def qn(k, q=q): return (q**k - q**-k)/(q - 1/q)
res = {}
# P1
err = max(abs((q**k-q**-k)**2 - (h**2*qn(k))*qn(k)*1) for k in range(1,13))
vk = [((q**k-q**-k)**2)/qn(k) for k in range(1,13)]
res["P1_max_abs_err"] = mp.nstr(err,5)
res["P1_v_over_p_is_h2"] = all(abs(vk[k-1]/qn(k) - h**2) < mpf(10)**-50 for k in range(1,13))
# P2: D_q x^k = [k]_q-type with scale lam; check D(lam)=D/lam by definition on x^k and exchange R
def Dq(f, x, q=q): return (f(x)-f(q*x))/((1-q)*x)   # Jackson
x0 = mpf("0.7"); k = 5; lam = mpf("3.3")
f = lambda x: x**k
lhs = Dq(lambda y: f(lam*y), x0)          # derivative wrt rescaled variable
rhs = lam*Dq(f, lam*x0)
res["P2_dilation_covariance"] = abs(lhs-rhs) < mpf(10)**-50
# commutation Dx - qxD = 1 on test function (convention-dependent; check D(xf) - q x D f ... with f=x^k)
x = x0
comm = Dq(lambda y: y*f(y), x) - q*x*Dq(f, x)  # should equal f(x)*? ; compute ratio
res["P2_comm_value_over_f"] = mp.nstr(comm/f(x),20)
R = lambda z,w: (z - q**2*w)/(w - q**2*z)
res["P2_R_scale_invariant"] = abs(R(mpf(2),mpf(5)) - R(lam*2, lam*5)) < mpf(10)**-50
# P3: e_q(-s x) = prod 1/(1+(1-q)... use q0>1 form: E_q(x)=prod(1+(1-q^-1) q^-n x); zeros/poles lattice ratios
poles = [ q**n/(1-1/q) for n in range(1,8)]  # lattice x_n = q^n/(1-1/q) for 1/(...) denominators of e_{1/q}
ratios = [poles[i+1]/poles[i] for i in range(len(poles)-1)]
res["P3_lattice_ratio_equals_q"] = all(abs(r-q)<mpf(10)**-50 for r in ratios)
res["P3_R_pole_ratio_q2"] = mp.nstr(q**2,20)
# P5: imaginary-k momentum
kap = mpf("0.5")
pk = (q**(1j*kap) - q**(-1j*kap))/(q-1/q)
res["P5_p_is_imag"] = abs(pk.real) < mpf(10)**-50
res["P5_first_zero_kappa"] = mp.nstr(mp.pi/log(q),20)
# P6
mpi_me = mpf("273.13207")  # CODATA-era ratio, comparison text only, control
for name, r in [("pi", mpi_me), ("mu(circular)", mpf("206.7682827")), ("p(circular)", mpf("1836.152673"))]:
    t = log(r)/log(q); res["P6_"+name] = (mp.nstr(t,8), mp.nstr(abs(t-nint(t)),4))
print(json.dumps(res, indent=1, default=str))
json.dump(res, open(sys.argv[1] if len(sys.argv)>1 else "q-momentum-laplace.witness.json","w"), indent=1, default=str)
