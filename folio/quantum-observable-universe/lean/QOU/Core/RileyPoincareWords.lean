import QOU.Core.IdealGluingCycles
import QOU.Core.RileyIdealTriangulations
import QOU.Core.RileyKnotGroups
import Mathlib.Algebra.QuadraticAlgebra

/-!
# Riley's face pairings as words in `SL(2, R)`, over a commutative ring

The group-theoretic half of the `4₁` and `5₂` ideal triangulations of
`QOU.Core.RileyIdealTriangulations`, for any commutative ring `R` and any root `ω` of
`ω² + ω + 1` (resp. `u` of `u³ − u² + 2u − 1`):

* the face pairings `pairW41 ω i k`, `pairW52 u i k` are words in Riley's generators
  `X`, `Y(·)` of `SL(2, R)`, with the matrices `figPair`, `ftPair`;
* paired faces carry inverse pairings (`pairW41_partner`, `pairW52_partner`);
* every edge cycle has holonomy `1` in `SL(2, R)` (`figHol`, `ftHol`), using Riley's
  relation where needed;
* `X` and `Y` are closed-path holonomies (`figGens_mem`) or words in the pairings
  (`ftGens_mem`), so the pairings generate exactly Riley's image (`pairGroup₄₁`,
  `pairGroup₅₂`);
* the vertex vectors have the form `(z, 1)` or `(1, 0)`, the cusp potentials are units, and
  the `5₂` vertices `P₁ ≠ P₂` differ by a unit (`ftP_isUnit`).

Nothing here uses an order, a limit or a transcendental function. The archimedean layer
(`QOU.Archimedean.KnotComplementPoincare`) instantiates `R := ℂ` at Riley's complex roots.

-- Ref: [riley1972] (parabolic representations of two-bridge knot groups)
-- Ref: [riley1975] (a quadratic parabolic group; the figure-eight knot complement)
-- Ref: [ratcliffe] §11.2 (cycle conditions of Poincaré's polyhedron theorem)
-/

set_option linter.style.longLine false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace QOU.Core.RileyPoincareWords

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles
open QOU.Core.RileyParabolicRepresentation QOU.Core.RileyIdealTriangulations
open QOU.Core.RileyKnotGroups

variable {R : Type*} [CommRing R]

local notation "SL₂" => Matrix.SpecialLinearGroup (Fin 2) R

/-! ## §0 — inverses of the generators and the range of a holonomy -/

/-- `X⁻¹` in `SL(2, R)` with the explicit matrix `rileyXinv`. -/
def rXi : SL₂ := ⟨rileyXinv, by simp [rileyXinv, Matrix.det_fin_two]⟩

/-- `Y(u)⁻¹` in `SL(2, R)` with the explicit matrix `rileyYinv u`. -/
def rYi (u : R) : SL₂ := ⟨rileyYinv u, by simp [rileyYinv, Matrix.det_fin_two]⟩

theorem rXi_eq : (rXi : SL₂) = rX⁻¹ :=
  eq_inv_of_mul_eq_one_left (Subtype.ext rileyXinv_mul)

theorem rYi_eq (u : R) : rYi u = (rY u)⁻¹ :=
  eq_inv_of_mul_eq_one_left (Subtype.ext (rileyYinv_mul u))

/-- **The range of a Riley holonomy lies in any subgroup containing `X` and `Y(u)`.** -/
theorem range_toGroup_le {rels : Set (FreeGroup (Fin 2))} {u : R}
    (h : ∀ r ∈ rels, FreeGroup.lift (rileyGens u) r = 1) {K : Subgroup SL₂}
    (hX : rX ∈ K) (hY : rY u ∈ K) : (PresentedGroup.toGroup h).range ≤ K := by
  rintro _ ⟨g, rfl⟩
  have hg : g ∈ Subgroup.closure (Set.range (PresentedGroup.of (rels := rels))) := by
    rw [PresentedGroup.closure_range_of]; trivial
  induction hg using Subgroup.closure_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx
    rw [PresentedGroup.toGroup.of]
    fin_cases i
    · exact hX
    · exact hY
  | one => simp
  | mul a b _ _ ha hb => rw [map_mul]; exact K.mul_mem ha hb
  | inv a _ ha => rw [map_inv]; exact K.inv_mem ha

/-- A vertex vector of the form `(z, 1)` or `(1, 0)` determines the scalar. -/
theorem smul_cancel {v : Fin 2 → R} (hv : v = ptInf ∨ ∃ z, v = pt z) {c s : R}
    (h : c • v = s • v) : c = s := by
  rcases hv with rfl | ⟨z, rfl⟩
  · simpa [ptInf] using congrFun h 0
  · simpa [pt] using congrFun h 1

/-! ## §1 — `4₁` -/

/-- The `4₁` face-pairing elements: words in Riley's generators. -/
def pairW41 (ω : R) : Fin 2 → Fin 4 → SL₂ :=
  ![![rY ω * rXi, rXi * rY ω, rXi * rY ω * rXi, rXi],
    ![rYi ω * rX, rX, rX * rYi ω, rX * rYi ω * rX]]

section FigureEight

variable (ω : R)

theorem coe_pairW41 (i : Fin 2) (k : Fin 4) :
    ((pairW41 ω i k : SL₂) : Matrix (Fin 2) (Fin 2) R) = figPair ω i k := by
  fin_cases i <;> fin_cases k <;> rfl

theorem pairW41_0_0 : pairW41 ω 0 0 = rY ω * rXi := rfl
theorem pairW41_0_1 : pairW41 ω 0 1 = rXi * rY ω := rfl
theorem pairW41_0_2 : pairW41 ω 0 2 = rXi * rY ω * rXi := rfl
theorem pairW41_0_3 : pairW41 ω 0 3 = rXi := rfl
theorem pairW41_1_0 : pairW41 ω 1 0 = rYi ω * rX := rfl
theorem pairW41_1_1 : pairW41 ω 1 1 = rX := rfl
theorem pairW41_1_2 : pairW41 ω 1 2 = rX * rYi ω := rfl
theorem pairW41_1_3 : pairW41 ω 1 3 = rX * rYi ω * rX := rfl

theorem pairW41_mem {K : Subgroup SL₂} (hX : rX ∈ K) (hY : rY ω ∈ K) (i : Fin 2) (k : Fin 4) :
    pairW41 ω i k ∈ K := by
  have hXi : rXi ∈ K := (rXi_eq (R := R)) ▸ K.inv_mem hX
  have hYi : rYi ω ∈ K := (rYi_eq ω) ▸ K.inv_mem hY
  fin_cases i <;> fin_cases k
  · exact K.mul_mem hY hXi
  · exact K.mul_mem hXi hY
  · exact K.mul_mem (K.mul_mem hXi hY) hXi
  · exact hXi
  · exact K.mul_mem hYi hX
  · exact hX
  · exact K.mul_mem hX hYi
  · exact K.mul_mem (K.mul_mem hX hYi) hX

/-- **Paired faces carry inverse pairings.** -/
theorem pairW41_partner (i : Fin 2) (k : Fin 4) :
    pairW41 ω (figGluing.partner i k).1 (figGluing.partner i k).2 = (pairW41 ω i k)⁻¹ := by
  fin_cases i <;> fin_cases k
  · show pairW41 ω 1 2 = (pairW41 ω 0 0)⁻¹
    (simp only [pairW41_1_2, pairW41_0_0, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW41 ω 1 0 = (pairW41 ω 0 1)⁻¹
    (simp only [pairW41_1_0, pairW41_0_1, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW41 ω 1 3 = (pairW41 ω 0 2)⁻¹
    (simp only [pairW41_1_3, pairW41_0_2, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW41 ω 1 1 = (pairW41 ω 0 3)⁻¹
    (simp only [pairW41_1_1, pairW41_0_3, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW41 ω 0 1 = (pairW41 ω 1 0)⁻¹
    (simp only [pairW41_0_1, pairW41_1_0, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW41 ω 0 3 = (pairW41 ω 1 1)⁻¹
    (simp only [pairW41_0_3, pairW41_1_1, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW41 ω 0 0 = (pairW41 ω 1 2)⁻¹
    (simp only [pairW41_0_0, pairW41_1_2, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW41 ω 0 2 = (pairW41 ω 1 3)⁻¹
    (simp only [pairW41_0_2, pairW41_1_3, rXi_eq, rYi_eq, inv_one]) <;> group

/-- The pairing of a face, as a function of the face. -/
abbrev pairF41 : Fin 2 × Fin 4 → SL₂ := fun x => pairW41 ω x.1 x.2

variable {ω}

theorem figHol_0 (hω : ω ^ 2 + ω + 1 = 0) :
    cycleHol figGluing (pairF41 ω) (figReps 0) (figPeriod 0) = 1 := by
  rw [cycleHol_eq, show figPeriod 0 = 6 from rfl, figGluing_exits_0]
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, pairF41,
    pairW41_0_0, pairW41_1_3, pairW41_0_1, pairW41_1_2, pairW41_0_3, pairW41_1_0, rXi_eq, rYi_eq,
    inv_one, one_mul, mul_one]
  have hr := relator_eq_one (figureEight_relation_SL hω)
  calc _ = ((rY ω)⁻¹ * rX * (rY ω)⁻¹) * ((rX⁻¹ * rY ω * rX * (rY ω)⁻¹) * rX * (rX⁻¹ * rY ω * rX * (rY ω)⁻¹)⁻¹ * (rY ω)⁻¹)⁻¹ * ((rY ω)⁻¹ * rX * (rY ω)⁻¹)⁻¹ := by group
    _ = 1 := by rw [hr]; group

theorem figHol_1 : cycleHol figGluing (pairF41 ω) (figReps 1) (figPeriod 1) = 1 := by
  rw [cycleHol_eq, show figPeriod 1 = 6 from rfl, figGluing_exits_1]
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, pairF41,
    pairW41_0_0, pairW41_1_1, pairW41_0_2, pairW41_1_0, pairW41_0_3, pairW41_1_3, rXi_eq, rYi_eq,
    inv_one, one_mul, mul_one]
  group

theorem figHol_2 (hω : ω ^ 2 + ω + 1 = 0) :
    cycleHol figGluing (pairF41 ω) (figReps 2) (figPeriod 2) = 1 := by
  rw [cycleHol_eq, show figPeriod 2 = 6 from rfl, figGluing_exits_2]
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, pairF41,
    pairW41_0_0, pairW41_1_0, pairW41_0_2, pairW41_1_2, pairW41_0_1, pairW41_1_1, rXi_eq, rYi_eq,
    inv_one, one_mul, mul_one]
  have hr := relator_eq_one (figureEight_relation_SL hω)
  calc _ = (rY ω * rX * (rY ω)⁻¹ * rX⁻¹ * rY ω * rX⁻¹ * (rY ω)⁻¹ * rX) * ((rX⁻¹ * rY ω * rX * (rY ω)⁻¹) * rX * (rX⁻¹ * rY ω * rX * (rY ω)⁻¹)⁻¹ * (rY ω)⁻¹) * (rY ω * rX * (rY ω)⁻¹ * rX⁻¹ * rY ω * rX⁻¹ * (rY ω)⁻¹ * rX)⁻¹ := by group
    _ = 1 := by rw [hr]; group

theorem figHol_3 : cycleHol figGluing (pairF41 ω) (figReps 3) (figPeriod 3) = 1 := by
  rw [cycleHol_eq, show figPeriod 3 = 6 from rfl, figGluing_exits_3]
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, pairF41,
    pairW41_0_1, pairW41_1_3, pairW41_0_3, pairW41_1_2, pairW41_0_2, pairW41_1_1, rXi_eq, rYi_eq,
    inv_one, one_mul, mul_one]
  group

/-- **Every `4₁` edge cycle has holonomy `1` in `SL(2, R)`.** -/
theorem figHol (hω : ω ^ 2 + ω + 1 = 0) (r : Fin 4) :
    cycleHol figGluing (pairF41 ω) (figReps r) (figPeriod r) = 1 := by
  fin_cases r
  · exact figHol_0 hω
  · exact figHol_1
  · exact figHol_2 hω
  · exact figHol_3

variable (ω)

/-- `Y` and `X Y⁻¹` are closed-path holonomies of the `4₁` gluing; hence so is `X`. -/
theorem figGens_mem :
    rX ∈ Subgroup.closure {h | Reach figGluing (pairW41 ω) 0 0 h} ∧
      rY ω ∈ Subgroup.closure {h | Reach figGluing (pairW41 ω) 0 0 h} := by
  set K := Subgroup.closure {h | Reach figGluing (pairW41 ω) 0 0 h}
  have r1 : Reach figGluing (pairW41 ω) 0 0 (1 * (pairW41 ω 0 3)⁻¹ * (pairW41 ω 1 0)⁻¹) :=
    Reach.step (i := 1) 0 (Reach.step 3 Reach.base)
  have r2 : Reach figGluing (pairW41 ω) 0 0 (1 * (pairW41 ω 0 2)⁻¹ * (pairW41 ω 1 1)⁻¹) :=
    Reach.step (i := 1) 1 (Reach.step 2 Reach.base)
  have e1 : 1 * (pairW41 ω 0 3)⁻¹ * (pairW41 ω 1 0)⁻¹ = rY ω := by
    simp only [pairW41_0_3, pairW41_1_0, rXi_eq, rYi_eq]; group
  have e2 : 1 * (pairW41 ω 0 2)⁻¹ * (pairW41 ω 1 1)⁻¹ = rX * (rY ω)⁻¹ := by
    simp only [pairW41_0_2, pairW41_1_1, rXi_eq, rYi_eq]; group
  have hY : rY ω ∈ K := e1 ▸ Subgroup.subset_closure r1
  have hXY : rX * (rY ω)⁻¹ ∈ K := e2 ▸ Subgroup.subset_closure r2
  have hX : rX ∈ K := by
    have := K.mul_mem hXY hY
    rwa [inv_mul_cancel_right] at this
  exact ⟨hX, hY⟩

variable {ω}

/-- **The `4₁` face pairings generate Riley's image `⟨X, Y(ω)⟩`.** -/
theorem pairGroup₄₁ (hω : ω ^ 2 + ω + 1 = 0) :
    Subgroup.closure (Set.range (pairF41 ω)) = (rileyHolonomy₄₁Of hω).range := by
  have hX : (rX : SL₂) ∈ (rileyHolonomy₄₁Of hω).range :=
    ⟨PresentedGroup.of 0, by simp [rileyHolonomy₄₁Of, PresentedGroup.toGroup.of, rileyGens]⟩
  have hY : rY ω ∈ (rileyHolonomy₄₁Of hω).range :=
    ⟨PresentedGroup.of 1, by simp [rileyHolonomy₄₁Of, PresentedGroup.toGroup.of, rileyGens]⟩
  refine le_antisymm ((Subgroup.closure_le _).mpr ?_) ?_
  · rintro _ ⟨⟨i, k⟩, rfl⟩
    exact pairW41_mem ω hX hY i k
  · exact range_toGroup_le _ (closure_reach_le _ 0 (figGens_mem ω).1)
      (closure_reach_le _ 0 (figGens_mem ω).2)

variable (ω)

theorem figV_form (i : Fin 2) (m : Fin 4) : figV ω i m = ptInf ∨ ∃ z, figV ω i m = pt z := by
  fin_cases i <;> fin_cases m <;> simp [figV]

variable {ω}

/-- `ω` is a unit: `ω (−ω − 1) = 1`. -/
theorem isUnit_omega (hω : ω ^ 2 + ω + 1 = 0) : IsUnit ω :=
  isUnit_of_mul_eq_one ω (-ω - 1) (by linear_combination (-1 : R) * hω)

/-- **The `4₁` cusp potential takes unit values.** -/
theorem figPsi_isUnit (hω : ω ^ 2 + ω + 1 = 0) (i : Fin 2) (m : Fin 4) : IsUnit (figPsi ω i m) := by
  have h := isUnit_omega hω
  fin_cases i <;> fin_cases m <;> simp [figPsi, h, IsUnit.pow]

end FigureEight

/-! ## §2 — `5₂` -/

/-- The `5₂` face-pairing elements: words in Riley's generators. -/
def pairW52 (u : R) : Fin 3 → Fin 4 → SL₂ :=
  ![![rY u * rX * rYi u * rXi * rY u * rXi * rYi u, rY u * rX * rYi u * rXi,
      rX * rY u * rXi * rYi u, 1],
    ![rY u * rX * rYi u * rX * rY u * rXi * rYi u, rX * rY u * rXi * rYi u,
      rY u * rX * rYi u * rXi * rYi u * rX * rY u * rXi * rYi u, 1],
    ![rY u * rX * rYi u * rXi * rY u * rX * rY u * rXi * rYi u, 1, rY u * rX * rYi u * rXi, 1]]

section FiveTwo

variable (u : R)

theorem coe_pairW52 (i : Fin 3) (k : Fin 4) :
    ((pairW52 u i k : SL₂) : Matrix (Fin 2) (Fin 2) R) = ftPair u i k := by
  fin_cases i <;> fin_cases k <;> rfl

theorem pairW52_0_0 : pairW52 u 0 0 = rY u * rX * rYi u * rXi * rY u * rXi * rYi u := rfl
theorem pairW52_0_1 : pairW52 u 0 1 = rY u * rX * rYi u * rXi := rfl
theorem pairW52_0_2 : pairW52 u 0 2 = rX * rY u * rXi * rYi u := rfl
theorem pairW52_0_3 : pairW52 u 0 3 = 1 := rfl
theorem pairW52_1_0 : pairW52 u 1 0 = rY u * rX * rYi u * rX * rY u * rXi * rYi u := rfl
theorem pairW52_1_1 : pairW52 u 1 1 = rX * rY u * rXi * rYi u := rfl
theorem pairW52_1_2 : pairW52 u 1 2 = rY u * rX * rYi u * rXi * rYi u * rX * rY u * rXi * rYi u := rfl
theorem pairW52_1_3 : pairW52 u 1 3 = 1 := rfl
theorem pairW52_2_0 : pairW52 u 2 0 = rY u * rX * rYi u * rXi * rY u * rX * rY u * rXi * rYi u := rfl
theorem pairW52_2_1 : pairW52 u 2 1 = 1 := rfl
theorem pairW52_2_2 : pairW52 u 2 2 = rY u * rX * rYi u * rXi := rfl
theorem pairW52_2_3 : pairW52 u 2 3 = 1 := rfl

theorem pairW52_mem {K : Subgroup SL₂} (hX : rX ∈ K) (hY : rY u ∈ K) (i : Fin 3) (k : Fin 4) :
    pairW52 u i k ∈ K := by
  have hXi : rXi ∈ K := (rXi_eq (R := R)) ▸ K.inv_mem hX
  have hYi : rYi u ∈ K := (rYi_eq u) ▸ K.inv_mem hY
  fin_cases i <;> fin_cases k
  · exact K.mul_mem (K.mul_mem (K.mul_mem (K.mul_mem (K.mul_mem (K.mul_mem hY hX) hYi) hXi) hY) hXi) hYi
  · exact K.mul_mem (K.mul_mem (K.mul_mem hY hX) hYi) hXi
  · exact K.mul_mem (K.mul_mem (K.mul_mem hX hY) hXi) hYi
  · exact K.one_mem
  · exact K.mul_mem (K.mul_mem (K.mul_mem (K.mul_mem (K.mul_mem (K.mul_mem hY hX) hYi) hX) hY) hXi) hYi
  · exact K.mul_mem (K.mul_mem (K.mul_mem hX hY) hXi) hYi
  · exact K.mul_mem (K.mul_mem (K.mul_mem (K.mul_mem (K.mul_mem (K.mul_mem (K.mul_mem (K.mul_mem hY hX) hYi) hXi) hYi) hX) hY) hXi) hYi
  · exact K.one_mem
  · exact K.mul_mem (K.mul_mem (K.mul_mem (K.mul_mem (K.mul_mem (K.mul_mem (K.mul_mem (K.mul_mem hY hX) hYi) hXi) hY) hX) hY) hXi) hYi
  · exact K.one_mem
  · exact K.mul_mem (K.mul_mem (K.mul_mem hY hX) hYi) hXi
  · exact K.one_mem

/-- **Paired faces carry inverse pairings.** -/
theorem pairW52_partner (i : Fin 3) (k : Fin 4) :
    pairW52 u (ftGluing.partner i k).1 (ftGluing.partner i k).2 = (pairW52 u i k)⁻¹ := by
  fin_cases i <;> fin_cases k
  · show pairW52 u 1 0 = (pairW52 u 0 0)⁻¹
    (simp only [pairW52_1_0, pairW52_0_0, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW52 u 1 1 = (pairW52 u 0 1)⁻¹
    (simp only [pairW52_1_1, pairW52_0_1, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW52 u 2 2 = (pairW52 u 0 2)⁻¹
    (simp only [pairW52_2_2, pairW52_0_2, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW52 u 2 3 = (pairW52 u 0 3)⁻¹
    (simp only [pairW52_2_3, pairW52_0_3, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW52 u 0 0 = (pairW52 u 1 0)⁻¹
    (simp only [pairW52_0_0, pairW52_1_0, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW52 u 0 1 = (pairW52 u 1 1)⁻¹
    (simp only [pairW52_0_1, pairW52_1_1, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW52 u 2 0 = (pairW52 u 1 2)⁻¹
    (simp only [pairW52_2_0, pairW52_1_2, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW52 u 2 1 = (pairW52 u 1 3)⁻¹
    (simp only [pairW52_2_1, pairW52_1_3, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW52 u 1 2 = (pairW52 u 2 0)⁻¹
    (simp only [pairW52_1_2, pairW52_2_0, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW52 u 1 3 = (pairW52 u 2 1)⁻¹
    (simp only [pairW52_1_3, pairW52_2_1, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW52 u 0 2 = (pairW52 u 2 2)⁻¹
    (simp only [pairW52_0_2, pairW52_2_2, rXi_eq, rYi_eq, inv_one]) <;> group
  · show pairW52 u 0 3 = (pairW52 u 2 3)⁻¹
    (simp only [pairW52_0_3, pairW52_2_3, rXi_eq, rYi_eq, inv_one]) <;> group

/-- The pairing of a face, as a function of the face. -/
abbrev pairF52 : Fin 3 × Fin 4 → SL₂ := fun x => pairW52 u x.1 x.2

variable {u}

theorem ftHol_0 : cycleHol ftGluing (pairF52 u) (ftReps 0) (ftPeriod 0) = 1 := by
  rw [cycleHol_eq, show ftPeriod 0 = 7 from rfl, ftGluing_exits_0]
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, pairF52,
    pairW52_0_0, pairW52_1_2, pairW52_2_1, pairW52_1_0, pairW52_0_3, pairW52_2_0, pairW52_1_1, rXi_eq, rYi_eq,
    inv_one, one_mul, mul_one]
  group

theorem ftHol_1 (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    cycleHol ftGluing (pairF52 u) (ftReps 1) (ftPeriod 1) = 1 := by
  rw [cycleHol_eq, show ftPeriod 1 = 6 from rfl, ftGluing_exits_1]
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, pairF52,
    pairW52_0_0, pairW52_1_1, pairW52_0_2, pairW52_2_0, pairW52_1_3, pairW52_2_2, rXi_eq, rYi_eq,
    inv_one, one_mul, mul_one]
  have hr := relator_eq_one (fiveTwo_relation_SL hu)
  calc _ = (rY u * rX * (rY u)⁻¹ * rX⁻¹ * rY u * rX * (rY u)⁻¹ * rX⁻¹) * ((rX * rY u * rX⁻¹ * (rY u)⁻¹ * rX * rY u) * rX * (rX * rY u * rX⁻¹ * (rY u)⁻¹ * rX * rY u)⁻¹ * (rY u)⁻¹) * (rY u * rX * (rY u)⁻¹ * rX⁻¹ * rY u * rX * (rY u)⁻¹ * rX⁻¹)⁻¹ := by group
    _ = 1 := by rw [hr]; group

theorem ftHol_2 : cycleHol ftGluing (pairF52 u) (ftReps 2) (ftPeriod 2) = 1 := by
  rw [cycleHol_eq, show ftPeriod 2 = 7 from rfl, ftGluing_exits_2]
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, pairF52,
    pairW52_0_0, pairW52_1_3, pairW52_2_0, pairW52_1_0, pairW52_0_1, pairW52_1_2, pairW52_2_3, rXi_eq, rYi_eq,
    inv_one, one_mul, mul_one]
  group

theorem ftHol_3 (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    cycleHol ftGluing (pairF52 u) (ftReps 3) (ftPeriod 3) = 1 := by
  rw [cycleHol_eq, show ftPeriod 3 = 6 from rfl, ftGluing_exits_3]
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, pairF52,
    pairW52_0_1, pairW52_1_0, pairW52_0_2, pairW52_2_1, pairW52_1_2, pairW52_2_2, rXi_eq, rYi_eq,
    inv_one, one_mul, mul_one]
  have hr := relator_eq_one (fiveTwo_relation_SL hu)
  calc _ = (rY u * rX * (rY u)⁻¹ * rX⁻¹ * rY u * rX * (rY u)⁻¹ * rX⁻¹ * (rY u)⁻¹) * ((rX * rY u * rX⁻¹ * (rY u)⁻¹ * rX * rY u) * rX * (rX * rY u * rX⁻¹ * (rY u)⁻¹ * rX * rY u)⁻¹ * (rY u)⁻¹)⁻¹ * (rY u * rX * (rY u)⁻¹ * rX⁻¹ * rY u * rX * (rY u)⁻¹ * rX⁻¹ * (rY u)⁻¹)⁻¹ := by group
    _ = 1 := by rw [hr]; group

theorem ftHol_4 : cycleHol ftGluing (pairF52 u) (ftReps 4) (ftPeriod 4) = 1 := by
  rw [cycleHol_eq, show ftPeriod 4 = 5 from rfl, ftGluing_exits_4]
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, pairF52,
    pairW52_0_1, pairW52_1_3, pairW52_2_3, pairW52_0_2, pairW52_2_3, rXi_eq, rYi_eq,
    inv_one, one_mul, mul_one]
  group

theorem ftHol_5 : cycleHol ftGluing (pairF52 u) (ftReps 5) (ftPeriod 5) = 1 := by
  rw [cycleHol_eq, show ftPeriod 5 = 5 from rfl, ftGluing_exits_5]
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, pairF52,
    pairW52_0_3, pairW52_2_2, pairW52_0_3, pairW52_2_1, pairW52_1_1, rXi_eq, rYi_eq,
    inv_one, one_mul, mul_one]
  group

/-- **Every `5₂` edge cycle has holonomy `1` in `SL(2, R)`.** -/
theorem ftHol (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) (r : Fin 6) :
    cycleHol ftGluing (pairF52 u) (ftReps r) (ftPeriod r) = 1 := by
  fin_cases r
  · exact ftHol_0
  · exact ftHol_1 hu
  · exact ftHol_2
  · exact ftHol_3 hu
  · exact ftHol_4
  · exact ftHol_5

variable (u)

/-- **Riley's generators are words in the `5₂` face pairings**:
`X = p₀₁⁻¹ p₀₀⁻¹ p₀₁`, `Y = p₀₁⁻¹ p₁₂⁻¹ p₀₁`. -/
theorem ftGens_mem :
    rX ∈ Subgroup.closure (Set.range (pairF52 u)) ∧
      rY u ∈ Subgroup.closure (Set.range (pairF52 u)) := by
  have m : ∀ i k, pairW52 u i k ∈ Subgroup.closure (Set.range (pairF52 u)) :=
    fun i k => Subgroup.subset_closure ⟨(i, k), rfl⟩
  have eX : rX = (pairW52 u 0 1)⁻¹ * (pairW52 u 0 0)⁻¹ * pairW52 u 0 1 := by
    simp only [pairW52_0_1, pairW52_0_0, rXi_eq, rYi_eq]; group
  have eY : rY u = (pairW52 u 0 1)⁻¹ * (pairW52 u 1 2)⁻¹ * pairW52 u 0 1 := by
    simp only [pairW52_0_1, pairW52_1_2, rXi_eq, rYi_eq]; group
  refine ⟨?_, ?_⟩
  · rw [eX]; exact mul_mem (mul_mem (inv_mem (m 0 1)) (inv_mem (m 0 0))) (m 0 1)
  · rw [eY]; exact mul_mem (mul_mem (inv_mem (m 0 1)) (inv_mem (m 1 2))) (m 0 1)

variable {u}

/-- **The `5₂` face pairings generate Riley's image `⟨X, Y(u)⟩`.** -/
theorem pairGroup₅₂ (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) :
    Subgroup.closure (Set.range (pairF52 u)) = rileyGroup₅₂ hu := by
  have hX : (rX : SL₂) ∈ rileyGroup₅₂ hu :=
    ⟨PresentedGroup.of 0, by simp [rileyHolonomy₅₂, PresentedGroup.toGroup.of, rileyGens]⟩
  have hY : rY u ∈ rileyGroup₅₂ hu :=
    ⟨PresentedGroup.of 1, by simp [rileyHolonomy₅₂, PresentedGroup.toGroup.of, rileyGens]⟩
  refine le_antisymm ((Subgroup.closure_le _).mpr ?_) ?_
  · rintro _ ⟨⟨i, k⟩, rfl⟩
    exact pairW52_mem u hX hY i k
  · exact range_toGroup_le _ (ftGens_mem u).1 (ftGens_mem u).2

variable (u)

/-- Every tetrahedron is reached from tetrahedron `0` across identity faces. -/
theorem ftReach_from_zero (i : Fin 3) : Reach ftGluing (pairW52 u) 0 i 1 := by
  have h2 : Reach ftGluing (pairW52 u) 0 2 1 :=
    Reach.step_one (i := 0) (k := 3) rfl Reach.base
  fin_cases i
  · exact Reach.base
  · exact Reach.step_one (i := 2) (k := 1) rfl h2
  · exact h2

/-- Tetrahedron `0` is reached back from every tetrahedron across identity faces. -/
theorem ftReach_to_zero (j : Fin 3) (h : SL₂) (hr : Reach ftGluing (pairW52 u) 0 j h) :
    Reach ftGluing (pairW52 u) 0 0 h := by
  fin_cases j
  · exact hr
  · have h2 : Reach ftGluing (pairW52 u) 0 2 h := Reach.step_one (i := 1) (k := 3) rfl hr
    exact Reach.step_one (i := 2) (k := 3) rfl h2
  · exact Reach.step_one (i := 2) (k := 3) rfl hr

/-- The vertices `P₁` of the three `5₂` tetrahedra (`P₀ = ∞`). -/
def ftP1 : Fin 3 → R := ![-3 * u ^ 2 + 2 * u - 5, -u ^ 2 + u - 1, u ^ 2 + 2]

/-- The vertices `P₂` of the three `5₂` tetrahedra. -/
def ftP2 : Fin 3 → R := ![u ^ 2 + 2, -3 * u ^ 2 + 2 * u - 5, -3 * u ^ 2 + 2 * u - 5]

theorem ftV_form (i : Fin 3) (m : Fin 4) : ftV u i m = ptInf ∨ ∃ z, ftV u i m = pt z := by
  fin_cases i <;> fin_cases m <;> simp [ftV]

variable {u}

/-- **`P₂ − P₁` is a unit** in each `5₂` tetrahedron (certificates `ftCert_edge_*`). -/
theorem ftP_isUnit (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) (i : Fin 3) :
    IsUnit (ftP2 u i - ftP1 u i) := by
  fin_cases i
  · show IsUnit (u ^ 2 + 2 - (-3 * u ^ 2 + 2 * u - 5))
    rw [show u ^ 2 + 2 - (-3 * u ^ 2 + 2 * u - 5) = 4 * u ^ 2 - 2 * u + 7 by ring]
    exact isUnit_of_mul_eq_one _ _ (ftCert_edge_0 hu)
  · show IsUnit (-3 * u ^ 2 + 2 * u - 5 - (-u ^ 2 + u - 1))
    rw [show -3 * u ^ 2 + 2 * u - 5 - (-u ^ 2 + u - 1) = -2 * u ^ 2 + u - 4 by ring]
    exact isUnit_of_mul_eq_one _ _ (ftCert_edge_1 hu)
  · show IsUnit (-3 * u ^ 2 + 2 * u - 5 - (u ^ 2 + 2))
    rw [show -3 * u ^ 2 + 2 * u - 5 - (u ^ 2 + 2) = -4 * u ^ 2 + 2 * u - 7 by ring]
    exact isUnit_of_mul_eq_one _ _ (ftCert_edge_2 hu)

/-- **Each `5₂` tetrahedron is `(∞, P₁, P₂, P₁ + (1 − u)(P₂ − P₁))`**: shape `1 − u`. -/
theorem ftV_eq (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) (i : Fin 3) (m : Fin 4) :
    ftV u i m = ![![1, 0], ![ftP1 u i, 1], ![ftP2 u i, 1],
      ![ftP1 u i + (1 - u) * (ftP2 u i - ftP1 u i), 1]] m := by
  fin_cases i <;> fin_cases m <;> (ext j; fin_cases j) <;>
    simp [ftV, ftP1, ftP2, pt, ptInf] <;>
    first
    | linear_combination (4 : R) * hu
    | linear_combination (-4 : R) * hu
    | linear_combination (2 : R) * hu
    | linear_combination (-2 : R) * hu

/-- **The `5₂` cusp potential takes unit values.** -/
theorem ftPsi_isUnit (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) (i : Fin 3) (m : Fin 4) :
    IsUnit (ftPsi u i m) := by
  have h1 : IsUnit u := isUnit_of_mul_eq_one _ _ (ftCert_u hu)
  have h2 : IsUnit (u ^ 2 + 2) := isUnit_of_mul_eq_one _ _ (ftCert_u2 hu)
  fin_cases i <;> fin_cases m <;> simp [ftPsi, h1, h2, IsUnit.pow]

end FiveTwo

end QOU.Core.RileyPoincareWords

/-!
# The congruence cover of `4₁` behind `Vol(M_V) = 2 · Vol(4₁)`

Exact group theory over the Eisenstein integers `ℤ[ω]` (`QuadraticAlgebra ℤ (-1) (-1)`), for
the cover argument `4 · Vol(4₁) = Vol(N) = 2 · Vol(M_V)` (`M_V = m203`, `N = L10n46`):

* `Γ₀ = Γ₁ ∩ B(1 − ω)` has index `4` in Riley's group `Γ₁` (`index_four`; `𝔽₃`-rows);
* `τ = [[−2−2ω, −2−ω], [−1+ω, 2ω]]` normalizes `Γ₀` (`conj_mem_Γ₀`: Schreier's argument with
  `16` exact matrix identities checked by the kernel);
* `τ² = −w` with `w ∈ Γ₀` (`τE_sq`), so `⟨Γ₀, τ⟩` contains `-1`; the `SL(2)` lift of `π₁(M_V)`
  contains instead the sign twist `Γ₀' = ±Γ₀ ∩ Γ₁(1 − ω)`, which excludes `-1`;
* `±τ ∉ Γ₁` (`τE_not_mem`: the image of `Γ₁` in `SL(2, ℤ[ω]/4)` is a list of `320` codes,
  closed under the generators, missing `±τ`);
* `ΓV = Γ₁(1 − ω) ∩ (±Γ₀ ∪ τ(±Γ₀))` is a group with `Γ₀'` of index `2` (`index_two`);
* everything transfers along an injective ring map `ℤ[ω] → K` (`cover_data`).

No order, limit or real number is used. The archimedean layer
(`QOU.Archimedean.KnotComplementVolume.MappingTorusLetterVolume`) takes `K = ℂ`.

-- Ref: [riley1975]; [thurston1978] Ch. 4 (the figure-eight group in `PSL(2, ℤ[ω])`)
-/

namespace QOU.Core.RileyFigureEightCover

open QOU.Core.RileyParabolicRepresentation QOU.Core.RileyKnotGroups Matrix

/-- The Eisenstein integers `ℤ[ω]`, `ω² = −1 − ω`. -/
abbrev Eis := QuadraticAlgebra ℤ (-1) (-1)

local notation "SLE" => Matrix.SpecialLinearGroup (Fin 2) Eis
local notation "ME" => Matrix (Fin 2) (Fin 2) Eis

/-- `ω = (0, 1)`. -/
def ωE : Eis := ⟨0, 1⟩

theorem ωE_sq : ωE ^ 2 + ωE + 1 = 0 := by
  rw [pow_two]; ext <;> rfl

/-- Riley's holonomy of `4₁` over `ℤ[ω]`. -/
def holE : figureEightKnotGroup →* SLE := rileyHolonomy₄₁Of ωE_sq

/-- Riley's group over `ℤ[ω]`. -/
def Γ₁ : Subgroup SLE := holE.range

/-! ## Words -/

/-- Letters `x, y, x⁻¹, y⁻¹`. -/
def letterG : Fin 4 → figureEightKnotGroup :=
  ![PresentedGroup.of 0, PresentedGroup.of 1, (PresentedGroup.of 0)⁻¹, (PresentedGroup.of 1)⁻¹]

def wordG (l : List (Fin 4)) : figureEightKnotGroup := (l.map letterG).prod

def letterM : Fin 4 → ME := ![!![1, 1; 0, 1], !![1, 0; -ωE, 1], !![1, -1; 0, 1], !![1, 0; ωE, 1]]

def wordM (l : List (Fin 4)) : ME := (l.map letterM).prod

theorem holE_of0 : holE (PresentedGroup.of 0) = rX := by
  simp [holE, rileyHolonomy₄₁Of, rileyGens]

theorem holE_of1 : holE (PresentedGroup.of 1) = rY ωE := by
  simp [holE, rileyHolonomy₄₁Of, rileyGens]

theorem holE_letter (a : Fin 4) : ((holE (letterG a) : SLE) : ME) = letterM a := by
  fin_cases a
  · show ((holE (PresentedGroup.of 0) : SLE) : ME) = _
    rw [holE_of0]; rfl
  · show ((holE (PresentedGroup.of 1) : SLE) : ME) = _
    rw [holE_of1]; rfl
  · show ((holE (PresentedGroup.of 0)⁻¹ : SLE) : ME) = _
    rw [map_inv, holE_of0, coe_rX_inv]; rfl
  · show ((holE (PresentedGroup.of 1)⁻¹ : SLE) : ME) = _
    rw [map_inv, holE_of1, coe_rY_inv]; rfl

theorem holE_wordG (l : List (Fin 4)) : ((holE (wordG l) : SLE) : ME) = wordM l := by
  induction l with
  | nil => simp [wordG, wordM]
  | cons a l ih =>
    simp only [wordG, wordM, List.map_cons, List.prod_cons, map_mul,
      SpecialLinearGroup.coe_mul] at ih ⊢
    rw [holE_letter, ih]

/-- Inverse word. -/
def invL (l : List (Fin 4)) : List (Fin 4) := (l.map ![2, 3, 0, 1]).reverse

theorem letterG_swap (a : Fin 4) : letterG (![2, 3, 0, 1] a) = (letterG a)⁻¹ := by
  fin_cases a <;> simp [letterG]

theorem wordG_invL (l : List (Fin 4)) : wordG (invL l) = (wordG l)⁻¹ := by
  induction l with
  | nil => simp [wordG, invL]
  | cons a l ih =>
    simp only [invL, wordG, List.map_cons, List.reverse_cons, List.map_append, List.prod_append,
      List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one] at ih ⊢
    rw [ih, letterG_swap, _root_.mul_inv_rev]

theorem wordG_append (l m : List (Fin 4)) : wordG (l ++ m) = wordG l * wordG m := by
  simp [wordG]

/-! ## The congruence subgroup `Γ₀` -/

/-- Reduction `ℤ[ω] → ℤ[ω]/(1 − ω) = 𝔽₃`, `ω ↦ 1`. -/
def redπ : Eis →+* ZMod 3 where
  toFun z := (z.re : ZMod 3) + z.im
  map_one' := rfl
  map_mul' x y := by
    rcases x with ⟨a, b⟩; rcases y with ⟨c, d⟩
    simp only [QuadraticAlgebra.mk_mul_mk]
    push_cast
    have h3 : (3 : ZMod 3) = 0 := rfl
    linear_combination (-(b : ZMod 3) * d) * h3
  map_zero' := rfl
  map_add' x y := by simp; ring

/-- The congruence Borel subgroup `B(π) = {M : M₁₀ ≡ 0 mod 1 − ω}`. -/
def Bπ : Subgroup SLE where
  carrier := {M | redπ ((M : ME) 1 0) = 0}
  one_mem' := by simp
  mul_mem' {M N} hM hN := by
    simp only [Set.mem_setOf_eq, SpecialLinearGroup.coe_mul, mul_apply, Fin.sum_univ_two,
      map_add, map_mul] at *
    rw [hM, hN]; ring
  inv_mem' {M} hM := by
    simp only [Set.mem_setOf_eq, SpecialLinearGroup.coe_inv, adjugate_fin_two, of_apply,
      cons_val', cons_val_one, cons_val_zero, empty_val', cons_val_fin_one, map_neg] at *
    rw [hM, neg_zero]

/-- **`Γ₀ = Γ₁ ∩ B(π)`**, `π₁` of the irregular `4`-fold cover `N` of `S³ ∖ 4₁`. -/
def Γ₀ : Subgroup SLE := Γ₁ ⊓ Bπ

/-- Right-coset representatives `1, y⁻¹, y, y⁻¹x⁻¹`. -/
def repL : Fin 4 → List (Fin 4) := ![[], [3], [1], [3, 2]]

def g₁ (i : Fin 4) : Γ₁ := ⟨holE (wordG (repL i)), _, rfl⟩

def repRow : Fin 4 → ZMod 3 × ZMod 3 := ![(0, 1), (1, 1), (2, 1), (1, 0)]

theorem g₁_row (i : Fin 4) :
    (redπ (((g₁ i : SLE) : ME) 1 0), redπ (((g₁ i : SLE) : ME) 1 1)) = repRow i := by
  simp only [g₁, holE_wordG]
  fin_cases i <;> decide

theorem mul_inv_entry (γ g : SLE) :
    ((γ * g⁻¹ : SLE) : ME) 1 0 = (γ : ME) 1 0 * (g : ME) 1 1 - (γ : ME) 1 1 * (g : ME) 1 0 := by
  simp [SpecialLinearGroup.coe_inv, adjugate_fin_two, mul_apply, Fin.sum_univ_two]
  ring

theorem row_ne_zero (γ : SLE) :
    (redπ ((γ : ME) 1 0), redπ ((γ : ME) 1 1)) ≠ (0, 0) := by
  intro h
  simp only [Prod.mk.injEq] at h
  have hd := congrArg redπ γ.2
  rw [det_fin_two, map_sub, map_mul, map_mul, h.1, h.2, map_one] at hd
  simp at hd

/-- The coset of a nonzero row. -/
def rowIdx (u v : ZMod 3) : Fin 4 := if v = 0 then 3 else if u = 0 then 0 else if u = v then 1 else 2

theorem rowIdx_spec : ∀ u v : ZMod 3, (u, v) ≠ (0, 0) →
    u * (repRow (rowIdx u v)).2 - v * (repRow (rowIdx u v)).1 = 0 ∧
    ∀ i, u * (repRow i).2 - v * (repRow i).1 = 0 → i = rowIdx u v := by decide

theorem mem_Γ₀_iff (γ : Γ₁) (i : Fin 4) : (γ : SLE) * ((g₁ i : SLE))⁻¹ ∈ Γ₀ ↔
    redπ (((γ : SLE) : ME) 1 0) * (repRow i).2 - redπ (((γ : SLE) : ME) 1 1) * (repRow i).1 = 0 := by
  have hr := g₁_row i
  rw [Prod.ext_iff] at hr
  simp only at hr
  constructor
  · rintro ⟨-, h⟩
    change redπ _ = 0 at h
    rwa [mul_inv_entry, map_sub, map_mul, map_mul, hr.1, hr.2] at h
  · intro h
    refine ⟨Γ₁.mul_mem γ.2 (Γ₁.inv_mem (g₁ i).2), ?_⟩
    change redπ _ = 0
    rwa [mul_inv_entry, map_sub, map_mul, map_mul, hr.1, hr.2]

/-- **`Γ₀` has index `4` in `Γ₁`**, with representatives `1, y⁻¹, y, y⁻¹x⁻¹`. -/
theorem index_four : ∀ γ : Γ₁, ∃! i, (γ : SLE) * ((g₁ i : SLE))⁻¹ ∈ Γ₀ := by
  intro γ
  obtain ⟨h1, h2⟩ := rowIdx_spec _ _ (row_ne_zero γ)
  exact ⟨_, (mem_Γ₀_iff γ _).2 h1, fun j hj => h2 j ((mem_Γ₀_iff γ j).1 hj)⟩

/-! ## The normalizing element `τ` -/

def mT : ME := !![⟨-2, -2⟩, ⟨-2, -1⟩; ⟨-1, 1⟩, ⟨0, 2⟩]
def mTi : ME := !![⟨0, 2⟩, ⟨2, 1⟩; ⟨1, -1⟩, ⟨-2, -2⟩]

/-- `τ = [[−2−2ω, −2−ω], [−1+ω, 2ω]]`, `det τ = 1`. -/
def τE : SLE := ⟨mT, by rw [det_fin_two]; decide⟩

theorem τE_inv : ((τE⁻¹ : SLE) : ME) = mTi := by
  rw [SpecialLinearGroup.coe_inv, adjugate_fin_two]; decide

theorem conj_eq (l : List (Fin 4)) (w : List (Fin 4)) (h : mT * wordM l * mTi = wordM w) :
    τE * holE (wordG l) * τE⁻¹ = holE (wordG w) := by
  apply Subtype.ext
  simp only [SpecialLinearGroup.coe_mul, holE_wordG, τE_inv]
  exact h

theorem mem_Γ₀_of_word (w : List (Fin 4)) (hb : redπ (wordM w 1 0) = 0) : holE (wordG w) ∈ Γ₀ :=
  ⟨⟨_, rfl⟩, show redπ (((holE (wordG w) : SLE) : ME) 1 0) = 0 by rw [holE_wordG]; exact hb⟩

/-- Coset transition: `tab i s` is the coset of `r_i · s`. -/
def tab : Fin 4 → Fin 4 → Fin 4 := ![![0, 2, 0, 1], ![2, 0, 3, 2], ![3, 1, 1, 0], ![1, 3, 2, 3]]

/-- `τ (r_i s r_{tab i s}⁻¹) τ⁻¹` as a word (exact over `ℤ[ω]`). -/
def convW : Fin 4 → Fin 4 → List (Fin 4) := ![![[1, 2, 2, 1, 0, 0, 3], [], [1, 2, 2, 3, 0, 0, 3], []], ![[1, 2, 2, 1, 2, 1, 2, 3, 0, 0, 3], [], [], [1, 2, 2, 1, 2, 2, 2, 3, 0, 0, 3]], ![[1, 2, 2, 1, 0, 1, 2, 0, 1, 2, 0, 0, 3, 0, 0, 3], [1, 2, 2, 1, 0, 0, 0, 3, 0, 0, 3], [1, 2, 2, 1, 0, 3, 0, 3, 0, 0, 3], []], ![[], [1, 2, 1, 2, 3, 0, 0, 3, 0, 0, 3], [1, 2, 2, 1, 2, 2, 0, 3, 2, 0, 3, 2, 3, 0, 0, 3], [1, 2, 2, 1, 2, 2, 1, 0, 3, 0, 3]]]

set_option maxHeartbeats 0 in
/-- **Finite check (exact over `ℤ[ω]`):** the `16` conjugated Schreier generators. -/
theorem conv_facts : ∀ i s : Fin 4,
    mT * wordM (repL i ++ [s] ++ invL (repL (tab i s))) * mTi = wordM (convW i s) ∧
    redπ (wordM (convW i s) 1 0) = 0 := by decide +kernel

/-- Rows transform by the letters (mod `π`). -/
def rowAct (s : Fin 4) (u v : ZMod 3) : ZMod 3 × ZMod 3 :=
  (u * redπ (letterM s 0 0) + v * redπ (letterM s 1 0), u * redπ (letterM s 0 1) + v * redπ (letterM s 1 1))

theorem rowAct_tab : ∀ (s : Fin 4) (u v : ZMod 3), (u, v) ≠ (0, 0) →
    rowIdx (rowAct s u v).1 (rowAct s u v).2 = tab (rowIdx u v) s := by decide

def cIdx (γ : SLE) : Fin 4 := rowIdx (redπ ((γ : ME) 1 0)) (redπ ((γ : ME) 1 1))

theorem cIdx_mul (γ : SLE) (s : Fin 4) : cIdx (γ * holE (letterG s)) = tab (cIdx γ) s := by
  have h := rowAct_tab s _ _ (row_ne_zero γ)
  unfold cIdx
  rw [← h]
  simp only [SpecialLinearGroup.coe_mul, holE_letter, mul_apply, Fin.sum_univ_two, map_add,
    map_mul, rowAct]

theorem g₁_coe (i : Fin 4) : (g₁ i : SLE) = holE (wordG (repL i)) := rfl

/-- **Schreier's argument, by hand:** `τ (γ r_{c(γ)}⁻¹) τ⁻¹ ∈ Γ₀` for all `γ = hol(g)`. -/
theorem conj_norm (g : figureEightKnotGroup) :
    τE * (holE g * ((g₁ (cIdx (holE g)) : SLE))⁻¹) * τE⁻¹ ∈ Γ₀ := by
  have key : ∀ (x : figureEightKnotGroup) (s : Fin 4),
      τE * (holE x * ((g₁ (cIdx (holE x)) : SLE))⁻¹) * τE⁻¹ ∈ Γ₀ →
      τE * (holE (x * letterG s) * ((g₁ (cIdx (holE (x * letterG s))) : SLE))⁻¹) * τE⁻¹ ∈ Γ₀ := by
    intro x s hx
    rw [map_mul, cIdx_mul]
    set i := cIdx (holE x)
    have hf := conv_facts i s
    have hc := conj_eq _ _ hf.1
    have hm := mem_Γ₀_of_word _ hf.2
    rw [← hc] at hm
    have hw : holE (wordG (repL i ++ [s] ++ invL (repL (tab i s)))) =
        (g₁ i : SLE) * holE (letterG s) * ((g₁ (tab i s) : SLE))⁻¹ := by
      rw [wordG_append, wordG_append, wordG_invL, map_mul, map_mul, map_inv]
      simp [wordG, g₁_coe]
    rw [hw] at hm
    have e : τE * (holE x * holE (letterG s) * ((g₁ (tab i s) : SLE))⁻¹) * τE⁻¹ =
        (τE * (holE x * ((g₁ i : SLE))⁻¹) * τE⁻¹) *
        (τE * ((g₁ i : SLE) * holE (letterG s) * ((g₁ (tab i s) : SLE))⁻¹) * τE⁻¹) := by
      group
    rw [e]
    exact Γ₀.mul_mem hx hm
  have hS : g ∈ Subgroup.closure (Set.range (PresentedGroup.of : Fin 2 → figureEightKnotGroup)) := by
    rw [PresentedGroup.closure_range_of]; trivial
  induction hS using Subgroup.closure_induction_right with
  | one =>
    have : cIdx (holE 1) = 0 := by rw [map_one]; decide
    rw [this]
    simp only [map_one, g₁_coe, repL]
    simp [wordG]
  | mul_right x _ y hy ih =>
    obtain ⟨a, rfl⟩ := hy
    fin_cases a
    · exact key x 0 ih
    · exact key x 1 ih
  | mul_inv_cancel x _ y hy ih =>
    obtain ⟨a, rfl⟩ := hy
    fin_cases a
    · exact key x 2 ih
    · exact key x 3 ih

/-- **`τ` normalizes `Γ₀`.** -/
theorem conj_mem_Γ₀ {γ : SLE} (hγ : γ ∈ Γ₀) : τE * γ * τE⁻¹ ∈ Γ₀ := by
  obtain ⟨⟨g, rfl⟩, hb⟩ := hγ
  have hc : cIdx (holE g) = 0 := by
    have hb' : redπ (((holE g : SLE) : ME) 1 0) = 0 := hb
    have hne := row_ne_zero (holE g)
    unfold cIdx
    rw [hb'] at hne ⊢
    generalize redπ (((holE g : SLE) : ME) 1 1) = v at hne ⊢
    revert v; decide
  have := conj_norm g
  rw [hc] at this
  simpa [g₁_coe, repL, wordG] using this

/-! ## `τ²` -/

def w₂ : List (Fin 4) := [1, 2, 2, 1, 0, 3, 3, 0]

theorem τE_sq : τE * τE = -holE (wordG w₂) := by
  apply Subtype.ext
  rw [SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_neg, holE_wordG]
  decide

theorem w₂_mem : holE (wordG w₂) ∈ Γ₀ := mem_Γ₀_of_word _ (by decide)

/-! ## `±τ ∉ Γ₁` (mod `4`) -/

/-- `ℤ[ω]/4`. -/
abbrev E4 := QuadraticAlgebra (ZMod 4) (-1) (-1)

/-- Reduction mod `4`. -/
def red4 : Eis →+* E4 where
  toFun z := ⟨z.re, z.im⟩
  map_one' := rfl
  map_mul' x y := by
    rcases x with ⟨a, b⟩; rcases y with ⟨c, d⟩
    simp only [QuadraticAlgebra.mk_mul_mk]
    ext <;> push_cast <;> ring
  map_zero' := rfl
  map_add' x y := by
    rcases x with ⟨a, b⟩; rcases y with ⟨c, d⟩
    ext <;> simp

/-- A matrix over `ℤ[ω]/4` as a number in base `4` (eight digits). -/
def enc (A : Matrix (Fin 2) (Fin 2) E4) : ℕ :=
  (A 0 0).re.val + 4 * (A 0 0).im.val + 16 * (A 0 1).re.val + 64 * (A 0 1).im.val +
    256 * (A 1 0).re.val + 1024 * (A 1 0).im.val + 4096 * (A 1 1).re.val +
    16384 * (A 1 1).im.val

def dg (c k : ℕ) : ZMod 4 := ((c / 4 ^ k % 4 : ℕ) : ZMod 4)

def dec (c : ℕ) : Matrix (Fin 2) (Fin 2) E4 :=
  !![⟨dg c 0, dg c 1⟩, ⟨dg c 2, dg c 3⟩; ⟨dg c 4, dg c 5⟩, ⟨dg c 6, dg c 7⟩]

theorem dec_enc (A : Matrix (Fin 2) (Fin 2) E4) : dec (enc A) = A := by
  have d0 : enc A / 4 ^ 0 % 4 = (A 0 0).re.val := by
    unfold enc
    have := (A 0 0).re.val_lt; have := (A 0 0).im.val_lt; have := (A 0 1).re.val_lt
    have := (A 0 1).im.val_lt; have := (A 1 0).re.val_lt; have := (A 1 0).im.val_lt
    have := (A 1 1).re.val_lt; have := (A 1 1).im.val_lt
    norm_num; omega
  have d1 : enc A / 4 ^ 1 % 4 = (A 0 0).im.val := by
    unfold enc
    have := (A 0 0).re.val_lt; have := (A 0 0).im.val_lt; have := (A 0 1).re.val_lt
    have := (A 0 1).im.val_lt; have := (A 1 0).re.val_lt; have := (A 1 0).im.val_lt
    have := (A 1 1).re.val_lt; have := (A 1 1).im.val_lt
    norm_num; omega
  have d2 : enc A / 4 ^ 2 % 4 = (A 0 1).re.val := by
    unfold enc
    have := (A 0 0).re.val_lt; have := (A 0 0).im.val_lt; have := (A 0 1).re.val_lt
    have := (A 0 1).im.val_lt; have := (A 1 0).re.val_lt; have := (A 1 0).im.val_lt
    have := (A 1 1).re.val_lt; have := (A 1 1).im.val_lt
    norm_num; omega
  have d3 : enc A / 4 ^ 3 % 4 = (A 0 1).im.val := by
    unfold enc
    have := (A 0 0).re.val_lt; have := (A 0 0).im.val_lt; have := (A 0 1).re.val_lt
    have := (A 0 1).im.val_lt; have := (A 1 0).re.val_lt; have := (A 1 0).im.val_lt
    have := (A 1 1).re.val_lt; have := (A 1 1).im.val_lt
    norm_num; omega
  have d4 : enc A / 4 ^ 4 % 4 = (A 1 0).re.val := by
    unfold enc
    have := (A 0 0).re.val_lt; have := (A 0 0).im.val_lt; have := (A 0 1).re.val_lt
    have := (A 0 1).im.val_lt; have := (A 1 0).re.val_lt; have := (A 1 0).im.val_lt
    have := (A 1 1).re.val_lt; have := (A 1 1).im.val_lt
    norm_num; omega
  have d5 : enc A / 4 ^ 5 % 4 = (A 1 0).im.val := by
    unfold enc
    have := (A 0 0).re.val_lt; have := (A 0 0).im.val_lt; have := (A 0 1).re.val_lt
    have := (A 0 1).im.val_lt; have := (A 1 0).re.val_lt; have := (A 1 0).im.val_lt
    have := (A 1 1).re.val_lt; have := (A 1 1).im.val_lt
    norm_num; omega
  have d6 : enc A / 4 ^ 6 % 4 = (A 1 1).re.val := by
    unfold enc
    have := (A 0 0).re.val_lt; have := (A 0 0).im.val_lt; have := (A 0 1).re.val_lt
    have := (A 0 1).im.val_lt; have := (A 1 0).re.val_lt; have := (A 1 0).im.val_lt
    have := (A 1 1).re.val_lt; have := (A 1 1).im.val_lt
    norm_num; omega
  have d7 : enc A / 4 ^ 7 % 4 = (A 1 1).im.val := by
    unfold enc
    have := (A 0 0).re.val_lt; have := (A 0 0).im.val_lt; have := (A 0 1).re.val_lt
    have := (A 0 1).im.val_lt; have := (A 1 0).re.val_lt; have := (A 1 0).im.val_lt
    have := (A 1 1).re.val_lt; have := (A 1 1).im.val_lt
    norm_num; omega
  ext i j <;> fin_cases i <;> fin_cases j <;>
    simp only [dec, dg, of_apply, cons_val', cons_val_zero, cons_val_one, empty_val',
      cons_val_fin_one, head_cons, Fin.zero_eta, Fin.mk_one, Fin.isValue] <;>
    simp only [d0, d1, d2, d3, d4, d5, d6, d7, ZMod.natCast_zmod_val]

/-- The `320` elements of the image of `Γ₁` in `SL(2, ℤ[ω]/4)`, encoded by `enc`. -/
def L4c : List ℕ := [4097, 4113, 7169, 4129, 7197, 56337, 6145, 4145, 7209, 56557, 6169, 39969, 55069, 38929, 5121, 7221, 56505, 6177, 40125, 55264, 39081, 5141, 23601, 37417, 2029, 56857, 40477, 21521, 56389, 6201, 39945, 55223, 38961, 5161, 23629, 37563, 2016, 57063, 40619, 21605, 23861, 45753, 37921, 30653, 48809, 54549, 32493, 36889, 21789, 40085, 55114, 39049, 5181, 23705, 37385, 2023, 57009, 40501, 21689, 23874, 45611, 38069, 30688, 48663, 54762, 32283, 37033, 21858, 11589, 24121, 48311, 54321, 39465, 42829, 31931, 47275, 9573, 7869, 38421, 42477, 22041, 23781, 37531, 2026, 56911, 40579, 21709, 23967, 45721, 37897, 30487, 48769, 54719, 32325, 36921, 21943, 11618, 24135, 48163, 54469, 39603, 42976, 31975, 47123, 9546, 7819, 38571, 42306, 22127, 64917, 16009, 24381, 47793, 57141, 15033, 15403, 30133, 14363, 46761, 65101, 6843, 63077, 62909, 22293, 24040, 45579, 38045, 30538, 48703, 54592, 32435, 37001, 21960, 11599, 24209, 48287, 54425, 39433, 42823, 31763, 47243, 9583, 7829, 38461, 42471, 22193, 64834, 16055, 24392, 47659, 57280, 15011, 15383, 30186, 14339, 46623, 65083, 6785, 63003, 62818, 22376, 36325, 64667, 12931, 4045, 46271, 36677, 54841, 12323, 34245, 45227, 5813, 1357, 62651, 34661, 11624, 24303, 48139, 54381, 39571, 42986, 31823, 47155, 9536, 7843, 38531, 42312, 22215, 64831, 16033, 24471, 47761, 57247, 15001, 15363, 29983, 14395, 46721, 65253, 6811, 63181, 62743, 22463, 36194, 64583, 12977, 4040, 46115, 36800, 54991, 12307, 34122, 45083, 5771, 1346, 62575, 34792, 65437, 4787, 13961, 32661, 56637, 13355, 30405, 63413, 65000, 16031, 24546, 47627, 57194, 14979, 15423, 30016, 14371, 46647, 65171, 6817, 63155, 62920, 22466, 36335, 64563, 12963, 4039, 46231, 36687, 54929, 12291, 34255, 45195, 5789, 1351, 62483, 34671, 65352, 4737, 14015, 32704, 56778, 13343, 30267, 63336, 44909, 12261, 29851, 44493, 10181, 36200, 64751, 12945, 4034, 46091, 36810, 54887, 12339, 34112, 45115, 5795, 1352, 62663, 34786, 65335, 4755, 13985, 32575, 56727, 13315, 30317, 63263, 45000, 12224, 29903, 44394, 10216, 32157, 65506, 4769, 13975, 32618, 56672, 13367, 30355, 63426, 44903, 12271, 29747, 44487, 10191, 32202, 3437, 44994, 12234, 29799, 44384, 10210, 32055, 3434, 32096, 3431, 3424]

set_option maxHeartbeats 0 in
/-- **Finite check:** the code list contains `1` and is closed under right multiplication by
the four letters (mod `4`). -/
theorem L4c_closed : enc 1 ∈ L4c ∧
    ∀ s : Fin 4, ∀ c ∈ L4c, enc (dec c * (letterM s).map red4) ∈ L4c := by decide +kernel

set_option maxHeartbeats 0 in
theorem τE_not_L4c : enc (mT.map red4) ∉ L4c ∧ enc ((-mT).map red4) ∉ L4c := by decide +kernel

/-- **The image of `Γ₁` mod `4` has `320` elements, listed in `L4c`.** -/
theorem holE_mem_L4c (g : figureEightKnotGroup) : enc (((holE g : SLE) : ME).map red4) ∈ L4c := by
  have hS : g ∈ Subgroup.closure (Set.range (PresentedGroup.of : Fin 2 → figureEightKnotGroup)) := by
    rw [PresentedGroup.closure_range_of]; trivial
  have step : ∀ (x : figureEightKnotGroup) (s : Fin 4), enc (((holE x : SLE) : ME).map red4) ∈ L4c →
      enc (((holE (x * letterG s) : SLE) : ME).map red4) ∈ L4c := by
    intro x s hx
    rw [map_mul, SpecialLinearGroup.coe_mul, Matrix.map_mul, holE_letter,
      ← dec_enc (((holE x : SLE) : ME).map red4)]
    exact L4c_closed.2 s _ hx
  induction hS using Subgroup.closure_induction_right with
  | one =>
    have h := L4c_closed.1
    simpa [Matrix.map_one] using h
  | mul_right x _ y hy ih =>
    obtain ⟨a, rfl⟩ := hy
    fin_cases a
    · exact step x 0 ih
    · exact step x 1 ih
  | mul_inv_cancel x _ y hy ih =>
    obtain ⟨a, rfl⟩ := hy
    fin_cases a
    · exact step x 2 ih
    · exact step x 3 ih

/-- **`τ ∉ Γ₁` and `-τ ∉ Γ₁`.** -/
theorem τE_not_mem : τE ∉ Γ₁ ∧ -τE ∉ Γ₁ := by
  constructor
  · rintro ⟨g, hg⟩
    have := holE_mem_L4c g
    rw [hg] at this
    exact τE_not_L4c.1 this
  · rintro ⟨g, hg⟩
    have := holE_mem_L4c g
    rw [hg, SpecialLinearGroup.coe_neg] at this
    exact τE_not_L4c.2 this

/-! ## The sign twist: the congruence subgroup `Γ₁(π)` -/

/-- `Γ₁(π) = {M : M ≡ [[1, *], [0, 1]] mod 1 − ω}`; it does not contain `-1`. -/
def Γ₁π : Subgroup SLE where
  carrier := {M | redπ ((M : ME) 1 0) = 0 ∧ redπ ((M : ME) 0 0) = 1}
  one_mem' := by simp
  mul_mem' {M N} hM hN := by
    simp only [Set.mem_setOf_eq, SpecialLinearGroup.coe_mul, mul_apply, Fin.sum_univ_two,
      map_add, map_mul] at *
    rw [hM.1, hM.2, hN.1, hN.2]; constructor <;> ring
  inv_mem' {M} hM := by
    have hd := congrArg redπ M.2
    rw [det_fin_two, map_sub, map_mul, map_mul, hM.1, hM.2, map_one] at hd
    simp only [Set.mem_setOf_eq, SpecialLinearGroup.coe_inv, adjugate_fin_two, of_apply,
      cons_val', cons_val_one, cons_val_zero, empty_val', cons_val_fin_one, map_neg] at *
    refine ⟨by rw [hM.1, neg_zero], ?_⟩
    linear_combination hd

theorem neg_one_not_mem_Γ₁π : (-1 : SLE) ∉ Γ₁π := by
  rintro ⟨-, h⟩
  revert h; simp [SpecialLinearGroup.coe_neg]; decide

/-- `±Γ₀`. -/
def Γ₀pm : Subgroup SLE where
  carrier := {M | M ∈ Γ₀ ∨ -M ∈ Γ₀}
  one_mem' := Or.inl Γ₀.one_mem
  mul_mem' {M N} hM hN := by
    rcases hM with hM | hM <;> rcases hN with hN | hN
    · exact Or.inl (Γ₀.mul_mem hM hN)
    · exact Or.inr (by rw [← mul_neg]; exact Γ₀.mul_mem hM hN)
    · exact Or.inr (by rw [← neg_mul]; exact Γ₀.mul_mem hM hN)
    · exact Or.inl (by rw [← neg_mul_neg]; exact Γ₀.mul_mem hM hN)
  inv_mem' {M} hM := by
    rcases hM with hM | hM
    · exact Or.inl (Γ₀.inv_mem hM)
    · exact Or.inr (by rw [← inv_neg]; exact Γ₀.inv_mem hM)

/-- **The sign-twisted cover group `Γ₀' = ±Γ₀ ∩ Γ₁(π)`.** -/
def Γ₀' : Subgroup SLE := Γ₀pm ⊓ Γ₁π

theorem conj_mem_Γ₀pm {γ : SLE} (h : γ ∈ Γ₀pm) : τE * γ * τE⁻¹ ∈ Γ₀pm := by
  rcases h with h | h
  · exact Or.inl (conj_mem_Γ₀ h)
  · exact Or.inr (by simpa [mul_neg, neg_mul] using conj_mem_Γ₀ h)

theorem τE_sq_mem : τE * τE ∈ Γ₀pm := Or.inr (by rw [τE_sq, neg_neg]; exact w₂_mem)

theorem conj_inv_mem_Γ₀pm {γ : SLE} (h : γ ∈ Γ₀pm) : τE⁻¹ * γ * τE ∈ Γ₀pm := by
  have e : τE⁻¹ * γ * τE = (τE * τE)⁻¹ * (τE * γ * τE⁻¹) * (τE * τE) := by group
  rw [e]
  exact Γ₀pm.mul_mem (Γ₀pm.mul_mem (Γ₀pm.inv_mem τE_sq_mem) (conj_mem_Γ₀pm h)) τE_sq_mem

theorem τE_not_mem_Γ₀pm : τE ∉ Γ₀pm := by
  rintro (h | h)
  · exact τE_not_mem.1 h.1
  · exact τE_not_mem.2 h.1

/-- **The lift of `π₁(M_V)`:** `ΓV = Γ₁(π) ∩ (±Γ₀ ∪ τ(±Γ₀))`. -/
def ΓV : Subgroup SLE where
  carrier := {M | M ∈ Γ₁π ∧ (M ∈ Γ₀pm ∨ τE⁻¹ * M ∈ Γ₀pm)}
  one_mem' := ⟨Γ₁π.one_mem, Or.inl Γ₀pm.one_mem⟩
  mul_mem' {A B} hA hB := by
    refine ⟨Γ₁π.mul_mem hA.1 hB.1, ?_⟩
    rcases hA.2 with hA' | hA' <;> rcases hB.2 with hB' | hB'
    · exact Or.inl (Γ₀pm.mul_mem hA' hB')
    · right
      have e : τE⁻¹ * (A * B) = (τE⁻¹ * A * τE) * (τE⁻¹ * B) := by group
      rw [e]; exact Γ₀pm.mul_mem (conj_inv_mem_Γ₀pm hA') hB'
    · right
      have e : τE⁻¹ * (A * B) = (τE⁻¹ * A) * B := by group
      rw [e]; exact Γ₀pm.mul_mem hA' hB'
    · left
      have e : A * B = (τE * (τE⁻¹ * A) * τE⁻¹) * (τE * τE) * (τE⁻¹ * B) := by group
      rw [e]
      exact Γ₀pm.mul_mem (Γ₀pm.mul_mem (conj_mem_Γ₀pm hA') τE_sq_mem) hB'
  inv_mem' {A} hA := by
    refine ⟨Γ₁π.inv_mem hA.1, ?_⟩
    rcases hA.2 with hA' | hA'
    · exact Or.inl (Γ₀pm.inv_mem hA')
    · right
      have e : τE⁻¹ * A⁻¹ = (τE⁻¹ * (τE⁻¹ * A)⁻¹ * τE) * (τE * τE)⁻¹ := by group
      rw [e]
      exact Γ₀pm.mul_mem (conj_inv_mem_Γ₀pm (Γ₀pm.inv_mem hA')) (Γ₀pm.inv_mem τE_sq_mem)

theorem negτE_mem_Γ₁π : -τE ∈ Γ₁π := by
  refine ⟨?_, ?_⟩ <;> simp only [SpecialLinearGroup.coe_neg] <;> decide

theorem negτE_mem : -τE ∈ ΓV := by
  refine ⟨negτE_mem_Γ₁π, Or.inr ?_⟩
  rw [mul_neg, inv_mul_cancel]
  exact Or.inr (by rw [neg_neg]; exact Γ₀.one_mem)

/-- Right-coset representatives `1, -τ` of `Γ₀'` in `ΓV`. -/
def g₂ : Fin 2 → ΓV := ![1, ⟨-τE, negτE_mem⟩]

theorem Γ₀'_le_ΓV : Γ₀' ≤ ΓV := fun _ h => ⟨h.2, Or.inl h.1⟩

/-- **`Γ₀'` has index `2` in `ΓV`.** -/
theorem index_two : ∀ γ : ΓV, ∃! i, (γ : SLE) * ((g₂ i : SLE))⁻¹ ∈ Γ₀' := by
  intro γ
  obtain ⟨hπ, hγ⟩ := γ.2
  have h0 : (γ : SLE) * ((g₂ 0 : SLE))⁻¹ ∈ Γ₀' ↔ (γ : SLE) ∈ Γ₀pm := by
    simp only [g₂, Matrix.cons_val_zero, OneMemClass.coe_one, inv_one, mul_one]
    exact ⟨fun h => h.1, fun h => ⟨h, hπ⟩⟩
  have h1 : (γ : SLE) * ((g₂ 1 : SLE))⁻¹ ∈ Γ₀' ↔ τE⁻¹ * (γ : SLE) ∈ Γ₀pm := by
    simp only [g₂, Matrix.cons_val_one, Matrix.cons_val_fin_one]
    have hm : (γ : SLE) * (-τE)⁻¹ ∈ Γ₁π := Γ₁π.mul_mem hπ (Γ₁π.inv_mem negτE_mem_Γ₁π)
    have e : (γ : SLE) * (-τE)⁻¹ = -(τE * (τE⁻¹ * (γ : SLE)) * τE⁻¹) := by
      rw [inv_neg, mul_neg]; group
    constructor
    · rintro ⟨h, -⟩
      rw [e] at h
      have h' : τE * (τE⁻¹ * (γ : SLE)) * τE⁻¹ ∈ Γ₀pm := by
        simpa using Γ₀pm.mul_mem (show (-1 : SLE) ∈ Γ₀pm from Or.inr (by simpa using Γ₀.one_mem)) h
      have := conj_inv_mem_Γ₀pm h'
      simpa [mul_assoc] using this
    · intro h
      refine ⟨?_, hm⟩
      rw [e]
      have := Γ₀pm.mul_mem (show (-1 : SLE) ∈ Γ₀pm from Or.inr (by simpa using Γ₀.one_mem))
        (conj_mem_Γ₀pm h)
      simpa using this
  have hne : ¬ ((γ : SLE) ∈ Γ₀pm ∧ τE⁻¹ * (γ : SLE) ∈ Γ₀pm) := by
    rintro ⟨ha, hb⟩
    apply τE_not_mem_Γ₀pm
    have := Γ₀pm.mul_mem ha (Γ₀pm.inv_mem hb)
    simpa using this
  rcases hγ with hγ | hγ
  · refine ⟨0, h0.2 hγ, fun j hj => ?_⟩
    fin_cases j
    · rfl
    · exact absurd ⟨hγ, h1.1 hj⟩ hne
  · refine ⟨1, h1.2 hγ, fun j hj => ?_⟩
    fin_cases j
    · exact absurd ⟨h0.1 hj, hγ⟩ hne
    · rfl

/-- `Γ₀'` and `Γ₀` agree up to sign. -/
theorem Γ₀'_pm (g : SLE) (h : g ∈ Γ₀') : g ∈ Γ₀ ∨ -g ∈ Γ₀ := h.1

theorem Γ₀_pm' (g : SLE) (h : g ∈ Γ₀) : g ∈ Γ₀' ∨ -g ∈ Γ₀' := by
  have hb : redπ ((g : ME) 1 0) = 0 := h.2
  have hd := congrArg redπ g.2
  rw [det_fin_two, map_sub, map_mul, map_mul, hb, map_one] at hd
  have hu : redπ ((g : ME) 0 0) = 1 ∨ redπ ((g : ME) 0 0) = -1 := by
    generalize redπ ((g : ME) 0 0) = a at hd ⊢
    generalize redπ ((g : ME) 1 1) = d at hd
    generalize redπ ((g : ME) 0 1) = b at hd
    revert a b d; decide
  rcases hu with hu | hu
  · exact Or.inl ⟨Or.inl h, hb, hu⟩
  · refine Or.inr ⟨Or.inr (by rwa [neg_neg]), ?_, ?_⟩ <;>
      simp only [SpecialLinearGroup.coe_neg, Matrix.neg_apply, map_neg, hb, hu, neg_zero, neg_neg]

theorem neg_one_not_mem_Γ₀' : (-1 : SLE) ∉ Γ₀' := fun h => neg_one_not_mem_Γ₁π h.2

/-! ## Transfer along an injective ring map `ℤ[ω] → K` -/

section Transfer

variable {K : Type*} [CommRing K] (ι : Eis →+* K)

/-- `SL(2, ℤ[ω]) → SL(2, K)`. -/
def φK : SLE →* Matrix.SpecialLinearGroup (Fin 2) K := Matrix.SpecialLinearGroup.map ι

theorem φK_injective (hι : Function.Injective ι) : Function.Injective (φK ι) := by
  intro a b h
  apply Subtype.ext
  refine Matrix.ext fun i j => ?_
  have := congrArg (fun M : Matrix.SpecialLinearGroup (Fin 2) K => (M : Matrix (Fin 2) (Fin 2) K) i j) h
  simp only [φK, Matrix.SpecialLinearGroup.map_apply_coe, RingHom.mapMatrix_apply,
    Matrix.map_apply] at this
  exact hι this

/-- Riley's holonomy at `w = ι ω` factors through `ℤ[ω]`. -/
theorem φK_holE {w : K} (hw : w ^ 2 + w + 1 = 0) (hιω : ι ωE = w) :
    (φK ι).comp holE = rileyHolonomy₄₁Of hw := by
  ext x : 1
  fin_cases x
  · apply Subtype.ext
    simp only [MonoidHom.comp_apply, Fin.zero_eta, Fin.isValue]
    rw [holE_of0]
    simp only [rileyHolonomy₄₁Of, PresentedGroup.toGroup.of, rileyGens]
    ext i j; fin_cases i <;> fin_cases j <;> simp [φK, rX, rileyX]
  · apply Subtype.ext
    simp only [MonoidHom.comp_apply, Fin.mk_one, Fin.isValue]
    rw [holE_of1]
    simp only [rileyHolonomy₄₁Of, PresentedGroup.toGroup.of, rileyGens]
    ext i j; fin_cases i <;> fin_cases j <;> simp [φK, rY, rileyY, hιω]

theorem φK_neg (a : SLE) : φK ι (-a) = -(φK ι a) := by
  apply Subtype.ext
  ext i j
  simp [φK]

/-- Coset statements survive an injective homomorphism. -/
theorem existsUnique_map {A B : Type*} [Group A] [Group B] {f : A →* B}
    (hf : Function.Injective f) {H L : Subgroup A} {n : ℕ} (g : Fin n → A)
    (h : ∀ γ ∈ L, ∃! i, γ * (g i)⁻¹ ∈ H) :
    ∀ γ ∈ L.map f, ∃! i, γ * (f (g i))⁻¹ ∈ H.map f := by
  rintro _ ⟨a, ha, rfl⟩
  obtain ⟨i, hi, hu⟩ := h a ha
  refine ⟨i, ?_, fun j hj => hu j ?_⟩
  · show f a * (f (g i))⁻¹ ∈ H.map f
    rw [← map_inv, ← map_mul]; exact Subgroup.mem_map_of_mem f hi
  · have hj' : f a * (f (g j))⁻¹ ∈ H.map f := hj
    rwa [← map_inv, ← map_mul, Subgroup.mem_map_iff_mem hf] at hj'

/-- **The cover data in `SL(2, K)`**: `Γ₀` of index `4` in `Γ₁`, its sign twist `Γ₀'` of
index `2` in `ΓV`, the same up to sign, and `-1 ∉ Γ₀'`. -/
theorem cover_data (hι : Function.Injective ι) :
    Γ₀.map (φK ι) ≤ Γ₁.map (φK ι) ∧ Γ₀'.map (φK ι) ≤ ΓV.map (φK ι) ∧
    (∀ g ∈ Γ₀'.map (φK ι), g ∈ Γ₀.map (φK ι) ∨ -g ∈ Γ₀.map (φK ι)) ∧
    (∀ g ∈ Γ₀.map (φK ι), g ∈ Γ₀'.map (φK ι) ∨ -g ∈ Γ₀'.map (φK ι)) ∧
    (-1 : Matrix.SpecialLinearGroup (Fin 2) K) ∉ Γ₀'.map (φK ι) ∧
    (∀ γ ∈ Γ₁.map (φK ι), ∃! i, γ * (φK ι (g₁ i))⁻¹ ∈ Γ₀.map (φK ι)) ∧
    (∀ γ ∈ ΓV.map (φK ι), ∃! i, γ * (φK ι (g₂ i))⁻¹ ∈ Γ₀'.map (φK ι)) := by
  have hφ := φK_injective ι hι
  refine ⟨Subgroup.map_mono inf_le_left, Subgroup.map_mono Γ₀'_le_ΓV, ?_, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨a, ha, rfl⟩
    rcases Γ₀'_pm a ha with h | h
    · exact Or.inl (Subgroup.mem_map_of_mem _ h)
    · exact Or.inr (by rw [← φK_neg]; exact Subgroup.mem_map_of_mem _ h)
  · rintro _ ⟨a, ha, rfl⟩
    rcases Γ₀_pm' a ha with h | h
    · exact Or.inl (Subgroup.mem_map_of_mem _ h)
    · exact Or.inr (by rw [← φK_neg]; exact Subgroup.mem_map_of_mem _ h)
  · intro h
    rw [show (-1 : Matrix.SpecialLinearGroup (Fin 2) K) = φK ι (-1) by
      rw [φK_neg, map_one], Subgroup.mem_map_iff_mem hφ] at h
    exact neg_one_not_mem_Γ₀' h
  · exact existsUnique_map hφ (fun i => (g₁ i : SLE)) (fun γ hγ => index_four ⟨γ, hγ⟩)
  · exact existsUnique_map hφ (fun i => (g₂ i : SLE)) (fun γ hγ => index_two ⟨γ, hγ⟩)

end Transfer

end QOU.Core.RileyFigureEightCover
