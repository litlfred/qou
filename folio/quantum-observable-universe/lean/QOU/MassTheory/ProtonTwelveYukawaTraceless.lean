import Mathlib.Algebra.Algebra.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing

/-!
# The Yukawa sandwich word is traceless (proton 12 vs the Higgs results)

The Yukawa vertex word of #14082 / #14109 is `Π_L · X · Π_R` with `Π_L = σ + q⁻¹` and
`Π_R = σ − q` the two eigen-elements of one crossing. Because `Π_R · Π_L = 0` (the Hecke relation)
and every trace is cyclic, every trace of such a word vanishes, whatever the middle word `X`
(the Higgs `σ⁸`, the W `σ⁴`, the Z `σ⁶`, or anything else). So the Yukawa word cannot supply
any scalar term, in particular not the `12·m_e` of the proton identity.

Generic rings throughout (§7c); no measured value; no `sorry`.
Audit: `docs/audits/2026-12-13-proton-twelve-higgs-results.md`.
-/

namespace QOU.MassTheory.ProtonTwelveYukawa

/-- In any ring, a cyclic map kills `PL * X * PR` once `PR * PL = 0`. -/
theorem sandwich_trace_zero {A R : Type*} [Ring A] [AddCommMonoid R]
    (τ : A → R) (hcyc : ∀ a b : A, τ (a * b) = τ (b * a)) (h0 : τ 0 = 0)
    (PL PR X : A) (horth : PR * PL = 0) :
    τ (PL * X * PR) = 0 := by
  rw [hcyc, ← mul_assoc, horth, zero_mul, h0]

/-- The Hecke relation `σ² = (q − q⁻¹)σ + 1` with `q·q⁻¹ = 1` makes the two eigen-elements
orthogonal: `(σ − q)(σ + q⁻¹) = 0`. -/
theorem eigen_orthogonal {S A : Type*} [CommRing S] [Ring A] [Algebra S A]
    (σ : A) (q qi : S) (hq : q * qi = 1)
    (hσ : σ * σ = algebraMap S A (q - qi) * σ + 1) :
    (σ - algebraMap S A q) * (σ + algebraMap S A qi) = 0 := by
  have hc : σ * algebraMap S A qi = algebraMap S A qi * σ := (Algebra.commutes qi σ).symm
  have hqq : algebraMap S A q * algebraMap S A qi = 1 := by
    rw [← map_mul, hq, map_one]
  have hsub : algebraMap S A (q - qi) = algebraMap S A q - algebraMap S A qi := map_sub _ _ _
  calc (σ - algebraMap S A q) * (σ + algebraMap S A qi)
      = σ * σ + σ * algebraMap S A qi - algebraMap S A q * σ
          - algebraMap S A q * algebraMap S A qi := by noncomm_ring
    _ = 0 := by rw [hσ, hc, hqq, hsub]; noncomm_ring

/-- Every trace of the Yukawa sandwich `(σ + q⁻¹) · X · (σ − q)` is zero, for every middle word
`X`. -/
theorem yukawa_sandwich_traceless {S A R : Type*} [CommRing S] [Ring A] [Algebra S A]
    [AddCommMonoid R] (τ : A → R) (hcyc : ∀ a b : A, τ (a * b) = τ (b * a)) (h0 : τ 0 = 0)
    (σ X : A) (q qi : S) (hq : q * qi = 1)
    (hσ : σ * σ = algebraMap S A (q - qi) * σ + 1) :
    τ ((σ + algebraMap S A qi) * X * (σ - algebraMap S A q)) = 0 :=
  sandwich_trace_zero τ hcyc h0 _ _ X (eigen_orthogonal σ q qi hq hσ)

/-- Non-vacuity: over `ℤ` with `σ = 1`, `q = qi = 1` the Hecke relation holds and the statement
is not empty (`id` is cyclic on the commutative ring `ℤ`). -/
example : (1 : ℤ) * 1 = algebraMap ℤ ℤ (1 - 1) * 1 + 1 := by norm_num

end QOU.MassTheory.ProtonTwelveYukawa
