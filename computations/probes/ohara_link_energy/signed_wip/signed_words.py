#!/usr/bin/env python3
"""Distinct links among the 8 signed terms + braid representatives per link, each
checked EXACTLY to close to the same link as the canonical corpus word.
Writes signed_words.json. No energy."""
import json, sys
from pathlib import Path
import sympy as sp
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import signed_topology as T

TOPO = json.load(open(HERE / "topology.json"))
TERMS = {k: [tuple(x) for x in v["word"]] for k, v in TOPO["terms"].items()}

# distinct links (from topology.json: 5 distinct braids, pairwise distinct Jones even up to mirror)
LINKS = {
    "L1": dict(canon="Ps0+1s1+1", members=["Ps0+1s1+1"]),
    "L2": dict(canon="Ps0+1s1-1", members=["Ps0+1s1-1", "Ns0+1s0+1"]),
    "L3": dict(canon="Ps0-1s1+1", members=["Ps0-1s1+1"]),
    "L4": dict(canon="Ps0-1s1-1", members=["Ps0-1s1-1", "Ns0+1s0-1", "Ns0-1s0+1"]),
    "L5": dict(canon="Ns0-1s0-1", members=["Ns0-1s0-1"]),
}

def rot(w, k): k %= len(w); return w[k:] + w[:k]
def dconj(w): return [(1 - g, e) for g, e in w]                 # conjugation by Delta on 3 strands
def stab_top(w): return list(w) + [(2, 1)]                       # Markov, + s2
def stab_bot(w): return [(g + 1, e) for g, e in w] + [(0, -1)]   # Markov at the bottom, + s0^-1

DELTA = [(0, 1), (1, 1), (0, 1)]

def reps_for(w):
    """name -> (word, strands, explicit conjugator x with x^-1 w x == word, or None for Markov)."""
    r = T.free_reduce(w)
    assert T.cyc_reduce(w) == r
    alt, xa = (r, []) if r != w else (rot(w, 3), w[:3])
    return {
        "canon": (w, 3, []),
        "alt": (alt, 3, xa),                 # freely reduced word (same braid), or rotation by 3
        "rot5": (rot(w, 5), 3, w[:5]),
        "dconj": (dconj(w), 3, T.inv_word(DELTA)),   # Delta^-1 w Delta = dconj(w)... verified below
        "rot8r": (rot(r, 8), 3, r[:8 % len(r)]),
        "stabtop": (stab_top(w), 4, None),
        "stabbot": (stab_bot(w), 4, None),
    }

CAL = {
    "hopf_c1": ([(0, 1), (0, 1)], 2),
    "hopf_c2": ([(0, 1), (0, 1), (1, 1)], 3),
    "hopf_c4neg": ([(0, -1), (0, -1)], 2),              # signed-embedding control (mirror Hopf)
    "trefoil_c1": ([(0, 1)] * 3, 2),
    "trefoil_c2": ([(0, 1)] * 3 + [(1, 1)], 3),
    "trefoil_c3mixed": ([(0, 1)] * 3 + [(1, -1)], 3),  # signed-embedding control (s1^-1 stabilisation)
}
CAL_COMP = {"hopf": ["1", "1"], "trefoil": ["t**2 - t + 1"]}

def inv(w, n):
    comps, lk, selfw = T.lk_and_self(w, n)
    return dict(components=len(comps), lk=sorted(abs(v) for v in lk.values()),
                jones=sp.expand(T.jones(w, n)), alex=T.laurent_key(T.alexander(w, n), T.t))

if __name__ == "__main__":
    out = {"links": {}, "cal": {}}
    for L_, d in LINKS.items():
        w = TERMS[d["canon"]]
        ref = inv(w, 3)
        reps = {}
        for nm, (ww, n, x) in reps_for(w).items():
            iv = inv(ww, n)
            same_inv = (iv["components"] == ref["components"] and iv["lk"] == ref["lk"]
                        and sp.simplify(iv["jones"] - ref["jones"]) == 0 and iv["alex"] == ref["alex"])
            # exact isotopy argument: 3-strand reps must be conjugate to canon in B_3 (Burau-verified);
            # 4-strand reps are Markov stabilisations by construction.
            if n == 3:
                Bx = T.burau(x)
                ok = T.mat_eq((Bx.inv() * T.burau(w) * Bx).applyfunc(sp.cancel), T.burau(ww))
                if not ok and nm == "dconj":   # Delta^2 is central, so Delta and Delta^-1 conjugate alike
                    x = DELTA; Bx = T.burau(x)
                    ok = T.mat_eq((Bx.inv() * T.burau(w) * Bx).applyfunc(sp.cancel), T.burau(ww))
                move = None if not ok else ("equal braid (Burau, faithful on B_3)" if x == [] else "x^-1 w x with x = " + T.fmt(x) + " (Burau-verified)")
            else:
                move = "Markov stabilisation"
            assert same_inv and move is not None, (L_, nm)
            reps[nm] = dict(word=[list(x) for x in ww], strands=n, word_str=T.fmt(ww), move=move,
                            same_jones_alex_lk=same_inv)
            print(L_, nm, n, T.fmt(ww), "|", move, flush=True)
        comps, lk, selfw = T.lk_and_self(w, 3)
        out["links"][L_] = dict(members=d["members"], canon=d["canon"], lk_target=abs(list(lk.values())[0]),
                                comp_alex=["1", "1"], reps=reps)
    for k, (w, n) in CAL.items():
        comps, lk, selfw = T.lk_and_self(w, n)
        out["cal"][k] = dict(word=[list(x) for x in w], strands=n, lk_target=abs(list(lk.values())[0]) if lk else None,
                             comp_alex=CAL_COMP[k.split("_")[0]], alexander=str(T.alexander(w, n)))
    json.dump(out, open(HERE / "signed_words.json", "w"), indent=1)
