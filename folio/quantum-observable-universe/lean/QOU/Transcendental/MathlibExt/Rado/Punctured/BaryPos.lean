/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Punctured.BaryMem

/-!
# A face of a triangulation with its corners removed: `bary_pos`

One step of `QOU.Transcendental.MathlibExt.Rado.Punctured`.

Archimedean step: T3 `bary_pos`
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

variable {V : Type*} [DecidableEq V]

theorem bary_pos (s : Finset V) {w : V} (hw : w ∈ s) : 0 < bary s w := by
  have hc : (0 : ℝ) < s.card := by exact_mod_cast Finset.card_pos.2 ⟨w, hw⟩
  simp only [bary, Finset.centerMass, Finset.sum_const, nsmul_eq_mul, mul_one, one_smul,
    Pi.smul_apply, Finset.sum_apply, vertexVec, smul_eq_mul]
  simp only [Pi.single_apply]
  rw [Finset.sum_ite_eq s w (fun _ => (1:ℝ))]
  simp [hw, hc]

end MathlibExt.Rado
