"""F10p validation V1-V5 (briefs/f10p_two_colour_register.md). Exact in GF(P)."""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import f10p_two_colour_engine as E2
import f12f_jones_modp as E1

P, A = 1073741789, 3
eng = E2.Engine(P, A, 200)
ok = True

def ident(M):
    return all(M[i][j] == (1 if i == j else 0) for i in range(len(M)) for j in range(len(M)))

# V1, V2
n1 = n2 = 0
for cols in [(1, 1, 1), (2, 1, 1), (3, 2, 2), (2, 3, 3), (4, 4, 4), (5, 2, 2), (0, 3, 3), (3, 0, 0), (1, 2, 3)]:
    a, b, c = cols
    for m in range((a + b + c) % 2, a + b + c + 1, 2):
        if not eng.xs(a, b, c, m):
            continue
        X, Y, F, G = eng.FG(a, b, c, m)
        if not (len(X) == len(Y) and ident(eng.mul(F, G))):
            ok = False; print("V1 FAIL", cols, m)
        n1 += 1
        L, cl = eng.word_matrix([(0, 1), (1, 1), (0, 1)], cols, m)
        R, cr = eng.word_matrix([(1, 1), (0, 1), (1, 1)], cols, m)
        if not (cl == cr and L == R):
            ok = False; print("V2 FAIL", cols, m)
        n2 += 1
print(f"V1 inverse pairs: {n1} spaces; V2 braid relation: {n2} spaces")

# V4 Hopf sigma0^2 sigma1: components {0}, {1,2}
for a in range(0, 6):
    for b in range(0, 6):
        v = E2.jones2(eng, [(0, 1), (0, 1), (1, 1)], (a, b))
        w = eng.qint[(a + 1) * (b + 1)]
        w = (-w if (a + b) & 1 else w) % P
        if v != w:
            ok = False; print("V4 FAIL", a, b, v, w)
print("V4 Hopf (a,b) <= 5 checked")

# V5 b = 0: unknot
for nm, w in E2.WORDS.items():
    for a in range(0, 8):
        v = E2.jones2(eng, w, (a, 0))
        if v != eng.delta(a):
            ok = False; print("V5 FAIL", nm, a)
        v = E2.jones2(eng, w, (0, a))
print("V5 b = 0 unknot checked")

# V3 diagonal vs F12f engine at q = A^-2. Measured relation of the two conventions, an exact monomial:
# F12f = (-1)^k A^{k(k+2) wr} * (Kauffman-Lins bracket), for every word (odd and even writhe).
q = pow(pow(A, P - 2, P), 2, P)
old = E1.Engine(P, q, 10)
CONTROLS = {"trefoil": [(0, 1)] * 3 + [(1, 1)], "TT": [(0, 1)] * 3 + [(1, 1)] * 3}
for nm, w in list(E2.WORDS.items()) + list(CONTROLS.items()):
    comp, selfw = E2.components(w)
    wr = sum(s for _, s in w)
    for k in range(1, 9):
        cols = (k,) * (max(comp) + 1)
        new = E2.jones2(eng, w, cols)
        o = old.jones_many([w], k)[0]
        br = eng.bracket(w, (k, k, k))
        pred = br * eng.apow(k * (k + 2) * wr) % P
        if k & 1:
            pred = (-pred) % P
        if new != br * pow(eng.curl(k), sum(selfw) % (P - 1), P) % P:
            ok = False; print("V3 framing FAIL", nm, k)
        if o != pred:
            ok = False; print("V3 FAIL", nm, k)
print("V3 diagonal vs F12f, k <= 8, six words and two controls checked")
print("ALL PASS" if ok else "FAILED")
