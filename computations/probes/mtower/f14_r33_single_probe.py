"""F14: the single 3-cable exchange R33 as the nucleus coupler (bean qou-5a9z, register amendment 1).

Register: briefs/f10j_c_block_register.md, "Amendment 1" (committed before this file).
Presentations (fixed in the register): chain = base . prod_(i<A-1) R33(3i); complete = base . fat positive half twist
(A = 2: R33(0); A = 3: R33(0)R33(3)R33(0); A = 4: R33(0)R33(3)R33(6)R33(0)R33(3)R33(0)). References: R33^2 chain (T2) and
T1, same base. R^_1 by the TL route with the definition's per-letter unframing (f10j_unframed_rerun_probe.rhatU).

Measures (cluster decomposition): kappa_1 = prod R^_1(pieces)/R^_1(W) (binds iff < 1);
B_cd(K=1) = w_1 [f(prod x) - f(x_W)], B_str(K=1) = w_1 [f(R^_W) - f(prod R^)]. K = 1 only here (the R33 words are not
block-central, so the block engine does not apply); 2H (n = 6) is extended to k = 2, 3 with F7's engine, and its q -> 1
limit is taken with F7's engine on the nucleon words rebuilt at each q (f_q(x) = h Sum_m ln(1 + x q^-(2m+1)) at that q;
f_1(x) = -Li_2(-x)).

Run from the repository root (F7's engine for the 2H part: computations/mtower_fusion_engine.py, PR #10545):
    python3 computations/probes/mtower/f14_r33_single_probe.py
"""
import os
import sys
import time
from pathlib import Path

sys.argv = sys.argv[:1]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parents[1]))
if os.environ.get("QOU_F7_ENGINE_DIR"):
    sys.path.insert(0, os.environ["QOU_F7_ENGINE_DIR"])
import f10j_c_probe as P  # noqa: E402
import f10j_unframed_rerun_probe as U  # noqa: E402

mp, C, F2C = P.mp, P.C, P.F2C
q, h, f, w, AME, QB, E0 = P.q, P.h, P.f, P.w, P.AME, P.QB, P.E0
NUC = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "pnpn"}
TG = {"3H": "3.8128", "3He": "3.4695", "4He": "12.720"}


def e(v, d=8):
    return mp.nstr(v, d)


def coupler(kind, A):
    if kind == "chain":
        return [x for i in range(A - 1) for x in C.R33(3 * i)]
    if kind == "complete":
        seq = {2: [0], 3: [0, 3, 0], 4: [0, 3, 6, 0, 3, 0]}[A]
        return [x for a in seq for x in C.R33(a)]
    raise ValueError(kind)


def main():
    W3 = {"p": F2C.WP, "n": F2C.WN}
    R = {Y: U.rhatU(W3[Y], 3) for Y in W3}
    print(f"q0 = {e(q, 25)}  R^_1(p) = {e(R['p'], 15)}  R^_1(n) = {e(R['n'], 15)}  w_1 = {e(w(1), 10)}")
    res = {}
    for nm, s in NUC.items():
        A = len(s)
        Rf = mp.fprod(R[Y] for Y in s)
        for kind in ("chain", "complete", "T2", "T1"):
            t0 = time.time()
            if kind in ("T1", "T2"):
                base, coup, n = U.coupled(list(s), kind, W3)
            else:
                base, _, n = U.coupled(list(s), "T2", W3)
                coup = coupler(kind, A)
            r = U.rhatU(base + coup, n)
            kap = Rf / r
            bcd = w(1) * (f(1 / Rf) - f(1 / r))
            bst = w(1) * (f(r) - f(Rf))
            res[(nm, kind)] = (r, kap, bcd, bst)
            print(f"  {nm:>3} {kind:>8}: R^_1 = {e(r, 15)}  kappa_1 = {e(kap, 10)}  B_cd = {e(bcd)}  B_str = {e(bst)}"
                  f"  (B_str MeV Q_beta {e(bst * QB, 5)}, E0 {e(bst * E0, 5)})  [{time.time() - t0:.0f}s]", flush=True)
    print("\n== K = 1 ratios vs 2H (AME 3H/2H 3.8128, 3He/2H 3.4695, 4He/2H 12.720) ==")
    for kind in ("chain", "complete", "T2", "T1"):
        for idx, lab in ((2, "B_cd"), (3, "B_str")):
            b2 = res[("2H", kind)][idx]
            print(f"  {kind:>8} {lab:>5}: " + "  ".join(f"{nm}/2H {e(res[(nm, kind)][idx] / b2, 6)}" for nm in TG))
    print("\n== size of the single-exchange B against the R33^2 (T2) B, K = 1 ==")
    for nm in NUC:
        for idx, lab in ((2, "B_cd"), (3, "B_str")):
            print(f"  {nm:>3} {lab:>5}: chain/T2 {e(res[(nm, 'chain')][idx] / res[(nm, 'T2')][idx], 6)}  "
                  f"complete/T2 {e(res[(nm, 'complete')][idx] / res[(nm, 'T2')][idx], 6)}")
    print("  AME MeV: " + " ".join(f"{nm} {e(AME[nm], 6)}" for nm in NUC))

    # ---- 2H (n = 6) with F7's engine: k = 1..3 at q0, and kappa_1, B at q -> 1
    try:
        import mtower_fusion_engine as E
    except ImportError:
        print("\n(F7 engine not found: 2H k >= 2 and q -> 1 part skipped)")
        return
    from flint import arb
    import mass_at_3A_proper as M

    def fq(x, qq):
        """f_q(x) = h Sum_m ln(1 + x q^-(2m+1)): terms with x q^-(2m+1) > 1/2 summed directly, the rest by the
        exact series Sum_j (-1)^(j+1) y^j / (j (1 - q^-2j)) (|y| <= 1/2). mp.nsum alone fails for x > 1 near q = 1."""
        if qq == 1:
            return -mp.polylog(2, -x)
        hq = qq - 1 / qq
        tot, m = mp.mpf(0), 0
        while x * qq ** (-(2 * m + 1)) > mp.mpf(1) / 2:
            tot += mp.log(1 + x * qq ** (-(2 * m + 1)))
            m += 1
        y = x * qq ** (-(2 * m + 1))
        # Exact alternating Leibniz series sum_{j>=1} (-1)^{j+1} y^j / (j (1 - qq^{-2j}))
        # for 0 <= y <= 1/2: terms strictly decrease in magnitude, so remainder <= next term.
        if y > 0:
            p_qq = qq ** (-2)
            tol_fq = mp.mpf(10) ** (-(mp.mp.dps + 5))
            yj = y
            pj = p_qq
            j_idx = 1
            sgn = 1
            while True:
                term_j = yj / (j_idx * (1 - pj))
                tot += sgn * term_j
                j_idx += 1
                yj *= y
                pj *= p_qq
                sgn = -sgn
                if yj / (j_idx * (1 - pj)) < tol_fq:
                    break
        return hq * tot

    print("  f_q check at q0 (production f vs the split series): "
          + "  ".join(f"x = {x}: {e(f(mp.mpf(x)) - fq(mp.mpf(x), q), 3)}" for x in ("0.3", "1", "20", "1e4")))

    def run(qq, kmax):
        E.set_q(mp.nstr(qq, 90))
        H = E.Q() - 1 / E.Q()
        # sweep points 1.01, 1.001, ... are exact decimals read at mp.dps; the guard's float64 round-trip test
        # cannot tell them from a float64-only q, so the sweep is declared (they are not float64 values).
        sweep = qq != q
        Wp = M.atom_braid_word_3A(1, 0, q=qq, allow_float64=sweep)
        Wn = M.atom_braid_word_3A(0, 1, q=qq, allow_float64=sweep)

        def conv(word):
            return [(1, arb(mp.nstr(d, 80)), g) for c, d, g in word]

        def rh(word, n, k):
            J1 = E.J_hecke(conv(word), k, n, H)
            J2 = E.J_hecke(conv(list(reversed(word)) + word), k, n, H)
            v = E.qint(k + 1) ** n * J2 / (J1 * J1)
            return mp.mpf(v.mid().str(50, radius=False))

        out = []
        for k in range(1, kmax + 1):
            rp, rn = rh(Wp, 3, k), rh(Wn, 3, k)
            base = Wp + [(c, d, g + 3) for c, d, g in Wn]
            r1 = rh(base + C.R33(0), 6, k)
            r2 = rh(base + C.R33(0) + C.R33(0), 6, k)
            out.append((k, rp * rn, r1, r2))
        return out

    print("\n== 2H, F7 engine: single R33 vs R33^2 at q0, k = 1..3 ==")
    for k, rf, r1, r2 in run(q, 3):
        print(f"  k = {k}: kappa(R33) = {e(rf / r1, 12)}  kappa(R33^2) = {e(rf / r2, 12)}  "
              f"w_k[f(R^_W) - f(prod R^)]: R33 {e(w(k) * (f(r1) - f(rf)))}  R33^2 {e(w(k) * (f(r2) - f(rf)))}")
    print("\n== 2H q -> 1 (k = 1; nucleon words rebuilt at each q; f at that q) ==")
    for qq in (q, mp.mpf("1.01"), mp.mpf("1.001"), mp.mpf("1.0001"), mp.mpf("1.00001")):  # f at that q
        (_, rf, r1, r2), = run(qq, 1)
        wq = 1  # w_1 = [2]/[2] = 1 at every q
        print(f"  q = {e(qq, 8)}: kappa(R33) = {e(rf / r1, 12)}  kappa(R33^2) = {e(rf / r2, 12)}  "
              f"B_cd(R33) = {e(wq * (fq(1 / rf, qq) - fq(1 / r1, qq)))}  B_cd(R33^2) = {e(wq * (fq(1 / rf, qq) - fq(1 / r2, qq)))}  "
              f"B_str(R33) = {e(wq * (fq(r1, qq) - fq(rf, qq)))}  B_str(R33^2) = {e(wq * (fq(r2, qq) - fq(rf, qq)))}", flush=True)


if __name__ == "__main__":
    main()
