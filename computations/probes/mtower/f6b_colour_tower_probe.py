"""F6b colour tower (owner ruling 2026-11-30: "Colour tower", Sum_k f(J_k / J_{k-1})).

Engine: U_q(sl2) at convention D. Fundamental V = C^2 with the Temperley-Lieb cup-cap
e = [[0,0,0,0],[0,q,-1,0],[0,-1,q^-1,0],[0,0,0,0]] (e^2 = [2] e) and T(sigma) = q - e,
T(sigma^-1) = q^-1 - e (mass-identity.md state sum; T(sigma)^2 = 1 + h T(sigma) checked below).
Markov trace = quantum trace with K = diag(1, q^-2): the partial-trace condition
tr_2((1 (x) K) T(sigma)) = z tr(K) 1 forces K = diag(1, q^-2) and gives z = q^3/(q^2+1), convention D
(derived in the docstring of this probe, checked numerically against exact_atom_trace.tau).
Colour k: V_k = image of the Jones-Wenzl projector P_k in V^(x)k; the cabled crossing restricted to
V_k (x) V_k; trace with K^(x)k restricted. W_k(beta) = tr(rho_k(beta) K_k^(x)n) / (1 + q^-2)^(kn),
framed J_k = [2]^(kn) q^(-k(k+1) wr) W_k (framing measured, not assumed).

Run from the repository root:
    python3 computations/probes/mtower/f6b_colour_tower_probe.py
"""
import sys
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f3_presentation_invariance_probe as F  # noqa: E402
import f6b_colored_trace_probe as C  # noqa: E402

mp, X, M = F.mp, F.X, F.M
q, h, z = X.q, X.h, X.z
br2 = q + 1 / q
ONE, ZERO = mp.mpf(1), mp.mpf(0)
KMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 5


def e(v, d=18):
    return mp.nstr(v, d)


def kron(A, B):
    out = mp.matrix(A.rows * B.rows, A.cols * B.cols)
    for i in range(A.rows):
        for j in range(A.cols):
            if A[i, j] != 0:
                for k in range(B.rows):
                    for l in range(B.cols):
                        out[i * B.rows + k, j * B.cols + l] = A[i, j] * B[k, l]
    return out


def eye(n):
    return mp.eye(n)


E2 = mp.matrix([[0, 0, 0, 0], [0, q, -1, 0], [0, -1, 1 / q, 0], [0, 0, 0, 0]])
RP = q * eye(4) - E2
RM = (1 / q) * eye(4) - E2
K1 = mp.matrix([[1, 0], [0, q ** -2]])


_NZ_COLS = {}


def _nonzero_cols(Mloc, dd):
    """For each column ab of Mloc, the (ab2, Mloc[ab2, ab]) with a nonzero entry, in increasing ab2.

    Computed once per local matrix (the same mpf objects, in the same order, that the per-entry
    `Mloc[ab2, ab] != 0` scan visits), so apply_local performs exactly the same arithmetic."""
    key = id(Mloc)
    hit = _NZ_COLS.get(key)
    if hit is not None and hit[0] is Mloc:
        return hit[1]
    cols = []
    for ab in range(dd):
        col = []
        for ab2 in range(dd):
            m = Mloc[ab2, ab]
            if m != 0:
                col.append((ab2, m))
        cols.append(col)
    _NZ_COLS[key] = (Mloc, cols)      # keep Mloc alive so its id is not reused
    return cols


def apply_local(Mloc, i, nsites, d, vec):
    """(Mloc on sites i, i+1) applied to a vector (list) of length d^nsites; site 0 most significant."""
    out = [ZERO] * len(vec)
    lo = d ** (nsites - i - 2); blk = d * d * lo
    cols = _nonzero_cols(Mloc, d * d)
    for idx, v in enumerate(vec):
        if not v:                     # mpf truthiness == (v != 0), without converting 0 to an mpf
            continue
        hi, rest = divmod(idx, blk)
        ab, l = divmod(rest, lo)
        base = hi * blk + l
        for ab2, m in cols[ab]:
            out[base + ab2 * lo] += m * v
    return out


def op_on(Mloc, i, nsites, d):
    """Mloc acting on sites i, i+1 of (C^d)^(x)nsites."""
    return kron(kron(eye(d ** i), Mloc), eye(d ** (nsites - i - 2)))


@lru_cache(maxsize=None)
def JW(k):
    """Jones-Wenzl projector on V^(x)k (Wenzl recursion with e_i = q - T(sigma_i))."""
    if k == 1:
        return eye(2)
    Pk1 = kron(JW(k - 1), eye(2))
    ek = op_on(E2, k - 2, k, 2)
    c = mp.mpf([0, 1][0])
    qk1 = (q ** (k - 1) - q ** (1 - k)) / h       # [k-1]
    qk = (q ** k - q ** (-k)) / h                  # [k]
    return Pk1 - (qk1 / qk) * Pk1 * ek * Pk1


@lru_cache(maxsize=None)
def colour_data(k):
    """Basis of V_k = im P_k (columns B, left inverse Bi), restricted crossings and K."""
    P = JW(k)
    # V_k basis: P applied to the weight vectors with m ones, m = 0..k (one per weight)
    cols = []
    for m in range(k + 1):
        v = mp.matrix(2 ** k, 1)
        v[(1 << m) - 1, 0] = 1                      # |0..0 1..1>-type index with m ones in low bits
        cols.append(P * v)
    Bm = mp.matrix(2 ** k, k + 1)
    for j, v in enumerate(cols):
        for i in range(2 ** k):
            Bm[i, j] = v[i, 0]
    Bi = (Bm.T * Bm) ** -1 * Bm.T                   # left inverse
    # cabled crossing on V^(x)2k: sigma -> product over the k x k grid of crossings
    def cable(sign):
        R = RP if sign > 0 else RM
        T = eye(2 ** (2 * k))
        # strands 0..k-1 (cable A) cross over k..2k-1 (cable B): standard grid order
        for a in range(k):
            for b in range(k):
                pos = k - 1 - a + b
                T = T * op_on(R, pos, 2 * k, 2)
        return T
    BB = kron(Bm, Bm); BBi = kron(Bi, Bi)

    def cable_cols(sign):
        R = RP if sign > 0 else RM
        seq = [k - 1 - a + b for a in range(k) for b in range(k)]
        out = mp.matrix(BB.rows, BB.cols)
        for j in range(BB.cols):
            v = [BB[i, j] for i in range(BB.rows)]
            for pos in reversed(seq):                 # T = prod_seq op; T v applies the last factor first
                v = apply_local(R, pos, 2 * k, 2, v)
            for i in range(BB.rows):
                out[i, j] = v[i]
        return out
    Rk = {s_: BBi * cable_cols(s_) for s_ in (1, -1)}
    Kk = Bi * kron_pow(K1, k) * Bm
    return Rk, Kk


def kron_pow(A, k):
    out = A
    for _ in range(k - 1):
        out = kron(out, A)
    return out


def Wk(terms, n, k):
    """Sum_c c * tr(rho_k(word) K_k^(x)n) / (1 + q^-2)^(kn); terms = [(coeff, [(g, sign)])]."""
    Rk, Kk = colour_data(k)
    d = k + 1
    Kdiag = [Kk[i, i] for i in range(d)]
    assert all(abs(Kk[i, j]) < mp.mpf(10) ** -50 for i in range(d) for j in range(d) if i != j)
    N = d ** n
    Kn = []
    for idx in range(N):
        val = ONE; t = idx
        for _ in range(n):
            t, r = divmod(t, d); val *= Kdiag[r]
        Kn.append(val)
    tot = ZERO
    for c, w in terms:
        tr = ZERO
        for i0 in range(N):                       # tr(T K) = Sum_i K_ii <i|T|i>
            v = [ZERO] * N; v[i0] = ONE
            for g, sg in reversed(w):             # T = op(w_1) ... op(w_L): apply w_L first
                v = apply_local(Rk[sg], g, n, d, v)
            tr += Kn[i0] * v[i0]
        tot += c * tr
    return tot / (1 + q ** -2) ** (k * n)


def framing(k):
    w1 = Wk([(ONE, [])], 1, k)
    kp = Wk([(ONE, [(0, 1)])], 2, k) / w1
    km = Wk([(ONE, [(0, -1)])], 2, k) / w1
    return 1 / mp.sqrt(kp * km), mp.sqrt(km / kp)


def J(terms, n, k):
    a, b = framing(k)
    return mp.fsum(c * a ** n * b ** sum(sg for _, sg in w) * Wk([(ONE, w)], n, k) for c, w in terms)


def main():
    print(f"q0 = {e(q, 25)}  dps = {mp.mp.dps}")
    print(f"T(s)^2 - 1 - h T(s) = {mp.nstr(mp.mnorm(RP * RP - eye(4) - h * RP, 1), 3)};  "
          f"T(s) T(s^-1) - 1 = {mp.nstr(mp.mnorm(RP * RM - eye(4), 1), 3)}")
    # convention-D check against the Hecke engine
    worst = ZERO
    for w in ([(0, 1), (1, -1)] * 3, [(0, 1), (1, 1), (0, 1)], [(0, 1)] * 4 + [(1, 1)], [(1, -1), (0, 1), (2, 1), (1, -1)]):
        n = max(g for g, _ in w) + 2
        a = Wk([(ONE, w)], n, 1)
        b = X.tr_word([C.s(g, sg) for g, sg in w], n)
        worst = max(worst, abs(a - b))
    print(f"colour 1 engine vs Hecke Ocneanu tau (4 words): max dev {mp.nstr(worst, 3)}")
    for k in range(1, KMAX + 1):
        P = JW(k)
        a, b = framing(k)
        print(f"  k = {k}: |P^2 - P| = {mp.nstr(mp.mnorm(P * P - P, 1), 3)}  framing a/[2]^k = {e(a / br2 ** k, 12)}  "
              f"b = q^{e(mp.log(b) / mp.log(q), 12)}  J(unknot) - [k+1] = "
              f"{mp.nstr(J([(ONE, [])], 1, k) - (q ** (k + 1) - q ** (-k - 1)) / h, 3)}")
    # colour 2 engine vs cabled Hecke (C)
    for nm, Z, N in (("p", 1, 0), ("n", 0, 1)):
        T = C.lift(M.atom_braid_word_3A(Z, N, q=q))
        a2, b2 = C.framing("(2)")[:2]
        print(f"  {nm}: colour 2 engine {e(J(T, 3, 2), 20)} vs cabled Hecke {e(C.framed(T, 3, '(2)', a2, b2), 20)}")

    print("\n== colour tower: J_k (framed), ratio J_k/J_(k-1) (J_0 = 1), unknot ratio [k+1]/[k] ==")
    for nm, Z, N in (("p", 1, 0), ("n", 0, 1)):
        T = C.lift(M.atom_braid_word_3A(Z, N, q=q))
        Js = [ONE] + [J(T, 3, k) for k in range(1, KMAX + 1)]
        # invariance spot checks at the top colour: conjugation by s1, S+ and S- (n = 4)
        k = 2
        Tc = [(c, [(1, 1)] + w + [(1, -1)]) for c, w in T]
        Tp = [(c, w + [(2, 1)]) for c, w in T]
        Tm = [(c, w + [(2, -1)]) for c, w in T]
        print(f"  {nm}: k = 2 checks  conj {mp.nstr(abs(J(Tc, 3, k) - Js[k]), 3)}  S+ {mp.nstr(abs(J(Tp, 4, k) - Js[k]), 3)}"
              f"  S- {mp.nstr(abs(J(Tm, 4, k) - Js[k]), 3)}")
        S = ZERO
        for k in range(1, KMAX + 1):
            r = Js[k] / Js[k - 1]
            un = ((q ** (k + 1) - q ** (-k - 1)) / (q ** k - q ** (-k))) if k > 1 else br2
            S += M.tower_term_li2q(abs(r))
            print(f"    k = {k}: J_k = {e(Js[k], 18):>24}  ratio = {e(r, 14):>18}  unknot ratio = {e(un, 12)}  "
                  f"f(|ratio|) = {e(M.tower_term_li2q(abs(r)), 12)}  partial Sum = {e(S, 14)}")


if __name__ == "__main__":
    main()


def connected_sum_test():
    """Cut lemma for the colour tower: a (strands 0..1) . bond (1-2) . b (strands 2..3):
    J_k(a l b) = J_k(a) J_k(b) / [k+1] for every bond letter l (sigma, sigma^-1, sign average)."""
    print("\n== connected-sum lemma: J_k(a . l . b) vs J_k(a) J_k(b)/[k+1] ==")
    a = [(ONE, [(0, 1), (0, 1), (0, 1)])]                    # trefoil-type 2-braid
    b = [(ONE, [(0, -1), (0, 1), (0, -1), (0, -1)])]          # another 2-braid (shifted below)
    pn = M.atom_braid_word_3A(1, 1, q=q, include_inter=True)
    cpn, dpn, _ = [L for L in pn if L[2] == 2][0]
    bonds = {"s": [(ONE, [(1, 1)])], "s^-1": [(ONE, [(1, -1)])],
             "pn sign average": C.lift([(cpn, dpn, 1)])}
    for k in (1, 2, 3):
        qk1 = (q ** (k + 1) - q ** (-k - 1)) / h
        Ja = J(a, 2, k); Jb = J(b, 2, k)
        bsh = [(c, [(g + 2, sg) for g, sg in w]) for c, w in b]
        for bn, l in bonds.items():
            full = [(ca * cl * cb, wa + wl + wb) for ca, wa in a for cl, wl in l for cb, wb in bsh]
            Jf = J(full, 4, k)
            print(f"  k = {k} bond {bn:<16} J(full) = {e(Jf, 16):>22}  J(a)J(b)/[k+1] = {e(Ja * Jb / qk1, 16):>22}"
                  f"  dev {mp.nstr(abs(Jf - Ja * Jb / qk1), 3)}")
    # deuteron at colour 1 against the Hecke engine (direct H_6)
    w2 = M.atom_braid_word_3A(1, 1, q=q, include_inter=True)
    T2 = C.lift(w2)
    a1, b1 = framing(1)
    J2H = mp.fsum(c * a1 ** 6 * b1 ** sum(sg for _, sg in w) * X.tr_word([C.s(g, sg) for g, sg in w], 6) for c, w in T2)
    Jp = J(C.lift(M.atom_braid_word_3A(1, 0, q=q)), 3, 1); Jn = J(C.lift(M.atom_braid_word_3A(0, 1, q=q)), 3, 1)
    print(f"  2H colour 1 (direct H_6, {len(T2)} braid terms): {e(J2H, 18)}   J(p)J(n)/[2] = {e(Jp * Jn / br2, 18)}"
          f"  dev {mp.nstr(abs(J2H - Jp * Jn / br2), 3)}")


if __name__ == "__main__":
    connected_sum_test()


def nuclei_table(K=4):
    """Nuclei from the exact connected-sum lemma: J_k(atom) = J_k(p)^Z J_k(n)^N / [k+1]^(A-1)
    (single-crossing bonds of any sign), J_k(free) = J_k(p)^Z J_k(n)^N (split union).
    Colour-tower partial sums S_K = Sum_{k<=K} f(J_k/J_(k-1)), J_0 = 1."""
    print(f"\n== nuclei: colour-tower partial sums per nucleon, K = 1..{K} (f = -Li2q(-.)) ==")
    Jp = [ONE] + [J(C.lift(M.atom_braid_word_3A(1, 0, q=q)), 3, k) for k in range(1, K + 1)]
    Jn = [ONE] + [J(C.lift(M.atom_braid_word_3A(0, 1, q=q)), 3, k) for k in range(1, K + 1)]
    br = [ONE] + [(q ** (k + 1) - q ** (-k - 1)) / h for k in range(1, K + 1)]
    f = M.tower_term_li2q
    print(f"  {'nuc':>4} {'tag':>4} | " + " ".join(f"{'S_' + str(k) + '/A':>14}" for k in range(1, K + 1)))
    for nm, Z, N in (("p", 1, 0), ("n", 0, 1), ("2H", 1, 1), ("4He", 2, 2), ("12C", 6, 6)):
        A = Z + N
        res = {}
        for tag in ("atom", "free"):
            Jk = [Jp[k] ** Z * Jn[k] ** N / (br[k] ** (A - 1) if tag == "atom" else 1) for k in range(K + 1)]
            S = []; tot = ZERO
            for k in range(1, K + 1):
                tot += f(Jk[k] / Jk[k - 1]); S.append(tot)
            res[tag] = S
            print(f"  {nm:>4} {tag:>4} | " + " ".join(f"{e(v / A, 10):>14}" for v in S))
        if A > 1:
            print(f"  {nm:>4} (free-atom)/A | " + " ".join(f"{e((b - a) / A, 10):>14}" for a, b in zip(res['atom'], res['free'])))


if __name__ == "__main__":
    nuclei_table(int(sys.argv[2]) if len(sys.argv) > 2 else 4)
