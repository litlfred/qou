"""Front F3b (epic qou-mtwr, PR #10489): the slot sum Sum_k f(R_k) and its duals.

Owner rulings 2026-11-30 (docs/coordination/owner-rulings.md): "Use Sum f(R_k) --> we do
some avergaigng already... is there a dual for the functional side?" and "try duals".

Pre-registered (posted to the owner before computing, nothing tuned):
  f(x) = -Li_2^q(-x) (mass_at_3A_proper.tower_term_li2q), q = q0 proton pin, convention D
  z = q^3/(q^2+1), mpmath at COMPUTE_DPS. Dagger T_w -> T_{w^-1}, real coefficients (as F3).
  R_k = tau(E_k(x)^+ E_k(x)) / tau(E_{k-1}(x)^+ E_{k-1}(x)), E_0 = E_1 = tau(x)1.
  Binding diagnostic (Spearman only, never selection): (S_free - S_atom)/A, the sign
  convention of exact_atom_trace's Li2q column. Reference column C: S = Sum_i f(|V_i|).

ITEM 0  Piece factorisation of the R-list (needed: 2H lives in H_6, 12C in H_36).
        If x = a b, a on strands [0..m], b on strands [m..n-1] (one shared strand, or
        none), Ocneanu multiplicativity tau(a b) = tau(a) tau(b) gives E_{H_k}(b) =
        tau(b) 1 for k <= m+1, hence R_k(x) = R_k(a) for k <= m+1 and
        R_k(x) = R'_{k-m}(b) (b's own tower) for k >= m+2. So every strand carries the
        ratio of the one piece in which it is not the lowest strand, else R = 1.
        Checked against the direct H_6 computation for 2H (atom and free).
ITEM 1  Candidate A per nucleon, identity-slot behaviour, Spearman; C as reference.
ITEM 2  The averaging already inside R_k.
ITEM 3  Duals: (b) x <-> 1/x, (a) Jones projection e = q - sigma, (c) Legendre,
        (d) q <-> 1/q and the modular (Faddeev-type) shadow.

Run from the repository root:
    python3 computations/probes/mtower/f3b_slot_sum_variants_probe.py
"""
import sys
from itertools import permutations
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f3_presentation_invariance_probe as F  # noqa: E402  (sets COMPUTE_DPS; H_n algebra)

mp, X, M = F.mp, F.X, F.M
q, h, z = X.q, X.h, X.z
f = M.tower_term_li2q
br2 = q + 1 / q                                     # [2]
br3 = q * q + 1 + 1 / (q * q)                       # [3]
eps_ = mp.log(q)                                    # q = e^eps
P_MINUS = (-1 / br2, q / br2)                       # P_- = (q - sigma)/[2] as c sigma + d
E_GLUE = (-1, q)                                    # e = q - sigma


def e(v, d=22):
    return mp.nstr(v, d)


def letter(cd, g):
    return (cd[0], cd[1], g)


def elem(word, n):
    return X.word_elem(word, n)


def scal(x, s):
    return {w: s * c for w, c in x.items()}


def lift(x, n):
    """Embed an element of H_m into H_n (strands >= m fixed)."""
    m = len(next(iter(x)))
    tail = tuple(range(m, n))
    return {w + tail: c for w, c in x.items()}


# ------------------------------------------------------------ R lists -----------------------

def R_direct(x, n, word=None):
    """Telescoping ratios on the full H_n (F3's E), with tau(x^+x) from the word if given."""
    N = [abs(X.tau(x)) ** 2]
    for k in range(1, n + 1):
        if k == n and word is not None:
            N.append(X.tr_word(X.dag(word) + word, n))
        else:
            N.append(F.norm2(F.E(x, k, n)))
    return [N[k] / N[k - 1] for k in range(1, n + 1)]


def R_factored(word, n):
    R = [mp.mpf(1)] * n
    owner = [None] * n
    for p in X.pieces(word):
        s, m = X.shift(p)
        nl = X.strands(s)
        Rl = R_direct(elem(s, nl), nl, s)
        assert abs(Rl[0] - 1) < mp.mpf(10) ** -60
        for k in range(2, nl + 1):           # local strand k-1 -> global strand m+k-1
            gs = m + k - 1
            assert owner[gs] is None, "two pieces claim one strand"
            owner[gs] = m
            R[gs] = Rl[k - 1]
    return R


def S_code(word, n):
    """Reference column C: Sum over all n-1 generators of f(|V_i|), empty slot V = 1."""
    by = {}
    for c, d, g in word:
        by.setdefault(g, []).append((c, d, 0))
    V = [X.tr_word(by[g], 2) if g in by else mp.mpf(1) for g in range(n - 1)]
    return mp.fsum(f(abs(v)) for v in V)


def SA(R):
    return mp.fsum(f(r) for r in R)


# ------------------------------------------------------------ duals helpers -----------------

def theta(x):
    """theta(x) = Sum_n q^{-n^2} x^n (Jacobi triple product partner of f)."""
    tot = mp.mpf(1); n = 1
    while True:
        t = q ** (-n * n) * (x ** n + x ** (-n))
        tot += t
        if abs(t) < mp.mpf(10) ** (-mp.mp.dps - 5):
            return tot
        n += 1


def qpoch(a, p):
    """(a; p)_infinity for 0 < p < 1."""
    tot = mp.mpf(1); k = 0
    while True:
        t = a * p ** k
        tot *= (1 - t)
        if abs(t) < mp.mpf(10) ** (-mp.mp.dps - 5):
            return tot
        k += 1


def inv_sum_theta(x):
    """f(x) + f(1/x) = h ln theta(x) - h ln (q^-2; q^-2)_inf."""
    return h * mp.log(theta(x)) - h * mp.log(qpoch(q ** -2, q ** -2))


def inv_sum_modular(x, ep=None, hh=None):
    """Same, after Poisson + eta(i t) = t^{-1/2} eta(i/t), eps = ln q, u = ln x:
    h [u^2/(4 eps) + pi^2/(12 eps) - eps/12 + ln(1 + 2 Sum_k qt^{k^2} cos(pi k u/eps))
       - ln(pt; pt)_inf],  qt = e^{-pi^2/eps}, pt = qt^2."""
    ep = eps_ if ep is None else ep
    hh = h if hh is None else hh
    u = mp.log(x)
    qt = mp.exp(-mp.pi ** 2 / ep)
    s = mp.mpf(0); k = 1
    while True:
        t = 2 * qt ** (k * k) * mp.cos(mp.pi * k * u / ep)
        s += t
        if abs(t) < mp.mpf(10) ** (-mp.mp.dps - 5) or qt ** (k * k) == 0:
            break
        k += 1
    return hh * (u * u / (4 * ep) + mp.pi ** 2 / (12 * ep) - ep / 12 + mp.log(1 + s)
                 - mp.log(qpoch(qt ** 2, qt ** 2)))


def f_at(x, qq):
    """f at a general q > 1 via the product h ln prod_m (1 + x q^{-1-2m})."""
    hh = qq - 1 / qq
    return hh * mp.log(qpoch(-x / qq, qq ** -2))


def li2q_series(x, qq):
    """Li_2^q(x) = Sum x^n/(n [n]_q), symmetric [n]_q; manifestly q <-> 1/q invariant."""
    tot = mp.mpf(0); n = 1
    while True:
        qn = (qq ** n - qq ** -n) / (qq - 1 / qq)
        t = x ** n / (n * qn)
        tot += t
        if abs(t) < mp.mpf(10) ** (-mp.mp.dps - 5):
            return tot
        n += 1


# ------------------------------------------------------------ main --------------------------

NUC = [("p", 1, 0), ("n", 0, 1)] + [(nm, Z, N) for nm, Z, N in X.NUCLEI]


def main():
    print(f"q = {e(q, 25)}  h = {e(h, 25)}  z = {e(z, 25)}  dps = {mp.mp.dps}")
    print(f"f(1) = -Li2q(-1) = {e(f(mp.mpf(1)), 30)}")

    # ---------------------------------------------------------------- ITEM 0
    print("\n== ITEM 0: piece factorisation of the R-list vs direct H_6 (2H) ==")
    for inter in (True, False):
        w = M.atom_braid_word_3A(1, 1, q=q, include_inter=inter)
        Rd = R_direct(elem(w, 6), 6, w)
        Rf = R_factored(w, 6)
        print(f"  2H {'atom' if inter else 'free'}: max|R_direct - R_factored| = "
              f"{mp.nstr(max(abs(a - b) for a, b in zip(Rd, Rf)), 3)}")
        print(f"     R = {[mp.nstr(r, 15) for r in Rd]}")
    # p embedded in H_4 directly: the identity slot
    wp = M.atom_braid_word_3A(1, 0, q=q)
    Rp4 = R_direct(elem(wp, 4), 4, wp)
    print(f"  p (x) 1 in H_4, direct: R = {[mp.nstr(r, 15) for r in Rp4]}  (R_4 = 1 exactly: "
          f"{abs(Rp4[3] - 1) < mp.mpf(10) ** -60})")

    # Gram positivity of the trace form on H_3 and H_4 (contraction => R_k >= 1)
    for n in (3, 4):
        basis = list(permutations(range(n)))
        G = mp.matrix(len(basis))
        for i, u in enumerate(basis):
            for j, v in enumerate(basis):
                G[i, j] = X.tau(F.mul(F.dag({u: mp.mpf(1)}), {v: mp.mpf(1)}))
        ev = sorted(mp.eigsy(G)[0])
        nz = [v for v in ev if abs(v) > mp.mpf(10) ** -50]
        print(f"  Gram tau(T_u^+ T_v) on H_{n}: min eig = {mp.nstr(ev[0], 6)}, "
              f"max eig = {mp.nstr(ev[-1], 6)}, rank {len(nz)}/{len(ev)}")

    # ---------------------------------------------------------------- ITEM 1
    print("\n== ITEM 1: candidate A = Sum_k f(R_k) per nucleon; C = Sum_i f(|V_i|) reference ==")
    print("  nucleus |  A_atom/A               A_free/A              (A_free-A_atom)/A  |"
          "  C_atom/A      (C_free-C_atom)/A  | B/A ref  min R")
    rows = {}
    for nm, Z, N in NUC:
        A = Z + N; n = 3 * A
        r = {}
        for tag, inter in (("atom", True), ("free", False)):
            w = M.atom_braid_word_3A(Z, N, q=q, include_inter=inter)
            R = R_factored(w, n)
            r[tag] = dict(R=R, A=SA(R), C=S_code(w, n), ntriv=sum(1 for v in R if v == 1))
        rows[nm] = r
        dA = (r["free"]["A"] - r["atom"]["A"]) / A
        dC = (r["free"]["C"] - r["atom"]["C"]) / A
        mn = min(min(r["atom"]["R"]), min(r["free"]["R"]))
        print(f"  {nm:>5} | {e(r['atom']['A'] / A, 18):>22} {e(r['free']['A'] / A, 18):>22} "
              f"{e(dA, 12):>16} | {e(r['atom']['C'] / A, 10):>12} {e(dC, 10):>14} | "
              f"{X.BA_REF.get(nm, '-'):>6}  {mp.nstr(mn, 8)}")
    print("  trivial strands (R = 1) per nucleus, atom/free:",
          {k: (v['atom']['ntriv'], v['free']['ntriv']) for k, v in rows.items()})
    names = [nm for nm, _, _ in X.NUCLEI]
    candA = {k: (rows[k]["free"]["A"] - rows[k]["atom"]["A"]) / (dict((a, Z + N) for a, Z, N in NUC)[k]) for k in names}
    candC = {k: (rows[k]["free"]["C"] - rows[k]["atom"]["C"]) / (dict((a, Z + N) for a, Z, N in NUC)[k]) for k in names}
    rawA = {k: rows[k]["atom"]["A"] / dict((a, Z + N) for a, Z, N in NUC)[k] for k in names}
    print(f"  Spearman vs B/A (11 nuclei, diagnostic only): (A_free-A_atom)/A {X.spearman(candA, X.BA_REF):+.3f}"
          f"   (C_free-C_atom)/A {X.spearman(candC, X.BA_REF):+.3f}   A_atom/A {X.spearman(rawA, X.BA_REF):+.3f}")
    print(f"  identity slot: x -> x (x) 1 appends R = 1, so A shifts by f(1) = {e(f(mp.mpf(1)), 20)} "
          f"(C shifts by the same f(1): an empty slot has V = 1). Both cancel in atom - free (same 3A).")
    # atom-free difference per strand: which strands move
    for nm in ("2H", "4He"):
        Ra, Rf_ = rows[nm]["atom"]["R"], rows[nm]["free"]["R"]
        moved = [(i, mp.nstr(a, 10), mp.nstr(b, 10)) for i, (a, b) in enumerate(zip(Ra, Rf_)) if abs(a - b) > mp.mpf(10) ** -60]
        print(f"  {nm}: strands whose R differs atom vs free (strand, R_atom, R_free): {moved}")
    # A_atom - A_free is a pure sum over interface (bond) pieces: Sum_b [f(R_b) - f(1)]
    bondvals = {}
    worst = mp.mpf(0)
    for nm, Z, N in NUC[2:]:
        Ra, Rf_ = rows[nm]["atom"]["R"], rows[nm]["free"]["R"]
        tot = mp.mpf(0)
        for a, b in zip(Ra, Rf_):
            if abs(a - b) > mp.mpf(10) ** -60:
                assert abs(b - 1) < mp.mpf(10) ** -60
                tot += f(a) - f(mp.mpf(1))
                bondvals.setdefault(mp.nstr(a, 12), f(a) - f(mp.mpf(1)))
        worst = max(worst, abs(tot - (rows[nm]["atom"]["A"] - rows[nm]["free"]["A"])))
    print(f"  A_atom - A_free = Sum_bonds [f(R_b) - f(1)] for all 11 nuclei: max dev {mp.nstr(worst, 3)};"
          f" distinct bond values R_b -> f(R_b) - f(1): "
          + ", ".join(f"{k} -> {mp.nstr(v, 10)}" for k, v in sorted(bondvals.items())))

    # ---------------------------------------------------------------- ITEM 2
    print("\n== ITEM 2: the averaging already inside R_k ==")
    tP = (q - z) / br2
    print(f"  tau(P_-) = (q - z)/[2] = {e(tP)}  ;  1/[2]^2 = {e(1 / br2 ** 2)}  diff {mp.nstr(tP - 1 / br2 ** 2, 3)}")
    print(f"  tau(P_+) = 1 - tau(P_-) = {e(1 - tP)} ;  [3]/[2]^2 = {e(br3 / br2 ** 2)}")
    print(f"  z = q tau(P_+) - q^-1 tau(P_-) = {e(q * br3 / br2 ** 2 - 1 / (q * br2 ** 2))}  vs z {e(z)}")
    # E_{H_k}(x g(T_k)) = x tau(g(T_k)) for x in H_k, g = sigma, sigma^2, sigma^-1, P_-, on H_3, H_4
    worst = mp.mpf(0)
    for n in (3, 4):
        k = n - 1
        xs = [elem([letter((1, 0), g) for g in gw], n) for gw in ([0], [0, 1, 0] if k > 2 else [0, 0], [])]
        for gw in ([(1, 0)], [(1, 0), (1, 0)], [(1, -h)], [P_MINUS]):
            gel = elem([letter(cd, k - 1) for cd in gw], n)
            tg = X.tau(gel)
            for xv in xs:
                if not xv:
                    continue
                lhs = F.E(F.mul(xv, gel), k, n)
                worst = max(worst, F.diff(lhs, scal(xv, tg)))
    print(f"  E_{{H_k}}(x g(T_k)) = tau(g(T_k)) x  (x in H_k; g = s, s^2, s^-1, P_-; H_3, H_4): max dev {mp.nstr(worst, 3)}")

    # ---------------------------------------------------------------- ITEM 3b
    print("\n== ITEM 3(b): x <-> 1/x via the Jacobi triple product ==")
    print("  identity: f(x) + f(1/x) = h ln theta(x) - h ln(q^-2;q^-2)_inf, theta(x) = Sum_n q^{-n^2} x^n")
    worst_t = worst_m = mp.mpf(0)
    for xv in [mp.mpf(1), mp.mpf('0.3'), mp.mpf('1.7'), mp.mpf(5), mp.mpf(40)]:
        lhs = f(xv) + f(1 / xv)
        worst_t = max(worst_t, abs(lhs - inv_sum_theta(xv)))
        worst_m = max(worst_m, abs(lhs - inv_sum_modular(xv)))
    print(f"  max|lhs - theta form| = {mp.nstr(worst_t, 3)}   max|lhs - modular form| = {mp.nstr(worst_m, 3)}"
          f"   (x in 1, .3, 1.7, 5, 40)")
    qt = mp.exp(-mp.pi ** 2 / eps_)
    print(f"  dual nome qt = exp(-pi^2/ln q) = {mp.nstr(qt, 6)}: f(x)+f(1/x) = (h/(4 ln q)) ln^2 x + C0 + O(qt),")
    C0 = h * (mp.pi ** 2 / (12 * eps_) - eps_ / 12 - mp.log(qpoch(qt ** 2, qt ** 2)))
    print(f"     h/(4 ln q) = {e(h / (4 * eps_))}  C0 = 2 f(1) = {e(C0)} (check 2f(1): {e(2 * f(mp.mpf(1)))})")
    print("  q -> 1 limit (u = ln 3): LHS(q) vs pi^2/6 + u^2/2 =", e(mp.pi ** 2 / 6 + mp.log(3) ** 2 / 2, 15))
    for j in (2, 3):                      # product route (cost ~ dps/ln q terms)
        qq = 1 + mp.mpf(10) ** -j
        val = f_at(mp.mpf(3), qq) + f_at(mp.mpf(1) / 3, qq)
        print(f"     q = 1 + 1e-{j} (product): {e(val, 15)}")
    for j in (6, 12):                     # modular route, exact identity checked above
        qq = 1 + mp.mpf(10) ** -j
        val = inv_sum_modular(mp.mpf(3), mp.log(qq), qq - 1 / qq)
        print(f"     q = 1 + 1e-{j} (modular): {e(val, 15)}")
    print("  Sum over strands, R and 1/R (1/R in (0,1]: inside the series disc, pole-free):")
    print("  nucleus  tag  |  Sum f(R)               Sum f(1/R)             sum (= Sum[(h/4lnq)ln^2R + C0])  odd: Sum f(R)-f(1/R)")
    for nm in ("p", "n", "2H", "4He"):
        for tag in ("atom", "free"):
            if nm in ("p", "n") and tag == "free":
                continue
            R = rows[nm][tag]["R"]
            a = SA(R); b = mp.fsum(f(1 / r) for r in R)
            closed = mp.fsum(h / (4 * eps_) * mp.log(r) ** 2 + C0 for r in R)
            print(f"  {nm:>5}  {tag}  | {e(a, 20)}  {e(b, 20)}  {e(a + b, 20)} (closed {mp.nstr(a + b - closed, 3)})"
                  f"  {e(a - b, 16)}")

    # ---------------------------------------------------------------- ITEM 3a
    print("\n== ITEM 3(a): Jones projection. Is e = q - sigma (e^2 = [2]e) the projection for E? ==")
    eg = elem([letter(E_GLUE, 0)], 2)
    print(f"  e^2 - [2]e on H_2: {mp.nstr(F.diff(F.mul(eg, eg), scal(eg, br2)), 3)};  "
          f"e = [2] P_-;  tau(e) = {e(X.tau(eg))} = [2]tau(P_-) = 1/[2] = {e(1 / br2)}")
    for k in (2, 3):
        n = k + 1
        P = elem([letter(P_MINUS, k - 1)], n)
        basis_n = list(permutations(range(n)))
        worst_rad = mp.mpf(0); worst_hecke = mp.mpf(0)
        for w in permutations(range(k)):
            x = lift({w: mp.mpf(1)}, n)
            D = F.add(F.mul(F.mul(P, x), P), F.mul(F.E(x, k - 1, n), P), -1)
            worst_hecke = max(worst_hecke, max([abs(c) for c in D.values()] + [mp.mpf(0)]))
            for v in basis_n:
                worst_rad = max(worst_rad, abs(X.tau(F.mul(D, {v: mp.mpf(1)}))))
        print(f"  k={k}: D = P x P - E_{{H_{k - 1}}}(x) P over x = T_w, w in S_{k}: "
              f"max|coeff D| = {mp.nstr(worst_hecke, 6)} (Hecke),  max|tau(D T_v)| = {mp.nstr(worst_rad, 3)} (TL quotient)")
    print("  consequence (exact for traces): R_k = tau(y^+ y) / tau(e y^+ e y), y = E_k(x), e = q - sigma_{k-1}")
    for nm in ("p", "n"):
        w = M.atom_braid_word_3A(*dict((a, (Z, N)) for a, Z, N in NUC)[nm], q=q)
        x = lift(elem(w, 3), 4)              # the projection for H_{k-1} c H_k lives in H_{k+1}
        out = []
        for k in (2, 3):
            y = F.E(x, k, 4)
            eE = elem([letter(E_GLUE, k - 1)], 4)
            glued = X.tau(F.mul(F.mul(F.mul(eE, F.dag(y)), eE), y))
            out.append(F.norm2(y) / glued)
        R = rows[nm]["atom"]["R"]
        print(f"  {nm}: R_2, R_3 via e-gluing = {[mp.nstr(v, 15) for v in out]}  max|dev| from R = "
              f"{mp.nstr(max(abs(out[0] - R[1]), abs(out[1] - R[2])), 3)}")

    # ---------------------------------------------------------------- ITEM 3c
    print("\n== ITEM 3(c): Legendre dual of F(u) = f(e^u) ==")
    print("  F'(u) = h Sum_m 1/(1 + e^-u q^{1+2m}) (a Fermi sum over shifted levels): no closed-form inverse at q != 1.")
    s0 = mp.mpf('0.8')
    xs = mp.exp(s0) - 1
    Fstar = s0 * mp.log(xs) + mp.polylog(2, 1 - mp.exp(s0))
    ub = mp.log(xs)  # exact inverse (qou-sdx8): log(1 + e^u) = s  <=>  u = log(e^s - 1)
    Fnum = s0 * ub - (-mp.polylog(2, -mp.exp(ub)))
    print(f"  q = 1 only: F*(s) = s ln(e^s - 1) + Li2(1 - e^s); at s = 0.8: closed {e(Fstar, 18)} vs sup {e(Fnum, 18)}")

    # ---------------------------------------------------------------- ITEM 3d
    print("\n== ITEM 3(d): q <-> 1/q ==")
    xv = mp.mpf('0.6')
    print(f"  Li2^q series at x = -0.6: q {e(li2q_series(-xv, q))}  1/q {e(li2q_series(-xv, 1 / q))}"
          f"  (identical: [n]_q is bar-symmetric; f is self-dual)")
    print(f"  product form at q: {e(-f_at(xv, q))}; at 1/q the product prod(1 + x q^{{1+2m}}) diverges (one-sided).")
    zbar = q ** -3 / (q ** -2 + 1)
    print(f"  but z(1/q) = {e(zbar)} != z(q) = {e(z)}: the R side is not bar-invariant; a bar dual of R_k needs a"
          f" mirror convention for the averaged letters (sigma - h/2 -> ?), which the corpus leaves open.")
    print(f"  modular shadow at real q (3b): eps = ln q <-> pi^2/eps, dual nome {mp.nstr(qt, 4)}; Faddeev b <-> 1/b needs |q| = 1.")


if __name__ == "__main__":
    main()
