"""A1 numeric: preregistered prediction F1 (and the reported variants) for m_eta from Gavrilik q-GMO + [3][4] at real q0."""
from mpmath import mp, mpf, sqrt, exp, pi, mpc, re, acosh, log
mp.dps = 40
q0 = mpf("1.1099785827513808076")
def qi(n, q): return (q**n - q**(-n)) / (q - 1/q)
def eta_sq_ratio(x, R):  # Gavrilik eq.20 solved, x=[2]
    three = x*x - 1
    return (2*x*R - (2*x - three)) / three
two, three, four = qi(2, q0), qi(3, q0), qi(4, q0)
R = three*four
mpi_pm, mpi_0, mK_pm, meta = mpf("139.57039"), mpf("134.9768"), mpf("493.677"), mpf("547.862")
print("[2],[3],[4] at q0:", two, three, four); print("R=[3][4] =", R, " measured mK±²/mπ±² =", (mK_pm/mpi_pm)**2)
def report(tag, r2, mpi):
    m = sqrt(r2)*mpi; dev = (m - meta)/meta*100
    print(f"{tag:58s} m_eta^2/m_pi^2={mp.nstr(r2,12):>16s}  m_eta={mp.nstr(m,10):>12s} MeV  dev={mp.nstr(dev,6):>9s} %")
    return dev
print("\n--- PRIMARY (preregistered) ---")
d1 = report("F1  q-GMO(q0) + [3][4], m_pi±", eta_sq_ratio(two, R), mpi_pm)
print("\n--- reported variants (not decisive) ---")
report("F1' same, m_pi0 scale", eta_sq_ratio(two, R), mpi_0)
r_lin = (2*two*sqrt(R) - (2*two - three))/three
report("F2  linear-mass eq.(2) at q0", r_lin**2, mpi_pm)
x5 = 2*mp.cos(pi/5)
report("F3  eq.20 at q=e^{i pi/5} ([2]=phi), R=[3][4](q0)", eta_sq_ratio(x5, R), mpi_pm)
d0 = report("F0  q=1 GMO, R=[3][4](q0)", eta_sq_ratio(mpf(2), R), mpi_pm)
report("F1m q-GMO(q0), measured R (charged)", eta_sq_ratio(two, (mK_pm/mpi_pm)**2), mpi_pm)
report("F0m q=1 GMO, measured R (charged)", eta_sq_ratio(mpf(2), (mK_pm/mpi_pm)**2), mpi_pm)
# Required [2] to hit eta exactly with R=[3][4](q0)  (diagnostic only)
from mpmath import findroot
xs = findroot(lambda x: eta_sq_ratio(x, R) - (meta/mpi_pm)**2, 1.9)
print("\n[diag] [2] needed for exact eta with R=[3][4]:", xs, "-> real q =", (xs + sqrt(xs*xs-4))/2 if xs > 2 else "unit circle")
# D1: eq.21 f_K/f_pi at q0, and q_PS from measured f_K/f_pi (FLAG 1.1932)
fk = sqrt(two/(2*(2*two - three)))
print("\n[D1] eq.21 f_K/f_pi at q0 =", fk, " vs FLAG 1.1932")
rf = mpf("1.1932"); xi = 1/(4*rf**2)
for s in (+1, -1):
    x = 1 - xi + s*sqrt((1 - xi)**2 + 1)
    kind = "real q=%s" % mp.nstr((x + sqrt(x*x - 4))/2, 12) if abs(x) > 2 else "unit-circle q, h=%s" % mp.nstr(mp.acos(x/2), 10)
    print(f"  [2]_{'+' if s>0 else '-'} = {mp.nstr(x,12)} -> {kind};  m_eta pred with R=[3][4]: {mp.nstr(sqrt(eta_sq_ratio(x,R))*mpi_pm,10)} MeV, measured R: {mp.nstr(sqrt(eta_sq_ratio(x,(mK_pm/mpi_pm)**2))*mpi_pm,10)} MeV")
print("\nVERDICT F1:", "PASS" if abs(d1) <= 3.5 else "FAIL", "| informative (closer than q=1 GMO)?", abs(d1) < abs(d0))
