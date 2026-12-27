import QOU.Transcendental.MathlibExt.GelfondSchneider.ExistsFactor
import Mathlib.RingTheory.Coprime.Lemmas

/-!
# An entire function with several zeros of order `r`

The factors at different points are coprime in the ring of entire functions.

Archimedean step: T1 exists_prod_factor
-/

set_option autoImplicit false

namespace MathlibExt.GelfondSchneider

/-- The ring of entire functions. -/
def entire : Subring (ℂ → ℂ) where
  carrier := {f | Differentiable ℂ f}
  mul_mem' := fun h h' => Differentiable.mul h h'
  one_mem' := differentiable_const _
  add_mem' := fun h h' => Differentiable.add h h'
  zero_mem' := differentiable_const _
  neg_mem' := fun h => Differentiable.neg h

/-- If the first `r` derivatives vanish at the points of `S`, the product of the factors splits off. -/
theorem exists_prod_factor {f : ℂ → ℂ} (hf : Differentiable ℂ f) (S : Finset ℂ) (r : ℕ) (h : ∀ a ∈ S, ∀ k < r, iteratedDeriv k f a = 0) :
    ∃ g : ℂ → ℂ, Differentiable ℂ g ∧ ∀ z, f z = (∏ a ∈ S, (z - a) ^ r) * g z := by
  let l : ℂ → entire := fun a => ⟨fun z => z - a, differentiable_id.sub_const a⟩
  let F : entire := ⟨f, hf⟩
  have hd : ∏ a ∈ S, l a ^ r ∣ F := by
    refine Finset.prod_dvd_of_coprime (fun a _ b _ hab => ?_) fun a ha => ?_
    · refine IsCoprime.pow ⟨⟨fun _ => (b - a)⁻¹, differentiable_const _⟩, ⟨fun _ => -(b - a)⁻¹, differentiable_const _⟩, ?_⟩
      refine Subtype.ext (funext fun z => ?_)
      show (b - a)⁻¹ * (z - a) + -(b - a)⁻¹ * (z - b) = 1
      have : b - a ≠ 0 := sub_ne_zero.2 (Ne.symm hab)
      field_simp
      ring
    · obtain ⟨g, hg, e⟩ := exists_factor hf a r (h a ha)
      exact ⟨⟨g, hg⟩, Subtype.ext (funext e)⟩
  obtain ⟨g, hg⟩ := hd
  refine ⟨g, g.2, fun z => ?_⟩
  have h1 := congrFun (congrArg Subtype.val hg) z
  rw [show f z = F.1 z from rfl, h1]
  show ((∏ a ∈ S, l a ^ r : entire) : ℂ → ℂ) z * _ = _
  rw [← Subring.coe_subtype, map_prod, Finset.prod_apply]
  rfl

end MathlibExt.GelfondSchneider
