/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.J0Length
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.TurnMemTarget

/-!
# The segments seen in one chart: `pt_T_succ`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `pt_T_succ`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

section System

variable (m : ι)

theorem pt_T_succ (i : ι) (k : ℕ) (hk : k < n d hfin i) :
    pt d i (T d hfin i (k + 1)) = pt d i (T d hfin i ((k + 1) % n d hfin i)) := by
  rcases Nat.lt_or_ge (k + 1) (n d hfin i) with h | h
  · rw [Nat.mod_eq_of_lt h]
  · have e : k + 1 = n d hfin i := by omega
    rw [e, Nat.mod_self, T_n, pt_eq_iff]
    exact ⟨1, by push_cast; ring⟩

end System

end Segs

end MathlibExt.Rado
