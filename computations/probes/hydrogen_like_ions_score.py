"""Score He II and Li III shell oscillator strengths against NIST (fetched after predictions were committed)."""
import csv, json, re, sys, collections
pred = json.load(open("computations/probes/hydrogen_like_ions_predictions.json"))["pred"]
def load(path):
    rows = list(csv.reader((l for l in open(path) if l.strip()), delimiter="\t"))
    return rows[0], rows[1:]
res = {}
for Z, path in (("2", "computations/data/nist-asd-h1/he2-lines.tsv"), ("3", "computations/data/nist-asd-h1/li3-lines.tsv")):
    h, rows = load(path); ix = {k: i for i, k in enumerate(h)}
    acc = collections.defaultdict(float); lower = collections.defaultdict(dict); grades = collections.defaultdict(set)
    for r in rows:
        if len(r) < 16 or r[ix["fik"]] == "fik" or r[ix["Type"]].strip('"'): continue
        try: f = float(r[ix["fik"]].strip('"')); gi = int(r[ix["g_i"]])
        except ValueError: continue
        mi, mk = re.match(r"(\d+)", r[ix["conf_i"]].strip('"')), re.match(r"(\d+)", r[ix["conf_k"]].strip('"'))
        if not (mi and mk): continue
        n, n2 = int(mi.group(1)), int(mk.group(1)); key = f"{n}->{n2}"
        acc[key] += gi * f
        lower[key][(r[ix["conf_i"]], r[ix["J_i"]])] = gi
        grades[key].add(r[ix["Acc"]])
    out = []
    for key, v in pred[Z].items():
        if key.startswith("_") or key not in acc: continue
        n = int(key.split("->")[0])
        complete = sum(lower[key].values()) == 2 * n * n
        nist = acc[key] / (2 * n * n)
        out.append({"line": key, "pred": v, "nist_shell": nist, "err_pct": (v - nist) / nist * 100, "grades": sorted(grades[key]), "lower_complete": complete})
    res[Z] = out
    ok = [o for o in out if o["lower_complete"]]
    print("Z", Z, "complete shells", len(ok), "of", len(out))
    for o in ok: print(" ", o["line"], round(o["pred"], 6), round(o["nist_shell"], 6), round(o["err_pct"], 4), o["grades"])
    if ok: print("  mean|err|", sum(abs(o["err_pct"]) for o in ok) / len(ok))
json.dump(res, open(sys.argv[1], "w"), indent=1)
