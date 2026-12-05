"""M_tower F1: which chiral choice fixes the sign of the derived binding (owner 2026-11-30: "signs follow
from chiral choice somewhere").

The derived binding inside the ruled Sum f(R_k) is bond-local, B_der = Sum g(R)[free] - Sum g(R)[atom]
(f1_derived_pair_probe.py), and with the live word it comes out negative. The corpus fixes several
chiral choices; each is applied here to the WHOLE word (atom and free alike), nothing else changed:

  C0  as built (right-hand closure, photon vertex s_i s_{i+1}^-1, left norm tau(E^+ E))
  C1  mirror  s -> s^-1            letter c s + d  ->  c s + (d - c h)
  C2  Hecke involution s -> -s^-1  letter c s + d  ->  -c s + (d + c h)   (owner 2026-11-22 "D up to the mirror")
  C3  strand flip  s_i -> s_{n-2-i}  (left-hand closure: the tower is built from the other end)
  C4  right norm   R_k from tau(E_k(x) E_k(x)^+) instead of tau(E_k(x)^+ E_k(x))
  C5  C1 o C3  (mirror and flip)
  C6  C2 o C3
  C7  braid dagger  x^+ = sum c_w T_w^{-1}  (sigma^+ = sigma^-1: the mirror AS the adjoint), instead of
      F3's T_w -> T_{w^-1}. R_k = tau(E_k^+ E_k)/tau(E_{k-1}^+ E_{k-1}) with this dagger.

C3, C5, C6 destroy the cut structure (letters of high generators come first), so their pieces are the
whole word; they are computed for A <= 3 only, on the full word.

SIGN LEMMA (why no word-level chirality can flip the sign under F3's dagger): tau is a positive trace at
q0 and E_k commutes with that dagger (F3: [E,+] = 0), so E_k is the tau-orthogonal projection onto H_k
and E_{k-1} = E_{k-1} E_k. Hence tau(E_{k-1}^+E_{k-1}) <= tau(E_k^+E_k), i.e. R_k >= 1 for every slot of
every word. A free interface slot is empty (R = 1), so g(R_atom) >= 0 = g(R_free) and B_der <= 0.

g = f - f(1), f = -Li_2^q(-.). Pieces are computed locally (piece locality is re-checked against the
full word for 2H under every choice). No fitting; AME B/A appears only as a rank order.
Run from the repository root: python3 computations/probes/mtower/f1_chiral_sign_probe.py
"""
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f1_qbase_jensen_vacuum_probe as P  # noqa: E402
import f3_presentation_invariance_probe as F3  # noqa: E402

mp, f, F1, M, X = P.mp, P.f, P.F1, P.M, P.X
s, h = P.s, X.h


def g(x):
    return f(x) - F1


def mirror(w):
    return [(c, d - c * h, k) for c, d, k in w]


def hecke_inv(w):
    return [(-c, d + c * h, k) for c, d, k in w]


def flip(w, n):
    return [(c, d, n - 2 - k) for c, d, k in w]


def ratios_right(x, n):
    Es = [F3.E(x, k, n) for k in range(n, 0, -1)][::-1]
    N = [abs(X.tau(x)) ** 2] + [X.tau(F3.mul(Ek, F3.dag(Ek))) for Ek in Es]
    return [N[k] / N[k - 1] for k in range(1, n + 1)]


def braid_dag(x):
    """x^+ = sum c_w T_w^{-1}; T_w^{-1} = T_{g_l}^{-1} ... T_{g_1}^{-1}, T_g^{-1} = T_g - h."""
    out = {}
    for w, c in x.items():
        gens = F3.reduced_word(w)
        y = X.word_elem([(mp.mpf(1), -h, gg) for gg in reversed(gens)], len(w))
        for v, cv in y.items():
            out[v] = out.get(v, 0) + c * cv
    return out


def ratios_braid(x, n):
    Es = [F3.E(x, k, n) for k in range(n, 0, -1)][::-1]
    t0 = X.tau(x)
    N = [X.tau(F3.mul({tuple(range(n)): t0}, {tuple(range(n)): t0}))] + \
        [X.tau(F3.mul(braid_dag(Ek), Ek)) for Ek in Es]
    return [N[k] / N[k - 1] for k in range(1, n + 1)]


def ratios(w, n, right):
    x = X.word_elem(w, n)
    if right == "braid":
        return ratios_braid(x, n)
    return ratios_right(x, n) if right else F3.ratios(x, n)[0]


def R_pieces(w, n, right=False):
    R = [mp.mpf(1)] * n
    for p in X.pieces(w):
        sw, m = X.shift(p)
        npc = X.strands(sw)
        Rp = ratios(sw, npc, right)
        for j in range(1, npc):
            R[m + j] = Rp[j]
    return R


CHOICES = {
    "C0": (lambda w, n: w, False), "C1": (lambda w, n: mirror(w), False),
    "C2": (lambda w, n: hecke_inv(w), False), "C3": (lambda w, n: flip(w, n), False),
    "C4": (lambda w, n: w, True), "C5": (lambda w, n: flip(mirror(w), n), False),
    "C6": (lambda w, n: flip(hecke_inv(w), n), False),
    "C7": (lambda w, n: w, "braid"),
}
FLIPPED = {"C3", "C5", "C6"}
BA_REF = {"2H": _NI.AME2020_BA_H2_MEV_3DP, "3H": _NI.AME2020_BA_H3_MEV, "3He": _NI.AME2020_BA_He3_MEV_3DP, "4He": _NI.AME2020_BA_He4_MEV_3DP, "6Li": _NI.AME2020_BA_Li6_MEV_3DP, "7Li": _NI.AME2020_BA_Li7_MEV_3DP,
          "8Be": _NI.AME2020_BA_Be8_MEV, "9Be": _NI.AME2020_BA_Be9_MEV_3DP, "10B": _NI.AME2020_BA_B10_MEV_3DP, "11B": _NI.AME2020_BA_B11_MEV_3DP, "12C": 7.680}


def main():
    print(f"q0 = {s(X.q, 15)}  z = {s(X.z, 15)}  f(1) = {s(F1, 15)}  dps = {mp.mp.dps}")
    print()
    print("piece locality under each choice (2H atom, H_6): max|R_full - R_pieces|")
    w2 = M.atom_braid_word_3A(1, 1, q=X.q)
    for c, (T, right) in CHOICES.items():
        wt = T(w2, 6)
        d = max(abs(a - b) for a, b in zip(ratios(wt, 6, right), R_pieces(wt, 6, right)))
        print(f"  {c}: {s(d, 3)}")
    print()
    print("B_der/A = [Sum g(R) free - Sum g(R) atom]/A")
    print(f"{'nuc':>4} " + " ".join(f"{c:>12}" for c in CHOICES))
    BA = {c: {} for c in CHOICES}
    for name, Z, N in P.NUCLEI[2:]:
        A = Z + N
        n = 3 * A
        wa = M.atom_braid_word_3A(Z, N, q=X.q, include_inter=True)
        wf = M.atom_braid_word_3A(Z, N, q=X.q, include_inter=False)
        row = []
        for c, (T, right) in CHOICES.items():
            if c in FLIPPED and A > 3:
                row.append(None)
                continue
            Sa = mp.fsum(g(r) for r in R_pieces(T(wa, n), n, right))
            Sf = mp.fsum(g(r) for r in R_pieces(T(wf, n), n, right))
            BA[c][name] = (Sf - Sa) / A
            row.append(BA[c][name])
        print(f"{name:>4} " + " ".join(f"{s(b, 7) if b is not None else '-':>12}" for b in row))
    print()
    rb = {k: i for i, k in enumerate(sorted(BA_REF, key=BA_REF.get))}
    print(f"{'choice':>6} {'all B>0':>8} {'12C/4He':>10} {'Spearman (order only)':>22}")
    for c in CHOICES:
        if c in FLIPPED:
            print(f"{c:>6}  (A <= 3 only; see table)")
            continue
        ra = {k: i for i, k in enumerate(sorted(BA[c], key=BA[c].get))}
        nn = len(ra)
        rho = 1 - mp.mpf(6) * sum((ra[k] - rb[k]) ** 2 for k in ra) / (nn * (nn * nn - 1))
        allpos = all(v > 0 for v in BA[c].values())
        print(f"{c:>6} {str(allpos):>8} {s(BA[c]['12C'] / BA[c]['4He'], 6):>10} {s(rho, 4):>22}")
    print()
    print("bond constants R at the interface slots of 2H (pn), 3H (pn, nn), 3He (pp, pn):")
    for name, Z, N in (("2H", 1, 1), ("3H", 1, 2), ("3He", 2, 1)):
        n = 3 * (Z + N)
        wa = M.atom_braid_word_3A(Z, N, q=X.q, include_inter=True)
        for c, (T, right) in CHOICES.items():
            if c in FLIPPED:
                continue
            Ra = R_pieces(T(wa, n), n, right)
            Rf = R_pieces(T(M.atom_braid_word_3A(Z, N, q=X.q, include_inter=False), n), n, right)
            diff = [(k, Ra[k]) for k in range(n) if abs(Ra[k] - Rf[k]) > mp.mpf(10) ** -40]
            print(f"  {name:>3} {c}: changed slots " + ", ".join(f"k={k + 1}: R={s(r, 10)} (free {s(Rf[k], 6)})"
                                                         for k, r in diff))


if __name__ == "__main__":
    main()
