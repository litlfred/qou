"""Look-elsewhere null for 'a nice exponent lands within 4.7e-4 of x(q0)=1.414877'. mpmath for the target, floats for the Monte Carlo
count only (scope (a): the count is a combinatorial density, not a physical value)."""
import json, math, random, os
import mpmath as mp
from fractions import Fraction
mp.mp.dps = 30
H = os.path.dirname(os.path.abspath(__file__))
w = json.load(open(os.path.join(H, "edge-share-unknown-mechanism.witness.json"))); x0 = float(w["x_q0"]); miss = abs(math.sqrt(2) - x0)
G = set()
for p in range(1, 9):
    for r in range(1, 9): G.add(("rat", Fraction(p, r)))
vals = {}
for kind, f in G: vals[f"{f}"] = float(f)
for m in (2, 3, 5, 6, 7, 10):
    for p in range(1, 4):
        for r in range(1, 4): vals[f"{p}sqrt{m}/{r}"] = p * math.sqrt(m) / r
for nm, c in (("pi", math.pi), ("e", math.e), ("phi", (1 + 5 ** .5) / 2), ("ln2", math.log(2)), ("ln3", math.log(3))):
    for p in range(1, 4):
        for r in range(1, 5): vals[f"{p}{nm}/{r}"] = p * c / r; vals[f"{p}/{r}*1/{nm}"] = p / (r * c)
V = sorted(set(round(v, 12) for v in vals.values() if 0.5 < v < 4)); n_all = len(V)
inwin = [v for v in V if 1.2 <= v <= 1.7]
# P(random exponent target in [1.2,1.7] is within miss of some grammar value)
tot = 0; hit = 0; random.seed(1)
for _ in range(200000):
    t = random.uniform(1.2, 1.7); tot += 1
    if any(abs(v - t) <= miss for v in inwin): hit += 1
print("target x(q0)", x0, "sqrt2 miss", miss, "grammar size", n_all, "in [1.2,1.7]", len(inwin))
print("P(random target within miss of some grammar value) ~", hit / tot, " (expected-count form: %.3f)" % (len(inwin) * 2 * miss / 0.5))
print("exponents in grammar within 3*miss of x0:", [v for v in inwin if abs(v - x0) < 3 * miss])
json.dump({"x0": x0, "miss": miss, "grammar_size": n_all, "in_window": len(inwin), "p_random_hit": hit / tot, "close_values": [v for v in inwin if abs(v - x0) < 3 * miss]}, open(os.path.join(H, "null-grammar.json"), "w"), indent=1)
