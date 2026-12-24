import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Data.Set.Finite.Lemmas

/-!
# Choosing one point of each orbit inside a set that meets every orbit finitely

Let `Γ` be a subgroup of a group `G`, acting by right multiplication, and `S ⊆ G` a set that
meets every orbit `xΓ`, only finitely many times. Given an injective function `f` from `G` to a
linear order, keeping the points of `S` at which `f` is smallest on their orbit inside `S`
selects exactly one point of every orbit: `existsUnique_mul_mem_orbitSelect`. This turns a
Siegel set, which covers `G` under `Γ` with finite overlaps, into a fundamental domain.
-/

namespace Subgroup

variable {G L : Type*} [Group G] [LinearOrder L] (Γ : Subgroup G) (S : Set G) (f : G → L)

/-- The points of `S` at which `f` is smallest among the points of their `Γ`-orbit in `S`. -/
def orbitSelect : Set G := {y | y ∈ S ∧ ∀ γ ∈ Γ, y * γ ∈ S → f y ≤ f (y * γ)}

theorem orbitSelect_subset : orbitSelect Γ S f ⊆ S := fun _ h => h.1

theorem orbitSelect_eq :
    orbitSelect Γ S f = S ∩ ⋂ γ : Γ, {y | y * γ ∈ S → f y ≤ f (y * γ)} := by
  ext y
  simp [orbitSelect]

variable {Γ S f}

/-- If `S` meets every orbit, finitely often, then the selection meets every orbit exactly
once. -/
theorem existsUnique_mul_mem_orbitSelect (hf : Function.Injective f)
    (hcover : ∀ x, ∃ γ ∈ Γ, x * γ ∈ S) (hfin : ∀ x ∈ S, {γ | γ ∈ Γ ∧ x * γ ∈ S}.Finite)
    (x : G) : ∃! γ : Γ, x * γ ∈ orbitSelect Γ S f := by
  obtain ⟨γ0, hγ0, hx0⟩ := hcover x
  have hA : {γ | γ ∈ Γ ∧ x * γ ∈ S}.Finite := by
    refine ((hfin _ hx0).image (γ0 * ·)).subset ?_
    rintro γ ⟨hγ, hxγ⟩
    refine ⟨γ0⁻¹ * γ, ⟨Γ.mul_mem (Γ.inv_mem hγ0) hγ, ?_⟩, ?_⟩
    · rwa [← mul_assoc, mul_assoc x, mul_inv_cancel, mul_one]
    · simp only [mul_inv_cancel_left]
  obtain ⟨γ, ⟨hγ, hxγ⟩, hmin⟩ := Set.exists_min_image _ (fun γ => f (x * γ)) hA ⟨γ0, hγ0, hx0⟩
  have huniq (a b : G) (ha : a ∈ Γ) (hb : b ∈ Γ) (hxa : x * a ∈ orbitSelect Γ S f)
      (hxb : x * b ∈ orbitSelect Γ S f) : a = b := by
    have h1 := hxa.2 (a⁻¹ * b) (Γ.mul_mem (Γ.inv_mem ha) hb)
      (by rw [mul_assoc, mul_inv_cancel_left]; exact hxb.1)
    have h2 := hxb.2 (b⁻¹ * a) (Γ.mul_mem (Γ.inv_mem hb) ha)
      (by rw [mul_assoc, mul_inv_cancel_left]; exact hxa.1)
    rw [mul_assoc, mul_inv_cancel_left] at h1 h2
    exact mul_left_cancel (hf (le_antisymm h1 h2))
  have hmem : x * γ ∈ orbitSelect Γ S f := by
    refine ⟨hxγ, fun δ hδ hxγδ => ?_⟩
    rw [mul_assoc] at hxγδ ⊢
    exact hmin (γ * δ) ⟨Γ.mul_mem hγ hδ, hxγδ⟩
  exact ⟨⟨γ, hγ⟩, hmem, fun γ' h' => Subtype.ext (huniq _ _ γ'.2 hγ h' hmem)⟩

end Subgroup
