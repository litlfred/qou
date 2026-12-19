import QOU.PreTranscription.T2FureySuperalgebraQ

/-!
# Furey superalgebra, part 3: tracelessness of the Cl(8) monomials

See `T2FureySuperalgebra`.
-/

set_option autoImplicit false
set_option maxRecDepth 4000

namespace QOU.PreTranscription.T2FureySuperalgebra

open QOU.PreTranscription.T2FureyRoadmapCore
open QOU.PreTranscription.T2FureySuperalgebraPeirce

/-- `γ = (ιL₁,…,ιL₆, L_{ε₁}L₇, L_{ε₂}L₇)`. -/
def gam (a : Nat) : SP :=
  if a < 6 then comp Ci (Lo (a + 1)) else if a = 6 then comp (Lq 1) (Lo 7) else comp (Lq 2) (Lo 7)

/-- Monomial `γ_U`, `U ⊆ {0,…,7}` encoded as a bit mask. -/
def mono (U : Nat) : SP :=
  cprod (((List.range 8).filter fun a => U.testBit a).map gam)

def trSP (m : SP) : Int := gramZ idSP [(1, m)]

def tracelessBlock (lo hi : Nat) : Bool :=
  (List.range' lo (hi - lo)).all fun U => trSP (mono U) == 0 && trSP (comp Ci (mono U)) == 0

theorem Ci_traceless : trSP Ci = 0 := by decide +kernel
theorem mono_traceless_1 : tracelessBlock 1 32 = true := by decide +kernel
theorem mono_traceless_2 : tracelessBlock 32 64 = true := by decide +kernel
theorem mono_traceless_3 : tracelessBlock 64 96 = true := by decide +kernel
theorem mono_traceless_4 : tracelessBlock 96 128 = true := by decide +kernel
theorem mono_traceless_5 : tracelessBlock 128 160 = true := by decide +kernel
theorem mono_traceless_6 : tracelessBlock 160 192 = true := by decide +kernel
theorem mono_traceless_7 : tracelessBlock 192 224 = true := by decide +kernel
theorem mono_traceless_8 : tracelessBlock 224 256 = true := by decide +kernel


end QOU.PreTranscription.T2FureySuperalgebra
