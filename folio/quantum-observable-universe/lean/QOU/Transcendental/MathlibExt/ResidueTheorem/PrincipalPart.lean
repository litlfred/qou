/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.Meromorphic.Basic
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Complex.Basic

/-!
# The principal part and the residue at a pole

Near a pole `p` a meromorphic function is `∑ₖ cₖ (z - p)⁻ᵏ⁻¹` plus an analytic function. The residue is
the coefficient `c₀` of `(z - p)⁻¹`.

Archimedean step: T3 `exists_principal_part`

-- Ref: [ahlfors1979] Ch. 4, §5.1 (the residue).
-/

set_option autoImplicit false

namespace Complex.ResidueTheorem

open Filter Topology Finset

/-- `∑_{k ≤ N} cₖ (z - p)⁻ᵏ⁻¹`. -/
noncomputable def principal (p : ℂ) (N : ℕ) (c : ℕ → ℂ) (z : ℂ) : ℂ :=
  ∑ k ∈ range (N + 1), c k * (z - p)⁻¹ ^ (k + 1)

/-- `a` is the residue of `f` at `p`: near `p`, `f` is a principal part with leading coefficient `a`
plus an analytic function. -/
def IsResidue (f : ℂ → ℂ) (p a : ℂ) : Prop :=
  ∃ (N : ℕ) (c : ℕ → ℂ) (g : ℂ → ℂ), AnalyticAt ℂ g p ∧ c 0 = a ∧
    ∀ᶠ z in 𝓝[≠] p, f z = principal p N c z + g z

/-- Near `p` a function that is meromorphic at `p` is a principal part plus an analytic function. So it
has a residue there. -/
theorem exists_principal_part {f : ℂ → ℂ} {p : ℂ} (hf : MeromorphicAt f p) :
    ∃ (N : ℕ) (c : ℕ → ℂ) (g : ℂ → ℂ), AnalyticAt ℂ g p ∧
      ∀ᶠ z in 𝓝[≠] p, f z = principal p N c z + g z := by
  have key : ∀ (n : ℕ) (h : ℂ → ℂ), AnalyticAt ℂ h p → ∃ (c : ℕ → ℂ) (g : ℂ → ℂ),
      AnalyticAt ℂ g p ∧ ∀ z, z ≠ p →
        h z * (z - p)⁻¹ ^ n = ∑ k ∈ range n, c k * (z - p)⁻¹ ^ (k + 1) + g z := by
    intro n
    induction n with
    | zero => exact fun h hh => ⟨0, h, hh, fun z _ => by simp⟩
    | succ n ih =>
      intro h hh
      obtain ⟨q, hq⟩ := hh
      obtain ⟨c, g, hg, e⟩ := ih (dslope h p) hq.has_fpower_series_dslope_fslope.analyticAt
      refine ⟨Function.update c n (h p), g, hg, fun z hz => ?_⟩
      have hz' : z - p ≠ 0 := sub_ne_zero.mpr hz
      have hd : h z = h p + (z - p) * dslope h p z := by
        have := sub_smul_dslope h p z
        rw [smul_eq_mul] at this
        rw [this]; ring
      have hs : ∑ k ∈ range n, Function.update c n (h p) k * (z - p)⁻¹ ^ (k + 1) =
          ∑ k ∈ range n, c k * (z - p)⁻¹ ^ (k + 1) :=
        sum_congr rfl fun k hk => by
          rw [Function.update_of_ne (mem_range.mp hk).ne]
      rw [sum_range_succ, hs, Function.update_self, add_right_comm, ← e z hz, hd]
      have : (z - p) * (z - p)⁻¹ = 1 := mul_inv_cancel₀ hz'
      linear_combination (dslope h p z * (z - p)⁻¹ ^ n) * this
  obtain ⟨n, hn⟩ := hf
  obtain ⟨c, g, hg, e⟩ := key n _ hn
  refine ⟨n, fun k => if k < n then c k else 0, g, hg, ?_⟩
  filter_upwards [self_mem_nhdsWithin] with z hz
  have hz' : z - p ≠ 0 := sub_ne_zero.mpr hz
  have hs : principal p n (fun k => if k < n then c k else 0) z =
      ∑ k ∈ range n, c k * (z - p)⁻¹ ^ (k + 1) := by
    rw [principal, sum_range_succ]
    simp only [lt_irrefl, if_false, zero_mul, add_zero]
    exact sum_congr rfl fun k hk => by rw [if_pos (mem_range.mp hk)]
  rw [hs, ← e z hz, smul_eq_mul, mul_right_comm, ← mul_pow, mul_inv_cancel₀ hz', one_pow, one_mul]

end Complex.ResidueTheorem
