#!/usr/bin/env python3
"""N12 round 2: minimal Seifert genus and Thurston norm of L10n36, the lk-0 amphichiral Higgs
candidate (closure of sigma0^2 sigma1^2 sigma0 sigma2^-1 sigma1^-3 sigma2^-1 in B4).

PREREGISTERED (see PREREGISTRATION.md, written 2026-12-18 before the first run). Expected:
  * identify() contains L10n36, lk = 0; braid Seifert bound chi >= 4 - 10 = -6 (genus <= 3).
  * controls: Hopf -chi = 0; T(2,4) parallel 2 / antiparallel 0; Whitehead 2 / 2.
  * L10n36 O+ (braid orientation): -chi in {2,4}, "most likely 2 (genus 1)"; O- (one
    component reversed): open in {0,2,4}.
  * sewing exponent D^{-chi}: D^2 if genus 1, D^4 if genus 2.
The preregistered HFK route turned out unavailable (snappy's knot_floer_homology is knots-only);
it was replaced by twisted Alexander / hyperbolic torsion lower bounds (Friedl-Kim) before any
L10n36 genus value was seen; the controls fix the conventions.

Exactness. Braid words, PD codes, Seifert circle counts, integer Fox-calculus determinants, and
twisted determinants over Z (standard rep of S_3) and over Q(i) (holonomy rounded to Gaussian
rationals, then every relator checked to equal +-I exactly) are all exact. Numerics are used only
to *find* the holonomy matrices; nothing depends on them after the exact relator check.

Run: python3 -I l10n36_genus_probe.py   (needs snappy, sympy; ~2-4 min)
Writes l10n36-genus.witness.json next to this file.
"""
import datetime, json, os, platform, random, subprocess, sys, warnings
warnings.filterwarnings("ignore")
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import snappy  # noqa: E402,F401
import sympy as sp  # noqa: E402
from spherogram import Link  # noqa: E402
from spherogram.links.seifert import seifert_circles  # noqa: E402
from _reverse import reverse_component_pd  # noqa: E402
import _perm_twisted as PT  # noqa: E402
import _hyperbolic_torsion as HT  # noqa: E402
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-rlqb)

WORD = [1, 1, 2, 2, 1, -3, -2, -2, -2, -3]
PHIS = [(1, 1), (1, -1), (1, 0), (0, 1)]
assertions = []


def check(name, computed, expected, source, passed=None):
    ok = (computed == expected) if passed is None else passed
    assertions.append({"name": name, "computed": str(computed), "expected": str(expected),
                       "passed": bool(ok), "tolerance": "0", "source": source})
    print(("PASS " if ok else "FAIL ") + name, computed, "| expected", expected, flush=True)
    return ok


def alexander_mv(M):
    """Integer Fox calculus: multivariable Alexander polynomial (Torres: minor_j = Delta*(phi(x_j)-1))."""
    P = PT.Pres(M); t1, t2 = sp.symbols("t1 t2")
    phi = {g: t1**P.h1[g][0] * t2**P.h1[g][1] for g in P.gens}

    def fox(w, x):
        res, pref = 0, sp.Integer(1)
        for ch in w:
            g = ch.lower()
            if ch.islower():
                if g == x: res += pref
                pref *= phi[g]
            else:
                pref *= phi[g]**-1
                if g == x: res -= pref
        return res
    A = sp.Matrix([[fox(r, x) for x in P.gens] for r in P.rels])
    out = []
    for j, x in enumerate(P.gens):
        if phi[x] == 1: continue
        m = A[:, [k for k in range(len(P.gens)) if k != j]].det()
        out.append(sp.factor(sp.cancel(m / (phi[x] - 1))))
    return out


def seifert_bound(D):
    return len(D.crossings) - len(seifert_circles(D))


def best_seifert(base, trials, seed):
    random.seed(seed); best = seifert_bound(base)
    for _ in range(trials):
        D = base.copy(); D.backtrack(steps=random.randint(5, 60))
        for mode in ("level", "global"):
            E = D.copy(); E.simplify(mode)
            if len(E.link_components) == 2: best = min(best, seifert_bound(E))
    return best


def perm_twisted_bounds(M, n):
    P = PT.Pres(M); best = {ph: None for ph in PHIS}; H = PT.homs(P, n)
    for img in H:
        for ph in PHIS:
            v = PT.wada(P, img, ph)
            if isinstance(v, sp.Rational) and (best[ph] is None or v > best[ph]): best[ph] = v
    return len(H), best


def main():
    W = {}
    L = Link(braid_closure=WORD); M = L.exterior()
    ids = [str(x).split("(")[0] for x in M.identify()]
    check("identify_L10n36", "L10n36" in ids, True, "SnapPy census identification")
    check("linking_number", L.linking_number(), 0, "linking matrix of the braid closure")
    # components
    comp_cross = [sorted({cep.crossing.label for cep in c}) for c in L.link_components]
    K0 = L.sublink([0]); K0.simplify("global"); hk = K0.knot_floer_homology()
    check("K0_seifert_genus_HFK", hk["seifert_genus"], 2, "HFK-hat of component K0 (knots-only HFK)")
    check("K0_tau_zero_square_knot", (hk["tau"], hk["total_rank"], hk["fibered"]), (0, 9, True),
          "HFK of 3_1#3_1* : ranks 1,2,3,2,1, tau 0 (granny has tau=+-2)")
    W["components"] = {"K0": "3_1 # 3_1* (square knot), genus 2 by HFK", "K1": "unknot (no self-crossings in the braid diagram)",
                       "component_crossing_labels": comp_cross}
    # untwisted Alexander
    alex = alexander_mv(M)
    check("multivariable_alexander_zero", [str(a) for a in alex], ["0"] * len(alex),
          "Fox calculus over Z[t1^+-,t2^+-]; Knot Atlas lists Delta(L10n36)=0")
    # controls: Alexander + twisted conventions
    ctrl = {}
    for name, LL, exp in [("T(2,4) braid", Link(braid_closure=[1, 1, 1, 1]), {(1, 1): 2, (1, -1): None, (1, 0): 1, (0, 1): 1}),
                          ("Whitehead L5a1", Link("L5a1"), {(1, 1): 2, (1, -1): 2, (1, 0): 1, (0, 1): 1})]:
        _, b = perm_twisted_bounds(LL.exterior(), 3)
        got = {ph: (int(b[ph]) if b[ph] is not None else None) for ph in PHIS}
        check(f"control_S3_twisted_{name}", got, exp, "known Thurston norms; None = twisted polynomial vanishes (annulus class)")
        ctrl[name] = {str(k): v for k, v in got.items()}
    W["controls_S3_twisted"] = ctrl
    # upper bounds: Seifert algorithm
    ub_braid = len(WORD) - 4
    check("braid_seifert_upper_O+", ub_braid, 6, "closed 4-braid, 10 crossings, connected: -chi = 10 - 4")
    R = reverse_component_pd(L, 1)
    flipped = [i for i, (a, b) in enumerate(zip(L.crossings, R.crossings)) if a.sign != b.sign]
    check("reversal_flips_exactly_mixed_crossings", len(flipped), 4, "K1 has 4 crossings, all mixed")
    ubp = best_seifert(L, 300, 1); ubm = best_seifert(R, 300, 2)
    check("seifert_upper_O+", ubp, 4, "min (c - #Seifert circles) over 300 randomized diagrams")
    check("seifert_upper_O-", ubm, 4, "min (c - #Seifert circles) over 300 randomized diagrams")
    # lower bounds: S3 standard rep (integers) and exact holonomy over Q(i)
    nh, b3 = perm_twisted_bounds(M, 3)
    W["S3_twisted_lower_bounds"] = {"homs_up_to_conjugacy": nh, **{str(k): str(v) for k, v in b3.items()}}
    check("S3_lower_(1,1)", b3[(1, 1)], 4, "Friedl-Kim: x(phi) >= deg(Wada)/k, k=2")
    check("S3_lower_(1,0)", b3[(1, 0)], 3, "Friedl-Kim, k=2")
    hres = HT.run("L10n36", L, PHIS)
    W["hyperbolic_torsion_QI"] = {k: v for k, v in hres.items() if k != "torsion"}
    W["hyperbolic_torsion_QI"]["bounds"] = {k: (str(v.get("bound")) if "bound" in v else v) for k, v in hres["torsion"].items()}
    W["hyperbolic_torsion_QI"]["tau_(1,1)"] = hres["torsion"]["(1, 1)"]
    check("holonomy_torsion_lower_(1,1)", hres["torsion"]["(1, 1)"]["bound"], 4, "exact SL2(Z[i]) holonomy, Friedl-Kim k=2")
    check("holonomy_torsion_lower_(1,-1)", hres["torsion"]["(1, -1)"]["bound"], 2, "exact SL2(Z[i]) holonomy")
    # conclusions
    xp = 4
    check("O+_minus_chi_exact", (max(b3[(1, 1)], 2), ubp), (xp, xp), "lower = upper = 4")
    W["result"] = {
        "O+ (braid orientation)": {"minus_chi_min": 4, "chi": -4, "genus": 2, "status": "exact (lower 4 = upper 4)",
                                    "sewing_weight": "D^4"},
        "O- (K1 reversed)": {"minus_chi_bounds": [2, 4], "genus_bounds": [1, 2], "status": "open: 2 <= -chi <= 4",
                             "sewing_weight": "D^2 or D^4"},
        "Thurston norm": {"x(1,1)": 4, "x(1,-1)": "2 or 4", "x(1,0)": "3 (>=3 twisted; also K0 genus 2 => >=3)",
                          "x(0,1)": ">=1 (parity + non-split), <=?"},
        "preregistered_vs_actual": "O+ prereg 'most likely genus 1'; actual genus 2 (D^4, same as Z=T(2,6)).",
    }
    W["tool_notes"] = {"LinkInfo": "unreachable from this session (proxy 403 / robots); no tabulated value read",
                       "HFK": "snappy knot_floer_homology is knots-only; used for component K0 only",
                       "regina/tnorm": "install not permitted in this session"}
    try:
        sha = subprocess.check_output(["git", "-C", HERE, "rev-parse", "HEAD"], text=True).strip()
    except Exception:
        sha = None
    out = {"engine": "python", "engineVersion": "python " + platform.python_version(),
           "snappyVersion": snappy.__version__,
           "computedAt": datetime.datetime.now(datetime.timezone.utc).isoformat(), "commitSha": sha,
           "word": WORD, "assertions": assertions, "data": W,
           "allPassed": all(a["passed"] for a in assertions)}
    out.setdefault("scriptFile", os.path.basename(__file__))
    with open(os.path.join(HERE, "l10n36-genus.witness.json"), "w") as f:
        json.dump(q0_stamped(out, "independent", 'exact link topology (snappy/spherogram/sympy); reads no q0'), f, indent=1, default=str)
    print("allPassed", out["allPassed"])


if __name__ == "__main__":
    main()
