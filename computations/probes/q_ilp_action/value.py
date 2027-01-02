"""Value of the action (isospin x spin x colour singlet of all quarks) for the joined words, and the price
of a crossing that would keep two nucleons apart. Exact polynomials, evaluated in floating point."""
import itertools, math
from collections import Counter
from degrees import chi, full2, mirror, value, apart
from joined import inserted, perm, ctype, passes, data
# Colour crossing scaled as in the labelled mass: each positive crossing carries q^(-1/3).
wr = lambda w: sum(e for _, e in w)
S = lambda w, q: q ** (-wr(w) / 3) * value(full2(w, 6), q) * value(full2(mirror(w), 6), q) * value(chi(w, (2, 2, 2)), q)
if __name__ == "__main__":
    two = sorted({sum(p, ()) for p in inserted(2) if ctype(perm(sum(p, ()))) == (2, 2)})
    reps = {}
    for w in two: reps.setdefault((data(w), round(S(w, 1.11), 6), round(S(w, 1.3), 6)), []).append(w)
    print("kinds", len(reps))
    for q in (1, 1.01, 1.11, 1.3, 1.4, 2):
        a = S(apart, q); pa = passes(apart, q)
        ok = [(S(ws[0], q), len(ws), k[0]) for k, ws in reps.items() if passes(ws[0], q)]
        n = sum(m for _, m, _ in ok)
        line = f"q={q}: apart {a:.1f} allowed {pa}; joined allowed {n} of {len(two)}"
        if ok:
            lo, hi = min(ok)[0], max(ok)[0]
            line += f", values {lo:.1f} to {hi:.1f}, price of a crossing at least {math.sqrt(a / lo):.2f}"
        print(line)
        if q == 1.11:
            for d in {k[0] for k in reps}: 
                v = [x for x, m, e in ok if e == d]; print("   degrees", d, "values", round(min(v), 1), round(max(v), 1))
