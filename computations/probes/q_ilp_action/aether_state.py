"""Two readings of the matter term on the state of the aether given by a braid word, and colour counted once or twice.

m_j(w) is the character of w on the block with rows (n - k, k), so the state is the sum of m_j(w) chi_j.
counit:   (sum [d_j] m_j(w)) (sum [d_j] m_j(mirror)), the isospin x spin part of the full-trace action
integral: sum m_j(w) m_j(mirror);  square: sum m_j(w)^2
Each is multiplied by the colour singlet (scaled as in the labelled mass) of all quarks, once or together with that of the mirror word."""
import sys
from degrees import chi, mirror, value, apart
from joined import inserted, perm, ctype, passes, P6
def qn(d, q): return sum(q ** (d - 1 - 2 * i) for i in range(d))
def table(w, q, rows, singlet):
    m = [value(chi(w, l), q) for l in rows]; n = [value(chi(mirror(w), l), q) for l in rows]
    d = [qn(l[0] - l[1] + 1, q) for l in rows]
    t = q ** (-sum(e for _, e in w) / 3)  # colour scale of the labelled mass
    c, cc = t * value(chi(w, singlet), q), value(chi(mirror(w), singlet), q) / t
    f = (sum(a * b for a, b in zip(d, m)) * sum(a * b for a, b in zip(d, n)), sum(a * b for a, b in zip(m, n)), sum(a * a for a in m))
    return [x * c for x in f] + [x * c * cc for x in f]
if __name__ == "__main__":
    nucleon = ((0, 1), (1, -1)) * 3
    print("one nucleon, q=1.11", [round(x, 4) for x in table(nucleon, 1.11, [(3, 0), (2, 1)], (1, 1, 1))])
    two = sorted({sum(p, ()) for p in inserted(2) if ctype(perm(sum(p, ()))) == (2, 2)})
    names = ["counit", "integral", "square", "counit, colour twice", "integral, colour twice", "square, colour twice"]
    for q in map(float, sys.argv[1:] or ("1", "1.11", "1.3")):
        a = table(apart, q, P6, (2, 2, 2)); js = [table(w, q, P6, (2, 2, 2)) for w in two if passes(w, q)]
        print(f"q={q}: {len(js)} joined words allowed")
        for i, n in enumerate(names):
            v = [j[i] for j in js]; print(f"  {n:24s} apart {a[i]:10.3f}  joined {min(v):10.3f} to {max(v):10.3f}  joined below apart: {sum(x < a[i] for x in v)}")
