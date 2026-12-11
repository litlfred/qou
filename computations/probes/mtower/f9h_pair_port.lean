import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic

/-!
# F9h: the per-pair port is a weighted second moment

On a strand pair at colour `k`, the slot algebra is commutative, spanned by orthogonal idempotents `P_c` with
weights `π_c = ω(P_c) > 0`, `Σ π_c = 1`. The conditional expectation of `W` is `X = Σ_c λ_c P_c`, and its paired
fidelity is `R̂ = (Σ π_c λ_c²)/(Σ π_c λ_c)²`.

* `pairRhat_ge_one`: `R̂ ≥ 1` (weighted Cauchy–Schwarz), so `x = 1/R̂ ∈ (0, 1]`.
* `pairRhat_const`: `R̂ = 1` when `λ` is constant, so the vacuum and every split word whose pair data is a scalar give
  the unit port.
-/

namespace F9h

open Finset

variable {ι : Type*} (s : Finset ι)

noncomputable def pairRhat (π lam : ι → ℝ) : ℝ :=
  (∑ c ∈ s, π c * lam c ^ 2) / (∑ c ∈ s, π c * lam c) ^ 2

theorem pairRhat_ge_one {π lam : ι → ℝ} (hπ : ∀ c ∈ s, 0 ≤ π c) (h1 : ∑ c ∈ s, π c = 1)
    (hm : ∑ c ∈ s, π c * lam c ≠ 0) : 1 ≤ pairRhat s π lam := by
  unfold pairRhat
  have hpos : 0 < (∑ c ∈ s, π c * lam c) ^ 2 := by positivity
  rw [le_div_iff₀ hpos, one_mul]
  -- weighted Cauchy–Schwarz: (Σ π λ)² ≤ (Σ π)(Σ π λ²)
  have key : (∑ c ∈ s, π c * lam c) ^ 2 ≤ (∑ c ∈ s, π c) * ∑ c ∈ s, π c * lam c ^ 2 := by
    have h := Finset.sum_mul_sq_le_sq_mul_sq s (fun c => Real.sqrt (π c)) (fun c => Real.sqrt (π c) * lam c)
    have e1 : ∀ c ∈ s, Real.sqrt (π c) * (Real.sqrt (π c) * lam c) = π c * lam c := by
      intro c hc; rw [← mul_assoc, Real.mul_self_sqrt (hπ c hc)]
    have e2 : ∀ c ∈ s, Real.sqrt (π c) ^ 2 = π c := fun c hc => Real.sq_sqrt (hπ c hc)
    have e3 : ∀ c ∈ s, (Real.sqrt (π c) * lam c) ^ 2 = π c * lam c ^ 2 := by
      intro c hc; rw [mul_pow, Real.sq_sqrt (hπ c hc)]
    rwa [Finset.sum_congr rfl e1, Finset.sum_congr rfl e2, Finset.sum_congr rfl e3] at h
  rw [h1, one_mul] at key
  exact key

theorem pairRhat_const {π : ι → ℝ} (h1 : ∑ c ∈ s, π c = 1) {a : ℝ} (ha : a ≠ 0) :
    pairRhat s π (fun _ => a) = 1 := by
  unfold pairRhat
  simp only
  rw [← Finset.sum_mul, ← Finset.sum_mul, h1]
  field_simp

end F9h

#print axioms F9h.pairRhat_ge_one
#print axioms F9h.pairRhat_const
