import mpmath as mp
mp.mp.dps = 400
q0 = mp.mpf('1.1099785827513808')
def J31(N, q):
    a = 1/q; s = mp.mpf(0)
    for n in range(N):
        p = mp.mpf(1)
        for j in range(1, n+1): p *= (1 - a**(j-N))
        s += a**(-n*N)*p
    return a**(1-N)*s
def J41(N, q):
    Q = mp.sqrt(q); s = mp.mpf(0)
    for n in range(N):
        p = mp.mpf(1)
        for j in range(1, n+1): p *= (Q**(N+j)-Q**(-N-j))*(Q**(N-j)-Q**(-(N-j)))
        s += p
    return s
def br(k, q): return (q**k-q**-k)/(q-1/q)
# sanity against exact checks
assert abs(J31(2, q0) - (q0+q0**3-q0**4)) < mp.mpf(10)**-300
for name, J in (('3_1', J31), ('4_1', J41)):
    S = mp.mpf(0); last = None
    for N in range(1, 81):
        k = N-1; w = br(k+1, q0)/br(2, q0)**k; v = J(N, q0); t = w*mp.log(abs(v)); S += t
        if N in (10, 20, 30, 40, 50, 60, 70, 80):
            print(name, f"N={N} sign={'+' if v>0 else '-'} log|J|={mp.nstr(mp.log(abs(v)),10)} log|J|/N^2={mp.nstr(mp.log(abs(v))/N**2,8)} term={mp.nstr(t,6)} partial={mp.nstr(S,25)}", flush=True)
