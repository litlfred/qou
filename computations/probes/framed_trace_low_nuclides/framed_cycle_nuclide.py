#!/usr/bin/env python3
"""EXPLORATION: A=3 triangle bond word vs chain, raw and framed (N=2). See PREREGISTRATION_cycle.md.
Run from computations/ with PYTHONPATH=.:alpha:substrate:../tools/pyhecke/python:../tools/qou-substrate/python"""
import sys, json
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
import mpmath as mp
import framed_trace_low_nuclides as F
from mass_at_3A_proper import atom_braid_word_3A
import mass_binding_dashboard as D
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
q, h = F.q, F.h

def triangle_word(Z, N_):
    w = list(atom_braid_word_3A(Z, N_, include_inter=True))
    free = list(atom_braid_word_3A(Z, N_, include_inter=False))
    inter = [l for l in w if l not in free]
    ordering = ['p'] * Z + ['n'] * N_
    # bond letter for nucleons 1 and 3 (pair types): reuse the production letter of that pair
    pair = (ordering[0], ordering[2])
    cand = [l for l, k in zip(inter, range(2))]  # inter letters in chain order: (0,1) at g2, (1,2) at g5
    src = {('p', 'p'): None}
    # find production letter with same pair type from the chain bonds, else build it
    chain_pairs = [(ordering[0], ordering[1]), (ordering[1], ordering[2])]
    letter = None
    for pr, l in zip(chain_pairs, inter):
        if sorted(pr) == sorted(pair): letter = l
    if letter is None:
        raise SystemExit("no production letter of the needed pair type in chain: %s" % (pair,))
    c, d, g = letter
    s, si = (1.0, 0.0), (1.0, float(-h))
    conj = [(*s, 5), (*s, 4), (*s, 3)]
    undo = [(*si, 3), (*si, 4), (*si, 5)]
    return w + conj + [(c, d, 2)] + undo, free

def binding(word, free, n, y, Nfr):
    out = []
    for wd in (word, free):
        if Nfr is None:
            out.append(F.trace(wd, n, y))
        else:
            sc, w2 = F.framed(wd, Nfr); out.append(sc * F.trace(w2, n, y))
    return out

def main():
    from wedderburn_jones_markov import y_lambda_at
    alpha = D._constants()[2]; ame = D._ame_table(); res = {}
    for name, Z, N_ in (('3H', 1, 2), ('3He', 2, 1)):
        n = 3 * (Z + N_)
        y = {tuple(k): mp.mpf(str(v)) for k, v in y_lambda_at(n, q).items()}
        chain = atom_braid_word_3A(Z, N_, include_inter=True)
        free = atom_braid_word_3A(Z, N_, include_inter=False)
        tri, _ = triangle_word(Z, N_)
        bame = ame[(Z, Z + N_)][0]; row = {'B_AME': mp.nstr(bame, 8)}
        for wn, wd in (('chain', chain), ('triangle', tri)):
            r0 = binding(wd, free, n, y, 0); r = binding(wd, free, n, y, None); f = binding(wd, free, n, y, 2)
            row[wn + '_control_rel'] = mp.nstr(abs(r0[0] / r[0] - 1), 3)
            for tag, (a, fr_) in (('raw', (r[0], r[1])), ('framed', (f[0], f[1]))):
                B = alpha * mp.log(fr_ / a)
                row[f'{wn}_B_{tag}'] = mp.nstr(B, 10)
                row[f'{wn}_Berr_pct_{tag}'] = mp.nstr((B - bame) / bame * 100, 6)
        res[name] = row; print(name, json.dumps(row, default=_mpf_strict_json_default), flush=True)
    Path(__file__).with_name('framed_cycle_nuclide.out.json').write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default))

if __name__ == '__main__': main()
