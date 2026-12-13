"""Selection-hazard probe for the v_weak Bring zero-mode premise (qou-vewd). See PREREGISTRATION.md.
Exact mpmath only; measured value used only in the final comparison."""
from mpmath import mp, mpf, pi, polyroots
mp.dps = 60
q = mpf("1.10997858275138080759")
def qi(n): return (q**n - q**(-n)) / (q - 1/q)
T = q*qi(4)*qi(6)*qi(8)
hb = 1 - 1/q
meas = mpf("246.21965") / mpf("0.938272088")
SIG = mpf("267e-9")
rows = []
for s in (-1, 1):
  for n in (1,2,3,4,6):
    for g in (2,3,4,5,6):
      for dname, D in (("1", mpf(1)), ("[2]/2", qi(2)/2), ("[2]", qi(2))):
        for hon in (0, 1):
          P = mpf(n)*g/(4*pi*(g-1))
          H = qi(2)/(8*pi) if hon else mpf(0)
          C = T*D + P
          # Nv = C + s*H*(1/Nv)*(1 - hb^2/Nv); times Nv^2: Nv^3 - C Nv^2 - sH Nv + sH hb^2 = 0
          roots = polyroots([1, -C, -s*H, s*H*hb**2], maxsteps=500, extraprec=200)
          pos = [r.real for r in roots if abs(r.imag) < mpf(10)**-30 and r.real > 0]
          best = min(pos, key=lambda r: abs(r/meas-1)) if pos else None
          rows.append((s,n,g,dname,hon,pos,best))
shipped = [r for r in rows if r[:5] == (-1,3,4,"[2]/2",1)][0]
print("shipped positive roots:", [mp.nstr(r,15) for r in shipped[5]])
print("shipped Nv", mp.nstr(shipped[6],15), "rel dev vs meas (final comparison only)", mp.nstr(shipped[6]/meas-1,5))
print("variants:", len(rows), " with positive root:", sum(1 for r in rows if r[5]))
for tol,name in ((SIG,"1 sigma 267 ppb"),(mpf("1e-6"),"1e-6"),(mpf("1e-4"),"1e-4"),(mpf("1e-3"),"1e-3")):
    hits=[r for r in rows if r[6] is not None and abs(r[6]/meas-1)<tol]
    print(f"within {name}: {len(hits)}")
    if len(hits)<=12:
        for r in hits: print("   s,n,g,D,H =", r[:5], mp.nstr(r[6]/meas-1,4))
