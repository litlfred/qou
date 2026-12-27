#!/usr/bin/env python3
"""Tait-network pair conductance (see PREREGISTRATION.md). arb arithmetic, no float64."""
import sys, itertools, json
sys.path.insert(0,'computations/knots')
from tait_graph_hecke_tower_probe import tait_graph
from mass_at_3A_proper import atom_braid_word_3A
from flint import arb, arb_mat, ctx
import mpmath as mp
ctx.prec = 200
# HELD non-exact (owner card 2026-12-18 "Exact where possible, hold rest"): the p-n letter
# weight 1-2t = delta/2 carries delta = flavor_split_leading(q), a dilogarithm value
# (mass_at_3A_proper.atom_braid_word_3A), not a closed form; arb balls at 200 bits.
mp.mp.dps = 50
from qou_substrate.constants import q_at
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
q = q_at(); h = q - 1/q

def letters(A):
    Z = A//2; N = A-Z
    W = atom_braid_word_3A(Z, N)
    out = []
    for c,d,g in W:
        assert abs(mp.mpf(c)-1) < mp.mpf('1e-20')
        t = -mp.mpf(d)/h
        out.append((int(g), arb(mp.nstr(1-2*t, 50))))   # net weight factor on sigma
    return out

def graph(word, n, mode):
    # word: list of (gen, weight, exponent_sign) ; tait_graph takes (i,e) with e=+1 -> weight handled here
    verts, edges = tait_graph([(g, 1) for g,_,_ in word], n)
    return verts, [(u,v,(s*w if mode=='S' else arb(1)), k) for (u,v,s,k),(g,w,_) in zip(edges,word)]

def Geff(verts, edges, Aset, Bset):
    idx = {}
    for v in verts:
        idx[v] = 'A' if v in Aset else 'B' if v in Bset else v
    # connectivity from terminals
    adj = {}
    for u,v,w,_ in edges:
        a,b = idx.get(u,u), idx.get(v,v)
        if a==b: continue
        if w == 0: continue
        adj.setdefault(a,set()).add(b); adj.setdefault(b,set()).add(a)
    seen = set(); st = ['A','B']
    while st:
        x = st.pop()
        if x in seen: continue
        seen.add(x); st += [y for y in adj.get(x,()) if y not in seen]
    U = sorted([x for x in seen if x not in ('A','B')], key=str)
    pos = {x:i for i,x in enumerate(U)}
    m = len(U)
    L = arb_mat(m, m); b = arb_mat(m, 1); GAA = arb(0)
    for u,v,w,_ in edges:
        a,c = idx.get(u,u), idx.get(v,v)
        if a==c or a not in seen or c not in seen: continue
        for x,y in ((a,c),(c,a)):
            if x in pos:
                L[pos[x],pos[x]] += w
                if y in pos: L[pos[x],pos[y]] -= w
                elif y=='A': b[pos[x],0] += w
            elif x=='A':
                GAA += w
    # solve L x = b ; G = GAA - sum_{edges A-u} w x_u  (current out of A at V_A=1, V_B=0)
    try:
        x = L.solve(b) if m else None
    except Exception as e:
        return None
    G = GAA
    for u,v,w,_ in edges:
        a,c = idx.get(u,u), idx.get(v,v)
        if a==c or a not in seen or c not in seen: continue
        if a=='A' and c in pos: G -= w*x[pos[c],0]
        if c=='A' and a in pos: G -= w*x[pos[a],0]
    return G

def terminals(verts, k):
    odd = sorted({v[0] for v in verts})
    lo = max([j for j in odd if j <= 3*k+2], default=None)
    hi = min([j for j in odd if j >= 3*k+4], default=None)
    if lo is None or hi is None: return None
    return {v for v in verts if v[0]==lo}, {v for v in verts if v[0]==hi}

def run(A, mode):
    n = 3*A
    word = [(g,w,0) for g,w in letters(A)]
    verts, edges = graph(word, n, mode)
    res = {}
    for k in range(A-1):
        T = terminals(verts, k)
        if T is None: res[k] = None; continue
        G = Geff(verts, edges, *T)
        res[k] = G
    return res

if __name__ == '__main__':
    As = [int(a) for a in sys.argv[1:]] or [2,3,4,6,8,12,17,24]
    out = {}
    for A in As:
        for mode in ('S','U'):
            r = run(A, mode)
            mid = (A-2)//2
            def f(x): return None if x is None else str(x.str(12, radius=False))
            vals = [x for x in r.values() if x is not None]
            avg = None if not vals or len(vals)!=len(r) else sum(vals, arb(0))/len(vals)
            print(A, mode, 'single', f(r.get(mid)), 'bondavg', f(avg), 'nbonds', len(r), flush=True)
            out[f'{A}{mode}'] = {'single': f(r.get(mid)), 'bondavg': f(avg)}
    json.dump(out, open('computations/probes/sm36_tait_pair_conductance/probe.out.json','w'), indent=1, default=_mpf_strict_json_default)
