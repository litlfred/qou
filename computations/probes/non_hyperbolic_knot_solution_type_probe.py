"""Follow-up to non_hyperbolic_knot_inventory_probe.py: Regina recognise() returned null on cusped
Seifert exteriors, so P1's SFS half is not certified by it. Weaker, honest substitute: SnapPy
solution_type over 25 retriangulations for family A and B. Never a certificate of non-hyperbolicity."""
import warnings; warnings.filterwarnings("ignore")
import snappy, spherogram, collections, json
fam = {"T(2,%d)"%n:[1]*n for n in range(2,8)} | {"T(3,4)":[1,2]*4,"T(3,5)":[1,2]*5} | {"V^%d"%k:[1,-2]*k for k in range(2,7)}
out = {}
for name, w in fam.items():
    L = spherogram.ClosedBraid(w); c = collections.Counter()
    for _ in range(25):
        M = L.exterior(); M.randomize(); c[M.solution_type()] += 1
    out[name] = dict(c); print(name, dict(c))
json.dump(out, open("computations/probes/non-hyperbolic-knot-solution-type.json","w"), indent=1)
