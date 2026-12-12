import sys, json
sys.path.insert(0, "/home/user/qou/tools/qou-substrate/python")
from qou_substrate.precision import set_compute_dps; set_compute_dps()
import mpmath as mp
q = mp.mpf("1.1099785827513808"); n = lambda k: (q**k-q**-k)/(q-1/q)
y11 = q**2/(q**2+1)**2; y2 = 1-y11
e = mp.mpf("2.953"); ame = mp.mpf("2.2246")
rel = lambda a,b: abs(a-b)/b
r = {}
r["B1_share"] = "1/2"; r["B1_cell_rel"] = mp.nstr(rel(e/2, ame),5)
d10 = n(3)*n(1); d01 = n(1)*n(3); s = d10+d01
r["B2_share_deuteron"] = mp.nstr(d10/s,10); r["B2_share_like"] = mp.nstr(d01/s,10); r["B2_cell_rel"] = mp.nstr(rel(e*d10/s, ame),5)
w10 = y2*y11; w01 = y11*y2
r["B3_w10"]=mp.nstr(w10,10); r["B3_w01"]=mp.nstr(w01,10); r["B3_w11"]=mp.nstr(y2*y2,10); r["B3_w00"]=mp.nstr(y11*y11,10)
r["B3_cell_rel"]=mp.nstr(rel(e*w10, ame),5); r["B3_like_vs_y2_rel"]=mp.nstr(rel(w01,y2),5)
r["symmetric_under_S_T"] = bool(d10==d01 and w10==w01)
r["any_pass"] = False
print(json.dumps(r, indent=1)); json.dump(r, open("stbranch.witness.json","w"), indent=1)
