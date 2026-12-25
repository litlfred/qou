import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.CFactRootGe
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.CFactRootLt

/-!
# The terms of the 6j-symbol have one phase

Archimedean step: T3 racahTerm_root

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset Filter Topology

/-- **All terms of the sum have the same phase.** -/
theorem racahTerm_root {n : ℕ} (hn : 0 < n) {c : Fin 6 → ℕ}
    (hc : ∀ i, Admissible (c ∘ triple i)) (h1 : ∀ i, n ≤ halfSum (c ∘ triple i) + 1)
    (h2 : ∀ i j, quadSum c j < halfSum (c ∘ triple i) + n) {z : ℕ} (hz : z ∈ racahRange c) :
    racahTerm n (root n) c z = (-1) ^ (n + 1) * (absTerm n c z : ℂ) := by
  obtain ⟨-, hz1, hz2⟩ := mem_filter.1 hz
  have e1 : ∀ i, cFact n (root n) (z - halfSum (c ∘ triple i)) =
      Complex.I ^ (z - halfSum (c ∘ triple i)) * regFact n (z - halfSum (c ∘ triple i)) :=
    fun i => cFact_root_lt (by have := h2 i 0; have := hz2 0; have := h1 i; omega)
  have e2 : ∀ i, cFact n (root n) (quadSum c i - z) =
      Complex.I ^ (quadSum c i - z) * regFact n (quadSum c i - z) :=
    fun i => cFact_root_lt (by have := h2 0 i; have := hz1 0; have := h1 0; omega)
  have hle : n ≤ z + 1 := by have := h1 0; have := hz1 0; omega
  have e4 : (-1 : ℂ) ^ z * (-1) ^ (z + 1 - n) = (-1) ^ (n + 1) := by
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le hle
    rw [show z + 1 - n = m by omega, ← pow_add]
    exact (Nat.even_or_odd (n + 1)).elim
      (fun h => by rw [h.neg_one_pow, Even.neg_one_pow]; grind)
      (fun h => by rw [h.neg_one_pow, Odd.neg_one_pow]; grind)
  simp only [racahTerm, e1, e2, prod_mul_distrib]
  rw [prod_pow_eq_pow_sum, prod_pow_eq_pow_sum, mul_mul_mul_comm, ← pow_add,
    sum_sub (sum_half hc).1 hz1 hz2, cFact_root_ge hn hle, Nat.add_sub_cancel, absTerm, ← e4]
  push_cast
  have hI : Complex.I ^ z ≠ 0 := pow_ne_zero _ Complex.I_ne_zero
  field_simp

end QOU.HyperbolicVolume.TruncatedTetrahedron
