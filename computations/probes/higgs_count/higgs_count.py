"""Which scalars on Λ^odd(colour ⊕ weak*) have a D=4 Yukawa with one Λ^even generation. Exact."""
import sys, json, itertools
sys.path.insert(0, "../decorated_enumeration")
import importlib.util
spec = importlib.util.spec_from_file_location("de", "../decorated_enumeration/decorated_enumeration.py")
de = importlib.util.module_from_spec(spec); sys.argv = ["x", "/dev/null"]; spec.loader.exec_module(de)
odd = {}
for a in range(4):
    for b in range(3):
        if (a + b) % 2 == 0: continue
        colour = {0: "1", 1: "f", 2: "fb", 3: "1"}[a]; weak = {0: "1", 1: "f", 2: "1"}[b]
        odd[(a, b)] = (colour, weak, 3 * b - 2 * a)
ferm = ["Q", "uc", "dc", "L", "ec", "nuc"]
out = {}
for (a, b), (c, w, y) in sorted(odd.items()):
    S = de.rep(C=c, W=w, y6=y)
    cb = {"1": "1", "f": "fb", "fb": "f"}[c]; wb = {"1": "1", "f": "fb"}[w]
    Sc = de.rep(C=cb, W=wb, y6=-y)
    hits = []
    for i, j in itertools.combinations_with_replacement(range(6), 2):
        fi, fj = ferm[i], ferm[j]
        for lab, s in (("S", S), ("S+", Sc)):
            if fi == fj:
                pair = de.power(de.BLOCKS[fi][0], 2, True)
            else:
                pair = de.tensor(de.BLOCKS[fi][0], de.BLOCKS[fj][0])
            n = de.n0(de.tensor(pair, s))
            if n: hits.append(f"{fi} {fj} {lab}" + (f" x{n}" if n > 1 else ""))
    out[f"a={a},b={b} ({c},{w},6Y={y})"] = hits
    print(f"a={a} b={b} colour={c} weak={w} 6Y={y}:", hits)
json.dump(out, open("higgs_count_results.json", "w"), indent=1)
