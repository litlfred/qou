"""Front F10n (epic qou-mfx2): a hybrid fidelity under the owner's cluster ruling (binding iff kappa > 1).

Pre-registration: computations/probes/mtower/briefs/f10n_hybrid_register.md (committed first).

Run from the repository root (F7's engine on the path for k >= 2):
    python3 computations/probes/mtower/f10n_probe.py
"""
import sys
from itertools import permutations
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f10m_probe as P  # noqa: E402  (star, J, Rstar, words, engine)

mp, C, F2C, X = P.mp, P.C, P.F2C, P.X
q, h, qi = P.q, P.h, P.qi
shifted = P.RH.shifted
SIG, SINV = C.SIG, C.SINV
AME = P.RH.AME


def e(v, d=12):
    return mp.nstr(v, d)


def Rstate(word, n, k):
    return qi(k + 1) ** (2 * n - 2) * P.Rstar(word, n, k)


def basis_word(w):
    """T_w as a positive braid word (reduced word, letters s_g)."""
    from f3_presentation_invariance_probe import reduced_word  # noqa: E402
    return [SIG(g) for g in reduced_word(w)]


def main():
    print(f"q0 = {e(q, 25)}")
    print("\n== H1: positivity of the *-form <x, y> = omega^_1(x* y) on H_3 (basis T_w) ==")
    B = [basis_word(w) for w in permutations(range(3))]
    G = mp.matrix(6, 6)
    for i, a in enumerate(B):
        for j, bb in enumerate(B):
            G[i, j] = P.J(P.star(a) + bb, 3, 1) / qi(2) ** 3
    Gs = (G + G.T) / 2
    asym = max(abs(G[i, j] - G[j, i]) for i in range(6) for j in range(6))
    ev = mp.eigsy(Gs)[0]
    print(f"  Gram asymmetry max |G_ij - G_ji| = {e(asym, 3)};  eigenvalues of the symmetric part: "
          + ", ".join(e(v, 8) for v in ev))
    pd = all(v > 0 for v in ev)
    print(f"  positive definite: {pd}")
    for k in (1, 2, 3):
        if k > 1 and P.E is None:
            continue
        vals = {nm: Rstate(wd, n, k) for nm, (wd, n) in P.WORDS.items()}
        print(f"  k = {k}: R*_state = " + "  ".join(f"{nm} {e(v, 8)}" for nm, v in vals.items())
              + f"   all >= 1: {all(v >= 1 for v in vals.values())}")

    print("\n== H2: split union (side-by-side) ==")
    for k in (1,):
        a, b2 = F2C.WP, F2C.WN
        split = a + shifted(b2, 3)
        rs, ra, rb = P.Rstar(split, 6, k), P.Rstar(a, 3, k), P.Rstar(b2, 3, k)
        print(f"  k = {k}: R*(p ⊔ n) = {e(rs)}  [k+1]^(2-2A) R*(p) R*(n) = {e(qi(k + 1) ** -2 * ra * rb)}"
              f"   R*_state(p ⊔ n) / (R*_state(p) R*_state(n)) = {e(Rstate(split, 6, k) / (Rstate(a, 3, k) * Rstate(b2, 3, k)), 15)}")

    print("\n== H3/H4: kappa_k = R*(unlinked)/R*(bound) (= the R*_state ratio), whole words, T1/T2 ==")
    W = {"p": F2C.WP, "n": F2C.WN}
    nuclei = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "pnpn"}
    kap = {}
    for nm, s in nuclei.items():
        A = len(s)
        n = 3 * A
        base = []
        for i, Y in enumerate(s):
            base += shifted(W[Y], 3 * i)
        Ru = P.Rstar(base, n, 1)
        for T in ("T1", "T2"):
            if T == "T2":
                coup = []
                for i in range(A - 1):
                    coup += C.R33(3 * i) + C.R33(3 * i)
            else:
                coup = C.full_twist(n)
                for i in range(A):
                    coup += [SINV(3 * i + 1), SINV(3 * i)] * 3
            if nm == "2H" and T == "T2":
                kap[(nm, T)] = kap[(nm, "T1")]
                continue
            Rb = P.Rstar(base + coup, n, 1)
            kap[(nm, T)] = Ru / Rb
            xs_b = 1 / Rstate(base + coup, n, 1)
            xs_u = 1 / Rstate(base, n, 1)
            print(f"  {nm} [{s}] {T}: kappa_1 = {e(kap[(nm, T)])}  ({'BINDS' if kap[(nm, T)] > 1 else 'no binding'} under the ruling)"
                  f"   x_state(bound) = {e(xs_b, 8)}  x_state(unlinked) = {e(xs_u, 8)}  (both in (0,1]: {0 < xs_b <= 1 and 0 < xs_u <= 1})",
                  flush=True)
    print("\n== chart-free ratios ln kappa(A)/ln kappa(2H) (AME 3H 3.81, 3He 3.47, 4He 12.72) ==")
    for T in ("T1", "T2"):
        l2 = mp.log(kap[("2H", T)])
        print(f"  {T}: ln kappa(2H) = {e(l2, 8)}  " + "  ".join(
            f"{nm}/2H = {e(mp.log(kap[(nm, T)]) / l2, 6)}" for nm in ("3H", "3He", "4He")))
    if P.E is not None:
        print("\n== 2H kappa_k at k = 1, 2, 3 (F7 engine) ==")
        base = W["p"] + shifted(W["n"], 3)
        bound = base + C.R33(0) + C.R33(0)
        for k in (1, 2, 3):
            print(f"  k = {k}: kappa = {e(P.Rstar(base, 6, k) / P.Rstar(bound, 6, k))}")


if __name__ == "__main__":
    main()
