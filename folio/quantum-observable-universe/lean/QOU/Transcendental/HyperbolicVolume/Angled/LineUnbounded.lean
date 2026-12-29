import QOU.Core.CuspLinkLine
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Analysis.Complex.Basic

/-!
# A line does not stop

A line through the tiles of a developed cusp link crosses infinitely many different tiles. Only finitely many tiles meet a
neighbourhood of a point. So the parameters at which the line enters the tiles are not bounded.

Archimedean step: T2 LineWalk.exists_lt
-/

set_option autoImplicit false

namespace QOU.Core.CuspLinkLine.LineWalk

open QOU.Core.IdealGluingCombinatorics QOU.Core.QuaternionPoincare QOU.Core.CuspLinkTiles QOU.Core.CuspLinkCoord
open Filter Topology

/-- **The parameters of a line are not bounded.** -/
theorem exists_lt {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {c₀ : Fin n × Fin 4}
    {W : Fin n × Fin 4 → ℂ × ℂ} {g₀ : SL2C} {z₀ τ : ℂ} (L : LineWalk W g₀ z₀ τ G pair c₀) (T : IsTiledLink G pair c₀ W g₀)
    (hfin : ∀ z : ℂ, ∃ U : Set ℂ, IsOpen U ∧ z ∈ U ∧ ∃ St : Finset (LinkIdx G pair c₀), ∀ y ∈ U, ∀ j, y ∈ linkTile W g₀ j → j ∈ St)
    (R : ℝ) : ∃ i, R < L.t i := by
  by_contra hc
  push_neg at hc
  have h1 := tendsto_atTop_ciSup L.strictMono.monotone ⟨R, Set.forall_mem_range.2 hc⟩
  obtain ⟨U, hU, hz, St, hSt⟩ := hfin (z₀ + ((⨆ i, L.t i : ℝ) : ℂ) * τ)
  have hcont : Continuous fun s : ℝ => z₀ + (s : ℂ) * τ := by fun_prop
  obtain ⟨M, hM⟩ := eventually_atTop.1 ((hcont.tendsto _).comp h1 (hU.mem_nhds hz))
  refine Set.infinite_of_injective_forall_mem (s := (St : Set (LinkIdx G pair c₀))) (f := fun i => L.J (M + i))
    (fun i k h => Nat.add_left_cancel (L.J_injective T h)) (fun i => ?_) St.finite_toSet
  exact hSt _ (hM (M + i) (Nat.le_add_right _ _)) _ (L.mem T _ le_rfl (L.lt _).le)

end QOU.Core.CuspLinkLine.LineWalk
