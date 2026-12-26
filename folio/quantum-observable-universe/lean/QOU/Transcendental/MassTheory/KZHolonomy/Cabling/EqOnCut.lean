import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GhostKZFirst
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.KzRange

/-!
# The monodromy and the projections generate the operators of every tensor power

Two algebra maps on `End(U^{⊗(k+1)})` that agree on the monodromy and on the projections `realE` agree on every
`x ∈ End_{𝔤𝔩_d}((ℂ^d)^{⊗(r+1)})`, `r ≤ k`.

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160.

Archimedean step: T3 `eq_on_cut`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands

attribute [local instance] matNNormedRing matNNormedAlgebra

variable {d m k : ℕ} (c : ℂ)

/-- **In one cluster.** Two algebra maps on `End(M)` that agree on the monodromy and on the projections `realE` agree on
every `x ∈ End_{𝔤𝔩_d}((ℂ^d)^{⊗(r+1)})`. -/
theorem eq_on_cut [NeZero d] {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) {A : Type*} [Ring A] [Algebra ℂ A]
    {f g : Module.End ℂ (Tensor ℂ (d + 1) (k + 1)) →ₐ[ℂ] A}
    (h1 : ∀ i, f (endOf ℂ (d + 1) (k + 1) (ghostKZ d k c κ (σ i) : (MatN (d + 1) k)ˣ)) =
      g (endOf ℂ (d + 1) (k + 1) (ghostKZ d k c κ (σ i) : (MatN (d + 1) k)ˣ)))
    (h2 : ∀ x, f (realE ℂ d x) = g (realE ℂ d x)) {r : ℕ} (h : r ≤ k) {x : MatN d r} (hx : x ∈ flipAlg ℂ d r) :
    f (cut (firstSites h) (endOf ℂ d (r + 1) x)) = g (cut (firstSites h) (endOf ℂ d (r + 1) x)) := by
  have hone : f (cut (firstSites h) (1 : Module.End ℂ (Tensor ℂ d (r + 1)))) =
      g (cut (firstSites h) (1 : Module.End ℂ (Tensor ℂ d (r + 1)))) := by
    have : Set.EqOn f g (Algebra.adjoin ℂ (Set.range (realE (n := k + 1) ℂ d))) :=
      AlgHom.eqOn_adjoin_iff.2 (by rintro _ ⟨x, rfl⟩; exact h2 x)
    exact this (cut_one_mem _)
  rw [← kzAlg_eq κ c hκ] at hx
  induction hx using Algebra.adjoin_induction with
  | mem x hx =>
    obtain ⟨i, rfl⟩ := hx
    rw [← mul_one (endOf ℂ d (r + 1) _), ← mul_cut _ (ghostKZ_first c hκ h i), map_mul, map_mul, h1, hone]
  | algebraMap c =>
    rw [AlgEquiv.commutes, Algebra.algebraMap_eq_smul_one, map_smul, map_smul, map_smul, hone]
  | add x y _ _ hx hy => rw [map_add, map_add, map_add, map_add, hx, hy]
  | mul x y _ _ hx hy => rw [map_mul, cut_mul, map_mul, map_mul, hx, hy]

end KZHolonomy.Cabling
