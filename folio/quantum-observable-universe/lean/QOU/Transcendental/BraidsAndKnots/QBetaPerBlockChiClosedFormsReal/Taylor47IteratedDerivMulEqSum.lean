import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 16 of 38: `Taylor47.iteratedDeriv_mul_eq_sum`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Taylor47.iteratedDeriv_mul_eq_sum
-/

namespace QOU.BraidKnot
open Topology
section QBetaTaylorOrders47
open Finset

-- MAIN: general iterated Leibniz
theorem Taylor47.iteratedDeriv_mul_eq_sum {f g : ℝ → ℝ} :
    ∀ (n : ℕ) (x : ℝ), ContDiffAt ℝ (n : ℕ) f x → ContDiffAt ℝ (n : ℕ) g x →
      iteratedDeriv n (fun y => f y * g y) x
        = ∑ k ∈ range (n + 1),
            (n.choose k : ℝ) * iteratedDeriv k f x * iteratedDeriv (n - k) g x := by
  intro n
  induction n with
  | zero =>
    intro x _ _
    simp [iteratedDeriv_zero]
  | succ n ih =>
    intro x hf hg
    rw [iteratedDeriv_succ]
    have hfn : ∀ᶠ y in 𝓝 x, ContDiffAt ℝ (n : ℕ) f y :=
      (hf.eventually (by simp)).mono fun y hy => hy.of_le (by exact_mod_cast Nat.le_succ n)
    have hgn : ∀ᶠ y in 𝓝 x, ContDiffAt ℝ (n : ℕ) g y :=
      (hg.eventually (by simp)).mono fun y hy => hy.of_le (by exact_mod_cast Nat.le_succ n)
    have heq : iteratedDeriv n (fun y => f y * g y) =ᶠ[𝓝 x]
        (fun y => ∑ k ∈ range (n + 1),
          (n.choose k : ℝ) * iteratedDeriv k f y * iteratedDeriv (n - k) g y) := by
      filter_upwards [hfn, hgn] with y hfy hgy using ih y hfy hgy
    rw [heq.deriv_eq]
    have hfun : (fun y => ∑ k ∈ range (n + 1),
          (n.choose k : ℝ) * iteratedDeriv k f y * iteratedDeriv (n - k) g y)
        = ∑ k ∈ range (n + 1),
          (fun y => (n.choose k : ℝ) * iteratedDeriv k f y * iteratedDeriv (n - k) g y) := by
      funext y; rw [Finset.sum_apply]
    have hdiff : ∀ k ∈ range (n + 1), DifferentiableAt ℝ
        (fun y => (n.choose k : ℝ) * iteratedDeriv k f y * iteratedDeriv (n - k) g y) x := by
      intro k hk
      have hkn : k ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
      have hdf : DifferentiableAt ℝ (iteratedDeriv k f) x :=
        Taylor47.diffAt_iterDeriv (hf.of_le (by exact_mod_cast Nat.succ_le_succ hkn))
      have hdg : DifferentiableAt ℝ (iteratedDeriv (n - k) g) x :=
        Taylor47.diffAt_iterDeriv (hg.of_le (by exact_mod_cast Nat.succ_le_succ (Nat.sub_le n k)))
      exact (hdf.const_mul _).mul hdg
    rw [hfun, deriv_sum hdiff]
    have hterm : ∀ k ∈ range (n + 1),
        deriv (fun y => (n.choose k : ℝ) * iteratedDeriv k f y * iteratedDeriv (n - k) g y) x
        = (n.choose k : ℝ) * iteratedDeriv (k + 1) f x * iteratedDeriv (n - k) g x
          + (n.choose k : ℝ) * iteratedDeriv k f x * iteratedDeriv (n - k + 1) g x := by
      intro k hk
      have hkn : k ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
      have hdf : HasDerivAt (iteratedDeriv k f) (iteratedDeriv (k + 1) f x) x := by
        have h := (Taylor47.diffAt_iterDeriv (hf.of_le (by exact_mod_cast Nat.succ_le_succ hkn))).hasDerivAt
        rwa [← iteratedDeriv_succ] at h
      have hdg : HasDerivAt (iteratedDeriv (n - k) g) (iteratedDeriv (n - k + 1) g x) x := by
        have h := (Taylor47.diffAt_iterDeriv (hg.of_le (by exact_mod_cast Nat.succ_le_succ (Nat.sub_le n k)))).hasDerivAt
        rwa [← iteratedDeriv_succ] at h
      have hmul : HasDerivAt
          (fun y => (n.choose k : ℝ) * iteratedDeriv k f y * iteratedDeriv (n - k) g y)
          ((n.choose k : ℝ) * iteratedDeriv (k + 1) f x * iteratedDeriv (n - k) g x
            + (n.choose k : ℝ) * iteratedDeriv k f x * iteratedDeriv (n - k + 1) g x) x := by
        have h := (hdf.const_mul (n.choose k : ℝ)).mul hdg
        convert h using 1
      exact hmul.deriv
    rw [Finset.sum_congr rfl hterm, Finset.sum_add_distrib]
    exact Taylor47.pascal_reindex n (fun j => iteratedDeriv j f x) (fun j => iteratedDeriv j g x)
end QBetaTaylorOrders47
end QOU.BraidKnot
