import sys, json
sys.path.insert(0, "/home/user/qou/tools/qou-substrate/python")
from qou_substrate.precision import set_compute_dps; set_compute_dps()
import mpmath as mp
q0 = mp.mpf("1.1099785827513808"); bottle = mp.mpf("878.4"); Vpdg = mp.mpf("0.97373"); gl = mp.mpf("1.2630")
qn = lambda k, b: (b**k - b**-k)/(b - 1/b)
def g(arm, b):
    r = qn(3, b)/qn(2, b)**2
    return mp.mpf(5)/3*r if arm == "5/3" else (3 - 4/qn(3, b))*r
def V2(b): h = b - 1/b; return qn(2, b)**2/(qn(2, b)**2 + 4*h**2)
tau0 = {"5/3": mp.mpf("895.32887549138312691598718736896682735516353865327997265740"),
        "sharedG": mp.mpf("878.57580292436212574796873055325405906452725102912931001230")}
born = {"5/3": mp.mpf("0.0030733210095537893460630194704787423271512804576337038444"),
        "sharedG": mp.mpf("0.0030134532873549730171180763845673279016513503317503057449")}
tauR1 = {"5/3": mp.mpf("890.80350475767220857404794369604861246067695857988052336745"),
         "sharedG": mp.mpf("874.20414207017066490549775178914068874743284299870871236502")}
def tau(arm, b, read, fscale=1):
    lam = lambda bb: g(arm, bb)*(1 + (born[arm] if read == "R1" else 0))
    t0 = tauR1[arm] if read == "R1" else tau0[arm]
    return t0*V2(q0)*(1+3*lam(q0)**2)/(V2(b)*(1+3*lam(b)**2))*fscale
me = mp.mpf("0.51099895000"); al = 1/mp.mpf("137.035999084")
def f0(D):
    W0 = D/me; return mp.quad(lambda W: mp.sqrt(W*W-1)*W*(W0-W)**2, [1, W0])
def fF(D):
    W0 = D/me; R = mp.mpf("0.84")/mp.mpf("386.15926796")
    gam = mp.sqrt(1-al**2)
    def F(W):
        p = mp.sqrt(W*W-1); y = al*W/p
        return 2*(1+gam)*(2*p*R)**(2*gam-2)*mp.e**(mp.pi*y)*abs(mp.gamma(gam+1j*y))**2/mp.gamma(2*gam+1)**2
    return mp.quad(lambda W: F(W)*mp.sqrt(W*W-1)*W*(W0-W)**2, [1, W0])
cells = {"exp": mp.mpf("1.293332"), "one_sided": mp.mpf("1.289137"), "scored": mp.mpf("1.459343")}
out = {"T3": {}}
for k, D in cells.items():
    out["T3"][k] = {"f0": mp.nstr(f0(D), 10), "fF": mp.nstr(fF(D), 10)}
sc = {}
for k in ("one_sided", "scored"):
    sc[k] = {"f0": f0(cells["exp"])/f0(cells[k]), "fF": fF(cells["exp"])/fF(cells[k])}
    out["T3"][k]["tau_scale_f0"] = mp.nstr(sc[k]["f0"], 7); out["T3"][k]["tau_scale_fF"] = mp.nstr(sc[k]["fF"], 7)
out["T3"]["sanity_fF_over_f0_exp"] = mp.nstr(fF(cells["exp"])/f0(cells["exp"]), 6)
out["T3"]["sanity_1.6887_over_f0_exp"] = mp.nstr(mp.mpf("1.6887")/f0(cells["exp"]), 6)
def scan(arm, read, fs):
    ok = []; N = 2001
    for i in range(N):
        b = mp.mpf(1) + mp.mpf(i)/10000 if i else mp.mpf("1.00001")
        v = mp.sqrt(V2(b)); t = tau(arm, b, read, fs)
        if abs(v-Vpdg)/Vpdg <= mp.mpf("0.0025") and abs(t-bottle) <= bottle/100: ok.append(b)
    return (mp.nstr(min(ok), 6), mp.nstr(max(ok), 6), len(ok)) if ok else None
def bV():
    return mp.findroot(lambda b: mp.sqrt(V2(b)) - Vpdg, mp.mpf("1.11"))
bv = bV(); out["bV"] = mp.nstr(bv, 8); out["V_at_bV"] = mp.nstr(mp.sqrt(V2(bv)), 8)
out["T1"] = {}; out["T2"] = {}
for arm in tau0:
    for read in ("R0", "R1"):
        out["T1"][f"{arm}_{read}_expEndpoint"] = scan(arm, read, 1)
        out["T1"][f"{arm}_{read}_oneSided_f0"] = scan(arm, read, sc["one_sided"]["f0"])
        out["T1"][f"{arm}_{read}_oneSided_fF"] = scan(arm, read, sc["one_sided"]["fF"])
        t = tau(arm, bv, read)
        out["T2"][f"{arm}_{read}"] = {"tau_at_bV": mp.nstr(t, 7), "rel_vs_bottle": mp.nstr((t-bottle)/bottle, 4),
            "g_A_at_bV": mp.nstr(g(arm, bv), 6), "g_A_vs_lattice": mp.nstr((g(arm, bv)-gl)/gl, 4),
            "tau_q0": mp.nstr(tau(arm, q0, read), 7)}
print(json.dumps(out, indent=1)); json.dump(out, open("weak_one_b.witness.json", "w"), indent=1)
