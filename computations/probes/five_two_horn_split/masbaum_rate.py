import mpmath as mp, cmath, math
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(30)
def lam(t):
    x=cmath.exp(2j*t); b=2-x+x*x; c=1-x
    d=cmath.sqrt(b*b-4*c); r=[(b+d)/2,(b-d)/2]
    return max(abs(z) for z in r)
L=lambda t: float(mp.clsin(2,2*t)/2)
M=2000
best=(-9,0); acc=0
for k in range(1,M):
    t=k*math.pi/M; acc+=math.log(lam(t))*math.pi/M
    v=(-2*L(t)+acc)/math.pi
    if v>best[0]: best=(v,t)
print("WKB rate",best, "true",float(mp.mpf(__import__('json').load(open(__import__('pathlib').Path(__file__).resolve().parents[2] / 'm-tau-knot-prediction.witness.json'))['knot_volume_table']['5_2']))/(2*math.pi))
# direct: |u_n| growth and max_n log(S_n^2 |u_n|)/N
for N in [100,200,400]:
    q=cmath.exp(2j*math.pi/N); u=[1, 2]  # u0=1,u1=1+q^2? compute
    # u_n = sum_k q^{k^2+k}[n,k]; u0=1, u1=1+q^2
    u=[1,1+q**2]
    for n in range(0,N-2):
        u.append((1+q-q**(n+2)+q**(2*n+4))*u[n+1]-q*(1-q**(n+1))*u[n])
    S2=0; m=-1e9
    for n in range(N):
        if n>0: S2+=2*math.log(2*math.sin(n*math.pi/N))
        m=max(m,(S2+math.log(abs(u[n])+1e-300))/N)
    print(N,m)
