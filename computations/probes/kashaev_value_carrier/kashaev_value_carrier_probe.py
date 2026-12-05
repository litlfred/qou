"""Probe for PREREGISTRATION.md (K1-K4). mpmath only, no float arithmetic."""
import mpmath as mp
mp.mp.dps = 60
VOL = 2 * mp.clsin(2, mp.pi / 3)  # Vol(4_1) = 2 Cl_2(pi/3), cited geometric constant

def kashaev41(N):
    q = mp.expjpi(mp.mpf(2) / N)
    s, p = mp.mpf(1), mp.mpf(1)
    for j in range(1, N):
        p *= abs(1 - q ** j) ** 2
        s += p
    return s

Ns = [50, 100, 200, 400]
K = {N: kashaev41(N) for N in Ns + [N + 1 for N in Ns]}
res = {}
print("N, K_N/N^2, (2pi/N)log K_N, energy-reading estimate")
for N in Ns:
    r1 = K[N] / N ** 2
    r2 = 2 * mp.pi / N * mp.log(K[N])
    # energy reading: hbar = 2pi/N; -hbar^2 d/dhbar log K = N^2/(2pi) d/dN log K * (2pi/N^2)*... :
    # d/dhbar = -(N^2/2pi) d/dN, so -hbar^2 d/dhbar log K = 2pi d/dN log K.
    # remove 3/2 log N: d/dN(3/2 log N) = 3/(2N).
    dlog = mp.log(K[N + 1]) - mp.log(K[N])
    r3 = 2 * mp.pi * (dlog - mp.mpf(3) / 2 * mp.log(mp.mpf(N + 1) / N))
    print(N, mp.nstr(r1, 8), mp.nstr(r2, 10), mp.nstr(r3, 12))
    res[N] = (r1, r2, r3)
k1 = all(res[Ns[i + 1]][0] > res[Ns[i]][0] * 10 for i in range(len(Ns) - 1))
k2 = abs(res[400][1] - VOL) < abs(res[50][1] - VOL)
k3 = abs(res[400][2] - VOL) < mp.mpf("1e-3")
q0 = mp.mpf("1.1099785827513808")  # proton pin, display only (K4 is structural)
Nmatch = 2 * mp.pi / mp.log(q0)
hq = 1 - 1 / q0
ratio = (mp.log(q0) / hq) ** 2
k4 = abs(Nmatch - mp.nint(Nmatch)) > mp.mpf("0.1") and abs(ratio - 1) > mp.mpf("0.01")
print("Vol(4_1) =", mp.nstr(VOL, 12))
print("K4: N matching log q0 =", mp.nstr(Nmatch, 8), "; (log q0/hbar_q)^2 =", mp.nstr(ratio, 10))
for name, ok in [("K1", k1), ("K2", k2), ("K3", k3), ("K4", k4)]:
    print(name, "holds" if ok else "FAILS")
