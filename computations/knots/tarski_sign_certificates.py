#!/usr/bin/env python3
"""Generate Lean sign certificates for the figure-eight Kashaev value at level N.

Bean qou-rc4t (Tarski route for finite-N comparisons), epic qou-dk7p.

For each N this script, in exact rational arithmetic (sympy ``Rational``; no
float enters any decision):

1. computes Psi_N, the minimal polynomial of c = zeta_N + zeta_N^{-1};
2. reduces the Kashaev sum <4_1>_N = sum_{k<N} prod_{j<=k} (2 - C_j(c)) modulo
   Psi_N, keeping the quotient for a ``linear_combination`` proof;
3. picks the embedding zeta_N = e^{2 pi i/N}, i.e. the largest real root of
   Psi_N. sympy isolates the real roots exactly (``Poly.real_roots`` returns
   ``CRootOf`` objects whose comparisons with rationals are decided by
   rational interval refinement);
4. follows c through Conway's sign-expansion recipe (``GonshorState.step`` in
   ``QOU/Observations/SignSequence.lean``). The embedding depth d is the first
   window holding no other root of Psi_N; that window is the embedding
   hypothesis of the Lean theorem;
5. after depth d, each further sign is one exclusion certificate: Psi_N has
   constant sign on the half-window that does not contain c, proved by a
   Bernstein (bounded) or Taylor-shift (half-line) form with nonnegative
   coefficients, degree-elevated until they are;
6. stops at the first depth k at which floor(<4_1>_N) = n is certified:
   Bernstein forms of f - n and n + 1 - f on the window are positive.

It writes ``QOU/Core/TarskiSignKashaevGen.lean`` (sorry-free, over any
strictly ordered commutative ring: every dyadic window end p/2^j is stated as
``p < 2^j * c``, so no division occurs; bean qou-tsd2) and prints a table of
N, deg Psi_N, d, k, n. The table is also written as a witness JSON next to
this script.

Usage:  python3 -u computations/knots/tarski_sign_certificates.py [N ...]
"""
from __future__ import annotations

import json
import sys
import time
from pathlib import Path

import sympy as sp

x = sp.symbols("x")
R = sp.Rational

REPO = Path(__file__).resolve().parents[2]
LEAN_OUT = REPO / "folio/quantum-observable-universe/lean/QOU/Core/TarskiSignKashaevGen.lean"
WITNESS = Path(__file__).with_suffix(".witness.json")

MAX_ELEVATION = 60


# --------------------------------------------------------------------------
# exact algebra
# --------------------------------------------------------------------------

def psi(N: int) -> sp.Poly:
    """Minimal polynomial of zeta_N + zeta_N^{-1}, from the cyclotomic Phi_N.

    Phi_N(z) = z^{phi/2} Psi_N(z + 1/z) for N >= 3; Psi_1 = x - 2, Psi_2 = x + 2.
    """
    if N == 1:
        return sp.Poly(x - 2, x)
    if N == 2:
        return sp.Poly(x + 2, x)
    z = sp.symbols("z")
    phi = sp.Poly(sp.cyclotomic_poly(N, z), z)
    m = phi.degree() // 2
    # Solve for Psi by matching: build Psi coefficient by coefficient.
    target = sp.expand(phi.as_expr() / z**m)
    p = 0
    rem = target
    for k in range(m, -1, -1):
        # leading coefficient of z^k in rem
        coeff = sp.Poly(sp.expand(rem * z**m), z).coeff_monomial(z**(m + k))
        p += coeff * x**k
        rem = sp.expand(rem - coeff * sp.expand((z + 1 / z) ** k))
    assert sp.simplify(rem) == 0, (N, rem)
    return sp.Poly(p, x)


def dickson(N: int) -> list:
    C = [sp.Integer(2), x]
    for _ in range(2, N + 1):
        C.append(sp.expand(x * C[-1] - C[-2]))
    return C


def kashaev_poly(N: int) -> sp.Expr:
    C = dickson(N)
    tot = sp.Integer(0)
    prod = sp.Integer(1)
    for k in range(N):
        if k > 0:
            prod = sp.expand(prod * (2 - C[k]))
        tot += prod
    return sp.expand(tot)


# --------------------------------------------------------------------------
# certificates
# --------------------------------------------------------------------------

def bernstein_coeffs(f: sp.Expr, a, b, n: int):
    """Coefficients c_i with f = sum c_i (x-a)^i (b-x)^(n-i), exact.

    With x = a + (b - a) u and f = sum g_j u^j, the Bernstein coefficients are
    beta_i = sum_{j<=i} C(i,j)/C(n,j) g_j, and c_i = beta_i C(n,i)/(b-a)^n.
    """
    a, b = sp.Rational(a), sp.Rational(b)
    u = sp.symbols("u")
    g = sp.Poly(sp.expand(f.subs(x, a + (b - a) * u)), u).all_coeffs()[::-1]
    g = [sp.Rational(c) for c in g] + [sp.Integer(0)] * (n + 1 - len(g))
    out = []
    for i in range(n + 1):
        beta = sum(sp.binomial(i, j) / sp.binomial(n, j) * g[j] for j in range(i + 1))
        out.append(sp.Rational(beta * sp.binomial(n, i) / (b - a) ** n))
    return out


def bernstein_cert(f: sp.Expr, a, b):
    """Least elevation degree with a valid certificate for f > 0 on [a, b]."""
    d0 = max(sp.Poly(f, x).degree(), 1)
    for n in range(d0, d0 + MAX_ELEVATION):
        cs = bernstein_coeffs(f, a, b, n)
        if all(c >= 0 for c in cs) and cs[0] > 0 and cs[-1] > 0:
            return n, cs
    return None


def taylor_cert(f: sp.Expr, m, up: bool):
    """f = sum c_i (x - m)^i (up) or sum c_i (m - x)^i (down), all c_i >= 0."""
    t = sp.symbols("t")
    g = sp.expand(f.subs(x, m + t if up else m - t))
    cs = sp.Poly(g, t).all_coeffs()[::-1]
    if all(c >= 0 for c in cs) and cs[0] > 0:
        return len(cs) - 1, cs
    return None


# --------------------------------------------------------------------------
# Gonshor walk (mirrors GonshorState.step)
# --------------------------------------------------------------------------

class State:
    def __init__(self, value, lo, hi, hasLo, hasHi):
        self.value, self.lo, self.hi, self.hasLo, self.hasHi = value, lo, hi, hasLo, hasHi

    def step(self, plus: bool) -> "State":
        v = self.value
        if plus:
            if self.hasHi:
                return State((v + self.hi) / 2, v, self.hi, True, True)
            return State(v + 1, v, R(0), True, False)
        if self.hasLo:
            return State((self.lo + v) / 2, self.lo, v, True, True)
        return State(v - 1, R(0), v, False, True)


def in_window(st: State, r) -> bool:
    return (not st.hasLo or st.lo < r) and (not st.hasHi or r <= st.hi)


# --------------------------------------------------------------------------
# Lean emission
# --------------------------------------------------------------------------

def lean_poly(f: sp.Expr, var: str = "x") -> str:
    p = sp.Poly(f, x)
    terms = []
    for (k,), c in sorted(p.terms(), key=lambda t: -t[0][0]):
        c = sp.Rational(c)
        mag = abs(c)
        mono = "" if k == 0 else (var if k == 1 else f"{var} ^ {k}")
        if mag == 1 and k > 0:
            body = mono
        else:
            cs = str(mag.p) if mag.q == 1 else f"({mag.p} / {mag.q})"
            body = cs if k == 0 else f"{cs} * {mono}"
        terms.append(("-" if c < 0 else "+", body))
    out = ("-" if terms[0][0] == "-" else "") + terms[0][1]
    for s, b in terms[1:]:
        out += f" {s} {b}"
    return out


def lean_list(cs) -> str:
    items = []
    for c in cs:
        c = sp.Rational(c)
        items.append(str(c.p) if c.q == 1 else f"{c.p} / {c.q}")
    return "[" + ", ".join(items) + "]"


def lo_hyp(q, var: str = "c") -> str:
    """`q < var`, scaled by the dyadic denominator of q: `(p : K) < 2^j * var`."""
    q = sp.Rational(q)
    return f"({q.p} : K) < {var}" if q.q == 1 else f"({q.p} : K) < {q.q} * {var}"


def hi_hyp(q, var: str = "c") -> str:
    """`var < q`, scaled by the dyadic denominator of q: `2^j * var < (p : K)`."""
    q = sp.Rational(q)
    return f"{var} < ({q.p} : K)" if q.q == 1 else f"{q.q} * {var} < ({q.p} : K)"


def scaled(a, b):
    """Common dyadic denominator D of a, b and the integer ends D*a, D*b."""
    a, b = sp.Rational(a), sp.Rational(b)
    D = sp.ilcm(a.q, b.q)
    return int(D), int(a * D), int(b * D)


def scaled_cert(cert, D):
    """Integer Bernstein coefficients on the scaled window [D a, D b].

    If f = sum c_i (x - a)^i (b - x)^(n-i), then with y = D x,
    sum c_i (y - D a)^i (D b - y)^(n-i) = D^n f(x): the same coefficients, so
    after clearing their common denominator L the certificate reads
    `bernstein (D a) (D b) n (L c) (D x) = (L D^n) * f(x)`, all integers.
    """
    n, cs = cert
    L = sp.ilcm(*[sp.Rational(c).q for c in cs]) if cs else 1
    return n, [int(sp.Rational(c) * L) for c in cs], int(L) * int(D) ** n


def dx(D) -> str:
    return "c" if D == 1 else f"{D} * c"


def sign_theorem(tag, k, psi_lean, lo, hi, v, plus, cert, s):
    """One sign after the embedding window, as a standalone lemma over a
    strictly ordered commutative ring: every window end is scaled by its dyadic
    denominator, so no division occurs."""
    a, b = (lo, v) if plus else (v, hi)
    D, A, B = scaled(a, b)
    n, cs, M = scaled_cert(cert, D)
    concl = lo_hyp(v) if plus else hi_hyp(v)
    lo_name, hi_name = ("hlo", "_hhi") if plus else ("_hlo", "hhi")
    used = "hlo" if plus else "hhi"
    lst = lean_list(cs)
    return [
        f"/-- Sign {k} after the embedding window: `{concl}`, given `{lo} < c < {hi}`. -/",
        f"theorem kashaev_{tag}_sign{k} {{K : Type*}} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]",
        f"    {{c : K}} (hc : {psi_lean} = 0) ({lo_name} : {lo_hyp(lo)}) ({hi_name} : {hi_hyp(hi)}) :",
        f"    {concl} := by",
        "  by_contra hcon",
        "  rw [not_lt] at hcon",
        f"  have hx0 : ({A} : K) ≤ {dx(D)} := by linarith [{used}, hcon]",
        f"  have hx1 : {dx(D)} ≤ ({B} : K) := by linarith [{used}, hcon]",
        f"  have h := bernstein_pos (a := ({A} : K)) (b := ({B} : K)) (n := {n}) (c := coeffs {lst}) (x := {dx(D)}) (by norm_num) hx0 hx1 (by intro i hi; interval_cases i <;> norm_num [coeffs]) (by norm_num [coeffs]) (by norm_num [coeffs])",
        f"  have e : bernstein ({A} : K) ({B} : K) {n} (coeffs {lst}) ({dx(D)}) = ({s * M} : K) * ({psi_lean}) := by simp [bernstein, coeffs, sum_range_succ]; ring",
        "  rw [e, hc, mul_zero] at h",
        "  exact lt_irrefl 0 h",
        ""]


# From this level on the value is proved stepwise: every Dickson value, partial
# product and partial sum is reduced modulo Psi_N as it is formed, so each
# linear_combination has degree < 2 deg Psi_N. The one-shot proof expands a
# polynomial of degree ~N^2/2 and runs out of memory at N = 17.
STEPWISE_FROM = 17


def stepwise_value_proof(N: int, P: sp.Poly) -> list:
    def red(e):
        return sp.Poly(sp.expand(e), x).rem(P).as_expr()

    def quo(e):
        return sp.Poly(sp.expand(e), x).quo(P).as_expr()

    L = lambda e: lean_poly(e, "c") if sp.expand(e) != 0 else "0"
    out = ["  have hd0 : dicksonC c 0 = 2 := dicksonC_zero c",
           "  have hd1 : dicksonC c 1 = c := dicksonC_one c"]
    d = {0: sp.Integer(2), 1: x}
    for j in range(2, N):
        raw = x * d[j - 1] - d[j - 2]
        d[j] = red(raw)
        out.append(f"  have hd{j} : dicksonC c {j} = {L(d[j])} := by")
        out.append(f"    have e : dicksonC c {j} = c * dicksonC c {j - 1} - dicksonC c {j - 2} :=")
        out.append(f"      dicksonC_add_two c {j - 2}")
        out.append(f"    rw [e, hd{j - 1}, hd{j - 2}]; linear_combination ({L(quo(raw))}) * hc")
    pr = {0: sp.Integer(1)}
    out.append("  have hp0 : (∏ j ∈ range 0, (2 - dicksonC c (j + 1))) = 1 := prod_range_zero _")
    for k in range(1, N):
        raw = pr[k - 1] * (2 - d[k])
        pr[k] = red(raw)
        out.append(f"  have hp{k} : (∏ j ∈ range {k}, (2 - dicksonC c (j + 1))) = {L(pr[k])} := by")
        out.append(f"    have e : (∏ j ∈ range {k}, (2 - dicksonC c (j + 1)))")
        out.append(f"        = (∏ j ∈ range {k - 1}, (2 - dicksonC c (j + 1))) * (2 - dicksonC c {k}) :=")
        out.append(f"      prod_range_succ _ {k - 1}")
        out.append(f"    rw [e, hp{k - 1}, hd{k}]; linear_combination ({L(quo(raw))}) * hc")
    sm = sp.Integer(0)
    out.append("  have hs0 : (∑ k ∈ range 0, ∏ j ∈ range k, (2 - dicksonC c (j + 1))) = 0 := sum_range_zero _")
    for k in range(1, N + 1):
        sm = sp.expand(sm + pr[k - 1])
        out.append(f"  have hs{k} : (∑ k ∈ range {k}, ∏ j ∈ range k, (2 - dicksonC c (j + 1))) = {L(sm)} := by")
        out.append(f"    rw [sum_range_succ, hs{k - 1}, hp{k - 1}]; ring")
    out.append(f"  exact hs{N}")
    return out


def process(N: int) -> dict:
    t0 = time.time()
    P = psi(N)
    deg = P.degree()
    Pexpr = P.as_expr()
    K = kashaev_poly(N)
    Q, r = sp.div(sp.Poly(K, x), P)
    f = r.as_expr()
    info = {"N": N, "deg_psi": deg, "psi": str(Pexpr), "reduced": str(f)}

    roots = P.real_roots()
    assert len(roots) == deg, "Psi_N is totally real"
    c = roots[-1]  # largest real root = 2cos(2 pi/N)

    lean = []
    tag = f"N{N}"
    psi_lean = lean_poly(Pexpr, "c")
    val_name = f"kashaev_{tag}_value"
    if N >= STEPWISE_FROM:  # ~3N small steps in one declaration share its budget
        lean.append("set_option maxHeartbeats 1000000 in")
    lean.append(f"/-- `⟨4₁⟩_{N}` modulo `Ψ_{N} = {psi_lean}`. -/")
    lean.append(f"theorem {val_name} {{R : Type*}} [CommRing R] (c : R) (hc : {psi_lean} = 0) :")
    lean.append(f"    kashaevFigureEight c {N} = {lean_poly(f, 'c')} := by")
    if N >= STEPWISE_FROM:
        lean += stepwise_value_proof(N, P)
    else:
        lean.append("  simp only [kashaevFigureEight, sum_range_succ, prod_range_succ, sum_range_zero,")
        lean.append("    prod_range_zero, dicksonC_add_two, dicksonC_one, dicksonC_zero, zero_add]")
        lean.append(f"  linear_combination ({lean_poly(Q.as_expr(), 'c')}) * hc")
    lean.append("")

    if deg == 1:
        val = sp.Rational(f.subs(x, c))
        info.update({"embedding_depth": 0, "decision_depth": 0, "value": str(val), "floor": int(sp.floor(val))})
        info["lean_lo"] = info["lean_hi"] = str(val)
        info["seconds"] = str(round(time.time() - t0, 2))
        return info, lean

    # Gonshor walk
    st = State(R(0), R(0), R(0), False, False)
    signs = []
    others = roots[:-1]
    depth = 0
    while any(in_window(st, rr) for rr in others) or not (st.hasLo and st.hasHi):
        plus = st.value < c
        signs.append("+" if plus else "-")
        st = st.step(plus)
        depth += 1
    d = depth
    emb_lo, emb_hi = st.lo, st.hi
    info["embedding_depth"] = d
    info["embedding_window"] = [str(emb_lo), str(emb_hi)]

    n_floor = int(sp.floor(f.subs(x, c)))
    info["floor"] = n_floor
    steps = []
    sign_thms = []
    hyp_lo, hyp_hi = "hlo", "hhi"
    cur_lo, cur_hi = emb_lo, emb_hi
    k = 0
    while True:
        lo_c = bernstein_cert(sp.expand(f - n_floor), cur_lo, cur_hi)
        hi_c = bernstein_cert(sp.expand(n_floor + 1 - f), cur_lo, cur_hi)
        if lo_c and hi_c:
            break
        plus = st.value < c
        v = st.value
        signs.append("+" if plus else "-")
        k += 1
        name = f"s{k}"
        if plus:  # v < c: exclude [cur_lo, v]
            s = 1 if P.eval(v) > 0 else -1
            cert = bernstein_cert(sp.expand(s * Pexpr), cur_lo, v)
            assert cert, (N, "exclusion", cur_lo, v)
            sign_thms += sign_theorem(tag, k, psi_lean, cur_lo, cur_hi, v, True, cert, s)
            steps.append(f"  have {name} := kashaev_{tag}_sign{k} hc {hyp_lo} {hyp_hi}")
            hyp_lo, cur_lo = name, v
        else:  # c < v (c irrational): exclude [v, cur_hi]
            s = 1 if P.eval(v) > 0 else -1
            cert = bernstein_cert(sp.expand(s * Pexpr), v, cur_hi)
            assert cert, (N, "exclusion", v, cur_hi)
            sign_thms += sign_theorem(tag, k, psi_lean, cur_lo, cur_hi, v, False, cert, s)
            steps.append(f"  have {name} := kashaev_{tag}_sign{k} hc {hyp_lo} {hyp_hi}")
            hyp_hi, cur_hi = name, v
        st = st.step(plus)
        if k > 200:
            raise RuntimeError("no decision by depth 200")
    info["decision_depth"] = d + k
    info["signs"] = "".join(signs)
    info["decision_window"] = [str(cur_lo), str(cur_hi)]

    lean += sign_thms
    fl = lean_poly(f, 'c')
    lean.append(f"/-- On the decision window `{cur_lo} < c < {cur_hi}`, `{n_floor} < r_{N}(c) < {n_floor + 1}`. -/")
    lean.append(f"theorem kashaev_{tag}_window {{K : Type*}} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]")
    lean.append(f"    {{c : K}} (hlo : {lo_hyp(cur_lo)}) (hhi : {hi_hyp(cur_hi)}) :")
    lean.append(f"    ({n_floor} : K) < {fl} ∧ {fl} < {n_floor + 1} := by")
    D, A, B = scaled(cur_lo, cur_hi)
    lean.append(f"  have hx0 : ({A} : K) ≤ {dx(D)} := by linarith")
    lean.append(f"  have hx1 : {dx(D)} ≤ ({B} : K) := by linarith")
    for which, cert, rhs in (("lo", lo_c, f"{fl} - {n_floor}"),
                             ("hi", hi_c, f"{n_floor + 1} - ({fl})")):
        n, cs, M = scaled_cert(cert, D)
        lst = lean_list(cs)
        lean.append(f"  have b{which} := bernstein_pos (a := ({A} : K)) (b := ({B} : K)) (n := {n}) (c := coeffs {lst}) (x := {dx(D)}) (by norm_num) hx0 hx1 (by intro i hi; interval_cases i <;> norm_num [coeffs]) (by norm_num [coeffs]) (by norm_num [coeffs])")
        lean.append(f"  have e{which} : bernstein ({A} : K) ({B} : K) {n} (coeffs {lst}) ({dx(D)}) = ({M} : K) * ({rhs}) := by simp [bernstein, coeffs, sum_range_succ]; ring")
        lean.append(f"  rw [e{which}] at b{which}")
        lean.append(f"  have p{which} := (mul_pos_iff_of_pos_left (by norm_num : (0 : K) < {M})).mp b{which}")
    lean.append("  constructor <;> linarith")
    lean.append("")
    lean.append(f"/-- **`{n_floor} < ⟨4₁⟩_{N} < {n_floor + 1}`.** Embedding: the Gonshor window after")
    lean.append(f"{d} signs, `{emb_lo} < c < {emb_hi}`, which holds only the largest root of `Ψ_{N}`.")
    lean.append(f"Decided after {k} more sign(s) (decision depth {d + k}); signs `{''.join(signs)}`. -/")
    lean.append(f"theorem kashaev_{tag}_floor {{K : Type*}} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]")
    lean.append(f"    {{c : K}} (hc : {psi_lean} = 0) (hlo : {lo_hyp(emb_lo)}) (hhi : {hi_hyp(emb_hi)}) :")
    lean.append(f"    ({n_floor} : K) < kashaevFigureEight c {N} ∧ kashaevFigureEight c {N} < {n_floor + 1} := by")
    lean += steps
    lean.append(f"  rw [{val_name} c hc]")
    lean.append(f"  exact kashaev_{tag}_window {hyp_lo} {hyp_hi}")
    lean.append("")
    info["seconds"] = str(round(time.time() - t0, 2))
    return info, lean


HEADER = '''import QOU.Core.TarskiSignKashaev

/-!
# QOU.Core.TarskiSignKashaevGen — `⌊⟨4₁⟩_N⌋` decided by certificates (generated)

**Generated by `computations/knots/tarski_sign_certificates.py`; do not edit by
hand.** Bean `qou-rc4t`. Every certificate below was produced in exact rational
arithmetic and is re-checked here by Lean.

For each `N` listed: `kashaev_N*_value` reduces `⟨4₁⟩_N` modulo the minimal
polynomial `Ψ_N` of `c = ζ_N + ζ_N⁻¹` (any commutative ring), and
`kashaev_N*_floor` decides `n < ⟨4₁⟩_N < n + 1` over any strictly ordered
commutative ring.

The embedding `ζ_N = e^{2πi/N}` enters only as the hypothesis that `c` lies in
the first Gonshor window holding no other root of `Ψ_N` (the *embedding
depth*). Every later sign is one exclusion certificate (`bernstein_pos` on
the window with no root), and the floor is two Bernstein certificates on the
final window (the *decision depth*). A window end `p/2^j` is stated as
`p < 2^j * c` and each certificate is evaluated at `2^k * c`, scaled to
integer ends, so no division occurs and no field is needed. No cosine, no `π`, no
`Coev`. The kashaev_chain theorem compares consecutive levels, which live in
different fields, through their integer floors.

No empirical value enters this file.
-/

namespace QOU.Core.TarskiSignKashaev.Gen

open Finset QOU.Core.TarskiSign QOU.Core.TarskiSignKashaev

'''


def main(argv):
    # `--part K --link M N...`: write part K (K >= 2) as its own module
    # TarskiSignKashaevGen<K>, importing the previous part; level M is
    # recomputed for the chain link only and its lemmas are not re-emitted.
    part, link = 1, None
    args = list(argv)
    if "--part" in args:
        i = args.index("--part"); part = int(args[i + 1]); del args[i:i + 2]
    if "--link" in args:
        i = args.index("--link"); link = int(args[i + 1]); del args[i:i + 2]
    Ns = [int(a) for a in args] or [3, 4, 5, 6, 7, 8, 9, 10, 11, 12]
    infos, body = [], []
    if link is not None:
        info, _ = process(link)
        infos.append(info)
    for N in Ns:
        info, lean = process(N)
        print(json.dumps(info), flush=True)
        infos.append(info)
        body += lean
    # monotone chain between consecutive generated levels with distinct floors
    body.append("/-! ### The levels increase -/")
    body.append("")
    for a, b in zip(infos, infos[1:]):
        if a["floor"] + 1 > b["floor"]:
            continue
        def hyps(i, v):
            if i["deg_psi"] == 1:
                return f"(h{v} : {lean_poly(sp.sympify(i['psi']), 'c' + v)} = 0)"
            lo, hi = i["embedding_window"]
            return (f"(h{v} : {lean_poly(sp.sympify(i['psi']), 'c' + v)} = 0) "
                    f"(h{v}lo : {lo_hyp(sp.Rational(lo), 'c' + v)}) (h{v}hi : {hi_hyp(sp.Rational(hi), 'c' + v)})")
        def upper(i, v):
            if i["deg_psi"] == 1:
                return f"by norm_num [kashaev_N{i['N']}_value c{v} h{v}]"
            return f"(kashaev_N{i['N']}_floor h{v} h{v}lo h{v}hi).2"
        def lower(i, v):
            if i["deg_psi"] == 1:
                return f"by norm_num [kashaev_N{i['N']}_value c{v} h{v}]"
            return f"(kashaev_N{i['N']}_floor h{v} h{v}lo h{v}hi).1.le"
        Na, Nb = a["N"], b["N"]
        body.append(f"/-- `⟨4₁⟩_{Na} < ⟨4₁⟩_{Nb}`, through the integer separator `{a['floor'] + 1}`. -/")
        body.append(f"theorem kashaev_chain_{Na}_{Nb} {{K : Type*}} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]")
        body.append(f"    {{ca cb : K}} {hyps(a, 'a')} {hyps(b, 'b')} :")
        body.append(f"    kashaevFigureEight ca {Na} < kashaevFigureEight cb {Nb} := by")
        body.append(f"  have u : kashaevFigureEight ca {Na} < {a['floor'] + 1} := {upper(a, 'a')}")
        body.append(f"  have l : ({b['floor']} : K) ≤ kashaevFigureEight cb {Nb} := {lower(b, 'b')}")
        body.append(f"  have : ({a['floor'] + 1} : K) ≤ {b['floor']} := by norm_num")
        body.append("  linarith")
        body.append("")
    out, witness, header, ns = LEAN_OUT, WITNESS, HEADER, "QOU.Core.TarskiSignKashaev.Gen"
    if part > 1:
        prev = "" if part == 2 else str(part - 1)
        out = LEAN_OUT.with_name(f"TarskiSignKashaevGen{part}.lean")
        witness = WITNESS.with_name(f"tarski_sign_certificates.part{part}.witness.json")
        ns = f"{ns}{part}"
        header = (HEADER.replace("import QOU.Core.TarskiSignKashaev\n",
                                 f"import QOU.Core.TarskiSignKashaevGen{prev}\n")
                  .replace("# QOU.Core.TarskiSignKashaevGen —",
                           f"# QOU.Core.TarskiSignKashaevGen{part} —")
                  .replace("namespace QOU.Core.TarskiSignKashaev.Gen\n",
                           f"namespace {ns}\n")
                  .replace("open Finset QOU.Core.TarskiSign QOU.Core.TarskiSignKashaev",
                           "open Finset QOU.Core.TarskiSign QOU.Core.TarskiSignKashaev "
                           + " ".join("QOU.Core.TarskiSignKashaev.Gen" + ("" if k == 1 else str(k))
                                      for k in range(1, part))))
        infos_out = infos[1:] if link is not None else infos
    else:
        infos_out = infos
    out.write_text(header + "\n".join(body) + f"\nend {ns}\n")
    from qou_substrate.witness import WitnessBuilder
    payload = {"producer": "computations/knots/tarski_sign_certificates.py",
               "bean": "qou-rc4t", "arithmetic": "exact (sympy Rational)",
               "part": part, "levels": [{k: v for k, v in i.items() if k != "seconds"} for i in infos_out]}
    WitnessBuilder.stamp_staleness_metadata(
        payload, script_path=__file__, engine="sympy", engine_version=sp.__version__,
        q0_anchor=False,
        q0_anchor_reason="exact arithmetic in Q(zeta_N)+ at roots of unity; no q0 enters")
    witness.write_text(json.dumps(payload, indent=2) + "\n")
    print(f"wrote {out.relative_to(REPO)} and {witness.relative_to(REPO)}")


if __name__ == "__main__":
    main(sys.argv[1:])
