from mpmath import mp, mpf, sqrt
mp.dps = 50
q = mpf("1.1099785827513808")
e0 = 1/(q*(q-1)); mkin = (q-1)**2*e0
g = q + 1/q - 2; mstar = sqrt(g)
r = mstar/mkin
print("m_kin", mkin); print("m*", mstar); print("ratio", r); print("sqrt(q)", sqrt(q))
print("PASS" if abs(r-sqrt(q)) < mpf(10)**-45 else "FAIL")
