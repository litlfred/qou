#!/usr/bin/env python3
"""Joint score of the odd-odd SU(4) label: staggering (U1) and isobaric Q (U2). PREREGISTRATION.md.

Reuses the model rows and the B(Z, N, arm) definitions of ../odd_odd_nz_sign/odd_odd_nz_sign_probe.py
by executing that file only up to its scoring section (so its witness is not rewritten), and adds
the arm LE_P (P label, production placement).
"""
import json
from fractions import Fraction as Fr
from pathlib import Path

H = Path(__file__).resolve().parent
src = (H.parent / "odd_odd_nz_sign" / "odd_odd_nz_sign_probe.py").read_text()
ns = {"__file__": str(H.parent / "odd_odd_nz_sign" / "odd_odd_nz_sign_probe.py"), "__name__": "oonz"}
exec(compile(src.split("\npts = []")[0], "odd_odd_nz_sign_probe_head", "exec"), ns)
mp, F, rows, B, epsF = ns["mp"], ns["F"], ns["rows"], ns["B"], ns["epsF"]
ground_shape, P_labels = ns["ground_shape"], ns["P_labels"]


def Bx(Z, N, arm):
    if arm != "LE_P":
        return B(Z, N, arm)
    b = B(Z, N, "LE")
    A = Z + N
    _, s = ground_shape(Z, N)
    P = P_labels(s)[0]
    return b - epsF * F(Fr(8, 3 * A) * ((2 * P) ** 2 - (N - Z) ** 2) / 8)


arms = ["LE", "LE_P", "LE_m", "LE_mP"]
ame = lambda Z, N: F(rows[(Z, N)]["Bame"])
mean = lambda v: mp.fsum(v) / len(v)
out = {"eps_F_MeV": mp.nstr(epsF, 10), "U1": {}, "U2": {}}

# U1 staggering at odd-odd N = Z centres
cent = []
for (Z, N) in rows:
    if Z == N and Z % 2:
        nb = [(Z - 1, N - 1), (Z + 1, N + 1), (Z - 1, N + 1), (Z + 1, N - 1)]
        if all(x in rows for x in nb):
            cent.append(((Z, N), nb))
cent.sort()
D = lambda f, c, nb: f(*c) - mp.fsum(f(*x) for x in nb) / 4
out["U1"]["n"] = len(cent)
out["U1"]["mean_Delta_AME"] = mp.nstr(mean([D(ame, c, nb) for c, nb in cent]), 8)
for arm in arms:
    f = lambda Z, N, a=arm: Bx(Z, N, a)
    out["U1"][arm] = {"mean_Delta": mp.nstr(mean([D(f, c, nb) for c, nb in cent]), 8),
                      "miss": mp.nstr(mean([abs(D(f, c, nb) - D(ame, c, nb)) for c, nb in cent]), 8)}

# U2 isobaric pairs around every odd-odd N = Z nuclide
pairs = []
for (Z, N) in sorted(rows):
    if Z == N and Z % 2:
        for iso in ((Z - 1, N + 1), (Z + 1, N - 1)):
            if iso in rows:
                pairs.append(((Z, N), iso))
out["U2"]["n_pairs"] = len(pairs)
per = []
for c, iso in pairs:
    row = {"centre": f"Z{c[0]}N{c[1]}", "isobar": f"Z{iso[0]}N{iso[1]}", "dB_AME": mp.nstr(ame(*iso) - ame(*c), 6)}
    for arm in arms:
        row[arm] = mp.nstr(Bx(*iso, arm) - Bx(*c, arm), 6)
    per.append(row)
for arm in arms:
    errs = [abs((Bx(*i, arm) - Bx(*c, arm)) - (ame(*i) - ame(*c))) for c, i in pairs]
    sign = sum(1 for c, i in pairs if mp.sign(Bx(*i, arm) - Bx(*c, arm)) == mp.sign(ame(*i) - ame(*c)))
    out["U2"][arm] = {"mean_abs_err": mp.nstr(mean(errs), 8), "sign_agree": sign}
out["U2"]["per_pair"] = per

J1 = all(F(out["U1"][p]["miss"]) < F(out["U1"][t]["miss"]) for t, p in (("LE", "LE_P"), ("LE_m", "LE_mP")))
J2 = all(F(out["U2"][p]["mean_abs_err"]) > F(out["U2"][t]["mean_abs_err"]) for t, p in (("LE", "LE_P"), ("LE_m", "LE_mP")))
out["J1_label_improves_U1"], out["J2_label_worsens_U2"] = J1, J2
(H / "joint_score.out.json").write_text(json.dumps(out, indent=1, default=str) + "\n")
print(json.dumps({k: v for k, v in out.items() if k != "U2"}, indent=1, default=str))
print(json.dumps({k: v for k, v in out["U2"].items() if k != "per_pair"}, indent=1))
