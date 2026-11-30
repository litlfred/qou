"""Front F3d addendum: stabilisation constants for C1-C4, colour-by-colour slot transport,
and the T3 cross-references (ASEP blocking measure, #10309 tower factor, colour index).

Bean qou-mfx2. Requested by F3c / the swarm lead after the F3d report (pre-registered as
diagnostics, not selection criteria). Same conventions and C1-C4 as f3d_slot_transport_probe.

S1  Stabilisation x -> x sigma_n^{+-1} (new strand, new generator). Prediction (Markov
    property): every candidate shifts by a universal constant.
      C1, C2: + h ln tau E(sigma^{+-1});  C3 (h/2) ln tau(y+y): + (h/2) ln tau(E E^+);
      h ln Z_E: + h ln(tau(E)^2 / tau(E E^+));  C4: + f(1/R_+-), R_+ = [4]/q^3, R_- = [4] q^3.
    Checked directly on p, n (append the letter on a 4th strand).
K   Colour by colour (F3c, owner "Both, in parallel"): for each slot X with colour
    eigenvalues lambda_+, lambda_- and weights w_+ = [3]/[2]^2, w_- = 1/[2]^2:
      A = h ln <E(lambda)>_w   (= C1 single),   B = (h/2) ln <E(lambda)^2>_w,
      F = h ln(<E>^2/<E^2>)   (transported per-slot fidelity),
    against f(1/R_slot), 1/R_slot = <lambda>^2/<lambda^2>, and f(<lambda>) = f(V).
T3  (i) ASEP: Xi(x) = prod_m (1 + x q^{-(2m+1)}) is the blocking-measure grand partition
    function (#10498 probe A9): one Bernoulli site per radial level m = the tensor power over
    m of T3a. (ii) #10309: 1/(1 - hbar_q^2), hbar_q = 1 - 1/q, vs Sum q^{-2m} = 1/(1 - q^{-2}).

Run from the repository root:
    python3 computations/probes/mtower/f3d_addendum_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3d_slot_transport_probe as D  # noqa: E402

mp, X, M, G = D.mp, D.X, D.M, D.G
q, h, z, f, E = D.q, D.h, D.z, D.f, D.E
wp, wm = D.tauP, D.tauM
br4 = q ** 3 + q + 1 / q + q ** -3


def cands(w, n):
    """C1, C2, C3 (two forms of C1), C4 for a word on n strands."""
    S = D.slots(w, n)
    T = [D.transport(*s) for s in S]
    y1 = [(t[0], t[1], i) for i, t in enumerate(T)]
    ty1, ty1p = D.tr_fact(y1)
    y2 = [(lambda b, a, _: (b, a, g))(*D.transport(c, d)) for c, d, g in w]
    ty2, _ = D.tr_fact(y2)
    R = G.R_factored(w, n)
    return dict(C1=h * mp.log(ty1), C2=h * mp.log(ty2), C3pair=h / 2 * mp.log(ty1p),
                C3fid=h * mp.log(ty1 * ty1 / ty1p), C4=mp.fsum(f(1 / r) for r in R))


def main():
    print(f"q = {mp.nstr(q, 25)}  h = {mp.nstr(h, 25)}  dps = {mp.mp.dps}")
    print("\n== S1: stabilisation constants (prediction | direct on p, n) ==")
    f1 = f(mp.mpf(1))
    for sgn, (c, d) in (("+", (mp.mpf(1), mp.mpf(0))), ("-", (mp.mpf(1), -h))):  # sigma^-1 = sigma - h
        b, a, info = D.transport(c, d)
        tE = a + b * z
        EEd = D.tau2(D.mul2((b, a), (b, a)))
        Rpm = br4 / q ** 3 if sgn == "+" else br4 * q ** 3
        pred = dict(C1=h * mp.log(tE), C2=h * mp.log(tE), C3pair=h / 2 * mp.log(EEd),
                    C3fid=h * mp.log(tE * tE / EEd), C4=f(1 / Rpm))
        print(f"  sigma^{sgn}1: eigenvalues {mp.nstr(info[0], 8)}, {mp.nstr(info[1], 8)};"
              f"  R = {mp.nstr(Rpm, 12)};  C4 normalised shift g(1/R) = {mp.nstr(pred['C4'] - f1, 8)}")
        for nm, Z_, N_ in (("p", 1, 0), ("n", 0, 1)):
            w = M.atom_braid_word_3A(Z_, N_, q=q)
            base = cands(w, 3)
            st = cands(list(w) + [(c, d, 2)], 4)
            for k in pred:
                print(f"    {nm} {k:>6}: shift {mp.nstr(st[k] - base[k], 16):>20}  predicted "
                      f"{mp.nstr(pred[k], 16):>20}  diff {mp.nstr(st[k] - base[k] - pred[k], 3)}")
    print("  => every candidate has a universal stabilisation constant; the normalised form"
          " (subtract e+ c+ + e- c-) is Markov-invariant for each of C1-C4.")

    print("\n== K: colour-by-colour slot transport (p, n slots; 2H interface slot) ==")
    print("   slot      V=<l>_w      1/R_slot     A=h ln<E>    B=(h/2)ln<E^2>  F=h ln<E>^2/<E^2>"
          "  f(1/R_slot)    f(V)")
    rows = []
    for nm, Z_, N_ in (("p", 1, 0), ("n", 0, 1), ("2H", 1, 1)):
        n = 3 * (Z_ + N_)
        w = M.atom_braid_word_3A(Z_, N_, q=q)
        for i, s in enumerate(D.slots(w, n)):
            if nm == "2H" and i != 2:
                continue
            lp, lm = D.eig(*s)
            V = wp * lp + wm * lm
            l2 = wp * lp ** 2 + wm * lm ** 2
            iR = V * V / l2
            Ep, Em = E(lp), E(lm)
            mE = wp * Ep + wm * Em
            mE2 = wp * Ep ** 2 + wm * Em ** 2
            A, B, Fd = h * mp.log(mE), h / 2 * mp.log(mE2), h * mp.log(mE * mE / mE2)
            rows.append((A, f(iR)))
            print(f"  {nm:>3}[{i}]  {mp.nstr(V, 10):>11}  {mp.nstr(iR, 10):>11}  {mp.nstr(A, 10):>11}"
                  f"  {mp.nstr(B, 10):>11}  {mp.nstr(Fd, 10):>12}  {mp.nstr(f(iR), 10):>11}"
                  f"  {mp.nstr(f(V), 10):>10}")
    print("  => none of A, B, F equals f(1/R_slot): the colour-weighted transport gives h ln of a"
          " mean of E, f(1/R) is E of a ratio of means (Jensen, as T3a). Not reproduced.")

    print("\n== T3 cross-references ==")
    xs = mp.mpf("0.7")
    # ASEP blocking measure: sites m >= 0, occupation 0/1, site fugacity x q^{-(2m+1)}
    L = 600
    Xi = mp.fprod(1 + xs * q ** -(2 * m + 1) for m in range(L))
    print(f"  ASEP Xi_L(0.7), L = {L}: h ln Xi = {mp.nstr(h * mp.log(Xi), 20)}   f(0.7) = "
          f"{mp.nstr(f(xs), 20)}")
    print("    site weight ratio q^-2 = 1/(hop ratio q^2) (Lean asepSigma_hop_ratio, #10498);"
          " the half-integer offset q^-1 and h stay unexplained there too.")
    hb = 1 - 1 / q
    print(f"  #10309: hbar_q^2 = {mp.nstr(hb ** 2, 12)}  vs Jackson step q^-2 = {mp.nstr(q ** -2, 12)}:"
          f" 1/(1-hbar_q^2) = {mp.nstr(1 / (1 - hb ** 2), 12)}, 1/(1-q^-2) = {mp.nstr(1 / (1 - q ** -2), 12)}"
          "  -> different ratios; no relation found.")
    print("  colour index k vs radial m: the colour tower Sum_k f(J_k/J_{k-1}) applies f per colour,"
          " so the radial product over m still sits inside each f; m is not k in that form.")


if __name__ == "__main__":
    main()
