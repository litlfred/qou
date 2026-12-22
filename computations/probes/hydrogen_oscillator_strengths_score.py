"""Score preregistered hydrogen shell oscillator strengths against NIST ASD (fetched after the predictions were committed)."""
import csv, json, re, sys, collections
pred = json.load(open("computations/probes/hydrogen_oscillator_strengths_predictions.json"))["shell"]
rows = list(csv.reader(open("computations/data/nist-asd-h1/h1-lines.tsv"), delimiter="\t"))
hdr = rows[0]; ix = {h: i for i, h in enumerate(hdr)}
def num(s): return float(s.strip('"').strip("[]")) if s.strip('"').strip("[]") else None
acc = collections.defaultdict(float); acc_sum = collections.defaultdict(float); cnt_sum = collections.Counter(); gsum = {}; grades = collections.defaultdict(set); cnt = collections.Counter()
for r in rows[1:]:
    if len(r) < 16: continue
    ci, ck = r[ix["conf_i"]].strip('"'), r[ix["conf_k"]].strip('"')
    mi, mk = re.match(r"(\d+)", ci), re.match(r"(\d+)", ck)
    try: f = num(r[ix["fik"]]) if r[ix["fik"]].strip('"') else None
    except ValueError: continue          # repeated header rows inside the NIST file
    if not (mi and mk) or f is None: continue
    n, n2 = int(mi.group(1)), int(mk.group(1))
    key = f"{n}->{n2}"
    if key not in pred: continue
    try: gi = int(r[ix["g_i"]])
    except ValueError: continue
    if ck.isdigit():      # NIST's already-summed upper-shell row
        acc_sum[key] += gi * f; cnt_sum[key] += 1; grades[key].add(r[ix["Acc"]]); continue
    if r[ix["Type"]].strip('"'): continue   # skip M1/E2 rows
    acc[key] += gi * f; cnt[key] += 1; grades[key].add(r[ix["Acc"]])
for k in list(acc_sum): acc[k], cnt[k] = acc_sum[k], cnt_sum[k]   # prefer NIST's summed row
# shell average: sum_i g_i f_ik over lower fine levels / (2 n^2), lower levels counted once per transition
res = []
for key, v in pred.items():
    n = int(key.split("->")[0])
    if key not in acc: res.append({"line": key, "status": "UNTESTED (not listed)"}); continue
    nist = acc[key] / (2 * n * n)
    err = (v["float"] - nist) / nist * 100
    res.append({"line": key, "pred": v["float"], "nist_shell": nist, "err_pct": round(err, 4), "grades": sorted(grades[key]), "transitions": cnt[key]})
    print(key, v["float"], nist, round(err, 4), sorted(grades[key]), cnt[key])
json.dump(res, open(sys.argv[1], "w"), indent=1)
