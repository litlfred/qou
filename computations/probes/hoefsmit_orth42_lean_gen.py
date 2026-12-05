"""Generate `QOU/Core/HeckeBlockHoefsmitOrth42.lean` (`hecke_block_core.to_core`, bean qou-tnz3): Young's form of (4,2) is the corpus's orthogonal form.

Thread "Model JWST little red dots as aeon relics", owner 2026-11-29 ("lean prove what you can").

`YoungTL6.lean` identifies the 2-defect TL_6 module with Hoefsmit's seminormal (4,2) in Young's
rational normalisation, where a swap pair carries the block [[a, 1], [a a' + 1, a']]. The corpus
(`computations/hoefsmit_mpmath.py`) uses the orthogonal normalisation [[a, b], [b, a']] with
b = sqrt(|a a' + 1|). The two are conjugate by a diagonal matrix D with D_i = b D_j along every
swap pair (i, j); this script finds D (a monomial in the three b's that occur, rho = -2, -3, -4),
checks that the assignment is consistent, and writes a Lean file proving D Y_k = O_k D for
k = 1..5 together with D^-1. The Hoefsmit entries are defined in Lean literally, as in
`hoefsmit_mpmath.py`: a = h/(1 - q^(-2 rho)), a' = h/(1 - q^(2 rho)), h = q - q^-1.
No number is read.

Usage: PYTHONPATH=tools/pyhecke/python python3 hoefsmit_orth42_lean_gen.py [--check]
"""
from __future__ import annotations

import sys
from pathlib import Path

import sympy as sp

sys.path.insert(0, str(Path(__file__).resolve().parent))

import young_tl6_lean_gen as Y  # noqa: E402

import hecke_block_core as HC  # noqa: E402

OUT = HC.CORE / "HeckeBlockHoefsmitOrth42.lean"
q = Y.q
RHOS = (-4, -3, -2, -1, 1, 2, 3, 4)
BRHOS = (-4, -3, -2)
POSF = {  # irreducible factors that occur, with a tactic proving each positive for q > 1
    "q": "positivity",
    "q ^ 2 + 1": "positivity",
    "q ^ 4 + 1": "positivity",
    "q ^ 2 + q + 1": "positivity",
    "q ^ 4 + q ^ 3 + q ^ 2 + q + 1": "positivity",
    "q ^ 2 - q + 1": "nlinarith",
    "q ^ 4 - q ^ 3 + q ^ 2 - q + 1":
        "nlinarith [mul_pos (by positivity : (0:ℝ) < q ^ 3) (by linarith : (0:ℝ) < q - 1)]",
}

OPTS = Y.OPTS + "set_option linter.unusedSimpArgs false in\n"

NZ = """  have h0 : q ≠ 0 := by positivity
  have n2 : q ^ 2 - 1 ≠ 0 := by have := one_lt_pow₀ hq (by norm_num : (2:ℕ) ≠ 0); linarith
  have n4 : q ^ 4 - 1 ≠ 0 := by have := one_lt_pow₀ hq (by norm_num : (4:ℕ) ≠ 0); linarith
  have n6 : q ^ 6 - 1 ≠ 0 := by have := one_lt_pow₀ hq (by norm_num : (6:ℕ) ≠ 0); linarith
  have n8 : q ^ 8 - 1 ≠ 0 := by have := one_lt_pow₀ hq (by norm_num : (8:ℕ) ≠ 0); linarith
  have m2 : 1 - q ^ 2 ≠ 0 := by have := one_lt_pow₀ hq (by norm_num : (2:ℕ) ≠ 0); linarith
  have m4 : 1 - q ^ 4 ≠ 0 := by have := one_lt_pow₀ hq (by norm_num : (4:ℕ) ≠ 0); linarith
  have m6 : 1 - q ^ 6 ≠ 0 := by have := one_lt_pow₀ hq (by norm_num : (6:ℕ) ≠ 0); linarith
  have m8 : 1 - q ^ 8 ≠ 0 := by have := one_lt_pow₀ hq (by norm_num : (8:ℕ) ≠ 0); linarith
  have f1 : q ^ 2 + 1 ≠ 0 := by positivity
  have f2 : q ^ 4 + 1 ≠ 0 := by positivity
  have f3 : q ^ 2 + q + 1 ≠ 0 := by positivity
  have f4 : q ^ 2 - q + 1 ≠ 0 := by nlinarith
  have f5 : q ^ 4 + q ^ 3 + q ^ 2 + q + 1 ≠ 0 := by positivity
  have f6 : q ^ 4 - q ^ 3 + q ^ 2 - q + 1 ≠ 0 := by
    nlinarith [mul_pos (by positivity : (0:ℝ) < q ^ 3) (by linarith : (0:ℝ) < q - 1)]
"""


def L(e):
    return Y.L(e)


def nm(r):
    return f"m{-r}" if r < 0 else f"p{r}"


def zi(r):
    return f"({r})" if r < 0 else f"{r}"


def h_a(r):
    h = q - 1 / q
    return sp.factor(h / (1 - q ** (-2 * r)))


def pos_term(e):
    """A Lean term proving `0 < e`, from sympy's factorisation (all factors positive for q > 1)."""
    c, fl = sp.factor_list(e)
    assert c == 1, e
    terms = []
    for f, k in fl:
        s = L(f)
        t = f"(show (0:ℝ) < {s} by {POSF[s]})"
        terms.append(t if k == 1 else f"(pow_pos {t} {k})")
    out = terms[0]
    for t in terms[1:]:
        out = f"(mul_pos {out} {t})"
    return out


def prod_str(e):
    c, fl = sp.factor_list(e)
    assert c == 1, e
    parts = [f"({L(f)})" + (f" ^ {k}" if k > 1 else "") for f, k in fl]
    return " * ".join(parts)


def render():
    Ms, dim, pairs = Y.young((4, 2))
    n = dim
    from hecke_characters import standard_young_tableaux
    syts, _, contents = standard_young_tableaux((4, 2))
    dY = sp.lcm([Y.poly_scale(Mk)[0] for Mk in Ms])
    YP = [(Mk * dY).applyfunc(lambda e: sp.expand(sp.cancel(e))) for Mk in Ms]
    rr = {r: sp.factor(h_a(r) * h_a(-r) + 1) for r in BRHOS}

    # D: exponent vectors over BRHOS, D_i = b_rho * D_j on a pair (i, j, rho).
    vec = {0: (0, 0, 0)}
    edges = [(i, j, r) for prs in pairs for (i, j, r) in prs]
    changed = True
    while changed:
        changed = False
        for i, j, r in edges:
            e = [0, 0, 0]
            e[BRHOS.index(r)] = 1
            if j in vec and i not in vec:
                vec[i] = tuple(a + b for a, b in zip(vec[j], e))
                changed = True
            elif i in vec and j not in vec:
                vec[j] = tuple(a - b for a, b in zip(vec[i], e))
                changed = True
    assert len(vec) == n
    for i, j, r in edges:
        e = [0, 0, 0]
        e[BRHOS.index(r)] = 1
        assert vec[i] == tuple(a + b for a, b in zip(vec[j], e)), "inconsistent rescaling"
    mn = [min(v[t] for v in vec.values()) for t in range(3)]
    vec = {i: tuple(v[t] - mn[t] for t in range(3)) for i, v in vec.items()}

    def dstr(i):
        fs = []
        for t, r in enumerate(BRHOS):
            k = vec[i][t]
            if k:
                fs.append(f"hB {zi(r)} q" + (f" ^ {k}" if k > 1 else ""))
        return " * ".join(fs) if fs else "1"

    # Orthogonal matrices and, per nonzero Young entry, its value.
    O, vals = [], []
    for k in range(5):
        Ok = [["0"] * n for _ in range(n)]
        vk = {}
        paired = set()
        for (i, j, r) in pairs[k]:
            Ok[i][i], Ok[j][j] = f"hA {zi(r)} q", f"hA' {zi(r)} q"
            Ok[i][j] = Ok[j][i] = f"hB {zi(r)} q"
            vk[(i, i)], vk[(j, j)] = ("hA", r), ("hA'", r)
            vk[(i, j)], vk[(j, i)] = ("one", r), ("bsq", r)
            paired |= {i, j}
        for i in range(n):
            if i not in paired:
                r = contents[syts[i][k + 2]] - contents[syts[i][k + 1]]
                Ok[i][i] = f"hA {zi(r)} q"
                vk[(i, i)] = ("hA", r)
        for i in range(n):
            for j in range(n):
                assert (YP[k][i, j] != 0) == ((i, j) in vk)
        O.append(Ok)
        vals.append(vk)

    out = [f"""import QOU.Core.EuclideanSqrt
import QOU.MassTheory.YoungTL6

/-!
# Young's form of `(4,2)` is Hoefsmit's orthogonal form

`QOU.Mass.YoungTL6` models the `H₆(q)` irreducible `(4,2)` in Young's rational normalisation, where
a swap pair `(i, j)` of standard tableaux carries `[[a, 1], [aa′ + 1, a′]]`. The corpus
(`computations/hoefsmit_mpmath.py`) uses Hoefsmit's orthogonal normalisation `[[a, b], [b, a′]]`,
with, literally as there,

  `a = h/(1 − q^{{−2ρ}})`, `a′ = h/(1 − q^{{2ρ}})`, `b = √|aa′ + 1|`, `h = q − q⁻¹`,

`ρ` the content difference. `orth42 k q` is that matrix. The two are conjugate by the diagonal
`hoefsmitD q`, whose entries are monomials in the three `b`'s that occur (`ρ = −2, −3, −4`):
`hoefsmitD · young42 k = orth42 k · hoefsmitD` (`orth_intertwine_k`), with inverse
`hoefsmitDInv`.

Generated by `computations/probes/hoefsmit_orth42_lean_gen.py`. Nothing numerical enters.
-/

namespace QOU.Mass.HoefsmitOrth42

open QOU.Mass.YoungTL6

/-- Hoefsmit's `a = h/(1 − q^{{−2ρ}})`. -/
noncomputable def hA (ρ : ℤ) (q : ℝ) : ℝ := (q - q⁻¹) / (1 - q ^ (-2 * ρ))

/-- Hoefsmit's `a′ = h/(1 − q^{{2ρ}})`. -/
noncomputable def hA' (ρ : ℤ) (q : ℝ) : ℝ := (q - q⁻¹) / (1 - q ^ (2 * ρ))

/-- Hoefsmit's off-diagonal `b = √|aa′ + 1|`. -/
noncomputable def hB (ρ : ℤ) (q : ℝ) : ℝ := Real.sqrt |hA ρ q * hA' ρ q + 1|
"""]
    def frac(e):
        num, den = sp.fraction(sp.factor(e))
        if den == 1:
            return L(num), None
        return f"({L(num)}) / ({prod_str(den)})", pos_term(den)

    for r in RHOS:
        for nmA, val in (("hA", h_a(r)), ("hA'", h_a(-r))):
            fs, dp = frac(val)
            out.append(OPTS + f"theorem {nmA}_{nm(r)} (q : ℝ) (hq : 1 < q) : {nmA} {zi(r)} q = {fs} := by\n"
                       + NZ + (f"  rw [eq_div_iff (ne_of_gt {dp})]\n" if dp else "")
                       + f"  simp only [{nmA}]; norm_num\n  field_simp <;> ring\n")
    for r in BRHOS:
        num, den = sp.fraction(rr[r])
        expr = f"{prod_str(num)} / ({prod_str(den)})"
        out.append(OPTS + f"theorem hB_{nm(r)}_sq (q : ℝ) (hq : 1 < q) : hB {zi(r)} q ^ 2 = {expr} := by\n"
                   + NZ + f"  have hr : hA {zi(r)} q * hA' {zi(r)} q + 1 = {expr} := by\n"
                   f"    rw [hA_{nm(r)} q hq, hA'_{nm(r)} q hq, div_mul_div_comm,\n"
                   f"      div_add_one (mul_ne_zero (ne_of_gt {frac(h_a(r))[1]})\n"
                   f"        (ne_of_gt {frac(h_a(-r))[1]})),\n"
                   f"      div_eq_div_iff (mul_ne_zero (ne_of_gt {frac(h_a(r))[1]})\n"
                   f"        (ne_of_gt {frac(h_a(-r))[1]})) (ne_of_gt {pos_term(den)})]\n"
                   f"    ring\n"
                   f"  rw [hB, Real.sq_sqrt (abs_nonneg _), hr,\n"
                   f"    abs_of_pos (div_pos {pos_term(num)}\n      {pos_term(den)})]\n")
        out.append(f"theorem hB_{nm(r)}_pos (q : ℝ) (hq : 1 < q) : 0 < hB {zi(r)} q := by\n"
                   f"  have h := hB_{nm(r)}_sq q hq\n"
                   f"  have hpos : 0 < hB {zi(r)} q ^ 2 := by\n"
                   f"    rw [h]; exact div_pos {pos_term(num)}\n      {pos_term(den)}\n"
                   f"  have hnn : 0 ≤ hB {zi(r)} q := Real.sqrt_nonneg _\n"
                   f"  refine lt_of_le_of_ne hnn fun h0 => ?_\n"
                   f"  rw [← h0] at hpos; simp at hpos\n")
    dvec = ", ".join(dstr(i) for i in range(n))
    dinv = ", ".join(f"({dstr(i)})⁻¹" for i in range(n))
    out.append(f"""/-- The diagonal rescaling from Young's normalisation to Hoefsmit's orthogonal one. -/
noncomputable def hoefsmitD (q : ℝ) : Matrix (Fin 9) (Fin 9) ℝ :=
  Matrix.diagonal ![{dvec}]

/-- Its inverse. -/
noncomputable def hoefsmitDInv (q : ℝ) : Matrix (Fin 9) (Fin 9) ℝ :=
  Matrix.diagonal ![{dinv}]
""")
    bnz = "".join(f"  have b{nm(r)} : hB {zi(r)} q ≠ 0 := (hB_{nm(r)}_pos q hq).ne'\n" for r in BRHOS)
    for nme, lhs in (("hoefsmitD_mul_inv", "hoefsmitD q * hoefsmitDInv q"),
                     ("hoefsmitD_inv_mul", "hoefsmitDInv q * hoefsmitD q")):
        out.append(f"theorem {nme} (q : ℝ) (hq : 1 < q) : {lhs} = 1 := by\n" + bnz +
                   "  rw [hoefsmitD, hoefsmitDInv, Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]\n"
                   "  congr 1; funext i; fin_cases i <;> simp <;> field_simp\n")
    out.append("/-- Hoefsmit's orthogonal `σ_{k+1}` on `(4,2)`, exactly as in `hoefsmit_mpmath.py`. -/\n"
               "noncomputable def orth42 (k : Fin 5) (q : ℝ) : Matrix (Fin 9) (Fin 9) ℝ :=\n  ![" +
               ",\n    ".join("!![" + ";\n      ".join(", ".join(O[k][i]) for i in range(n)) + "]"
                              for k in range(5)) + "] k\n")
    # value lemmas: (dY q)⁻¹ * P = value
    lem = {}
    lemmas = []
    for k in range(5):
        for (i, j), (kind, r) in vals[k].items():
            P = YP[k][i, j]
            key = (sp.srepr(P), kind, r)
            if key in lem:
                continue
            name = f"val{len(lem)}"
            lem[key] = name
            if kind == "one":
                tgt = "1"
                prf = "  rw [inv_mul_eq_iff_eq_mul₀ (dY_ne_zero q hq), mul_one]\n  all_goals (simp only [dY] <;> ring)\n"
            else:
                if kind == "hA":
                    tgt, pre, val = f"hA {zi(r)} q", f"hA_{nm(r)} q hq", h_a(r)
                elif kind == "hA'":
                    tgt, pre, val = f"hA' {zi(r)} q", f"hA'_{nm(r)} q hq", h_a(-r)
                else:
                    tgt, pre, val = f"hB {zi(r)} q ^ 2", f"hB_{nm(r)}_sq q hq", rr[r]
                dp = frac(val)[1]
                if dp:
                    prf = (f"  rw [{pre}, eq_div_iff (ne_of_gt {dp}),\n"
                           "    mul_assoc, inv_mul_eq_iff_eq_mul₀ (dY_ne_zero q hq)]\n  all_goals (simp only [dY] <;> ring)\n")
                else:
                    prf = (f"  rw [{pre}, inv_mul_eq_iff_eq_mul₀ (dY_ne_zero q hq)]\n"
                           "  simp only [dY]; ring\n")
            lemmas.append(OPTS + f"theorem {name} (q : ℝ) (hq : 1 < q) :\n    (dY q)⁻¹ * ({L(P)}) = {tgt} := by\n"
                          + prf)
    out += lemmas
    for k in range(5):
        cases = []
        for i in range(n):
            for j in range(n):
                base = (f"  · simp [hoefsmitD, young42, youngP_{k + 1}, orth42, Matrix.diagonal_mul,\n"
                        f"      Matrix.mul_diagonal, -mul_eq_mul_left_iff, -mul_eq_mul_right_iff]")
                if (i, j) in vals[k]:
                    kind, r = vals[k][(i, j)]
                    P = YP[k][i, j]
                    name = lem[(sp.srepr(P), kind, r)]
                    base += f" <;>\n      linear_combination ({dstr(i)}) * {name} q hq"
                cases.append(base)
        out.append(OPTS + f"""/-- **Young to Hoefsmit**: `hoefsmitD · σ_{k + 1}^{{Young}} = σ_{k + 1}^{{orth}} · hoefsmitD`. -/
theorem orth_intertwine_{k + 1} (q : ℝ) (hq : 1 < q) :
    hoefsmitD q * young42 {k} q = orth42 {k} q * hoefsmitD q := by
  ext a b; fin_cases a <;> fin_cases b
""" + "\n".join(cases) + "\n")
    out.append("end QOU.Mass.HoefsmitOrth42\n")
    return "\n".join(out)


def main():
    src = HC.to_core(render())
    if "--check" in sys.argv:
        ok = OUT.exists() and OUT.read_text() == src
        print(OUT.name, "is current" if ok else "is STALE")
        sys.exit(0 if ok else 1)
    OUT.write_text(src)
    print("wrote", OUT)


if __name__ == "__main__":
    main()
