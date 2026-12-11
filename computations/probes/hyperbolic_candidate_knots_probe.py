"""Preregistered: docs/audits/2026-12-05-non-hyperbolic-knots-su2-bring.md sections 15-16.
Alternating 3-braid closures: hyperbolic, genus<=4, writhe 0, reading 3 (2-dim H_3 trace >= 0), unseen in corpus."""
from qou_substrate.constants import Q_MP  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default
import warnings; warnings.filterwarnings("ignore")
from qou_substrate.precision import set_compute_dps  # noqa: E402
import snappy, spherogram, json, re, itertools, statistics, subprocess
import knot_floer_homology as kfh
from mpmath import mp, mpf, matrix
set_compute_dps(50)
q = Q_MP           # proton pin, sign only

s1 = matrix([[q, 0], [0, -1/q]])
s2 = matrix([[-1/(q*(q**2+1)), 1], [(q**2-q+1)*(q**2+q+1)/(q**2+1)**2, q**3/(q**2+1)]])
inv = lambda M: M**-1
S = {1: s1, -1: inv(s1), 2: s2, -2: inv(s2)}
def trace(w):
    M = matrix([[1, 0], [0, 1]])
    for g in w: M = M * S[g]
    return M[0, 0] + M[1, 1]

# calibration: V = s1 s2^-1, only m=3,6 pass among 1..6
cal = {m: float(trace([1, -2] * m)) for m in range(1, 7)}
cal_pass = sorted(m for m, t in cal.items() if t >= 0)
print("calibration traces", cal, "passing", cal_pass)

# names seen in corpus
corp = subprocess.run("grep -rhoE '(^|[^0-9A-Za-z_])[0-9]{1,2}_\\{?[0-9]{1,3}\\}?' folio/quantum-observable-universe --include=*.md --include=*.ts", shell=True, capture_output=True, text=True).stdout
seen = set(re.sub(r"[^0-9_]", "", m) for m in corp.split())
corp_k = subprocess.run("grep -rhoE 'K[0-9]+[an][0-9]+' folio/quantum-observable-universe --include=*.md --include=*.ts", shell=True, capture_output=True, text=True).stdout
seen_k = set(corp_k.split())

words = []
for k in (1, 2, 3):
    for ab in itertools.product((1, 2, 3), repeat=2*k):
        w = []
        for i in range(k): w += [1]*ab[2*i] + [-2]*ab[2*i+1]
        words.append((ab, w))
print("words", len(words))

found = {}
for ab, w in words:
    L = spherogram.Link(braid_closure=w)
    if len(L.link_components) != 1: continue
    L.simplify("global")
    if len(L.crossings) == 0: continue
    try:
        M = L.exterior()
    except Exception: continue
    st = [M.solution_type()]
    vols = []
    for _ in range(25):
        N = L.exterior(); N.randomize()
        if N.solution_type() != "all tetrahedra positively oriented": break
        vols.append(float(N.volume()))
    else:
        v = statistics.mean(vols)
        key = round(v, 6)
        if key in found:
            found[key]["words"].append(ab); continue
        try:
            ids = [str(x).split("(")[0] for x in L.exterior().identify()]
        except Exception: ids = []
        hfk = kfh.pd_to_hfk(L.PD_code())
        wr = sum(1 if g > 0 else -1 for g in w)
        found[key] = {"volume": v, "ids": ids, "genus": hfk["seifert_genus"], "fibered": bool(hfk["fibered"]),
                      "words": [ab], "writhe_of_first_word": wr, "traces": float(trace(w)), "crossings": len(L.crossings)}
res = []
for key, r in sorted(found.items()):
    names = r["ids"]
    rol = [n for n in names if re.match(r"^\d+_\d+$", n)]
    kin = [n for n in names if re.match(r"^K\d+[an]\d+$", n)]
    r["name"] = (rol or kin or names or ["unnamed"])[0]
    r["seen"] = any(re.sub(r"[^0-9_]", "", n) in seen for n in rol) or any(n in seen_k for n in kin)
    # writhe-0 and reading-3 over ALL words of this knot type
    r["neutral_and_reading3_words"] = []
    for ab in r["words"]:
        w = []
        for i in range(len(ab)//2): w += [1]*ab[2*i] + [-2]*ab[2*i+1]
        wr = sum(1 if g > 0 else -1 for g in w)
        if wr == 0 and trace(w) >= 0: r["neutral_and_reading3_words"].append(ab)
    res.append(r)
out = {"calibration": {"traces": cal, "passing": cal_pass}, "n_words": len(words), "n_distinct_hyperbolic_knots": len(res), "knots": res}
json.dump(out, open("computations/probes/hyperbolic-candidate-knots.json", "w"), indent=1, default=_mpf_strict_json_default)
print("distinct hyperbolic alternating 3-braid knots:", len(res))
for r in res:
    if r["genus"] <= 4:
        print(f'{r["name"]:10s} vol={r["volume"]:.6f} g={r["genus"]} fib={r["fibered"]} cr={r["crossings"]} seen={r["seen"]} words={len(r["words"])} F-d,F-e words={len(r["neutral_and_reading3_words"])}')
