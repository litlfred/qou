import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogAlt
import MathlibExt.FlagTetrahedron

/-!
# The five-term relation with the correction for the signs

Archimedean step: T3 rogAlt_five
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex MathlibExt.FlagTetrahedron

/-- **The five-term relation** for the corrected Rogers dilogarithm. -/
theorem rogAlt_five {A : Type*} {p c : A → A → ℂ} {i j k l m : A} (h01 : IsLogPair p c i j) (h02 : IsLogPair p c i k) (h03 : IsLogPair p c i l)
    (h04 : IsLogPair p c i m) (h12 : IsLogPair p c j k) (h13 : IsLogPair p c j l) (h14 : IsLogPair p c j m) (h23 : IsLogPair p c k l)
    (h24 : IsLogPair p c k m) (h34 : IsLogPair p c l m) (r0 : Plucker p j k l m) (r1 : Plucker p i k l m) (r2 : Plucker p i j l m) :
    Five (rogAlt p c) i j k l m := by
  have h := rogQuad_five_term h01 h02 h03 h04 h12 h13 h14 h23 h24 h34 r0 r1 r2
  have e : cls ((logSign p c j l + logSign p c k m : ℤ) * Real.pi ^ 2 / 2) - cls ((logSign p c i l + logSign p c k m : ℤ) * Real.pi ^ 2 / 2) +
      cls ((logSign p c i l + logSign p c j m : ℤ) * Real.pi ^ 2 / 2) - cls ((logSign p c i k + logSign p c j m : ℤ) * Real.pi ^ 2 / 2) +
      cls ((logSign p c i k + logSign p c j l : ℤ) * Real.pi ^ 2 / 2) = 0 := by
    rw [← map_sub, ← map_add, ← map_sub, ← map_add, ← map_zero cls]
    refine cls_eq (logSign p c j l) ?_
    push_cast
    ring
  unfold Five rogAlt
  rw [← add_zero (0 : CModPiSq)]
  nth_rewrite 1 [← h]
  rw [← e]
  abel

end ExtendedBloch
