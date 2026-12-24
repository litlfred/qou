import L6.GlueA
open QOU.BraidsAndKnots.RationalAssociator.U4NF QOU.BraidsAndKnots.RationalAssociator QOU.BraidsAndKnots.RationalAssociator.Natural
namespace L6
local notation "U" => U4 7
set_option maxHeartbeats 0 in
/-- The graded algebra: the defect identity among the Lie pieces gives the pentagon in `U4 7`. -/
theorem alg {b20 b40 b60 b21 b41 b61 b22 b42 b62 b23 b43 b63 b24 b44 b64 : U}
    (m20 : b20 ∈ Fil 7 2)
    (m40 : b40 ∈ Fil 7 4)
    (m60 : b60 ∈ Fil 7 6)
    (m21 : b21 ∈ Fil 7 2)
    (m41 : b41 ∈ Fil 7 4)
    (m61 : b61 ∈ Fil 7 6)
    (m22 : b22 ∈ Fil 7 2)
    (m42 : b42 ∈ Fil 7 4)
    (m62 : b62 ∈ Fil 7 6)
    (m23 : b23 ∈ Fil 7 2)
    (m43 : b43 ∈ Fil 7 4)
    (m63 : b63 ∈ Fil 7 6)
    (m24 : b24 ∈ Fil 7 2)
    (m44 : b44 ∈ Fil 7 4)
    (m64 : b64 ∈ Fil 7 6)
    (hd : (((241920 : ℤ) : U) * b20 + ((1008 : ℤ) : U) * (b40 + ((5 : ℤ) : U) * (b20 * b20)) + (b60 + ((21 : ℤ) : U) * (b20 * b40) + ((21 : ℤ) : U) * (b40 * b20) + ((70 : ℤ) : U) * (b20 * b20 * b20))) + (((241920 : ℤ) : U) * b21 + ((1008 : ℤ) : U) * (b41 + ((5 : ℤ) : U) * (b21 * b21)) + (b61 + ((21 : ℤ) : U) * (b21 * b41) + ((21 : ℤ) : U) * (b41 * b21) + ((70 : ℤ) : U) * (b21 * b21 * b21))) + (((10080 : ℤ) : U) * (b20 * b21) + ((42 : ℤ) : U) * (b20 * (b41 + ((5 : ℤ) : U) * (b21 * b21))) + ((42 : ℤ) : U) * ((b40 + ((5 : ℤ) : U) * (b20 * b20)) * b21)) - ((((241920 : ℤ) : U) * b22 + ((1008 : ℤ) : U) * (b42 + ((5 : ℤ) : U) * (b22 * b22)) + (b62 + ((21 : ℤ) : U) * (b22 * b42) + ((21 : ℤ) : U) * (b42 * b22) + ((70 : ℤ) : U) * (b22 * b22 * b22))) + (((241920 : ℤ) : U) * b23 + ((1008 : ℤ) : U) * (b43 + ((5 : ℤ) : U) * (b23 * b23)) + (b63 + ((21 : ℤ) : U) * (b23 * b43) + ((21 : ℤ) : U) * (b43 * b23) + ((70 : ℤ) : U) * (b23 * b23 * b23))) + (((241920 : ℤ) : U) * b24 + ((1008 : ℤ) : U) * (b44 + ((5 : ℤ) : U) * (b24 * b24)) + (b64 + ((21 : ℤ) : U) * (b24 * b44) + ((21 : ℤ) : U) * (b44 * b24) + ((70 : ℤ) : U) * (b24 * b24 * b24))) + (((10080 : ℤ) : U) * (b22 * b23) + ((42 : ℤ) : U) * (b22 * (b43 + ((5 : ℤ) : U) * (b23 * b23))) + ((42 : ℤ) : U) * ((b42 + ((5 : ℤ) : U) * (b22 * b22)) * b23)) + (((10080 : ℤ) : U) * (b22 * b24) + ((42 : ℤ) : U) * (b22 * (b44 + ((5 : ℤ) : U) * (b24 * b24))) + ((42 : ℤ) : U) * ((b42 + ((5 : ℤ) : U) * (b22 * b22)) * b24)) + (((10080 : ℤ) : U) * (b23 * b24) + ((42 : ℤ) : U) * (b23 * (b44 + ((5 : ℤ) : U) * (b24 * b24))) + ((42 : ℤ) : U) * ((b43 + ((5 : ℤ) : U) * (b23 * b23)) * b24)) + ((420 : ℤ) : U) * (b22 * b23 * b24)) = 0) :
    (1 + (24 : ℚ)⁻¹ • b20 + (5760 : ℚ)⁻¹ • (b40 + (5 : ℚ) • (b20 * b20)) + (5806080 : ℚ)⁻¹ • (b60 + (21 : ℚ) • (b20 * b40) + (21 : ℚ) • (b40 * b20) + (70 : ℚ) • (b20 * b20 * b20))) * (1 + (24 : ℚ)⁻¹ • b21 + (5760 : ℚ)⁻¹ • (b41 + (5 : ℚ) • (b21 * b21)) + (5806080 : ℚ)⁻¹ • (b61 + (21 : ℚ) • (b21 * b41) + (21 : ℚ) • (b41 * b21) + (70 : ℚ) • (b21 * b21 * b21))) = (1 + (24 : ℚ)⁻¹ • b22 + (5760 : ℚ)⁻¹ • (b42 + (5 : ℚ) • (b22 * b22)) + (5806080 : ℚ)⁻¹ • (b62 + (21 : ℚ) • (b22 * b42) + (21 : ℚ) • (b42 * b22) + (70 : ℚ) • (b22 * b22 * b22))) * (1 + (24 : ℚ)⁻¹ • b23 + (5760 : ℚ)⁻¹ • (b43 + (5 : ℚ) • (b23 * b23)) + (5806080 : ℚ)⁻¹ • (b63 + (21 : ℚ) • (b23 * b43) + (21 : ℚ) • (b43 * b23) + (70 : ℚ) • (b23 * b23 * b23))) * (1 + (24 : ℚ)⁻¹ • b24 + (5760 : ℚ)⁻¹ • (b44 + (5 : ℚ) • (b24 * b24)) + (5806080 : ℚ)⁻¹ • (b64 + (21 : ℚ) • (b24 * b44) + (21 : ℚ) • (b44 * b24) + (70 : ℚ) • (b24 * b24 * b24))) := by
  have q20 : (24 : ℚ)⁻¹ • b20 ∈ Fil 7 2 := Submodule.smul_mem _ _ m20
  have q40 : (5760 : ℚ)⁻¹ • (b40 + (5 : ℚ) • (b20 * b20)) ∈ Fil 7 4 :=
    Submodule.smul_mem _ _ (add_mem m40 (Submodule.smul_mem _ _ (mulF (a := 2) (b := 2) rfl m20 m20)))
  have q60 : (5806080 : ℚ)⁻¹ • (b60 + (21 : ℚ) • (b20 * b40) + (21 : ℚ) • (b40 * b20) +
      (70 : ℚ) • (b20 * b20 * b20)) ∈ Fil 7 6 :=
    Submodule.smul_mem _ _ (add_mem (add_mem (add_mem m60 (Submodule.smul_mem _ _ (mulF (a := 2) (b := 4) rfl m20 m40)))
      (Submodule.smul_mem _ _ (mulF (a := 4) (b := 2) rfl m40 m20)))
      (Submodule.smul_mem _ _ (mulF (a := 4) (b := 2) rfl (mulF (a := 2) (b := 2) rfl m20 m20) m20)))
  have q21 : (24 : ℚ)⁻¹ • b21 ∈ Fil 7 2 := Submodule.smul_mem _ _ m21
  have q41 : (5760 : ℚ)⁻¹ • (b41 + (5 : ℚ) • (b21 * b21)) ∈ Fil 7 4 :=
    Submodule.smul_mem _ _ (add_mem m41 (Submodule.smul_mem _ _ (mulF (a := 2) (b := 2) rfl m21 m21)))
  have q61 : (5806080 : ℚ)⁻¹ • (b61 + (21 : ℚ) • (b21 * b41) + (21 : ℚ) • (b41 * b21) +
      (70 : ℚ) • (b21 * b21 * b21)) ∈ Fil 7 6 :=
    Submodule.smul_mem _ _ (add_mem (add_mem (add_mem m61 (Submodule.smul_mem _ _ (mulF (a := 2) (b := 4) rfl m21 m41)))
      (Submodule.smul_mem _ _ (mulF (a := 4) (b := 2) rfl m41 m21)))
      (Submodule.smul_mem _ _ (mulF (a := 4) (b := 2) rfl (mulF (a := 2) (b := 2) rfl m21 m21) m21)))
  have q22 : (24 : ℚ)⁻¹ • b22 ∈ Fil 7 2 := Submodule.smul_mem _ _ m22
  have q42 : (5760 : ℚ)⁻¹ • (b42 + (5 : ℚ) • (b22 * b22)) ∈ Fil 7 4 :=
    Submodule.smul_mem _ _ (add_mem m42 (Submodule.smul_mem _ _ (mulF (a := 2) (b := 2) rfl m22 m22)))
  have q62 : (5806080 : ℚ)⁻¹ • (b62 + (21 : ℚ) • (b22 * b42) + (21 : ℚ) • (b42 * b22) +
      (70 : ℚ) • (b22 * b22 * b22)) ∈ Fil 7 6 :=
    Submodule.smul_mem _ _ (add_mem (add_mem (add_mem m62 (Submodule.smul_mem _ _ (mulF (a := 2) (b := 4) rfl m22 m42)))
      (Submodule.smul_mem _ _ (mulF (a := 4) (b := 2) rfl m42 m22)))
      (Submodule.smul_mem _ _ (mulF (a := 4) (b := 2) rfl (mulF (a := 2) (b := 2) rfl m22 m22) m22)))
  have q23 : (24 : ℚ)⁻¹ • b23 ∈ Fil 7 2 := Submodule.smul_mem _ _ m23
  have q43 : (5760 : ℚ)⁻¹ • (b43 + (5 : ℚ) • (b23 * b23)) ∈ Fil 7 4 :=
    Submodule.smul_mem _ _ (add_mem m43 (Submodule.smul_mem _ _ (mulF (a := 2) (b := 2) rfl m23 m23)))
  have q63 : (5806080 : ℚ)⁻¹ • (b63 + (21 : ℚ) • (b23 * b43) + (21 : ℚ) • (b43 * b23) +
      (70 : ℚ) • (b23 * b23 * b23)) ∈ Fil 7 6 :=
    Submodule.smul_mem _ _ (add_mem (add_mem (add_mem m63 (Submodule.smul_mem _ _ (mulF (a := 2) (b := 4) rfl m23 m43)))
      (Submodule.smul_mem _ _ (mulF (a := 4) (b := 2) rfl m43 m23)))
      (Submodule.smul_mem _ _ (mulF (a := 4) (b := 2) rfl (mulF (a := 2) (b := 2) rfl m23 m23) m23)))
  have q24 : (24 : ℚ)⁻¹ • b24 ∈ Fil 7 2 := Submodule.smul_mem _ _ m24
  have q44 : (5760 : ℚ)⁻¹ • (b44 + (5 : ℚ) • (b24 * b24)) ∈ Fil 7 4 :=
    Submodule.smul_mem _ _ (add_mem m44 (Submodule.smul_mem _ _ (mulF (a := 2) (b := 2) rfl m24 m24)))
  have q64 : (5806080 : ℚ)⁻¹ • (b64 + (21 : ℚ) • (b24 * b44) + (21 : ℚ) • (b44 * b24) +
      (70 : ℚ) • (b24 * b24 * b24)) ∈ Fil 7 6 :=
    Submodule.smul_mem _ _ (add_mem (add_mem (add_mem m64 (Submodule.smul_mem _ _ (mulF (a := 2) (b := 4) rfl m24 m44)))
      (Submodule.smul_mem _ _ (mulF (a := 4) (b := 2) rfl m44 m24)))
      (Submodule.smul_mem _ _ (mulF (a := 4) (b := 2) rfl (mulF (a := 2) (b := 2) rfl m24 m24) m24)))
  rw [← sub_eq_zero]
  refine eq_zero_of_K _ ?_
  rw [graded_pent q20 q40 q60 q21 q41 q61 q22 q42 q62 q23 q43 q63 q24 q44 q64]
  rw [lin, KE, KE, KE, KE, KE, KP, KP, KP, KP, KT]
  refine Eq.trans ?_ hd
  simp only [mul_add, add_mul]


end L6
