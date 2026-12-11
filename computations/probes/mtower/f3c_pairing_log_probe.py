"""Front F3c: M = h ln Z from the Frobenius pairing, and the g(1/R) chart.

Owner, 2026-11-30: "Derive M = h·ln Z from the Frobenius pairing", "epxlore g(1/R)",
"fix -- route needs the pairing, not the bare trace". Research only; production stays on S.

Pre-registered claims and checks (conventions as F3b; pairing <x,y> = tau(x^+ y)):
P1  Pythagoras: E_{k-1} is the <.,.>-orthogonal projection, so for y = E_k(x)
    <y,y> = <Ey,Ey> + <y-Ey,y-Ey>, hence 1/R_k = cos^2(theta_k) in (0,1].
P2  Stokes telescoping on the pairing: Z(x) := prod_k 1/R_k = |tau x|^2 / tau(x^+ x), the
    Cauchy-Schwarz fidelity of x with the vacuum 1 (tau(1) = 1). The definition's mass
    m = tau(x) is its numerator: ln|m|^2 = ln Z + ln tau(x^+ x) (exact).
P3  Z is multiplicative across a cut (F1/F3b piece locality), so a mass additive over pieces
    and a function of Z alone is c ln Z (Cauchy's functional equation, monotone solutions;
    Lean: LogTraceCharacterisation.eq_mul_log_of_monotoneOn / _of_continuousOn, PR #10488,
    with exists_additive_not_linear showing the regularity hypothesis is needed).
    c is NOT fixed by the pairing; M = h ln Z takes c = h (the normalisation of f = h ln E).
    With Z <= 1 the sign is then fixed: M = h ln Z = h Sum_k ln(1/R_k) <= 0, so the
    argument the pairing hands the slot functional is 1/R_k = cos^2 theta_k, not R_k.
G   The g(1/R) chart, g = f - f(1): range, per-bond saturation, closed form via dual (b),
    small-angle slope, and the low-hadron bindings (diagnostic, Spearman only).

Run from the repository root:
    python3 computations/probes/mtower/f3c_pairing_log_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3b_slot_sum_variants_probe as G  # noqa: E402
import f3b_low_hadron_impact_probe as L  # noqa: E402

mp, X, M, F, f = G.mp, G.X, G.M, G.F, G.f
q, h, z = X.q, X.h, X.z
f1 = f(mp.mpf(1))
g = lambda x: f(x) - f1
E0 = L.E0
eps_ = mp.log(q)


def main():
    print(f"q = {mp.nstr(q, 25)}  h = {mp.nstr(h, 25)}  f(1) = {mp.nstr(f1, 25)}  dps = {mp.mp.dps}")

    # ------------------------------------------------------------ P1, P2
    print("\n== P1/P2: Pythagoras and the fidelity on p, n (direct H_3) and 2H (direct H_6) ==")
    for nm, Z_, N_ in (("p", 1, 0), ("n", 0, 1), ("2H", 1, 1)):
        n = 3 * (Z_ + N_)
        w = M.atom_braid_word_3A(Z_, N_, q=q)
        x = X.word_elem(w, n)
        worst = mp.mpf(0)
        for k in range(2, n + 1):
            y = F.E(x, k, n) if k < n else x
            Ey = F.E(y, k - 1, n)
            lhs = F.norm2(y) if k < n else X.tr_word(X.dag(w) + w, n)
            worst = max(worst, abs(lhs - F.norm2(Ey) - F.norm2(F.add(y, Ey, -1))))
        R = G.R_direct(x, n, w)
        Zf = mp.fprod(1 / r for r in R)
        m = X.tau(x)
        nx = X.tr_word(X.dag(w) + w, n)
        print(f"  {nm}: max|<y,y> - <Ey,Ey> - <y-Ey,y-Ey>| = {mp.nstr(worst, 3)};  "
              f"cos^2 theta_k = {[mp.nstr(1 / r, 10) for r in R]}")
        print(f"      Z = prod 1/R_k = {mp.nstr(Zf, 20)}  |tau x|^2/tau(x+x) = {mp.nstr(m * m / nx, 20)}"
              f"  ln|m|^2 - ln Z - ln tau(x+x) = {mp.nstr(2 * mp.log(abs(m)) - mp.log(Zf) - mp.log(nx), 3)}")

    # ------------------------------------------------------------ P3
    print("\n== P3: Z multiplicative across cuts; M = h ln Z on the low hadrons (diagnostic) ==")
    rows = []
    for nm, Z_, N_ in L.LOW:
        A_ = Z_ + N_; n = 3 * A_
        out = {}
        for tag, inter in (("atom", True), ("free", False)):
            w = M.atom_braid_word_3A(Z_, N_, q=q, include_inter=inter)
            R = G.R_factored(w, n)
            t = L.tower(w, n)
            t["lnZ"] = mp.fsum(-mp.log(r) for r in R)
            t["ginv"] = mp.fsum(g(1 / r) for r in R)
            t["R"] = R
            out[tag] = t
        rows.append((nm, A_, out))
    # multiplicativity check on 2H: Z(atom) = Z(p) Z(bond) Z(n)
    za = rows[2][2]["atom"]["lnZ"]
    zp, zn = rows[0][2]["atom"]["lnZ"], rows[1][2]["atom"]["lnZ"]
    Rb = next(r for r in rows[2][2]["atom"]["R"] if abs(r - mp.mpf("3.91408959993093")) < 1e-10)
    print(f"  2H: ln Z(atom) - [ln Z(p) + ln Z(n) + ln(1/R_pn)] = {mp.nstr(za - zp - zn + mp.log(Rb), 3)}")
    print("| nucleus | B_AME | B_code (S) | B, slot = h ln Z (M = h ln Z) | B, slot = Sum g(1/R) | "
          "h ln-chart / AME | g(1/R)-chart / AME |")
    print("|---|---|---|---|---|---|---|")
    dl, dg, dc = {}, {}, {}
    for nm, A_, o in rows[2:]:
        a, fr = o["atom"], o["free"]
        base = lambda d: d["desc"] + d["cross"]
        Bc = E0 * ((base(fr) + fr["S"]) - (base(a) + a["S"]))
        Bl = E0 * ((base(fr) + h * fr["lnZ"]) - (base(a) + h * a["lnZ"]))
        Bg = E0 * ((base(fr) + fr["ginv"]) - (base(a) + a["ginv"]))
        BA = mp.mpf(X.BA_REF[nm]) * A_
        print(f"| {nm} | {mp.nstr(BA, 6)} | {mp.nstr(Bc, 8)} | {mp.nstr(Bl, 8)} | {mp.nstr(Bg, 8)} | "
              f"{mp.nstr(Bl / BA, 4)} | {mp.nstr(Bg / BA, 4)} |")

    # Spearman over the 11 nuclei, bonds-only slot terms (diagnostic only)
    for nm, Z_, N_ in X.NUCLEI:
        A_ = Z_ + N_; n = 3 * A_
        Ra = G.R_factored(M.atom_braid_word_3A(Z_, N_, q=q), n)
        Rf = G.R_factored(M.atom_braid_word_3A(Z_, N_, q=q, include_inter=False), n)
        dl[nm] = float(h * mp.fsum(mp.log(r) for r in Ra) - h * mp.fsum(mp.log(r) for r in Rf)) / A_
        dg[nm] = float(mp.fsum(-g(1 / r) for r in Ra) - mp.fsum(-g(1 / r) for r in Rf)) / A_
    print(f"  Spearman vs B/A (11 nuclei, slot term only, diagnostic): h ln-chart {X.spearman(dl, X.BA_REF):+.3f}"
          f"   g(1/R)-chart {X.spearman(dg, X.BA_REF):+.3f}  (both are bond-count sums: (A-1)/A-shaped)")

    # ------------------------------------------------------------ G
    print("\n== G: the g(1/R) chart ==")
    print(f"  range: g(1/R) in (-f(1), 0] = ({mp.nstr(-f1, 12)}, 0]; per-bond binding -g(1/R_b) < f(1),"
          f" i.e. < E_0 f(1) = {mp.nstr(E0 * f1, 10)} MeV per bond (saturates as R_b -> oo)")
    dfx = mp.diff(f, mp.mpf(1))
    print(f"  small angle: g(1/R) = -f'(1) ln R + O(ln^2 R), f'(1) = {mp.nstr(dfx, 15)} "
          f"(h ln-chart slope is h = {mp.nstr(h, 15)})")
    c2 = h / (4 * eps_)
    print("  per bond (closed form via dual (b): g(1/R) = -g(R) + (h/4 ln q) ln^2 R + O(8e-42)):")
    print("| bond | R_b | cos^2 theta = 1/R_b | -g(1/R_b) | h ln R_b | -g(R_b) | closed-form dev |")
    print("|---|---|---|---|---|---|---|")
    for lab, Rb in (("pp", mp.mpf("3.00513830639828")), ("pn", mp.mpf("3.91408959993093")),
                    ("nn", mp.mpf("5.62020373073422"))):
        # recover exact R_b from the 4He atom R-list
        R4 = G.R_factored(M.atom_braid_word_3A(2, 2, q=q), 12)
        Rb = min(R4, key=lambda r: abs(r - Rb))
        cf = -g(Rb) + c2 * mp.log(Rb) ** 2
        print(f"| {lab} | {mp.nstr(Rb, 15)} | {mp.nstr(1 / Rb, 12)} | {mp.nstr(-g(1 / Rb), 12)} | "
              f"{mp.nstr(h * mp.log(Rb), 12)} | {mp.nstr(-g(Rb), 12)} | {mp.nstr(g(1 / Rb) - cf, 3)} |")
    print("  order of charts at fixed R_b > 1: 0 < h ln R_b < -g(1/R_b) < f(1); -g(R_b) < 0 (anti-binding).")


if __name__ == "__main__":
    main()
