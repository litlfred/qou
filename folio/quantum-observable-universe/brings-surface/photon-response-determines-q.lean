import QOU.MassTheory.PhotonTraceLemmas
import QOU.StandardModel.PhotonJet
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Co-located sibling — `prop:photon-response-determines-q`

Proves both halves of `prop:photon-response-determines-q`:
1. `photon_markov_trace_eq`: over any commutative ring `R`, for any `R`-algebra `A` carrying
   `HeckeH3Rel h a b` and any `R`-linear trace `t : A →ₗ[R] R` satisfying the Markov rules
   `t 1 = 1`, `t a = z`, `t b = z`, `t (a * b) = z ^ 2`, the trace of the photon
   `γ(φ₀, φ₁, φ₀₁) = 1 + φ₀ σ₀ + φ₁ σ₁ + φ₀₁ σ₀ σ₁⁻¹` equals
   `1 + z * (φ₀ + φ₁) + z * (z - h) * φ₀₁`.
2. `photon_response_determines_q`: over any field `K`, if `q, p ∈ K` (`q ≠ 0`, `p ≠ 0`,
   `q² + 1 ≠ 0`, `p² + 1 ≠ 0`) yield the same one-photon response function of `(φ₀, φ₁, φ₀₁)`
   at convention-D Markov parameter `z(x) = x³ / (x² + 1)` and `h(x) = x - x⁻¹`, then
   `p = q ∨ q ^ 4 + 1 = 0`.

-- Ref: [leitner2026] brings-surface/photon-response-determines-q
-- Ref: [kassel2008] https://doi.org/10.1007/978-0-387-68548-9
-/

namespace QOU.PhotonResponseDeterminesQ

open QOU.Photon (photon Colour)
open QOU.Mass.BorromeanPhotonFactorisation (HeckeH3Rel)
open QOU.Mass.PhotonTraceLemmas (photon_eq_straight)

/-- **One-photon Markov trace formula** over any commutative ring `R`. -/
theorem photon_markov_trace_eq {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {h z : R} {a b : A} (H : HeckeH3Rel h a b)
    (t : A →ₗ[R] R) (h1 : t 1 = 1) (ha : t a = z) (hb : t b = z) (hab : t (a * b) = z ^ 2)
    (φ₀ φ₁ φ₀₁ : R) :
    t (photon a H.unitB (⟨φ₀, φ₁, φ₀₁⟩ : Colour R)) =
      1 + z * (φ₀ + φ₁) + z * (z - h) * φ₀₁ := by
  rw [photon_eq_straight H]
  simp only [map_add, map_smul, h1, ha, hb, hab, smul_eq_mul]
  ring

/-- **Full `prop:photon-response-determines-q`, bundled.** The one-photon Markov trace is
`1 + z(φ₀ + φ₁) + z(z - h)φ₀₁`, and equality of the resulting response functions on `K³`
at `z(x) = x³/(x² + 1)`, `h(x) = x - x⁻¹` forces `p = q ∨ q⁴ + 1 = 0`. -/
theorem photon_response_determines_q {K : Type*} [Field K] :
    (∀ {A : Type*} [Ring A] [Algebra K A] {h z : K} {a b : A} (H : HeckeH3Rel h a b)
        (t : A →ₗ[K] K),
      t 1 = 1 → t a = z → t b = z → t (a * b) = z ^ 2 →
      ∀ φ₀ φ₁ φ₀₁ : K,
        t (photon a H.unitB (⟨φ₀, φ₁, φ₀₁⟩ : Colour K)) =
          1 + z * (φ₀ + φ₁) + z * (z - h) * φ₀₁) ∧
    (∀ {q p : K}, q ≠ 0 → p ≠ 0 → q ^ 2 + 1 ≠ 0 → p ^ 2 + 1 ≠ 0 →
      (∀ φ₀ φ₁ φ₀₁ : K,
        1 + (q ^ 3 / (q ^ 2 + 1)) * (φ₀ + φ₁) +
            (q ^ 3 / (q ^ 2 + 1)) * (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) * φ₀₁ =
          1 + (p ^ 3 / (p ^ 2 + 1)) * (φ₀ + φ₁) +
            (p ^ 3 / (p ^ 2 + 1)) * (p ^ 3 / (p ^ 2 + 1) - (p - p⁻¹)) * φ₀₁) →
      p = q ∨ q ^ 4 + 1 = 0) := by
  refine ⟨fun H t h1 ha hb hab φ₀ φ₁ φ₀₁ => photon_markov_trace_eq H t h1 ha hb hab φ₀ φ₁ φ₀₁, ?_⟩
  intro q p hq hp hq2 hp2 hfun
  set zq : K := q ^ 3 / (q ^ 2 + 1)
  set zp : K := p ^ 3 / (p ^ 2 + 1)
  have hzq0 : zq ≠ 0 := div_ne_zero (pow_ne_zero 3 hq) hq2
  have hz : zq = zp := by
    have h100 := hfun 1 0 0
    linear_combination h100
  have hzzh : zq * (zq - (q - q⁻¹)) = zp * (zp - (p - p⁻¹)) := by
    have h001 := hfun 0 0 1
    linear_combination h001
  rw [← hz] at hzzh
  have hzh : zq - (q - q⁻¹) = zq - (p - p⁻¹) := mul_left_cancel₀ hzq0 hzzh
  have hh : q - q⁻¹ = p - p⁻¹ := by linear_combination -hzh
  rcases QOU.PhotonJet.audible_q hq hp hq2 hp2 hh hz with rfl | hq4
  · exact Or.inl rfl
  · exact Or.inr hq4

end QOU.PhotonResponseDeterminesQ
