"""Front F10d (epic qou-mfx2, PR #10489): orientation of the derived colour tower, r~_k vs 1/r~_k.

Owner, 2026-11-30: "research and try to derive and figure out" (F11b open item (v)). Do not choose by
numbers. Pre-registered (sent to the lead before computing):
  (a) x in f = Tr_{M(-rho)} ln(1+xK)/Tr K is the fugacity of the #10498 exclusion gas. The defining series
      Sum (-1)^(n+1) x^n/(n [n]_q) has radius q; E has its first zero at x = -q; x K lies in the
      Jackson/Haar spectrum (0, 1] iff x <= q. Under the premise "f is evaluated inside its defining
      disc", count per slot which of r~_k, 1/r~_k lies in (0, q).
  (b) premise P (bar covariance): inversion commutes with bar, so P cannot fix the orientation. Particle-hole:
      on L sites, Xi_L(x; a) = x^L (prod a_y) Xi_L(1/x; 1/a); the ln^2 anomaly is the half-line remnant.
  (c) Z~ = prod r~_k^(+-1) = J~_K^(+-1) telescopes; is there a per-factor bound (CS analogue r~_k >= 1)?
Values are F11b's (link chart, unknot-normalised J~_k = J_k/[k+1], pieces p, n, G, bond.Y), K <= 4.

Run from the repository root:
    python3 computations/probes/mtower/f10d_orientation_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f11b_derived_form_probe as B  # noqa: E402  (F2c / F6b engine; Jt, pieces)

mp, M = B.mp, B.M
q, h = B.q, B.h
f, g = B.f, B.g
KMAX = 4


def e(v, d=12):
    return mp.nstr(v, d)


def main():
    print(f"q0 = {e(q, 25)}  h = {e(h, 20)}  dps = {mp.mp.dps}")

    print("\n== (a) the fugacity x: defining series, its disc, and the spectrum ==")
    coef = lambda n: 1 / (n * (q ** n - q ** -n) / (q - 1 / q))
    for n in (10, 100, 400):
        print(f"  |a_n|^(-1/n) at n = {n}: {e(abs(coef(n)) ** (-mp.mpf(1) / n), 15)}   (q = {e(q, 15)})")
    print(f"  E(-q) first factor 1 + (-q) q^-1 = {e(1 + (-q) / q, 3)}: f has its branch point at x = -q")
    print("  x K on M(-rho): top eigenvalue x/q; inside the Jackson unit interval (0, 1] iff x <= q.")
    pieces = {"p": B.WP, "n": B.WN, "G": B.WG,
              "bond.p": B.bond(0) + B.shifted(B.WP, 1), "bond.n": B.bond(0) + B.shifted(B.WN, 1),
              "bond.G": B.bond(0) + B.shifted(B.WG, 1)}
    R = {}
    for nm, w in pieces.items():
        R[nm] = [B.Jt(w, k) / B.Jt(w, k - 1) for k in range(1, KMAX + 1)]
    in_r = in_inv = tot = 0
    print("  slot | r~_k | r~ in (0,q)? | 1/r~ in (0,q)?")
    for nm, rs in R.items():
        for k, r in enumerate(rs, 1):
            a1, a2 = r < q, 1 / r < q
            in_r += a1; in_inv += a2; tot += 1
            print(f"  {nm:>7} k={k}: {e(r, 10):>14}   {str(a1):>5}   {str(a2):>5}")
    print(f"  inside the disc: r~ orientation {in_r}/{tot};  1/r~ orientation {in_inv}/{tot}")
    print("  -> neither orientation keeps every slot inside the disc; the 1/r~ failures are the photon G")
    print("     word (and its bond piece) at k = 4 only. The disc premise is not a derivation of a global")
    print("     orientation; it selects 1/r~ for p, n and their bonds at K <= 4 (a scoped observation).")

    print("\n== (b) bar covariance and particle-hole duality ==")
    print("  inversion commutes with every field automorphism (bar(1/x) = 1/bar x): if f is bar-covariant,")
    print("  so is x -> f(1/x). P cannot distinguish the orientations (Lean inversion_commutes_bar).")
    L = 12
    a = [q ** -(2 * y + 1) for y in range(L)]
    for x in (mp.mpf("0.4"), mp.mpf(3)):
        Xi = mp.fprod(1 + x * ay for ay in a)
        dual = x ** L * mp.fprod(a) * mp.fprod(1 + (1 / x) * (1 / ay) for ay in a)
        print(f"  L = {L}, x = {x}: Xi_L(x; a) = {e(Xi, 20)}   x^L (prod a) Xi_L(1/x; 1/a) = {e(dual, 20)}")
    print("  finite gas: inversion x -> 1/x is particle-hole duality WITH a -> 1/a (site energies q -> 1/q).")
    print("  The half-line has infinitely many holes, so the duality leaves the anomaly")
    for rr in (mp.mpf("1.5"), mp.mpf(4)):
        print(f"    r = {rr}: g(r) + g(1/r) - (h/(4 ln q)) ln^2 r = "
              f"{e(g(rr) + g(1 / rr) - h / (4 * mp.log(q)) * mp.log(rr) ** 2, 3)}")
    print("  Orientation = particle vs hole description of the slot. The vacuum convention f(0) = 0 (empty")
    print("  lattice) fixes the particle picture for the variable x, but says nothing about whether the")
    print("  colour ratio r~ or 1/r~ is that x. Open.")

    print("\n== (c) a per-factor bound (Cauchy-Schwarz analogue)? ==")
    for nm, rs in R.items():
        J = [B.Jt(pieces[nm], k) for k in range(1, KMAX + 1)]
        print(f"  {nm:>7}: min r~_k = {e(min(rs), 8)}  max r~_k = {e(max(rs), 8)};  J~_K = prod r~ = "
              + " ".join(e(v, 8) for v in J))
    print("  r~_k lies on both sides of 1 (G: r~_1 = 4.04, r~_4 = 0.528): no per-factor bound, so no")
    print("  CS-type sign forcing as for 1/R_k = cos^2 theta in (0, 1]. J~_K >= 1 on all six pieces here,")
    print("  but J~_K is the unknot-normalised coloured trace of an UNPAIRED word: no positivity forces it")
    print("  (CS needs the paired word x^+ x).")

    print("\n== verdicts ==")
    print("  (a) exact: x = fugacity; series radius q; spectrum condition x <= q. As a selector: scoped")
    print("      observation only (1/r~ inside the disc for p, n, bonds; G at k = 4 outside either way).")
    print("  (b) refuted-(b): P fixes no orientation (inversion commutes with bar; Lean). Particle-hole duality")
    print("      exact on finite L (Lean gas_particle_hole); the orientation is the particle/hole choice: open.")
    print("  (c) refuted-(a): no per-factor bound for unpaired words (G counterexample).")


if __name__ == "__main__":
    main()
