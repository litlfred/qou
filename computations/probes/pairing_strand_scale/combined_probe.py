"""Probe 7 (PREREGISTRATION_COMBINED.md). Exact arithmetic from stored witnesses and the corpus P formula."""
import json
from mpmath import mp, mpf, log
mp.dps = 30
q = mpf('1.1099785827513808'); z = q**3/(q**2+1)
mu = (z+1/q)/(q+1/q); f = q**2*(q**2-1)/(q**4+1)
P = -(mpf('0.51099895')/f)*log(mu)
ps = json.load(open('pairing-scale.witness.json'))
tgt = {k: mpf(v) for k, v in ps['target_Delta3_median'].items()}
t1r = {k: mpf(v['ratio_to_AME_Delta3'] if False else v) for k, v in ps['trials']['T1']['ratio_to_AME_Delta3'].items()}
T1 = {k: t1r[k]*tgt[k] for k in tgt}
d27 = mpf(json.load(open('rep.witness.json'))['q']['27'])
A = {'(17, 56)': 38, '(57, 150)': 107, '(151, 400)': 191}
models = {'C1': lambda k: P/2 + d27*T1[k], 'C2': lambda k: P + d27*T1[k], 'C3': lambda k: P/2}
out = {'P_MeV': mp.nstr(P, 12), 'dimq27': mp.nstr(d27, 10)}
ks = list(tgt)
for n, m in models.items():
    r = {k: m(k)/tgt[k] for k in ks}
    sl = log(m(ks[2])/m(ks[0]))/log(mpf(A[ks[2]])/A[ks[0]])
    ok = all(mpf('0.8') <= x <= mpf('1.25') for x in r.values()) and mpf('-0.40') <= sl <= mpf('-0.15')
    out[n] = {'ratio': {k: mp.nstr(v, 5) for k, v in r.items()}, 'slope': mp.nstr(sl, 4), 'passes': bool(ok)}
out['target_slope'] = mp.nstr(log(tgt[ks[2]]/tgt[ks[0]])/log(mpf(191)/38), 4)
json.dump(out, open('combined.witness.json', 'w'), indent=1); print(json.dumps(out, indent=1))
