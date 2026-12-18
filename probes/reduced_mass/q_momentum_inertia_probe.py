import mpmath as mp
mp.mp.dps = 50
def qn(n, q): return (q**n - q**(-n)) / (q - 1/q)
for qs in ['1.01', '1.1099785956427390466817', '1.5', '2']:
    q = mp.mpf(qs); hb = 1 - 1/q
    m = lambda n: qn(n, q) / hb
    mstar = mp.sqrt(q + 1/q - 2)
    q1 = abs(m(1) * mstar - mp.sqrt(q))
    D = lambda a, b: (qn(a + b, q) - qn(a, q) - qn(b, q)) / hb
    q2 = abs(D(1, 1) - (q - 1))
    print(qs, mp.nstr(q1, 3), mp.nstr(q2, 3), 'D(1,1)=', mp.nstr(D(1, 1), 12), 'D(2,1)=', mp.nstr(D(2, 1), 12), 'D(2,2)=', mp.nstr(D(2, 2), 12))
