import Mathlib.Data.Fintype.Prod
import QOU.Transcendental.MathlibExt.StokesLie.Lie

/-!
# Sections of the Lie algebra sheaf and of the bundle: `exists_section`

A step of `Sections`.

Archimedean step: T2 exists_section
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {ι : Type*} [LinearOrder ι] {V : ι → Type*} [∀ i, NormedAddCommGroup (V i)]
  [∀ i, NormedSpace ℂ (V i)]

namespace Graded

variable (M : Graded ℂ ι V)

/-- **Every section of the sheaf of Lie algebras is a holomorphic section of the bundle.** -/
theorem exists_section (q : ℂˣ) {S : ι → ι → Prop} {D : Set (ℂˣ ⧸ Subgroup.zpowers q)}
    {f : ℂˣ → ∀ i j : ι, V j →L[ℂ] V i} (hf : M.LieSection q S (QuotientGroup.mk ⁻¹' D) f) :
    ∃ s, M.IsSection q S D s ∧ ∀ z : ℂˣ, (z : ℂˣ ⧸ Subgroup.zpowers q) ∈ D →
      s z = M.cls q S z (M.res S (f z)) := by
  have h1 : ∀ z : ℂˣ, (z : ℂˣ ⧸ Subgroup.zpowers q) ∈ D →
      M.cls q S (q * z) (M.res S (f (q * z))) = M.cls q S z (M.res S (f z)) := by
    intro z hz
    rw [← M.cls_step q S z]
    congr 1
    funext p
    exact (M.shift_iff q z f _ _).1 (hf.shift z hz (by
      change ((q * z : ℂˣ) : ℂˣ ⧸ Subgroup.zpowers q) ∈ D
      rwa [mk_mul]) _ _)
  have h2 : ∀ (n : ℕ) (z : ℂˣ), (z : ℂˣ ⧸ Subgroup.zpowers q) ∈ D →
      ((q ^ n * z : ℂˣ) : ℂˣ ⧸ Subgroup.zpowers q) ∈ D ∧
      M.cls q S (q ^ n * z) (M.res S (f (q ^ n * z))) = M.cls q S z (M.res S (f z)) := by
    intro n z hz
    induction n with
    | zero => simpa using hz
    | succ n ih =>
      rw [pow_succ', mul_assoc, mk_mul]
      exact ⟨ih.1, (h1 _ ih.1).trans ih.2⟩
  have h3 : ∀ z w : ℂˣ, (z : ℂˣ ⧸ Subgroup.zpowers q) = w → (w : ℂˣ ⧸ Subgroup.zpowers q) ∈ D →
      M.cls q S z (M.res S (f z)) = M.cls q S w (M.res S (f w)) := by
    intro z w h hw
    obtain ⟨k, hk⟩ := QuotientGroup.eq.1 h
    have hwz : w = q ^ k * z := by
      rw [show q ^ k = z⁻¹ * w from hk, mul_comm, mul_inv_cancel_left]
    obtain ⟨n, rfl | rfl⟩ := k.eq_nat_or_neg
    · rw [hwz, zpow_natCast]
      exact ((h2 n z (h ▸ hw)).2).symm
    · have : z = q ^ n * w := by rw [hwz, zpow_neg, zpow_natCast, mul_inv_cancel_left]
      rw [this]
      exact (h2 n w hw).2
  have h4 : ∀ v : ℂˣ ⧸ Subgroup.zpowers q, ∃ t : M.Total q S, ∀ z : ℂˣ,
      (z : ℂˣ ⧸ Subgroup.zpowers q) = v → v ∈ D → t = M.cls q S z (M.res S (f z)) := by
    intro v
    obtain ⟨w, rfl⟩ := QuotientGroup.mk_surjective v
    exact ⟨_, fun z hz hv => h3 w z hz.symm (hz ▸ hv)⟩
  choose s hs using h4
  refine ⟨s, ⟨fun v hv => ?_, fun z => M.res S (f z), fun p => hf.holo _ _, fun z hz =>
    hs _ z rfl hz⟩, fun z hz => hs _ z rfl hz⟩
  obtain ⟨w, rfl⟩ := QuotientGroup.mk_surjective v
  rw [hs _ w rfl hv, proj_cls]

end Graded

end MathlibExt.StokesLie
