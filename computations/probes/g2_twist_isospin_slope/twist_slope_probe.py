from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped
import json, os
from qou_substrate.precision import set_compute_dps  # noqa: E402
import mpmath as mp
set_compute_dps(30)
here = os.path.dirname(os.path.abspath(__file__))
rows = json.load(open(os.path.join(here, 'per_row.json')))
def s(d): return 4*d if d >= 2 else (0 if d == 1 else 4*d - 8)
cands = {'C0': lambda d, A: mp.mpf(s(d)), 'C1': lambda d, A: mp.mpf(s(d))/A, 'C2': lambda d, A: mp.mpf(4*d-4)/A}
def score(sel):
    r = [mp.mpf(str(x['need'])) - mp.mpf(str(x['model'])) - mp.mpf(str(x['pauli'])) for x in sel]
    mean = mp.fsum(r)/len(r); sst = mp.fsum((y-mean)**2 for y in r)
    out = {'n': len(sel)}
    for k, f in cands.items():
        xs = [f(x['N']-x['Z'], x['A']) for x in sel]
        c = mp.fsum(a*b for a, b in zip(xs, r))/mp.fsum(a*a for a in xs)
        sse = mp.fsum((y-c*a)**2 for a, y in zip(xs, r))
        out[k] = {'scale': mp.nstr(c, 8), 'R2': mp.nstr(1 - sse/sst, 6)}
    return out
res = {'all': score(rows), 'odd_A': score([x for x in rows if x['A'] % 2 == 1])}
ok = {'P1': True, 'P2': True, 'P3': True}
for k, v in res.items():
    R = {c: mp.mpf(v[c]['R2']) for c in cands}
    ok['P1'] &= R['C0'] < R['C1']
    ok['P2'] &= abs(R['C1'] - R['C2']) < mp.mpf('0.02')
    ok['P3'] &= mp.mpf(v['C1']['scale']) > 0 and mp.mpf(v['C2']['scale']) > 0
    print(k, json.dumps(v, default=_mpf_strict_json_default))
print({k: bool(v) for k, v in ok.items()})
json.dump(q0_stamped({'results': res, 'predictions_held': {k: bool(v) for k, v in ok.items()},
           'scope': '(a) diagnostic; AME is the comparison target only; nothing wired'}, "proton"),
          open(os.path.join(here, 'twist-slope.witness.json'), 'w'), indent=1, default=_mpf_strict_json_default)

# ---- addendum (post hoc): with intercept, centred R^2 ----
def score_int(sel):
    r = [mp.mpf(str(x['need'])) - mp.mpf(str(x['model'])) - mp.mpf(str(x['pauli'])) for x in sel]
    n = len(r); mr = mp.fsum(r)/n; sst = mp.fsum((y-mr)**2 for y in r); out = {}
    for k, f in cands.items():
        xs = [f(x['N']-x['Z'], x['A']) for x in sel]; mx = mp.fsum(xs)/n
        sxx = mp.fsum((a-mx)**2 for a in xs); sxy = mp.fsum((a-mx)*(y-mr) for a, y in zip(xs, r))
        c = sxy/sxx; out[k] = {'slope': mp.nstr(c, 8), 'intercept': mp.nstr(mr - c*mx, 8), 'R2': mp.nstr(sxy*sxy/(sxx*sst), 6)}
    return out
add = {'all': score_int(rows), 'odd_A': score_int([x for x in rows if x['A'] % 2 == 1])}
for k, v in add.items(): print('with-intercept', k, json.dumps(v, default=_mpf_strict_json_default))
w = json.load(open(os.path.join(here, 'twist-slope.witness.json'))); w['addendum_with_intercept_post_hoc'] = add
from witness_base import WitnessBuilder as _WB_prov  # noqa: E402  provenance (bean qou-7aum)
_WB_prov.stamp_staleness_metadata(w, script_path=__file__, engine=w.get("engine") or "python")
json.dump(w, open(os.path.join(here, 'twist-slope.witness.json'), 'w'), indent=1, default=_mpf_strict_json_default)
