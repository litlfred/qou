from mpmath import mp, mpf, sqrt
mp.dps = 50
q = mpf("1.1099785827513808"); hb = 1-1/q
g = q+1/q-2; ch = sqrt(g); sh = (q-1)/q
qn = lambda n: (q**n-q**-n)/(q-1/q)
ok = True
for n in range(1, 13):
    a1 = (n*ch)/(n*sh); s1 = (ch/n)/(sh/n)
    mn = qn(n)/hb
    r2 = mn/(n*ch); p2 = qn(n)*sqrt(q)/(n*g)
    e = max(abs(a1-sqrt(q)), abs(s1-sqrt(q)), abs(r2-p2)); ok &= e < mpf(10)**-45
    print(n, "chain/shell", mp.nstr(a1,12), "m_n/(n chain1)", mp.nstr(r2,12), "m_n-n*m_1", mp.nstr(mn-n*qn(1)/hb,10))
print("PASS" if ok else "FAIL")
