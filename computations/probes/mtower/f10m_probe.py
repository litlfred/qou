"""Front F10m (epic qou-mfx2): the bar-anti-involution fidelity R*_k = [k+1]^(2-n) J_k(W* W)/J_k(W)^2.

Pre-registration: computations/probes/mtower/briefs/f10m_bar_fidelity_register.md (committed first).
* : s_i -> s_i^-1, q -> 1/q on scalars, anti-multiplicative. On a letter s - lam h (c = 1): (s - lam h)* = s - (1 - lam) h.
k = 1 by the TL route with the def's per-letter unframing (s -> q^-2 s, s^-1 -> q^2 s^-1); k = 2, 3 by F7's engine.

Run from the repository root (F7's engine on the path for k >= 2):
    python3 computations/probes/mtower/f10m_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parents[1]))
import f10j_rhat_probe as RH  # noqa: E402

mp, C, F2C = RH.mp, RH.C, RH.F2C
X = F2C.X
q, h, qi = RH.q, RH.h, RH.qi
b = q ** -2
try:
    import mtower_fusion_engine as E  # noqa: E402
    from flint import arb  # noqa: E402
    E.set_q(mp.nstr(q, 90))
    H = E.Q() - 1 / E.Q()
except Exception:  # pragma: no cover
    E = None
SIG, SINV = C.SIG, C.SINV


def e(v, d=12):
    return mp.nstr(v, d)


def star(word):
    """(s - lam h)* = s - (1 - lam) h, word reversed. Letters must have c = 1."""
    out = []
    for c, d, g in reversed(word):
        assert abs(c - 1) < mp.mpf(10) ** -50
        lam = -d / h
        out.append((mp.mpf(1), -(1 - lam) * h, g))
    return out


def herm(word):
    return list(reversed(word))


def unframe(word):
    out = []
    for c, d, g in word:
        beta = -d / h
        alpha = c - beta
        out.append((alpha * b + beta / b, -h * beta / b, g))
    return out


def J(word, n, k):
    if k == 1:
        return qi(2) ** n * C.tau_tl(unframe(word), n)
    conv = [(1, arb(mp.nstr(d, 80)), g) for c, d, g in X.shift(word)[0]] if word else []
    if not word:
        return qi(k + 1) ** n
    return mp.mpf(E.J_hecke(conv, k, n, H).mid().str(60, radius=False))


def Rstar(word, n, k):
    return qi(k + 1) ** (2 - n) * J(star(word) + word, n, k) / J(word, n, k) ** 2


def Rdef(word, n, k):
    return qi(k + 1) ** n * J(herm(word) + word, n, k) / J(word, n, k) ** 2


WORDS = {"p": (F2C.WP, 3), "n": (F2C.WN, 3), "G": (F2C.WG, 3),
         "s0 s1^-1 s0": ([SIG(0), SINV(1), SIG(0)], 3), "s0^2 s1": ([SIG(0), SIG(0), SIG(1)], 3)}


def main():
    print(f"q0 = {e(q, 25)}")
    print(f"  unknot check: R*_1(1-strand empty word) via [2]^(2-1) J(empty)/J(empty)^2 = {e(qi(2) ** 1 * qi(2) / qi(2) ** 2)}")
    for k in (1, 2, 3):
        if k > 1 and E is None:
            print(f"k = {k}: engine not importable; skipped")
            continue
        print(f"\n== k = {k} ==")
        for nm, (wd, n) in WORDS.items():
            r0 = Rstar(wd, n, k)
            rp = Rstar(wd + [SIG(n - 1)], n + 1, k)
            rm = Rstar(wd + [SINV(n - 1)], n + 1, k)
            rc = Rstar([SIG(0)] + wd + [SINV(0)], n, k)
            rc2 = Rstar([SINV(1)] + wd + [SIG(1)], n, k)
            rd = Rdef(wd, n, k)
            print(f"  {nm:>12}: R* = {e(r0, 14)}  1/R* = {e(1 / r0, 8)}  stab+ x{e(rp / r0, 14)}  stab- x{e(rm / r0, 14)}  "
                  f"conj(s0) x{e(rc / r0, 14)}  conj(s1^-1) x{e(rc2 / r0, 14)}  | def R^ = {e(rd, 10)}  R*/R^ = {e(r0 / rd, 8)}")


if __name__ == "__main__":
    main()
