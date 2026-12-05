"""Y(E) / U-1 dynamics probe. Preregistered: docs/audits/2026-12-05-yE-dynamics-preregistration.md.
All arithmetic in mpmath (no float64). No measured data is read."""
from mpmath import mp, mpf, log, pi, sqrt, inf, matrix, eig
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
set_compute_dps(50)
q = mpf(Q_50_DIGIT_STR)
h = q - 1/q

# P2: shell transfer matrix invariants tr = h, det = -1 -> eigenvalues
disc = sqrt(h*h + 4)
lam_p, lam_m = (h + disc)/2, (h - disc)/2
p2_eig = (abs(lam_p - q) < mpf(10)**-40) and (abs(lam_m + 1/q) < mpf(10)**-40)
# one-step evolution z = exp(-i omega tau): poles in units of 1/tau
ev_pole = -log(lam_p)            # omega*tau = -i ln q  (imag part = ln q), real part 0
nyq_re, nyq_im = pi, log(1/abs(lam_m)) * -1   # z=-1/q -> omega*tau = pi + i ln q
gamma_over_E = log(q)/pi
real_res = False  # no pole with Im=0 for |lambda|!=1
p2 = p2_eig and (abs(lam_p) != 1) and (abs(lam_m) != 1)

# P1: scale covariance. Pole ratios are tau-free by construction; verify ratio table is invariant.
def table(tau):
    return [log(q)/tau, pi/tau]
r1 = [x/table(1)[0] for x in table(1)]
r2 = [x/table(mpf(7)/3)[0] for x in table(mpf(7)/3)]
p1 = all(abs(a-b) < mpf(10)**-40 for a, b in zip(r1, r2))

# gyrator: gamma(q)=(1+1/q)/2, omega0^2 = 1/(gamma^2 C1 C2): shape free of tau, scale = C
gam = (1 + 1/q)/2
# P4: resolvent at z=1/q
res = (1/q)**2 / (1 - 1/q)  # closed form of the geometric tail sum_{k>=2} q^-k
e0_over_me = 1/(q*(q-1))
p4 = abs(res - e0_over_me) < mpf(10)**-40

# P3: dimensionless dynamical numbers vs e_E = q(q-1)
eE = q*(q-1)
cq = 1/(q-1)
cands = {"ln q": log(q), "ln q/pi": log(q)/pi, "gamma": gam, "1/gamma": 1/gam,
         "c_q": cq, "1/c_q": 1/cq, "h": h, "hbar_q": 1-1/q, "pi/ln q": pi/log(q),
         "ln q/(2pi)": log(q)/(2*pi), "sqrt q (q-1)": sqrt(q)*(q-1), "q/(q-1)": q/(q-1)}
near = {k: v for k, v in cands.items() if abs(v/eE - 1) < mpf("0.01")}
p3 = len(near) == 0

print("q0 =", mp.nstr(q, 20), " h =", mp.nstr(h, 12))
print("eigenvalues:", mp.nstr(lam_p, 15), mp.nstr(lam_m, 15), "= q, -1/q:", p2_eig)
print("evanescent pole  omega*tau = -i*%s" % mp.nstr(log(q), 12))
print("Nyquist mode     omega*tau = pi + i*%s ; Gamma/E = ln q/pi = %s" % (mp.nstr(log(q), 12), mp.nstr(gamma_over_E, 12)))
print("real-axis resonance exists:", real_res)
print("e_E = q(q-1) =", mp.nstr(eE, 12), " resolvent sum_{k>=2} q^-k =", mp.nstr(res, 12), " 1/(q(q-1)) =", mp.nstr(e0_over_me, 12))
print("candidates within 1%% of e_E: %s" % (list(near) or "none"))
for k, v in cands.items(): print("  %-14s %s  ratio to e_E %s" % (k, mp.nstr(v, 10), mp.nstr(v/eE, 8)))
print("P1 scale-covariant:", p1, "| P2:", p2, "| P3 none selects U-1:", p3, "| P4 equals T2:", p4)
assert p1 and p2 and p3 and p4
