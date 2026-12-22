import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.CoreLeHemi

/-!
# `CechSphereBoxes`, step 16 of 19: `vpt_mem_core`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 vpt_mem_core
-/

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe
local notation "E3" => EuclideanSpace ℝ (Fin 3)

/-- The unit vector opposite the `m`-th tetrahedron vertex. -/
noncomputable def vpt (m : Fin 4) : S2 :=
  let v : E3 := WithLp.toLp 2 (fun a => - tsgn m a)
  ⟨‖v‖⁻¹ • v, by
    have hv0 : v ≠ 0 := fun h => by
      have := congrArg (fun x : E3 => x 0) h
      fin_cases m <;> simp [v, tsgn] at this
    simp [norm_smul, hv0]⟩

theorem vpt_mem_core {m i : Fin 4} (h : i ≠ m) : vpt m ∈ core i := by
  set v : E3 := WithLp.toLp 2 (fun a => - tsgn m a) with hvdef
  have hv : tfun i v = 1 := by
    simp only [tfun_apply, v, PiLp.toLp_apply]
    linarith [tsgn_dot i m h]
  have hv0 : v ≠ 0 := fun h' => by rw [h', map_zero] at hv; norm_num at hv
  have hk : 0 < ‖v‖⁻¹ := inv_pos.2 (norm_pos_iff.2 hv0)
  have e0 : |v 0| ≤ 1 := by fin_cases m <;> simp [v, tsgn]
  have e1 : |v 1| ≤ 1 := by fin_cases m <;> simp [v, tsgn]
  have ht : tfun i (vpt m).1 = ‖v‖⁻¹ := by
    change tfun i (‖v‖⁻¹ • v) = _; rw [map_smul, hv, smul_eq_mul, mul_one]
  have c0 : (vpt m).1 0 = ‖v‖⁻¹ * v 0 := rfl
  have c1 : (vpt m).1 1 = ‖v‖⁻¹ * v 1 := rfl
  rw [abs_le] at e0 e1
  refine mem_box.2 ⟨?_, ?_, ?_, ?_⟩ <;> rw [ht] <;> [rw [c0]; rw [c0]; rw [c1]; rw [c1]] <;>
    nlinarith

end CentralExtension.Cech
