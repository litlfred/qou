/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.RileyPoincareWords
import QOU.Core.TetHolonomy

/-!
# The relations of the ideal triangulations of `4₁` and `5₂`

`QOU.Core.RileyPoincareWords` writes the face pairings of the two and three ideal tetrahedra as
words in Riley's generators `X`, `Y` of `SL(2, R)`. Here the same words are taken in two elements
`x, y` of any group.

* `figWord_hol`, `ftWord_hol`: every edge cycle gives the trivial word as soon as `x` and `y`
  satisfy the one relation `W x W⁻¹ y⁻¹ = 1` of the knot group. For `4₁` two of the four cycles
  are freely trivial, for `5₂` four of the six.
* `figReach_all`, `ftReach_all`: if `x, y` generate the group, every element is the holonomy of a
  closed walk of face crossings at tetrahedron `0`.
* `figWord_map`, `ftWord_map`: Riley's holonomies carry the words in the generators of the knot
  group to the face pairings.

-- Ref: [riley1975]; [ratcliffe] §11.2 (side and cycle relations)
-/

namespace QOU.Core.RileyGluingPresentation

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles
open QOU.Core.RileyIdealTriangulations QOU.Core.RileyPoincareWords QOU.Core.RileyKnotGroups

/-! The entries of an explicit list. -/

private theorem vec2 {α : Type*} (a b : α) :
    ![a, b] 0 = a ∧ ![a, b] 1 = b :=
  ⟨rfl, rfl⟩

private theorem vec3 {α : Type*} (a b c : α) :
    ![a, b, c] 0 = a ∧ ![a, b, c] 1 = b ∧ ![a, b, c] 2 = c :=
  ⟨rfl, rfl, rfl⟩

private theorem vec4 {α : Type*} (a b c d : α) :
    ![a, b, c, d] 0 = a ∧ ![a, b, c, d] 1 = b ∧ ![a, b, c, d] 2 = c ∧ ![a, b, c, d] 3 = d :=
  ⟨rfl, rfl, rfl, rfl⟩

variable {H : Type*} [Group H]

/-- The words of the `4₁` face pairings. -/
def figWord (x y : H) : Fin 2 → Fin 4 → H :=
  ![![y * x⁻¹, x⁻¹ * y, x⁻¹ * y * x⁻¹, x⁻¹],
    ![y⁻¹ * x, x, x * y⁻¹, x * y⁻¹ * x]]

/-- The words of the `5₂` face pairings. -/
def ftWord (x y : H) : Fin 3 → Fin 4 → H :=
  ![![y * x * y⁻¹ * x⁻¹ * y * x⁻¹ * y⁻¹, y * x * y⁻¹ * x⁻¹, x * y * x⁻¹ * y⁻¹, 1],
    ![y * x * y⁻¹ * x * y * x⁻¹ * y⁻¹, x * y * x⁻¹ * y⁻¹,
      y * x * y⁻¹ * x⁻¹ * y⁻¹ * x * y * x⁻¹ * y⁻¹, 1],
    ![y * x * y⁻¹ * x⁻¹ * y * x * y * x⁻¹ * y⁻¹, 1, y * x * y⁻¹ * x⁻¹, 1]]

/-- **Paired faces carry inverse words** (`4₁`). -/
theorem figWord_partner (x y : H) (i : Fin 2) (k : Fin 4) :
    figWord x y (figGluing.partner i k).1 (figGluing.partner i k).2 = (figWord x y i k)⁻¹ := by
  fin_cases i <;> fin_cases k <;> simp [figWord, figGluing, mul_assoc]

/-- **Paired faces carry inverse words** (`5₂`). -/
theorem ftWord_partner (x y : H) (i : Fin 3) (k : Fin 4) :
    ftWord x y (ftGluing.partner i k).1 (ftGluing.partner i k).2 = (ftWord x y i k)⁻¹ := by
  fin_cases i <;> fin_cases k <;> simp [ftWord, ftGluing, mul_assoc]

/-- **Every `4₁` edge cycle is a consequence of the relation of the knot group.** -/
theorem figWord_hol {x y : H}
    (hr : (x⁻¹ * y * x * y⁻¹) * x * (x⁻¹ * y * x * y⁻¹)⁻¹ * y⁻¹ = 1) (r : Fin 4) :
    cycleHol figGluing (fun f => figWord x y f.1 f.2) (figReps r) (figPeriod r) = 1 := by
  fin_cases r
  · change cycleHol figGluing (fun f => figWord x y f.1 f.2) (figReps 0) (figPeriod 0) = 1
    rw [cycleHol_eq, show figPeriod 0 = 6 from rfl, figGluing_exits_0]
    simp only [figWord, vec2, vec3, vec4, List.map_cons, List.map_nil, List.prod_cons,
      List.prod_nil]
    calc _ = (y⁻¹ * x * y⁻¹) * ((x⁻¹ * y * x * y⁻¹) * x * (x⁻¹ * y * x * y⁻¹)⁻¹ * y⁻¹)⁻¹ * (y⁻¹ * x * y⁻¹)⁻¹ := by group
      _ = 1 := by rw [hr]; group
  · change cycleHol figGluing (fun f => figWord x y f.1 f.2) (figReps 1) (figPeriod 1) = 1
    rw [cycleHol_eq, show figPeriod 1 = 6 from rfl, figGluing_exits_1]
    simp only [figWord, vec2, vec3, vec4, List.map_cons, List.map_nil, List.prod_cons,
      List.prod_nil]
    group
  · change cycleHol figGluing (fun f => figWord x y f.1 f.2) (figReps 2) (figPeriod 2) = 1
    rw [cycleHol_eq, show figPeriod 2 = 6 from rfl, figGluing_exits_2]
    simp only [figWord, vec2, vec3, vec4, List.map_cons, List.map_nil, List.prod_cons,
      List.prod_nil]
    calc _ = (y * x * y⁻¹ * x⁻¹ * y * x⁻¹ * y⁻¹ * x) * ((x⁻¹ * y * x * y⁻¹) * x * (x⁻¹ * y * x * y⁻¹)⁻¹ * y⁻¹) * (y * x * y⁻¹ * x⁻¹ * y * x⁻¹ * y⁻¹ * x)⁻¹ := by group
      _ = 1 := by rw [hr]; group
  · change cycleHol figGluing (fun f => figWord x y f.1 f.2) (figReps 3) (figPeriod 3) = 1
    rw [cycleHol_eq, show figPeriod 3 = 6 from rfl, figGluing_exits_3]
    simp only [figWord, vec2, vec3, vec4, List.map_cons, List.map_nil, List.prod_cons,
      List.prod_nil]
    group

/-- **Every `5₂` edge cycle is a consequence of the relation of the knot group.** -/
theorem ftWord_hol {x y : H}
    (hr : (x * y * x⁻¹ * y⁻¹ * x * y) * x * (x * y * x⁻¹ * y⁻¹ * x * y)⁻¹ * y⁻¹ = 1)
    (r : Fin 6) :
    cycleHol ftGluing (fun f => ftWord x y f.1 f.2) (ftReps r) (ftPeriod r) = 1 := by
  fin_cases r
  · change cycleHol ftGluing (fun f => ftWord x y f.1 f.2) (ftReps 0) (ftPeriod 0) = 1
    rw [cycleHol_eq, show ftPeriod 0 = 7 from rfl, ftGluing_exits_0]
    simp only [ftWord, vec2, vec3, vec4, List.map_cons, List.map_nil, List.prod_cons,
      List.prod_nil]
    group
  · change cycleHol ftGluing (fun f => ftWord x y f.1 f.2) (ftReps 1) (ftPeriod 1) = 1
    rw [cycleHol_eq, show ftPeriod 1 = 6 from rfl, ftGluing_exits_1]
    simp only [ftWord, vec2, vec3, vec4, List.map_cons, List.map_nil, List.prod_cons,
      List.prod_nil]
    calc _ = (y * x * y⁻¹ * x⁻¹ * y * x * y⁻¹ * x⁻¹) * ((x * y * x⁻¹ * y⁻¹ * x * y) * x * (x * y * x⁻¹ * y⁻¹ * x * y)⁻¹ * y⁻¹) * (y * x * y⁻¹ * x⁻¹ * y * x * y⁻¹ * x⁻¹)⁻¹ := by group
      _ = 1 := by rw [hr]; group
  · change cycleHol ftGluing (fun f => ftWord x y f.1 f.2) (ftReps 2) (ftPeriod 2) = 1
    rw [cycleHol_eq, show ftPeriod 2 = 7 from rfl, ftGluing_exits_2]
    simp only [ftWord, vec2, vec3, vec4, List.map_cons, List.map_nil, List.prod_cons,
      List.prod_nil]
    group
  · change cycleHol ftGluing (fun f => ftWord x y f.1 f.2) (ftReps 3) (ftPeriod 3) = 1
    rw [cycleHol_eq, show ftPeriod 3 = 6 from rfl, ftGluing_exits_3]
    simp only [ftWord, vec2, vec3, vec4, List.map_cons, List.map_nil, List.prod_cons,
      List.prod_nil]
    calc _ = (y * x * y⁻¹ * x⁻¹ * y * x * y⁻¹ * x⁻¹ * y⁻¹) * ((x * y * x⁻¹ * y⁻¹ * x * y) * x * (x * y * x⁻¹ * y⁻¹ * x * y)⁻¹ * y⁻¹)⁻¹ * (y * x * y⁻¹ * x⁻¹ * y * x * y⁻¹ * x⁻¹ * y⁻¹)⁻¹ := by group
      _ = 1 := by rw [hr]; group
  · change cycleHol ftGluing (fun f => ftWord x y f.1 f.2) (ftReps 4) (ftPeriod 4) = 1
    rw [cycleHol_eq, show ftPeriod 4 = 5 from rfl, ftGluing_exits_4]
    simp only [ftWord, vec2, vec3, vec4, List.map_cons, List.map_nil, List.prod_cons,
      List.prod_nil]
    group
  · change cycleHol ftGluing (fun f => ftWord x y f.1 f.2) (ftReps 5) (ftPeriod 5) = 1
    rw [cycleHol_eq, show ftPeriod 5 = 5 from rfl, ftGluing_exits_5]
    simp only [ftWord, vec2, vec3, vec4, List.map_cons, List.map_nil, List.prod_cons,
      List.prod_nil]
    group

/-- Closed walks at `i` reach a subgroup's worth of elements: a generating set suffices. -/
theorem reach_all_of_gen {n : ℕ} {G : Gluing n} (hwf : G.WellFormed)
    {p : Fin n → Fin 4 → H} (hpp : ∀ i k, p (G.partner i k).1 (G.partner i k).2 = (p i k)⁻¹)
    {i : Fin n} {S : Set H} (hS : ∀ g ∈ S, Reach G p i i g) (hgen : Subgroup.closure S = ⊤)
    (g : H) : Reach G p i i g := by
  have hg : g ∈ Subgroup.closure S := by rw [hgen]; trivial
  induction hg using Subgroup.closure_induction with
  | mem x hx => exact hS x hx
  | one => exact .base
  | mul x y _ _ hx hy => exact hx.trans hy
  | inv x _ hx => exact hx.symm hwf hpp

/-- **Every element of the `4₁` group is the holonomy of a closed walk.** -/
theorem figReach_all {x y : H} (hgen : Subgroup.closure {x, y} = ⊤) (g : H) :
    Reach figGluing (figWord x y) 0 0 g := by
  have hwf := figGluing_wellFormed
  have hpp := figWord_partner x y
  have hy : Reach figGluing (figWord x y) 0 0 y := by
    have h : Reach figGluing (figWord x y) 0 0
        (1 * (figWord x y 0 3)⁻¹ * (figWord x y 1 0)⁻¹) :=
      Reach.step (i := 1) 0 (Reach.step 3 Reach.base)
    simpa [figWord] using h
  have hxy : Reach figGluing (figWord x y) 0 0 (x * y⁻¹) := by
    have h : Reach figGluing (figWord x y) 0 0
        (1 * (figWord x y 0 2)⁻¹ * (figWord x y 1 1)⁻¹) :=
      Reach.step (i := 1) 1 (Reach.step 2 Reach.base)
    simpa [figWord, mul_assoc] using h
  refine reach_all_of_gen hwf hpp ?_ hgen g
  rintro _ (rfl | rfl)
  · simpa using hxy.trans hy
  · exact hy

/-- **Every element of the `5₂` group is the holonomy of a closed walk.** -/
theorem ftReach_all {x y : H} (hgen : Subgroup.closure {x, y} = ⊤) (g : H) :
    Reach ftGluing (ftWord x y) 0 0 g := by
  have hwf := ftGluing_wellFormed
  have hpp := ftWord_partner x y
  have h2 : Reach ftGluing (ftWord x y) 0 2 1 := by
    have h : Reach ftGluing (ftWord x y) 0 2 (1 * (ftWord x y 0 3)⁻¹) := Reach.step 3 Reach.base
    simpa [ftWord] using h
  have h01 : Reach ftGluing (ftWord x y) 0 1 (ftWord x y 0 1)⁻¹ := by
    have h : Reach ftGluing (ftWord x y) 0 1 (1 * (ftWord x y 0 1)⁻¹) := Reach.step 1 Reach.base
    simpa using h
  have h00 : Reach ftGluing (ftWord x y) 0 1 (ftWord x y 0 0)⁻¹ := by
    have h : Reach ftGluing (ftWord x y) 0 1 (1 * (ftWord x y 0 0)⁻¹) := Reach.step 0 Reach.base
    simpa using h
  have h1 : Reach ftGluing (ftWord x y) 0 1 1 := by
    have h : Reach ftGluing (ftWord x y) 0 1 (1 * (ftWord x y 2 1)⁻¹) := Reach.step 1 h2
    simpa [ftWord] using h
  have h12 : Reach ftGluing (ftWord x y) 0 2 (ftWord x y 1 2)⁻¹ := by
    have h : Reach ftGluing (ftWord x y) 0 2 (1 * (ftWord x y 1 2)⁻¹) := Reach.step 2 h1
    simpa using h
  have l01 := h01.trans (h1.symm hwf hpp)
  have l00 := h00.trans (h1.symm hwf hpp)
  have l12 := h12.trans (h2.symm hwf hpp)
  refine reach_all_of_gen hwf hpp ?_ hgen g
  rintro _ (rfl | rfl)
  · have h := (l01.trans l00).trans (l01.symm hwf hpp)
    convert h using 1
    simp only [ftWord, vec2, vec3, vec4]
    group
  · have h := (l01.trans l12).trans (l01.symm hwf hpp)
    convert h using 1
    simp only [ftWord, vec2, vec3, vec4]
    group

variable {K : Type*} [Group K]

theorem figWord_hom (φ : H →* K) (x y : H) (i : Fin 2) (k : Fin 4) :
    φ (figWord x y i k) = figWord (φ x) (φ y) i k := by
  fin_cases i <;> fin_cases k <;> simp [figWord]

theorem ftWord_hom (φ : H →* K) (x y : H) (i : Fin 3) (k : Fin 4) :
    φ (ftWord x y i k) = ftWord (φ x) (φ y) i k := by
  fin_cases i <;> fin_cases k <;> simp [ftWord]

variable {R : Type*} [CommRing R]

/-- **Riley's holonomy of `4₁` carries the words to the face pairings.** -/
theorem figWord_map {ω : R} (hω : ω ^ 2 + ω + 1 = 0) (i : Fin 2) (k : Fin 4) :
    rileyHolonomy₄₁Of hω (figWord (.of 0) (.of 1) i k) = pairW41 ω i k := by
  have h0 : rileyHolonomy₄₁Of hω (.of 0) = rX := PresentedGroup.toGroup.of _
  have h1 : rileyHolonomy₄₁Of hω (.of 1) = rY ω := PresentedGroup.toGroup.of _
  rw [figWord_hom, h0, h1]
  fin_cases i <;> fin_cases k <;> simp only [figWord, pairW41, rXi_eq, rYi_eq] <;> rfl

/-- **Riley's holonomy of `5₂` carries the words to the face pairings.** -/
theorem ftWord_map {u : R} (hu : u ^ 3 - u ^ 2 + 2 * u - 1 = 0) (i : Fin 3) (k : Fin 4) :
    rileyHolonomy₅₂ hu (ftWord (.of 0) (.of 1) i k) = pairW52 u i k := by
  have h0 : rileyHolonomy₅₂ hu (.of 0) = rX := PresentedGroup.toGroup.of _
  have h1 : rileyHolonomy₅₂ hu (.of 1) = rY u := PresentedGroup.toGroup.of _
  rw [ftWord_hom, h0, h1]
  fin_cases i <;> fin_cases k <;> simp only [ftWord, pairW52, rXi_eq, rYi_eq] <;> rfl

/-- The two generators generate a two-generator presented group. -/
theorem closure_pair (rels : Set (FreeGroup (Fin 2))) :
    Subgroup.closure {(.of 0 : PresentedGroup rels), .of 1} = ⊤ := by
  rw [← PresentedGroup.closure_range_of]
  congr 1
  ext g
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff, Set.mem_range, Fin.exists_fin_two, eq_comm]

end QOU.Core.RileyGluingPresentation
