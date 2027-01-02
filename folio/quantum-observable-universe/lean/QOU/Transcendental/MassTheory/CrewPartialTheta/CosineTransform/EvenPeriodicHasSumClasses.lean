import QOU.Transcendental.MassTheory.CrewPartialTheta.CosineTransform.HasSumClass

/-!
# `EvenPeriodic.hasSum_classes`

A step of `CosineTransform`.

Archimedean step: T2 EvenPeriodic.hasSum_classes
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- A sum over the integers, class by class. -/
theorem EvenPeriodic.hasSum_classes (h : EvenPeriodic N g) {F : ℤ → ℂ} {S : ℕ → ℂ}
    (hS : ∀ m : ℕ, HasSum (fun j : ℤ => F (m + N * j)) (S m)) :
    HasSum (fun n : ℤ => g n * F n) (∑ m ∈ Finset.range N, g m * S m) := by
  have hN : (0 : ℤ) < N := by exact_mod_cast h.pos
  have h1 : ∀ m ∈ Finset.range N, HasSum (fun n : ℤ => if n % N = m then g m * F n else 0)
      (g m * S m) := fun m hm => by
    have hm' : (m : ℤ) < N := by exact_mod_cast Finset.mem_range.1 hm
    have hi : Function.Injective fun j : ℤ => (m : ℤ) + N * j := fun a b hab => by
      have : (N : ℤ) * a = N * b := by simpa using hab
      exact mul_left_cancel₀ hN.ne' this
    refine (hi.hasSum_iff fun n hn => ?_).1 ?_
    · refine if_neg fun h2 => hn ⟨n / N, ?_⟩
      show (m : ℤ) + N * (n / N) = n
      rw [← h2]; exact Int.emod_add_mul_ediv n N
    · refine ((hS m).mul_left (g m)).congr_fun fun j => ?_
      have : ((m : ℤ) + N * j) % N = m := by
        rw [Int.add_mul_emod_self_left]; exact Int.emod_eq_of_lt (by positivity) hm'
      simp [this]
  refine (hasSum_sum h1).congr_fun fun n => ?_
  have h0 := Int.emod_nonneg n hN.ne'
  have h2 := Int.emod_lt_of_pos n hN
  have h3 : g n = g (n % N) := by
    conv_lhs => rw [← Int.emod_add_mul_ediv n N]
    exact h.per_mul _ _
  rw [Finset.sum_eq_single (n % N).toNat]
  · rw [Int.toNat_of_nonneg h0, if_pos rfl, h3]
  · intro b _ hb
    exact if_neg fun h4 => hb (by omega)
  · intro h4; exact absurd (Finset.mem_range.2 (by omega)) h4

end MathlibExt.PartialTheta
