"""F3c: closed colour form of the carried framed colour tower, with the gamma-gamma bond nuclei.

Lead assignment 2026-11-30 (owner rulings "Ribbon, raw (Recommended)", "Q1 read downward"):
carried object M = Sum_k f(1/r_k), r_k = J^fr_k / J^fr_{k-1}, J^fr the blackboard-framed
coloured invariant of F6b (chart "ribbon, raw", orientation "1/r f").

CLOSED COLOUR FORM. Colour k = spin a = k/2 on every strand. V_a^{(x)n} = (+)_j V_j (x) M_j,
M_j spanned by Gelfand-Tsetlin paths (s_1 = a, s_2, ..., s_n = j). With K = q^{-1} q^H per
fundamental strand (F6b's K1 = diag(1, q^-2)) and F6b's prefactor [2]^{kn}/(1+q^-2)^{kn} = q^{kn},
    J^fr_k(x) = Sum_j [2j+1] Tr_{M_j} rho(x),
sigma_1 diagonal, sigma_i (i >= 2) = U D U^T on (s_{i-1}, s_i, s_{i+1}) with U the q-6j
recoupling (s_{i-1} a) s_i, a -> s_{i-1}, (a a) c and D the twist eigenvalues of the cabled
Hecke R (R = q - e on V_1 (x) V_1):  lambda(c) = (-1)^{k-c} q^{c(c+1) - k}.
A Hecke letter sigma + d acts linearly as a sigma + b sigma^-1, b = -d/h, a = 1 - b
(F6b's lift, mass_at_3A_proper.py:605-608), so no 2^letters expansion is needed.

CHECKS (pre-registered): braid and Hecke-cable relations in every M_j; J^fr_k(p), J^fr_k(n),
k = 1..5, against F6b's engine (f6b_growth_probe.Engine, staged from its branch) to full
precision; F6b's single-crossing bond lemma checked by a direct 6-strand 2H atom; B/A for
2H, 4He, 12C against F6b's "ribbon, raw, 1/r f" K = 5 values (0.48151563, 0.55892311,
0.56588011). Then the gamma-gamma bond nuclei (F2c, bond V(s)^3 = (s_s s_{s+1}^-1)^3 at
s = 3j+2, production nucleons, cell P), same chart, free = separate nucleon towers (F6b):
B/A = (Z S_p + N S_n - S_atom)/A, S_K = Sum_{k<=K} f(J_{k-1}/J_k).

Run from the repository root (F6B_DIR = folder holding F6b's f6b_*.py, optional):
    python3 computations/probes/mtower/f3c_framed_colour_tower_probe.py [KMAX] [F6B_DIR]
"""
import sys
from fractions import Fraction as Fr
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f3_presentation_invariance_probe as F3  # noqa: E402  (sets COMPUTE_DPS)

mp, X, M = F3.mp, F3.X, F3.M
q, h = X.q, X.h
ONE, ZERO = mp.mpf(1), mp.mpf(0)
f = M.tower_term_li2q
KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 5
F6B_DIR = sys.argv[2] if len(sys.argv) > 2 else None


# ------------------------------------------------------------ q-numbers, 6j -----------------

@lru_cache(None)
def qn(n):
    return (q ** n - q ** -n) / h if n else ZERO


@lru_cache(None)
def qfact(n):
    return mp.fprod(qn(i) for i in range(1, n + 1)) if n > 0 else ONE


def _tri(a, b, c):
    return (abs(a - b) <= c <= a + b) and ((a + b + c).denominator == 1)


def _delta(a, b, c):
    return mp.sqrt(qfact(int(a + b - c)) * qfact(int(a - b + c)) * qfact(int(-a + b + c))
                   / qfact(int(a + b + c + 1)))


@lru_cache(None)
def sixj(a, b, e, d, c, f_):
    """q-6j {a b e; d c f} (Racah form, symmetric q-integers); triads (abe),(dce),(acf),(dbf)."""
    if not (_tri(a, b, e) and _tri(d, c, e) and _tri(a, c, f_) and _tri(d, b, f_)):
        return ZERO
    pre = _delta(a, b, e) * _delta(d, c, e) * _delta(a, c, f_) * _delta(d, b, f_)
    zmin = int(max(a + b + e, d + c + e, a + c + f_, d + b + f_))
    zmax = int(min(a + b + c + d, a + d + e + f_, b + c + e + f_))
    s = ZERO
    for z in range(zmin, zmax + 1):
        s += (-1) ** z * qfact(z + 1) / (
            qfact(int(z - a - b - e)) * qfact(int(z - d - c - e)) * qfact(int(z - a - c - f_))
            * qfact(int(z - d - b - f_)) * qfact(int(a + b + c + d - z)) * qfact(int(a + d + e + f_ - z))
            * qfact(int(b + c + e + f_ - z)))
    return pre * s


def U(j1, j2, j12, j3, j, j23):
    """<(j1 j2)j12, j3; j | j1, (j2 j3)j23; j>."""
    sg = (-1) ** int(j1 + j2 + j3 + j)
    return sg * mp.sqrt(qn(int(2 * j12 + 1)) * qn(int(2 * j23 + 1))) * sixj(j1, j2, j12, j3, j, j23)


# ------------------------------------------------------------ path basis --------------------

@lru_cache(None)
def paths(k, n):
    a = Fr(k, 2)
    ps = [(a,)]
    for _ in range(n - 1):
        new = []
        for p in ps:
            s = p[-1]
            t = abs(s - a)
            while t <= s + a:
                new.append(p + (t,))
                t += 1
        ps = new
    return ps


def lam(k, c):
    return (-1) ** int(k - c) * q ** (int(c * (c + 1)) - k) if (c * (c + 1)).denominator == 1 else \
        (-1) ** int(k - c) * q ** (c * (c + 1) - k)


@lru_cache(None)
def gen_op(k, n, i, sign):
    """sigma_{i+1}^{sign} (word generator i acts on strands i, i+1) as a sparse map on paths."""
    a = Fr(k, 2)
    idx = {p: t for t, p in enumerate(paths(k, n))}
    op = {}
    for p in paths(k, n):
        s_prev = p[i - 1] if i >= 1 else Fr(0)
        s_mid = p[i]
        s_next = p[i + 1]
        col = {}
        if i == 0:
            col[p] = lam(k, s_next) ** sign
        else:
            cands = []
            t = abs(s_prev - a)
            while t <= s_prev + a:
                if _tri(t, a, s_next):
                    cands.append(t)
                t += 1
            c = Fr(0)
            for cc in range(0, k + 1):
                c = Fr(cc)
                if not (_tri(a, a, c) and _tri(s_prev, c, s_next)):
                    continue
                u1 = U(s_prev, a, s_mid, a, s_next, c)
                if u1 == 0:
                    continue
                for t in cands:
                    u2 = U(s_prev, a, t, a, s_next, c)
                    if u2 == 0:
                        continue
                    pp = p[:i] + (t,) + p[i + 1:]
                    col[pp] = col.get(pp, ZERO) + u2 * lam(k, c) ** sign * u1
        op[idx[p]] = {idx[pp]: v for pp, v in col.items() if v != 0}
    return op


def letter_op(k, n, g, d):
    b = -d / h
    a_ = 1 - b
    P, Mi = gen_op(k, n, g, 1), gen_op(k, n, g, -1)
    out = {}
    for col in set(P) | set(Mi):
        dct = {}
        for r, v in P.get(col, {}).items():
            dct[r] = dct.get(r, ZERO) + a_ * v
        for r, v in Mi.get(col, {}).items():
            dct[r] = dct.get(r, ZERO) + b * v
        out[col] = dct
    return out


def apply(op, vec):
    out = {}
    for col, x in vec.items():
        for r, v in op[col].items():
            out[r] = out.get(r, ZERO) + v * x
    return out


def Jfr(word, n, k):
    """J^fr_k = Sum_j [2j+1] Tr_{M_j} rho(word); word = [(c, d, g)] with c = 1 (Hecke letters)."""
    ops = [letter_op(k, n, g, d) for c, d, g in word]
    ps = paths(k, n)
    tot = ZERO
    for t, p in enumerate(ps):
        v = {t: ONE}
        for op in reversed(ops):
            v = apply(op, v)
        tot += qn(int(2 * p[-1] + 1)) * v.get(t, ZERO)
    return tot


# ------------------------------------------------------------ nuclei ------------------------

def br(k):
    return qn(k + 1)


def Jfr_word(word, k):
    s, _ = X.shift(word)
    return Jfr(s, X.strands(s), k)


def J_by_pieces(word, k):
    ps = X.pieces(word)
    tot = ONE
    for p in ps:
        tot *= Jfr_word(p, k)
    return tot / br(k) ** (len(ps) - 1)


SIG = lambda g: (ONE, ZERO, g)
SINV = lambda g: (ONE, -h, g)
WP = M.atom_braid_word_3A(1, 0, q=q)
WN = M.atom_braid_word_3A(0, 1, q=q)


def shifted(word, m):
    return [(c, d, g + m) for c, d, g in word]


def gg_word(order):
    w = []
    for j, fl in enumerate(order):
        if j > 0:
            w += [SIG(3 * j - 1), SINV(3 * j)] * 3
        w += shifted(WP if fl == "p" else WN, 3 * j)
    return w


def order_of(Z, N):
    w = M.atom_braid_word_3A(Z, N, q=q, include_inter=False)
    fp = [(mp.nstr(d / h, 6), g) for _, d, g in WP]
    out = []
    for p in X.pieces(w):
        s, _ = X.shift(p)
        out.append("p" if [(mp.nstr(d / h, 6), g) for _, d, g in s] == fp else "n")
    return out


def tower(J):
    tot, row = ZERO, []
    for k in range(1, len(J)):
        tot += f(J[k - 1] / J[k])
        row.append(tot)
    return row


def main():
    print(f"q0 = {mp.nstr(q, 25)}  dps = {mp.mp.dps}  KMAX = {KMAX}")
    # relations
    worst_b = worst_h = ZERO
    for k in range(1, 4):
        n = 3
        idx = range(len(paths(k, n)))
        s1, s2 = gen_op(k, n, 0, 1), gen_op(k, n, 1, 1)
        s1i = gen_op(k, n, 0, -1)
        for t in idx:
            v = {t: ONE}
            l = apply(s1, apply(s2, apply(s1, v))); r = apply(s2, apply(s1, apply(s2, v)))
            worst_b = max([worst_b] + [abs(l.get(u, ZERO) - r.get(u, ZERO)) for u in set(l) | set(r)])
            w_ = apply(s1i, apply(s1, v))
            worst_h = max([worst_h] + [abs(w_.get(u, ZERO) - (ONE if u == t else ZERO)) for u in set(w_) | {t}])
    print(f"relations in the path basis (k = 1..3, n = 3): braid {mp.nstr(worst_b, 3)}, sigma sigma^-1 = 1: {mp.nstr(worst_h, 3)}")
    dims = {k: sum(int(2 * p[-1] + 1) for p in paths(k, 3)) for k in range(1, 4)}
    print(f"dimension check Sum_j (2j+1) dim M_j = (k+1)^3: {dims}")

    Jp = [ONE] + [Jfr(WP, 3, k) for k in range(1, KMAX + 1)]
    Jn = [ONE] + [Jfr(WN, 3, k) for k in range(1, KMAX + 1)]
    print("J^fr_k (closed colour form):")
    print("  p: " + "  ".join(mp.nstr(v, 15) for v in Jp[1:]))
    print("  n: " + "  ".join(mp.nstr(v, 15) for v in Jn[1:]))
    if F6B_DIR:
        sys.path.insert(0, F6B_DIR)
        import f6b_growth_probe as GG  # noqa: E402
        import f6b_colored_trace_probe as CC  # noqa: E402
        EN = GG.Engine(q)
        dev = ZERO
        for k in range(1, KMAX + 1):
            for J_, w in ((Jp, WP), (Jn, WN)):
                ref = mp.fsum(c * ((q + 1 / q) ** k) ** 3 * EN.W(wd, 3, k) for c, wd in CC.lift(w))
                dev = max(dev, abs(J_[k] - ref) / abs(ref))
        print(f"  max relative deviation from F6b's engine (ribbon chart), k = 1..{KMAX}: {mp.nstr(dev, 3)}")

    # bond lemma by a direct 6-strand 2H atom
    theta = lambda k: q ** (k * (k + 1))
    w2 = M.atom_braid_word_3A(1, 1, q=q)
    bonds = [(c, d) for c, d, g in w2 if g % 3 == 2]
    for k in (1, 2):
        direct = Jfr(w2, 6, k)
        lemma = Jp[k] * Jn[k] / br(k)
        for c, d in bonds:
            lemma *= (1 + d / h) * theta(k) + (-d / h) / theta(k)
        print(f"  2H atom, colour {k}: direct 6-strand J^fr = {mp.nstr(direct, 20)}  bond lemma = {mp.nstr(lemma, 20)}"
              f"  rel dev {mp.nstr(abs(direct - lemma) / abs(direct), 3)}")

    # single-crossing nuclei, F6b chart ribbon raw, orientation 1/r f
    Sp, Sn = tower(Jp), tower(Jn)
    print("\n| nucleus | bonds | B/A at K = 1..5 (ribbon, raw, 1/r f) |")
    print("|---|---|---|")
    ref = {"2H": "0.48151563", "4He": "0.55892311", "12C": "0.56588011"}
    for nm, Z, N in [("2H", 1, 1), ("3H", 1, 2), ("3He", 2, 1), ("4He", 2, 2), ("12C", 6, 6)]:
        A_ = Z + N
        w = M.atom_braid_word_3A(Z, N, q=q)
        bs = [(c, d) for c, d, g in w if g % 3 == 2]
        J = [ONE]
        for k in range(1, KMAX + 1):
            v = Jp[k] ** Z * Jn[k] ** N / br(k) ** (A_ - 1)
            for c, d in bs:
                v *= (1 + d / h) * theta(k) + (-d / h) / theta(k)
            J.append(v)
        S = tower(J)
        B = [(Z * a + N * b - c) / A_ for a, b, c in zip(Sp, Sn, S)]
        tag = f"  (F6b K=5: {ref[nm]})" if nm in ref else ""
        print(f"| {nm} | single-crossing | " + " ".join(mp.nstr(v, 12) for v in B) + tag + " |")

    # gamma-gamma bond nuclei (F2c cell P): J by pieces (bond + newer nucleon = 4-strand pieces)
    gw = gg_word(["p", "n"])
    for k in (1, 2):
        direct = Jfr(gw, 6, k)
        pcs = J_by_pieces(gw, k)
        print(f"  gg 2H, colour {k}: direct 6-strand J^fr = {mp.nstr(direct, 20)}  by pieces = {mp.nstr(pcs, 20)}"
              f"  rel dev {mp.nstr(abs(direct - pcs) / abs(direct), 3)}")
    for nm, Z, N in [("2H", 1, 1), ("3H", 1, 2), ("3He", 2, 1), ("4He", 2, 2), ("12C", 6, 6)]:
        A_ = Z + N
        w = gg_word(order_of(Z, N))
        J = [ONE] + [J_by_pieces(w, k) for k in range(1, KMAX + 1)]
        S = tower(J)
        B = [(Z * a + N * b - c) / A_ for a, b, c in zip(Sp, Sn, S)]
        print(f"| {nm} | gamma-gamma V(s)^3 | " + " ".join(mp.nstr(v, 12) for v in B) + " |")


if __name__ == "__main__":
    main()
