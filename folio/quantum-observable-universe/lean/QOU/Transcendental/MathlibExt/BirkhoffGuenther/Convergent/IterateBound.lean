import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Convergent.SummableGaussGeom

/-!
# The scalar equation of the Birkhoff–Guenther reduction: `iterate_bound`

A step of `Convergent`.

Archimedean step: T2 iterate_bound
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open Filter Topology

variable {R E : Type*} [NormedCommRing R] [NormedAddCommGroup E] [Module R E] [IsBoundedSMul R E]

/-- The size of the iterates. -/
theorem iterate_bound {q : Rˣ} (hq : ‖(↑q⁻¹ : R)‖ < 1) {T : E → E} {c : ℝ} (hc : 0 ≤ c)
    (hT : ∀ x, ‖T x‖ ≤ c * ‖x‖) {d : ℕ} (hd : 0 < d) {y : ℕ → ℕ → E} {C r : ℝ} (hC : 0 ≤ C)
        (hr : 0 < r)
    (h0 : ∀ n, ‖y 0 n‖ ≤ C * r ^ n) (hs : ∀ k n, y (k + 1) n =
        ((q ^ (-(n : ℤ)) : Rˣ) : R) • T (y k (n + d)))
    (k n : ℕ) : ‖y k n‖ ≤ C * r ^ n *
        ((c * r ^ d) ^ k * ‖(↑q⁻¹ : R)‖ ^ (n * k + k * (k - 1) / 2)) := by
  set p := ‖(↑q⁻¹ : R)‖
  have hp0 : 0 ≤ p := norm_nonneg _
  induction k generalizing n with
  | zero => simpa using h0 n
  | succ k ih =>
    rw [hs]
    have h1 : p ^ ((n + d) * k + k * (k - 1) / 2) ≤ p ^ ((n + 1) * k + k * (k - 1) / 2) := by
      refine pow_le_pow_of_le_one hp0 hq.le ?_
      gcongr; omega
    calc _ ≤ p ^ n * (c *
        (C * r ^ (n + d) * ((c * r ^ d) ^ k * p ^ ((n + d) * k + k * (k - 1) / 2)))) :=
          (norm_unit_zpow_neg_le q n _).trans
              (by gcongr; exact (hT _).trans (by gcongr; exact ih _))
      _ ≤ p ^ n * (c * (C * r ^ (n + d) *
          ((c * r ^ d) ^ k * p ^ ((n + 1) * k + k * (k - 1) / 2)))) := by gcongr
      _ = _ := by
        rw [Nat.triangle_succ, show n * (k + 1) + (k * (k - 1) / 2 + k) =
          n + ((n + 1) * k + k * (k - 1) / 2) by ring, pow_add p n, pow_succ (c * r ^ d), pow_add r]
        ring

end MathlibExt.BirkhoffGuenther
