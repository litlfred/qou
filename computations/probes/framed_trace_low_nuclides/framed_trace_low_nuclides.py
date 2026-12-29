#!/usr/bin/env python3
"""Framed trace (Conditional) vs raw trace on the low nuclides. See PREREGISTRATION.md.

Run from computations/ with PYTHONPATH=.:../tools/pyhecke/python:../tools/qou-substrate/python
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys, json
from pathlib import Path
for p in ('.', 'alpha', 'substrate'):
    sys.path.insert(0, p)
import mpmath as mp
import chi_monotone_transfer as cmt
import chi_general_word as cgw
from mass_at_3A_proper import atom_braid_word_3A
from q_parameter import Q_50_DIGIT_STR
from _li_2_q_util import flavor_split_leading
import mass_binding_dashboard as D

from _precision import set_compute_dps
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
set_compute_dps(60)
q = mp.mpf(str(Q_50_DIGIT_STR))
h = q - 1 / q
delta = flavor_split_leading(q)
B_TEMPLATES = [mp.mpf(0), mp.mpf(1), mp.mpf(1) / 2, mp.mpf(1) / 2 - delta / 4]

_EXTRA = []
_orig = cmt._d_templates
def _patched(qq, hh):
    return _orig(qq, hh) + list(_EXTRA)
cmt._d_templates = _patched


def lift(word):
    """Per letter: b (sigma^-1 weight), a = 1-b, from the d tag."""
    out = []
    for c, d, g in word:
        bt = -mp.mpf(d) / h
        k = min(range(4), key=lambda i: abs(bt - B_TEMPLATES[i]))
        assert abs(bt - B_TEMPLATES[k]) < mp.mpf('1e-9'), (d, g)
        out.append((B_TEMPLATES[k], g))
    return out


def exponent_sum(word):
    return sum(1 - 2 * b for b, g in lift(word))


def framed(word, N):
    """(scalar, word') with word' letters (1, d_tag, g) registered as templates."""
    _EXTRA.clear()
    scal = mp.mpf(1)
    new = []
    for b, g in lift(word):
        a = 1 - b
        cp = a * q ** (-N) + b * q ** N
        dp = -b * q ** N * h
        dtag = dp / cp
        scal *= cp
        _EXTRA.append(dtag)
        new.append((1.0, float(dtag), g))  # float64-ok: dtag is an integer-valued template tag keying the d-template table, not a computed quantity
    return scal, new


def trace(word, n, y):
    chi = cgw.chi_all_lambda_any(word, n, fast=False)
    return sum((y[l] * chi[l] for l in y if l in chi), mp.mpf(0))


def tr_pair(Z, N_, Nfr):
    from wedderburn_jones_markov import y_lambda_at
    n = 3 * (Z + N_)
    y = {tuple(k): mp.mpf(str(v)) for k, v in y_lambda_at(n, q).items()}
    res = []
    for inter in (True, False):
        w = atom_braid_word_3A(Z, N_, include_inter=inter)
        if Nfr is None:
            res.append((trace(w, n, y), exponent_sum(w)))
        else:
            sc, w2 = framed(w, Nfr)
            # all framed letters must be registered before any classification
            res.append((sc * trace(w2, n, y), exponent_sum(w)))
    return res  # [(atom, e_atom), (free, e_free)]


def main():
    Nfr = 2
    alpha = D._constants()[2]  # dashboard alpha = tower-summed E0 (4.2275 MeV)
    names = [('2H', 1, 1), ('3H', 1, 2), ('3He', 2, 1), ('4He', 2, 2), ('6Li', 3, 3), ('7Li', 3, 4)]
    ame = D._ame_table()
    from codata_constants import M_N_MEV_VALIDATION as mn_, M_P_MEV_VALIDATION as mp_
    mpc, mnc = D._nucleon_mass_canonical(None, None)
    out = {}
    for name, Z, N_ in names:
        r0 = tr_pair(Z, N_, 0)  # control: N=0
        raw = tr_pair(Z, N_, None)
        fr = tr_pair(Z, N_, Nfr)
        ctrl = max(abs(r0[i][0] / raw[i][0] - 1) for i in (0, 1))
        (ta, ea), (tf, ef) = raw
        (tar, _), (tfr, _) = fr
        bame = ame[(Z, Z + N_)][0]
        mu_can = Z * mpc + N_ * mnc
        mu = Z * mp.mpf(str(mp_)) + N_ * mp.mpf(str(mn_))
        m_meas = mu - bame
        row = {'Z': Z, 'N': N_, 'control_N0_rel': mp.nstr(ctrl, 3),
               'e_atom': mp.nstr(ea, 8), 'e_free': mp.nstr(ef, 8), 'e_bonds': mp.nstr(ea - ef, 8)}
        wr = D._chain_writhe_shift(Z, N_, alpha)  # production's own (1-h)^(1/2) writhe shift
        for tag, (a, f) in (('raw', (ta, tf)), ('fr', (tar, tfr))):
            for bn, B in (('sym', alpha * mp.log(f / a)), ('can0', alpha * (f - a))) + ((('symprod', alpha * mp.log(f / a) + wr),) if tag == 'raw' else ()):
                M = mu_can - B
                row[f'B_{bn}_{tag}'] = mp.nstr(B, 12)
                row[f'M_{bn}_{tag}'] = mp.nstr(M, 12)
                row[f'err_pct_{bn}_{tag}'] = mp.nstr((M - m_meas) / m_meas * 100, 8)
        row['B_AME'] = mp.nstr(bame, 10)
        row['M_meas'] = mp.nstr(m_meas, 12)
        out[name] = row
        print(name, json.dumps(row, default=_mpf_strict_json_default), flush=True)
    Path('framed_trace_low_nuclides.out.json').write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default))


if __name__ == '__main__':
    main()
