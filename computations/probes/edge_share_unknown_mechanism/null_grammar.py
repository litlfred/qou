"""Look-elsewhere null for 'a nice exponent lands within the observed miss of x(q0)'. mpmath throughout.
The probability is the exact measure of the union of intervals [v-miss, v+miss] inside the window [1.2, 1.7], divided by its length."""
import json, os
import mpmath as mp
from qou_substrate.witness import atomic_write_json
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
H = os.path.dirname(os.path.abspath(__file__))
w = json.load(open(os.path.join(H, "edge-share-unknown-mechanism.witness.json"))); x0 = mp.mpf(w["x_q0"]); miss = abs(mp.sqrt(2) - x0)
lo, hi = mp.mpf("1.2"), mp.mpf("1.7")
vals = set()
for p in range(1, 9):
    for r in range(1, 9): vals.add(mp.nstr(mp.mpf(p) / r, 20))
for m in (2, 3, 5, 6, 7, 10):
    for p in range(1, 4):
        for r in range(1, 4): vals.add(mp.nstr(p * mp.sqrt(m) / r, 20))
for c in (mp.pi, mp.e, (1 + mp.sqrt(5)) / 2, mp.log(2), mp.log(3)):
    for p in range(1, 4):
        for r in range(1, 5): vals.add(mp.nstr(p * c / r, 20)); vals.add(mp.nstr(mp.mpf(p) / (r * c), 20))
V = sorted(mp.mpf(v) for v in vals if mp.mpf("0.5") < mp.mpf(v) < 4)
inwin = [v for v in V if lo <= v <= hi]
cov = mp.mpf(0); end = lo
for v in inwin:
    a, b = max(v - miss, lo), min(v + miss, hi)
    a = max(a, end)
    if b > a: cov += b - a; end = b
p_hit = cov / (hi - lo)
close = [mp.nstr(v, 12) for v in inwin if abs(v - x0) < 3 * miss]
print("x(q0)", mp.nstr(x0, 10), "miss", mp.nstr(miss, 6), "grammar size", len(V), "in window", len(inwin), "P(hit)", mp.nstr(p_hit, 4), "close", close)
atomic_write_json(os.path.join(H, "null-grammar.json"), {"x0": mp.nstr(x0, 12), "miss": mp.nstr(miss, 8), "grammar_size": len(V), "in_window": len(inwin), "p_random_hit_exact_union": mp.nstr(p_hit, 6), "close_values": close})
