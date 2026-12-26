"""POST-HOC robustness of S4 (not preregistered): shift the three band-median A by a common factor and see if S4 still passes."""
import os, sys
sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..")))
def omega(A):
    n = A/2.0; c = 0; k = 0
    while True:
        c += (k+1)*(k+2)
        if c >= n: return (k+1)*(k+2)//2
        k += 1
import json
W = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'ashape.witness.json')))
Ab = [int(a) for a in W['A_band_medians'].values()]; ro = tuple(float(x) for x in W['observed_ratios'])
import itertools
rows = []
for f in (0.8, 0.9, 1.0, 1.1, 1.2):
    A = [int(round(a*f)) for a in Ab]; v = [omega(a)/a for a in A]
    r = (v[1]/v[0], v[2]/v[0]); dev = max(abs(r[0]-ro[0])/ro[0], abs(r[1]-ro[1])/ro[1])
    rows.append((f, A, [round(x,4) for x in r], round(dev,4), dev <= 0.10))
for r in rows: print(r)
