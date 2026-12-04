#!/usr/bin/env python3
# polynomial_q_not_applicable: q is a formal indeterminate here (exact sympy rational functions); no numeric q is used.
"""
A₂ PBW change of basis at q = 0 equals Lusztig's combinatorial R.

In U_q^-(sl_3) take the two PBW bases (Kashiwara's q; A = Q[q]_(q)):

  word (1,2,1):  F_1^(a) Z^(b) F_2^(c),   Z = F_2F_1 − q F_1F_2,
  word (2,1,2):  F_2^(a) Y^(b) F_1^(c),   Y = F_1F_2 − q F_2F_1,

with divided powers X^(b) = X^b/[b]!.  For every weight
xα₁ + yα₂ with x, y ≤ W we expand the second basis in the first,
exactly over Q(q), and check:

  (1) every entry lies in A (regular at q = 0);
  (2) the matrix at q = 0 is a signed permutation matrix;
  (3) that permutation is the positional A₂ move
      (a, b, c) ↦ (b + c − m, m, a + b − m), m = min(a, c)
      (`pbw_crystal_bracketing.move_A2`, SST Lemma 2.16).

(1)–(2) are Saito's theorem B_i + qL(∞) = B(∞) for both words (SST
Thm 2.12) seen as a computation; (3) says the q = 0 transition is the
combinatorial R that drives the PBW crystal.  This is the q = 0 face of
Kuniba–Okado–Yamada's γ = Φ (Saito arXiv:1411.7824).  The script also
reports that the three other q^{±1} choices in the two root vectors
fail (1), so among those four the normalisation is forced, not chosen.

Normal form: generators F1, X, F2 with X = F1F2 − q⁻¹F2F1 = −q⁻¹Z and
the q-Serre consequences X F1 = q⁻¹ F1 X, F2 X = q⁻¹ X F2,
F2 F1 = q (F1 F2 − X); monomials F1^a X^b F2^c.

@module computations/pbw_a2_transition_q0
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

import sympy as sp

sys.path.insert(0, str(Path(__file__).resolve().parent))
from pbw_crystal_bracketing import move_A2  # noqa: E402

q = sp.symbols("q")
ORDER = {"1": 0, "X": 1, "2": 2}


def qint(n: int):
    return sum(q ** (n - 1 - 2 * k) for k in range(n))


def qfact(n: int):
    r = sp.Integer(1)
    for k in range(1, n + 1):
        r *= qint(k)
    return r


def make_algebra(s: int):
    """Normal form for X = F1F2 − q^s F2F1 (Serre holds for s = ±1)."""
    memo: dict = {}

    def nf(word):
        if word in memo:
            return memo[word]
        for k in range(len(word) - 1):
            u, v = word[k], word[k + 1]
            if ORDER[u] > ORDER[v]:
                pre, post = word[:k], word[k + 2:]
                if (u, v) == ("X", "1"):
                    terms = [(q ** s, ("1", "X"))]
                elif (u, v) == ("2", "X"):
                    terms = [(q ** s, ("X", "2"))]
                else:
                    terms = [(q ** (-s), ("1", "2")), (-q ** (-s), ("X",))]
                out: dict = {}
                for co, w in terms:
                    for m, c in nf(pre + w + post).items():
                        out[m] = out.get(m, 0) + co * c
                memo[word] = out
                return out
        memo[word] = {word: sp.Integer(1)}
        return memo[word]

    def mul(A, B):
        out: dict = {}
        for wa, ca in A.items():
            for wb, cb in B.items():
                for m, c in nf(wa + wb).items():
                    out[m] = out.get(m, 0) + ca * cb * c
        return out

    return mul


def transition(W: int, s: int, mid_scale, Y: dict) -> dict:
    """Return {'ok': bool, 'checked': n, 'matrices': {...}} for weights ≤ (W, W)."""
    mul = make_algebra(s)

    def power(E, k):
        r = {(): sp.Integer(1)}
        for _ in range(k):
            r = mul(r, E)
        return r

    checked, mats = 0, {}
    for x in range(W + 1):
        for y in range(W + 1):
            B121 = [(a, x - a, y - (x - a)) for a in range(x + 1) if y - (x - a) >= 0]
            B212 = [(y - b, b, x - b) for b in range(min(x, y) + 1)]
            M = sp.zeros(len(B212), len(B121))
            for r, (ap, bp, cp) in enumerate(B212):
                el = mul(mul(power({("2",): 1}, ap), power(Y, bp)), power({("1",): 1}, cp))
                for w, cf in el.items():
                    m = (w.count("1"), w.count("X"), w.count("2"))
                    M[r, B121.index(m)] += (cf * qfact(m[0]) * qfact(m[1]) * qfact(m[2])
                                            * mid_scale ** m[1]
                                            / (qfact(ap) * qfact(bp) * qfact(cp)))
            M = M.applyfunc(sp.cancel)
            for e in M:
                if sp.denom(e).subs(q, 0) == 0:
                    return {"ok": False, "checked": checked, "first_failure": [x, y]}
            M0 = M.applyfunc(lambda e: sp.cancel(e).subs(q, 0))
            for col, abc in enumerate(B121):
                row = B212.index(move_A2(*abc))
                colvec = [M0[r, col] for r in range(len(B212))]
                if not (abs(colvec[row]) == 1 and sum(abs(v) for v in colvec) == 1):
                    return {"ok": False, "checked": checked, "first_failure": [x, y]}
                checked += 1
            if x + y <= 3:
                mats[f"{x},{y}"] = {"rows_212": B212, "cols_121": B121,
                                    "matrix": [[str(sp.factor(M[i, j])) for j in range(M.cols)]
                                               for i in range(M.rows)]}
    return {"ok": True, "checked": checked, "matrices": mats}


def main(W: int = 5) -> dict:
    res = {}
    res["forced_normalisation"] = transition(
        W, -1, (-q) ** -1, {("1", "2"): sp.Integer(1), ("2", "1"): -q})
    # the three other normalisations (Z, Y with q ↔ q^-1) must fail
    others = {}
    for s in (1, -1):
        for t in (1, -1):
            if s == -1 and t == -1:
                continue
            Yt = {("2", "1"): sp.Integer(1), ("1", "2"): -q ** t}
            others[f"X=F1F2-q^{s}F2F1, Y=F2F1-q^{t}F1F2"] = transition(min(W, 2), s, 1, Yt)["ok"]
    res["other_normalisations_ok"] = others
    return res


if __name__ == "__main__":
    W = int(sys.argv[1]) if len(sys.argv) > 1 and sys.argv[1].isdigit() else 5
    out = main(W)
    fn = out["forced_normalisation"]
    print(f"W={W}: transition in GL(A), ≡ signed permutation = move_A2 mod q: "
          f"{fn['ok']} on {fn['checked']} basis vectors")
    print("other normalisations pass:", out["other_normalisations_ok"])
    print("weight (1,1):", json.dumps(fn.get("matrices", {}).get("1,1")))
    if "--witness" in sys.argv:
        out_path = Path(__file__).resolve().parent / "pbw-a2-transition-q0.witness.json"
        out_path.write_text(json.dumps({
            "module": "computations/pbw_a2_transition_q0.py",
            "claim_nodes": ["arxiv-1606.01978v2#theorem:2.12", "arxiv-1606.01978v2#lemma:2.16"],
            "arithmetic": "exact, sympy rational functions in an indeterminate q",
            "q0Anchor": "independent",
            "q0AnchorReason": "q is a formal indeterminate (limit q -> 0 only); q0 is never read",
            "W": W, "results": out}, indent=1, ensure_ascii=False, default=str) + "\n")
        print("wrote", out_path)
