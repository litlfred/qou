import BraidKnotOctonion.KohnoBCDRMatrixBraid

/-!
# The weights of `so(N)` and `sp(N)` under a change of base ring
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.RMatrixBraid

variable {K L : Type*} [CommRing K] [CommRing L] (f : K →+* L) {N : ℕ}

lemma soWeight_map (s : Kˣ) (i : Fin N) :
    soWeight (Units.map f.toMonoidHom s) i = Units.map f.toMonoidHom (soWeight s i) := by
  unfold soWeight; split_ifs <;> simp only [map_zpow, map_one]

lemma spWeight_map (s : Kˣ) (i : Fin N) :
    spWeight (Units.map f.toMonoidHom s) i = Units.map f.toMonoidHom (spWeight s i) := by
  have h (u : Kˣ) : Units.map f.toMonoidHom (-u) = -Units.map f.toMonoidHom u :=
    Units.ext (map_neg f _)
  unfold spWeight; split_ifs <;> simp only [h, map_zpow]

end QOU.KohnoBCD.RMatrixBraid
