import Mathlib.Topology.Covering.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.GroupTheory.Perm.Finite

/-!
# A symmetry of a map permutes its branch locus

Bean qou-6pib. Let `p : E → X` be any map of topological spaces. Its branch locus `branchLocus p` is
the set of points of `X` that `p` does not evenly cover. If homeomorphisms `φ` of `E` and `g` of `X`
satisfy `p ∘ φ = g ∘ p`, then `g` maps the branch locus onto itself (`mem_branchLocus_iff`).

**Why.** `φ` carries `p ⁻¹' U` to `p ⁻¹' (g U)` over `g`, so it carries a trivialisation over a
neighbourhood `U` of `x` to one over the neighbourhood `g U` of `g x`.

If the branch locus is finite, a power of `g` fixes each of its points (`exists_iterate_eq_self`).
For the scaling `g x = l x` with a nonzero cancellable branch point this makes `l` a root of unity
(`exists_pow_eq_one`): the covering-space step that `QOU.MassTheory.BranchLocusFiniteOrder` left in
prose.

No separation, connectedness, local or finiteness hypothesis on `E`, `X` or `p` is used, not even
continuity of `p`.
-/

namespace BranchLocus

open Set

variable {E E' X X' : Type*} [TopologicalSpace E] [TopologicalSpace E'] [TopologicalSpace X]
  [TopologicalSpace X'] {p : E → X} {p' : E' → X'}

/-- Being evenly covered is transported along an isomorphism of maps. -/
theorem isEvenlyCovered_map (φ : E ≃ₜ E') (g : X ≃ₜ X') (h : ∀ e, p' (φ e) = g (p e)) {x : X}
    {I : Type*} [TopologicalSpace I] (hx : IsEvenlyCovered p x I) :
    IsEvenlyCovered p' (g x) I := by
  obtain ⟨hI, U, hxU, hU, hpU, H, hH⟩ := hx
  have hiff : ∀ e, e ∈ p ⁻¹' U ↔ φ e ∈ p' ⁻¹' (g.symm ⁻¹' U) := fun e => by simp [h]
  have hiff' : ∀ y, y ∈ U ↔ g y ∈ g.symm ⁻¹' U := fun y => by simp
  refine ⟨hI, g.symm ⁻¹' U, by simpa using hxU, hU.preimage g.symm.continuous, ?_,
    (φ.subtype hiff).symm.trans (H.trans ((g.subtype hiff').prodCongr (Homeomorph.refl I))), ?_⟩
  · have : p' ⁻¹' (g.symm ⁻¹' U) = φ.symm ⁻¹' (p ⁻¹' U) := by
      ext e; simpa using (hiff (φ.symm e)).symm
    rw [this]; exact hpU.preimage φ.symm.continuous
  · intro y
    obtain ⟨e, rfl⟩ := (φ.subtype hiff).surjective y
    have h1 := hH e
    simp only [Homeomorph.trans_apply, Homeomorph.symm_apply_apply]
    change g (H e).1.1 = p' (φ e)
    rw [h1, h]

/-- The points of `X` that `p` does not evenly cover. -/
def branchLocus (p : E → X) : Set X := {x | ¬ IsEvenlyCovered p x (p ⁻¹' {x})}

/-- An isomorphism of maps matches the branch loci. -/
theorem mem_branchLocus_iff (φ : E ≃ₜ E') (g : X ≃ₜ X') (h : ∀ e, p' (φ e) = g (p e)) (x : X) :
    g x ∈ branchLocus p' ↔ x ∈ branchLocus p := by
  refine not_congr ⟨fun hx => ?_, fun hx => ?_⟩
  · have := isEvenlyCovered_map φ.symm g.symm (p := p') (p' := p)
      (fun e => g.injective (by rw [← h, φ.apply_symm_apply, g.apply_symm_apply])) hx
    rw [g.symm_apply_apply] at this
    exact this.to_isEvenlyCovered_preimage
  · exact (isEvenlyCovered_map φ g h hx).to_isEvenlyCovered_preimage

/-- If the branch locus is finite, some positive power of `g` fixes every branch point. -/
theorem exists_iterate_eq_self (φ : E ≃ₜ E) (g : X ≃ₜ X) (h : ∀ e, p (φ e) = g (p e))
    (hfin : (branchLocus p).Finite) :
    ∃ n, 0 < n ∧ ∀ x ∈ branchLocus p, g^[n] x = x := by
  haveI := hfin.to_subtype
  let s : Equiv.Perm (branchLocus p) :=
    g.toEquiv.subtypeEquiv fun x => (mem_branchLocus_iff φ g h x).symm
  refine ⟨orderOf s, orderOf_pos s, fun x hx => ?_⟩
  have hs : ∀ (n : ℕ) (y : branchLocus p), (((s ^ n) y : branchLocus p) : X) = g^[n] y := by
    intro n
    induction n with
    | zero => intro y; rfl
    | succ n ih => intro y; rw [pow_succ, Equiv.Perm.mul_apply, ih]; rfl
  rw [← hs _ ⟨x, hx⟩, pow_orderOf_eq_one]; rfl

/-- **Scalings.** If `x ↦ l x` lifts to a homeomorphism upstairs, the branch locus is finite, and
some branch point can be cancelled, then `l` is a root of unity. -/
theorem exists_pow_eq_one {M : Type*} [Monoid M] [TopologicalSpace M] {p : E → M} (φ : E ≃ₜ E)
    (g : M ≃ₜ M) {l : M} (hg : ∀ x, g x = l * x) (h : ∀ e, p (φ e) = l * p e)
    (hfin : (branchLocus p).Finite) {b : M} (hb : b ∈ branchLocus p) (hreg : IsRightRegular b) :
    ∃ n, 0 < n ∧ l ^ n = 1 := by
  obtain ⟨n, hn, hfix⟩ := exists_iterate_eq_self φ g (fun e => by rw [h, hg]) hfin
  refine ⟨n, hn, hreg ?_⟩
  have hit : ∀ k : ℕ, g^[k] b = l ^ k * b := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => rw [Function.iterate_succ_apply', ih, hg, pow_succ', mul_assoc]
  simpa [hit] using hfix b hb

end BranchLocus
