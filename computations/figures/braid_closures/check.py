import os
import sympy as sp, json
from braidlib import *
s=sp.symbols('s')
out={}
# braid identities via Burau (faithful on B3)
g_def = WORDS["mu"] + inv(WORDS["e"])
same = sp.simplify(burau(g_def) - burau(WORDS["g"])) == sp.zeros(3)
out["g = mu e^-1 equals s0^2 V s0^-2 (Burau, faithful on B3)"] = bool(same)
for k in ["e","mu","V2","V","g","C0","C2a","K7","C1","C2b","C3a","C3b","C3c"]:
    w=WORDS[k]; comps,lk = linking_numbers(w)
    out[k] = {"components": len(comps), "linking": {str(a):str(b) for a,b in lk.items()},
              "alexander": str(alexander(w)), "jones(s=t^1/2)": str(jones(w)), "writhe": sum(e for _,e in w)}
out["ref jones T(2,2) skein"]=str(jones_skein_T2(2)); out["ref jones T(2,4) skein"]=str(jones_skein_T2(4))
out["ref jones 4_1"]="s^-4 - s^-2 + 1 - s^2 + s^4"
print(json.dumps(out, indent=1, ensure_ascii=False))
json.dump(out, open(os.path.join(os.path.dirname(os.path.abspath(__file__)),"braid-closure-invariants.json"),"w"), indent=1, ensure_ascii=False)
# Markov-reduced 2-strand forms
for name,w in {"e_reduced s0^2 in B2":[(0,1)]*2, "mu_reduced s0^4 in B2":[(0,1)]*4, "C2a_reduced s0^6 in B2":[(0,1)]*6, "K7_reduced s0^6 in B2 (positive Markov destabilisation of s0^6 s1)":[(0,1)]*6}.items():
    out[name]={"alexander":str(alexander(w,2)),"jones":str(jones(w,2))}
    print(name, out[name])
json.dump(out, open(os.path.join(os.path.dirname(os.path.abspath(__file__)),"braid-closure-invariants.json"),"w"), indent=1, ensure_ascii=False)
# SL2Z images, corpus convention s0->R, s1->L^-1
R=sp.Matrix([[1,1],[0,1]]); Linv=sp.Matrix([[1,0],[-1,1]])
img={(0,1):R,(0,-1):R.inv(),(1,1):Linv,(1,-1):Linv.inv()}
def rho(w):
    M=sp.eye(2)
    for x in w: M=M*img[x]
    return M
print("rho V",rho(WORDS["V"]).tolist(),"rho g",rho(WORDS["g"]).tolist(), "R^2 RL R^-2", (R**2*rho(WORDS["V"])*R**-2).tolist())
print("eig RL", sp.Matrix([[2,1],[1,1]]).eigenvects())
# SnapPy identifications of the closures and of the punctured-torus bundles of the connectors (optional dependency)
try:
    import snappy
    ids={}
    for k in ["e","mu","V2","C0","C2a","K7","C1","C2b","C3a","C3b","C3c"]:
        bw=[(i+1)*e for i,e in WORDS[k]]; L=snappy.Link(braid_closure=bw); L.simplify("global")
        M=L.exterior(); ids[k]={"crossings_after_simplify":len(L.crossings),"identify":[str(x) for x in M.identify()],"volume":str(M.volume())}
    # rho(C2a e^-1) is conjugate to R^3 L (checked above by brute force), bundle b++RRRL
    for nm,spec in {"connector mu e^-1 (RL)":"b++RL","connector C2a e^-1 (R^3L)":"b++RRRL"}.items():
        M=snappy.Manifold(spec); ids[nm]={"identify":[str(x) for x in M.identify()],"volume":str(M.volume())}
    for k in ["mu","C0","C2a","K7","C1","C2b","C3a","C3b","C3c"]:
        ids[f"trace rho({k} e^-1)"]=str(rho(WORDS[k]+inv(WORDS["e"])).trace())
    out["snappy"]=ids
except ImportError:
    out["snappy"]="snappy not installed; identifications not recomputed"
json.dump(out, open(os.path.join(os.path.dirname(os.path.abspath(__file__)),"braid-closure-invariants.json"),"w"), indent=1, ensure_ascii=False)
print(json.dumps(out["snappy"],indent=1)[:1500])
