import json, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from exact_rows import X, load, pw, med, val, nstr
d = load()
rows = []
for r in d['rows']:
    Z, N = r['Z'], r['N']; A = Z+N
    if A < 16: continue
    Cc, B, Ba = X(r['Cc']), X(r['Bwit']), X(r['Bame'])
    rows.append(dict(Z=Z, N=N, A=A, I=X(N-Z)/A, delta=Ba-B, R=(Ba+Cc)/(B+Cc), B=B, Ba=Ba, Cc=Cc))
bands = [(16,40),(41,90),(91,150),(151,250)]
def spread(v): return max(v, key=val)/min(v, key=val)
out = {'n': len(rows), 'bands': {}}
bd = {}
for lo, hi in bands:
    s = [r for r in rows if lo <= r['A'] <= hi]
    bd[(lo,hi)] = s
    m_dA = med([r['delta']/r['A'] for r in s]); m_d23 = med([r['delta']/pw(X(r['A']), X(2)/3) for r in s]); m_R = med([r['R'] for r in s])
    # OLS delta/A on I^2
    x = [r['I']**2 for r in s]; y = [r['delta']/r['A'] for r in s]
    xm = sum(x)/len(x); ym = sum(y)/len(y)
    sl = sum((a-xm)*(b-ym) for a,b in zip(x,y))/sum((a-xm)**2 for a in x)
    ic = ym - sl*xm
    out['bands'][f'{lo}-{hi}'] = dict(n=len(s), med_delta_per_A=nstr(m_dA,6), med_delta_over_A23=nstr(m_d23,6), med_R=nstr(m_R,6), slope_I2=nstr(sl,6), intercept=nstr(ic,6))
    bd[(lo,hi)] = (s, m_dA, m_d23, m_R, sl, ic)
heavy = [k for k in bd if k[0] >= 41]
sp = lambda i: spread([bd[k][i] for k in heavy])
out['spread_heavy'] = {'delta_per_A': nstr(sp(1),5), 'delta_over_A23': nstr(sp(2),5), 'R': nstr(sp(3),5), 'intercept': nstr(spread([bd[k][5] for k in heavy]),5)}
out['spread_all4'] = {'delta_per_A': nstr(spread([bd[k][1] for k in bd]),5), 'R': nstr(spread([bd[k][3] for k in bd]),5)}
out['slope_signs'] = [nstr(bd[k][4],4) for k in bd]
# Q4 diagnostic factor
f = med([r['R'] for r in rows if r['A'] >= 41]); out['f'] = nstr(f, 8)
def err(rs, fac):
    return sum(abs((r['B']+r['Cc'])*fac - r['Cc'] - r['Ba'])/r['Ba'] for r in rs)/len(rs)*100
out['mean_err_pct_prod_A16up'] = nstr(err(rows, 1), 5); out['mean_err_pct_factor'] = nstr(err(rows, f), 5)
out['by_band_err'] = {f'{lo}-{hi}': [nstr(err(bd[(lo,hi)][0],1),4), nstr(err(bd[(lo,hi)][0],f),4)] for lo,hi in bands}
# overall mean over all 2542 incl A<16 unaffected
print(json.dumps(out, indent=1)); json.dump(out, open('computations/probes/strong_deficit_volume_order/result.json','w'), indent=1)
