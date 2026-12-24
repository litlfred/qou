from mpmath import mp, mpf
mp.dps = 40
Gp, Gk = mpf('1.793448832'), mpf('1.777686499')
f = Gp
tri = (f*1 + mpf(1)/2) / (1 + mpf(1)/2)
print("observed context ratio closed/open =", mp.nstr(Gk/Gp, 8), " drop %=", mp.nstr((1-Gk/Gp)*100, 4))
print("network: open ratio =", mp.nstr(f, 8), " triangle ratio =", mp.nstr(tri, 8), " drop %=", mp.nstr((1-tri/f)*100, 4))
print("I1 held (network fails to reproduce):", abs((1-tri/f)*100 - (1-Gk/Gp)*100) > mpf('0.5'))
