import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.Defs

/-!
# The sum in the 6j-symbol near a root of unity

Archimedean step: T3 racah_eq

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Proposition 3.8 and the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset

theorem racah_eq {n : ℕ} (hn : 0 < n) {c : Fin 6 → ℕ} (hc : ∀ i, Admissible (c ∘ triple i))
    (h1 : ∀ i, n ≤ halfSum (c ∘ triple i) + 1)
    (h2 : ∀ i j, quadSum c j < halfSum (c ∘ triple i) + n) {r : ℂ} (hr : r - r⁻¹ ≠ 0) :
    racah r c = (r - r⁻¹)⁻¹ * (r ^ n - (r ^ n)⁻¹) * ∑ z ∈ racahRange c, racahTerm n r c z := by
  have ql : ∀ k < n, qFact r k = cFact n r k / (r - r⁻¹) ^ k := fun k hk => by
    simpa only [qFact, cFact, div_eq_mul_inv, ← inv_pow] using
      prod_mul_lt (fun j => r ^ j - (r ^ j)⁻¹) (r - r⁻¹)⁻¹ hk
  have qg : ∀ k, n ≤ k → qFact r k = (r ^ n - (r ^ n)⁻¹) * cFact n r k / (r - r⁻¹) ^ k :=
    fun k hk => by
      simpa only [qFact, cFact, div_eq_mul_inv, ← inv_pow] using
        prod_mul_ge (fun j => r ^ j - (r ^ j)⁻¹) (r - r⁻¹)⁻¹ hn hk
  change ∑ z ∈ racahRange c, (-1) ^ z * qFact r (z + 1) /
    ((∏ i, qFact r (z - halfSum (c ∘ triple i))) * ∏ i, qFact r (quadSum c i - z)) = _
  rw [mul_sum]
  refine sum_congr rfl fun z hz => ?_
  obtain ⟨-, hz1, hz2⟩ := mem_filter.1 hz
  have e1 : ∀ i, qFact r (z - halfSum (c ∘ triple i)) =
      cFact n r (z - halfSum (c ∘ triple i)) / (r - r⁻¹) ^ (z - halfSum (c ∘ triple i)) :=
    fun i => ql _ (by have := h2 i 0; have := hz2 0; have := h1 i; omega)
  have e2 : ∀ i, qFact r (quadSum c i - z) =
      cFact n r (quadSum c i - z) / (r - r⁻¹) ^ (quadSum c i - z) :=
    fun i => ql _ (by have := h2 0 i; have := hz1 0; have := h1 0; omega)
  have e3 := sum_sub (sum_half hc).1 hz1 hz2
  simp only [e1, e2]
  rw [qg _ (by have := h1 0; have := hz1 0; omega), prod_div_distrib, prod_div_distrib,
    prod_pow_eq_pow_sum, prod_pow_eq_pow_sum, div_mul_div_comm, ← pow_add, e3, racahTerm, pow_succ]
  clear e1 e2 e3
  generalize r - r⁻¹ = d at *
  generalize r ^ n - (r ^ n)⁻¹ = u
  generalize (∏ i, cFact n r (z - halfSum (c ∘ triple i))) *
    ∏ i, cFact n r (quadSum c i - z) = w
  generalize cFact n r (z + 1) = v
  field_simp

end QOU.HyperbolicVolume.TruncatedTetrahedron
