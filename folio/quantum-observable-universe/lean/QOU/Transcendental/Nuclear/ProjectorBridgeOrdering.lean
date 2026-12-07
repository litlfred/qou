import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import QOU.Nuclear.ProjectorBridgeTraces

/-!
# Projector-valued bridges: mirror symmetry is automatic, but pp binds more than pn

Bean `qou-brng`; owner's plan of 2026-11-29, rank 4 ("projector-symmetric pp = nn / pn
bridges"). Pure algebra; the physical reading of `−ln τ` as binding is a separate premise.

With `σ² = hσ + 1` (`h = q − q⁻¹`), the slot projectors are
`P₊ = (σ + q⁻¹)/(q + q⁻¹)` and `P₋ = (q − σ)/(q + q⁻¹)`. The plan proposes the bridge `P₋`
for pp and nn, and `P₊` for pn.

* `tau_Pplus`, `tau_Pminus` (in `QOU.Nuclear.ProjectorBridgeTraces`): `τ(P₊) = (z + q⁻¹)/(q + q⁻¹)`, `τ(P₋) = (q − z)/(q + q⁻¹)`.
* `like_binds_more`: with `z = q³/(q² + 1)` (convention D) and every `q > 0`,
  `0 < τ(P₋) < τ(P₊)`. So `−ln τ(P₋) > −ln τ(P₊) > 0`.

Reading (from the chain factorization `QOU.Brings.ChainTrace.chain_trace_prod`): on a chain
word, the binding `ln tr(free) − ln tr(atom)` is the sum of `−ln τ(bridge)` over the bonds.
So any assignment with the same bridge for pp and nn makes ³H and ³He equal before Coulomb (the
two chains have the same bond multiset {pn, like}); that is the mirror symmetry the plan wanted,
and it needs nothing beyond `τ(I_pp) = τ(I_nn)`. But under this assignment a pp or nn bond binds
MORE than a pn bond, for every `q > 0`: the diproton would be more bound than the deuteron.
And a chain of single-letter bridges is additive in its bonds, so no choice of bridge letters
gives a ⁴He spike (the #10483 obstruction is untouched).

Archimedean step: T3 like_binds_more
-/

namespace QOU.Nuclear.ProjectorBridge


/-- So a like-nucleon bridge `P₋` binds more than the pn bridge `P₊`:
`−ln τ(P₋) > −ln τ(P₊)`. -/
theorem like_binds_more (q : ℝ) (hq : 0 < q) :
    -Real.log ((q ^ 3 / (q ^ 2 + 1) + q⁻¹) / (q + q⁻¹)) <
      -Real.log ((q - q ^ 3 / (q ^ 2 + 1)) / (q + q⁻¹)) := by
  -- `0 < τ(P₋) < τ(P₊)` at `z = q³/(q² + 1)`
  have hord : 0 < (q - q ^ 3 / (q ^ 2 + 1)) / (q + q⁻¹) ∧
      (q - q ^ 3 / (q ^ 2 + 1)) / (q + q⁻¹) < (q ^ 3 / (q ^ 2 + 1) + q⁻¹) / (q + q⁻¹) := by
    have hd : 0 < q + q⁻¹ := by positivity
    have h2 : 0 < q ^ 2 + 1 := by positivity
    have hm : q - q ^ 3 / (q ^ 2 + 1) = q / (q ^ 2 + 1) := by field_simp; ring
    refine ⟨div_pos (by rw [hm]; positivity) hd, (div_lt_div_iff_of_pos_right hd).mpr ?_⟩
    rw [hm]
    have : q / (q ^ 2 + 1) < q ^ 3 / (q ^ 2 + 1) + q⁻¹ := by
      have hqi : 0 < q⁻¹ := inv_pos.mpr hq
      rw [div_add' _ _ _ h2.ne', div_lt_div_iff_of_pos_right h2]
      have : q < q ^ 3 + q⁻¹ * (q ^ 2 + 1) := by
        have e : q⁻¹ * (q ^ 2 + 1) = q + q⁻¹ := by field_simp
        rw [e]; nlinarith [pow_pos hq 3]
      linarith
    exact this
  obtain ⟨h0, hlt⟩ := hord
  exact neg_lt_neg (Real.log_lt_log h0 hlt)

end QOU.Nuclear.ProjectorBridge
