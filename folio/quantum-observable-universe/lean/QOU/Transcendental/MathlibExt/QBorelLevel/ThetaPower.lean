import QOU.Transcendental.MathlibExt.QBorelLevel.Decay
import Mathlib.Analysis.Normed.Ring.InfiniteSum

/-!
# The coefficients of the powers of `θ` are kernels

The Laurent coefficients of a product are the convolution of the coefficients. The convolution of a
kernel of level `a` and a kernel of level `b` is a kernel of level `a + b`. Since the coefficients
`q^{-n(n+1)/2}` of `θ` are a kernel of level one (`isLevelKernel_theta`), those of `θ^δ` are a
kernel of level `δ`. For real `q > 1` the coefficients of `θ` are positive, so all coefficients of
`θ^δ` are positive too, and the hypothesis `t n ≠ 0` of the theorem of Ramis and Sauloy holds.

Archimedean step: T1 isLevelKernel_convolution
-/

namespace MathlibExt.QBorelLevel

theorem isLevelKernel_convolution {q : ℝˣ} {a b : ℕ} {s t : ℤ → ℝ} (hs : IsLevelKernel q a s)
    (ht : IsLevelKernel q b t) (hs0 : ∀ n, 0 < s n) (ht0 : ∀ n, 0 < t n) (hsS : Summable s)
    (htS : Summable t) :
    IsLevelKernel q (a + b) (fun n => ∑' k, s (n - k) * t k) ∧
      (∀ n, 0 < ∑' k, s (n - k) * t k) ∧ Summable fun n => ∑' k, s (n - k) * t k := by
  have hprod : Summable fun x : ℤ × ℤ => s x.1 * t x.2 :=
    hsS.mul_of_nonneg htS (fun n => (hs0 n).le) (fun n => (ht0 n).le)
  let e : ℤ × ℤ ≃ ℤ × ℤ :=
    { toFun := fun x => (x.1 - x.2, x.2)
      invFun := fun x => (x.1 + x.2, x.2)
      left_inv := fun x => by simp
      right_inv := fun x => by simp }
  have h2 : Summable fun x : ℤ × ℤ => s (x.1 - x.2) * t x.2 := e.summable_iff.2 hprod
  refine ⟨fun n => ?_, fun n => ?_, h2.prod⟩
  · push_cast
    rw [← tsum_mul_left,
      ← (Equiv.subRight (b : ℤ)).tsum_eq (fun k => s (n - ((a : ℤ) + b) - k) * t k)]
    refine tsum_congr fun k => ?_
    have h3 := hs (n - k)
    have h4 := ht k
    simp only [Equiv.subRight_apply]
    have h5 : ((q ^ (n - k) : ℝˣ) : ℝ) * ((q ^ k : ℝˣ) : ℝ) = (q : ℝ) ^ n := by
      rw [← Units.val_mul, ← zpow_add, sub_add_cancel, Units.val_zpow_eq_zpow_val]
    rw [show n - ((a : ℤ) + b) - (k - b) = n - k - a by ring, h3, h4]
    linear_combination s (n - k) * t k * h5
  · exact (h2.prod_factor n).tsum_pos (fun k => (mul_pos (hs0 _) (ht0 _)).le) 0
      (mul_pos (hs0 _) (ht0 _))

end MathlibExt.QBorelLevel
