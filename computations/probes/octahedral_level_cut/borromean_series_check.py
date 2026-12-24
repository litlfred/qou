import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(50)
pi=mp.pi
def logB(N):
    h=pi/N
    s=[mp.mpf(0)]
    for j in range(1,N): s.append(s[-1]+mp.log(2*mp.sin(j*h)))
    logs=[]
    for l in range(N//2, N):
        if 2*l+1<N: continue
        logs.append(6*s[l]-2*mp.fsum(mp.log(abs(2*mp.sin(j*h))) for j in range(l+1,2*l+2) if j!=N))
    m=max(logs); return m+mp.log(mp.fsum(mp.e**(x-m) for x in logs))
for N in (64,128,256,512):
    h=pi/N
    base=4*N*mp.catalan/pi+mp.mpf(3)/2*mp.log(N)-2*mp.log(2)
    r=logB(N)-base
    print(N, mp.nstr(r/h,10), mp.nstr((r-25*h/48)/h**2,8), mp.nstr((r-25*h/48-9*h**2/64)/h**3,8))
print(25/48, 9/64, 6173/46080)
