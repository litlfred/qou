"""Direct local strong-dB (cells incident to the flipped site) vs two-absolute difference, A<=20. mpmath."""
import sys, os, json
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, os.path.join(ROOT, "computations")); sys.path.insert(0, os.path.join(HERE, "..", "composite_beta_error_split"))
import mpmath as mp
from qou_substrate.constants import q_at
from qou_substrate.witness import atomic_write_json
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator
import composite_beta_error_split_probe as P
mp.mp.dps = 50
q = q_at(50)
from mass_table_comprehensive import borromean_mass_prediction, M_E_MEV
nuc = borromean_mass_prediction(q, 1, 0)
ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(M_E_MEV)), nuc["m_p_pred_MeV"], max_a=30)
rows, _ = P.load(); meas, bame = P.measured_set()

def labels(comp, Z, A):
    pp, npf = comp["p_pref"], comp["n_pref"]; is_p = [False]*A
    for i in (pp[:Z] if Z <= len(pp) else pp + npf[:Z-len(pp)]): is_p[i] = True
    return is_p

def local_diff(Z, N):
    A = Z+N; comp = ev.complex_for_a(A); a = labels(comp, Z, A); b = labels(comp, Z+1, A)
    flipped = [i for i in range(A) if a[i] != b[i]]
    if len(flipped) != 1 or not b[flipped[0]]: return None
    f = flipped[0]; s = mp.mpf(1)/2
    bl = ev.b_pair_mev*ev.w_like_ratio
    wf = ev.b_pair_mev*ev.rho_q1; wt = ev.b_pair_mev*ev.rho_q1**2
    e = lambda L, u, v: ev.b_pair_mev if L[u] != L[v] else bl
    d = s*mp.fsum(e(b,u,v)-e(a,u,v) for u,v,_c in comp["edge_caps"] if f in (u,v))
    d += wf*mp.fsum(c*(((b[i]+b[j]+b[k]) in (1,2)) - ((a[i]+a[j]+a[k]) in (1,2))) for i,j,k,c in comp["tri_caps"] if f in (i,j,k))
    d += wt*mp.fsum(c*((sum(b[x] for x in (i,j,k,m))==2) - (sum(a[x] for x in (i,j,k,m))==2)) for i,j,k,m,c in comp["tet_caps"] if f in (i,j,k,m))
    d += ev.w_hinge*mp.fsum(c*((sum(b[x] for x in t1)==2 and sum(b[x] for x in t2)==2) - (sum(a[x] for x in t1)==2 and sum(a[x] for x in t2)==2))
                            for _u,_v,t1,t2,c in comp["hinge_caps"] if f in set(t1)|set(t2))
    return d

T = []
for (A, Z), _ in rows.items():
    if A > 20 or (A, Z) not in meas or (A, Z+1) not in bame or (A, Z) not in bame: continue
    ld = local_diff(Z, A-Z)
    if ld is None: continue
    absd = ev.strong_contact_budget_mev(Z+1, A-Z-1) - ev.strong_contact_budget_mev(Z, A-Z)
    T.append((A, Z, ld, absd, bame[(A,Z+1)]-bame[(A,Z)], meas[(A,Z)]))
maxdiff = max(abs(t[2]-t[3]) for t in T)
def fit(x, y):
    n=len(x); mx=sum(x)/n; my=sum(y)/n; sxx=sum((a-mx)**2 for a in x); sxy=sum((a-mx)*(b-my) for a,b in zip(x,y)); syy=sum((b-my)**2 for b in y)
    c=sxy/sxx; return c, sxy**2/(sxx*syy)
x=[mp.mpf(4*(t[0]-2*t[1]-1))/t[0] for t in T]
cl, rl = fit(x, [t[2] for t in T]); ce, re_ = fit(x, [t[4] for t in T])
out = dict(n=len(T), E1_max_abs_local_minus_absolute_MeV=mp.nstr(maxdiff,5), slope_local=mp.nstr(cl,5), r2_local=mp.nstr(rl,4),
           slope_ame=mp.nstr(ce,5), r2_ame=mp.nstr(re_,4))
print(json.dumps(out, indent=1))
atomic_write_json(os.path.join(HERE,"beta-word-difference.witness.json"), dict(description="Local word-difference vs absolute, A<=20, strong part only (scope a)", q0Anchor="proton",
    checks={"E1_exact": maxdiff < mp.mpf("1e-40")}, allPassed=maxdiff < mp.mpf("1e-40"), data=out), indent=1, ensure_ascii=True)
