import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.Defs

/-!
# The triangle coefficient near a root of unity

Archimedean step: T3 triangleSq_eq

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Proposition 3.8 and the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset

theorem triangleSq_eq {n : ℕ} (hn : 0 < n) {x : Fin 3 → ℕ} (hx : Admissible x)
    (h1 : ∀ i, excess x i < n) (h2 : n ≤ halfSum x + 1) {r : ℂ} (hr : r - r⁻¹ ≠ 0) :
    triangleSq r x = (r - r⁻¹) * (r ^ n - (r ^ n)⁻¹)⁻¹ *
      ((∏ i, cFact n r (excess x i)) / cFact n r (halfSum x + 1)) := by
  have ql : ∀ k < n, qFact r k = cFact n r k / (r - r⁻¹) ^ k := fun k hk => by
    simpa only [qFact, cFact, div_eq_mul_inv, ← inv_pow] using
      prod_mul_lt (fun j => r ^ j - (r ^ j)⁻¹) (r - r⁻¹)⁻¹ hk
  have qg : ∀ k, n ≤ k → qFact r k = (r ^ n - (r ^ n)⁻¹) * cFact n r k / (r - r⁻¹) ^ k :=
    fun k hk => by
      simpa only [qFact, cFact, div_eq_mul_inv, ← inv_pow] using
        prod_mul_ge (fun j => r ^ j - (r ^ j)⁻¹) (r - r⁻¹)⁻¹ hn hk
  have h : ∏ i, qFact r (excess x i) = (∏ i, cFact n r (excess x i)) / (r - r⁻¹) ^ halfSum x := by
    rw [← sum_excess hx, ← prod_pow_eq_pow_sum, ← prod_div_distrib]
    exact prod_congr rfl fun i _ => ql _ (h1 i)
  change (∏ i, qFact r (excess x i)) / qFact r (halfSum x + 1) = _
  rw [h, qg _ h2, pow_succ]
  clear h
  generalize r - r⁻¹ = d at *
  field_simp

end QOU.HyperbolicVolume.TruncatedTetrahedron
