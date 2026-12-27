import os, sys, json
HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, os.path.join(REPO, "tools", "qou-substrate", "python"))
from qou_substrate.precision import set_compute_dps; set_compute_dps()
from qou_substrate.witness import q0_stamped
import mpmath as mp
from qou_substrate.constants import q_at  # proton-pinned q0 at full precision (reference-literal ratchet)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
q = q_at(mp.mp.dps); n = lambda k: (q**k-q**-k)/(q-1/q)
y11 = q**2/(q**2+1)**2; y2 = 1-y11
e = mp.mpf("2.953"); AMEW = json.load(open(os.path.join(REPO, "computations", "ame-2020-binding-energies.witness.json")))
ames = AMEW["data"]["B_deuteron_MeV"]; ame = mp.mpf(str(ames))  # read from the corpus AME witness, not a literal
rel = lambda a,b: abs(a-b)/b
r = {}
r["B1_share"] = "1/2"; r["B1_cell_rel"] = mp.nstr(rel(e/2, ame),5)
d10 = n(3)*n(1); d01 = n(1)*n(3); s = d10+d01
r["B2_share_deuteron"] = mp.nstr(d10/s,10); r["B2_share_like"] = mp.nstr(d01/s,10); r["B2_cell_rel"] = mp.nstr(rel(e*d10/s, ame),5)
w10 = y2*y11; w01 = y11*y2
r["B3_w10"]=mp.nstr(w10,10); r["B3_w01"]=mp.nstr(w01,10); r["B3_w11"]=mp.nstr(y2*y2,10); r["B3_w00"]=mp.nstr(y11*y11,10)
r["B3_cell_rel"]=mp.nstr(rel(e*w10, ame),5); r["B3_like_vs_y2_rel"]=mp.nstr(rel(w01,y2),5)
r["symmetric_under_S_T"] = bool(d10==d01 and w10==w01)
c1 = rel(e/2, ame) < 0.01 and rel(mp.mpf(1)/2, y2) < 0.02
c2 = rel(e*d10/s, ame) < 0.01 and rel(d01/s, y2) < 0.02
c3 = rel(e*w10, ame) < 0.01 and rel(w01, y2) < 0.02
r["B1_pass"], r["B2_pass"], r["B3_pass"] = bool(c1), bool(c2), bool(c3)
r["any_pass"] = bool(c1 or c2 or c3)
print(json.dumps(r, indent=1, default=_mpf_strict_json_default)); json.dump(q0_stamped(r, "proton"), open(os.path.join(HERE, "stbranch.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
