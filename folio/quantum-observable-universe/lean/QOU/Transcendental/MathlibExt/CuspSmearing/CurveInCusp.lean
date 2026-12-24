import QOU.Transcendental.MathlibExt.CuspSmearing.Horo
import Mathlib.Topology.MetricSpace.Lipschitz
import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Algebra.Ring.Periodic
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# A curve in the horoballs, periodic under an element of the group

Let `u : ℝ → Y` be a curve with `u (s + 1) = γ • u s`, in the union of the disjoint open horoballs. Then the
curve lies in one horoball, at a depth bounded away from `0`, and `γ` fixes the cusp of this horoball.

**Why.** The horoballs are open and disjoint and `ℝ` is connected. The depth is a periodic continuous function,
so it has a minimum.

Archimedean step: T3 Horo.exists_of_curve
-/

set_option autoImplicit false

namespace MathlibExt.CuspChains

/-- **A periodic curve in the horoballs lies in one horoball, at a positive depth.** -/
theorem Horo.exists_of_curve {Γ S Y : Type} [Group Γ] [MulAction Γ S] [MetricSpace Y] [MulAction Γ Y]
    {β : S → Y → ℝ} (H : Horo Γ β) {γ : Γ} {u : ℝ → Y} (hu : Continuous u) (hγ : ∀ s, u (s + 1) = γ • u s)
    (hin : ∀ s, ∃ c, β c (u s) < 0) : ∃ (c : S) (a : ℝ), a < 0 ∧ γ • c = c ∧ ∀ s, β c (u s) ≤ a := by
  have hcont : ∀ c, Continuous fun s => β c (u s) := fun c =>
    (LipschitzWith.of_le_add fun y y' => H.lip c y y').continuous.comp hu
  choose k hk using hin
  have hloc : IsLocallyConstant k := (IsLocallyConstant.iff_exists_open k).2 fun s =>
    ⟨{s' | β (k s) (u s') < 0}, isOpen_lt (hcont _) continuous_const, hk s, fun s' hs' =>
      H.disj _ _ _ (hk s') hs'⟩
  have hc : ∀ s, k s = k 0 := fun s => hloc.apply_eq_of_preconnectedSpace s 0
  have hk' : ∀ s, β (k 0) (u s) < 0 := fun s => hc s ▸ hk s
  have hfix : γ • k 0 = k 0 := H.disj _ _ (u (0 + 1)) (by rw [hγ, H.inv]; exact hk' 0) (hk' _)
  have hper : Function.Periodic (fun s => β (k 0) (u s)) 1 := fun s => by
    show β (k 0) (u (s + 1)) = β (k 0) (u s)
    rw [hγ, ← H.inv γ (k 0) (u s), hfix]
  obtain ⟨m, -, hm⟩ := isCompact_Icc.exists_isMaxOn (Set.nonempty_Icc.2 (zero_le_one (α := ℝ)))
    (hcont (k 0)).continuousOn
  refine ⟨k 0, β (k 0) (u m), hk' m, hfix, fun s => ?_⟩
  obtain ⟨s', hs', e⟩ := hper.exists_mem_Ico₀ one_pos s
  exact (show β (k 0) (u s) = β (k 0) (u s') from e).trans_le (hm (Set.Ico_subset_Icc_self hs'))

end MathlibExt.CuspChains
