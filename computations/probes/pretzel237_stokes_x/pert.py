"""Perturbative (thimble) series of a 1-dim state integral
   int dx e^{-pi i A x^2} prod_f Phi_b(v_f x + shift_f),  z = 2 pi b x, hbar = 2 pi i b^2.
   log Phi_b((Z + a hbar)/(2 pi b)) ~ sum_N hbar^{N-1} B_N(1/2+a)/N! Li_{2-N}(-e^Z)  (Appell shift of AK).
   factors: list of (v, c, a): Phi_b at Z = v z + log(c) + a hbar, contributes Li_{2-N}(-c e^{v z}).
"""
import os as _os
HERE = _os.path.dirname(_os.path.abspath(__file__))
OUT = _os.environ.get('PRETZEL_OUT', HERE)

import mpmath as mp

def ser_exp(a, D):  # exp of power series a (a[0] arbitrary)
    e0 = mp.exp(a[0]); r = [mp.mpc(0)]*(D+1); r[0] = e0
    for n in range(1, D+1):
        r[n] = sum(k*a[k]*r[n-k] for k in range(1, min(n, len(a)-1)+1))/n
    return r
def ser_log1p_cexp(c, v, D):
    """log(1 + c e^{v w}) as a power series in w to degree D."""
    f = [c*(v**j)/mp.factorial(j) for j in range(D+1)]; f[0] += 1
    # log f: g' = f'/f
    g = [mp.mpc(0)]*(D+1); g[0] = mp.log(f[0])
    for n in range(1, D+1):
        g[n] = (n*f[n] - sum(k*g[k]*f[n-k] for k in range(1, n)))/(n*f[0])
    return g

def taylor_data(A, factors, z0, D):
    """returns V_j (j>=0..D) of V(z) = A z^2/2 + sum Li2(-c e^{vz}), and T[N][j] of the N>=1 terms."""
    Vj = [mp.mpc(0)]*(D+1)
    Vj[0] += mp.mpf(A)*z0**2/2; Vj[1] += A*z0; Vj[2] += mp.mpf(A)/2
    T = {}
    for (v, c, a) in factors:
        cc = c*mp.exp(v*z0)
        L = ser_log1p_cexp(cc, v, D+2)  # L(w) = log(1 + cc e^{v w})
        # d/dw Li2(-cc e^{vw}) = -v L(w)  -> Li2 Taylor coeff j>=1: -v L_{j-1}/j
        for j in range(1, D+1):
            Vj[j] += -v*L[j-1]/j
        Vj[0] += mp.polylog(2, -cc)
        # Li_{2-N}(-cc e^{vw}) = v^{-N} (d/dw)^N Li2 = -v^{1-N} (d/dw)^{N-1} L
        for N in range(1, D+2):
            BN = mp.bernpoly(N, mp.mpf(1)/2 + a)/mp.factorial(N)
            if BN == 0: continue
            row = T.setdefault(N, [mp.mpc(0)]*(D+1))
            for j in range(0, D+1):
                k = j+N-1
                if k > D+2: break
                # coefficient of w^j in (d/dw)^{N-1} L = L_k k!/j!
                row[j] += BN*(-v**(1-N))*L[k]*mp.factorial(k)/mp.factorial(j)
    return Vj, T

def thimble_series(A, factors, z0, K, kdesc=0):
    """phi(hbar) = 1 + sum a_k hbar^k, plus V0, V2, T1(z0) (prefactor exponent)."""
    D = 2*K+3
    Vj, T = taylor_data(A, factors, z0, D)
    T.setdefault(1, [mp.mpc(0)]*(D+1)); T[1][0] += kdesc*z0; T[1][1] += kdesc
    msh = Vj[1]/(2j*mp.pi)
    assert abs(msh - mp.nint(msh.real)) < mp.mpf(10)**(-mp.mp.dps//2), Vj[1]
    msh = int(mp.nint(msh.real)); Vj[1] = 0; Vj[0] -= 2j*mp.pi*msh*z0   # sheet: V_eff = V - 2 pi i msh z
    n = 2*K
    # E = sum_n s^n P_n(t), P_n poly in t (list of coeffs)
    P = [[mp.mpc(0)]*(3*m+3) for m in range(n+1)]
    for j in range(3, D+1):
        if j-2 <= n: P[j-2][j] += Vj[j]
    for N, row in T.items():
        for j in range(0, D+1):
            m = 2*N-2+j
            if (N, j) == (1, 0) or m > n or m < 1: continue
            P[m][j] += row[j]
    # f = exp(E) = sum s^m F_m(t), F_0 = 1;  m F_m = sum_k k P_k F_{m-k}
    F = [[mp.mpc(1)]]
    for m in range(1, n+1):
        acc = [mp.mpc(0)]*(3*m+1)
        for k in range(1, m+1):
            Pk, Fm = P[k], F[m-k]
            for i, pi in enumerate(Pk):
                if pi == 0: continue
                for l, fl in enumerate(Fm):
                    if i+l < len(acc): acc[i+l] += k*pi*fl
        F.append([c/m for c in acc])
    V2 = Vj[2]
    mom = lambda mm: mp.fac2(2*mm-1)/(-2*V2)**mm
    a = [sum(F[2*k][2*mm]*mom(mm) for mm in range(len(F[2*k])//2+1) if 2*mm < len(F[2*k])) for k in range(K+1)]
    T1 = T.get(1, [0])[0]
    return {"a": a, "V0": Vj[0], "V2": V2, "T1": T1, "msh": msh}

if __name__ == "__main__":
    mp.mp.dps = 40
    # 4_1 check: int Phi_b(x)^2 e^{-pi i x^2}; V = z^2/2 + 2 Li2(-e^z); saddle e^z = ... V' = z - 2 log(1+e^z) = 0
    # geometric: y = e^z with y = (1+y)^2 -> y^2 + y + 1 = 0
    for y in (mp.exp(2j*mp.pi/3), mp.exp(-2j*mp.pi/3)):
        z0 = mp.log(y)
        for nshift in range(-2, 3):
            zz = z0 + 2j*mp.pi*nshift
            d = zz - 2*mp.log(1+mp.exp(zz))
            if abs(d) < 1e-20: z0 = zz; break
        r = thimble_series(1, [(1, mp.mpf(1), 0), (1, mp.mpf(1), 0)], z0, 6)
        print('y', mp.nstr(y, 6), 'V0', mp.nstr(r['V0'], 12), 'a1', mp.nstr(r['a'][1], 12), ' 11/(72 sqrt(-3)) =', mp.nstr(11/(72*mp.sqrt(-3)), 12), '-V2*2=', mp.nstr(-2*r['V2'], 8))
