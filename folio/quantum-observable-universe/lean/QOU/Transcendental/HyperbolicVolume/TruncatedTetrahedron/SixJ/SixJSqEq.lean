import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.RacahEq
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TriangleSqEq

/-!
# The square of the 6j-symbol near a root of unity

Archimedean step: T3 sixJSq_eq

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Proposition 3.8 and the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset

/-- **The square of the `6j`-symbol**, with the vanishing factor split off. -/
theorem sixJSq_eq {n : ℕ} (hn : 0 < n) {c : Fin 6 → ℕ} (hc : ∀ i, Admissible (c ∘ triple i))
    (h1 : ∀ i, n ≤ halfSum (c ∘ triple i) + 1)
    (h2 : ∀ i j, quadSum c j < halfSum (c ∘ triple i) + n)
    (h3 : ∀ i j, excess (c ∘ triple i) j < n) {r : ℂ} (hr : r - r⁻¹ ≠ 0)
    (hr' : r ^ n - (r ^ n)⁻¹ ≠ 0) :
    sixJSq r c = ((r - r⁻¹) ^ 2 * (∏ i, (∏ j, cFact n r (excess (c ∘ triple i) j)) /
      cFact n r (halfSum (c ∘ triple i) + 1)) *
        ((Complex.I ^ (∑ i, c i))⁻¹ * ∑ z ∈ racahRange c, racahTerm n r c z) ^ 2) *
          ((r ^ n - (r ^ n)⁻¹)⁻¹) ^ 2 := by
  rw [sixJSq, racah_eq hn hc h1 h2 hr,
    prod_congr rfl fun i _ => triangleSq_eq hn (hc i) (h3 i) (h1 i) hr, prod_mul_distrib,
    prod_const, card_univ, Fintype.card_fin]
  generalize r - r⁻¹ = d at *
  generalize r ^ n - (r ^ n)⁻¹ = u at *
  field_simp

end QOU.HyperbolicVolume.TruncatedTetrahedron
