import QOU.Core.IdealGluingCycles
import QOU.Core.RileyIdealTriangulations
import QOU.Core.RileyKnotGroups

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
