import QOU.Core.IdealGluingCycles
import QOU.Core.RileyIdealTriangulations
import QOU.Core.RileyKnotGroups
import Mathlib.Algebra.QuadraticAlgebra
import QOU.Core.RileyPairAlgebra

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
def rXi : SL₂ := ⟨rileyXinv, by simp [rileyXinv]⟩

/-- `Y(u)⁻¹` in `SL(2, R)` with the explicit matrix `rileyYinv u`. -/
def rYi (u : R) : SL₂ := ⟨rileyYinv u, by simp [rileyYinv]⟩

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
    (pairW41 ω i k).1 = figPair ω i k := by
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
    (pairW52 u i k).1 = ftPair u i k := by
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
the cover argument `4 · Vol(4₁) = Vol(N) = 2 · Vol(M_V)` (`M_V = m203`, `N = L10n46`).

**No basis.** `SL(2, ℤ[ω])` is not written as matrices. It is the norm-one group `SQ` of the
split quaternion algebra `QE = ℍ[ℤ[ω], 0, 1, −ω]`, which carries the universal Riley pair
(`QOU.Core.RileyPairAlgebra`): Riley's meridians are `x ↦ 1 + k`, `y ↦ 1 + j − k`. The
congruence conditions are read off the corner functional `n q n = (c · q.imJ) n`
(`model_corner`) and the reduced norm.

* `Γ₀ = Γ₁ ∩ B(1 − ω)` has index `4` in Riley's group `Γ₁` (`index_four`; `𝔽₃`-rows);
* `τ = 2ω + (−2 − 4ω) i + (−2 − ω) j` normalizes `Γ₀` (`conj_mem_Γ₀`: Schreier's argument with
  `16` exact quaternion identities checked by the kernel);
* `τ² = −w` with `w ∈ Γ₀` (`τE_sq`), so `⟨Γ₀, τ⟩` contains `-1`; the lift of `π₁(M_V)`
  contains instead the sign twist `Γ₀' = ±Γ₀ ∩ Γ₁(1 − ω)`, which excludes `-1`;
* `±τ ∉ Γ₁` (`τE_not_mem`: the image of `Γ₁` in the norm-one group of `ℍ[ℤ[ω]/4, 0, 1, −ω]`
  is a list of `320` codes, closed under the generators, missing `±τ`);
* `ΓV = Γ₁(1 − ω) ∩ (±Γ₀ ∪ τ(±Γ₀))` is a group with `Γ₀'` of index `2` (`index_two`);
* everything transfers along an injective ring map `ℤ[ω] → K` into `SL(2, K)` (`cover_data`):
  the only place a basis enters is this last bridge, the algebra map `ℍ[K, 0, 1, −ω] → M₂(K)`
  that sends the universal Riley pair to Riley's matrices.

No order, limit or real number is used. The archimedean layer
(`QOU.Archimedean.KnotComplementVolume.MappingTorusLetterVolume`) takes `K = ℂ`.

-- Ref: [riley1975]; [thurston1978] Ch. 4 (the figure-eight group in `PSL(2, ℤ[ω])`)
-/

namespace QOU.Core.RileyFigureEightCover

open QOU.Core.RileyKnotGroups QOU.Core.RileyPairAlgebra QOU.Core.RileyParabolicRepresentation Quaternion

/-- The Eisenstein integers `ℤ[ω]`, `ω² = −1 − ω`. -/
abbrev Eis := QuadraticAlgebra ℤ (-1) (-1)

instance : Countable Eis := (QuadraticAlgebra.equivProd (-1 : ℤ) (-1)).injective.countable

/-- `ω = (0, 1)`. -/
def ωE : Eis := ⟨0, 1⟩

theorem ωE_sq : ωE ^ 2 + ωE + 1 = 0 := by
  rw [pow_two]; ext <;> rfl

/-- The Riley parameter `c = −ω`; `c² − c + 1 = 0`. -/
abbrev cE : Eis := -ωE

theorem cE_sq : cE ^ 2 - cE + 1 = 0 := by
  rw [pow_two]; ext <;> rfl

/-- The split quaternion algebra `ℍ[ℤ[ω], 0, 1, −ω]` (isomorphic to `M₂(ℤ[ω])`). -/
abbrev QE := ℍ[Eis, 0, 1, cE]

instance : DecidableEq QE := fun a b =>
  decidable_of_iff (a.re = b.re ∧ a.imI = b.imI ∧ a.imJ = b.imJ ∧ a.imK = b.imK)
    (by rw [QuaternionAlgebra.ext_iff])

instance : Countable QE := (QuaternionAlgebra.equivTuple (0 : Eis) 1 cE).injective.countable

/-- **`SL(2, ℤ[ω])` without a basis**: the quaternions of reduced norm `1`. -/
abbrev SQ := unitary QE

theorem nrd_SQ (u : SQ) : nrd (u : QE) = 1 := (mem_unitary_iff _).1 u.2

theorem coe_inv_SQ (u : SQ) : ((u⁻¹ : SQ) : QE) = star (u : QE) := rfl

/-- Riley's holonomy of `4₁` over `ℤ[ω]`. -/
def holE : figureEightKnotGroup →* SQ := holonomyU cE_sq

/-- Riley's group over `ℤ[ω]`. -/
def Γ₁ : Subgroup SQ := holE.range

/-! ## Words -/

/-- Letters `x, y, x⁻¹, y⁻¹`. -/
def letterG : Fin 4 → figureEightKnotGroup :=
  ![PresentedGroup.of 0, PresentedGroup.of 1, (PresentedGroup.of 0)⁻¹, (PresentedGroup.of 1)⁻¹]

def wordG (l : List (Fin 4)) : figureEightKnotGroup := (l.map letterG).prod

/-- The letters as quaternions: `1 + k`, `1 + j − k`, `1 − k`, `1 − j + k`. -/
def letterQ : Fin 4 → QE := ![⟨1, 0, 0, 1⟩, ⟨1, 0, 1, -1⟩, ⟨1, 0, 0, -1⟩, ⟨1, 0, -1, 1⟩]

def wordQ (l : List (Fin 4)) : QE := (l.map letterQ).prod

theorem coe_holE_of0 : ((holE (PresentedGroup.of 0) : SQ) : QE) = letterQ 0 := by
  rw [holE, holonomyU_of0]; ext <;> simp [xS, model, letterQ]

theorem coe_holE_of1 : ((holE (PresentedGroup.of 1) : SQ) : QE) = letterQ 1 := by
  rw [holE, holonomyU_of1]; ext <;> simp [yS, model, letterQ]

theorem holE_letter (a : Fin 4) : ((holE (letterG a) : SQ) : QE) = letterQ a := by
  fin_cases a
  · exact coe_holE_of0
  · exact coe_holE_of1
  · show ((holE (PresentedGroup.of 0)⁻¹ : SQ) : QE) = _
    rw [map_inv, coe_inv_SQ, coe_holE_of0]; ext <;> simp [letterQ]
  · show ((holE (PresentedGroup.of 1)⁻¹ : SQ) : QE) = _
    rw [map_inv, coe_inv_SQ, coe_holE_of1]; ext <;> simp [letterQ]

theorem holE_wordG (l : List (Fin 4)) : ((holE (wordG l) : SQ) : QE) = wordQ l := by
  induction l with
  | nil => simp [wordG, wordQ]
  | cons a l ih =>
    simp only [wordG, wordQ, List.map_cons, List.prod_cons, map_mul,
      Submonoid.coe_mul] at ih ⊢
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

theorem redπ_cE : redπ cE = -1 := rfl

/-- `nrd q = re (re + imI) − c imJ (imJ + imK)`, reduced mod `π`. -/
theorem redπ_nrd (q : QE) : redπ (nrd q) =
    redπ q.re * redπ (q.re + q.imI) + redπ q.imJ * redπ (q.imJ + q.imK) := by
  rw [nrd_apply]; simp only [map_add, map_sub, map_mul, redπ_cE]; ring

/-- Coordinates of a product mod `π`: the row `(imJ, re)` and the corner `re + imI`. -/
theorem redπ_imJ_mul (a b : QE) : redπ (a * b).imJ =
    redπ a.re * redπ b.imJ + redπ a.imJ * redπ (b.re + b.imI) := by
  simp only [QuaternionAlgebra.imJ_mul, map_add, map_sub, map_mul]; simp; ring

theorem redπ_re_mul (a b : QE) : redπ (a * b).re =
    redπ a.re * redπ b.re - redπ a.imJ * redπ (b.imJ + b.imK) := by
  simp only [QuaternionAlgebra.re_mul, map_add, map_sub, map_mul]; simp [redπ_cE]; ring

theorem redπ_reI_mul (a b : QE) : redπ ((a * b).re + (a * b).imI) =
    redπ (a.re + a.imI) * redπ (b.re + b.imI) - redπ (a.imJ + a.imK) * redπ b.imJ := by
  simp only [QuaternionAlgebra.re_mul, QuaternionAlgebra.imI_mul, map_add, map_sub, map_mul]
  simp [redπ_cE]; ring

/-- The congruence Borel subgroup `B(π) = {u : n u n ≡ 0 mod 1 − ω}`, i.e. `imJ ≡ 0`
(`model_corner`; `c = −ω` is a unit). -/
def Bπ : Subgroup SQ where
  carrier := {u | redπ (u : QE).imJ = 0}
  one_mem' := by simp
  mul_mem' {a b} ha hb := by
    simp only [Set.mem_setOf_eq, Submonoid.coe_mul] at *
    rw [redπ_imJ_mul, ha, hb]; ring
  inv_mem' {a} ha := by
    simp only [Set.mem_setOf_eq, coe_inv_SQ, QuaternionAlgebra.imJ_star, map_neg] at *
    rw [ha, neg_zero]

/-- **`Γ₀ = Γ₁ ∩ B(π)`**, `π₁` of the irregular `4`-fold cover `N` of `S³ ∖ 4₁`. -/
def Γ₀ : Subgroup SQ := Γ₁ ⊓ Bπ

/-- Right-coset representatives `1, y⁻¹, y, y⁻¹x⁻¹`. -/
def repL : Fin 4 → List (Fin 4) := ![[], [3], [1], [3, 2]]

def g₁ (i : Fin 4) : Γ₁ := ⟨holE (wordG (repL i)), _, rfl⟩

/-- The row `(imJ, re)` of each representative, mod `π`. -/
def repRow : Fin 4 → ZMod 3 × ZMod 3 := ![(0, 1), (2, 1), (1, 1), (2, 0)]

theorem g₁_row (i : Fin 4) :
    (redπ ((g₁ i : SQ) : QE).imJ, redπ ((g₁ i : SQ) : QE).re) = repRow i := by
  simp only [g₁, holE_wordG]
  fin_cases i <;> decide

theorem mul_inv_imJ (γ g : SQ) :
    ((γ * g⁻¹ : SQ) : QE).imJ = (γ : QE).imJ * (g : QE).re - (γ : QE).re * (g : QE).imJ := by
  simp only [Submonoid.coe_mul, coe_inv_SQ, QuaternionAlgebra.imJ_mul,
    QuaternionAlgebra.re_star, QuaternionAlgebra.imI_star, QuaternionAlgebra.imJ_star,
    QuaternionAlgebra.imK_star]
  ring

theorem row_ne_zero (γ : SQ) : (redπ (γ : QE).imJ, redπ (γ : QE).re) ≠ (0, 0) := by
  intro h
  simp only [Prod.mk.injEq] at h
  have hd := congrArg redπ (nrd_SQ γ)
  rw [redπ_nrd, h.1, h.2, map_one] at hd
  simp at hd

/-- The coset of a nonzero row. -/
def rowIdx (u v : ZMod 3) : Fin 4 :=
  if v = 0 then 3 else if u = 0 then 0 else if u = v then 2 else 1

theorem rowIdx_spec : ∀ u v : ZMod 3, (u, v) ≠ (0, 0) →
    u * (repRow (rowIdx u v)).2 - v * (repRow (rowIdx u v)).1 = 0 ∧
    ∀ i, u * (repRow i).2 - v * (repRow i).1 = 0 → i = rowIdx u v := by decide

theorem mem_Γ₀_iff (γ : Γ₁) (i : Fin 4) : (γ : SQ) * ((g₁ i : SQ))⁻¹ ∈ Γ₀ ↔
    redπ ((γ : SQ) : QE).imJ * (repRow i).2 - redπ ((γ : SQ) : QE).re * (repRow i).1 = 0 := by
  have hr := g₁_row i
  rw [Prod.ext_iff] at hr
  simp only at hr
  constructor
  · rintro ⟨-, h⟩
    change redπ _ = 0 at h
    rwa [mul_inv_imJ, map_sub, map_mul, map_mul, hr.1, hr.2] at h
  · intro h
    refine ⟨Γ₁.mul_mem γ.2 (Γ₁.inv_mem (g₁ i).2), ?_⟩
    change redπ _ = 0
    rwa [mul_inv_imJ, map_sub, map_mul, map_mul, hr.1, hr.2]

/-- **`Γ₀` has index `4` in `Γ₁`**, with representatives `1, y⁻¹, y, y⁻¹x⁻¹`. -/
theorem index_four : ∀ γ : Γ₁, ∃! i, (γ : SQ) * ((g₁ i : SQ))⁻¹ ∈ Γ₀ := by
  intro γ
  obtain ⟨h1, h2⟩ := rowIdx_spec _ _ (row_ne_zero γ)
  exact ⟨_, (mem_Γ₀_iff γ _).2 h1, fun j hj => h2 j ((mem_Γ₀_iff γ j).1 hj)⟩

/-! ## The normalizing element `τ` -/

/-- `τ = 2ω + (−2 − 4ω) i + (−2 − ω) j`; under `QE ≅ M₂(ℤ[ω])` it is
`[[−2−2ω, −2−ω], [−1+ω, 2ω]]`. -/
def τQ : QE := ⟨⟨0, 2⟩, ⟨-2, -4⟩, ⟨-2, -1⟩, 0⟩

/-- `τ` has reduced norm `1`. -/
def τE : SQ := ⟨τQ, (mem_unitary_iff _).2 (by rw [nrd_apply]; decide)⟩

theorem conj_eq (l w : List (Fin 4)) (h : τQ * wordQ l * star τQ = wordQ w) :
    τE * holE (wordG l) * τE⁻¹ = holE (wordG w) := by
  apply Subtype.ext
  simp only [Submonoid.coe_mul, holE_wordG, coe_inv_SQ]
  exact h

theorem mem_Γ₀_of_word (w : List (Fin 4)) (hb : redπ (wordQ w).imJ = 0) : holE (wordG w) ∈ Γ₀ :=
  ⟨⟨_, rfl⟩, show redπ ((holE (wordG w) : SQ) : QE).imJ = 0 by rw [holE_wordG]; exact hb⟩

/-- Coset transition: `tab i s` is the coset of `r_i · s`. -/
def tab : Fin 4 → Fin 4 → Fin 4 := ![![0, 2, 0, 1], ![2, 0, 3, 2], ![3, 1, 1, 0], ![1, 3, 2, 3]]

/-- `τ (r_i s r_{tab i s}⁻¹) τ⁻¹` as a word (exact over `ℤ[ω]`). -/
def convW : Fin 4 → Fin 4 → List (Fin 4) := ![![[1, 2, 2, 1, 0, 0, 3], [], [1, 2, 2, 3, 0, 0, 3], []], ![[1, 2, 2, 1, 2, 1, 2, 3, 0, 0, 3], [], [], [1, 2, 2, 1, 2, 2, 2, 3, 0, 0, 3]], ![[1, 2, 2, 1, 0, 1, 2, 0, 1, 2, 0, 0, 3, 0, 0, 3], [1, 2, 2, 1, 0, 0, 0, 3, 0, 0, 3], [1, 2, 2, 1, 0, 3, 0, 3, 0, 0, 3], []], ![[], [1, 2, 1, 2, 3, 0, 0, 3, 0, 0, 3], [1, 2, 2, 1, 2, 2, 0, 3, 2, 0, 3, 2, 3, 0, 0, 3], [1, 2, 2, 1, 2, 2, 1, 0, 3, 0, 3]]]

set_option maxHeartbeats 0 in
/-- **Finite check (exact over `ℤ[ω]`):** the `16` conjugated Schreier generators. -/
theorem conv_facts : ∀ i s : Fin 4,
    τQ * wordQ (repL i ++ [s] ++ invL (repL (tab i s))) * star τQ = wordQ (convW i s) ∧
    redπ (wordQ (convW i s)).imJ = 0 := by decide +kernel

/-- Rows `(imJ, re)` transform by the letters (mod `π`). -/
def rowAct (s : Fin 4) (u v : ZMod 3) : ZMod 3 × ZMod 3 :=
  (v * redπ (letterQ s).imJ + u * redπ ((letterQ s).re + (letterQ s).imI),
    v * redπ (letterQ s).re - u * redπ ((letterQ s).imJ + (letterQ s).imK))

theorem rowAct_tab : ∀ (s : Fin 4) (u v : ZMod 3), (u, v) ≠ (0, 0) →
    rowIdx (rowAct s u v).1 (rowAct s u v).2 = tab (rowIdx u v) s := by decide

def cIdx (γ : SQ) : Fin 4 := rowIdx (redπ (γ : QE).imJ) (redπ (γ : QE).re)

theorem cIdx_mul (γ : SQ) (s : Fin 4) : cIdx (γ * holE (letterG s)) = tab (cIdx γ) s := by
  have h := rowAct_tab s _ _ (row_ne_zero γ)
  unfold cIdx
  rw [← h]
  simp only [Submonoid.coe_mul, holE_letter, rowAct, redπ_imJ_mul, redπ_re_mul]

theorem g₁_coe (i : Fin 4) : (g₁ i : SQ) = holE (wordG (repL i)) := rfl

/-- **Schreier's argument, by hand:** `τ (γ r_{c(γ)}⁻¹) τ⁻¹ ∈ Γ₀` for all `γ = hol(g)`. -/
theorem conj_norm (g : figureEightKnotGroup) :
    τE * (holE g * ((g₁ (cIdx (holE g)) : SQ))⁻¹) * τE⁻¹ ∈ Γ₀ := by
  have key : ∀ (x : figureEightKnotGroup) (s : Fin 4),
      τE * (holE x * ((g₁ (cIdx (holE x)) : SQ))⁻¹) * τE⁻¹ ∈ Γ₀ →
      τE * (holE (x * letterG s) * ((g₁ (cIdx (holE (x * letterG s))) : SQ))⁻¹) * τE⁻¹ ∈ Γ₀ := by
    intro x s hx
    rw [map_mul, cIdx_mul]
    set i := cIdx (holE x)
    have hf := conv_facts i s
    have hc := conj_eq _ _ hf.1
    have hm := mem_Γ₀_of_word _ hf.2
    rw [← hc] at hm
    have hw : holE (wordG (repL i ++ [s] ++ invL (repL (tab i s)))) =
        (g₁ i : SQ) * holE (letterG s) * ((g₁ (tab i s) : SQ))⁻¹ := by
      rw [wordG_append, wordG_append, wordG_invL, map_mul, map_mul, map_inv]
      simp [wordG, g₁_coe]
    rw [hw] at hm
    have e : τE * (holE x * holE (letterG s) * ((g₁ (tab i s) : SQ))⁻¹) * τE⁻¹ =
        (τE * (holE x * ((g₁ i : SQ))⁻¹) * τE⁻¹) *
        (τE * ((g₁ i : SQ) * holE (letterG s) * ((g₁ (tab i s) : SQ))⁻¹) * τE⁻¹) := by
      group
    rw [e]
    exact Γ₀.mul_mem hx hm
  have hS : g ∈ Subgroup.closure (Set.range (PresentedGroup.of : Fin 2 → figureEightKnotGroup)) := by
    rw [PresentedGroup.closure_range_of]; trivial
  induction hS using Subgroup.closure_induction_right with
  | one =>
    have : cIdx (holE 1) = 0 := by
      rw [map_one]; unfold cIdx
      simp [OneMemClass.coe_one, QuaternionAlgebra.imJ_one, QuaternionAlgebra.re_one, rowIdx]
    rw [this]
    simp only [map_one, g₁_coe, repL]
    simp [wordG]
  | mul_right x _ y hy ih =>
    obtain ⟨a, rfl⟩ := hy
    have ha : PresentedGroup.of a = letterG ⟨a, by omega⟩ := by fin_cases a <;> rfl
    rw [ha]; exact key x _ ih
  | mul_inv_cancel x _ y hy ih =>
    obtain ⟨a, rfl⟩ := hy
    have ha : (PresentedGroup.of a)⁻¹ = letterG ⟨a + 2, by omega⟩ := by fin_cases a <;> rfl
    rw [ha]; exact key x _ ih

/-- **`τ` normalizes `Γ₀`.** -/
theorem conj_mem_Γ₀ {γ : SQ} (hγ : γ ∈ Γ₀) : τE * γ * τE⁻¹ ∈ Γ₀ := by
  obtain ⟨⟨g, rfl⟩, hb⟩ := hγ
  have hc : cIdx (holE g) = 0 := by
    have hb' : redπ ((holE g : SQ) : QE).imJ = 0 := hb
    have hne := row_ne_zero (holE g)
    unfold cIdx
    rw [hb'] at hne ⊢
    generalize redπ ((holE g : SQ) : QE).re = v at hne ⊢
    revert v; decide
  have := conj_norm g
  rw [hc] at this
  simpa [g₁_coe, repL, wordG] using this

/-! ## `τ²` -/

def w₂ : List (Fin 4) := [1, 2, 2, 1, 0, 3, 3, 0]

theorem τE_sq : τE * τE = -holE (wordG w₂) := by
  apply Subtype.ext
  rw [Submonoid.coe_mul, unitary.coe_neg, holE_wordG]
  decide +kernel

theorem w₂_mem : holE (wordG w₂) ∈ Γ₀ := mem_Γ₀_of_word _ (by decide +kernel)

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

/-- The split quaternion algebra over `ℤ[ω]/4`. -/
abbrev Q4 := ℍ[E4, 0, 1, red4 cE]

/-- Reduction mod `4` of quaternions. -/
def redQ4 : QE →+* Q4 := mapQ red4 cE

/-- A quaternion over `ℤ[ω]/4` as a number in base `4` (eight digits). -/
def enc (q : Q4) : ℕ :=
  q.re.re.val + 4 * q.re.im.val + 16 * q.imI.re.val + 64 * q.imI.im.val +
    256 * q.imJ.re.val + 1024 * q.imJ.im.val + 4096 * q.imK.re.val + 16384 * q.imK.im.val

def dg (c k : ℕ) : ZMod 4 := ((c / 4 ^ k % 4 : ℕ) : ZMod 4)

def dec (c : ℕ) : Q4 := ⟨⟨dg c 0, dg c 1⟩, ⟨dg c 2, dg c 3⟩, ⟨dg c 4, dg c 5⟩, ⟨dg c 6, dg c 7⟩⟩

theorem dec_enc (q : Q4) : dec (enc q) = q := by
  have := q.re.re.val_lt; have := q.re.im.val_lt; have := q.imI.re.val_lt
  have := q.imI.im.val_lt; have := q.imJ.re.val_lt; have := q.imJ.im.val_lt
  have := q.imK.re.val_lt; have := q.imK.im.val_lt
  have d0 : enc q / 4 ^ 0 % 4 = q.re.re.val := by unfold enc; norm_num; omega
  have d1 : enc q / 4 ^ 1 % 4 = q.re.im.val := by unfold enc; norm_num; omega
  have d2 : enc q / 4 ^ 2 % 4 = q.imI.re.val := by unfold enc; norm_num; omega
  have d3 : enc q / 4 ^ 3 % 4 = q.imI.im.val := by unfold enc; norm_num; omega
  have d4 : enc q / 4 ^ 4 % 4 = q.imJ.re.val := by unfold enc; norm_num; omega
  have d5 : enc q / 4 ^ 5 % 4 = q.imJ.im.val := by unfold enc; norm_num; omega
  have d6 : enc q / 4 ^ 6 % 4 = q.imK.re.val := by unfold enc; norm_num; omega
  have d7 : enc q / 4 ^ 7 % 4 = q.imK.im.val := by unfold enc; norm_num; omega
  ext <;> simp only [dec, dg, d0, d1, d2, d3, d4, d5, d6, d7, ZMod.natCast_zmod_val]

/-- The `320` elements of the image of `Γ₁` in the norm-one group of `Q4`, encoded by `enc`. -/
def L4c : List ℕ := [1, 4097, 12545, 12289, 4865, 8193, 449, 9025, 333, 8705, 8645, 8513, 961, 9157, 845, 4481, 13185, 53517, 12929, 29061, 29445, 54157, 4489, 32269, 54413, 12937, 4745, 54789, 31877, 29069, 4737, 53509, 54149, 29453, 13193, 54405, 32261, 31885, 54797, 41421, 513, 33093, 33605, 41933, 41289, 3709, 42205, 33289, 41481, 9941, 35957, 33737, 9429, 36469, 3197, 42717, 35337, 43017, 3792, 43981, 44666, 9330, 34008, 43849, 35273, 35785, 43337, 9842, 35653, 34520, 3280, 44154, 33225, 44765, 1149, 34421, 11477, 41801, 33909, 11989, 44253, 1661, 42106, 35141, 1232, 36568, 11890, 36056, 43469, 11378, 42618, 1744, 12553, 57005, 29741, 30373, 56357, 4873, 29733, 56997, 56365, 30381, 6697, 14505, 3584, 31661, 3754, 1154, 1064, 15145, 6441, 7081, 14761, 1538, 56101, 1704, 3200, 3114, 1162, 55717, 1056, 3592, 3746, 3208, 31021, 3106, 1546, 1696, 6699, 14891, 14499, 6307, 56999, 3744, 15147, 7075, 1066, 29735, 1698, 3112, 31655, 4105, 56111, 55727, 31015, 56103, 12297, 31663, 31023, 55719, 30383, 1058, 3752, 56367, 3104, 1706, 14889, 6313, 56109, 3594, 1160, 31653, 1544, 3210, 31013, 1152, 3586, 55725, 3202, 1536, 29743, 6443, 14755, 57007, 56359, 30375, 43529, 34825, 3696, 2893, 44762, 9426, 33912, 9938, 11205, 34424, 3184, 44250, 42202, 10693, 1136, 36472, 11986, 35960, 2381, 11474, 42714, 1648, 35339, 43531, 10243, 2051, 3799, 43979, 2883, 42103, 43847, 40969, 35791, 35279, 43335, 3015, 32777, 11087, 10575, 2503, 9855, 36063, 9343, 35147, 10691, 36575, 3287, 42615, 41419, 33611, 33099, 41931, 11203, 2371, 41287, 44663, 33291, 40971, 10755, 34015, 34527, 44151, 3009, 10561, 11073, 1239, 11391, 2497, 11903, 1751, 33231, 35659, 43467, 33743, 41799, 32263, 7083, 15139, 54407, 54799, 31887, 54415, 14763, 6435, 32271, 31879, 54791, 4491, 13195, 12555, 4875, 53511, 12939, 4107, 6691, 7073, 14753, 15137, 6433, 29071, 29455, 54151, 14507, 29063, 6315, 53519, 54159, 29447, 14883, 4483, 12931, 4739, 12299, 6689, 14881, 14497, 6305, 4747, 13187, 455, 41483, 32779, 2563, 8527, 9039, 967, 43019, 34827, 323, 8707, 515, 10753, 2561, 2049, 10241, 9155, 8643, 835, 8195, 12547, 4867, 4099, 12291, 3]

set_option maxHeartbeats 0 in
/-- **Finite check:** the code list contains `1` and is closed under right multiplication by
the four letters (mod `4`). -/
theorem L4c_closed : enc 1 ∈ L4c ∧
    ∀ s : Fin 4, ∀ c ∈ L4c, enc (dec c * redQ4 (letterQ s)) ∈ L4c := by decide +kernel

set_option maxHeartbeats 0 in
theorem τE_not_L4c : enc (redQ4 τQ) ∉ L4c ∧ enc (redQ4 (-τQ)) ∉ L4c := by decide +kernel

/-- **The image of `Γ₁` mod `4` has `320` elements, listed in `L4c`.** -/
theorem holE_mem_L4c (g : figureEightKnotGroup) : enc (redQ4 ((holE g : SQ) : QE)) ∈ L4c := by
  have hS : g ∈ Subgroup.closure (Set.range (PresentedGroup.of : Fin 2 → figureEightKnotGroup)) := by
    rw [PresentedGroup.closure_range_of]; trivial
  have step : ∀ (x : figureEightKnotGroup) (s : Fin 4), enc (redQ4 ((holE x : SQ) : QE)) ∈ L4c →
      enc (redQ4 ((holE (x * letterG s) : SQ) : QE)) ∈ L4c := by
    intro x s hx
    rw [map_mul, Submonoid.coe_mul, map_mul, holE_letter, ← dec_enc (redQ4 ((holE x : SQ) : QE))]
    exact L4c_closed.2 s _ hx
  induction hS using Subgroup.closure_induction_right with
  | one =>
    rw [map_one, OneMemClass.coe_one, map_one]
    exact L4c_closed.1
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
    rw [hg, unitary.coe_neg] at this
    exact τE_not_L4c.2 this

/-! ## The sign twist: the congruence subgroup `Γ₁(π)` -/

/-- `Γ₁(π) = {u : u ≡ [[1, *], [0, 1]] mod 1 − ω}`, i.e. `imJ ≡ 0` and `re + imI ≡ 1`; it does
not contain `-1`. -/
def Γ₁π : Subgroup SQ where
  carrier := {u | redπ (u : QE).imJ = 0 ∧ redπ ((u : QE).re + (u : QE).imI) = 1}
  one_mem' := by simp
  mul_mem' {a b} ha hb := by
    simp only [Set.mem_setOf_eq, Submonoid.coe_mul] at *
    rw [redπ_imJ_mul, redπ_reI_mul, ha.1, ha.2, hb.1, hb.2]
    constructor <;> ring
  inv_mem' {a} ha := by
    simp only [Set.mem_setOf_eq] at *
    obtain ⟨h1, h2⟩ := ha
    have hd := congrArg redπ (nrd_SQ a)
    rw [redπ_nrd, h1, h2, map_one] at hd
    refine ⟨?_, ?_⟩
    · rw [coe_inv_SQ, QuaternionAlgebra.imJ_star, map_neg, h1, neg_zero]
    · rw [coe_inv_SQ, QuaternionAlgebra.re_star, QuaternionAlgebra.imI_star, one_mul,
        add_neg_cancel_right]
      linear_combination hd

theorem neg_one_not_mem_Γ₁π : (-1 : SQ) ∉ Γ₁π := by
  rintro ⟨-, h⟩
  revert h
  rw [unitary.coe_neg, OneMemClass.coe_one]
  decide

/-- `±Γ₀`. -/
def Γ₀pm : Subgroup SQ where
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
def Γ₀' : Subgroup SQ := Γ₀pm ⊓ Γ₁π

theorem conj_mem_Γ₀pm {γ : SQ} (h : γ ∈ Γ₀pm) : τE * γ * τE⁻¹ ∈ Γ₀pm := by
  rcases h with h | h
  · exact Or.inl (conj_mem_Γ₀ h)
  · exact Or.inr (by simpa [mul_neg, neg_mul] using conj_mem_Γ₀ h)

theorem τE_sq_mem : τE * τE ∈ Γ₀pm := Or.inr (by rw [τE_sq, neg_neg]; exact w₂_mem)

theorem conj_inv_mem_Γ₀pm {γ : SQ} (h : γ ∈ Γ₀pm) : τE⁻¹ * γ * τE ∈ Γ₀pm := by
  have e : τE⁻¹ * γ * τE = (τE * τE)⁻¹ * (τE * γ * τE⁻¹) * (τE * τE) := by group
  rw [e]
  exact Γ₀pm.mul_mem (Γ₀pm.mul_mem (Γ₀pm.inv_mem τE_sq_mem) (conj_mem_Γ₀pm h)) τE_sq_mem

theorem τE_not_mem_Γ₀pm : τE ∉ Γ₀pm := by
  rintro (h | h)
  · exact τE_not_mem.1 h.1
  · exact τE_not_mem.2 h.1

/-- **The lift of `π₁(M_V)`:** `ΓV = Γ₁(π) ∩ (±Γ₀ ∪ τ(±Γ₀))`. -/
def ΓV : Subgroup SQ where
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
  refine ⟨?_, ?_⟩ <;> rw [unitary.coe_neg] <;> decide

theorem negτE_mem : -τE ∈ ΓV := by
  refine ⟨negτE_mem_Γ₁π, Or.inr ?_⟩
  rw [mul_neg, inv_mul_cancel]
  exact Or.inr (by rw [neg_neg]; exact Γ₀.one_mem)

/-- Right-coset representatives `1, -τ` of `Γ₀'` in `ΓV`. -/
def g₂ : Fin 2 → ΓV := ![1, ⟨-τE, negτE_mem⟩]

theorem Γ₀'_le_ΓV : Γ₀' ≤ ΓV := fun _ h => ⟨h.2, Or.inl h.1⟩

theorem g₂_zero : (g₂ 0 : SQ) = 1 := rfl

theorem g₂_one : (g₂ 1 : SQ) = -τE := rfl

/-- **`Γ₀'` has index `2` in `ΓV`.** -/
theorem index_two : ∀ γ : ΓV, ∃! i, (γ : SQ) * ((g₂ i : SQ))⁻¹ ∈ Γ₀' := by
  intro γ
  obtain ⟨hπ, hγ⟩ := γ.2
  have h0 : (γ : SQ) * ((g₂ 0 : SQ))⁻¹ ∈ Γ₀' ↔ (γ : SQ) ∈ Γ₀pm := by
    rw [g₂_zero, inv_one, mul_one]
    exact ⟨fun h => h.1, fun h => ⟨h, hπ⟩⟩
  have h1 : (γ : SQ) * ((g₂ 1 : SQ))⁻¹ ∈ Γ₀' ↔ τE⁻¹ * (γ : SQ) ∈ Γ₀pm := by
    rw [g₂_one]
    have hm : (γ : SQ) * (-τE)⁻¹ ∈ Γ₁π := Γ₁π.mul_mem hπ (Γ₁π.inv_mem negτE_mem_Γ₁π)
    have e : (γ : SQ) * (-τE)⁻¹ = -(τE * (τE⁻¹ * (γ : SQ)) * τE⁻¹) := by
      rw [inv_neg, mul_neg]; group
    constructor
    · rintro ⟨h, -⟩
      rw [e] at h
      have h' : τE * (τE⁻¹ * (γ : SQ)) * τE⁻¹ ∈ Γ₀pm := by
        simpa using Γ₀pm.mul_mem (show (-1 : SQ) ∈ Γ₀pm from Or.inr (by simp [Γ₀.one_mem])) h
      have := conj_inv_mem_Γ₀pm h'
      simpa [mul_assoc] using this
    · intro h
      refine ⟨?_, hm⟩
      rw [e]
      have := Γ₀pm.mul_mem (show (-1 : SQ) ∈ Γ₀pm from Or.inr (by simp [Γ₀.one_mem]))
        (conj_mem_Γ₀pm h)
      simpa using this
  have hne : ¬ ((γ : SQ) ∈ Γ₀pm ∧ τE⁻¹ * (γ : SQ) ∈ Γ₀pm) := by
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
theorem Γ₀'_pm (g : SQ) (h : g ∈ Γ₀') : g ∈ Γ₀ ∨ -g ∈ Γ₀ := h.1

theorem Γ₀_pm' (g : SQ) (h : g ∈ Γ₀) : g ∈ Γ₀' ∨ -g ∈ Γ₀' := by
  have hb : redπ (g : QE).imJ = 0 := h.2
  have hd := congrArg redπ (nrd_SQ g)
  rw [redπ_nrd, hb, map_one] at hd
  have hu : redπ ((g : QE).re + (g : QE).imI) = 1 ∨ redπ ((g : QE).re + (g : QE).imI) = -1 := by
    generalize redπ ((g : QE).re + (g : QE).imI) = a at hd ⊢
    generalize redπ (g : QE).re = b at hd
    generalize redπ ((g : QE).imJ + (g : QE).imK) = d at hd
    revert a b d; decide
  rcases hu with hu | hu
  · exact Or.inl ⟨Or.inl h, hb, hu⟩
  · refine Or.inr ⟨Or.inr (by rwa [neg_neg]), ?_, ?_⟩
    · rw [unitary.coe_neg, QuaternionAlgebra.imJ_neg, map_neg, hb, neg_zero]
    · rw [unitary.coe_neg, QuaternionAlgebra.re_neg, QuaternionAlgebra.imI_neg, ← neg_add,
        map_neg, hu, neg_neg]

theorem neg_one_not_mem_Γ₀' : (-1 : SQ) ∉ Γ₀' := fun h => neg_one_not_mem_Γ₁π h.2

/-! ## Transfer along an injective ring map `ℤ[ω] → K` -/

section Transfer

open Matrix

variable {K : Type*} [CommRing K] (ι : Eis →+* K)

theorem ι_ωE_sq : ι ωE ^ 2 + ι ωE + 1 = 0 := by
  rw [← map_pow, ← map_add, ← map_one ι, ← map_add, ωE_sq, map_zero]

theorem ι_cE_sq : ι cE ^ 2 - ι cE + 1 = 0 := by
  rw [← map_pow, ← map_sub, ← map_one ι, ← map_add, cE_sq, map_zero]

/-- **The one coordinate bridge.** Riley's matrices form a Riley pair in `M₂(K)`:
`n = X − 1`, `p = Y(ι ω) − 1`. -/
def pairK : RileyPair (Matrix (Fin 2) (Fin 2) K) (ι cE) where
  n := (rX : SpecialLinearGroup (Fin 2) K).1 - 1
  p := (rY (ι ωE) : SpecialLinearGroup (Fin 2) K).1 - 1
  n_mul_n := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [rX, rileyX, mul_apply, Fin.sum_univ_two]
  p_mul_p := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [rY, rileyY, mul_apply, Fin.sum_univ_two]
  anticomm := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [rX, rileyX, rY, rileyY, mul_apply, Fin.sum_univ_two, algebraMap_matrix_apply]

/-- The algebra map `ℍ[K, 0, 1, ι c] → M₂(K)` of the Riley pair (the universal property). -/
noncomputable def ψK := ((pairK ι).toBasis (mul_one_sub_eq (ι_cE_sq ι))).liftHom

theorem ψK_00 (q : ℍ[K,0,1,ι cE]) : ψK ι q 0 0 = q.re + q.imI := by
  have hw := ι_ωE_sq ι
  simp [ψK, QuaternionAlgebra.Basis.lift, RileyPair.toBasis, pairK, rX, rileyX, rY, rileyY,
    mul_apply, Fin.sum_univ_two, algebraMap_matrix_apply]
  linear_combination (-q.imI) * hw

theorem ψK_01 (q : ℍ[K,0,1,ι cE]) : ψK ι q 0 1 = q.imJ + q.imK := by
  simp [ψK, QuaternionAlgebra.Basis.lift, RileyPair.toBasis, pairK, rX, rileyX, rY, rileyY,
    mul_apply, Fin.sum_univ_two, algebraMap_matrix_apply]

theorem ψK_10 (q : ℍ[K,0,1,ι cE]) : ψK ι q 1 0 = ι cE * q.imJ := by
  simp [ψK, QuaternionAlgebra.Basis.lift, RileyPair.toBasis, pairK, rX, rileyX, rY, rileyY,
    mul_apply, Fin.sum_univ_two, algebraMap_matrix_apply]
  ring

theorem ψK_11 (q : ℍ[K,0,1,ι cE]) : ψK ι q 1 1 = q.re := by
  simp [ψK, QuaternionAlgebra.Basis.lift, RileyPair.toBasis, pairK, rX, rileyX, rY, rileyY,
    mul_apply, Fin.sum_univ_two, algebraMap_matrix_apply]

theorem det_ψK (q : ℍ[K,0,1,ι cE]) : (ψK ι q).det = nrd q := by
  rw [det_fin_two, ψK_00, ψK_01, ψK_10, ψK_11, nrd_apply]; ring

/-- `SQ → SL(2, K)`: base change to `K`, then the Riley pair. -/
noncomputable def φK : SQ →* SpecialLinearGroup (Fin 2) K where
  toFun u := ⟨ψK ι (mapQ ι cE (u : QE)), by rw [det_ψK, nrd_mapQ, nrd_SQ, map_one]⟩
  map_one' := Subtype.ext (by simp)
  map_mul' a b := Subtype.ext (by simp)

theorem φK_coe (u : SQ) : (φK ι u).1 = ψK ι (mapQ ι cE (u : QE)) := rfl

theorem φK_injective (hι : Function.Injective ι) : Function.Injective (φK ι) := by
  intro a b h
  have e : ∀ i j, (φK ι a).1 i j = (φK ι b).1 i j := fun i j => by rw [h]
  have e00 := e 0 0; have e01 := e 0 1; have e10 := e 1 0; have e11 := e 1 1
  simp only [φK_coe, ψK_00, ψK_01, ψK_10, ψK_11, mapQ_re, mapQ_imI, mapQ_imJ, mapQ_imK] at e00 e01 e10 e11
  have hu := mul_one_sub_eq (ι_cE_sq ι)
  have hJ : ι (a : QE).imJ = ι (b : QE).imJ := by
    linear_combination (1 - ι cE) * e10 - (ι (a : QE).imJ - ι (b : QE).imJ) * hu
  apply Subtype.ext
  apply QuaternionAlgebra.ext
  · exact hι e11
  · exact hι (by linear_combination e00 - e11)
  · exact hι hJ
  · exact hι (by linear_combination e01 - hJ)

/-- Riley's holonomy at `w = ι ω` factors through `ℤ[ω]`. -/
theorem φK_holE {w : K} (hw : w ^ 2 + w + 1 = 0) (hιω : ι ωE = w) :
    (φK ι).comp holE = rileyHolonomy₄₁Of hw := by
  ext x : 1
  fin_cases x
  · apply Subtype.ext
    simp only [MonoidHom.comp_apply, Fin.zero_eta, Fin.isValue, φK_coe]
    rw [holE, holonomyU_of0]
    simp only [rileyHolonomy₄₁Of, PresentedGroup.toGroup.of, rileyGens]
    show ψK ι (mapQ ι cE (1 + (model cE).n)) = _
    rw [map_add, map_one, mapQ_model_n, ψK, map_add, map_one, lift_n]
    simp [pairK]
  · apply Subtype.ext
    simp only [MonoidHom.comp_apply, Fin.mk_one, Fin.isValue, φK_coe]
    rw [holE, holonomyU_of1]
    simp only [rileyHolonomy₄₁Of, PresentedGroup.toGroup.of, rileyGens]
    show ψK ι (mapQ ι cE (1 + (model cE).p)) = _
    rw [map_add, map_one, mapQ_model_p, ψK, map_add, map_one, lift_p]
    simp [pairK, hιω]

theorem φK_neg (a : SQ) : φK ι (-a) = -(φK ι a) := by
  apply Subtype.ext
  rw [SpecialLinearGroup.coe_neg, φK_coe, φK_coe, unitary.coe_neg]
  simp only [map_neg]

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
    (-1 : SpecialLinearGroup (Fin 2) K) ∉ Γ₀'.map (φK ι) ∧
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
    rw [show (-1 : SpecialLinearGroup (Fin 2) K) = φK ι (-1) by
      rw [φK_neg, map_one], Subgroup.mem_map_iff_mem hφ] at h
    exact neg_one_not_mem_Γ₀' h
  · exact existsUnique_map hφ (fun i => (g₁ i : SQ)) (fun γ hγ => index_four ⟨γ, hγ⟩)
  · exact existsUnique_map hφ (fun i => (g₂ i : SQ)) (fun γ hγ => index_two ⟨γ, hγ⟩)

end Transfer

end QOU.Core.RileyFigureEightCover
