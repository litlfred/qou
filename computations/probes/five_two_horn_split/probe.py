"""5₂ horn-split probe: Ohtsuki form O_N = N² ζ Σ_{i+j<N} ζ^{-ij}/((ζ)_i (ζ)_j²).
Checks (a) polar form of (ζ;ζ)_n, (b) the phase/amplitude split, (c) the
unconditional bound |O_N| ≤ N⁴ / s_N³, s_N = ∏_{j≤N/6} 2 sin(jπ/N)."""
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(120)
def run(N):
    z = mp.exp(2j*mp.pi/N)
    P=[mp.mpc(1)]; S=[mp.mpf(1)]
    for j in range(1,N):
        P.append(P[-1]*(1-z**j)); S.append(S[-1]*2*mp.sin(j*mp.pi/N))
    err=0
    for n in range(N):
        polar=mp.mpc(0,-1)**n*mp.exp(1j*mp.pi*n*(n+1)/(2*N))*S[n]
        err=max(err,abs(P[n]-polar))
    O=0; O2=0
    for i in range(N):
        for j in range(N-i):
            O+=N**2*z*z**(-i*j)/(P[i]*P[j]**2)
            ph=mp.mpc(0,1)**(i+2*j)*mp.exp(1j*mp.pi*(4-4*i*j-i*(i+1)-2*j*(j+1))/(2*N))
            O2+=N**2*ph/(S[i]*S[j]**2)
    s=S[N//6]
    assert all(S[k]>=s for k in range(N))
    bound=N**4/s**3
    return err, abs(O-O2), abs(O), bound
for N in [7,12,24,48,96,160]:
    e,d,a,b=run(N)
    print(N, mp.nstr(e,3), mp.nstr(d,3), mp.nstr(mp.log(a)/N,6), mp.nstr(mp.log(b)/N,6), mp.nstr(b/a,4))
print("Vol(5_2)/2pi", mp.mpf(__import__('json').load(open(__import__('pathlib').Path(__file__).resolve().parents[2] / 'm-tau-knot-prediction.witness.json'))['knot_volume_table']['5_2'])/(2*mp.pi), " 3Λ(π/6)/π", 3*mp.clsin(2,mp.pi/3)/2/mp.pi)
