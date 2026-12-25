import QOU.Transcendental.MassTheory.KZHolonomy.AnalyticInCoupling.HasDerivAtZero
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# The tangle generator of the KZ monodromy at zero coupling

Put `q = exp(πiκ)`, `z = q - q⁻¹` and `t = θ_κ(σ_j)`. The element `(z r)⁻¹ (1 + z t - t²)`, from
which the Kauffman skein relation defines the tangle generator, is of the form `0/0` at `κ = 0`.
Its limit is `r₀⁻¹ (P(s_j) - 2 Ω_{j,j+1})`. For the residues `½(P - K)` of the orthogonal and
symplectic algebras this is `r₀⁻¹ K`.

Archimedean step: T1 tendsto_tangle
-/

set_option autoImplicit false

open Filter Topology
namespace KZHolonomy

open Complex QOU.MathlibExt.Braid

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  {P : Equiv.Perm (Fin (m + 1)) →* A} {Ω : Fin (m + 1) → Fin (m + 1) → A}

/-- **The limit of the tangle generator at zero coupling.** -/
theorem tendsto_tangle (hΩ : General.FourT Ω) (hP : General.Equivariant P Ω) (j : Fin m)
    {r : ℂ → ℂ} {r₀ : ℂ} (hr : Tendsto r (𝓝[≠] 0) (𝓝 r₀)) (hr₀ : r₀ ≠ 0) :
    Tendsto (fun κ : ℂ => ((exp (Real.pi * I * κ) - (exp (Real.pi * I * κ))⁻¹) * r κ)⁻¹ •
      (1 + (exp (Real.pi * I * κ) - (exp (Real.pi * I * κ))⁻¹) •
        (kzBraidRepOf hΩ κ hP (σ j) : A) -
        (kzBraidRepOf hΩ κ hP (σ j) : A) * (kzBraidRepOf hΩ κ hP (σ j) : A)))
      (𝓝[≠] 0) (𝓝 (r₀⁻¹ • (P (adjSwap j) - (2 : ℂ) • Ω j.castSucc j.succ))) := by
  obtain ⟨X, hX, hXP⟩ := hasDerivAt_kzBraidRepOf_zero hΩ hP j
  have hπ : (2 * (Real.pi * I) : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
  have hss : P (adjSwap j) * P (adjSwap j) = 1 := by
    rw [← map_mul, adjSwap, Equiv.swap_mul_self, map_one]
  have hz : HasDerivAt (fun κ : ℂ => exp (Real.pi * I * κ) - (exp (Real.pi * I * κ))⁻¹)
      (2 * (Real.pi * I)) 0 := by
    have h := ((hasDerivAt_id (0 : ℂ)).const_mul (Real.pi * I : ℂ)).cexp
    refine (h.sub (h.inv (exp_ne_zero _))).congr_deriv ?_
    simp
    ring
  have hf := ((hz.smul hX).const_add 1).sub (hX.mul hX)
  have hf' := hf.congr_deriv (g' := (2 * (Real.pi * I) : ℂ) •
      (P (adjSwap j) - (2 : ℂ) • Ω j.castSucc j.succ)) (by
    rw [kzBraidRepOf_zero_σ, ← mul_assoc (P (adjSwap j)) (P (adjSwap j)) X, hss, one_mul]
    have : P (adjSwap j) * X * P (adjSwap j) + X = (4 * (Real.pi * I)) • Ω j.castSucc j.succ := by
      rw [add_comm, hXP]
    rw [this]
    simp only [mul_zero, exp_zero, inv_one, sub_self, zero_smul, zero_add, smul_sub, smul_smul]
    congr 2
    ring)
  have a := hasDerivAt_iff_tendsto_slope.1 hf'
  have b := hasDerivAt_iff_tendsto_slope.1 hz
  have key := ((b.mul hr).inv₀ (mul_ne_zero hπ hr₀)).smul a
  rw [smul_smul, mul_inv, mul_comm _ (r₀⁻¹), mul_assoc, inv_mul_cancel₀ hπ, mul_one] at key
  refine key.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with κ hκ
  have hκ : κ ≠ 0 := hκ
  simp only [slope, vsub_eq_sub, sub_zero, smul_eq_mul, smul_smul, Pi.mul_apply, Pi.sub_apply,
    Pi.smul_apply', kzBraidRepOf_zero_σ, hss, mul_zero, exp_zero, inv_one, sub_self, zero_smul,
    add_zero]
  congr 1
  rw [mul_assoc, mul_inv, inv_inv, mul_right_comm, mul_inv_cancel₀ hκ, one_mul]

end KZHolonomy
