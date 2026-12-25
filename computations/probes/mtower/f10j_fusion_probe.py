"""Front F10j (epic qou-mfx2, bean qou-splp item B): multi-strand fusion of nucleons in the 2-row TL quotient.

Owner, 2026-11-30 (~22:35Z, relayed): "start the multi-strand fusion work." Derived only, no fitting, AME
diagnostic only. Pre-registered (sent to the lead before computing):
  Convention D: tau_n = Sum_lambda w_lambda chi_lambda over 2-row lambda = [n-j, j], per-CHARACTER weight
  w = [n-2j+1]/[2]^n (spin S = (n-2j)/2); 3-row blocks have weight 0. A nucleon x in H_3 enters through
  chi_3(x) (s -> q, spin 3/2) and chi_21(x) (2x2 Hecke rep, spin 1/2).
  Fusion = induction H_3 (x) H_3 -> H_6 (side by side; the categorical tensor product). LR restricted to two rows
  = SU(2) Clebsch-Gordan. Prediction: tau_6(x (x) y) = tau_3(x) tau_3(y) exactly (zero binding from the full
  trace and from any multiplicative chart). Binding can only come from the CHANNEL decomposition
  p_lambda = tau(P_lambda x (x) y)/tau(x (x) y), Sum p = 1. Charts reported in both orientations: h ln p, g(p), g(1/p).
  4He: four nucleons, channels S = 0..6 of TL_12, by iterated CG (closed form).

Run from the repository root:
    python3 computations/probes/mtower/f10j_fusion_probe.py
"""
import sys
from itertools import product
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f2c_gg_bond_links_probe as F2C  # noqa: E402  (q0, words, H_n engine via X)

mp, X, M = F2C.mp, F2C.X, F2C.M
q, h = F2C.q, F2C.h
f = M.tower_term_li2q
ONE = mp.mpf(1)
from qou_substrate.constants import Q_NEUTRON_MEV_STR as _Q_N_STR  # noqa: E402  Q_beta(n) = m_n - m_p - m_e, one source (bean qou-q5pf)
QB = mp.mpf(_Q_N_STR)   # Q_beta(n), CAL-2 proxy (MeV); diagnostic only


def e(v, d=12):
    return mp.nstr(v, d)


def qi(n):
    return (q ** n - q ** -n) / (q - 1 / q)


def g(x):
    return f(x) - f(ONE)


# ---------------------------------------------------------------- H_3 characters ---------------
A = mp.matrix([[q, 1], [0, -1 / q]])        # s_0 in the [2,1] rep
Bm = mp.matrix([[-1 / q, 0], [1, q]])       # s_1


def chars(word):
    """(chi_[3], chi_[2,1], chi_[1,1,1]) of a word of Hecke letters c s_g + d, g in {0, 1}."""
    c3, c111 = ONE, ONE
    R = mp.eye(2)
    for c, d, gg in word:
        assert gg in (0, 1), gg
        S = A if gg == 0 else Bm
        c3 *= c * q + d
        c111 *= c * (-1 / q) + d
        R = R * (c * S + d * mp.eye(2))
    return c3, R[0, 0] + R[1, 1], c111


def tau3(ch):
    return (qi(4) * ch[0] + qi(2) * ch[1]) / qi(2) ** 3


# ---------------------------------------------------------------- SU(2) fusion multiplicities -----
def fuse(spins):
    """Multiplicities {S: N} of S in the tensor product of the given spins (as integers 2s)."""
    out = {0: 1}
    for s in spins:
        new = {}
        for S, n in out.items():
            for T in range(abs(S - s), S + s + 1, 2):
                new[T] = new.get(T, 0) + n
        out = new
    return out


def channels(words):
    """tau(P_S . x_1 (x) ... (x) x_N) for each total spin 2S, from characters and CG multiplicities."""
    N = len(words)
    chs = [chars(w) for w in words]
    res = {}
    for pick in product((3, 1), repeat=N):            # 2s = 3 ([3]) or 1 ([2,1])
        coef = mp.fprod(ch[0] if s == 3 else ch[1] for ch, s in zip(chs, pick))
        for S2, mult in fuse(pick).items():
            res[S2] = res.get(S2, 0) + mult * coef
    return {S2: qi(S2 + 1) / qi(2) ** (3 * N) * v for S2, v in res.items()}


def main():
    print(f"q0 = {e(q, 25)}  h = {e(h, 20)}  dps = {mp.mp.dps}")
    W = {"p": F2C.WP, "n": F2C.WN, "G": F2C.WG}

    print("\n== H_3 characters and tau_3 (convention D: chi_[1^3] has weight 0) ==")
    for nm, w in W.items():
        ch = chars(w)
        t_engine = X.tr_word(w, 3)
        print(f"  {nm}: chi_3 = {e(ch[0])}  chi_21 = {e(ch[1])}  chi_111 = {e(ch[2])}   "
              f"tau_3 (chars) = {e(tau3(ch))}  engine = {e(t_engine)}  diff {e(tau3(ch) - t_engine, 3)}")

    print("\n== TL_6 blocks: dims and weights ==")
    for j, lam in enumerate(("[6]", "[5,1]", "[4,2]", "[3,3]")):
        from math import comb
        d = comb(6, j) - (comb(6, j - 1) if j else 0)
        print(f"  {lam}: d = {d}, spin {(6 - 2 * j) // 2}, per-char weight [{7 - 2 * j}]/[2]^6 = {e(qi(7 - 2 * j) / qi(2) ** 6)}")
    print("  sum d^2 = 1 + 25 + 81 + 25 = 132 = Catalan(6)   (Lean tl6_dims)")

    print("\n== two nucleons: induction H_3 (x) H_3 -> H_6, channel decomposition ==")
    for a, b in (("p", "p"), ("p", "n"), ("n", "n"), ("G", "G")):
        wa, wb = W[a], W[b]
        ch = channels([wa, wb])
        tot = mp.fsum(ch.values())
        prod_ = tau3(chars(wa)) * tau3(chars(wb))
        eng = X.tr_word(wa + F2C.shifted(wb, 3), 6)
        print(f"  {a}{b}: tau_6 (engine) = {e(eng)}  Sum channels = {e(tot)}  tau_3 tau_3 = {e(prod_)}"
              f"  (engine - product {e(eng - prod_, 3)})")
        for S2 in sorted(ch, reverse=True):
            pl = ch[S2] / tot
            row = f"    S = {S2 // 2}: p = {e(pl, 10)}"
            if pl > 0:
                row += f"   h ln p = {e(h * mp.log(pl), 8)}   g(p) = {e(g(pl), 8)}   g(1/p) = {e(g(1 / pl), 8)}"
            print(row)
    print("  -> the full trace factorises exactly: induction alone carries zero binding (refuted-(b) for")
    print("     any chart multiplicative over the factors). Only a channel projection is non-trivial.")

    print("\n== 4He: four nucleons p p n n into TL_12, channels S (closed form via CG) ==")
    ch = channels([W["p"], W["p"], W["n"], W["n"]])
    tot = mp.fsum(ch.values())
    prod4 = tau3(chars(W["p"])) ** 2 * tau3(chars(W["n"])) ** 2
    print(f"  Sum channels = {e(tot)}   product of tau_3 = {e(prod4)}   diff {e(tot - prod4, 3)}")
    for S2 in sorted(ch):
        pl = ch[S2] / tot
        row = f"    S = {S2 // 2}: p = {e(pl, 10)}"
        if pl > 0:
            row += f"   h ln p = {e(h * mp.log(pl), 8)}   g(p) = {e(g(pl), 8)}   g(1/p) = {e(g(1 / pl), 8)}"
        print(row)
    print("  (singlet [6,6] = S = 0; neighbours S = 1, 2)")

    print("\n== diagnostic only (Q_beta(n) multiplier, not E_0): deuteron-like channels, both orientations ==")
    ch = channels([W["p"], W["n"]])
    tot = mp.fsum(ch.values())
    for S2 in (2, 0):
        pl = ch[S2] / tot
        print(f"  pn S = {S2 // 2}: -h ln p x Q_beta = {e(-h * mp.log(pl) * QB, 8)} MeV;  "
              f"g(p) x Q_beta = {e(g(pl) * QB, 8)};  g(1/p) x Q_beta = {e(g(1 / pl) * QB, 8)}   (AME 2H: 2.224566)")

    print("  ANTI-FIT WARNING: pn S = 1 with g(1/p) x Q_beta lands within 0.5% of AME 2H. That number rests on")
    print("  three CHOICES (channel S = 1, orientation 1/p, the Q_beta(n) multiplier); selecting them because of")
    print("  this match would be fitting. Same recipe on 4He (S = 0, g(1/p) x Q_beta):")
    ch4 = channels([W["p"], W["p"], W["n"], W["n"]])
    t4 = mp.fsum(ch4.values())
    p0 = ch4[0] / t4
    print(f"    4He S = 0: g(1/p) x Q_beta = {e(g(1 / p0) * QB, 8)} MeV vs AME 28.295673 (ratio {e(g(1 / p0) * QB / mp.mpf('28.295673'), 4)})")
    print("  -> the recipe does not carry to 4He: treat the deuteron match as a coincidence, not a result.")

    print("\n== choices stated ==")
    print("  placement: side by side (induction), derived; no shared strand, no bond letter used.")
    print("  channel <-> nuclear spin (deuteron = S = 1 = [4,2]?): an interpretation, all channels reported.")
    print("  vacuum sign (S / D / F, F10i): open; both orientations g(p), g(1/p) and h ln p shown.")


if __name__ == "__main__":
    main()
