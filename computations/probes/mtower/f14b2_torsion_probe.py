"""F14b(2): torsion / chirality versus the stretch rule (bean qou-5a9z).

Register: briefs/f14b2_torsion_register.md (committed before this file). Owner claim under test: "Asymmetric knots
and links are more tosion higher energy resistance".

Mirror W-bar: letter s + d -> s + (-h - d) (alpha sigma + beta sigma^-1 -> beta sigma + alpha sigma^-1); with
d/h in {0, -1/2, -1} this is the bar involution. Chirality t_k = (J_k(W) - J_k(W-bar)) / (|J_k(W)| + |J_k(W-bar)|),
resistance chirality c_k = ln(R^_k(W)/R^_k(W-bar)), Hecke writhe wr = Sum (alpha - beta), extra resistance
rho_k = R^_k(W)/prod R^_k(pieces) = 1/kappa_k. k = 1 by the TL route (per-letter unframing); k = 2, 3 for the
6-strand words with F7's engine (computations/mtower_fusion_engine.py, PR #10545, or $QOU_F7_ENGINE_DIR).
Signature (spherogram Seifert matrix, exact congruence diagonalisation over Q) for pure-braid couplers only.

Run from the repository root:
    python3 computations/probes/mtower/f14b2_torsion_probe.py
"""
import os
import random
import sys
from fractions import Fraction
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
q, h = P.q, P.h
SETS = {"pp": "pp", "pn(2H)": "pn", "nn": "nn", "pnn(3H)": "pnn", "ppn(3He)": "ppn", "pnpn(4He)": "pnpn"}
COUPLERS = ("T1", "T2", "chain", "complete", "B3-Bor", "B3-Com", "B4-Com", "B4-sub", "f2c-bond")
# F9c cable words (PR #10576, f9c_brunnian_probe.py): (gen, +-1) on cables; A(a) = X_a^2, comm(x, y) = x y x^-1 y^-1
def _inv(w):
    return [(g, -sg) for g, sg in reversed(w)]


def _A(a):
    return [(a, 1), (a, 1)]


def _comm(x, y):
    return x + y + _inv(x) + _inv(y)


F9C = {"B3-Bor": (3, [(0, 1), (1, -1)] * 3), "B3-Com": (3, _comm(_A(0), _A(1))),
       "B4-Com": (4, _comm(_comm(_A(0), _A(1)), _A(2))), "B4-sub": (4, [(0, 1), (1, -1)] * 3)}
H1_SKIP = {("pp", "T2"), ("pn(2H)", "T2"), ("nn", "T2"), ("pnn(3H)", "B3-Com"), ("ppn(3He)", "B3-Com")}  # equal elements
W3 = {"p": F2C.WP, "n": F2C.WN}


def e(v, d=8):
    return mp.nstr(v, d)


def mirror(word):
    return [(c, -h - d, g) for c, d, g in word]


def wr(word):
    """Hecke writhe Sum (alpha - beta) = Sum (1 + 2 d/h), exact on d/h in {0, -1/2, -1}."""
    tot = Fraction(0)
    for c, d, g in word:
        r = d / h
        fr = Fraction(round(2 * r), 2)
        assert abs(r - mp.mpf(fr.numerator) / fr.denominator) < mp.mpf(10) ** -40, r
        tot += 1 + 2 * fr
    return tot


def tau1(word, n):
    return C.tau_tl(U.unframe(word), n)


def coupler_word(kind, s):
    A = len(s)
    base, coup, n = U.coupled(list(s), "T2", W3)
    if kind in ("T1", "T2"):
        base, coup, n = U.coupled(list(s), kind, W3)
    elif kind == "chain":
        coup = [x for i in range(A - 1) for x in C.R33(3 * i)]
    elif kind == "complete":
        seq = {2: [0], 3: [0, 3, 0], 4: [0, 3, 6, 0, 3, 0]}[A]
        coup = [x for a in seq for x in C.R33(a)]
    elif kind in F9C:
        m, cw = F9C[kind]
        if m != A:
            return None
        coup = []
        for g, sg in cw:  # f9c cable(): X_g = R33(3g), X_g^-1 = reversed inverse letters
            X = C.R33(3 * g)
            coup += X if sg == 1 else [C.SINV(gg) for _, _, gg in reversed(X)]
    elif kind == "f2c-bond":  # f2c nucleus_word, cell P: bond V(3j-1)^3 before nucleon j
        w, coup = [], []
        for j, Y in enumerate(s):
            if j > 0:
                bd = [C.SIG(3 * j - 1), C.SINV(3 * j)] * 3
                w += bd
                coup += bd
            w += U.shifted(W3[Y], 3 * j)
        return w, coup, n
    return base + coup, coup, n


def signature_of(braid_word, n):
    """Signature of the closure of a pure-braid Hecke word (d in {0, -h}); None if any midpoint letter."""
    import spherogram as S
    gens = []
    for c, d, g in braid_word:
        r = d / h
        if abs(r) < mp.mpf(10) ** -40:
            gens.append(g + 1)
        elif abs(r + 1) < mp.mpf(10) ** -40:
            gens.append(-(g + 1))
        else:
            return None
    tot = 0
    used = sorted(set(abs(x) for x in gens))
    runs, cur = [], []
    for u in used:  # split components: maximal runs of consecutive generator indices
        if cur and u != cur[-1] + 1:
            runs.append(cur)
            cur = []
        cur.append(u)
    if cur:
        runs.append(cur)
    for run in runs:
        sub = [(abs(x) - run[0] + 1) * (1 if x > 0 else -1) for x in gens if abs(x) in run]
        V = S.ClosedBraid(sub).seifert_matrix()
        m = len(V)
        tot += inertia([[Fraction(V[i][j] + V[j][i]) for j in range(m)] for i in range(m)])
    return tot


def inertia(M):
    """Signature (n+ - n-) of a symmetric rational matrix by exact congruence diagonalisation."""
    M = [row[:] for row in M]
    m, sig, i = len(M), 0, 0
    while i < m:
        if M[i][i] == 0:
            j = next((j for j in range(i + 1, m) if M[j][j] != 0), None)
            if j is not None:
                M[i], M[j] = M[j], M[i]
                for row in M:
                    row[i], row[j] = row[j], row[i]
            else:
                j = next((j for j in range(i + 1, m) if M[i][j] != 0), None)
                if j is None:
                    i += 1
                    continue
                for t in range(m):  # row/col i += row/col j makes M[i][i] = 2 M[i][j] != 0
                    M[i][t] += M[j][t]
                for t in range(m):
                    M[t][i] += M[t][j]
                if M[i][i] == 0:
                    for t in range(m):
                        M[i][t] -= 2 * M[j][t]
                    for t in range(m):
                        M[t][i] -= 2 * M[t][j]
        p = M[i][i]
        sig += 1 if p > 0 else -1
        for j in range(i + 1, m):
            fct = M[j][i] / p
            if fct:
                for t in range(i, m):
                    M[j][t] -= fct * M[i][t]
                for t in range(i, m):
                    M[t][j] -= fct * M[t][i]
        i += 1
    return sig


def spearman(x, y):
    def ranks(v):
        o = sorted(range(len(v)), key=lambda i: v[i])
        r = [0] * len(v)
        for k, i in enumerate(o):
            r[i] = k
        return r
    rx, ry = ranks(x), ranks(y)
    nn = len(x)
    d2 = sum((a - b) ** 2 for a, b in zip(rx, ry))
    return Fraction(1) - Fraction(6 * d2, nn * (nn * nn - 1)), rx, ry


def perm_p(x, y, n_perm=100000, seed=20261201):
    rs, rx, ry = spearman(x, y)
    rng = random.Random(seed)
    nn = len(x)
    base = sum((a - b) ** 2 for a, b in zip(rx, ry))
    ge = le = 0
    ryp = ry[:]
    for _ in range(n_perm):
        rng.shuffle(ryp)
        d2 = sum((a - b) ** 2 for a, b in zip(rx, ryp))
        ge += d2 <= base   # rho_perm >= rho_obs
        le += d2 >= base
    return rs, Fraction(ge + 1, n_perm + 1), Fraction(le + 1, n_perm + 1)


def main():
    print(f"q0 = {e(q, 25)}; mirror d -> -h - d; k = 1 by the TL route (per-letter unframing)")
    # sanity: signatures of known closures
    print(f"  signature checks: trefoil s1^3 {signature_of([C.SIG(0)] * 3, 2)}, mirror {signature_of([C.SINV(0)] * 3, 2)}, "
          f"Borromean (s1 s2^-1)^3 {signature_of([C.SIG(0), C.SINV(1)] * 3, 3)}, Hopf s1^2 {signature_of([C.SIG(0)] * 2, 2)}")
    piece = {}
    for Y in W3:
        Wd = mirror(W3[Y])
        t1, tb = tau1(W3[Y], 3), tau1(Wd, 3)
        r, rb = U.rhatU(W3[Y], 3), U.rhatU(Wd, 3)
        piece[Y] = dict(t=(t1 - tb) / (abs(t1) + abs(tb)), c=mp.log(r / rb), wr=wr(W3[Y]), R=r)
        print(f"  nucleon {Y}: tau(W) = {e(t1, 15)}  tau(W-bar) = {e(tb, 15)}  t_1 = {e(piece[Y]['t'], 10)}  "
              f"R^ = {e(r, 12)}  R^(W-bar) = {e(rb, 12)}  c_1 = {e(piece[Y]['c'], 10)}  wr = {piece[Y]['wr']}")

    rows, seen = [], set()
    print("\n== bound words, k = 1 ==")
    for sn, s in SETS.items():
        for kind in COUPLERS:
            cw = coupler_word(kind, s)
            if cw is None:
                continue
            word, coup, n = cw
            key = tuple((mp.nstr(d / h, 6), g) for c, d, g in word)
            if key in seen:
                print(f"  {sn:>10} {kind:>9}: identical to an earlier word (chain = complete for pairs); counted once")
                continue
            seen.add(key)
            Wd = mirror(word)
            t1, tb = tau1(word, n), tau1(Wd, n)
            r, rb = U.rhatU(word, n), U.rhatU(Wd, n)
            Rp = mp.fprod(piece[Y]["R"] for Y in s)
            t = (t1 - tb) / (abs(t1) + abs(tb))
            row = dict(set=sn, kind=kind, t=t, c=mp.log(r / rb), wr=wr(word), rho=r / Rp,
                       dt=abs(t) - mp.fsum(abs(piece[Y]["t"]) for Y in s) / len(s),
                       dwr=abs(wr(word)) - sum(abs(piece[Y]["wr"]) for Y in s),
                       sig=signature_of(coup, n), h1=(sn, kind) not in H1_SKIP)
            rows.append(row)
            print(f"  {sn:>10} {kind:>9}: t_1 = {e(t, 9):>14}  c_1 = {e(row['c'], 9):>14}  wr = {str(row['wr']):>5}  "
                  f"sig(coupler) = {row['sig']}  rho_1 = R^/prod R^ = {e(row['rho'], 9)}  ln rho = {e(mp.log(row['rho']), 6)}  "
                  f"Delta|t| = {e(row['dt'], 6)}", flush=True)

    print(f"\n== H1: Spearman rank correlation vs ln rho_1 over {len(rows)} distinct bound words "
          f"(one-sided permutation p, 1e5 perms, seed 20261201) ==")
    rows_all = rows
    rows = [r for r in rows_all if r["h1"]]
    print(f"  (equal braid elements counted once: {sorted(H1_SKIP)} printed above, not ranked)")
    y = [mp.log(r["rho"]) for r in rows]
    for lab, x in (("|t_1| (PRIMARY)", [abs(r["t"]) for r in rows]), ("Delta|t_1|", [r["dt"] for r in rows]),
                   ("|c_1|", [abs(r["c"]) for r in rows]), ("|wr|", [abs(r["wr"]) for r in rows]),
                   ("Delta|wr|", [r["dwr"] for r in rows])):
        rs, p_pos, p_neg = perm_p(x, y)
        print(f"  {lab:>16}: rho_S = {float(rs):+.4f}  p(rho >= obs) = {float(p_pos):.5f}  p(rho <= obs) = {float(p_neg):.5f}")
    print("  (ties broken by order; the rank statistic is exact, the floats above are display only)")
    print("  decision rule (register): supported iff rho_S > 0 and p(rho >= obs) < 0.05; refuted iff rho_S < 0 and "
          "p(rho <= obs) < 0.05; else undecided.")

    print("\n== H2: pp / pn / nn order by |t_1| vs by rho_1, per coupler ==")
    for kind in COUPLERS:
        pr = [r for r in rows_all if r["kind"] == kind and r["set"] in ("pp", "pn(2H)", "nn")]
        if len(pr) < 3:
            continue
        by_t = [r["set"] for r in sorted(pr, key=lambda r: -abs(r["t"]))]
        by_rho = [r["set"] for r in sorted(pr, key=lambda r: -r["rho"])]
        print(f"  {kind:>9}: by |t| {by_t}  by rho {by_rho}  {'matches' if by_t == by_rho else 'differs'}  "
              + "  ".join(f"{r['set']}: |t| {e(abs(r['t']), 5)} rho {e(r['rho'], 5)}" for r in pr))

    print("\n== H3: 3H vs 3He ==")
    for kind in COUPLERS:
        a = next((r for r in rows_all if r["kind"] == kind and r["set"] == "pnn(3H)"), None)
        b = next((r for r in rows_all if r["kind"] == kind and r["set"] == "ppn(3He)"), None)
        if a is None or b is None:
            continue
        print(f"  {kind:>9}: t_1 {e(a['t'], 8)} vs {e(b['t'], 8)}  c_1 {e(a['c'], 8)} vs {e(b['c'], 8)}  "
              f"wr {a['wr']} vs {b['wr']}  rho {e(a['rho'], 6)} vs {e(b['rho'], 6)}")

    # ---- k = 2, 3 on the 6-strand words with F7's engine
    try:
        import mtower_fusion_engine as E
    except ImportError:
        print("\n(F7 engine not found: k = 2, 3 part skipped)")
        return
    from flint import arb, ctx
    ctx.prec = 600
    E.set_q(mp.nstr(q, 150))
    H = E.Q() - 1 / E.Q()

    def conv(word):
        return [(1, arb(mp.nstr(d, 100)), g) for c, d, g in word]

    def J(word, k, n):
        return mp.mpf(E.J_hecke(conv(word), k, n, H).mid().str(60, radius=False))

    def rh(word, n, k):
        return E.qint(k + 1) ** n * E.J_hecke(conv(list(reversed(word)) + word), k, n, H) / E.J_hecke(conv(word), k, n, H) ** 2

    def tomp(a):
        return mp.mpf(a.mid().str(60, radius=False))

    print("\n== k = 1..3, 6-strand words, F7 engine (k = 1 rows check the TL route) ==")
    for k in (1, 2, 3):
        pt = {}
        for Y in W3:
            j1, jb = J(W3[Y], k, 3), J(mirror(W3[Y]), k, 3)
            pt[Y] = ((j1 - jb) / (abs(j1) + abs(jb)), tomp(rh(W3[Y], 3, k)))
        print(f"  k = {k}: nucleons " + "  ".join(f"{Y}: t = {e(pt[Y][0], 9)} R^ = {e(pt[Y][1], 9)}" for Y in W3))
        out = []
        for sn in ("pp", "pn(2H)", "nn"):
            s = SETS[sn]
            for kind in ("T1", "chain", "f2c-bond"):
                word, _, n = coupler_word(kind, s)
                j1, jb = J(word, k, n), J(mirror(word), k, n)
                t = (j1 - jb) / (abs(j1) + abs(jb))
                rho = tomp(rh(word, n, k)) / (pt[s[0]][1] * pt[s[1]][1])
                out.append((sn, kind, t, rho))
                print(f"    {sn:>7} {kind:>9}: t_k = {e(t, 9):>14}  rho_k = {e(rho, 9)}", flush=True)
        xs = [abs(o[2]) for o in out]
        ys = [mp.log(o[3]) for o in out]
        rs, p_pos, p_neg = perm_p(xs, ys)
        print(f"    k = {k} Spearman |t_k| vs ln rho_k over {len(out)} words: {float(rs):+.4f} "
              f"(p+ {float(p_pos):.4f}, p- {float(p_neg):.4f}; diagnostic, not the registered H1)")


if __name__ == "__main__":
    main()
