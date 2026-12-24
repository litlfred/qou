/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatPhase.Faces4Dom

set_option autoImplicit false

/-!
# The phase at a flat tetrahedron: `isOpen_faces4`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r : ℝ}

theorem isOpen_faces4 : IsOpen {y | Faces4 y} := by
  have c1 : Continuous fun y : EdgeSpace => triDet y.2.1 y.2.2.1 y.2.2.2.2.1 := (contDiff_tri (n := 0) (by fun_prop) (by fun_prop) (by fun_prop)).continuous
  have c0 : Continuous fun y : EdgeSpace => triDet y.2.1 y.2.2.2.1 y.2.2.2.2.2 := (contDiff_tri (n := 0) (by fun_prop) (by fun_prop) (by fun_prop)).continuous
  have e : {y : EdgeSpace | Faces4 y} = {y | 0 < y.1} ∩ ({y | 0 < y.2.1} ∩ ({y | 0 < y.2.2.1} ∩ ({y | 0 < y.2.2.2.1} ∩ ({y | 0 < y.2.2.2.2.1} ∩ ({y | 0 < y.2.2.2.2.2} ∩
      ({y | 0 < triDet y.1 y.2.2.1 y.2.2.2.1} ∩ ({y | 0 < triDet y.1 y.2.2.2.2.1 y.2.2.2.2.2} ∩ ({y | 0 < triDet y.2.1 y.2.2.1 y.2.2.2.2.1} ∩
        {y | 0 < triDet y.2.1 y.2.2.2.1 y.2.2.2.2.2})))))))) := by
    ext y
    exact ⟨fun h => ⟨h.x0, h.f0, h.a0, h.b0, h.c0, h.d0, h.t3, h.t2, h.t1, h.t0⟩, fun ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩ => ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩⟩
  rw [e]
  have k : ∀ {f : EdgeSpace → ℝ}, Continuous f → IsOpen {y | 0 < f y} := fun h => isOpen_lt continuous_const h
  exact (k (by fun_prop)).inter ((k (by fun_prop)).inter ((k (by fun_prop)).inter ((k (by fun_prop)).inter ((k (by fun_prop)).inter ((k (by fun_prop)).inter
    ((k (contDiff_F1 (n := 0)).continuous).inter ((k (contDiff_F2 (n := 0)).continuous).inter ((k c1).inter (k c0)))))))))

end EdgeSpace

end

end QOU.TaylorWoodward
