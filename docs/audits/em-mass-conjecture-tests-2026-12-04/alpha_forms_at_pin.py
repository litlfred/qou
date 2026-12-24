import sys,mpmath as mp
mp.mp.dps=40
q=mp.mpf(sys.argv[1])
qi=lambda n:(q**n-q**-n)/(q-1/q)
T=q*qi(9)*qi(10); Z=2/(3*mp.pi); H=(q+1/q)/(8*mp.pi); h2=(q-1/q)**2
D=mp.zeta(3)-mp.polylog(3,q**-2); c2=(q+1/q)*D/(64*mp.pi**2)
def solve(c):
    f=lambda a:1/a-(T+Z+a*H*(1-h2*a)+c*a**2)
    return mp.findroot(f,1/mp.mpf(137))
aC=mp.mpf('137.035999177'); sig=mp.mpf('2.1e-8')
aB=1/solve(0); aCc=1/solve(c2)
a=1/aC
c_need=(1/a-(T+Z+a*H*(1-h2*a)))/a**2
c_lo=((aC-sig)-(T+Z+a*H*(1-h2*a)))/a**2; c_hi=((aC+sig)-(T+Z+a*H*(1-h2*a)))/a**2
print("tree",T,"\nFormB 1/a",aB,(aB-aC)/aC*1e9,"ppb",(aB-aC)/sig,"sig")
print("FormC 1/a",aCc,(aCc-aC)/aC*1e9,"ppb",(aCc-aC)/sig,"sig")
print("c2",c2,"needed",c_need,"1sig window",c_lo,c_hi,"rel width",(c_hi-c_lo)/c_need)
print("Delta_B3",D, "c2*a^2/(1/a) ppb", c2*a**2*a*1e9)
