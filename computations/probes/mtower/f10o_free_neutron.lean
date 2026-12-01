/-
Front F10o (epic qou-mfx2): finite facts behind the free-neutron probe (f10o_probe.py).

1. `diff_tail_bound`: if every tail term of two towers lies in [0, c_k], their tail difference is bounded by Σ c_k.
   This is the rigorous remainder used for Δ_D = D(n) − D(p).
2. `ratio_upper`: with D(e) ≥ D_K(e) > 0 and Δ ≤ Δ_K + r, the ratio Δ/D(e) ≤ (Δ_K + r)/D_K(e).
3. `termwise_sign`: a monotone slot f (so x ↦ f(1/x) is antitone) gives f(1) − f(1/Rn) ≥ f(1) − f(1/Rp) when 0 < Rp ≤ Rn (neutron heavier
   termwise, given R̂_k(n) ≥ R̂_k(p)).
-/
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

namespace QOU.MTowerF10o

open Finset

theorem diff_tail_bound {ι : Type*} (s : Finset ι) (a b c : ι → ℝ)
    (ha0 : ∀ i ∈ s, 0 ≤ a i) (hac : ∀ i ∈ s, a i ≤ c i)
    (hb0 : ∀ i ∈ s, 0 ≤ b i) (hbc : ∀ i ∈ s, b i ≤ c i) :
    |∑ i ∈ s, a i - ∑ i ∈ s, b i| ≤ ∑ i ∈ s, c i := by
  rw [abs_le]
  constructor
  · have h1 : ∑ i ∈ s, b i ≤ ∑ i ∈ s, c i := sum_le_sum hbc
    have h2 : 0 ≤ ∑ i ∈ s, a i := sum_nonneg ha0
    linarith
  · have h1 : ∑ i ∈ s, a i ≤ ∑ i ∈ s, c i := sum_le_sum hac
    have h2 : 0 ≤ ∑ i ∈ s, b i := sum_nonneg hb0
    linarith

theorem ratio_upper {Δ ΔK r De DKe : ℝ} (hK : 0 < DKe) (hDe : DKe ≤ De) (hΔ : Δ ≤ ΔK + r)
    (hnum : 0 ≤ ΔK + r) : Δ / De ≤ (ΔK + r) / DKe := by
  have hDe0 : 0 < De := lt_of_lt_of_le hK hDe
  calc Δ / De ≤ (ΔK + r) / De := div_le_div_of_nonneg_right hΔ hDe0.le
    _ ≤ (ΔK + r) / DKe := div_le_div_of_nonneg_left hnum hK hDe

theorem termwise_sign (f : ℝ → ℝ) (hf : MonotoneOn f (Set.Ioi 0)) {Rp Rn : ℝ}
    (hp : 0 < Rp) (hpn : Rp ≤ Rn) :
    f 1 - f (1 / Rp) ≤ f 1 - f (1 / Rn) := by
  have hn : 0 < Rn := lt_of_lt_of_le hp hpn
  have h : f (1 / Rn) ≤ f (1 / Rp) :=
    hf (by simp [hn]) (by simp [hp]) (one_div_le_one_div_of_le hp hpn)
  linarith

end QOU.MTowerF10o
