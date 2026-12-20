#!/usr/bin/env python3
"""EXPLORATION: complete bond graph K_A, A=3,4, framed vs raw. See PREREGISTRATION_complete.md.
Run from computations/ with PYTHONPATH=.:alpha:substrate:../tools/pyhecke/python:../tools/qou-substrate/python"""
import sys, json
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
import mpmath as mp
import framed_trace_low_nuclides as F
from mass_at_3A_proper import atom_braid_word_3A
import mass_binding_dashboard as D
h = F.h
import chi_general_word as _cgw
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
_orig = _cgw.chi_all_lambda_any
def _fast(word, n, **kw):
    kw['fast'] = (n >= 12)
    return _orig(word, n, **kw)
F.cgw.chi_all_lambda_any = _fast

def complete_word(Z, N_):
    chain = atom_braid_word_3A(Z, N_, include_inter=True)
    free = atom_braid_word_3A(Z, N_, include_inter=False)
    inter = [l for l in chain if l not in free]
    order = ['p'] * Z + ['n'] * N_
    A = Z + N_
    typ = {}
    for k, l in enumerate(inter):
        typ[tuple(sorted((order[k], order[k + 1])))] = l
    s, si = (1.0, 0.0), (1.0, float(-h))
    w = list(chain)
    for i in range(A):
        for j in range(i + 2, A):
            t = tuple(sorted((order[i], order[j])))
            if t not in typ:
                return None, free
            c, d, _ = typ[t]
            gens = list(range(3 * j - 1, 3 * (i + 1) - 1, -1))
            w += [(*s, g) for g in gens] + [(c, d, 3 * i + 2)] + [(*si, g) for g in reversed(gens)]
    return w, free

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
    for name, Z, N_ in [t for t in (('3H', 1, 2), ('3He', 2, 1), ('4He', 2, 2)) if len(sys.argv) < 2 or t[0] in sys.argv[1:]]:
        n = 3 * (Z + N_)
        y = {tuple(k): mp.mpf(str(v)) for k, v in y_lambda_at(n, F.q).items()}
        K, free = complete_word(Z, N_)
        if K is None: print(name, 'pair type missing'); continue
        bame = ame[(Z, Z + N_)][0]; row = {'B_AME': mp.nstr(bame, 8)}
        r0 = binding(K, free, n, y, 0); r = binding(K, free, n, y, None); f = binding(K, free, n, y, 2)
        row['control_rel'] = mp.nstr(abs(r0[0] / r[0] - 1), 3)
        for tag, (a, fr_) in (('raw', r), ('framed', f)):
            B = alpha * mp.log(fr_ / a)
            row[f'B_{tag}'] = mp.nstr(B, 10); row[f'Berr_pct_{tag}'] = mp.nstr((B - bame) / bame * 100, 6)
        res[name] = row; print(name, json.dumps(row, default=_mpf_strict_json_default), flush=True)
        Path(__file__).with_name('framed_complete_graph_%s.out.json' % name).write_text(json.dumps(row, indent=1, default=_mpf_strict_json_default))

if __name__ == '__main__': main()
