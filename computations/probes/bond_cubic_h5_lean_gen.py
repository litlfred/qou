"""Generate `QOU/MassTheory/BondCubicY{311,221,2111}.lean`: the bond cubic on the other H_5 blocks.

Thread "Model JWST little red dots as aeon relics"; owner 2026-11-29 ("Can we prove cubic
symbolcly?"). The bond B = s3 s4^-1 s2 s3^-1 satisfies (B - 1)(B^2 + (2 + x) B + 1) = 0, x = (q - 1/q)^2.
On the two-row blocks this is proved in Lean through the Temperley-Lieb modules (`BondCubicTL`,
`BondCubicTL6`, `TLHecke*`). On the H_5 irreducibles that are not two-row it rested on a 300-digit
numerical check. This script replaces that check with an exact proof, block by block, in Hoefsmit's
seminormal form:

- Young's rational form `young k q = (dY q)⁻¹ • youngP_k`, and `youngInv k = young k − (q − q⁻¹)`;
- `bondP`, the polynomial matrix `dB · B`, with the product identity checked over any commutative
  ring (`bondProdP`) and the cubic as a polynomial matrix identity (`bondP_cubic`);
- `young_bondCubic : BondCubic x (young 2 * youngInv 3 * young 1 * youngInv 2)` over R, q > 1;
- the orthogonal form `orth` (shared code with `tl_hecke_block_lean_gen.py`) and
  `orth_bondCubic`, the cubic on the corpus's own matrices.

Every entry is checked in Lean by `ring` or `linear_combination`. No number is read.

Usage: PYTHONPATH=tools/pyhecke/python python3 bond_cubic_h5_lean_gen.py [--check]
"""
from __future__ import annotations

import sys
from pathlib import Path

import sympy as sp

sys.path.insert(0, str(Path(__file__).resolve().parent))

import tl_hecke_block_lean_gen as TB  # noqa: E402

Y, H = TB.Y, TB.H
q = Y.q
L, mat, OPTS = Y.L, Y.mat, TB.OPTS
OUTDIR = TB.OUTDIR
HC = TB.HC
SHAPES = {"311": (3, 1, 1), "221": (2, 2, 1), "2111": (2, 1, 1, 1)}
# (3,1,1) is too large to do directly (the direct proof needs over 13 GB). There the bond is
# conjugated by c = s1 s2 s3 s4 to the same word in s1, s2, s3, which is sparse and of half the
# degree; the conjugation needs only the braid relations.
CONJ = {"311"}

# Cofactors for the scalar step (computed once with sympy.reduced; see `cofactors`).
SY = sp.symbols("s D qi a3 a2 a1 d")


def cofactors():
    s, D, qi, a3, a2, a1, d = SY
    G = s**3 * a3 - (-(1 + (q - qi)**2) * s**2 * a2 + (1 + (q - qi)**2) * s * a1 + d)
    hP = q**2 * a3 + (q**2 + (q**2 - 1)**2) * D * a2 - (q**2 + (q**2 - 1)**2) * D**2 * a1 - q**2 * D**3 * d
    Q, r = sp.reduced(sp.expand(G - s**3 * qi**2 * hP), [s * D - 1, q * qi - 1], s, qi, D, q, a3, a2, a1, d)
    assert sp.expand(r) == 0
    return Q


def lean_of(e, n):
    s, D, qi, a3, a2, a1, d = SY
    sub = {s: sp.Symbol("SS"), D: sp.Symbol("DD"), qi: sp.Symbol("QI"), a3: sp.Symbol("A3"),
           a2: sp.Symbol("A2"), a1: sp.Symbol("A1"), d: sp.Symbol("DL")}
    t = L(sp.factor(e.subs(sub)))
    for k, v in (("SS", "(dB q)⁻¹"), ("DD", "dB q"), ("QI", "q⁻¹"), ("A3", "(bondP q ^ 3) i j"),
                 ("A2", "(bondP q ^ 2) i j"), ("A1", "bondP q i j"),
                 ("DL", f"(1 : Matrix (Fin {n}) (Fin {n}) ℝ) i j")):
        t = t.replace(k, v)
    return t


def conj_section(K, Mn, title):
    """`c = σ₁σ₂σ₃σ₄` conjugates the shifted bond to the bond, from the braid relations."""
    t = []
    for k in range(K):
        t.append(f"theorem young_def_{k + 1} (q : ℝ) : young {k} q = (dY q)⁻¹ • youngP_{k + 1} q := rfl\n")
    for i in range(1, K):
        t.append(f"""theorem young_braid_{i} (q : ℝ) :
    young {i - 1} q * young {i} q * young {i - 1} q = young {i} q * young {i - 1} q * young {i} q := by
  rw [young_def_{i}, young_def_{i + 1}]
  simp only [Matrix.smul_mul, Matrix.mul_smul, smul_smul]
  rw [braidP_{i}]
""")
    for i, j in ((1, 3), (1, 4), (2, 4)):
        t.append(f"""theorem young_comm_{i}{j} (q : ℝ) : young {i - 1} q * young {j - 1} q = young {j - 1} q * young {i - 1} q := by
  rw [young_def_{i}, young_def_{j}]
  simp only [Matrix.smul_mul, Matrix.mul_smul, smul_smul]
  rw [commP_{i}{j}]
""")
    for k in range(K):
        for nme, lhs, rws in (("young_quad", f"young {k} q * youngInv {k} q", f"quadP_{k + 1}"),
                              ("young_quad'", f"youngInv {k} q * young {k} q", f"quadP'_{k + 1}")):
            t.append(OPTS + f"""theorem {nme}_{k + 1} (q : ℝ) (hq : 1 < q) : {lhs} = 1 := by
  have hq0 : q ≠ 0 := by positivity
  have hY := dY_ne_zero q hq
  rw [young_eq_{k + 1} q hq, youngInv_eq_{k + 1} q hq, Matrix.smul_mul, Matrix.mul_smul, smul_smul,
    {rws}, smul_smul]
  convert one_smul ℝ (1 : {Mn} ℝ) using 2
  field_simp
""")
    t.append(f"""/-- The shift `c = σ₁σ₂σ₃σ₄`. -/
noncomputable def shiftC (q : ℝ) : {Mn} ℝ := young 0 q * young 1 q * young 2 q * young 3 q

/-- `c⁻¹ = σ₄⁻¹σ₃⁻¹σ₂⁻¹σ₁⁻¹`. -/
noncomputable def shiftCInv (q : ℝ) : {Mn} ℝ :=
  youngInv 3 q * youngInv 2 q * youngInv 1 q * youngInv 0 q

theorem shiftC_mul_inv (q : ℝ) (hq : 1 < q) : shiftC q * shiftCInv q = 1 :=
  mul4_inv (young_quad_1 q hq) (young_quad_2 q hq) (young_quad_3 q hq) (young_quad_4 q hq)

theorem shiftC_inv_mul (q : ℝ) (hq : 1 < q) : shiftCInv q * shiftC q = 1 :=
  inv4_mul (young_quad'_1 q hq) (young_quad'_2 q hq) (young_quad'_3 q hq) (young_quad'_4 q hq)

theorem shift_1 (q : ℝ) : shiftC q * young 0 q = young 1 q * shiftC q :=
  shift_one (young_comm_13 q).symm (young_comm_14 q).symm (young_braid_1 q)

theorem shift_2 (q : ℝ) : shiftC q * young 1 q = young 2 q * shiftC q :=
  shift_two (young_comm_13 q) (young_comm_24 q).symm (young_braid_2 q)

theorem shift_3 (q : ℝ) : shiftC q * young 2 q = young 3 q * shiftC q :=
  shift_three (young_comm_14 q) (young_comm_24 q) (young_braid_3 q)
""")
    for k in (1, 2, 3):
        t.append(f"""theorem shiftInv_{k} (q : ℝ) : shiftC q * youngInv {k - 1} q = youngInv {k} q * shiftC q := by
  rw [youngInv, youngInv, mul_sub, shift_{k} q, sub_mul, Matrix.mul_smul, Matrix.smul_mul, mul_one,
    one_mul]
""")
    t.append(f"""/-- **The bond cubic on `{title}`**, in Young's form: `c` conjugates the shifted bond to it. -/
theorem young_bondCubic (q : ℝ) (hq : 1 < q) : BondCubic ((q - q⁻¹) ^ 2) (youngBond q) := by
  have h : shiftC q * (young 1 q * youngInv 2 q * young 0 q * youngInv 1 q) =
      (young 2 q * youngInv 3 q * young 1 q * youngInv 2 q) * shiftC q :=
    intertwine_mul (intertwine_mul (intertwine_mul (shift_2 q) (shiftInv_3 q)) (shift_1 q))
      (shiftInv_2 q)
  exact bondCubic_of_intertwine one_ne_zero (by rw [one_smul]; exact shiftC_mul_inv q hq) h
    (young_bond0_cubic q hq)
""")
    return "\n".join(t)


def render(tag):
    shape = SHAPES[tag]
    N = sum(shape)
    K = N - 1
    Ms, dim, pairs = Y.young(shape)
    n = dim
    Mn = f"Matrix (Fin {n}) (Fin {n})"
    title = "(" + ",".join(str(p) for p in shape) + ")"
    h = q - 1 / q
    dY = sp.lcm([Y.poly_scale(Mk)[0] for Mk in Ms])
    YP = [(Mk * dY).applyfunc(lambda e: sp.expand(sp.cancel(e))) for Mk in Ms]
    c = q * dY
    QP = [(q * P).applyfunc(sp.expand) for P in YP]
    QI = [(q * P - dY * (q**2 - 1) * sp.eye(n)).applyfunc(sp.expand) for P in YP]
    I = sp.eye(n)
    conj = tag in CONJ
    ia, ib, ic, idd = (1, 2, 0, 1) if conj else (2, 3, 1, 2)
    B = (Ms[ia] * (Ms[ib] - h * I) * Ms[ic] * (Ms[idd] - h * I)).applyfunc(sp.cancel)
    dB = sp.factor(sp.lcm([sp.denom(sp.together(e)) for e in B if e != 0]))
    BP = (B * dB).applyfunc(lambda e: sp.expand(sp.cancel(e)))
    gB = sp.factor(sp.cancel(c**4 / dB))
    assert sp.denom(sp.together(gB)) == 1
    M1 = (QP[ia] * QI[ib]).applyfunc(sp.expand)
    M2 = (M1 * QP[ic]).applyfunc(sp.expand)
    assert (M2 * QI[idd] - gB * BP).applyfunc(sp.expand) == sp.zeros(n, n)
    A, Bq, C, D = ia + 1, ib + 1, ic + 1, idd + 1
    B2 = (BP * BP).applyfunc(sp.expand)
    B3 = (B2 * BP).applyfunc(sp.expand)
    x1 = q**2 + (q**2 - 1)**2
    Z = (q**2 * B3 + x1 * dB * B2 - x1 * dB**2 * BP - q**2 * dB**3 * I).applyfunc(sp.expand)
    assert Z == sp.zeros(n, n)

    ylist = ", ".join(f"youngP_{k + 1} q" for k in range(K))
    out = [f"""import QOU.MassTheory.HoefsmitOrth42
import QOU.MassTheory.HeckeTransport

/-!
# The bond cubic on the `H₅` block `{title}`, symbolically

The bond `B = σ₃σ₄⁻¹σ₂σ₃⁻¹` satisfies `B³ = −(1+x)B² + (1+x)B + 1`, `x = (q − q⁻¹)²`. On the two-row
blocks this is proved through Temperley–Lieb (`QOU.Mass.BondCubicTL`, `QOU.Mass.TLHecke*`). On
`{title}`, which is not two-row, it rested on a 300-digit numerical check. This file proves it
exactly.

`young k q = (dY q)⁻¹ • youngP_k` is Hoefsmit's seminormal `σ_{{k+1}}` in Young's rational
normalisation, on the corpus's standard tableaux, and `youngInv k = young k − (q − q⁻¹)`.
`bondP = dB · B` is a polynomial matrix: `bondProdP` is the product identity and `bondP_cubic` the
cubic, both polynomial and checked over any commutative ring. `young_bondCubic` is the cubic for
real `q > 1`, and `orth_bondCubic` carries it to Hoefsmit's orthogonal form `orth`, the corpus's
model (`computations/hoefsmit_mpmath.py`), along the diagonal `hoefsmitD`.

Generated by `computations/probes/bond_cubic_h5_lean_gen.py`. Nothing numerical enters.
-/

namespace QOU.Mass.BondCubicY{tag}

open QOU.Mass.HeckeTransport QOU.Mass.BondRecurrence
open QOU.Mass.HoefsmitOrth42 (hA hA' hB)

/-- The common denominator of the seminormal matrices. -/
def dY {{R : Type*}} [CommRing R] (q : R) : R := {L(dY)}

/-- The common denominator of the bond `B`. -/
def dB {{R : Type*}} [CommRing R] (q : R) : R := {L(dB)}

/-- `(q · dY)⁴ / dB`, a polynomial. -/
def gB {{R : Type*}} [CommRing R] (q : R) : R := {L(gB)}

variable {{R : Type*}} [CommRing R]

theorem gB_mul_dB (q : R) : gB q * dB q = (q * dY q) ^ 4 := by
  simp only [gB, dB, dY]; ring
"""]
    for k in range(K):
        out.append(f"set_option maxHeartbeats 8000000 in\nset_option maxRecDepth 100000 in\n/-- `dY · σ_{k + 1}` in the seminormal model. -/\n"
                   f"def youngP_{k + 1} (q : R) : {Mn} R :=\n  {mat(YP[k], n)}\n")
    for k in range(K):
        out.append(f"/-- `q · dY · σ_{k + 1}`. -/\ndef QP_{k + 1} (q : R) : {Mn} R := q • youngP_{k + 1} q\n")
        out.append(f"/-- `q · dY · σ_{k + 1}⁻¹`. -/\ndef QI_{k + 1} (q : R) : {Mn} R :=\n"
                   f"  q • youngP_{k + 1} q - (dY q * (q ^ 2 - 1)) • 1\n")
    for nme, M in (("bondM1", M1), ("bondM2", M2)):
        out.append(f"set_option maxHeartbeats 8000000 in\nset_option maxRecDepth 100000 in\n/-- An intermediate product. -/\n"
                   f"def {nme} (q : R) : {Mn} R :=\n  {mat(M, n)}\n")
    out.append(f"set_option maxHeartbeats 8000000 in\nset_option maxRecDepth 100000 in\n/-- `dB · B`, a polynomial matrix. -/\n"
               f"def bondP (q : R) : {Mn} R :=\n  {mat(BP, n)}\n")
    for nme, M in (("bondP2", B2), ("bondP3", B3)):
        out.append(f"set_option maxHeartbeats 8000000 in\nset_option maxRecDepth 100000 in\n/-- A power of `bondP`. -/\n"
                   f"def {nme} (q : R) : {Mn} R :=\n  {mat(M, n)}\n")
    tac = ("  ext a b; fin_cases a <;> fin_cases b <;>\n"
           "    simp [Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] <;> ring\n")
    steps = [("bondM1_eq", f"QP_{A} q * QI_{Bq} q = bondM1 q", f"QP_{A}, QI_{Bq}, youngP_{A}, youngP_{Bq}, dY, bondM1"),
             ("bondM2_eq", f"bondM1 q * QP_{C} q = bondM2 q", f"QP_{C}, youngP_{C}, bondM1, bondM2"),
             ("bondM3_eq", f"bondM2 q * QI_{D} q = gB q • bondP q", f"QI_{D}, youngP_{D}, dY, gB, bondM2, bondP"),
             ("bondP2_eq", "bondP q ^ 2 = bondP2 q", "sq, bondP, bondP2"),
             ("bondP3_eq", "bondP q ^ 3 = bondP3 q", "pow_succ, sq, bondP, bondP3")]
    for nme, stmt, unf in steps:
        if nme == "bondP3_eq":
            out.append(OPTS + f"theorem {nme} (q : R) : {stmt} := by\n"
                       f"  rw [pow_succ, bondP2_eq]\n  simp only [bondP, bondP2, bondP3]\n" + tac)
        else:
            out.append(OPTS + f"theorem {nme} (q : R) : {stmt} := by\n  simp only [{unf}]\n" + tac)
    if conj:
        for i in range(1, K):
            lhs = (YP[i - 1] * YP[i] * YP[i - 1]).applyfunc(sp.expand)
            assert lhs == (YP[i] * YP[i - 1] * YP[i]).applyfunc(sp.expand)
            out.append(OPTS + f"theorem braidP_{i} (q : R) : youngP_{i} q * youngP_{i + 1} q * youngP_{i} q =\n"
                       f"    youngP_{i + 1} q * youngP_{i} q * youngP_{i + 1} q := by\n"
                       f"  simp only [youngP_{i}, youngP_{i + 1}]\n" + tac)
        for i, j in ((1, 3), (1, 4), (2, 4)):
            assert (YP[i - 1] * YP[j - 1] - YP[j - 1] * YP[i - 1]).applyfunc(sp.expand) == sp.zeros(n, n)
            out.append(OPTS + f"theorem commP_{i}{j} (q : R) : youngP_{i} q * youngP_{j} q = "
                       f"youngP_{j} q * youngP_{i} q := by\n"
                       f"  simp only [youngP_{i}, youngP_{j}]\n" + tac)
        for k in range(1, K + 1):
            assert (QP[k - 1] * QI[k - 1] - c**2 * I).applyfunc(sp.expand) == sp.zeros(n, n)
            assert (QI[k - 1] * QP[k - 1] - c**2 * I).applyfunc(sp.expand) == sp.zeros(n, n)
            for nme, lhs in (("quadP", f"QP_{k} q * QI_{k} q"), ("quadP'", f"QI_{k} q * QP_{k} q")):
                out.append(OPTS + f"theorem {nme}_{k} (q : R) : {lhs} = (q * dY q) ^ 2 • (1 : {Mn} R) := by\n"
                           f"  simp only [QP_{k}, QI_{k}, youngP_{k}, dY]\n" + tac)
    out.append(OPTS + f"""/-- **The bond product**, polynomially. -/
theorem bondProdP (q : R) : QP_{A} q * QI_{Bq} q * QP_{C} q * QI_{D} q = gB q • bondP q := by
  rw [bondM1_eq, bondM2_eq, bondM3_eq]

""" + OPTS + f"""/-- **The bond cubic**, polynomially: `q²P³ + (q² + (q²−1)²)·dB·P² − (q² + (q²−1)²)·dB²·P − q²dB³ = 0`. -/
theorem bondP_cubic (q : R) :
    q ^ 2 • bondP q ^ 3 + ((q ^ 2 + (q ^ 2 - 1) ^ 2) * dB q) • bondP q ^ 2 -
      ((q ^ 2 + (q ^ 2 - 1) ^ 2) * dB q ^ 2) • bondP q - (q ^ 2 * dB q ^ 3) • (1 : {Mn} R) = 0 := by
  rw [bondP3_eq, bondP2_eq]
  simp only [bondP, bondP2, bondP3, dB]
{tac}
/-! ### Over `ℝ`, `q > 1` -/

/-- Hoefsmit's seminormal `σ_{{k+1}}` on `{title}`, Young's normalisation. -/
noncomputable def young (k : Fin {K}) (q : ℝ) : {Mn} ℝ :=
  (dY q)⁻¹ • ![{ylist}] k

/-- `σ_{{k+1}}⁻¹ = σ_{{k+1}} − (q − q⁻¹)`. -/
noncomputable def youngInv (k : Fin {K}) (q : ℝ) : {Mn} ℝ := young k q - (q - q⁻¹) • 1

/-- The bond `σ₃σ₄⁻¹σ₂σ₃⁻¹` on `{title}`. -/
noncomputable def youngBond (q : ℝ) : {Mn} ℝ := young 2 q * youngInv 3 q * young 1 q * youngInv 2 q
""")
    if conj:
        out.append(f"/-- The shifted bond `σ₂σ₃⁻¹σ₁σ₂⁻¹` on `{title}`. -/\nnoncomputable def youngBond0 (q : ℝ) : "
                   f"{Mn} ℝ :=\n  young 1 q * youngInv 2 q * young 0 q * youngInv 1 q\n")
    zY, zYn = TB.nz_facts([dY])
    zB, zBn = TB.nz_facts([dB])
    out.append(f"theorem dY_ne_zero (q : ℝ) (hq : 1 < q) : dY q ≠ 0 := by\n{zY}"
               f"  simp [dY, {', '.join(zYn)}]\n")
    out.append(f"theorem dB_ne_zero (q : ℝ) (hq : 1 < q) : dB q ≠ 0 := by\n{zB}"
               f"  simp [dB, {', '.join(zBn)}]\n")
    for k in (range(K) if conj else (1, 2, 3)):
        out.append(OPTS + f"""theorem young_eq_{k + 1} (q : ℝ) (hq : 1 < q) : young {k} q = (q * dY q)⁻¹ • QP_{k + 1} q := by
  have hq0 : q ≠ 0 := by positivity
  have hY := dY_ne_zero q hq
  simp only [young, QP_{k + 1}, Matrix.cons_val, smul_smul]
  congr 1; field_simp
  all_goals ring

""" + OPTS + f"""theorem youngInv_eq_{k + 1} (q : ℝ) (hq : 1 < q) :
    youngInv {k} q = (q * dY q)⁻¹ • QI_{k + 1} q := by
  have hq0 : q ≠ 0 := by positivity
  have hY := dY_ne_zero q hq
  have e : (q * dY q)⁻¹ * (dY q * (q ^ 2 - 1)) = q - q⁻¹ := by
    field_simp
    all_goals ring
  rw [youngInv, young_eq_{k + 1} q hq, QI_{k + 1}, QP_{k + 1}, smul_sub, smul_smul, smul_smul, e]
""")
    Q = cofactors()
    chunk = (OPTS + f"""theorem youngBond_eq (q : ℝ) (hq : 1 < q) : youngBond q = (dB q)⁻¹ • bondP q := by
  have hq0 : q ≠ 0 := by positivity
  have hY := dY_ne_zero q hq
  have hdB := dB_ne_zero q hq
  rw [youngBond, young_eq_3 q hq, youngInv_eq_4 q hq, young_eq_2 q hq, youngInv_eq_3 q hq]
  simp only [Matrix.smul_mul, Matrix.mul_smul, smul_smul]
  rw [bondProdP, smul_smul]
  congr 1
  rw [show gB q = (q * dY q) ^ 4 * (dB q)⁻¹ by rw [← gB_mul_dB q, mul_inv_cancel_right₀ hdB]]
  field_simp
  all_goals ring

""" + OPTS + f"""
/-- **The bond cubic on `{title}`**, in Young's form. -/
theorem young_bondCubic (q : ℝ) (hq : 1 < q) : BondCubic ((q - q⁻¹) ^ 2) (youngBond q) := by
  have hq0 : q ≠ 0 := by positivity
  have hdB := dB_ne_zero q hq
  have hs : (dB q)⁻¹ * dB q = 1 := inv_mul_cancel₀ hdB
  have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  have hP := bondP_cubic q
  unfold BondCubic
  rw [youngBond_eq q hq]
  simp only [smul_pow]
  ext i j
  have h := congrFun (congrFun hP i) j
  simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul,
    Matrix.zero_apply] at h ⊢
  linear_combination ((dB q)⁻¹ ^ 3 * q⁻¹ ^ 2) * h + ({lean_of(Q[0], n)}) * hs +
    ({lean_of(Q[1], n)}) * hqq
""")
    if conj:
        chunk = (chunk.replace("youngBond_eq", "youngBond0_eq")
                 .replace("theorem young_bondCubic", "theorem young_bond0_cubic")
                 .replace("(youngBond q)", "(youngBond0 q)")
                 .replace("youngBond q = (dB", "youngBond0 q = (dB")
                 .replace("rw [youngBond, young_eq_3 q hq, youngInv_eq_4 q hq, young_eq_2 q hq, youngInv_eq_3 q hq]",
                          f"rw [youngBond0, young_eq_{A} q hq, youngInv_eq_{Bq} q hq, young_eq_{C} q hq, "
                          f"youngInv_eq_{D} q hq]")
                 .replace("in Young's form. -/", "shifted to `σ₂σ₃⁻¹σ₁σ₂⁻¹`, in Young's form. -/"))
    out.append(chunk)
    if conj:
        out.append(conj_section(K, Mn, title))
    out += TB.orth_section(shape, N, K, n, pairs, YP, Mn, title)
    ocases = "\n".join(f"  · exact orth_intertwine_{k + 1} q hq" for k in range(K))
    out.append(f"""/-- `σ_{{k+1}}⁻¹` in the orthogonal form. -/
noncomputable def orthInv (k : Fin {K}) (q : ℝ) : {Mn} ℝ := orth k q - (q - q⁻¹) • 1

theorem orth_sigma (q : ℝ) (hq : 1 < q) (k : Fin {K}) :
    hoefsmitD q * young k q = orth k q * hoefsmitD q := by
  fin_cases k
{ocases}

theorem orth_sigmaInv (q : ℝ) (hq : 1 < q) (k : Fin {K}) :
    hoefsmitD q * youngInv k q = orthInv k q * hoefsmitD q := by
  rw [youngInv, orthInv, mul_sub, orth_sigma q hq k, sub_mul, Matrix.mul_smul, Matrix.smul_mul,
    mul_one, one_mul]

/-- **The bond cubic on `{title}`, in the corpus's orthogonal form.** -/
theorem orth_bondCubic (q : ℝ) (hq : 1 < q) :
    BondCubic ((q - q⁻¹) ^ 2) (orth 2 q * orthInv 3 q * orth 1 q * orthInv 2 q) := by
  have h : hoefsmitD q * youngBond q =
      (orth 2 q * orthInv 3 q * orth 1 q * orthInv 2 q) * hoefsmitD q :=
    intertwine_mul (intertwine_mul (intertwine_mul (orth_sigma q hq 2) (orth_sigmaInv q hq 3))
      (orth_sigma q hq 1)) (orth_sigmaInv q hq 2)
  exact bondCubic_of_intertwine one_ne_zero (by rw [one_smul]; exact hoefsmitD_mul_inv q hq) h
    (young_bondCubic q hq)

end QOU.Mass.BondCubicY{tag}
""")
    src = "\n".join(out)
    marker = "/-! ### Over `ℝ`, `q > 1` -/"
    head, tail = src.split(marker)
    imports, rest = head.split("\n/-!", 1)
    poly = (imports + f"""
/-!
# The bond cubic on the `H₅` block `{title}`: the polynomial identities

The commutative-ring half of `QOU.Mass.BondCubicY{tag}`, split off so that each file stays within
a modest memory budget. See that file for the statement and the method.

Generated by `computations/probes/bond_cubic_h5_lean_gen.py`. Nothing numerical enters.
-/
""" + rest.split("-/", 1)[1] + f"end QOU.Mass.BondCubicY{tag}\n")
    poly = (poly.replace("import QOU.MassTheory.HoefsmitOrth42\n", "", 1)
            .replace("open QOU.Mass.HoefsmitOrth42 (hA hA' hB)\n", "", 1))
    pre = "\n/-!" + rest.split("-/", 1)[0] + "-/\n"
    opens = rest.split("-/", 1)[1].split("/-- The common denominator")[0]
    main_src = (imports.replace("import QOU.MassTheory.HoefsmitOrth42\n",
                                f"import QOU.MassTheory.BondCubicY{tag}Poly\nimport QOU.MassTheory.HoefsmitOrth42\n")
                + pre + opens + marker + tail)
    return poly, main_src


def main():
    tags = [a for a in sys.argv[1:] if not a.startswith("--")] or list(SHAPES)
    bad = 0
    for tag in tags:
        poly, main_ = render(tag)
        for out, src in ((OUTDIR / f"BondCubicY{tag}Poly.lean", poly),
                         (HC.CORE / f"HeckeBlockBondCubicY{tag}.lean", TB.open_shared(HC.to_core(main_)))):
            if "--check" in sys.argv:
                ok = out.exists() and out.read_text() == src
                print(out.name, "is current" if ok else "is STALE")
                bad += not ok
            else:
                out.write_text(src)
                print("wrote", out)
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
