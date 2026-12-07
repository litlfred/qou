"""Front F9c: genuinely three-body (Brunnian) couplers under the cluster-decomposition test.

Pre-registration: computations/probes/mtower/briefs/f9c_brunnian_register.md (committed first).
kappa_1 = x_1(bound) / x_1(split union of the pieces); binding iff kappa > 1. In the def chart x(split union) =
prod x(pieces) exactly (control below); F10m's R* is not split-multiplicative (its [k+1]^(2-n) normalisation gives the
split union an extra [2]^(2(A-1)) at k = 1), so every kappa is taken against the explicit juxtaposed baseline. k = 1 by the TL route (f10m_probe.Rdef / Rstar).
Couplers fixed in the register; all reported, none chosen by binding. AME diagnostic only.

The R values are computed by f9c_brunnian_jobs.py (parallel, resumable) into f9c_brunnian_jobs.jsonl; this file
holds the couplers, the Brunnian checks and the report. Run from the repository root:
    python3 computations/probes/mtower/f9c_brunnian_jobs.py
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


def report():
    """Read the R values computed by f9c_brunnian_jobs.py and print kappa, chart-free and chart ratios."""
    import json
    rows = [json.loads(x) for x in (HERE / "f9c_brunnian_jobs.jsonl").read_text().splitlines()]
    R = {(r["label"], r["chart"]): mp.mpf(r["R"]) for r in rows}
    X = {"def x=1/R^": lambda lb: 1 / R[(lb, "def")],
         "bar x=1/R*": lambda lb: 1 / R[(lb, "bar")],
         "bar x=R*  ": lambda lb: R[(lb, "bar")]}
    nuc = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "pnpn"}
    cpl = {"3H": ("B3-Bor",), "3He": ("B3-Bor",), "4He": ("B4-Com", "B4-sub")}

    def have(*lbs):
        return all((lb, ch) in R for lb in lbs for ch in ("def", "bar"))

    print("\n== x_1 of the pieces ==")
    for ch, F in X.items():
        if have("piece p", "piece n"):
            print(f"  {ch}: p {e(F('piece p'))}  n {e(F('piece n'))}")
    print("\n== control: split union vs product of pieces (def: 1 exactly; bar: [2]^(-2(A-1)) for R*) ==")
    for nm, s in nuc.items():
        if not have(f"split {nm}", "piece p", "piece n"):
            continue
        for ch, F in X.items():
            r = F(f"split {nm}") / mp.fprod(F(f"piece {Y}") for Y in s)
            print(f"  {nm} {ch}: x(split)/prod x(pieces) = {e(r, 15)}   [2]^(2(A-1)) = {e(P.qi(2) ** (2 * (len(s) - 1)), 15)}")

    def kap(ch, lb, nm):
        return X[ch](lb) / X[ch](f"split {nm}")

    print("\n== (a) Brunnian alone: kappa_1 = x(split + coupler)/x(split); binds iff kappa > 1 ==")
    print("   (B3-Com = B3-Bor as braids, Lean bor3_eq_com3: one row)")
    for nm, cps in cpl.items():
        for cp in cps:
            if not have(f"{cp} {nm}", f"split {nm}"):
                print(f"  {nm} {cp}: pending")
                continue
            for ch in X:
                k = kap(ch, f"{cp} {nm}", nm)
                print(f"  {nm} {cp} {ch}: kappa_1 = {e(k)}  ln kappa = {e(mp.log(k))}  binds = {k > 1}")
    print("\n== (b) T2 baseline and T2 + Brunnian: kappa_1 and the Brunnian increment ln(kappa_T2+B / kappa_T2) ==")
    for nm in nuc:
        if not have(f"T2 {nm}", f"split {nm}"):
            print(f"  {nm} T2: pending")
            continue
        for ch in X:
            kt = kap(ch, f"T2 {nm}", nm)
            line = f"  {nm} {ch}: kappa_T2 = {e(kt)}"
            for cp in cpl.get(nm, ()):
                if have(f"T2+{cp} {nm}"):
                    kb = kap(ch, f"T2+{cp} {nm}", nm)
                    line += f" | +{cp}: kappa = {e(kb)} increment = {e(mp.log(kb / kt))}"
                else:
                    line += f" | +{cp}: pending"
            print(line)
    if not have("T2 2H", "split 2H"):
        return
    print("\n== chart-free ratios ln kappa(X) / ln kappa(2H) (T2 baseline; then T2 + Brunnian) ==")
    for ch in X:
        l2 = mp.log(kap(ch, "T2 2H", "2H"))
        parts = []
        for nm in ("3H", "3He", "4He"):
            if have(f"T2 {nm}", f"split {nm}"):
                parts.append(f"{nm} T2 {e(mp.log(kap(ch, f'T2 {nm}', nm)) / l2, 6)}")
            for cp in cpl[nm]:
                if have(f"T2+{cp} {nm}", f"split {nm}"):
                    parts.append(f"{nm} +{cp} {e(mp.log(kap(ch, f'T2+{cp} {nm}', nm)) / l2, 6)}")
        print(f"  {ch}: " + "  ".join(parts))
    print("\n== chart ratios, colour-fidelity form, K = 1, cluster ruling: B = w1 (f(x_bound) - f(x_split)), def chart ==")
    print("   (M is not additive across a split union with x multiplicative, so the baseline is the split union itself)")
    ch = "def x=1/R^"

    def Bd(lb, nm):
        return f(X[ch](lb)) - f(X[ch](f"split {nm}"))
    b2 = Bd("T2 2H", "2H")
    parts = [f"B(2H) = {e(b2, 8)} (units of w1 h)"]
    for nm in ("3H", "3He", "4He"):
        if have(f"T2 {nm}", f"split {nm}"):
            parts.append(f"{nm}/2H T2 {e(Bd(f'T2 {nm}', nm) / b2, 6)}")
        for cp in cpl[nm]:
            if have(f"T2+{cp} {nm}", f"split {nm}"):
                parts.append(f"{nm}/2H +{cp} {e(Bd(f'T2+{cp} {nm}', nm) / b2, 6)}")
            if have(f"{cp} {nm}", f"split {nm}"):
                parts.append(f"{nm}/2H {cp} alone {e(Bd(f'{cp} {nm}', nm) / b2, 6)}")
    print("  " + "\n  ".join(parts))
    print("  AME (diagnostic only): 3H/2H 3.8128  3He/2H 3.4695  4He/2H 12.720")


def main():
    print(f"q0 = {e(P.q, 25)}")
    print("== Brunnian checks (pure; deleting any one cable gives the identity; Artin action on F_m) ==")
    for nm, (m, w) in COUPLERS.items():
        pure, dels = check_brunnian(m, w)
        print(f"  {nm}: m = {m}, length {len(w)}, pure = {pure}, deletions trivial = {dels}, "
              f"full braid trivial = {reduces_in_braid_group(w, m)}")
    print(f"  B3-Bor = B3-Com in B_3: {reduces_in_braid_group(COUPLERS['B3-Bor'][1] + inv(COUPLERS['B3-Com'][1]), 3)}")
    report()


if __name__ == "__main__":
    main()
