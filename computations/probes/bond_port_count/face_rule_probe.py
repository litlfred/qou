import sys, os
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, os.path.join(COMPD, "probes", "extensive_term_contact"))
import extensive_term_contact_probe as P
mp, ev = P.mp, P.ev
from coulomb_energy import coulomb_energy_mev
def errs(Z, N, x):
    A = Z+N; c = ev.complex_for_a(A); pp, npf = c["p_pref"], c["n_pref"]; isp = [False]*A
    for i in (pp[:Z] if Z <= len(pp) else pp+npf[:Z-len(pp)]): isp[i] = True
    deg = [0]*A; adj = [set() for _ in range(A)]
    for u, v, _ in c["edge_caps"]: deg[u] += 1; deg[v] += 1; adj[u].add(v); adj[v].add(u)
    bl = ev.b_pair_mev*ev.w_like_ratio; w6 = mp.mpf(0); face = mp.mpf(0); prod = mp.mpf(0)
    for u, v, ce in c["edge_caps"]:
        w = ev.b_pair_mev if isp[u] != isp[v] else bl
        c6 = mp.sqrt(min(mp.mpf(1), mp.mpf(6)/max(1, deg[u]))*min(mp.mpf(1), mp.mpf(6)/max(1, deg[v])))
        tri = len(adj[u] & adj[v]) > 0
        w6 += w*c6; prod += w*ce; face += w*(c6 if tri else ce)
    r = ev.evaluate(Z, N); EC = mp.mpf(coulomb_energy_mev(Z, A, cell="one"))
    B = x["R"] + r["b_strong_MeV"] - EC; base = r["b_strong_MeV"] - x["e"] - EC
    return [abs((base+t-B)/B) for t in (prod, w6, face)] + [(base+face-B)/B]
bands = [(5, 16), (17, 56), (57, 150), (151, 400)]; acc = {b: [] for b in bands}; allr = []
for x in P.rows:
    Z, N, A = x["Z"], x["N"], x["A"]
    if A < 5: continue
    e = errs(Z, N, x); allr.append(e)
    for b in bands:
        if b[0] <= A <= b[1]: acc[b].append(e)
f = lambda rs, i: mp.nstr(100*mp.fsum(r[i] for r in rs)/len(rs), 5)
print('overall n=%d  prod %s  W6 %s  face %s (%%)' % (len(allr), f(allr, 0), f(allr, 1), f(allr, 2)))
for b in bands: print(b, len(acc[b]), 'prod', f(acc[b], 0), 'W6', f(acc[b], 1), 'face', f(acc[b], 2), 'face signed', f(acc[b], 3))
