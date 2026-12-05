import QOU.MassTheory.MTower.SuqHaar
import Mathlib.Tactic
import Mathlib.Data.Real.Basic

/-!
# M_tower front F10 — Archimedean Jackson Moments & Symmetric `q`-Difference (`ℝ`)

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.MTower.SuqHaarReal`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

Archimedean boundary half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/SuqHaar.lean`
(`prop:mtower-radial-trace-log` -> `QOU.MTowerF10.towerSum_symm_qdiff`).
-/

set_option autoImplicit false

namespace QOU.MTowerF10

theorem rpow_inj_of_one_lt {q x y : ℝ} (hq : 1 < q) (h : q ^ x = q ^ y) : x = y :=
  le_antisymm ((Real.rpow_le_rpow_left_iff hq).mp h.le) ((Real.rpow_le_rpow_left_iff hq).mp h.ge)

theorem bar_selects_rho {q l : ℝ} (hq : 1 < q) :
    q ^ (-(l + 1)) = q ^ (l + 1) ↔ l = -1 := by
  constructor
  · intro h
    have := rpow_inj_of_one_lt hq h
    linarith
  · rintro rfl
    norm_num

theorem stabilisation_forces_framing {q a b : ℝ} (hq : 1 < q)
    (hpos : q ^ (a + b) = q ^ (-3 : ℝ)) (hneg : q ^ (a - b) = q ^ (1 : ℝ)) :
    a = -1 ∧ b = -2 := by
  have h1 := rpow_inj_of_one_lt hq hpos
  have h2 := rpow_inj_of_one_lt hq hneg
  constructor <;> linarith

end QOU.MTowerF10
