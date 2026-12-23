"""Forward evaluation for PREREGISTRATION.md. Measured values are comparison inputs only."""
import json
from pathlib import Path
from mpmath import mp, mpf, sqrt, nstr

mp.dps = 50
Q0 = mpf("1.1099785827513808")          # proton pin, as in the 2026-12-12 audit
R_EXP = mpf("-1.4598980")               # CODATA 2022 mu_p/mu_n
GA = {"lattice FLAG 2024": mpf("1.263"), "physical PDG 2024": mpf("1.2754")}
VUD, VUS = mpf("0.97367"), mpf("0.22431")   # PDG 2024 review, eqs. 67.4 and 67.18

q, qi = Q0, 1 / Q0
two, three, h = q + qi, q**2 + 1 + qi**2, q - qi
d = three / two**2
out = {"part_A": {}, "part_B": {}}
for name, w in (("q^2 = 1 form", mpf(1)), ("q^2 form (conjecture)", q**2), ("q^-2 form", qi**2)):
    ratio = lambda G: (1 + 3 * G) / (1 - 3 * w * G)
    out["part_A"][name] = {
        "ratio at G=5/3": nstr(ratio(mpf(5) / 3), 8),
        "ratio at G=3-4/[3]": nstr(ratio(3 - 4 / three), 8),
        "G needed by ratio": nstr((R_EXP - 1) / (3 * (1 + w * R_EXP)), 8),
        "G needed by g_A": {k: nstr(v / d, 8) for k, v in GA.items()},
        "S closing both": {k: nstr(3 * (v / d) * (1 + w * R_EXP) / (R_EXP - 1), 8) for k, v in GA.items()},
    }
a = h / two
ud1, us1 = 1 / sqrt(1 + 4 * a**2), 2 * a / sqrt(1 + 4 * a**2)
ud2, us2 = (1 - a**2) / (1 + a**2), 2 * a / (1 + a**2)
assert abs(ud2 - 2 / (q**2 + qi**2)) < mpf(10) ** -45
assert abs(ud1**2 + us1**2 - 1) < mpf(10) ** -45 and abs(ud2**2 + us2**2 - 1) < mpf(10) ** -45
for name, u, s in (("tan(theta) = 2a (conjecture)", ud1, us1), ("tan(theta/2) = a (full rotation)", ud2, us2)):
    out["part_B"][name] = {"V_ud": nstr(u, 9), "V_us": nstr(s, 9),
                           "V_ud rel %": nstr(100 * (u / VUD - 1), 4), "V_us rel %": nstr(100 * (s / VUS - 1), 4)}
Path(__file__).with_name("result.json").write_text(json.dumps(out, indent=1) + "\n")
print(json.dumps(out, indent=1))
