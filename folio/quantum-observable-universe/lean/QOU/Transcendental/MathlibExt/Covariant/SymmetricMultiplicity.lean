import MathlibExt.RingTheory.Coalgebra.CovariantMultiplicity
import QOU.Transcendental.MathlibExt.Covariant.ExistsEigenvector

/-!
# A symmetric left-covariant operator has eigenvalues of high multiplicity

Archimedean step: T2 symmetric_covariant
-/

set_option autoImplicit false

open TensorProduct Coalgebra

namespace MathlibExt.Covariant

/-- **A symmetric left-covariant operator has an eigenvalue of multiplicity at least `n`** for every
`n × n` corepresentation with linearly independent entries, `n ≥ 1`: the span of the forms `u m k ω_i` is
invariant and has finite dimension, so it contains an eigenform, and that gives `n` of them. -/
theorem symmetric_covariant {A : Type*} [AddCommGroup A] [Module ℝ A] [Coalgebra ℝ A] {ι κ : Type*}
    [Fintype ι] [Nonempty ι] [Fintype κ] [Nonempty κ] [DecidableEq κ]
    (T : ι → ι → A →ₗ[ℝ] A) (hT : ∀ i j, comul (R := ℝ) ∘ₗ T i j = (T i j).lTensor A ∘ₗ comul)
    (S : (ι → A) →ₗ[ℝ] (ι → A)) (hS : ∀ f i, S f i = ∑ j, T i j (f j))
    (ip : InnerProductSpace.Core ℝ (ι → A)) (hsym : ∀ f g, ip.inner (S f) g = ip.inner f (S g))
    (u : κ → κ → A) (hu : ∀ m k, comul (R := ℝ) (u m k) = ∑ l, u m l ⊗ₜ[ℝ] u l k)
    (hli : LinearIndependent ℝ fun p : κ × κ => u p.1 p.2) :
    ∃ (μ : ℝ) (w : κ → ι → A), LinearIndependent ℝ w ∧ ∀ m, S (w m) = μ • w m := by
  obtain ⟨-, inv, mult⟩ := covariant_every_item u hu T hT
  let Φ : (κ → κ → ι → ℝ) →ₗ[ℝ] (ι → A) := LinearMap.pi fun i =>
    ∑ m, ∑ k, (LinearMap.toSpanSingleton ℝ A (u m k)) ∘ₗ LinearMap.proj i ∘ₗ LinearMap.proj k ∘ₗ LinearMap.proj m
  have hΦ : ∀ x i, Φ x i = ∑ m, ∑ k, x m k i • u m k := fun x i => by simp [Φ]
  have hinj : Function.Injective Φ := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro x hx
    funext m k i
    have h := congrFun hx i
    rw [hΦ, ← Fintype.sum_prod_type (f := fun p : κ × κ => x p.1 p.2 i • u p.1 p.2)] at h
    exact Fintype.linearIndependent_iff.mp hli (fun p => x p.1 p.2 i) h (m, k)
  let W := LinearMap.range Φ
  have hW : ∀ v ∈ W, S v ∈ W := by
    rintro _ ⟨x, rfl⟩
    obtain ⟨y, hy⟩ := inv x
    refine ⟨y, ?_⟩
    funext i
    rw [hΦ, hS, ← hy i]; simp only [hΦ]
  haveI : FiniteDimensional ℝ W := LinearMap.finiteDimensional_range Φ
  haveI : Nontrivial W := (LinearEquiv.ofInjective Φ hinj).symm.toEquiv.nontrivial
  obtain ⟨μ, _, ⟨x, rfl⟩, hx0, hx⟩ := exists_eigen_in ip S hsym W hW
  obtain ⟨w, hw, hw2⟩ := mult hli μ x (fun h => hx0 (by rw [h, map_zero])) fun i => by
    have h := congrFun hx i
    rw [hS] at h
    simpa only [hΦ, Pi.smul_apply] using h
  exact ⟨μ, w, hw, fun m => funext fun i => by rw [hS, hw2]; rfl⟩

end MathlibExt.Covariant
