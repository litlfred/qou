#!/usr/bin/env python3
# polynomial_q_not_applicable: integer braid words and SnapPy link identification. No q, no float
# value enters a statement; volumes are printed only to identify links.
"""conj:canonical-closure-torus-chain on the live (Borromean-core) canonical word.

Preregistered in docs/audits/2026-12-14-torus-chain-live-word-prereg.md before the first run
(issue #14291, bean qou-72du). Checks: P1 the live word is not a chain form; P2 mu = A+1;
P3 the grouped word reproduces the old chain form; P4 the nucleon-block links; P5 the
connected-sum decomposition; then whether the alternating nucleon links are two-bridge.
"""
import sys, itertools
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent)); sys.path.insert(0, str(HERE.parent / 'substrate'))
from canonical_braid_crossings import atom_canonical_crossings, sign_for_ctype
import snappy

def word(Z, N, order, avg):
    return [(g, sign_for_ctype(k) or avg) for g, k in atom_canonical_crossings(Z, N, intra_order=order)]

def runs(w):
    r = []
    for g, s in w:
        if r and r[-1][0] == g:
            r[-1][1] += s
            if r[-1][1] == 0: r.pop()
        else: r.append([g, s])
    gens = [g for g, _ in r]
    return r, gens == sorted(gens) and len(gens) == len(set(gens))

def mu(w, n):
    p = list(range(n))
    for g, _ in w: p[g], p[g+1] = p[g+1], p[g]
    seen, c = set(), 0
    for i in range(n):
        if i not in seen:
            c += 1; j = i
            while j not in seen: seen.add(j); j = p[j]
    return c

def snap(w, n):
    # SnapPy braid: generator i>0 is sigma_i on strands i,i+1 (1-based); sign by sign
    return snappy.Link(braid_closure=[(g+1)*s for g, s in w])

ISO = [(1,0),(0,1),(1,1),(1,2),(2,1),(2,2),(3,3),(4,4),(5,5),(6,6),(5,7),(7,5)]
print("== P1/P2/P3 ==")
P1 = P2 = P3 = True
for Z, N in ISO:
    A = Z+N
    for avg in (1, -1):
        wl = word(Z, N, "borromean", avg); wg = word(Z, N, "grouped", avg)
        _, chl = runs(wl); _, chg = runs(wg)
        ml, mg = mu(wl, 3*A), mu(wg, 3*A)
        P1 &= (not chl); P2 &= (ml == A+1); P3 &= (chg and mg == A+1)
        print(f"Z={Z} N={N} avg={avg:+d}  live chain={chl} mu={ml}   grouped chain={chg} mu={mg}")
print("P1", P1, "P2", P2, "P3", P3)

print("== P4: nucleon blocks, all 4 resolutions of the two averaged letters ==")
for name, (Z, N) in (("proton", (1,0)), ("neutron", (0,1))):
    raw = atom_canonical_crossings(Z, N, intra_order="borromean")
    avg_idx = [i for i, (g, k) in enumerate(raw) if sign_for_ctype(k) == 0]
    for signs in itertools.product((1,-1), repeat=len(avg_idx)):
        w = [(g, sign_for_ctype(k)) for g, k in raw]
        for i, s in zip(avg_idx, signs): w[i] = (w[i][0], s)
        L = snap(w, 3); L.simplify('global')
        M = L.exterior()
        try: ids = [str(x) for x in M.identify()]
        except Exception as e: ids = [f"err {e}"]
        print(f"{name} signs={signs} word={' '.join(f'{g}{chr(43) if s>0 else chr(45)}' for g,s in w)}")
        print(f"   comps={len(L.link_components)} crossings={len(L.crossings)} alt={L.is_alternating()} "
              f"vol={float(M.volume()):.4f} sol={M.solution_type()} id={ids} split={len(L.split_link_diagram())>1}")

print("== P5: deconnect_sum on uniform branches ==")
for Z, N in [(1,1),(2,1),(1,2),(2,2)]:
    for avg in (1,-1):
        L = snap(word(Z, N, "borromean", avg), 3*(Z+N))
        parts = L.deconnect_sum()
        print(f"Z={Z} N={N} avg={avg:+d} summands={len(parts)} comps={[len(p.link_components) for p in parts]}")

# ---- two-bridge test (two_bridge_search.py) ----
from math import gcd
from spherogram import RationalTangle

def is_two_bridge(name, p):
    M = snappy.Link(name).exterior()
    hits = []
    for q in range(1, p):
        if gcd(p, q) != 1: continue
        B = RationalTangle(q, p).denominator_closure()
        if len(B.link_components) != 2: continue
        N = B.exterior()
        try:
            if abs(float(N.volume()) - float(M.volume())) > 1e-6: continue
            if M.is_isometric_to(N): hits.append(q)
        except Exception as e:
            hits.append(f"q={q} err {e}")
    return hits

for name, p in (('L7a6', 14), ('L9a21', 50), ('L11a252', 124), ('L4a1', 4), ('L6a3', 6)):
    print(name, 'det', p, 'isometric 2-bridge b(p,q) for q in', is_two_bridge(name, p))
