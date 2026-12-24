"""Preregistered: docs/audits/2026-12-05-non-hyperbolic-knots-su2-bring.md sections 12-13.
Identify the closures of the gamma-gamma nuclear words (nucleon V^3, bond V^3) with SnapPy/spherogram."""
import warnings; warnings.filterwarnings("ignore")
import snappy, spherogram, json, statistics

def V(i, k=1): return [i, -(i+1)] * k           # (sigma_i sigma_{i+1}^-1)^k, 1-based strands
def word(*parts):
    w = []
    for p in parts: w += p
    return w

nuc = lambda s: V(s, 3)
words = {
 "2H free (V3 x V3)": word(nuc(1), nuc(4)),
 "2H atom, bond V(1)^3": word(nuc(1), nuc(4), V(2, 3)),
 "2H atom, bond V(2)^3": word(nuc(1), nuc(4), V(3, 3)),
 "3H/3He atom, bonds V^3": word(nuc(1), nuc(4), nuc(7), V(2, 3), V(5, 3)),
}
nstr = {k: (6 if k.startswith("2H") else 9) for k in words}
TARGETS = {"6_2": 4.400832, "8_11": 8.286317}
out = {}
for name, w in words.items():
    L = spherogram.Link(braid_closure=w)
    comps = len(L.link_components)
    pieces = []
    try:
        splits = L.split_link_diagram(destroy_original=False)
    except Exception as e:
        splits = [L]
    for S in splits:
        try:
            primes = S.connected_sum_components()
        except Exception:
            primes = [S]
        for P in primes:
            P.simplify("global")
            ncomp = len(P.link_components); ncross = len(P.crossings)
            rec = {"components": ncomp, "crossings": ncross}
            if ncross == 0:
                rec["type"] = "unlink component"
            else:
                vols = []
                for _ in range(25):
                    M = P.exterior(); M.randomize()
                    st = M.solution_type()
                    vols.append((st, float(M.volume())))
                geo = [v for st, v in vols if st == "all tetrahedra positively oriented"]
                rec["geometric_fraction"] = len(geo) / 25
                if len(geo) == 25:
                    rec["volume"] = statistics.mean(geo)
                    try: rec["identify"] = [str(x) for x in P.exterior().identify()]
                    except Exception: rec["identify"] = None
            pieces.append(rec)
    out[name] = {"strands": nstr[name], "components": comps, "n_split_pieces": len(splits), "prime_pieces": pieces}
    print(name, json.dumps(out[name], indent=1))
json.dump(out, open("computations/probes/gg-closure-identification.json", "w"), indent=1)
