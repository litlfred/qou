import MathlibExt.KoszulPair.Pair
import Mathlib.LinearAlgebra.Trace

/-!
# The alternating trace on the Koszul pair

Let `g` be a linear map of `M` that commutes with the crossings. It acts on every `K p j`. If all `K p j` are free of
finite rank, then over every commutative ring

`⟨N⟩ · ∑_{j ≤ N} (-1)^j tr (g on K (N - j) j) = 0` for `1 ≤ N ≤ n`.

So if `⟨N⟩` is no zero divisor, the alternating trace is zero; for `g = 1` this is the identity `E(x) H(-x) = 1` in
degree `N`. No exactness and no unit is used: the trace of `∂ d` and of `d ∂` is the same.
-/

set_option autoImplicit false

namespace MathlibExt.KoszulPair

open LinearMap

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] {a b : R} {T : ℕ → Module.End R M} {n : ℕ}

/-- The trace of `g` on `K p j`. -/
noncomputable def trK (a b : R) (T : ℕ → Module.End R M) (g : Module.End R M)
    (hg : ∀ i, i + 1 < n → Commute g (T i)) (p j : ℕ) : R :=
  if h : p + j ≤ n then trace R _ (mapK (a := a) (b := b) g hg p j h) else 0

/-- The trace of `g ∂ d` on `K p (j + 1)`. -/
noncomputable def trLap (h : Crossings a b T n) (g : Module.End R M) (hg : ∀ i, i + 1 < n → Commute g (T i))
    (p j : ℕ) : R :=
  if hn : p + j < n then trace R _ (mapK g hg p (j + 1) (by omega) ∘ₗ del h p j hn ∘ₗ d h p j hn) else 0

variable [∀ p j, Module.Free R (K a b T p j)] [∀ p j, Module.Finite R (K a b T p j)]
  (h : Crossings a b T n) (g : Module.End R M) (hg : ∀ i, i + 1 < n → Commute g (T i))

/-- The trace of `g d ∂` is the trace of `g ∂ d`. -/
theorem trace_d_del {p j : ℕ} (hn : p + j < n) :
    trace R _ (mapK g hg (p + 1) j (by omega) ∘ₗ d h p j hn ∘ₗ del h p j hn) = trLap h g hg p j := by
  rw [trLap, dite_eq_left hn, ← LinearMap.comp_assoc, mapK_d, LinearMap.comp_assoc, trace_comp_comm',
    LinearMap.comp_assoc]

omit [∀ p j, Module.Free R (K a b T p j)] [∀ p j, Module.Finite R (K a b T p j)] in
theorem trace_smul_mapK {p j : ℕ} (hn : p + j ≤ n) (r : R) :
    trace R _ (mapK (a := a) (b := b) g hg p j hn ∘ₗ (r • LinearMap.id)) = r * trK a b T g hg p j := by
  rw [trK, dite_eq_left hn, LinearMap.comp_smul, LinearMap.comp_id, map_smul, smul_eq_mul]

/-- `⟨N⟩` times one trace is the sum of two neighbouring terms. -/
theorem bracket_mul_trK {m j : ℕ} (hm : m < n) (hj : j ≤ m + 1) :
    bracket a b (m + 1) * trK a b T g hg (m + 1 - j) j =
      (if j ≤ m then trLap h g hg (m - j) j else 0) + (if 1 ≤ j then trLap h g hg (m - (j - 1)) (j - 1) else 0) := by
  rcases j with _ | j
  · rw [ite_eq_left (Nat.zero_le _), ite_eq_right (by omega), add_zero, Nat.sub_zero, Nat.sub_zero,
      ← trace_d_del h g hg (show m + 0 < n by omega), d_del_last h]
    exact (trace_smul_mapK g hg _ _).symm
  · rw [ite_eq_left (by omega : 1 ≤ j + 1), Nat.add_sub_cancel]
    rcases Nat.eq_or_lt_of_le hj with e | hlt
    · obtain rfl : j = m := by omega
      rw [ite_eq_right (by omega), zero_add, Nat.sub_self, Nat.sub_self, trLap, dite_eq_left (show 0 + j < n by omega),
        del_d_first h]
      exact (trace_smul_mapK g hg _ _).symm
    · obtain ⟨p, rfl⟩ : ∃ p, m = p + 1 + j := ⟨m - 1 - j, by omega⟩
      rw [ite_eq_left (by omega), show p + 1 + j + 1 - (j + 1) = p + 1 by omega, show p + 1 + j - (j + 1) = p by omega,
        show p + 1 + j - j = p + 1 by omega, ← trace_d_del h g hg (show p + (j + 1) < n by omega), trLap,
        dite_eq_left (show p + 1 + j < n by omega), ← map_add, ← LinearMap.comp_add, d_del_add_del_d h]
      exact (trace_smul_mapK g hg _ _).symm

include h in
/-- **The alternating trace**: `⟨N⟩ · ∑_j (-1)^j tr (g on K (N - j) j) = 0` for `N = m + 1`. -/
theorem bracket_mul_alternating_trace {m : ℕ} (hm : m < n) :
    bracket a b (m + 1) * ∑ j ∈ Finset.range (m + 2), (-1) ^ j * trK a b T g hg (m + 1 - j) j = 0 := by
  rw [Finset.mul_sum]
  have e : ∀ j ∈ Finset.range (m + 2), bracket a b (m + 1) * ((-1) ^ j * trK a b T g hg (m + 1 - j) j) =
      (-1) ^ j * (if j ≤ m then trLap h g hg (m - j) j else 0) +
        (-1) ^ j * (if 1 ≤ j then trLap h g hg (m - (j - 1)) (j - 1) else 0) := fun j hj => by
    rw [← mul_add, ← bracket_mul_trK h g hg hm (by have := Finset.mem_range.1 hj; omega)]
    ring
  rw [Finset.sum_congr rfl e, Finset.sum_add_distrib, Finset.sum_range_succ, ite_eq_right (by omega), mul_zero, add_zero,
    Finset.sum_range_succ' (fun j => (-1 : R) ^ j * (if 1 ≤ j then trLap h g hg (m - (j - 1)) (j - 1) else 0)),
    ite_eq_right (by omega), mul_zero, add_zero, ← Finset.sum_add_distrib]
  refine Finset.sum_eq_zero fun j hj => ?_
  rw [ite_eq_left (by have := Finset.mem_range.1 hj; omega), ite_eq_left (by omega), Nat.add_sub_cancel, pow_succ]
  ring

end MathlibExt.KoszulPair
