import QOU.Core.CuspLinkCuspGroup
import QOU.Core.CuspLinkLabel

/-!
# Closed walks act on the labelled tiles

The closed walks around a cusp with their labels form a group (`labelGroup`). It acts on the labelled tiles, and moves the
relation at a point along with the translation of the plane (`labelRel_smul`). Near a point `y` with a star of tiles, the
relation at a point `z` of the star is contained in the relation at `y` (`labelRel_near`).

-- Ref: [thurston1978] Ch. 4 (the cusp group acts on the link plane by translations)
-/

set_option autoImplicit false

namespace QOU.Core.CuspLinkLabel

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.CuspWalk QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.CuspLinkTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient QOU.Core.CuspLinkCuspGroup

variable {n : ℕ} {A : Type*} [AddCommGroup A] {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {a : Side n → A}
  {c₀ : Fin n × Fin 4} (W : Fin n × Fin 4 → ℂ × ℂ) (g₀ : SL2C)

/-- The relation at a point near `y` is contained in the relation at `y`. -/
theorem labelRel_near (hwf : G.WellFormed) (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (ha : ∀ d : Side n, d.2.1 ≠ d.2.2 → a (AngledGluing.cross G d) = -a d) {y z : ℂ} {S : Set (LinkIdx G pair c₀)}
    (hy : ∀ k ∈ S, y ∈ linkTile W g₀ k)
    (hS : ∀ k ∈ S, z ∈ linkTile W g₀ k → ∀ k', linkRel W g₀ z k k' → k' ∈ S) {u v : LabelIdx G pair a c₀}
    (r : labelRel W g₀ z u v) (hu : u.1.1 ∈ S) : labelRel W g₀ y u v := by
  have h1 : ∀ u v : LabelIdx G pair a c₀, labelStep W g₀ z u v → u.1.1 ∈ S → labelRel W g₀ y u v ∧ v.1.1 ∈ S := by
    rintro u _ ⟨i1, i2, k, hk, rfl⟩ hu
    have hv := hS _ hu i1 _ (.rel _ _ ⟨i1, i2, k, hk, rfl⟩)
    exact ⟨.rel _ _ ⟨hy _ hu, hy _ hv, k, hk, rfl⟩, hv⟩
  have h2 : (u.1.1 ∈ S → labelRel W g₀ y u v ∧ v.1.1 ∈ S) ∧ (v.1.1 ∈ S → labelRel W g₀ y v u ∧ u.1.1 ∈ S) := by
    clear hu
    induction r with
    | rel u v h => exact ⟨h1 u v h, h1 v u (h.symm W g₀ hwf hpp ha)⟩
    | refl u => exact ⟨fun h => ⟨.refl _, h⟩, fun h => ⟨.refl _, h⟩⟩
    | symm _ _ _ ih => exact ⟨ih.2, ih.1⟩
    | trans _ _ _ _ _ i1 i2 =>
      exact ⟨fun h => ⟨.trans _ _ _ (i1.1 h).1 (i2.1 (i1.1 h).2).1, (i2.1 (i1.1 h).2).2⟩,
        fun h => ⟨.trans _ _ _ (i2.2 h).1 (i1.2 (i2.2 h).2).1, (i1.2 (i2.2 h).2).2⟩⟩
  exact (h2.1 hu).1

/-- A closed walk moves a labelled tile. -/
def labelIdxSMul {t : SL2C} {b : A} (ht : LabelReach G pair a c₀ c₀ t b) (j : LabelIdx G pair a c₀) :
    LabelIdx G pair a c₀ :=
  ⟨(linkIdxSMul ht.toCuspReach j.1.1, b + j.1.2), ht.trans j.2⟩

variable (a c₀) in
/-- **The group of the closed walks with their labels.** -/
def labelGroup (hwf : G.WellFormed) (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹)
    (ha : ∀ d : Side n, d.2.1 ≠ d.2.2 → a (AngledGluing.cross G d) = -a d) : Subgroup (SL2C × Multiplicative A) where
  carrier := {p | LabelReach G pair a c₀ c₀ p.1 p.2.toAdd}
  one_mem' := .base
  mul_mem' h h' := h.trans h'
  inv_mem' h := h.symm hwf hpp ha

/-- **A closed walk moves the relation of the labelled tiles.** -/
theorem labelRel_smul (ψ : Fin n × Fin 4 → ℂ) (hψ : ∀ c, ψ c ≠ 0)
    (hpv : ∀ i k m, m ≠ k → ∃ d : ℂ, linSL (pair i k) (W (i, m)) = d • W ((G.partner i k).1, G.perm i k m) ∧
      d ^ 2 * ψ ((G.partner i k).1, G.perm i k m) = ψ (i, m))
    {μ₀ : ℂ} (hμ₀ : μ₀ ≠ 0) (hg₀ : linSL g₀ (W c₀) = (μ₀, 0))
    (hdet : ∀ i a b, a ≠ b → vdet (W (i, a)) (W (i, b)) ≠ 0) {t : SL2C} {b : A} (ht : LabelReach G pair a c₀ c₀ t b)
    {y : ℂ} {j k : LabelIdx G pair a c₀} (h : labelRel W g₀ y j k) :
    labelRel W g₀ (y + cuspShift g₀ t) (labelIdxSMul ht j) (labelIdxSMul ht k) := by
  induction h with
  | rel u v huv =>
    obtain ⟨hu, hv, f, hf, rfl⟩ := huv
    exact .rel _ _ ⟨(mem_linkTile_smul W g₀ ψ hψ hpv hμ₀ hg₀ hdet ht.toCuspReach _ y).2 hu,
      (mem_linkTile_smul W g₀ ψ hψ hpv hμ₀ hg₀ hdet ht.toCuspReach _ y).2 hv, f, hf,
      Subtype.ext (Prod.ext (linkCross_smul ht.toCuspReach u.1.1 f hf) (add_assoc _ _ _).symm)⟩
  | refl => exact .refl _
  | symm _ _ _ ih => exact .symm _ _ ih
  | trans _ _ _ _ _ ih₁ ih₂ => exact .trans _ _ _ ih₁ ih₂

end QOU.Core.CuspLinkLabel
