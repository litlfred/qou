# Pure-integer: partitions of k, SYT count via hook-length formula. No mpmath.
from math import factorial

def parts(n, mx=None):
    if mx is None: mx = n
    if n == 0: yield (); return
    for f in range(min(n, mx), 0, -1):
        for rest in parts(n - f, f):
            yield (f,) + rest

def syt(lam):                      # number of standard Young tableaux = classical dim
    n = sum(lam)
    conj = [sum(1 for r in lam if r > j) for j in range(lam[0])]
    prod = 1
    for i, row in enumerate(lam):
        for j in range(row):
            prod *= (row - j) + (conj[j] - i) - 1    # hook length
    return factorial(n) // prod

K_PARTITION_MAX = 11               # from origin/main hecke_core_legacy.py:492
tot = ge3 = ge3_dim_gt1 = onedim = 0
for k in range(2, K_PARTITION_MAX + 1):
    for lam in parts(k):
        tot += 1
        d = syt(lam)
        if d == 1: onedim += 1
        if len(lam) >= 3:
            ge3 += 1
            if d > 1: ge3_dim_gt1 += 1
print(f"k = 2..{K_PARTITION_MAX}  (main's K_PARTITION_MAX)")
print(f"  total partitions (YSN-bearing set) : {tot}")
print(f"  one-dimensional (d == 1)           : {onedim}   <- main returns exact mpf(0)")
print(f"  ell(lambda) >= 3                   : {ge3}")
print(f"  ell >= 3 AND d > 1  (still priced) : {ge3_dim_gt1}")
