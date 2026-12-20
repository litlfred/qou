"""Class-level collision network probe (preregistered: PREREGISTRATION.md in this folder, commit
13d3284e8fe, before this script first ran).

Exact rationals throughout. Reuses the network builder and the two-nucleon word of
computations/probes/electrical_collision_network_probe.py. Two weightings:
  word-level : c(sigma^+) = q, c(sigma^-) = 1/q, q = 6/5 (H1);
  signed     : Goldman-Kauffman, c = s * k with s the crossing sign and k = +1 for an edge across a
               white strip (horizontal) and -1 for an edge inside a black strip (vertical), so the
               sign is taken relative to the checkerboard shading (H2, H3).
Representatives of the same braid: the word, every insertion of sigma_i^e sigma_i^-e, every
applicable braid relation sigma_i sigma_j sigma_i <-> sigma_j sigma_i sigma_j (|i-j| = 1, all
letters of one sign) and every far commutation.
"""
import importlib.util, json, pathlib, sys
from fractions import Fraction

HERE = pathlib.Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("ecn", HERE.parent / "electrical_collision_network_probe.py")
ecn = importlib.util.module_from_spec(spec); spec.loader.exec_module(ecn)

N = 6
Q = Fraction(6, 5)

def network(letters, mode):
    net = ecn.build_tait_black_network(N, letters, Fraction(1), Fraction(1))
    edges = []
    for e in net["edges"]:
        if mode == "word":
            c = Q if e["sign"] > 0 else 1 / Q
        else:
            k = 1 if e["kind"] == "horizontal_bridge" else -1
            c = Fraction(e["sign"] * k)
        edges.append((e["u"], e["v"], c))
    return len(net["vertices"]), edges, net["bot_terminals"][1], net["bot_terminals"][5]

def reff(letters, mode):
    n, edges, s, t = network(letters, mode)
    try:
        return ecn.eff_res_fraction(n, edges, s, t)
    except Exception as exc:  # singular grounded Laplacian: recorded, not a failure
        return f"singular ({type(exc).__name__})"

def representatives(word):
    reps = {"word": word}
    for p in range(len(word) + 1):
        for g in range(N - 1):
            for e in (1, -1):
                reps[f"ins{p}:s{g}^{e}"] = word[:p] + [(g, e, "ins"), (g, -e, "ins")] + word[p:]
    for p in range(len(word) - 2):
        (a, sa, ta), (b, sb, tb), (c, sc, tc) = word[p:p + 3]
        if a == c and abs(a - b) == 1 and sa == sb == sc:
            reps[f"rel{p}"] = word[:p] + [(b, sa, tb), (a, sa, ta), (b, sa, tc)] + word[p + 3:]
    for p in range(len(word) - 1):
        (a, sa, ta), (b, sb, tb) = word[p:p + 2]
        if abs(a - b) >= 2:
            reps[f"comm{p}"] = word[:p] + [(b, sb, tb), (a, sa, ta)] + word[p + 2:]
    return reps

out = {"q": str(Q), "words": {}}
for m in (1, 2, 3):
    w = ecn.make_two_nucleon_letters(3, 3, m)
    reps = representatives(w)
    row = {"n_representatives": len(reps)}
    for mode in ("word", "signed"):
        vals = {k: reff(v, mode) for k, v in reps.items()}
        distinct = sorted({str(x) for x in vals.values()})
        row[mode] = {"R_eff_word": str(vals["word"]), "distinct_values": len(distinct),
                     "sample_distinct": distinct[:6],
                     "differing_examples": [k for k, x in vals.items() if str(x) != str(vals["word"])][:6]}
    out["words"][f"W(3,3;{m})"] = row

w = out["words"]
out["H1_pass"] = any(r["word"]["distinct_values"] > 1 for r in w.values())
out["H2_pass"] = all(r["signed"]["distinct_values"] == 1 for r in w.values())
out["H3_signed_R_eff_by_m"] = {k: r["signed"]["R_eff_word"] for k, r in w.items()}
json.dump(out, sys.stdout, indent=1)
print()
