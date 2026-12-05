"""Q2/Q3 of PREREGISTRATION.md: does W6's overbinding sit on nodes whose raw degree cannot be a
neutral single-strand node (degree not in {0,2,3,4,6})?  Diagnostic only; AME2020 is the comparison
boundary; nothing enters a proof or production.  mpmath throughout; rank statistics use Fractions."""
import sys, os, json
from fractions import Fraction
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
EXT = os.path.join(COMPD, "probes", "extensive_term_contact")
sys.path.insert(0, EXT)
import extensive_term_contact_probe as P
mp, ev = P.mp, P.ev
from coulomb_energy import coulomb_energy_mev
GOOD = {0, 2, 3, 4, 6}

def analyse(Z, N):
    A = Z + N; c = ev.complex_for_a(A); pp, npf = c["p_pref"], c["n_pref"]; isp = [False]*A
    for i in (pp[:Z] if Z <= len(pp) else pp + npf[:Z-len(pp)]): isp[i] = True
    deg = [0]*A
    for u, v, _ in c["edge_caps"]: deg[u] += 1; deg[v] += 1
    bad = [d not in GOOD for d in deg]
    bl = ev.b_pair_mev*ev.w_like_ratio
    tot_extra = mp.mpf(0); bad_extra = mp.mpf(0); w6 = mp.mpf(0)
    for u, v, ce in c["edge_caps"]:
        w = ev.b_pair_mev if isp[u] != isp[v] else bl
        c6 = mp.sqrt(min(mp.mpf(1), mp.mpf(6)/max(1, deg[u]))*min(mp.mpf(1), mp.mpf(6)/max(1, deg[v])))
        extra = w*(c6-ce); w6 += w*c6; tot_extra += extra
        if bad[u] or bad[v]: bad_extra += extra
    return deg, bad, w6, tot_extra, bad_extra

def spearman(xs, ys):
    def ranks(a):
        o = sorted(range(len(a)), key=lambda i: a[i]); r = [Fraction(0)]*len(a); i = 0
        while i < len(o):
            j = i
            while j+1 < len(o) and a[o[j+1]] == a[o[i]]: j += 1
            for k in range(i, j+1): r[o[k]] = Fraction(i+j, 2)+1
            i = j+1
        return r
    rx, ry = ranks(xs), ranks(ys); n = len(xs); mx = sum(rx)/n; my = sum(ry)/n
    sxy = sum((a-mx)*(b-my) for a, b in zip(rx, ry)); sxx = sum((a-mx)**2 for a in rx); syy = sum((b-my)**2 for b in ry)
    return mp.mpf(sxy.numerator)/sxy.denominator/mp.sqrt(mp.mpf(sxx.numerator)/sxx.denominator*mp.mpf(syy.numerator)/syy.denominator)

rows = []
for x in P.rows:
    Z, N, A = x["Z"], x["N"], x["A"]
    if A < 5: continue
    deg, bad, w6e, extra, bextra = analyse(Z, N)
    r = ev.evaluate(Z, N); EC = mp.mpf(coulomb_energy_mev(Z, A, cell="one"))
    B = x["R"] + r["b_strong_MeV"] - EC
    bw6 = r["b_strong_MeV"] - x["e"] + w6e - EC
    rows.append(dict(Z=Z, N=N, A=A, err=(bw6-B)/B, fbad=mp.mpf(sum(bad))/A, extra=extra, bextra=bextra))

res = {"rows_A_ge_5": len(rows)}
sel = [r for r in rows if abs(r["N"]-r["Z"]) <= 1 and r["A"] <= 56]
res["Q2_rows"] = len(sel)
res["Q2_spearman"] = mp.nstr(spearman([r["fbad"] for r in sel], [r["err"] for r in sel]), 5)
sel2 = [r for r in rows if 5 <= r["A"] <= 16]
te = mp.fsum(r["extra"] for r in sel2); be = mp.fsum(r["bextra"] for r in sel2)
res["Q3_rows"] = len(sel2); res["Q3_share_of_extra_on_bad_edges"] = mp.nstr(be/te, 5)
res["Q3_mean_bad_node_fraction_A5_16"] = mp.nstr(mp.fsum(r["fbad"] for r in sel2)/len(sel2), 5)
for lo, hi in [(5, 16), (17, 56), (57, 150), (151, 400)]:
    s = [r for r in rows if lo <= r["A"] <= hi]
    res[f"bad_node_fraction_{lo}-{hi}"] = mp.nstr(mp.fsum(r["fbad"] for r in s)/len(s), 5)
    res[f"extra_share_on_bad_edges_{lo}-{hi}"] = mp.nstr(mp.fsum(r["bextra"] for r in s)/mp.fsum(r["extra"] for r in s), 5)
res["Q2_pass"] = bool(mp.mpf(res["Q2_spearman"]) >= mp.mpf("0.30"))
res["Q2_fail"] = bool(mp.mpf(res["Q2_spearman"]) < mp.mpf("0.15"))
res["Q3_pass"] = bool(be/te >= mp.mpf("0.5")); res["Q3_fail"] = bool(be/te < mp.mpf("0.3"))
# light named nuclei: degrees and error
named = {}
for (Z, N) in [(2, 2), (3, 3), (6, 6), (8, 8), (14, 14), (20, 20)]:
    deg, bad, *_ = analyse(Z, N); r = [q for q in rows if q["Z"] == Z and q["N"] == N]
    named[f"{Z+N}"] = {"degrees": sorted(set(deg)), "bad_frac": mp.nstr(mp.mpf(sum(bad))/len(deg), 4), "err_W6": mp.nstr(r[0]["err"], 5) if r else None}
res["named"] = named
from qou_substrate.witness import WitnessBuilder as _WB, atomic_write_json
w = {"probe": "bond_port_neutrality", "beans": ["qou-brng", "qou-h1e0"], "data": res, "scriptFile": os.path.basename(__file__)}
_WB.stamp_staleness_metadata(w, script_path=__file__, q0_anchor="proton", q0_anchor_reason="reuses the base probe evaluator at q_at(85), the proton pin")
atomic_write_json(os.path.join(HERE, "bond-port-neutrality.witness.json"), w)
print(json.dumps(res, indent=2))
