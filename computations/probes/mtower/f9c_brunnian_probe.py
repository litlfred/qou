"""Front F9c: genuinely three-body (Brunnian) couplers under the cluster-decomposition test.

Pre-registration: computations/probes/mtower/briefs/f9c_brunnian_register.md (committed first).
kappa_1 = x_1(bound) / x_1(split union of the pieces); binding iff kappa > 1. In the def chart x(split union) =
prod x(pieces) exactly (control below); F10m's R* is not split-multiplicative (its [k+1]^(2-n) normalisation gives the
split union an extra [2]^(2(A-1)) at k = 1), so every kappa is taken against the explicit juxtaposed baseline. k = 1 by the TL route (f10m_probe.Rdef / Rstar).
Couplers fixed in the register; all reported, none chosen by binding. AME diagnostic only.

Run from the repository root:
    python3 computations/probes/mtower/f9c_brunnian_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f10m_probe as P  # noqa: E402

mp, C, F2C = P.mp, P.C, P.F2C
f = F2C.M.tower_term_li2q
SIG, SINV, shifted = C.SIG, C.SINV, P.RH.shifted
ONE = mp.mpf(1)
NUC = {"p": F2C.WP, "n": F2C.WN}
AME = {"3H": mp.mpf("3.8128"), "3He": mp.mpf("3.4695"), "4He": mp.mpf("12.720")}  # ratios to 2H, diagnostic


def e(v, d=10):
    return mp.nstr(v, d)


# ---------------------------------------------------------------- abstract braid words (cables) --
# A braid word on cables: list of (gen, +1/-1). Cable crossing X_a, inverse X_a^-1.
def inv(w):
    return [(g, -s) for g, s in reversed(w)]


def A(a):
    return [(a, 1), (a, 1)]


def comm(x, y):
    return x + y + inv(x) + inv(y)


COUPLERS = {
    "B3-Bor": (3, [(0, 1), (1, -1)] * 3),
    "B3-Com": (3, comm(A(0), A(1))),
    "B4-Com": (4, comm(comm(A(0), A(1)), A(2))),
    "B4-sub": (4, [(0, 1), (1, -1)] * 3),
}


# ---------------------------------------------------------------- Brunnian check -----------------
def perm(w, m):
    p = list(range(m))  # p[pos] = strand at position
    for g, _ in w:
        p[g], p[g + 1] = p[g + 1], p[g]
    return p


def delete_strand(w, m, s):
    """Delete strand s from a braid word on m strands: letters crossing s vanish, others re-index."""
    pos = list(range(m))  # pos[strand] = position
    at = list(range(m))   # at[position] = strand
    out = []
    for g, sg in w:
        a, b = at[g], at[g + 1]
        if s not in (a, b):
            ga = pos[a] - (1 if pos[s] < pos[a] else 0)
            out.append((ga, sg))
        at[g], at[g + 1] = b, a
        pos[a], pos[b] = g + 1, g
    return out


def free_reduce(w):
    st = []
    for x in w:
        if st and st[-1][0] == x[0] and st[-1][1] == -x[1]:
            st.pop()
        else:
            st.append(x)
    return st


def check_brunnian(m, w):
    pure = perm(w, m) == list(range(m))
    dels = []
    for s in range(m):
        d = delete_strand(w, m, s)
        dels.append(free_reduce(d) == [] or reduces_in_braid_group(d, m - 1))
    return pure, dels


def reduces_in_braid_group(w, m):
    """Exact identity test via the Burau-free route: act on the free group F_m (Artin action)."""
    gens = [[(i, 1)] for i in range(m)]

    def fr(x):
        return free_reduce(x)

    def finv(x):
        return [(i, -s) for i, s in reversed(x)]
    img = [list(g) for g in gens]
    for g, sg in w:
        a, b = img[g], img[g + 1]
        if sg == 1:   # sigma_g: x_g -> x_g x_{g+1} x_g^-1, x_{g+1} -> x_g
            img[g], img[g + 1] = fr(a + b + finv(a)), a
        else:         # sigma_g^-1: x_g -> x_{g+1}, x_{g+1} -> x_{g+1}^-1 x_g x_{g+1}
            img[g], img[g + 1] = b, fr(finv(b) + a + b)
    return all(fr(img[i]) == gens[i] for i in range(m))


# ---------------------------------------------------------------- cabling ------------------------
def cable(w):
    out = []
    for g, sg in w:
        X = C.R33(3 * g)
        out += X if sg == 1 else [SINV(gg) for _, _, gg in reversed(X)]
    return out


def base(order):
    out = []
    for i, Y in enumerate(order):
        out += shifted(NUC[Y], 3 * i)
    return out


def t2(order):
    coup = []
    for i in range(len(order) - 1):
        coup += C.R33(3 * i) + C.R33(3 * i)
    return coup


CHARTS = {"def x=1/R^": lambda w, n: 1 / P.Rdef(w, n, 1),
          "bar x=1/R*": lambda w, n: 1 / P.Rstar(w, n, 1),
          "bar x=R*  ": lambda w, n: P.Rstar(w, n, 1)}


def main():
    print(f"q0 = {e(P.q, 25)}")
    print("== Brunnian checks (pure; deleting any one cable gives the identity, Artin action on F_m) ==")
    for nm, (m, w) in COUPLERS.items():
        pure, dels = check_brunnian(m, w)
        print(f"  {nm}: m = {m}, length {len(w)}, pure = {pure}, deletions trivial = {dels}, "
              f"full braid trivial = {reduces_in_braid_group(w, m)}")
    print("\n== x_1 of the pieces ==")
    xp = {ch: {Y: F(NUC[Y], 3) for Y in "pn"} for ch, F in CHARTS.items()}
    for ch in CHARTS:
        print(f"  {ch}: p {e(xp[ch]['p'])}  n {e(xp[ch]['n'])}")
    # split-union control: juxtaposed pieces must give kappa = 1 exactly
    print("\n== control: juxtaposition (no coupler), kappa_1 ==")
    for ch, F in CHARTS.items():
        k = F(base("pn"), 6) / (xp[ch]["p"] * xp[ch]["n"])
        print(f"  {ch}: pn kappa = {e(k, 15)}")
    for ch, F in CHARTS.items():
        for s_ in ("pnn", "ppn", "pnpn"):
            k = F(base(s_), 3 * len(s_)) / mp.fprod(xp[ch][Y] for Y in s_)
            print(f"  {ch}: {s_} juxtaposed / prod pieces = {e(k, 15)}   [2]^(2(A-1)) = {e(P.qi(2) ** (2 * (len(s_) - 1)), 15)}")
    xs = {(ch, s_): F(base(s_), 3 * len(s_)) for ch, F in CHARTS.items() for s_ in ("pn", "pnn", "ppn", "pnpn")}
    nuclei = {"3H": ("pnn", "B3-Bor", "B3-Com"), "3He": ("ppn", "B3-Bor", "B3-Com"),
              "4He": ("pnpn", "B4-Com", "B4-sub")}
    res = {}
    print("\n== (a) Brunnian alone: kappa_1 = x(base+coupler)/prod x(pieces) ==")
    for nm, (s, *cps) in nuclei.items():
        n = 3 * len(s)
        for cp in cps:
            wd = base(s) + cable(COUPLERS[cp][1])
            for ch, F in CHARTS.items():
                k = F(wd, n) / xs[(ch, s)]
                res[(nm, cp, ch, "a")] = k
                print(f"  {nm} {cp} {ch}: kappa_1 = {e(k)}  ln kappa = {e(mp.log(k))}  binds = {k > 1}", flush=True)
    print("\n== (b) T2 + Brunnian vs T2 alone (kappa_1 and the Brunnian increment ln kappa_b - ln kappa_T2) ==")
    t2k = {}
    for nm, s in (("2H", "pn"), ("3H", "pnn"), ("3He", "ppn"), ("4He", "pnpn")):
        n = 3 * len(s)
        for ch, F in CHARTS.items():
            t2k[(nm, ch)] = F(base(s) + t2(s), n) / xs[(ch, s)]
    for nm, (s, *cps) in nuclei.items():
        n = 3 * len(s)
        for cp in cps:
            wd = base(s) + t2(s) + cable(COUPLERS[cp][1])
            for ch, F in CHARTS.items():
                k = F(wd, n) / xs[(ch, s)]
                res[(nm, cp, ch, "b")] = k
                print(f"  {nm} {cp} {ch}: kappa_T2 = {e(t2k[(nm, ch)])}  kappa_T2+B = {e(k)}  "
                      f"increment = {e(mp.log(k) - mp.log(t2k[(nm, ch)]))}", flush=True)
    print("\n== chart-free ratios ln kappa(X)/ln kappa(2H), T2 baseline then T2+B ==")
    for ch in CHARTS:
        l2 = mp.log(t2k[("2H", ch)])
        line = f"  {ch}: T2 " + " ".join(f"{nm} {e(mp.log(t2k[(nm, ch)]) / l2, 6)}" for nm in ("3H", "3He", "4He"))
        for cp in ("B3-Bor", "B3-Com"):
            line += f" | +{cp} " + " ".join(f"{nm} {e(mp.log(res[(nm, cp, ch, 'b')]) / l2, 6)}" for nm in ("3H", "3He"))
        for cp in ("B4-Com", "B4-sub"):
            line += f" | +{cp} 4He {e(mp.log(res[('4He', cp, ch, 'b')]) / l2, 6)}"
        print(line)
    print("\n== chart ratios, colour-fidelity form at K = 1, cluster ruling: B = M(split union) - M(bound) = w1 (f(x_b) - f(x_split)) ==")
    print("  (M is not additive across a split union with x multiplicative, so the baseline is the split union itself)")
    w1 = P.qi(2) / P.qi(2)  # w_1 = [2]/[2]
    for ch in CHARTS:
        def B(xb, s):
            return w1 * (f(xb) - f(xs[(ch, s)]))
        if ch != "def x=1/R^":
            continue  # the subtracted chart is defined for the def's x in (0, 1]; bar chart: chart-free only
        b2 = B(t2k[("2H", ch)] * xs[(ch, "pn")], "pn")
        line = f"  {ch}: B(2H) = {e(b2, 8)}"
        for cp, nms in (("T2", ("3H", "3He", "4He")), ("B3-Bor", ("3H", "3He")), ("B3-Com", ("3H", "3He")),
                        ("B4-Com", ("4He",)), ("B4-sub", ("4He",))):
            parts = []
            for nm in nms:
                s = nuclei[nm][0]
                kk = t2k[(nm, ch)] if cp == "T2" else res[(nm, cp, ch, "b")]
                xb = kk * xs[(ch, s)]
                parts.append(f"{nm}/2H {e(B(xb, s) / b2, 6)}")
            line += f" | {cp}: " + " ".join(parts)
        print(line)
    print("  AME: 3H/2H 3.8128  3He/2H 3.4695  4He/2H 12.720 (diagnostic only)")


if __name__ == "__main__":
    main()
