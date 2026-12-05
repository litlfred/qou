#!/usr/bin/env python3
"""alpha-free test: gamma-gamma V^3 bond trace ratios on 2H (6 strands) and 3H (9 strands).
Preregistration: PREREGISTRATION.md, Addendum 2 (commit 855c3a402). Scope (a); nothing wired.
Same machinery as h2_gg_atom (kct/base); convention D, proton pin, mpmath 40 dps, no float."""
import json, sys, time
from pathlib import Path
import mpmath as mp
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "h2_one_rule"))
import h2_one_rule_probe as base
kct, mjw = base.kct, base.mjw
ONE, ZERO, TOL, y, log = base.ONE, base.ZERO, base.TOL, base.y, base.log
from qou_substrate.witness import WitnessBuilder
mp.mp.dps = 40

def trace_and_prefix(x, n):
    prefix = {}
    for lam in base.two_row(n):
        dim = kct.cols(list(lam))[1]
        I = [[ONE if i == j else ZERO for j in range(dim)] for i in range(dim)]
        prefix[lam] = kct.right_apply(I, x, list(lam))
    dx = {l: [prefix[l][i][i] for i in range(len(prefix[l]))] for l in prefix}
    return mp.fsum(y(l) * mp.fsum(dx[l]) for l in prefix), prefix

def tr_with(K, n, prefix):
    d = base.diag_of(K, n, prefix)
    return mp.fsum(y(l) * mp.fsum(d[l]) for l in d), d

def level_min(d, n):
    out = {}
    for m in range(1, n + 1):
        for mu in base.two_row(m):
            acc = ZERO
            for lam, dd in d.items():
                rows = base.tableau_rows(lam)
                acc += y(lam) / y(mu) * mp.fsum(v for v, r in zip(dd, rows) if base.restricted(r, m) == mu)
            out[(m, mu)] = acc
    return out

def block(m): return base.V(0) * m
def blocks(m, k):
    x = []
    for j in range(k): x += kct.shift(block(m), 3 * j)
    return x

checks, rows2, rows3 = [], {}, []
# C1: bare block V^m on H3 reproduces committed h3_nucleon chars
old = json.loads((HERE.parent / "h2_gg_atom" / "h2-gg-atom.witness.json").read_text())["h3_nucleon"]
for m in (3, 6):
    t, p = trace_and_prefix(block(m), 3)
    lc = level_min(base.diag_of(block(m), 3, None), 3)
    v = lc[(3, (2, 1))]; ref = mp.mpf(old[f"V^{m}"]["chars"]["3:(2, 1)"])
    checks.append((f"C1_V{m}_chi21_matches_committed", abs(v - ref) < mp.mpf("1e-15")))
    log(f"C1 V^{m}: {mp.nstr(v, 12)} vs {mp.nstr(ref, 12)}")
res = {"2H": {}, "3H": {}}
for m in (3, 6):
    x2 = blocks(m, 2); tr2, pre2 = trace_and_prefix(x2, 6)
    log(f"2H m={m}: built, tr_x={mp.nstr(tr2, 12)}")
    rho2 = {}
    for s in (1, 2):
        t, d = tr_with(base.V(s) * 3, 6, pre2); rho2[s] = t / tr2
        lc = level_min(d, 6); fails = sorted({k for (k, mu), v in lc.items() if v < -TOL})
        res["2H"][f"V^{m}|s={s}"] = {"rho": mp.nstr(rho2[s], 20), "ln_rho": mp.nstr(mp.log(rho2[s]), 14), "reading3_failing_levels": fails}
        log(f"  2H m={m} s={s}: rho={mp.nstr(rho2[s], 12)} fails {fails}")
    t0, _ = tr_with([], 6, pre2); checks.append((f"C2_2H_V{m}_none_ratio_1", abs(t0 / tr2 - 1) < mp.mpf("1e-30")))
    x3 = blocks(m, 3); tr3, pre3 = trace_and_prefix(x3, 9)
    log(f"3H m={m}: built, tr_x={mp.nstr(tr3, 12)}")
    t0, _ = tr_with([], 9, pre3); checks.append((f"C2_3H_V{m}_none_ratio_1", abs(t0 / tr3 - 1) < mp.mpf("1e-30")))
    rho3 = {}
    for sa in (1, 2):
        for sb in (4, 5):
            K = base.V(sa) * 3 + base.V(sb) * 3
            t, d = tr_with(K, 9, pre3); r = t / tr3; rho3[(sa, sb)] = r
            lc = level_min(d, 9); fails = sorted({k for (k, mu), v in lc.items() if v < -TOL})
            lr = mp.log(r)
            R = lr / mp.log(rho2[sa]) if abs(mp.log(rho2[sa])) > 0 else None
            defect = lr - (mp.log(rho2[sa]) + mp.log(rho2[sb - 3]))
            res["3H"][f"V^{m}|s={sa},{sb}"] = {"rho3": mp.nstr(r, 20), "ln_rho3": mp.nstr(lr, 14),
                "R_ln3_over_ln2_first_bond_site": mp.nstr(R, 12) if R is not None else None,
                "additivity_defect_vs_2H_sites_(sa, sb-3)": mp.nstr(defect, 12), "reading3_failing_levels": fails}
            log(f"  3H m={m} s=({sa},{sb}): rho={mp.nstr(r, 12)} R={mp.nstr(R, 8) if R is not None else None} defect={mp.nstr(defect, 6)} fails {fails}")
ok = all(c for _, c in checks)
wb = WitnessBuilder("gg-nucleus-h2-h3", engine="mpmath", output_dir=HERE)
for name, c in checks: wb.add_assertion(name, computed="1" if c else "0", expected="1", source="preregistration addendum 2")
out = wb.save({"q0Anchor": "proton", "q0AnchorReason": "kct/base machinery, proton pin", "weight_family": "markov_y_lambda_convention_D",
               "description": "PROBE scope (a): gamma-gamma V^3 bond trace ratios on 2H (6 strands) and 3H (9 strands); nothing wired.",
               "targets": {"AME_B3H_over_B2H": "3.81", "contact_budget": "5.3", "two_bond_chain": "2"}, "results": res})
log(f"witness {out}; checks {sum(c for _,c in checks)}/{len(checks)}")
sys.exit(0 if ok else 1)
