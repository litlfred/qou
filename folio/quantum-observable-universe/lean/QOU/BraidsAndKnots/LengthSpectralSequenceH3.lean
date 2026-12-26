import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Fin

/-!
# The length spectral sequence of `H₃(q)`: degree-one row degenerates exactly at `E₅`

LaTeX label: `prop:gb-spectral-sequence` (Example; beans `qou-533j`, `qou-6qbv`).
Companion of `LengthSpectralSequenceH2Obstruction` (the `n = 2` case).

**Setting.** `prop:gb-spectral-sequence` filters the Hochschild cochains of
`H_n(R, q)` by Coxeter length: the elementary cochain
`T_{w₁} ⊗ ⋯ ⊗ T_{w_k} ↦ T_v` has weight `Σ ℓ(wᵢ) − ℓ(v)`, and `F^p` is the
span of the elementary cochains of weight `≥ p`. The Hochschild differential
preserves `F^p`, its weight-`0` part is the differential of the nil-Coxeter
algebra `NC_n = gr_L H_n`, so `E₁ = HH(NC_n)`. A class of `E₁^{p,1}`
represented by a weight-`p` cocycle `D₀` lies in `Z_r` (survives to `E_r`)
when some cochain `c` with weight-`p` part `D₀` and all other parts of weight
`> p` has `d c ∈ F^{p+r}`; it is then killed by `d_r` exactly when it lies in
`Z_r` but not in `Z_{r+1}`.

**This file (`n = 3`, all over a commutative ring, no `decide` on data).**
`H₃` is written in the standard basis `T_e, T₁, T₂, T₂T₁, T₁T₂, T_{w₀}`
(indices `0, …, 5`, lengths `0, 1, 1, 2, 2, 3`), with `h = q − q⁻¹` and
`T_s² = h T_s + 1`. A `1`-cochain is its matrix `c w v` (coefficient of `T_v`
in `c(T_w)`), and `d1` is the Hochschild differential
`(d c)(x, y) = x c(y) − c(xy) + c(x) y`.

1. `E₁^{*,1}` is spanned by two classes (`nc_cocycle_classification`,
   `nc_classes_independent`): the length derivation `L(T_w) = ℓ(w) T_w`
   (weight `0`) and `δ(T₁) = δ(T₂) = T_{w₀}` (weight `−2`), after inverting `2`.
2. `L` survives to `E₂` (`lenClass_survivesTo_E2`; the correction is
   `−(h/2)` times the Bruhat lower-cover map) and not to `E₃` unless
   `a (h² + 4) = 0` (`lenClass_not_survivesTo_E3`). So `d₁ L = 0`, `d₂ L ≠ 0`.
3. `δ` survives to `E₄` (`w0Class_survivesTo_E4`) and not to `E₅` unless
   `2 a (h² + 3)(h² + 4) = 0` (`w0Class_not_survivesTo_E5`). So
   `d₁ = d₂ = d₃ = 0` on `δ` and `d₄ δ ≠ 0`.
4. Neither class is ever a boundary (`lenClass_not_boundary`,
   `w0Class_not_boundary`), so each dies only by the differential it supports.

Here `h² + 4 = [2]_q²` and `h² + 3 = [3]_q` (`q² + 1 + q⁻²`): the degeneration
page is `E₅` exactly when `2 [2]_q [3]_q ≠ 0`, which holds over `ℚ(q)`
(`h3_degree_one_row`). At a primitive cube or sixth root of unity
(`[3]_q = 0`) the class `δ` survives to `E₅`. The degree-`2` row
(`E₁^{*,2}` of weight `2`, dimension `2`, spanned by `d₂ L` and `d₄ δ`; proved in
`LengthSpectralSequenceH3Degree2`) and the `n = 4` pages (`d₂`, `d₆`)
are computed exactly in
`computations/probes/gb_spectral_sequence_generic_exact_probe.py`; the
statement that `L` dies by `d₂` holds for every `n`
(`lengthClass_dies_any_n`).

The coefficient table is the regular representation of `H₃` from
`computations/probes/gb_spectral_sequence_generic_exact_probe.py`;
`computations/probes/gb_spectral_sequence_h3_lean_certificates.py` recomputes
the witnesses and the obstruction polynomials and prints the
`linear_combination` coefficients (`--lean`). The lifting witness
`2L − hB` (`B` = Bruhat lower covers) also lies in `Z₂` for `n = 2, 4, 5`
(checked there at one rational `h`; not proved here for general `n`).
-/

namespace QOU.BraidKnot.LengthSpectralSequence

/-! ## Every `n`: the length class dies by `d₂` -/

/-- **`d₂` kills the length class, every `n`.** Let `A` be an `R`-algebra
containing `T = T_s` with `T² = hT + 1` and `1, T` linearly independent
(true in `H_n(R, q)` for every `n ≥ 2` and every simple reflection `s`). Let
`c` be a `1`-cochain with weight-`0` part `a·L` and corrections of weight
`≥ 1`; on `1` and `T` this says exactly `c 1 = 0` and `c T = a T + b·1`. If
`d c ∈ F³`, then its `(T, T)` entry vanishes (all its components have weight
`2 − ℓ(v) ≤ 2`), and then `a (h² + 4) = 0`. -/
-- Ref: [weibel1994] §5.4–5.5 (spectral sequence of a filtered complex); [geckpfeiffer2000] §4.4
theorem lengthClass_dies_any_n {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (h a b : R) (T : A) (c : A →ₗ[R] A)
    (hT : T * T = h • T + 1)
    (hind : LinearIndependent R ![(1 : A), T])
    (hc1 : c 1 = 0) (hcT : c T = a • T + b • (1 : A))
    (hdc : T * c T - c (T * T) + c T * T = 0) :
    a * (h ^ 2 + 4) = 0 := by
  have e : T * c T - c (T * T) + c T * T = (2 * a - h * b) • (1 : A) + (a * h + 2 * b) • T := by
    rw [hT, map_add, c.map_smul, hc1, hcT]
    simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, one_mul, hT]
    module
  rw [e] at hdc
  rw [LinearIndependent.pair_iff] at hind
  have key := hind _ _ hdc
  linear_combination h * key.2 + 2 * key.1

/-! ## `n = 3`: the Hecke algebra `H₃` in coordinates -/

namespace H3

variable {R : Type*} [CommRing R]

/-- Coxeter length of the basis `T_e, T₁, T₂, T₂T₁, T₁T₂, T_{w₀}`. -/
def len : Fin 6 → ℤ := ![0, 1, 1, 2, 2, 3]

/-- Structure constants of `H₃(R, q)`: `heckeTbl h x y v` is the coefficient
of `T_v` in `T_x T_y`, with `h = q − q⁻¹` and `T_s² = h T_s + 1`. -/
def heckeTbl (h : R) : Fin 6 → Fin 6 → Fin 6 → R :=
  ![![![1, 0, 0, 0, 0, 0], ![0, 1, 0, 0, 0, 0], ![0, 0, 1, 0, 0, 0], ![0, 0, 0, 1, 0, 0], ![0, 0, 0, 0, 1, 0], ![0, 0, 0, 0, 0, 1]],
    ![![0, 1, 0, 0, 0, 0], ![1, h, 0, 0, 0, 0], ![0, 0, 0, 0, 1, 0], ![0, 0, 0, 0, 0, 1], ![0, 0, 1, 0, h, 0], ![0, 0, 0, 1, 0, h]],
    ![![0, 0, 1, 0, 0, 0], ![0, 0, 0, 1, 0, 0], ![1, 0, h, 0, 0, 0], ![0, 1, 0, h, 0, 0], ![0, 0, 0, 0, 0, 1], ![0, 0, 0, 0, 1, h]],
    ![![0, 0, 0, 1, 0, 0], ![0, 0, 1, h, 0, 0], ![0, 0, 0, 0, 0, 1], ![0, 0, 0, 0, 1, h], ![1, 0, h, 0, 0, h], ![0, 1, 0, h, h, h^2]],
    ![![0, 0, 0, 0, 1, 0], ![0, 0, 0, 0, 0, 1], ![0, 1, 0, 0, h, 0], ![1, h, 0, 0, 0, h], ![0, 0, 0, 1, 0, h], ![0, 0, 1, h, h, h^2]],
    ![![0, 0, 0, 0, 0, 1], ![0, 0, 0, 0, 1, h], ![0, 0, 0, 1, 0, h], ![0, 0, 1, h, h, h^2], ![0, 1, 0, h, h, h^2], ![1, h, h, h^2, h^2, h^3 + h]]]

/-- Structure constants of the nil-Coxeter algebra `NC₃ = gr_L H₃`: the
length-additive part of `heckeTbl`. -/
def ncTbl : Fin 6 → Fin 6 → Fin 6 → R :=
  ![![![1, 0, 0, 0, 0, 0], ![0, 1, 0, 0, 0, 0], ![0, 0, 1, 0, 0, 0], ![0, 0, 0, 1, 0, 0], ![0, 0, 0, 0, 1, 0], ![0, 0, 0, 0, 0, 1]],
    ![![0, 1, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 1, 0], ![0, 0, 0, 0, 0, 1], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0]],
    ![![0, 0, 1, 0, 0, 0], ![0, 0, 0, 1, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 1], ![0, 0, 0, 0, 0, 0]],
    ![![0, 0, 0, 1, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 1], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0]],
    ![![0, 0, 0, 0, 1, 0], ![0, 0, 0, 0, 0, 1], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0]],
    ![![0, 0, 0, 0, 0, 1], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0]]]

/-- Hochschild differential on `1`-cochains (matrices `c w v`):
`(d c)(x, y) = x c(y) − c(xy) + c(x) y`, coefficient of `T_v`. -/
def d1 (T : Fin 6 → Fin 6 → Fin 6 → R) (c : Fin 6 → Fin 6 → R) (x y v : Fin 6) : R :=
  ∑ z, T x z v * c y z - ∑ u, T x y u * c u v + ∑ z, c x z * T z y v

/-- Hochschild differential on `0`-cochains: `(d x)(T_w) = T_w x − x T_w`. -/
def d0 (T : Fin 6 → Fin 6 → Fin 6 → R) (x : Fin 6 → R) (w v : Fin 6) : R :=
  ∑ y, T w y v * x y - ∑ y, x y * T y w v

/-- The length derivation `L(T_w) = ℓ(w) T_w` (weight `0`). -/
def lenDer : Fin 6 → Fin 6 → R := ![![0, 0, 0, 0, 0, 0], ![0, 1, 0, 0, 0, 0], ![0, 0, 1, 0, 0, 0], ![0, 0, 0, 2, 0, 0], ![0, 0, 0, 0, 2, 0], ![0, 0, 0, 0, 0, 3]]

/-- The weight-`(−2)` derivation `δ(T₁) = δ(T₂) = T_{w₀}`, zero on the other basis vectors. -/
def w0Der : Fin 6 → Fin 6 → R := ![![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 1], ![0, 0, 0, 0, 0, 1], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 0, 0]]

/-- `c` has weight-`p` part `a • D` and every other part of weight `> p`. -/
def LeadingPart (p : ℤ) (D : Fin 6 → Fin 6 → R) (a : R) (c : Fin 6 → Fin 6 → R) : Prop :=
  ∀ w v, len w - len v ≤ p → c w v = a * D w v

/-- A `2`-cochain lies in `F^p`: its components of weight `< p` vanish. -/
def InF2 (p : ℤ) (z : Fin 6 → Fin 6 → Fin 6 → R) : Prop :=
  ∀ x y v, len x + len y - len v < p → z x y v = 0

/-- The class `a • D` of `E₁^{p,1}` lies in `Z_r`, i.e. survives to `E_r`. -/
def SurvivesTo (h : R) (p : ℤ) (D : Fin 6 → Fin 6 → R) (a : R) (r : ℕ) : Prop :=
  ∃ c, LeadingPart p D a c ∧ InF2 (p + r) (d1 (heckeTbl h) c)

/-- Lifting witness for `2a • L`: `2a L − a h B`, `B` the Bruhat lower-cover map. -/
def witL (h a : R) : Fin 6 → Fin 6 → R := ![![0, 0, 0, 0, 0, 0], ![-a*h, 2*a, 0, 0, 0, 0], ![-a*h, 0, 2*a, 0, 0, 0], ![0, -a*h, -a*h, 4*a, 0, 0], ![0, -a*h, -a*h, 0, 4*a, 0], ![0, 0, 0, -a*h, -a*h, 6*a]]

/-- Lifting witness for `a • δ` through weight `< 2`. -/
def witD (h a : R) : Fin 6 → Fin 6 → R := ![![0, 0, 0, 0, 0, 0], ![0, 0, -a, 0, -a*h, a], ![0, -a, 0, -2*a*h, a*h, a], ![0, -a*h, -3*a*h, -2*a*h^2, 2*a, 2*a*h], ![0, -2*a*h, 0, 2*a, 0, 0], ![0, 0, 0, 2*a*h, 0, 0]]

/-! ### The length class: `d₁ = 0`, `d₂ ≠ 0` -/

set_option maxHeartbeats 0 in
theorem lenClass_survivesTo_E2 (h a : R) : SurvivesTo h 0 lenDer (2 * a) 2 := by
  refine ⟨witL h a, ?_, ?_⟩
  · intro w v hw
    fin_cases w <;> fin_cases v <;> simp [Fin.reduceFinMk, Fin.isValue, len, witL, lenDer] at hw ⊢ <;> ring
  · intro x y v hw
    fin_cases x <;> fin_cases y <;> fin_cases v <;>
      simp only [Fin.reduceFinMk, Fin.isValue, len, d1, heckeTbl, witL, Fin.sum_univ_six, Matrix.cons_val] at hw ⊢ <;>
      first | ring1 | (norm_num at hw)

theorem lenClass_not_survivesTo_E3 (h a : R) (c : Fin 6 → Fin 6 → R)
    (hc : LeadingPart 0 lenDer a c) (hd : InF2 3 (d1 (heckeTbl h) c)) :
    a * (h ^ 2 + 4) = 0 := by
  have e0 := hd 1 1 0 (by decide)
  have e1 := hd 1 1 1 (by decide)
  have f0 := hc 0 0 (by decide)
  have f1 := hc 0 1 (by decide)
  have f2 := hc 1 1 (by decide)
  simp only [d1, heckeTbl, lenDer, Fin.sum_univ_six, Matrix.cons_val] at e0 e1 f0 f1 f2
  linear_combination (2) * e0 + (h) * e1 + (2) * f0 + (h) * f1 + (-h^2 - 4) * f2

/-! ### The `T_{w₀}` class: `d₁ = d₂ = d₃ = 0`, `d₄ ≠ 0` -/

set_option maxHeartbeats 0 in
theorem w0Class_survivesTo_E4 (h a : R) : SurvivesTo h (-2) w0Der a 4 := by
  refine ⟨witD h a, ?_, ?_⟩
  · intro w v hw
    fin_cases w <;> fin_cases v <;> simp [Fin.reduceFinMk, Fin.isValue, len, witD, w0Der] at hw ⊢
  · intro x y v hw
    fin_cases x <;> fin_cases y <;> fin_cases v <;>
      simp only [Fin.reduceFinMk, Fin.isValue, len, d1, heckeTbl, witD, Fin.sum_univ_six, Matrix.cons_val] at hw ⊢ <;>
      first | ring1 | (norm_num at hw)

theorem w0Class_not_survivesTo_E5 (h a : R) (c : Fin 6 → Fin 6 → R)
    (hc : LeadingPart (-2) w0Der a c) (hd : InF2 3 (d1 (heckeTbl h) c)) :
    a * (2 * (h ^ 2 + 3) * (h ^ 2 + 4)) = 0 := by
  have e0 := hd 0 0 0 (by decide)
  have e1 := hd 0 0 2 (by decide)
  have e2 := hd 1 1 2 (by decide)
  have e3 := hd 1 1 3 (by decide)
  have e4 := hd 1 2 3 (by decide)
  have e5 := hd 1 3 1 (by decide)
  have e6 := hd 2 1 0 (by decide)
  have e7 := hd 2 1 1 (by decide)
  have e8 := hd 2 2 0 (by decide)
  have e9 := hd 2 2 2 (by decide)
  have e10 := hd 2 2 3 (by decide)
  have e11 := hd 2 4 1 (by decide)
  have f0 := hc 0 3 (by decide)
  have f1 := hc 1 5 (by decide)
  have f2 := hc 2 5 (by decide)
  simp only [d1, heckeTbl, w0Der, Fin.sum_univ_six, Matrix.cons_val] at e0 e1 e2 e3 e4 e5 e6 e7 e8 e9 e10 e11 f0 f1 f2
  linear_combination (-h^2) * e0 + (h^3 + 6*h) * e1 + (h^3 + 4*h) * e2 + (h^4 + 6*h^2 + 8) * e3 + (h^2 + 4) * e4 + (-h^2 - 4) * e5 + (-h^2 - 4) * e6 + (-h^3 - 4*h) * e7 + (-h^2) * e8 + (2*h) * e9 + (h^4 + 5*h^2 + 4) * e10 + (h^2 + 4) * e11 + (2*h^4 + 11*h^2 + 12) * f0 + (-h^4 - 7*h^2 - 12) * f1 + (-h^4 - 7*h^2 - 12) * f2

/-! ### Neither class is a boundary -/

theorem lenClass_not_boundary (h a : R) (x : Fin 6 → R)
    (hb : LeadingPart 0 lenDer a (d0 (heckeTbl h) x)) : a = 0 := by
  have e := hb 1 1 (by decide)
  simp only [d0, heckeTbl, lenDer, Fin.sum_univ_six, Matrix.cons_val] at e
  linear_combination -e

theorem w0Class_not_boundary (h a : R) (x : Fin 6 → R)
    (hb : LeadingPart (-2) w0Der a (d0 (heckeTbl h) x)) : 2 * a = 0 := by
  have e1 := hb 1 5 (by decide)
  have e2 := hb 2 5 (by decide)
  simp only [d0, heckeTbl, w0Der, Fin.sum_univ_six, Matrix.cons_val] at e1 e2
  linear_combination -e1 - e2

/-! ### `E₁^{*,1} = HH¹(NC₃)` is spanned by `L` and `δ` -/

set_option maxHeartbeats 0 in
theorem lenDer_nc_cocycle (x y v : Fin 6) : d1 (ncTbl (R := R)) lenDer x y v = 0 := by
  fin_cases x <;> fin_cases y <;> fin_cases v <;>
    simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, lenDer, Fin.sum_univ_six, Matrix.cons_val] <;> ring

set_option maxHeartbeats 0 in
theorem w0Der_nc_cocycle (x y v : Fin 6) : d1 (ncTbl (R := R)) w0Der x y v = 0 := by
  fin_cases x <;> fin_cases y <;> fin_cases v <;>
    simp only [Fin.reduceFinMk, Fin.isValue, d1, ncTbl, w0Der, Fin.sum_univ_six, Matrix.cons_val] <;> ring

set_option linter.unusedSimpArgs false in
/-- Every `NC₃` `1`-cocycle is, after doubling, `α L + β δ` plus a coboundary. -/
theorem nc_cocycle_classification (c : Fin 6 → Fin 6 → R)
    (hz : ∀ x y v, d1 ncTbl c x y v = 0) :
    ∀ w v, 2 * c w v = (2 * c 1 1) * lenDer w v + (c 1 5 + c 2 5) * w0Der w v
      + d0 ncTbl ![0, -2 * c 2 4, -2 * c 2 4 - 2 * c 4 5, c 1 5 - c 2 5, 0, 0] w v := by
  intro w v
  fin_cases w <;> fin_cases v
  · have z0 := hz 0 0 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (2) * z0
  · have z0 := hz 0 0 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (2) * z0
  · have z0 := hz 0 0 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (2) * z0
  · have z0 := hz 0 0 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (2) * z0
  · have z0 := hz 0 0 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (2) * z0
  · have z0 := hz 0 0 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (2) * z0
  · have z0 := hz 1 1 1
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (1) * z0
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, heckeTbl, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at ⊢
    ring
  · have z0 := hz 1 1 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (2) * z0
  · have z0 := hz 1 2 5; have z1 := hz 2 2 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (2) * z0 + (-2) * z1
  · have z0 := hz 1 1 5; have z1 := hz 1 2 5; have z2 := hz 2 2 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 ⊢
    linear_combination (2) * z0 + (-2) * z1 + (2) * z2
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, heckeTbl, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at ⊢
    ring
  · have z0 := hz 2 2 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (1) * z0
  · have z0 := hz 2 2 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (2) * z0
  · have z0 := hz 1 2 4; have z1 := hz 1 3 5; have z2 := hz 2 1 3; have z3 := hz 2 4 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 ⊢
    linear_combination (2) * z0 + (-2) * z1 + (-2) * z2 + (2) * z3
  · have z0 := hz 2 2 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (2) * z0
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, heckeTbl, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at ⊢
    ring
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, heckeTbl, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at ⊢
    ring
  · have z0 := hz 2 1 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-2) * z0
  · have z0 := hz 2 1 1; have z1 := hz 2 2 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-2) * z0 + (1) * z1
  · have z0 := hz 1 1 1; have z1 := hz 2 1 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (1) * z0 + (-2) * z1
  · have z0 := hz 1 2 4; have z1 := hz 1 3 5; have z2 := hz 2 1 3; have z3 := hz 2 4 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 ⊢
    linear_combination (2) * z0 + (-2) * z1 + (-4) * z2 + (2) * z3
  · have z0 := hz 2 1 4
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-2) * z0
  · have z0 := hz 1 1 5; have z1 := hz 1 2 5; have z2 := hz 2 1 5; have z3 := hz 2 2 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 ⊢
    linear_combination (2) * z0 + (-2) * z1 + (-2) * z2 + (2) * z3
  · have z0 := hz 1 2 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-2) * z0
  · have z0 := hz 1 2 1; have z1 := hz 2 2 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-2) * z0 + (1) * z1
  · have z0 := hz 1 1 1; have z1 := hz 1 2 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (1) * z0 + (-2) * z1
  · have z0 := hz 1 2 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-2) * z0
  · have z0 := hz 1 3 5; have z1 := hz 2 1 3; have z2 := hz 2 4 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 ⊢
    linear_combination (-2) * z0 + (-2) * z1 + (2) * z2
  · simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, heckeTbl, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at ⊢
    ring
  · have z0 := hz 1 3 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-2) * z0
  · have z0 := hz 1 3 1; have z1 := hz 2 1 0
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (-2) * z0 + (-2) * z1
  · have z0 := hz 1 3 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 ⊢
    linear_combination (-2) * z0
  · have z0 := hz 1 1 1; have z1 := hz 1 3 3
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 ⊢
    linear_combination (1) * z0 + (-2) * z1
  · have z0 := hz 1 1 1; have z1 := hz 1 3 4; have z2 := hz 2 1 2
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 ⊢
    linear_combination (1) * z0 + (-2) * z1 + (-2) * z2
  · have z0 := hz 1 2 4; have z1 := hz 1 3 5; have z2 := hz 2 1 3; have z3 := hz 2 4 5
    simp only [Fin.reduceFinMk, Fin.isValue, d1, d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at z0 z1 z2 z3 ⊢
    linear_combination (2) * z0 + (-4) * z1 + (-4) * z2 + (2) * z3

/-- `L` and `δ` are independent modulo `NC₃` coboundaries (after inverting `2`). -/
theorem nc_classes_independent (α β : R) (x : Fin 6 → R)
    (hb : ∀ w v, α * lenDer w v + β * w0Der w v = d0 ncTbl x w v) :
    α = 0 ∧ 2 * β = 0 := by
  have e0 := hb 1 1
  have e1 := hb 1 5
  have e2 := hb 2 5
  simp only [d0, ncTbl, lenDer, w0Der, Fin.sum_univ_six, Matrix.cons_val] at e0 e1 e2
  exact ⟨by linear_combination e0, by linear_combination e1 + e2⟩

/-! ### Summary over a field -/

/-- **Degree-one row of the length spectral sequence of `H₃`.** Over an integral
domain in which `2` is invertible (`2 t = 1`), with `h² + 3 ≠ 0` and `h² + 4 ≠ 0` (for example `ℚ(q)`,
`h = q − q⁻¹`): `E₁^{*,1}` is spanned by `L` (weight `0`) and `δ`
(weight `−2`); `L` lies in `Z₂ \ Z₃` and `δ` in `Z₄ \ Z₅`, and neither is
a boundary. Hence `d₂ L ≠ 0`, `d₄ δ ≠ 0`, every other differential out of
`E^{*,1}` vanishes, and `E₅^{*,1} = E_∞^{*,1} = 0`. -/
theorem h3_degree_one_row {K : Type*} [CommRing K] [IsDomain K] (h : K) (t : K) (ht : 2 * t = 1)
    (h3 : h ^ 2 + 3 ≠ 0) (h4 : h ^ 2 + 4 ≠ 0) :
    (∀ c : Fin 6 → Fin 6 → K, (∀ x y v, d1 ncTbl c x y v = 0) →
      ∃ α β : K, ∃ x : Fin 6 → K, ∀ w v, c w v = α * lenDer w v + β * w0Der w v + d0 ncTbl x w v) ∧
    (∀ (α β : K) (x : Fin 6 → K),
      (∀ w v, α * lenDer w v + β * w0Der w v = d0 ncTbl x w v) → α = 0 ∧ β = 0) ∧
    (∀ a : K, SurvivesTo h 0 lenDer a 2) ∧
    (∀ a : K, SurvivesTo h 0 lenDer a 3 → a = 0) ∧
    (∀ a : K, SurvivesTo h (-2) w0Der a 4) ∧
    (∀ a : K, SurvivesTo h (-2) w0Der a 5 → a = 0) ∧
    (∀ (a : K) (x : Fin 6 → K), LeadingPart 0 lenDer a (d0 (heckeTbl h) x) → a = 0) ∧
    (∀ (a : K) (x : Fin 6 → K), LeadingPart (-2) w0Der a (d0 (heckeTbl h) x) → a = 0) := by
  have h2 : (2 : K) ≠ 0 := fun h0 => by simp [h0] at ht
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro c hz
    set u : Fin 6 → K := ![0, -2 * c 2 4, -2 * c 2 4 - 2 * c 4 5, c 1 5 - c 2 5, 0, 0] with hu
    refine ⟨c 1 1, (c 1 5 + c 2 5) * t, fun i => u i * t, ?_⟩
    intro w v
    have e := nc_cocycle_classification c hz w v
    have hd : d0 ncTbl (fun i => u i * t) w v = d0 ncTbl u w v * t := by
      simp only [d0, Fin.sum_univ_six]; ring
    rw [hd]
    linear_combination t * e - (c w v - c 1 1 * lenDer w v) * ht
  · intro α β x hb
    obtain ⟨hα, hβ⟩ := nc_classes_independent α β x hb
    exact ⟨hα, (mul_eq_zero.mp hβ).resolve_left h2⟩
  · intro a
    have := lenClass_survivesTo_E2 h (a * t)
    rwa [show 2 * (a * t) = a by linear_combination a * ht] at this
  · rintro a ⟨c, hc, hd⟩
    have := lenClass_not_survivesTo_E3 h a c hc (by
      intro x y v hw; exact hd x y v (by push_cast at hw ⊢; linarith))
    exact (mul_eq_zero.mp this).resolve_right h4
  · exact fun a => w0Class_survivesTo_E4 h a
  · rintro a ⟨c, hc, hd⟩
    have := w0Class_not_survivesTo_E5 h a c hc (by
      intro x y v hw; exact hd x y v (by push_cast at hw ⊢; linarith))
    rcases mul_eq_zero.mp this with h0 | h0
    · exact h0
    · exfalso
      exact mul_ne_zero (mul_ne_zero h2 h3) h4 h0
  · exact fun a x hb => lenClass_not_boundary h a x hb
  · intro a x hb
    exact (mul_eq_zero.mp (w0Class_not_boundary h a x hb)).resolve_left h2

/-! ### The `T_{w₀}` class survives forever exactly at special `q`

In the length spectral sequence of the Hecke algebra `H₃` (generic parameter `h = q^{1/2} − q^{−1/2}`),
the weight-`(−2)` class `δ` (`δ(T₁) = δ(T₂) = T_{w₀}`) survives to `E₄`
(`w0Class_survivesTo_E4`), and a representative reaching `E₅` forces
`2 a (h² + 3)(h² + 4) = 0` (`w0Class_not_survivesTo_E5`). Since every component of a Hochschild
`2`-cochain of `H₃` has weight at most `6`, reaching `E₉` means being an honest cocycle, so `E₅`
is already `E_∞` for this class.

**Theorem (`w0Class_survives_forever_special`).** The obstruction is sharp:

* if `h² + 3 = 0` (that is `[3]_q = 0`, since `[3]_q = h² + 3`), every `a • δ` lifts to a Hochschild cocycle of `H₃`;
* if `h² + 4 = 0` (that is `[2]_q² = 0`, since `[2]_q² = h² + 4`), every `2a • δ` lifts to a Hochschild cocycle.

The cocycles are explicit (`cocycle3`, `cocycle4`, found by exact linear algebra over `ℚ(h)`).
Together with `w0Class_not_survivesTo_E5`: over a field of characteristic `≠ 2`, the class `δ`
survives to `E_∞` exactly when `[2]_q [3]_q = 0`, the `n = 3` case of the special-`q` pattern
seen for `H₄` (`(h² + 2)(h² + 3)(h² + 4) = 0`).

-/

/-- A Hochschild cocycle with leading part `a • δ` when `h² + 3 = 0`. -/
def cocycle3 (h a : R) : Fin 6 → Fin 6 → R :=
  ![![0, 0, 0, 0, 0, 0], ![0, 0, -a, 0, -a*h, a], ![0, -a, 0, -2*a*h, a*h, a],
    ![-2*a, -a*h, -3*a*h, 6*a, 2*a, 2*a*h], ![-2*a, -2*a*h, 0, 2*a, 0, 0],
    ![-2*a*h, 3*a, 3*a, 2*a*h, 0, 0]]

/-- A Hochschild cocycle with leading part `2b • δ` when `h² + 4 = 0`. -/
def cocycle4 (h b : R) : Fin 6 → Fin 6 → R :=
  ![![0, 0, 0, 0, 0, 0], ![b*h, -2*b, -2*b, -2*b*h, 0, 2*b], ![b*h, -2*b, -2*b, -3*b*h, b*h, 2*b],
    ![-4*b, -3*b*h, -4*b*h, 16*b, 4*b, 5*b*h], ![-4*b, -b*h, 0, 4*b, -8*b, -b*h],
    ![-3*b*h, 6*b, 6*b, 6*b*h, 0, -6*b]]

/-- Reduce powers of `h` modulo `h² = s`. -/
private theorem pow_red {h s : R} (hh : h ^ 2 = s) :
    h ^ 3 = s * h ∧ h ^ 4 = s * s := by
  refine ⟨?_, ?_⟩
  · rw [pow_succ, hh]
  · rw [show (4 : ℕ) = 2 + 2 from rfl, pow_add, hh]

set_option maxHeartbeats 0 in
/-- **The `T_{w₀}` class survives to `E_∞` at `[3]_q = 0` and (doubled) at `[2]_q = 0`.**
Every weight of a `2`-cochain is below `7 = −2 + 9`, so `SurvivesTo … 9` says the
representative is an honest Hochschild cocycle. -/
theorem w0Class_survives_forever_special (h : R) :
    (h ^ 2 + 3 = 0 → ∀ a, SurvivesTo h (-2) w0Der a 9) ∧
      (h ^ 2 + 4 = 0 → ∀ b, SurvivesTo h (-2) w0Der (2 * b) 9) := by
  refine ⟨fun hh a => ⟨cocycle3 h a, ?_, ?_⟩, fun hh b => ⟨cocycle4 h b, ?_, ?_⟩⟩
  · intro w v hw
    fin_cases w <;> fin_cases v <;> simp [Fin.reduceFinMk, Fin.isValue, len, cocycle3, w0Der] at hw ⊢
  · have h2 : h ^ 2 = -3 := by linear_combination hh
    obtain ⟨h3, h4⟩ := pow_red h2
    intro x y v _
    fin_cases x <;> fin_cases y <;> fin_cases v <;>
      simp only [Fin.reduceFinMk, Fin.isValue, d1, heckeTbl, cocycle3, Fin.sum_univ_six,
        Matrix.cons_val] <;>
      first | ring1 | (ring_nf; simp only [h2, h3, h4]; ring1)
  · intro w v hw
    fin_cases w <;> fin_cases v <;> simp [Fin.reduceFinMk, Fin.isValue, len, cocycle4, w0Der] at hw ⊢
  · have h2 : h ^ 2 = -4 := by linear_combination hh
    obtain ⟨h3, h4⟩ := pow_red h2
    intro x y v _
    fin_cases x <;> fin_cases y <;> fin_cases v <;>
      simp only [Fin.reduceFinMk, Fin.isValue, d1, heckeTbl, cocycle4, Fin.sum_univ_six,
        Matrix.cons_val] <;>
      first | ring1 | (ring_nf; simp only [h2, h3, h4]; ring1)

end H3

end QOU.BraidKnot.LengthSpectralSequence
