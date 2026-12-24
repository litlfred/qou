"""t_N ladder and y vanishing. See PREREGISTRATION.md addendum 2. Exact mpq."""
from gmpy2 import mpq as F
exec(open("markov_family_probe.py").read().split("# T1")[0])  # q, y, hooks, zD
def partitions(n, m=None):
    m = m or n
    if n == 0: yield (); return
    for k in range(min(n, m), 0, -1):
        for p in partitions(n-k, k): yield (k,)+p
src = open("../tetra_stokes_edge_t/../../../library/arxiv-0911.4494v2/source/files/markov.tex").read()
print("S1 q^{1/2} in source sigma^-1 line:", "= q^{\\nicefrac\n      12}" in src or "&=q^{\\nicefrac 12} \\cdot \\Tr_{n-1}^y(a)" in src)
ok = True; checks = 0
for N in (1, 2, 3, 4):
    z = q**(2*N-1)*(q**2-1)/(q**(2*N)-1)
    t = z/(q**2-1-q*z)
    r1 = (t == -q**(2*N-1)); ok &= r1
    bad = 0
    for n in range(1, 8):
        for lam in partitions(n):
            checks += 1
            if (y(lam, z) == 0) != (len(lam) > N): bad += 1
    print(f"N={N}: t==-q^(2N-1): {r1}; vanishing-pattern mismatches (n<=7): {bad}")
    ok &= bad == 0
print("R3 z_1==q:", q**1*(q**2-1)/(q**2-1) == q, "z_2==z_D:", q**3*(q**2-1)/(q**4-1) == zD)
print("all pass:", ok, "checks:", checks)
