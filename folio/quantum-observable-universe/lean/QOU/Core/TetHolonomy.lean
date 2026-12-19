/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.DevelopedTets

/-!
# QOU.Core.TetHolonomy — the holonomies of closed walks move the developed tetrahedra

A walk of face crossings from the tetrahedron `i₀` back to `i₀` has a holonomy `γ ∈ SL(2, ℂ)`
(`QOU.Core.IdealGluingCycles.Reach`). This module records the group structure of these walks
and how the closed ones act on the developed tetrahedra:

* walks compose (`Reach.trans`) and reverse (`Reach.symm`), so the holonomies of the closed
  walks at `i₀` form a subgroup `holGroup` of `SL(2, ℂ)`;
* two walks to the same tetrahedron differ by a closed walk (`Reach.closed_of_two`);
* a closed holonomy `γ` acts on the tile indices by `(i, h) ↦ (i, γ h)` (`holAction`). The
  tile `γ · j` in the frame `Φ` is the tile `j` in the frame `Φ γ` (`mem_tetTile_smul`), and
  the same holds for face crossings and gluings (`tetCross_smul`, `tetRel_smul`).

Combined with `QOU.Core.DevelopedTets.mem_tetTile_poincareExt`, the closed holonomies are
symmetries of the developed space: `γ` moves the tile `j` onto the tile `γ · j`.

Group arithmetic only.

-- Ref: [ratcliffe] §11.2 (the holonomy group of a gluing of polyhedra)
-/

namespace QOU.Core.TetHolonomy

open QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.DevelopedTets
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm

variable {n : ℕ} {H : Type*} [Group H] {G : Gluing n} {pair : Fin n → Fin 4 → H}

/-- Walks compose. -/
theorem _root_.QOU.Core.IdealGluingCycles.Reach.trans {i₀ i₁ i : Fin n} {g h : H} (h₁ : Reach G pair i₀ i₁ g)
    (h₂ : Reach G pair i₁ i h) : Reach G pair i₀ i (g * h) := by
  induction h₂ with
  | base => simpa using h₁
  | step k _ ih => simpa [mul_assoc] using Reach.step k ih

/-- One step taken back: crossing the partner face returns to `i`. -/
theorem _root_.QOU.Core.IdealGluingCycles.Reach.step_back (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (i : Fin n) (k : Fin 4) : Reach G pair (G.partner i k).1 i (pair i k) := by
  obtain ⟨-, hpart, -, -, -⟩ := hwf
  have := Reach.step (G := G) (pair := pair) (i₀ := (G.partner i k).1)
    (G.partner i k).2 Reach.base
  rw [hpart, hpp, inv_inv, one_mul] at this
  exact this

/-- Walks reverse. -/
theorem _root_.QOU.Core.IdealGluingCycles.Reach.symm (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    {i₀ i : Fin n} {h : H} (hr : Reach G pair i₀ i h) : Reach G pair i i₀ h⁻¹ := by
  induction hr with
  | base => simpa using (Reach.base : Reach G pair i₀ i₀ 1)
  | step k _ ih =>
    simpa [mul_inv_rev] using (Reach.step_back hwf hpp _ k).trans ih

/-- Two walks from `i₀` to the same tetrahedron differ by a closed walk. -/
theorem _root_.QOU.Core.IdealGluingCycles.Reach.closed_of_two (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    {i₀ i : Fin n} {h h' : H} (hr : Reach G pair i₀ i h) (hr' : Reach G pair i₀ i h') :
    Reach G pair i₀ i₀ (h' * h⁻¹) :=
  hr'.trans (hr.symm hwf hpp)

variable (G pair)

/-- **The holonomy group**: the holonomies of the closed walks at `i₀`. -/
def holGroup (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹) (i₀ : Fin n) :
    Subgroup H where
  carrier := {g | Reach G pair i₀ i₀ g}
  one_mem' := Reach.base
  mul_mem' := fun ha hb => ha.trans hb
  inv_mem' := fun ha => ha.symm hwf hpp

variable {G pair}

section Tiles

variable {i₀ : Fin n} {pair : Fin n → Fin 4 → SL2C}

/-- A closed holonomy moves a tile index: `(i, h) ↦ (i, γ h)`. -/
def holSMul {γ : SL2C} (hγ : Reach G pair i₀ i₀ γ) (j : TetIdx G pair i₀) : TetIdx G pair i₀ :=
  ⟨(j.1.1, γ * j.1.2), hγ.trans j.2⟩

theorem holSMul_one (j : TetIdx G pair i₀) : holSMul (Reach.base : Reach G pair i₀ i₀ 1) j = j := by
  apply Subtype.ext; simp [holSMul]

theorem holSMul_mul {γ δ : SL2C} (hγ : Reach G pair i₀ i₀ γ) (hδ : Reach G pair i₀ i₀ δ)
    (j : TetIdx G pair i₀) : holSMul (hγ.trans hδ) j = holSMul hγ (holSMul hδ j) := by
  apply Subtype.ext; simp [holSMul, mul_assoc]

/-- Two tiles of the same tetrahedron differ by a closed holonomy. -/
theorem exists_holSMul_eq (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (j j' : TetIdx G pair i₀) (hjj : j.1.1 = j'.1.1) :
    ∃ hγ : Reach G pair i₀ i₀ (j'.1.2 * j.1.2⁻¹), holSMul hγ j = j' := by
  obtain ⟨⟨i, h⟩, hr⟩ := j
  obtain ⟨⟨i', h'⟩, hr'⟩ := j'
  simp only at hjj
  subst hjj
  refine ⟨Reach.closed_of_two hwf hpp hr hr', ?_⟩
  apply Subtype.ext
  simp [holSMul]

/-- A closed holonomy commutes with face crossings. -/
theorem tetCross_smul {γ : SL2C} (hγ : Reach G pair i₀ i₀ γ) (j : TetIdx G pair i₀)
    (k : Fin 4) : tetCross (holSMul hγ j) k = holSMul hγ (tetCross j k) := by
  apply Subtype.ext; simp [holSMul, tetCross, mul_assoc]

variable {F : Fin n → Fin 4 → HermForm ℝ} {gp : Fin n → SL2C}

/-- **The moved tile** `γ · j` in the frame `Φ` is the tile `j` in the frame `Φ γ`. -/
theorem mem_tetTile_smul {γ : SL2C} (hγ : Reach G pair i₀ i₀ γ) (Φ : SL2C)
    (j : TetIdx G pair i₀) (p : Fin 3 → ℝ) :
    p ∈ tetTile F gp Φ (holSMul hγ j) ↔ p ∈ tetTile F gp (Φ * γ) j := by
  simp only [tetTile, holSMul, Set.mem_setOf_eq, mul_assoc]

theorem holSMul_injective {γ : SL2C} (hγ : Reach G pair i₀ i₀ γ) {a b : TetIdx G pair i₀}
    (h : holSMul hγ a = holSMul hγ b) : a = b := by
  have h1 := congrArg (fun j : TetIdx G pair i₀ => j.1.1) h
  have h2 := congrArg (fun j : TetIdx G pair i₀ => j.1.2) h
  simp only [holSMul, mul_right_inj] at h1 h2
  exact Subtype.ext (Prod.ext h1 h2)

theorem tetRel_smul_of {γ : SL2C} (hγ : Reach G pair i₀ i₀ γ) (Φ : SL2C) (y : Fin 3 → ℝ)
    {j j' : TetIdx G pair i₀} (h : tetRel F gp (Φ * γ) y j j') :
    tetRel F gp Φ y (holSMul hγ j) (holSMul hγ j') := by
  induction h with
  | rel a b h =>
    obtain ⟨h1, h2, k, rfl⟩ := h
    exact Relation.EqvGen.rel _ _ ⟨(mem_tetTile_smul hγ Φ _ y).2 h1,
      (mem_tetTile_smul hγ Φ _ y).2 h2, k, (tetCross_smul hγ a k).symm⟩
  | refl => exact Relation.EqvGen.refl _
  | symm _ _ _ ih => exact Relation.EqvGen.symm _ _ ih
  | trans _ _ _ _ _ ih₁ ih₂ => exact Relation.EqvGen.trans _ _ _ ih₁ ih₂

/-- **The moved gluing** `γ · j ∼ γ · j'` in the frame `Φ` is the gluing `j ∼ j'` in the frame
`Φ γ`. -/
theorem tetRel_smul (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    {γ : SL2C} (hγ : Reach G pair i₀ i₀ γ) (Φ : SL2C) (y : Fin 3 → ℝ)
    (j j' : TetIdx G pair i₀) :
    tetRel F gp Φ y (holSMul hγ j) (holSMul hγ j') ↔ tetRel F gp (Φ * γ) y j j' := by
  refine ⟨fun h => ?_, tetRel_smul_of hγ Φ y⟩
  have hγ' := hγ.symm hwf hpp
  have := tetRel_smul_of hγ' (Φ * γ) y (by rwa [mul_inv_cancel_right] : tetRel F gp
    ((Φ * γ) * γ⁻¹) y (holSMul hγ j) (holSMul hγ j'))
  have e : ∀ a : TetIdx G pair i₀, holSMul hγ' (holSMul hγ a) = a := fun a => by
    apply Subtype.ext; simp [holSMul]
  rwa [e, e] at this

end Tiles

end QOU.Core.TetHolonomy
