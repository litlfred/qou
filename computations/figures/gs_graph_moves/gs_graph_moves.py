#!/usr/bin/env python3
"""Exact mirror of simulators/gs_graph_moves.html (sim:gs-graph-moves).

Bean qou-q3em: every Gröbner–Shirshov step as a graph move, one worked example.
Checked here with sympy (symbols h, q0; no float):
  1. The completed GS system of the Hecke algebra H_n (deg-lex, Bokut–Shiao):
       s_i s_i              -> h s_i + q0
       s_i s_j              -> s_j s_i              (i > j + 1)
       s_i s_{i-1}..s_j s_i -> s_{i-1} s_i s_{i-1}..s_j
     reduces the default word s2 s2 s0 s1 s2 of H_4 in three steps, always rewriting
     the deg-lex largest reducible word at its leftmost match.
  2. The same element is the walk of delta_e on the permutahedron of S_4:
     going up delta_p T_i = delta_{p s_i}; going down delta_p T_i = q0 delta_{p s_i} + h delta_p.
     Each normal-form word u lands on the vertex perm(u) with the same coefficient.
  3. The flag graph of F_2^3 (21 flags, the Heawood graph's edges): the panel adjacency
     matrices satisfy A_i^2 = A_i + 2I (T_i^2 = (q-1)T_i + q at q = 2) and the braid
     relation A0 A1 A0 = A1 A0 A1 (Iwahori 1964).

    python3 computations/figures/gs_graph_moves/gs_graph_moves.py               # witness
    python3 computations/figures/gs_graph_moves/gs_graph_moves.py --page D.json  # compare
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import itertools
import json
import sys
from pathlib import Path

import sympy as sp

HERE = Path(__file__).resolve().parent
h, q0 = sp.symbols("h q0")
WORD = (2, 2, 0, 1, 2)


def rules(n):
    m, R = n - 1, []
    for i in range(m):
        R.append(("quadratic", (i, i), [((i,), h), ((), q0)]))
    for i in range(m):
        for j in range(i - 1):
            R.append(("far commutation", (i, j), [((j, i), sp.Integer(1))]))
    for i in range(1, m):
        for j in range(i):
            desc = tuple(range(i, j - 1, -1))
            R.append(("Bokut–Shiao", desc + (i,), [((i - 1,) + desc, sp.Integer(1))]))
    return R


def dl_key(w):
    return (len(w), ".".join(map(str, w)))


def step_of(R, w):
    for p in range(len(w)):
        for r in R:
            if w[p:p + len(r[1])] == r[1]:
                return p, r
    return None


def triples(c):
    """Polynomial in h, q0 as sorted [a, b, "coeff"] triples (h^a q0^b)."""
    P = sp.Poly(sp.expand(c), h, q0)
    return sorted([[a, b, str(k)] for (a, b), k in P.terms()])


def gs_trace(word, n=4):
    R, f, steps = rules(n), {tuple(word): sp.Integer(1)}, []
    for _ in range(200):
        red = [w for w in f if step_of(R, w)]
        if not red:
            break
        w = max(red, key=dl_key)
        c = f.pop(w)
        p, (kind, lhs, rhs) = step_of(R, w)
        for u, d in rhs:
            x = w[:p] + u + w[p + len(lhs):]
            v = sp.expand(f.get(x, 0) + c * d)
            if v == 0:
                f.pop(x, None)
            else:
                f[x] = v
        state = sorted(f.items(), key=lambda t: dl_key(t[0]), reverse=True)
        steps.append({"kind": kind, "lhs": list(lhs), "at": p,
                      "state": [{"w": list(w2), "c": triples(c2)} for w2, c2 in state]})
    return steps, f


def inv(p):
    return sum(1 for i, j in itertools.combinations(range(len(p)), 2) if p[i] > p[j])


def rmul(p, i):
    q = list(p)
    q[i], q[i + 1] = q[i + 1], q[i]
    return tuple(q)


def walk(word):
    s, frames = {(0, 1, 2, 3): sp.Integer(1)}, []
    frames.append(dict(s))
    for i in word:
        t = {}
        for p, c in s.items():
            ps = rmul(p, i)
            if inv(ps) > inv(p):
                t[ps] = t.get(ps, 0) + c
            else:
                t[ps] = t.get(ps, 0) + q0 * c
                t[p] = t.get(p, 0) + h * c
        s = {k: sp.expand(v) for k, v in t.items() if sp.expand(v) != 0}
        frames.append(dict(s))
    return frames


def perm_of_word(w):
    p = (0, 1, 2, 3)
    for i in w:
        p = rmul(p, i)
    return p


def flag_graph():
    dot = lambda a, b: bin(a & b).count("1") % 2
    flags = [(p, l) for p in range(1, 8) for l in range(1, 8) if dot(p, l) == 0]
    N = len(flags)
    A0 = sp.zeros(N, N)
    A1 = sp.zeros(N, N)
    for x, (p, l) in enumerate(flags):
        for y, (p2, l2) in enumerate(flags):
            if x != y and l == l2 and p != p2:
                A0[x, y] = 1
            if x != y and p == p2 and l != l2:
                A1[x, y] = 1
    I = sp.eye(N)
    return {"flags": N,
            "quadratic0": A0 * A0 == A0 + 2 * I,
            "quadratic1": A1 * A1 == A1 + 2 * I,
            "braid": A0 * A1 * A0 == A1 * A0 * A1}


def compute(word=WORD):
    steps, final = gs_trace(word)
    frames = walk(word)
    via_gs = {perm_of_word(w): c for w, c in final.items()}
    last = frames[-1]
    agree = set(via_gs) == set(last) and all(sp.expand(via_gs[k] - last[k]) == 0 for k in last)
    return {
        "word": list(word), "n": 4,
        "steps": steps,
        "walk": [sorted([{"perm": "".join(map(str, k)), "c": triples(c)} for k, c in fr.items()],
                        key=lambda e: e["perm"]) for fr in frames],
        "normalFormEqualsWalk": agree,
        "flagGraph": flag_graph(),
    }


def main():
    if "--page" in sys.argv:
        page = json.loads(Path(sys.argv[sys.argv.index("--page") + 1]).read_text())
        mine = compute(tuple(page["word"]))
        bad = [k for k in ("word", "n", "steps", "walk", "normalFormEqualsWalk", "flagGraph")
               if mine[k] != page.get(k)]
        for k in bad:
            print(f"{k}: mirror {json.dumps(mine[k])[:300]}\n    page {json.dumps(page.get(k))[:300]}")
        print("page agrees with the exact mirror" if not bad else f"{len(bad)} differences")
        sys.exit(1 if bad else 0)
    mine = compute()
    assert mine["normalFormEqualsWalk"] and all(mine["flagGraph"][k] for k in ("quadratic0", "quadratic1", "braid"))
    witness = {"$schema": "qou-figure-witness/v1", "q0Anchor": "independent",
         "q0AnchorReason": "q0 appears only as a sympy symbol in the Hecke relations; no value of q0 is read", "figure": "sim:gs-graph-moves",
               "generator": "computations/figures/gs_graph_moves/gs_graph_moves.py",
               "construction": "GS reduction of s2 s2 s0 s1 s2 in H_4, the walk of delta_e on the permutahedron of S_4, and the flag graph of F_2^3",
               "illustrative": "the word is a choice; q = 2 for the flag graph is the smallest prime power, not q0",
               **mine}
    (HERE / "gs-graph-moves.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(witness, script_path=__file__, engine="sympy", q0_anchor=False), indent=1, ensure_ascii=False) + "\n")
    print("witness written; exact identities verified")


if __name__ == "__main__":
    main()
