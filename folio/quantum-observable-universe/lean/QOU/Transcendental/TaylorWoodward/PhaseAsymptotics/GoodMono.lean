/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.GoodComp

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `Good.mono`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {Φ : EdgeSpace → ℝ}

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {ι : Type*} {l : Filter ι} {h : ι → ℝ} {N : ι → Lab} {p : EdgeSpace}

theorem Good.mono {S T : Set Lab} (G : Good Φ T p) (h : S ⊆ T) : Good Φ S p :=
  ⟨G.comp (near_h S p) (near_pos S p) (((eventually_principal.2 fun _ h => h).filter_mono inf_le_right : ∀ᶠ z in nearLabels S p, z.2 ∈ S ∧ Adm z.2).mono fun _ q => ⟨h q.1, q.2⟩)⟩

end Lab

end

end QOU.TaylorWoodward
