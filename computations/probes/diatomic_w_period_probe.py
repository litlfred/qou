"""Signed-channel Gibbs weight W and period coefficient (issue 13793). Prereg:
docs/audits/diatomic/2026-12-12-w-period-signed-channel-preregistration.md. mpmath only."""
import json, sys, os, random, mpmath as mp
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'tools', 'qou-substrate', 'python'))
from qou_substrate.precision import set_compute_dps
set_compute_dps()
_J = lambda x: mp.nstr(x, 12)
q = mp.mpf("1.1099785827513808075916690956107688798744991218736"); alpha = 1/mp.mpf("137.035999177"); a0 = mp.mpf("0.529177210903")
Qm = (q-1)**2/q; base = Qm/alpha
br3 = q+1+1/q; br2 = q+1/q
per = dict(H=1, C=2, N=2, O=2, F=2, Cl=3, Br=4, I=5)
S = {"H2": ("h2","H","H"), "HCl": ("hydrogen-chloride","H","Cl"), "N2": ("nitrogen","N","N"), "CO": ("carbon-monoxide","C","O"),
     "O2": ("oxygen","O","O"), "NO": ("nitric-oxide","N","O"), "F2": ("fluorine","F","F"), "Cl2": ("chlorine","Cl","Cl"),
     "Br2": ("bromine","Br","Br"), "I2": ("iodine","I","I")}
d = {}
for m, (k, A, B) in S.items():
    J = json.load(open(f"library/nist-webbook-{k}/constants.json")); c = J.get("X_state") or J["X_1Sigma_g_plus"]
    d[m] = (mp.mpf(per[A]+per[B])/2, mp.mpf(str(c["r_e"]))/a0)
def cstar(items):
    # least squares on relative error: minimise sum ((base(1+c x) - rho)/rho)^2, x = pbar-1
    sxx = sum((base*x/rho)**2 for x, rho in items); sxy = sum((base*x/rho)*((rho-base)/rho) for x, rho in items)
    return sxy/sxx
items = [(p-1, rho) for p, rho in d.values()]
cs = cstar(items)
loo = {m: cstar([(p-1, rho) for mm, (p, rho) in d.items() if mm != m]) for m in d}
random.seed(0); bs = []
for _ in range(10000):
    smp = [random.choice(items) for _ in items]
    if sum(x for x, _ in smp) == 0: continue
    bs.append(cstar(smp))
bs.sort(); lo, hi = bs[int(0.025*len(bs))], bs[int(0.975*len(bs))]
menu = {"1/sqrt([3])": 1/mp.sqrt(br3), "1/[3]": 1/br3, "1/[2]": 1/br2, "q-1": q-1, "1/q": 1/q, "1/sqrt([2])": 1/mp.sqrt(br2), "1/2": mp.mpf(1)/2, "1/3": mp.mpf(1)/3}
inint = [k for k, v in menu.items() if lo <= v <= hi]
P1 = abs(cs/menu["1/sqrt([3])"]-1) < 0.05
P2 = len(inint) >= 3
# Part B
r = -1/q
def W(a, b, k): return a*q**k + b*r**k
def Nstar(a, b, k): return -k*(W(a, b, k+1)-W(a, b, k))/W(a, b, k)
tab = {}
for nm, (a, b) in {"signed(1,-1)": (1, -1), **{f"pos b/a={x}": (1, x) for x in (0.1, 0.33, 1, 3, 10)}}.items():
    tab[nm] = {k: Nstar(mp.mpf(a), mp.mpf(b), k) for k in range(1, 16)}
sg = tab["signed(1,-1)"]
P3 = all(sg[k] > 0 for k in (1, 3, 5, 7, 9)) and 1.9 < max(sg.values()) < 2.2 and max(sg, key=lambda k: sg[k]) in (4, 5, 6)
P4 = all(abs(v-mp.nint(v)) > 0.05 for v in sg.values())
pos_even = {nm: [k for k, v in t.items() if v > 0] for nm, t in tab.items() if nm.startswith("pos")}
P5 = all(all(k % 2 == 0 for k in ks) for ks in pos_even.values()) and all(max(tab[nm].values()) < max(sg.values()) for nm in pos_even)
out = dict(cstar=cs, loo=loo, boot95=[lo, hi], menu=menu, menu_inside=inint, P1=P1, P2=P2, N_star={nm: {k: v for k, v in t.items()} for nm, t in tab.items()},
           pos_positive_k=pos_even, P3=P3, P4=P4, P5=P5)
json.dump(out, open("docs/audits/diatomic/2026-12-12-w-period-output.json", "w"), indent=1, default=_J)
print("c*", mp.nstr(cs, 5), "boot95", mp.nstr(lo, 4), mp.nstr(hi, 4), "LOO", mp.nstr(min(loo.values()), 4), mp.nstr(max(loo.values()), 4))
print("menu inside:", inint, "P1", P1, "P2", P2)
for nm, t in tab.items(): print(nm, {k: mp.nstr(v, 3) for k, v in t.items()})
print("P3", P3, "P4", P4, "P5", P5, pos_even)
