"""Kuniba–Okado 3D R: closed form, integrality, q = 0 limit, tetrahedron equation (exact).

Source: A. Kuniba, M. Okado, "Tetrahedron and 3D reflection equations from quantized algebra of
functions", arXiv:1208.1586, Thm 2.3 eq. (2.20), Remark 2.6, §2.5 (owner upload, qou-private d98adc5f).
Owner (2026-12-04): "see if we can generalise / use their work as template"; "more closed forms for
compute to speed up and be more accurate".

R^{abc}_{ijk} = δ_{i+j,a+b} δ_{j+k,b+c} Σ_{λ+μ=b} (−1)^λ q^{i(c−j)+(k+1)λ+μ(μ−k)}
                [ i, j, c+μ ; μ, λ, i−μ, j−λ, c ]   with [..] = Π (q²)_{top} / Π (q²)_{bottom}.
Checks (exact, flint fmpz_poly, Laurent shift tracked):
  C1 every matrix element is an integer Laurent polynomial (Remark 2.6: in q^ξ Z[q²]);
  C2 at q = 0 R is the permutation of the combinatorial 3D R
     (i,j,k) ↦ (i+j−min(i,k), min(i,k), j+k−min(i,k)), KO §2.5 with R = Φ P13;
  C3 R² = 1 on each conserved block (R = R⁻¹);
  C4 tetrahedron equation R124 R135 R236 R456 = R456 R236 R135 R124 on all basis vectors of
     total occupation ≤ N (exact polynomial identity).
Mathematics only.
"""
from __future__ import annotations
import itertools, json, sys, time
from functools import lru_cache
from pathlib import Path
from flint import fmpz_poly

Q = fmpz_poly([0, 1])


@lru_cache(None)
def qp(n):  # (q²)_n
    p = fmpz_poly([1])
    for j in range(1, n + 1):
        p *= fmpz_poly([1] + [0] * (2 * j - 1) + [-1])
    return p


class LP:  # Laurent polynomial q^s * P
    __slots__ = ("P", "s")
    def __init__(self, P=None, s=0): self.P = P if P is not None else fmpz_poly([]); self.s = s
    def norm(self):
        c = self.P.coeffs(); k = 0
        while k < len(c) and c[k] == 0: k += 1
        return LP(fmpz_poly(c[k:]), self.s + k) if k < len(c) else LP()
    def __add__(a, b):
        if a.P == 0: return b
        if b.P == 0: return a
        if a.s <= b.s: return LP(a.P + b.P * Q ** (b.s - a.s), a.s)
        return b + a
    def __mul__(a, b): return LP(a.P * b.P, a.s + b.s)
    def __eq__(a, b):
        x, y = a.norm(), b.norm(); return x.P == y.P and (x.P == 0 or x.s == y.s)
    def at0(self):  # value at q = 0 if no negative powers, else None
        n = self.norm()
        if n.P == 0: return 0
        if n.s < 0: return None
        return int(n.P.coeffs()[0]) if n.s == 0 else 0


def bracket(top, bot):
    if any(x < 0 for x in top + bot): return None
    num = fmpz_poly([1]); den = fmpz_poly([1])
    for t in top: num *= qp(t)
    for b in bot: den *= qp(b)
    quo, rem = divmod(num, den)
    assert rem == 0, "non-integral bracket"
    return quo


@lru_cache(None)
def R(a, b, c, i, j, k):
    if i + j != a + b or j + k != b + c: return LP()
    tot = LP()
    for lam in range(b + 1):
        mu = b - lam
        br = bracket((i, j, c + mu), (mu, lam, i - mu, j - lam, c))
        if br is None: continue
        e = i * (c - j) + (k + 1) * lam + mu * (mu - k)
        tot = tot + LP(br * (-1) ** lam, e)
    return tot.norm()


def comb_R(i, j, k):
    """q = 0 support of R in the |i,j,k> -> |a,b,c> convention of (2.18)-(2.20):
    (i,j,k) -> (i+j-min(i,k), min(i,k), j+k-min(i,k)); this is KO's Phi|_{q=0} (2.41) composed with P13."""
    m = min(i, k)
    return (i + j - m, m, j + k - m)


def block(i, j, k):  # outputs (a,b,c) with conservation
    n1, n2 = i + j, j + k
    return [(a, n1 - a, n2 - n1 + a) for a in range(0, n1 + 1) if n2 - n1 + a >= 0]


def apply3(vec, p, qd, r):
    """apply R on tensor slots p,qd,r of a dict basis->LP."""
    out = {}
    for key, cf in vec.items():
        i, j, k = key[p], key[qd], key[r]
        for (a, b, c) in block(i, j, k):
            m = R(a, b, c, i, j, k)
            if m.P == 0: continue
            nk = list(key); nk[p], nk[qd], nk[r] = a, b, c; nk = tuple(nk)
            out[nk] = out.get(nk, LP()) + cf * m
    return {k: v for k, v in out.items() if v.norm().P != 0}


def main():
    t0 = time.time(); NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 3
    res = {}
    # C1, C2, C3 on all (i,j,k) with i+j+k <= 6
    c1 = c2 = c3 = True; n_el = 0
    for i, j, k in itertools.product(range(7), repeat=3):
        if i + j + k > 6: continue
        col = {}
        for (a, b, c) in block(i, j, k):
            m = R(a, b, c, i, j, k); n_el += 1
            if m.P != 0: col[(a, b, c)] = m
            v0 = m.at0()
            if v0 is None: c2 = False
            elif ((a, b, c) == comb_R(i, j, k)) != (v0 == 1) or v0 not in (0, 1): c2 = False
        # R^2 = 1 on this basis vector
        sq = {}
        for (a, b, c), m in col.items():
            for (x, y, z) in block(a, b, c):
                m2 = R(x, y, z, a, b, c)
                if m2.P == 0: continue
                sq[(x, y, z)] = sq.get((x, y, z), LP()) + m * m2
        for key, v in sq.items():
            want = LP(fmpz_poly([1])) if key == (i, j, k) else LP()
            if not (v == want): c3 = False
    res["C1_integral_laurent"] = c1; res["n_elements"] = n_el
    res["C2_q0_is_combinatorial_R"] = c2; res["C3_R_squared_is_identity"] = c3
    # C4 tetrahedron equation, slots (1..6) -> indices 0..5
    c4 = True; n_vec = 0
    for occ in itertools.product(range(NMAX + 1), repeat=6):
        if sum(occ) > NMAX: continue
        n_vec += 1
        v = {occ: LP(fmpz_poly([1]))}
        L = apply3(apply3(apply3(apply3(v, 3, 4, 5), 1, 2, 5), 0, 2, 4), 0, 1, 3)  # R124R135R236R456 (rightmost first)
        Rr = apply3(apply3(apply3(apply3(v, 0, 1, 3), 0, 2, 4), 1, 2, 5), 3, 4, 5)
        keys = set(L) | set(Rr)
        if any(not (L.get(x, LP()) == Rr.get(x, LP())) for x in keys): c4 = False; break
    res["C4_tetrahedron_equation"] = c4; res["C4_vectors_checked"] = n_vec; res["C4_total_occupation_max"] = NMAX
    res["example_R_111_111"] = str(R(1, 1, 1, 1, 1, 1).P) + f" * q^{R(1,1,1,1,1,1).s}"
    res["seconds"] = round(time.time() - t0, 1)
    res["q0Anchor"] = "independent"
    res["q0AnchorReason"] = "exact Laurent polynomials in q and the q = 0 limit; never evaluates at the aether modulus q0"
    print(json.dumps(res, indent=1))
    Path(__file__).with_suffix(".witness.json").write_text(json.dumps(res, indent=1) + "\n")


if __name__ == "__main__":
    main()
