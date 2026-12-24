"""tau_n g_A-form x RC matrix. See PREREGISTRATION.md. Exact scaling from the recorded tau_n^{f_C}=929.82 s."""
import json, pathlib
T0, G1, G2, EXP = 929.82, 1.254504, 1.268915, 878.4
rows = []
for gn, g in (("5/3", G1), ("shared-G", G2)):
    for rn, rc in (("outer model", 0.015035), ("Seng/CMS total", 0.03886)):
        t = T0*(1+3*G1**2)/(1+3*g**2)/(1+rc)
        rows.append(dict(g_A=gn, RC=rn, tau=round(t, 2), err_pct=round((t/EXP-1)*100, 2), passes=abs(t/EXP-1) <= .01))
json.dump(rows, open(pathlib.Path(__file__).with_name('result.json'), 'w'), indent=1)
for r in rows: print(r)
