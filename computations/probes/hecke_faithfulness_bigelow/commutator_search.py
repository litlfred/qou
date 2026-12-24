#!/usr/bin/env python3
"""Preregistered search (PREREGISTRATION-commutator-search.md): gamma in B5 whose images in the
H5(q) modules (3,2) and (2,2,1) commute with those of Bigelow's beta5. Integer arithmetic mod p
only (numpy int64 with p < 2^28, so every 5-term dot product stays below 2^59). No floats."""
import json, sys
import numpy as np
from bigelow_hecke_probe import beta5, standard_tableaux, inv, free_reduce

GENS = [(i, e) for i in range(1, 5) for e in (1, -1)]  # index 2*(i-1) + (0 if e>0 else 1)

def seminormal_modp(lam, q0, p):
    tabs = standard_tableaux(lam)
    key = lambda t: tuple(sorted(t.items()))
    idx = {key(t): j for j, t in enumerate(tabs)}
    n, d = sum(lam), len(tabs)
    iv = lambda x: pow(x % p, p - 2, p)
    def a(dd):
        qd = pow(q0, dd, p) if dd >= 0 else iv(pow(q0, -dd, p))
        return (q0 - 1) * qd % p * iv(qd - 1) % p
    mats = []
    for i in range(1, n):
        M = np.zeros((d, d), dtype=np.int64)
        for j, t in enumerate(tabs):
            (r1, c1), (r2, c2) = t[i], t[i + 1]
            dd = (c2 - r2) - (c1 - r1)
            M[j, j] = a(dd)
            if r1 != r2 and c1 != c2:
                s = dict(t); s[i], s[i + 1] = t[i + 1], t[i]
                M[idx[key(s)], j] = 1 if r2 > r1 else (a(dd) * a(-dd) + q0) % p
        qi = iv(q0)
        Minv = (M * qi + np.eye(d, dtype=np.int64) * ((qi - 1) % p)) % p  # T^-1 = q^-1 T + (q^-1 - 1)
        assert ((M @ Minv) % p == np.eye(d, dtype=np.int64)).all()
        mats.append((M, Minv))
    return mats

def gen_mats(mats):
    out = []
    for (i, e) in GENS:
        out.append(mats[i - 1][0] if e > 0 else mats[i - 1][1])
    return out

def word_mat(word, mats, d, p):
    X = np.eye(d, dtype=np.int64)
    for (i, e) in word:
        X = (X @ (mats[i - 1][0] if e > 0 else mats[i - 1][1])) % p
    return X

def setup(q0, p):
    reps = []
    for lam in [(3, 2), (2, 2, 1)]:
        mats = seminormal_modp(lam, q0, p)
        d = mats[0][0].shape[0]
        A = word_mat(beta5, mats, d, p)
        assert not (A == np.eye(d, dtype=np.int64)).all()
        reps.append((mats, gen_mats(mats), A, d))
    return reps

def commutes(G, A, p):  # G: (N,d,d)
    return (((G @ A) - (A @ G)) % p == 0).all(axis=(1, 2))

def family1(reps, p, L):
    """BFS over freely reduced words; returns hits as words and counts per length."""
    hits, counts = [], {}
    levels = [None]
    # level 1
    cur = [np.stack([g for g in r[1]]) for r in reps]
    last = np.arange(8); words = [[k] for k in range(8)]
    for k in range(1, L + 1):
        ok = np.ones(len(last), dtype=bool)
        for (r, G) in zip(reps, cur):
            ok &= commutes(G, r[2], p)
        counts[k] = int(len(last))
        for j in np.nonzero(ok)[0]:
            hits.append([GENS[x] for x in words[j]])
        if k == L: break
        nxt = [[] for _ in reps]; nlast = []; nwords = []
        for g in range(8):
            forbid = g ^ 1  # inverse letter
            sel = np.nonzero(last != forbid)[0]
            for ri, r in enumerate(reps):
                nxt[ri].append((cur[ri][sel] @ r[1][g]) % p)
            nlast.append(np.full(len(sel), g)); nwords += [words[j] + [g] for j in sel]
        cur = [np.concatenate(x) for x in nxt]; last = np.concatenate(nlast); words = nwords
    return hits, counts

def family2(reps, p, L):
    hits, n = [], 0
    def rec(g):
        nonlocal n
        n += 1
        gamma = inv(g) + beta5 + g
        if all(commutes(word_mat(gamma, r[0], r[3], p)[None], r[2], p)[0] for r in reps):
            hits.append(g)
        if len(g) < L:
            for x in GENS:
                if not g or g[-1] != (x[0], -x[1]):
                    rec(g + [x])
    rec([])
    return hits, n

def braid_filter(hits_words, conj=False):
    """Split hits into those commuting with beta5 in B5 (Garside normal form, exact) and the rest."""
    from garside import normal_form, selftest
    assert selftest()
    comm_in_B5, rest = [], []
    for g in hits_words:
        gamma = (inv(g) + beta5 + g) if conj else g
        same = normal_form(gamma + beta5, 5) == normal_form(beta5 + gamma, 5)
        (comm_in_B5 if same else rest).append(g)
    return comm_in_B5, rest


if __name__ == "__main__":
    p1, p2 = 268435399, 268435361
    reps = setup(2, p1)
    h1, c1 = family1(reps, p1, 6)
    print("F1 counts", c1, "screen hits", len(h1), flush=True)
    reps2 = setup(3, p2)
    h1b = [h for h in h1 if all(commutes(word_mat(h, r[0], r[3], p2)[None], r[2], p2)[0] for r in reps2)]
    h2, n2 = family2(reps, p1, 4)
    print("F2 words", n2, "screen hits", len(h2), flush=True)
    h2b = [g for g in h2 if all(commutes(word_mat(inv(g) + beta5 + g, r[0], r[3], p2)[None], r[2], p2)[0] for r in reps2)]
    from garside import normal_form
    c1b, r1 = braid_filter(h1b)
    c2b, r2 = braid_filter(h2b, conj=True)
    out = {"p_screen": p1, "q_screen": 2, "p_confirm": p2, "q_confirm": 3,
           "F1": {"max_len": 6, "words_per_length": c1, "screen_hits": len(h1),
                  "hits_after_second_specialisation": len(h1b),
                  "hits_trivial_in_B5": sum(1 for h in c1b if normal_form(h, 5) == (0, ())),
                  "hits_commuting_with_beta5_in_B5": len(c1b),
                  "hits_not_commuting_in_B5": [str(h) for h in r1]},
           "F2": {"max_conjugator_len": 4, "words": n2, "screen_hits": len(h2),
                  "hits_after_second_specialisation": len(h2b),
                  "conjugates_commuting_with_beta5_in_B5": len(c2b),
                  "hits_not_commuting_in_B5": [str(g) for g in r2]}}
    print(json.dumps(out, indent=1))
