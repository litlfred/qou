"""Exact check: <lam, lam+2rho> for gl_N equals 2*content_sum(lam) + N*|lam|.
Pure arithmetic identity on integer partitions (no measured values). Run: python3 -I casimir_content_check.py"""
from itertools import product

def casimir(lam, N):
    lam = list(lam) + [0] * (N - len(lam))
    rho2 = [N + 1 - 2 * i for i in range(1, N + 1)]          # 2*rho_i for gl_N
    return sum(l * l for l in lam) + sum(r * l for r, l in zip(rho2, lam))

def content_sum(lam):
    return sum(j - i for i, row in enumerate(lam, 1) for j in range(1, row + 1))

def partitions(n, maxpart=None):
    maxpart = n if maxpart is None else maxpart
    if n == 0: yield (); return
    for k in range(min(n, maxpart), 0, -1):
        for rest in partitions(n - k, k): yield (k,) + rest

bad = 0; checked = 0
for N in range(1, 9):
    for n in range(0, 13):
        for lam in partitions(n):
            if len(lam) > N: continue
            checked += 1
            if casimir(lam, N) != 2 * content_sum(lam) + N * n:
                bad += 1; print("FAIL", N, lam)
print(f"checked {checked} (N<=8, |lam|<=12) cases, failures {bad}")
raise SystemExit(bad)
