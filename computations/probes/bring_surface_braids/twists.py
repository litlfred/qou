"""Braid words -> curves on Bring via Dehn twists on a one-holed torus (PREREG.md). Exact."""
import os, sys, json
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "bring_length_spectrum"))
from q5 import *
from enum_gamma import enumerate_gamma

# free-group words: list of (letter, exp) with letter in 'ab'
def inv_word(w):
    return [(x, -e) for x, e in reversed(w)]

def reduce(w):
    out = []
    for x, e in w:
        if out and out[-1][0] == x and out[-1][1] == -e:
            out.pop()
        else:
            out.append((x, e))
    return out

def subst(w, img):
    out = []
    for x, e in w:
        out += img[x] if e == 1 else inv_word(img[x])
    return reduce(out)

A_, B_ = [("a", 1)], [("b", 1)]
TA = {"a": A_, "b": B_ + A_}                 # T_a: a -> a, b -> b a
TB = {"a": A_ + inv_word(B_), "b": B_}       # T_b: a -> a b^-1, b -> b
TAi = {"a": A_, "b": B_ + inv_word(A_)}
TBi = {"a": A_ + B_, "b": B_}
GEN = {"s0": TA, "s1": TB, "s0^-1": TAi, "s1^-1": TBi}

def apply_braid(word, curve):
    c = curve
    for g in word:
        c = subst(c, GEN[g])
    return c

def evalw(w, A, B):
    g = Q1
    m = {"a": A, "b": B}
    for x, e in w:
        y = m[x] if e == 1 else qconj(m[x])
        g = qmul(g, y)
    return g

def tr_abs(w, A, B):
    t = trd(evalw(w, A, B))
    return t if t.val() >= 0 else -t

def comm(A, B):
    return qmul(qmul(A, B), qmul(qconj(A), qconj(B)))

if __name__ == "__main__":
    SYS = K(F(9, 2), F(5, 2))
    gs = enumerate_gamma(3000)
    sy = [g for g in gs if trd(g) == SYS or trd(g) == -SYS]
    sy = [g if trd(g) == SYS else qscale(-1, g) for g in sy]
    pairs = {}
    for i, A in enumerate(sy):
        for B in sy[i + 1:]:
            c = trd(comm(A, B))
            if c.val() < -2:
                tAB = tr_abs([("a", 1), ("b", 1)], A, B)
                tABi = tr_abs([("a", 1), ("b", -1)], A, B)
                key = (repr(c), tuple(sorted([repr(tAB), repr(tABi)])))
                pairs.setdefault(key, (A, B))
    print("systole elements:", len(sy), " one-holed-torus pair types (tr[A,B], {|tr AB|, |tr AB^-1|}):", len(pairs))
    words = {
        "e = s0 s1 s0": ["s0", "s1", "s0"],
        "s1 s0 s1": ["s1", "s0", "s1"],
        "mu = s0^4 s1^-1": ["s0"] * 4 + ["s1^-1"],
        "tau cand. s0^6 s1^-1": ["s0"] * 6 + ["s1^-1"],
        "s0 s1": ["s0", "s1"],
        "s0^3 s1^-1": ["s0"] * 3 + ["s1^-1"],
        "full twist (s0 s1)^3": ["s0", "s1"] * 3,
        "s0^2": ["s0", "s0"],
        "s0 s1^-1 (photon cross term)": ["s0", "s1^-1"],
    }
    curves = {"alpha": [("a", 1)], "beta": [("b", 1)], "alpha beta": [("a", 1), ("b", 1)]}
    out = {}
    for key, (A, B) in sorted(pairs.items()):
        rows = {}
        for wn, w in words.items():
            rows[wn] = {cn: repr(tr_abs(apply_braid(w, c), A, B)) for cn, c in curves.items()}
        out[f"tr[A,B]={key[0]} |trAB|,|trAB^-1|={key[1]}"] = rows
    print(json.dumps(out, indent=1, ensure_ascii=False))
