"""Reading W6 (preregistered addendum): edges on the 6-port budget, cells on the 3-pair cap.
Diagnostic only; AME2020 is the comparison boundary. mpmath."""
import sys, os, json
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, HERE)
import extensive_term_contact_probe as P  # reuses evaluator (re-runs the base probe, cheap)
mp, ev = P.mp, P.ev
from coulomb_energy import coulomb_energy_mev
def edge6(Z, N):
    A = Z + N; c = ev.complex_for_a(A); pp, npf = c["p_pref"], c["n_pref"]; isp = [False]*A
    for i in (pp[:Z] if Z <= len(pp) else pp + npf[:Z-len(pp)]): isp[i] = True
    deg = [0]*A
    for u, v, _ in c["edge_caps"]: deg[u] += 1; deg[v] += 1
    cap = [min(mp.mpf(1), mp.mpf(6)/max(1, d)) for d in deg]
    bl = ev.b_pair_mev*ev.w_like_ratio; s = mp.mpf(0)
    for u, v, _ in c["edge_caps"]:
        ce = mp.sqrt(cap[u]*cap[v]); s += (ev.b_pair_mev if isp[u] != isp[v] else bl)*ce
    return s
out = []
for x in P.rows:
    Z, N, A = x["Z"], x["N"], x["A"]
    B = x["R"] + ev.evaluate(Z, N)["b_strong_MeV"] - mp.mpf(coulomb_energy_mev(Z, A, cell="one"))
    bw6 = ev.evaluate(Z, N)["b_strong_MeV"] - x["e"] + edge6(Z, N) - mp.mpf(coulomb_energy_mev(Z, A, cell="one"))
    out.append((A, B, bw6))
res = {}
rels = sorted(abs(b6-B)/B for A, B, b6 in out)
res["count"] = len(out)
res["mean_abs_pct"] = mp.nstr(100*mp.fsum(rels)/len(rels), 5)
res["median_abs_pct"] = mp.nstr(100*(rels[len(rels)//2] if len(rels) % 2 else (rels[len(rels)//2-1]+rels[len(rels)//2])/2), 5)
res["within_10pct"] = sum(1 for r in rels if r <= mp.mpf("0.1"))
res["status"] = "Conditional on QOU.Nuclear.BondFundamentalPortConjecture.BondUsesOneFundamentalPort (no instance); reading, not derived"
for lo, hi in [(2, 16), (17, 56), (57, 150), (151, 400)]:
    sel = [o for o in out if lo <= o[0] <= hi]
    res[f"signed_pct_{lo}-{hi}"] = mp.nstr(100*mp.fsum((b6-B)/B for A, B, b6 in sel)/len(sel), 5)
big = [o for o in out if o[0] >= 16]
X = [mp.mpf(a)**(-mp.mpf(1)/3) for a, _, _ in big]; Y = [(B-b6)/a for a, B, b6 in big]
n = len(X); sx, sy = mp.fsum(X), mp.fsum(Y); sxx = mp.fsum(t*t for t in X); sxy = mp.fsum(a*b for a, b in zip(X, Y))
sl = (n*sxy-sx*sy)/(n*sxx-sx*sx); res["resid_mV"] = mp.nstr((sy-sl*sx)/n, 5); res["resid_mS"] = mp.nstr(-sl, 5)
from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json
_w = {"probe": "w6_reading", "beans": ["qou-brng", "qou-h1e0"], "data": res}
_w.setdefault("scriptFile", os.path.basename(__file__))
_WB.stamp_staleness_metadata(_w, script_path=__file__, q0_anchor="proton",
                             q0_anchor_reason="reuses the base probe evaluator at q_at(85), the proton pin")
atomic_write_json(os.path.join(HERE, "w6-reading.witness.json"), _w)
print(json.dumps(res, indent=2))
