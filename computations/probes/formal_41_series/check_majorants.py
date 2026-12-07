"""Exact check of the vertex bounds used in docs/audits/2026-12-07-41-gevrey-one-majorant-proof.md.

nu(a + b√3) = |a| + 2|b|.  Checks, for all indices up to MMAX (exact Fractions):
  nu(G'_k) <= 5·3^k;  |b_n| <= 3^n (Todd);  per-epsilon-order vertex weight w_m <= 4·6^m
  (with the V3 factorial (2r-2)! stripped, as in the proof); and |D_k| <= k!·41616^k.
"""
import sys
from fractions import Fraction as Fr
from math import factorial
sys.argv = [sys.argv[0], "12"]
import importlib.util
spec = importlib.util.spec_from_file_location("bp", "blueprint.py")
bp = importlib.util.module_from_spec(spec)
import io, contextlib
with contextlib.redirect_stdout(io.StringIO()):
    spec.loader.exec_module(bp)
Q3, Gp, G, M = bp.Q3, bp.Gp, bp.G, bp.M
nu = lambda x: abs(x.a) + 2 * abs(x.b)
ok = True
for k in range(M - 1):
    if nu(Gp[k]) > 5 * 3 ** k: ok = False; print("G' fails", k)
B = bp.BN
for n in range(1, 2 * M):
    if abs(B[n]) / factorial(n) > 3 ** n: ok = False; print("Todd fails", n)
# vertex weights per epsilon-order m
for m in range(1, M - 3):
    w = Fr(0)
    j = m + 2                      # V1
    w += nu(G[j - 1]) / j
    w += nu(G[m]) / 2              # V2
    r = 1
    while 4 * r - 2 <= m:          # V3, factorial (2r-2)! stripped
        j = m - 4 * r + 2
        coeff = abs(B[2 * r]) / factorial(2 * r) * nu(G[j + 2 * r - 1]) * Fr(factorial(j + 2 * r - 1), factorial(j))
        w += coeff / factorial(2 * r - 2)
        r += 1
    if w > 4 * 6 ** m: ok = False; print("w_m fails", m, float(w), 4 * 6 ** m)
D = [Fr(1)]
for line in open("blueprint24.out.txt"):
    parts = line.split()
    if len(parts) >= 2 and parts[0].isdigit():
        D.append(Fr(parts[1].lstrip("(")))
for k in range(1, len(D)):
    if abs(D[k]) > factorial(k) * 41616 ** k: ok = False; print("D_k fails", k)
print("all vertex bounds and the final bound hold on the checked range:", ok)
