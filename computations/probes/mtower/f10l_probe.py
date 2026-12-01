"""Front F10l (epic qou-mfx2): candidates for a stabilisation-invariant fidelity chart.

Pre-registration: computations/probes/mtower/briefs/f10l_stab_invariant_register.md (committed first).
k = 1 exactly by the TL route (def per-letter unframing s -> q^-2 s, s^-1 -> q^2 s^-1); k = 2, 3 by F7's engine
(computations/mtower_fusion_engine.py, #10545) when importable.

Run from the repository root (F7's engine on the path for k >= 2):
    python3 computations/probes/mtower/f10l_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parents[1]))
import f10j_rhat_probe as RH  # noqa: E402

import sympy as sp  # noqa: E402

mp, C, F2C, X = RH.mp, RH.C, RH.F2C, RH.F2C.X
q, h, qi, shifted = RH.q, RH.h, RH.qi, RH.shifted
b = q ** -2
try:
    import mtower_fusion_engine as E  # noqa: E402
    from flint import arb  # noqa: E402
    E.set_q(mp.nstr(q, 90))
    H = E.Q() - 1 / E.Q()
except Exception:  # pragma: no cover
    E = None


def e(v, d=12):
    return mp.nstr(v, d)


def unframe(word):
    out = []
    for c, d, g in word:
        beta = -d / h
        alpha = c - beta
        out.append((alpha * b + beta / b, -h * beta / b, g))
    return out


def dag(word, kind):
    """'herm': s^+ = s (reverse, keep letters; the def's dagger). 'unit': s^+ = s^-1, so c s + d -> c (s - h) + d."""
    r = list(reversed(word))
    if kind == "herm":
        return r
    return [(c, d - c * h, g) for c, d, g in r]


def rhat(word, n, k, kind="herm"):
    ww = dag(word, kind) + word
    if k == 1:
        num = C.tau_tl(unframe(ww), n)
        den = C.tau_tl(unframe(word), n)
        return num / den ** 2
    if E is None:
        return None
    conv = lambda w: [(1, arb(mp.nstr(d, 80)), g) for c, d, g in X.shift(w)[0]]
    for c, d, g in ww:
        assert abs(c - 1) < mp.mpf(10) ** -50
    J1 = E.J_hecke(conv(word), k, n, H)
    J2 = E.J_hecke(conv(ww), k, n, H)
    R = (E.qint(k + 1) ** n) * J2 / (J1 * J1)
    return mp.mpf(R.mid().str(60, radius=False))


SIG, SINV = C.SIG, C.SINV
WORDS = {"p": (F2C.WP, 3), "n": (F2C.WN, 3), "G": (F2C.WG, 3),
         "s0 s1^-1 s0": ([SIG(0), SINV(1), SIG(0)], 3), "s0^2 s1": ([SIG(0), SIG(0), SIG(1)], 3)}


def main():
    print(f"q0 = {e(q, 25)}")
    qs = sp.symbols("q", positive=True)
    zs = qs ** 3 / (qs ** 2 + 1)
    hs = qs - 1 / qs
    two = qs + 1 / qs
    cp = sp.simplify(two ** 2 * qs ** -4 * (hs * zs + 1))
    cm = sp.simplify(two ** 2 * qs ** 4 * (1 + hs ** 2 - hs * zs))
    print(f"  closed forms (k = 1): c(+) = {sp.factor(cp)},  c(-) = {sp.factor(cm)}")
    print(f"  at q0: c(+) = {e(sp.N(cp.subs(qs, sp.Float(mp.nstr(q, 60), 60)), 30))}  c(-) = {e(sp.N(cm.subs(qs, sp.Float(mp.nstr(q, 60), 60)), 30))}")

    for kind in ("herm", "unit"):
        print(f"\n== dagger = {kind} ({'s^+ = s, the def' if kind == 'herm' else 's^+ = s^-1, candidate (b)'}) ==")
        for k in (1, 2, 3):
            if k > 1 and E is None:
                print(f"  k = {k}: F7 engine not importable; skipped")
                continue
            rows = []
            for nm, (wd, n) in WORDS.items():
                if k > 1 and nm in ("p", "n") and kind == "unit":
                    pass
                r0 = rhat(wd, n, k, kind)
                rp = rhat(wd + [SIG(n - 1)], n + 1, k, kind)
                rm = rhat(wd + [SINV(n - 1)], n + 1, k, kind)
                rc = rhat([SIG(0)] + wd + [SINV(0)], n, k, kind)       # conjugation by s_0
                rows.append((nm, r0, rp / r0, rm / r0, rc / r0))
            print(f"  k = {k}:")
            for nm, r0, a, bb, cc in rows:
                print(f"    {nm:>12}: R^ = {e(r0, 10)}  stab+ x{e(a, 10)}  stab- x{e(bb, 10)}  conj(s0) x{e(cc, 10)}  "
                      f"CS (R^ >= 1): {r0 >= 1}")
        if kind == "unit":
            print("  NOTE: this 'unit' map (linear, s -> s^-1) is NOT an involution: (s^-1)^+ = s^-1 - h != s unless")
            print("  h = 0 (Lean unitary_dagger_obstruction). A consistent unitary dagger needs bar on scalars (q -> 1/q),")
            print("  i.e. |q| = 1; it is not a *-structure at real q > 1. These rows are NOT a valid candidate (b).")


def verdicts():
    print("\n== verdicts ==")
    print("  (a) stabilisation factor c_k(+-) is UNIVERSAL at k = 1, 2, 3 (identical on all five words); closed form at")
    print("      k = 1: c(+) = (q^2+1)(q^4+1)/q^6, c(-) = (q^2+1)(q^4+1) (Lean). But R^ is NOT conjugation-invariant")
    print("      (factor != 1 and word-dependent, growing with k), and n+- is undefined for mixed Hecke letters.")
    print("      -> (a) fixes the stabilisation move only; NOT a braid-class function. REFUTED-(a) as a full fix.")
    print("  (b) sigma^+ = sigma^-1 is not a real-q *-structure (needs q -> 1/q): REFUTED-(b) at real q > 1.")
    print("  (c) minimal-strand presentation: braid index not computable in general; undefined for Hecke words: not usable.")
    print("  Obstruction: conjugation invariance of omega(W^+W) needs y^+ y = 1 for the conjugator, i.e. a unitary dagger,")
    print("  which real q > 1 does not provide. No candidate passes both Markov moves; no 2H/4He numbers are reported.")


if __name__ == "__main__":
    main()
    verdicts()
