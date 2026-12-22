#!/usr/bin/env python3
"""Tait network with Reeb-pressure / strand-weighted edge multipliers (see
docs/audits/diatomic/2026-12-12-tait-pressure-weight-preregistration.md). arb arithmetic."""
import sys, json
sys.path.insert(0, 'computations/knots')
sys.path.insert(0, 'computations')
from tait_graph_hecke_tower_probe import tait_graph
from mass_at_3A_proper import atom_braid_word_3A
from flint import arb, arb_mat, ctx
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.constants import q_at
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)

set_compute_dps()
ctx.prec = 200
q = q_at(); h = q - 1 / q
P = q + 1 / q - 2
tanhl = (q - 1 / q) / (q + 1 / q)   # tanh(ln q)

def letters(A):
    Z = A // 2; N = A - Z
    W = atom_braid_word_3A(Z, N)
    out = []
    for c, d, g in W:
        t = -mp.mpf(d) / h
        out.append((int(g), arb(str(1 - 2 * t))))
    return out

F1W = '0.395'   # filtration factor per bond (scale of the weight, preregistered)

def multiplier(arm, g, kbond=0):
    interface = (g % 3 == 2)
    if arm == 'F1': return arb(F1W) if interface else arb(1)
    if arm == 'F2':
        if not interface: return arb(1)
        d = abs(g // 3 - kbond)
        return arb(str(q ** (-d)))
    if arm == 'E0': return arb(1)
    if arm == 'E1': return arb(str(P)) if interface else arb(1)
    if arm == 'E2': return arb(1) if interface else arb(str(P))
    k = 1 if arm == 'E3k1' else 2
    return arb(str((1 / (1 + tanhl) ** k))) if interface else arb(1)

def graph(word, n, mode, arm, kbond=0):
    verts, edges = tait_graph([(g, 1) for g, _ in word], n)
    out = []
    for (u, v, s, k), (g, w) in zip(edges, word):
        base = s * w if mode == 'S' else arb(1)
        out.append((u, v, base * multiplier(arm, g, kbond), k))
    return verts, out

def Geff(verts, edges, Aset, Bset):
    idx = {v: ('A' if v in Aset else 'B' if v in Bset else v) for v in verts}
    adj = {}
    for u, v, w, _ in edges:
        a, b = idx.get(u, u), idx.get(v, v)
        if a == b or w == 0: continue
        adj.setdefault(a, set()).add(b); adj.setdefault(b, set()).add(a)
    seen = set(); st = ['A', 'B']
    while st:
        x = st.pop()
        if x in seen: continue
        seen.add(x); st += [y for y in adj.get(x, ()) if y not in seen]
    U = sorted([x for x in seen if x not in ('A', 'B')], key=str)
    pos = {x: i for i, x in enumerate(U)}
    m = len(U)
    L = arb_mat(m, m); b = arb_mat(m, 1); GAA = arb(0)
    for u, v, w, _ in edges:
        a, c = idx.get(u, u), idx.get(v, v)
        if a == c or a not in seen or c not in seen: continue
        for x, y in ((a, c), (c, a)):
            if x in pos:
                L[pos[x], pos[x]] += w
                if y in pos: L[pos[x], pos[y]] -= w
                elif y == 'A': b[pos[x], 0] += w
            elif x == 'A':
                GAA += w
    try:
        x = L.solve(b) if m else None
    except Exception:
        return None
    G = GAA
    for u, v, w, _ in edges:
        a, c = idx.get(u, u), idx.get(v, v)
        if a == c or a not in seen or c not in seen: continue
        if a == 'A' and c in pos: G -= w * x[pos[c], 0]
        if c == 'A' and a in pos: G -= w * x[pos[a], 0]
    return G

def terminals(verts, k):
    odd = sorted({v[0] for v in verts})
    lo = max([j for j in odd if j <= 3 * k + 2], default=None)
    hi = min([j for j in odd if j >= 3 * k + 4], default=None)
    if lo is None or hi is None: return None
    return {v for v in verts if v[0] == lo}, {v for v in verts if v[0] == hi}

def bondavg(A, mode, arm):
    word = letters(A)
    vals = []
    for k in range(A - 1):
        verts, edges = graph(word, 3 * A, mode, arm, k)
        T = terminals(verts, k)
        if T is None: return None
        G = Geff(verts, edges, *T)
        if G is None: return None
        vals.append(G)
    return sum(vals, arb(0)) / len(vals)

if __name__ == '__main__':
    As = [8, 12, 17, 24, 40, 56]
    out = {}
    for arm in ('F1', 'F2'):
        for mode in ('U', 'S'):
            vals = {}
            for A in As:
                g = bondavg(A, mode, arm)
                vals[A] = None if g is None else g
            ok = all(v is not None for v in vals.values())
            ga = [vals[A] * A for A in As] if ok else None
            spread = None
            if ok:
                lo = min(abs(float(x.mid().str(15))) for x in ga) if False else None
            row = {str(A): (None if vals[A] is None else vals[A].str(10, radius=False)) for A in As}
            print(arm, mode, row, flush=True)
            out[arm + mode] = row
    json.dump(out, open('docs/audits/diatomic/2026-12-12-tait-filtration-output.json', 'w'), indent=1, default=_mpf_strict_json_default)
