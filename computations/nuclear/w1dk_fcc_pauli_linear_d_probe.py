"""w1dk route 2: lattice Pauli filling, is there a |D|-linear term? Preregistered in
PREREGISTRATION_w1dk_fcc_pauli_linear_d.md. Exact rational arithmetic; no floats in the model."""
from fractions import Fraction as F
import json

def levels(nmax=40):
    out = []
    for k in range(nmax):
        out += [F(2*k+3, 2)] * ((k+1)*(k+2))
    return out
LV = levels()
def E(n):
    return sum(LV[:n])

def Q(A, D):
    h = A//2
    N, Z = h + D//2, h - D//2
    return (E(N) + E(Z) - 2*E(h)) / D**2

def fit(As):
    Ds = list(range(2, 11, 2))
    xs = [F(1, D) for D in Ds]
    ys = [sum(Q(A, D) for A in As)/len(As) for D in Ds]
    n = len(xs); mx = sum(xs)/n; my = sum(ys)/n
    sl = sum((x-mx)*(y-my) for x, y in zip(xs, ys)) / sum((x-mx)**2 for x in xs)
    return sl, my - sl*mx          # exact Fractions

rows = []
for w in range(40, 160, 20):
    As = list(range(w, w+20, 2))
    sl, ic = fit(As)
    cs = [fit(As[j::4] if False else As[2*j:2*j+2])  for j in range(5)]
    ok = [a/b for a, b in cs if b]
    m = sl/ic if ic else None
    var = None
    if len(ok) > 1:                                  # exact population variance
        mu = sum(ok)/len(ok); var = sum((x-mu)**2 for x in ok)/len(ok)
    # z > 3 with c > 0  <=>  c > 0 and c^2 > 9 var   (exact, no square root)
    passes = bool(m is not None and var is not None and m > 0 and m*m > 9*var)
    rows.append(dict(window=f"{w}-{w+19}", slope=str(sl), intercept=str(ic), c=str(m), sub_var=str(var), passes=passes))
    print(rows[-1])
present = sum(1 for r in rows if r["passes"])
verdict = "present" if present >= 0.8*len(rows) else "absent"
print("windows with c>0 and c/std>3:", present, "of", len(rows), "->", verdict)
json.dump(dict(rows=rows, verdict=verdict, selected="none"), open("computations/nuclear/w1dk-fcc-pauli-linear-d.result.json", "w"), indent=1)
