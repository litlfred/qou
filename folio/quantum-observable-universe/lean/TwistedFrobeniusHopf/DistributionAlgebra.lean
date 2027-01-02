/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.LiftingDescent.Distributions
import Mathlib.Algebra.Algebra.Defs

/-!
# The distributions of a formal group law form an algebra

`DistAlg G` is the module of distributions with convolution as its product, a unital associative algebra over the base ring. Its product
is the transpose of the comultiplication `f ↦ f(F(X, Y))` (`distribution_algebra_every_item`). No `sorry`.
-/

set_option autoImplicit false

namespace FormalGroups

open MvPowerSeries

noncomputable section

universe u v

variable {R : Type u} [CommRing R] {ι : Type v} [Finite ι] (G : FormalGroupLaw R ι)

theorem conv_add_left (μ μ' ν : Dist R ι) : conv G (μ + μ') ν = conv G μ ν + conv G μ' ν := by
  rw [conv, tensor2, tensor_add_left, pullback_add]; rfl

theorem conv_add_right (μ ν ν' : Dist R ι) : conv G μ (ν + ν') = conv G μ ν + conv G μ ν' := by
  rw [conv, tensor2, tensor_add_right, pullback_add]; rfl

theorem conv_smul_left (c : R) (μ ν : Dist R ι) : conv G (c • μ) ν = c • conv G μ ν :=
  ext_pair fun f => by rw [pair_conv, tensor2, tensor_smul_left, pair_smul, pair_smul, pair_conv]; rfl

theorem conv_smul_right (c : R) (μ ν : Dist R ι) : conv G μ (c • ν) = c • conv G μ ν :=
  ext_pair fun f => by rw [pair_conv, tensor2, tensor_smul_right, pair_smul, pair_smul, pair_conv]; rfl

/-- The distributions of `G`, with convolution as product. -/
@[nolint unusedArguments]
def DistAlg (_ : FormalGroupLaw R ι) : Type (max u v) := Dist R ι

instance : AddCommGroup (DistAlg G) := inferInstanceAs (AddCommGroup (Dist R ι))
instance : Module R (DistAlg G) := inferInstanceAs (Module R (Dist R ι))

theorem conv_zero_left (ν : Dist R ι) : conv G 0 ν = 0 := by
  have h := conv_smul_left G 0 0 ν
  rwa [zero_smul, zero_smul] at h

theorem conv_zero_right (μ : Dist R ι) : conv G μ 0 = 0 := by
  have h := conv_smul_right G 0 μ 0
  rwa [zero_smul, zero_smul] at h

instance : Ring (DistAlg G) :=
  { (inferInstanceAs (AddCommGroup (Dist R ι)) : AddCommGroup (DistAlg G)) with
    mul := conv G
    one := (one : Dist R ι)
    mul_assoc := conv_assoc G
    one_mul := one_conv G
    mul_one := conv_one G
    left_distrib := conv_add_right G
    right_distrib := conv_add_left G
    zero_mul := conv_zero_left G
    mul_zero := conv_zero_right G }

instance : Algebra R (DistAlg G) := Algebra.ofModule (conv_smul_left G) fun c μ ν => conv_smul_right G c μ ν

/-- **Every item of `prop:distribution-algebra`.** Let `F` be a formal group law over a commutative ring with a finite set of
coordinates. (1) A distribution is determined by its pairings with power series. (2) `μ ⊠ ν` (`tensor2`) is the only distribution in
the variables `(X, Y)` with `⟨μ ⊠ ν, P(X) Q(Y)⟩ = ⟨μ, P⟩ ⟨ν, Q⟩`. (3) In the algebra `DistAlg F` the product is the only distribution
with `⟨μ * ν, f⟩ = ⟨μ ⊠ ν, f(F(X, Y))⟩`, the unit is `f ↦ f(0)`, and addition and scalars are those of the coefficients; the product is
associative, bilinear, and `1` is a two-sided unit. -/
theorem distribution_algebra_every_item :
    (∀ μ ν : Dist R ι, (∀ f, pair μ f = pair ν f) → μ = ν) ∧
    (∀ (μ ν : Dist R ι) (ρ : Dist R (Fin 2 × ι)),
      (∀ P Q : MvPowerSeries ι R, pair ρ (embed (blk 0) P * embed (blk 1) Q) = pair μ P * pair ν Q) ↔ ρ = tensor2 μ ν) ∧
    (∀ (μ ν ρ : DistAlg G),
      (∀ f, pair (show Dist R ι from ρ) f = pair (tensor2 (show Dist R ι from μ) (show Dist R ι from ν)) (subst G.F f)) ↔ ρ = μ * ν) ∧
    (∀ f, pair (show Dist R ι from (1 : DistAlg G)) f = constantCoeff f) ∧
    (∀ μ ν ρ : DistAlg G, μ * ν * ρ = μ * (ν * ρ) ∧ 1 * μ = μ ∧ μ * 1 = μ ∧ (μ + ν) * ρ = μ * ρ + ν * ρ ∧
      μ * (ν + ρ) = μ * ν + μ * ρ) ∧
    ∀ (c : R) (μ ν : DistAlg G), c • μ * ν = c • (μ * ν) ∧ μ * c • ν = c • (μ * ν) := by
  refine ⟨fun μ ν h => ext_pair h, fun μ ν ρ => ⟨fun h => ?_, ?_⟩, fun μ ν ρ => ⟨fun h => ?_, ?_⟩, fun f => ?_,
    fun μ ν ρ => ⟨mul_assoc _ _ _, one_mul _, mul_one _, add_mul _ _ _, mul_add _ _ _⟩,
    fun c μ ν => ⟨smul_mul_assoc _ _ _, mul_smul_comm _ _ _⟩⟩
  · refine Finsupp.ext fun D => ?_
    obtain ⟨d, n, rfl⟩ := exists_decomp (i₁ := blk (ι := ι) (0 : Fin 2)) (i₂ := blk 1) (fun t => (cover2 t).symm) D
    rw [tensor2, tensor_apply (blk_injective 0) (blk_injective 1) (blk_disjoint (by decide)), ← pair_monomial]
    have hm := h (monomial d 1) (monomial n 1)
    rwa [embed_monomial, embed_monomial, monomial_mul_monomial, mul_one, pair_monomial μ, pair_monomial ν] at hm
  · rintro rfl P Q
    exact pair_tensor_embed_mul (blk_injective 0) (blk_injective 1) (blk_disjoint (by decide)) μ ν P Q
  · exact ext_pair (μ := ρ) (ν := conv G μ ν) fun f => (h f).trans (pair_conv G μ ν f).symm
  · rintro rfl f
    exact pair_conv G μ ν f
  · exact (pair_single 0 1 f).trans (one_mul _)

end

end FormalGroups
