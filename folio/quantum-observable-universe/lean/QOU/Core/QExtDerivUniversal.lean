import QOU.Core.Instanton
import Mathlib.CategoryTheory.Preadditive.Basic
import Mathlib.CategoryTheory.Linear.Basic
import Mathlib.Algebra.Category.ModuleCat.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic

/-!
# QOU.QExtDeriv — the categorical `q`-exterior derivative by its universal property

Serves `prop:categorical-q-ext-deriv-exists`,
`prop:categorical-q-ext-deriv-unique` and `prop:categorical-dq-squared`.

## What was vacuous, and what replaces it

`QOU.CategoricalQExtDeriv.exists` showed only that the structure is inhabited
(by `d = 𝟙`, `q = 1`), and `.unique` only showed structure eta. Neither touches
the content of the two blocks, which is a *universal property*: given `d`, an
idempotent `π_V`, and `q⁻¹`, the morphism `d_q` is the one and only `D` whose
horizontal component is `q⁻¹` times that of `d` and whose vertical component is
that of `d`.

This file proves that property, ring-first: over an arbitrary commutative ring
`R`, in an arbitrary `R`-linear preadditive category, with `q`'s inverse carried
as data (`q * qinv = 1`) and no division, field or `ℝ` anywhere.

## Composition order

Lean's `≫` is diagrammatic: `f ≫ g` is the paper's `g ∘ f`. The paper's
`π_V ∘ d` ("project the *output* of `d`") is therefore `d ≫ πV`, and the paper's
`T_q ∘ d` is `d ≫ T_q`. This file uses that order throughout (`dq`).

`QOU.CategoricalQExtDeriv.dq` in `Instanton.lean` is, since the owner's
decision of 2026-12-07 ("Flip order and repoint both"), the paper's order
`qinv • d + (1 - qinv) • (d ≫ πV)`; `categoricalQExtDeriv_dq_eq` records that it
is `dq` here, by `rfl`. Before that it was `qinv • d + (1 - qinv) • (πV ≫ d)`,
the paper's `d ∘ π_V` — projection of the *input* — which is a different
morphism in general. That operator is kept here as `dqSource`, as
documentation of the convention: `dq_sub_dqSource` computes the difference
exactly, `(1 - qinv) • (d ≫ πV - πV ≫ d)`; `dqSource_universal_iff` shows the
input-order morphism satisfies the paper's two uniqueness conditions iff that
difference vanishes; and `dqSource_ne_dq_example` exhibits a concrete case
(`ℤ`-modules, `ℤ²`, `q = -1`) in which the two orders give different morphisms.

## The two blocks

`QOU.CategoricalQExtDeriv.exists_universal` and
`QOU.CategoricalQExtDeriv.unique_universal` (end of file) state the content of
`prop:categorical-q-ext-deriv-exists` / `-unique` for a bundled
`CategoricalQExtDeriv`, using its own `proj_V_idem`, and
`QOU.CategoricalQExtDeriv.universal_iff` gives the iff form.

## Proved

* `horiz` lemmas: `πH + πV = 𝟙`, `πH ≫ πV = 0`, `πV ≫ πH = 0`, `πH` idempotent.
* Existence + uniqueness (`dq_universal`, `existsUnique_dq`) for `d : X ⟶ Y`
  with `πV` idempotent on the target. Invertibility of `q` is not needed for
  this part, and is not assumed.
* Factorisation `dq = d ≫ T_q`, `T_q = qinv • πH + πV` (`dq_eq_comp_twist`), and
  `T_q` invertible with inverse `q • πH + πV` (`twistIso`).
* The square, for an endomorphism with `d ≫ d = 0`:
  `dq ≫ dq = (1 - qinv) • (d ≫ πV ≫ d ≫ T_q)` (`dq_comp_dq`), and
  `dq ≫ dq = 0 ↔ (1 - qinv) • (d ≫ πV ≫ d) = 0` (`dq_sq_eq_zero_iff`).
  Classical limit `qinv = 1` as a corollary, including the statement of
  `QOU.dq_sq_eq_zero_of_scalar_one` for commutative `R`
  (`dq_sq_eq_zero_of_scalar_one'`).

## Not proved

* The paper's non-vanishing statement `d_q² α = q⁻¹(1 − q⁻¹) ω_V ∧_q [ξ, α]`.
  Nothing here identifies `d ≫ πV ≫ d` with a Lie derivative / bracket term;
  the criterion above is in terms of `d ≫ πV ≫ d` only.
* That `πV` is the specific contact projection `Θ_A ∧ ι_ξ`, or that the hom
  spaces are the graded pieces `Ωᵏ(A)`; both are parameters here.
-/

open CategoryTheory CategoryTheory.Limits

namespace QOU.QExtDeriv

universe u v w

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C]
  [Linear R C]

section Projections

variable {Y : C} (πV : Y ⟶ Y)

/-- The horizontal projection `π_H = 𝟙 − π_V`. -/
def horiz : Y ⟶ Y := 𝟙 Y - πV

theorem horiz_add_vert : horiz πV + πV = 𝟙 Y := by
  simp [horiz]

variable {πV}

theorem horiz_comp_vert (h : πV ≫ πV = πV) : horiz πV ≫ πV = 0 := by
  simp [horiz, Preadditive.sub_comp, h]

theorem vert_comp_horiz (h : πV ≫ πV = πV) : πV ≫ horiz πV = 0 := by
  simp [horiz, Preadditive.comp_sub, h]

theorem horiz_idem (h : πV ≫ πV = πV) : horiz πV ≫ horiz πV = horiz πV := by
  conv_lhs => rw [show horiz πV ≫ horiz πV = horiz πV ≫ (𝟙 Y - πV) from rfl]
  rw [Preadditive.comp_sub, horiz_comp_vert h, Category.comp_id, sub_zero]

end Projections

section Universal

variable {X Y : C}

/-- The `q`-exterior derivative in the paper's order:
    `d_q = q⁻¹ d + (1 − q⁻¹) π_V ∘ d`, written diagrammatically. -/
def dq (qinv : R) (d : X ⟶ Y) (πV : Y ⟶ Y) : X ⟶ Y :=
  qinv • d + (1 - qinv) • (d ≫ πV)

variable {qinv : R} {d : X ⟶ Y} {πV : Y ⟶ Y}

/-- Condition 2 of the uniqueness block holds for `d_q`. -/
theorem dq_comp_vert (h : πV ≫ πV = πV) : dq qinv d πV ≫ πV = d ≫ πV := by
  simp only [dq, Preadditive.add_comp, Linear.smul_comp, Category.assoc, h]
  rw [← add_smul]; simp

/-- Condition 1 of the uniqueness block holds for `d_q`. -/
theorem dq_comp_horiz (h : πV ≫ πV = πV) :
    dq qinv d πV ≫ horiz πV = qinv • (d ≫ horiz πV) := by
  simp only [horiz, Preadditive.comp_sub, Category.comp_id, dq_comp_vert h]
  simp only [dq, smul_sub, sub_smul, one_smul]
  abel

/-- **Existence** (`prop:categorical-q-ext-deriv-exists`): for an idempotent
    `π_V`, `d_q` satisfies both component conditions,
    (1) `π_H ∘ d_q = q⁻¹ π_H ∘ d` and (2) `π_V ∘ d_q = π_V ∘ d`.
    Both use `π_V ∘ π_V = π_V`: without it the vertical part of
    `(1 − q⁻¹) π_V ∘ d` is `(1 − q⁻¹) π_V² ∘ d`, not `(1 − q⁻¹) π_V ∘ d`. -/
theorem dq_conditions (h : πV ≫ πV = πV) :
    dq qinv d πV ≫ horiz πV = qinv • (d ≫ horiz πV) ∧ dq qinv d πV ≫ πV = d ≫ πV :=
  ⟨dq_comp_horiz h, dq_comp_vert h⟩

/-- Any `D` with the two component conditions equals `d_q`. Uniqueness needs
    no idempotence: it uses only `π_H + π_V = 𝟙`. -/
theorem eq_dq_of {D : X ⟶ Y}
    (hH : D ≫ horiz πV = qinv • (d ≫ horiz πV)) (hV : D ≫ πV = d ≫ πV) :
    D = dq qinv d πV := by
  have hD : D = D ≫ horiz πV + D ≫ πV := by
    rw [← Preadditive.comp_add, horiz_add_vert, Category.comp_id]
  rw [hD, hH, hV]
  simp only [dq, horiz, Preadditive.comp_sub, Category.comp_id, smul_sub, sub_smul,
    one_smul]
  abel

/-- **Existence and uniqueness** (`prop:categorical-q-ext-deriv-exists`,
    `prop:categorical-q-ext-deriv-unique`): `D` satisfies
    `π_H ∘ D = q⁻¹ π_H ∘ d` and `π_V ∘ D = π_V ∘ d` iff `D = d_q`. -/
theorem dq_universal (h : πV ≫ πV = πV) (D : X ⟶ Y) :
    (D ≫ horiz πV = qinv • (d ≫ horiz πV) ∧ D ≫ πV = d ≫ πV) ↔ D = dq qinv d πV := by
  constructor
  · rintro ⟨hH, hV⟩; exact eq_dq_of hH hV
  · rintro rfl; exact ⟨dq_comp_horiz h, dq_comp_vert h⟩

theorem existsUnique_dq (h : πV ≫ πV = πV) :
    ∃! D : X ⟶ Y, D ≫ horiz πV = qinv • (d ≫ horiz πV) ∧ D ≫ πV = d ≫ πV :=
  ⟨dq qinv d πV, (dq_universal h _).2 rfl, fun D hD => (dq_universal h D).1 hD⟩

end Universal

section Twist

variable {X Y : C}

/-- `T_q = q⁻¹ π_H + π_V`. -/
def twist (qinv : R) (πV : Y ⟶ Y) : Y ⟶ Y := qinv • horiz πV + πV

/-- `T_q⁻¹ = q π_H + π_V` (it is `twist` at `q` in place of `q⁻¹`). -/
abbrev twistInv (q : R) (πV : Y ⟶ Y) : Y ⟶ Y := twist q πV

/-- **Factorisation** `d_q = T_q ∘ d`. No idempotence needed. -/
theorem dq_eq_comp_twist (qinv : R) (d : X ⟶ Y) (πV : Y ⟶ Y) :
    dq qinv d πV = d ≫ twist qinv πV := by
  simp only [dq, twist, horiz, Preadditive.comp_add, Linear.comp_smul,
    Preadditive.comp_sub, Category.comp_id, smul_sub, sub_smul, one_smul]
  abel

variable {πV : Y ⟶ Y}

/-- `twist a ≫ twist b = twist (a * b)` for an idempotent `πV`. -/
theorem twist_comp_twist (h : πV ≫ πV = πV) (a b : R) :
    twist a πV ≫ twist b πV = twist (a * b) πV := by
  simp only [twist, Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp,
    Linear.comp_smul, horiz_idem h, horiz_comp_vert h, vert_comp_horiz h, h, smul_smul,
    smul_zero, add_zero, zero_add]
  rw [mul_comm b a]

theorem twist_one : twist (1 : R) πV = 𝟙 Y := by
  simp [twist, horiz]

theorem twist_comp_twistInv (h : πV ≫ πV = πV) {q qinv : R} (hq : q * qinv = 1) :
    twist qinv πV ≫ twistInv q πV = 𝟙 Y := by
  rw [twistInv, twist_comp_twist h, mul_comm, hq, twist_one]

theorem twistInv_comp_twist (h : πV ≫ πV = πV) {q qinv : R} (hq : q * qinv = 1) :
    twistInv q πV ≫ twist qinv πV = 𝟙 Y := by
  rw [twistInv, twist_comp_twist h, hq, twist_one]

/-- `T_q` as an isomorphism, inverse `q π_H + π_V`. -/
@[simps]
def twistIso (h : πV ≫ πV = πV) {q qinv : R} (hq : q * qinv = 1) : Y ≅ Y where
  hom := twist qinv πV
  inv := twistInv q πV
  hom_inv_id := twist_comp_twistInv h hq
  inv_hom_id := twistInv_comp_twist h hq

/-- `d` is recovered from `d_q`: `d = T_q⁻¹ ∘ d_q`. -/
theorem dq_comp_twistInv (h : πV ≫ πV = πV) {q qinv : R} (hq : q * qinv = 1)
    (d : X ⟶ Y) : dq qinv d πV ≫ twistInv q πV = d := by
  rw [dq_eq_comp_twist, Category.assoc, twist_comp_twistInv h hq, Category.comp_id]

end Twist

section Square

variable {X : C} {d πV : X ⟶ X} {qinv : R}

/-- **The square** (`prop:categorical-dq-squared`): if `d² = 0` then
    `d_q ≫ d_q = (1 − q⁻¹) • (d ≫ πV ≫ d ≫ T_q)`. No hypothesis on `πV`. -/
theorem dq_comp_dq (hd : d ≫ d = 0) :
    dq qinv d πV ≫ dq qinv d πV = (1 - qinv) • (d ≫ πV ≫ d ≫ twist qinv πV) := by
  have hT : twist qinv πV ≫ d = qinv • d + (1 - qinv) • (πV ≫ d) := by
    simp only [twist, horiz, Preadditive.add_comp, Linear.smul_comp, Preadditive.sub_comp,
      Category.id_comp, smul_sub, sub_smul, one_smul]
    abel
  rw [dq_eq_comp_twist, Category.assoc, ← Category.assoc (twist qinv πV) d, hT]
  simp only [Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp,
    Linear.comp_smul, Category.assoc, reassoc_of% hd, zero_comp, smul_zero, zero_add]

/-- `d_q² = 0` exactly when `(1 − q⁻¹) • (d ≫ πV ≫ d) = 0`, given `d² = 0`,
    `πV` idempotent and `q` invertible. -/
theorem dq_sq_eq_zero_iff (h : πV ≫ πV = πV) {q : R} (hq : q * qinv = 1)
    (hd : d ≫ d = 0) :
    dq qinv d πV ≫ dq qinv d πV = 0 ↔ (1 - qinv) • (d ≫ πV ≫ d) = 0 := by
  rw [dq_comp_dq hd]
  constructor
  · intro h0
    have := congrArg (· ≫ twistInv q πV) h0
    simp only [Linear.smul_comp, Category.assoc, twist_comp_twistInv h hq,
      Category.comp_id, zero_comp] at this
    exact this
  · intro h0
    have : (1 - qinv) • (d ≫ πV ≫ d ≫ twist qinv πV)
        = ((1 - qinv) • (d ≫ πV ≫ d)) ≫ twist qinv πV := by
      simp [Category.assoc]
    rw [this, h0, zero_comp]

/-- Classical limit: `q⁻¹ = 1` and `d² = 0` give `d_q² = 0`. -/
theorem dq_sq_eq_zero_of_qinv_one (hqinv : qinv = 1) (hd : d ≫ d = 0) :
    dq qinv d πV ≫ dq qinv d πV = 0 := by
  rw [dq_comp_dq hd, hqinv, sub_self, zero_smul]

end Square

section Order

variable {X : C}

/-- The input-projection operator `q⁻¹ d + (1 − q⁻¹) d ∘ π_V` (projection on
    the *source*). `Instanton.lean` called this `d_q` until the owner's
    2026-12-07 flip to the paper order; kept to document that convention. -/
def dqSource (qinv : R) (d πV : X ⟶ X) : X ⟶ X :=
  qinv • d + (1 - qinv) • (πV ≫ d)

theorem dq_sub_dqSource (qinv : R) (d πV : X ⟶ X) :
    dq qinv d πV - dqSource qinv d πV = (1 - qinv) • (d ≫ πV - πV ≫ d) := by
  simp only [dq, dqSource, smul_sub]; abel

theorem dq_eq_dqSource_iff (qinv : R) (d πV : X ⟶ X) :
    dq qinv d πV = dqSource qinv d πV ↔ (1 - qinv) • (d ≫ πV - πV ≫ d) = 0 := by
  rw [← dq_sub_dqSource, sub_eq_zero]

/-- The source-order morphism satisfies the paper's uniqueness conditions iff
    `(1 − q⁻¹) • [d, π_V] = 0`. -/
theorem dqSource_universal_iff {qinv : R} {d πV : X ⟶ X} (h : πV ≫ πV = πV) :
    (dqSource qinv d πV ≫ horiz πV = qinv • (d ≫ horiz πV)
        ∧ dqSource qinv d πV ≫ πV = d ≫ πV)
      ↔ (1 - qinv) • (d ≫ πV - πV ≫ d) = 0 := by
  rw [dq_universal h, eq_comm, dq_eq_dqSource_iff]

/-- `Instanton.lean`'s `d_q` is `dq` (paper order), by definition.

    Replaces `categoricalQExtDeriv_dq_eq_dqSource` (`cqd.dq = dqSource …`),
    which was `rfl` for the input-projection order and became false when
    `CategoricalQExtDeriv.dq` was flipped to the paper's order on 2026-12-07. -/
theorem categoricalQExtDeriv_dq_eq {C' : Type u} [Category.{v} C']
    [MonoidalCategory C'] [BraidedCategory C'] [Preadditive C']
    [Linear GroundRing.R_q C'] (cqd : CategoricalQExtDeriv C') :
    cqd.dq = dq cqd.qinv cqd.d_classical cqd.proj_V := rfl

/-- The **input-projection** operator built from a `CategoricalQExtDeriv`'s
    data (`dqSource`, what `Instanton.lean` called `d_q` before 2026-12-07)
    meets the paper's two uniqueness conditions iff
    `(1 − q⁻¹) • (d ≫ π_V − π_V ≫ d) = 0`. Since the flip, `cqd.dq` itself
    always meets them (`QOU.CategoricalQExtDeriv.dq_universal_conditions`). -/
theorem categoricalQExtDeriv_dq_universal_iff {C' : Type u} [Category.{v} C']
    [MonoidalCategory C'] [BraidedCategory C'] [Preadditive C']
    [Linear GroundRing.R_q C'] (cqd : CategoricalQExtDeriv C') :
    (dqSource cqd.qinv cqd.d_classical cqd.proj_V ≫ horiz cqd.proj_V
          = cqd.qinv • (cqd.d_classical ≫ horiz cqd.proj_V)
        ∧ dqSource cqd.qinv cqd.d_classical cqd.proj_V ≫ cqd.proj_V
          = cqd.d_classical ≫ cqd.proj_V)
      ↔ (1 - cqd.qinv) • (cqd.d_classical ≫ cqd.proj_V - cqd.proj_V ≫ cqd.d_classical)
          = 0 :=
  dqSource_universal_iff cqd.proj_V_idem

/-- At `q⁻¹ = 1` the two orders agree; this recovers the statement of
    `QOU.dq_sq_eq_zero_of_scalar_one` (source order) from `dq_comp_dq`,
    for commutative `R`. -/
theorem dq_sq_eq_zero_of_scalar_one' {d πV : X ⟶ X} (a : R) (ha : a = 1)
    (hd_sq : d ≫ d = 0) :
    (a • d + (1 - a) • (πV ≫ d)) ≫ (a • d + (1 - a) • (πV ≫ d)) = 0 := by
  have hsame : dqSource a d πV = dq a d πV :=
    ((dq_eq_dqSource_iff a d πV).2 (by rw [ha, sub_self, zero_smul])).symm
  change dqSource a d πV ≫ dqSource a d πV = 0
  rw [hsame]
  exact dq_sq_eq_zero_of_qinv_one ha hd_sq

end Order

section Example

/-- `ℤ²` as a `ℤ`-module. -/
abbrev Z2 : ModuleCat.{0} ℤ := ModuleCat.of ℤ (Fin 2 → ℤ)

/-- `d e₀ = 0`, `d e₁ = e₀` (matrix `!![0,1;0,0]`); `d ≫ d = 0`. -/
def exD : Z2 ⟶ Z2 := ModuleCat.ofHom (Matrix.mulVecLin !![(0 : ℤ), 1; 0, 0])

/-- Projection onto the `e₀` line (matrix `!![1,0;0,0]`), idempotent. -/
def exPV : Z2 ⟶ Z2 := ModuleCat.ofHom (Matrix.mulVecLin !![(1 : ℤ), 0; 0, 0])

theorem exD_comp_exD : exD ≫ exD = 0 := by
  ext v i
  fin_cases i <;> fin_cases v <;> simp [exD, Matrix.mulVec, dotProduct, Fin.sum_univ_two]

theorem exPV_idem : exPV ≫ exPV = exPV := by
  ext v i
  fin_cases i <;> fin_cases v <;> simp [exPV, Matrix.mulVec, dotProduct, Fin.sum_univ_two]

/-- **The two composition orders differ.** With `q = q⁻¹ = −1` (a unit of `ℤ`),
    the paper-order `d_q` and the `Instanton.lean`-order `d_q` are different
    morphisms `ℤ² ⟶ ℤ²`, although `d² = 0` and `π_V` is idempotent. -/
theorem dqSource_ne_dq_example : dqSource (-1 : ℤ) exD exPV ≠ dq (-1 : ℤ) exD exPV := by
  intro h
  have h2 := congrArg (fun f : Z2 ⟶ Z2 => f.hom (Pi.single 1 1) 0) h
  simp [dq, dqSource, exD, exPV, dotProduct, Fin.sum_univ_two] at h2

end Example

end QOU.QExtDeriv

/-! ## The universal property for a bundled `CategoricalQExtDeriv`

Cited by `prop:categorical-q-ext-deriv-exists` and
`prop:categorical-q-ext-deriv-unique` (owner card 2026-12-07). The two
conditions are the blocks' (1) `π_H ∘ D = q⁻¹ π_H ∘ d` and (2)
`π_V ∘ D = π_V ∘ d`, written diagrammatically. Idempotence of `π_V` is the
structure's own field `proj_V_idem`, so no hypothesis is added. What stays a
parameter: `π_V` is not constructed as `Θ_A ∧ ι_ξ`, and the source/target are
one object `A`, not the graded pieces `Ωᵏ(A)`. -/

namespace QOU.CategoricalQExtDeriv

open CategoryTheory

universe u v

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
  [Preadditive C] [Linear GroundRing.R_q C]

/-- `cqd.dq` satisfies the two component conditions. -/
theorem dq_universal_conditions (cqd : CategoricalQExtDeriv C) :
    cqd.dq ≫ QExtDeriv.horiz cqd.proj_V = cqd.qinv • (cqd.d_classical ≫ QExtDeriv.horiz cqd.proj_V)
      ∧ cqd.dq ≫ cqd.proj_V = cqd.d_classical ≫ cqd.proj_V :=
  (QExtDeriv.dq_universal cqd.proj_V_idem cqd.dq).2 (QExtDeriv.categoricalQExtDeriv_dq_eq cqd)

/-- **Existence** (`prop:categorical-q-ext-deriv-exists`): for every
    `CategoricalQExtDeriv`, some `D : A ⟶ A` has horizontal part `q⁻¹` times
    that of `d` and the same vertical part as `d` — namely `cqd.dq`. -/
theorem exists_universal (cqd : CategoricalQExtDeriv C) :
    ∃ D : cqd.frobHopf.obj ⟶ cqd.frobHopf.obj,
      D ≫ QExtDeriv.horiz cqd.proj_V = cqd.qinv • (cqd.d_classical ≫ QExtDeriv.horiz cqd.proj_V)
        ∧ D ≫ cqd.proj_V = cqd.d_classical ≫ cqd.proj_V :=
  ⟨cqd.dq, dq_universal_conditions cqd⟩

/-- **Uniqueness, iff form**: `D` satisfies the two conditions iff `D = cqd.dq`. -/
theorem universal_iff (cqd : CategoricalQExtDeriv C)
    (D : cqd.frobHopf.obj ⟶ cqd.frobHopf.obj) :
    (D ≫ QExtDeriv.horiz cqd.proj_V = cqd.qinv • (cqd.d_classical ≫ QExtDeriv.horiz cqd.proj_V)
        ∧ D ≫ cqd.proj_V = cqd.d_classical ≫ cqd.proj_V) ↔ D = cqd.dq := by
  rw [QExtDeriv.categoricalQExtDeriv_dq_eq]
  exact QExtDeriv.dq_universal cqd.proj_V_idem D

/-- **Uniqueness** (`prop:categorical-q-ext-deriv-unique`): `cqd.dq` is the
    unique `D` with the two conditions. -/
theorem unique_universal (cqd : CategoricalQExtDeriv C) :
    ∃! D : cqd.frobHopf.obj ⟶ cqd.frobHopf.obj,
      D ≫ QExtDeriv.horiz cqd.proj_V = cqd.qinv • (cqd.d_classical ≫ QExtDeriv.horiz cqd.proj_V)
        ∧ D ≫ cqd.proj_V = cqd.d_classical ≫ cqd.proj_V :=
  ⟨cqd.dq, dq_universal_conditions cqd, fun D hD => (universal_iff cqd D).1 hD⟩

omit [Linear GroundRing.R_q C] in
/-- `QExtDeriv.horiz` is `Instanton.lean`'s `proj_H`. -/
theorem horiz_eq_proj_H (cqd : CategoricalQExtDeriv C) :
    QExtDeriv.horiz cqd.proj_V = proj_H cqd := rfl

end QOU.CategoricalQExtDeriv
