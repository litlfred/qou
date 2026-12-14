"""The sqrt(-1) torsor on the finite orbit: is the braid mirror inner on the orbit's braid
group G_O, and do its implementers square to Bring's reflection?

Preregistered in docs/audits/2026-12-13-braid-mirror-vs-bring-reflection.md section 7
(commit 6fbc83aa6, before this script ran). Exact permutation-group computation
(sympy.combinatorics, Schreier-Sims); no floats.
"""
import io
import contextlib
import json
import os
import runpy

from sympy.combinatorics import Permutation, PermutationGroup

HERE = os.path.dirname(os.path.abspath(__file__))
with contextlib.redirect_stdout(io.StringIO()):
    g = runpy.run_path(os.path.join(HERE, 'braid_mirror_bring_reflection_probe.py'))
hstep, OrbB, tauB, alpha_t, MIRROR = (g[k] for k in ('hstep', 'OrbB', 'tauB', 'alpha_t', 'MIRROR'))

O = sorted(OrbB)
idx = {t: k for k, t in enumerate(O)}
n = len(O)
assert n == 720


def perm_of(f):
    return Permutation([idx[f(t)] for t in O])


S0 = perm_of(lambda t: hstep('s0', t))
S1 = perm_of(lambda t: hstep('s1', t))
G = PermutationGroup([S0, S1])
A = perm_of(alpha_t)

# mirror permutation M (beta.tauB -> mirror(beta).tauB)
Mmap = {tauB: tauB}
stack = [tauB]
while stack:
    t = stack.pop()
    for s in ('s0', 's0Inv', 's1', 's1Inv'):
        u, v = hstep(s, t), hstep(MIRROR[s], Mmap[t])
        if u in Mmap:
            assert Mmap[u] == v
        else:
            Mmap[u] = v
            stack.append(u)
M = Permutation([idx[Mmap[t]] for t in O])
assert M * M == Permutation(list(range(n)))
assert M * S0 * M == ~S0 and M * S1 * M == ~S1  # sympy: p*q applies p first

# centraliser C of G_O in Sym(O): beta.tauB -> beta.y with Stab(y) = Stab(tauB)
paths = {tauB: []}
order_ = [tauB]
for t in order_:
    for s in ('s0', 's1'):
        u = hstep(s, t)
        if u not in paths:
            paths[u] = paths[t] + [s]
            order_.append(u)


def act(word, t):
    for s in word:
        t = hstep(s, t)
    return t


C = []
for y in O:
    img = {}
    ok = True
    for t in O:
        img[t] = act(paths[t], y)
    # well defined + commuting check
    for t in O:
        for s in ('s0', 's1'):
            if img[hstep(s, t)] != hstep(s, img[t]):
                ok = False
                break
        if not ok:
            break
    if ok:
        C.append(Permutation([idx[img[t]] for t in O]))
CG = PermutationGroup(C) if C else None

out = {}
out['F1'] = {
    'order_G_O': int(G.order()),
    'order_Z_G_O': int(G.center().order()),
    'order_C': len(C),
    'alpha_in_C': A in C,
    'alpha_in_G_O': bool(G.contains(A)),
    'alpha_order': int(A.order()),
    'M_in_G_O': bool(G.contains(M)),
}
T = [M * c for c in C]
for t_ in T:
    assert t_ * S0 * ~t_ == ~S0 and t_ * S1 * ~t_ == ~S1
inner = [t_ for t_ in T if G.contains(t_)]
out['F2_mirror_inner'] = {'holds': bool(inner), 'n_implementers_in_G_O': len(inner), 'size_T': len(T)}
sq = {}
for t_ in inner:
    s2 = t_ * t_
    key = tuple(s2.array_form)
    sq.setdefault(key, []).append(t_)
squares = [Permutation(list(k)) for k in sq]
ident = Permutation(list(range(n)))
out['F3_squares'] = {
    'n_distinct_squares': len(squares),
    'squares_are_identity': [s2 == ident for s2 in squares],
    'squares_orders': [int(s2.order()) for s2 in squares],
    'squares_central': [all(s2 * x == x * s2 for x in (S0, S1)) for s2 in squares],
}
out['F4_alpha_is_a_square'] = any(s2 == A for s2 in squares)
torsor = bool(inner) and len(squares) == 1 and squares[0] != ident
out['answer_torsor'] = torsor
out['answer_linked_to_orientation'] = torsor and squares[0] == A
# context: structure of G_O
out['context'] = {
    'S0_order': int(S0.order()), 'S1_order': int(S1.order()),
    'S0S1_order': int((S0 * S1).order()),
    'G_O_is_transitive': bool(G.is_transitive()),
    'C_group_order': int(CG.order()) if CG else 0,
    'M_alpha_commute': M * A == A * M,
}
json.dump(out, open(os.path.join(HERE, 'finite_orbit_torsor_probe.out.json'), 'w'), indent=1)
for k, v in out.items():
    print(k, ':', v)
