import QOU.EightfoldWay.UqSl3FundamentalGenerators
import QOU.EightfoldWay.UqSl3QuantumCasimir

/-!
# The twisted-central element on the fundamental module (candidate, scope (a), nothing wired)

The generators of `UqSl3FundamentalGenerators` (ring elements built from elementary units)
satisfy `UqSl3Rel`, and the twisted-central element `casX` of `UqSl3QuantumCasimir` evaluates there
to the diagonal element
`(1 + qi⁴ + qi⁶) e₁₁ + (q² + qi² + qi⁴) (e₂₂ + e₃₃)`.
With `M = m (q² e₁₁ + e₂₂ + e₃₃)`, the product `casX · M` is the scalar `m (q² + qi² + qi⁴)`; for the
cube-root normalisation `m = q^{-2/3}` this is `q^{-14/3}(1 + q² + q⁶)`. No measured value
enters; no real numbers; no coordinate array is indexed.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.UqSl3Casimir

open QOU.EightfoldWay QOU.EightfoldWay.UqSl3

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (U : RingUnits (Fin 3) A)

section
variable (q qi : R) (h : q * qi = 1)
include h

theorem fundamental_rel :
    UqSl3Rel q qi (E1 U) (E2 U) (F1 U) (F2 U) (K1 U q qi) (K2 U q qi) (K1 U qi q)
      (K2 U qi q) where
  hq := h
  K1K1i := K1_mul_K1inv U q qi h
  K1iK1 := K1_mul_K1inv U qi q (by rw [mul_comm]; exact h)
  K2K2i := K2_mul_K2inv U q qi h
  K2iK2 := K2_mul_K2inv U qi q (by rw [mul_comm]; exact h)
  K1K2 := by unfold K1 K2; unit_tac
  K1E1 := K1_E1 U q qi h
  K1E2 := K1_E2 U q qi
  K2E1 := K2_E1 U q qi h
  K2E2 := K2_E2 U q qi h
  K1F1 := by unfold K1 F1; unit_tac
  K1F2 := by unfold K1 F2; unit_tac
  K2F1 := by unfold K2 F1; unit_tac
  K2F2 := by unfold K2 F2; unit_tac
  EF11 := E1F1_comm U q qi
  EF22 := E2F2_comm U q qi
  EF12 := by rw [E1F2_comm, sub_self, smul_zero]
  EF21 := by rw [E2F1_comm, sub_self, smul_zero]
  serreE12 := serre_E U q qi
  serreE21 := by unfold E1 E2; unit_tac
  serreF12 := serre_F U q qi
  serreF21 := by unfold F1 F2; unit_tac

/-- The evaluation of the twisted-central element on the fundamental module. -/
theorem casX_fundamental :
    casX q qi (E1 U) (E2 U) (F1 U) (F2 U) (K1 U q qi) (K2 U q qi) (K1 U qi q) (K2 U qi q)
      = (1 + qi ^ 4 + qi ^ 6) • U.e (0, 0) + (q ^ 2 + qi ^ 2 + qi ^ 4) • U.e (1, 1)
          + (q ^ 2 + qi ^ 2 + qi ^ 4) • U.e (2, 2) := by
  unfold casX casE12 casF12
  rw [← U.one_three]
  unfold K1 K2 E1 E2 F1 F2; unit_tac

/-- `M = m (q² e₁₁ + e₂₂ + e₃₃)` (the weight-lattice companion `K_{2ε₁}` up to the scalar `m`). -/
def fundM (q m : R) : A := (q ^ 2 * m) • U.e (0, 0) + m • U.e (1, 1) + m • U.e (2, 2)

theorem fundM_companion (m : R) :
    TwistCompanion q qi (E1 U) (E2 U) (F1 U) (F2 U) (K1 U q qi) (K2 U q qi)
      (K1 U qi q) (K2 U qi q) (fundM U q m) where
  ME1 := by unfold fundM E1; unit_tac
  ME2 := by unfold fundM E2; unit_tac
  MF1 := by unfold fundM F1; unit_tac
  MF2 := by unfold fundM F2; unit_tac
  MK1 := by unfold fundM K1; unit_tac
  MK2 := by unfold fundM K2; unit_tac
  MK1i := by unfold fundM K1; unit_tac
  MK2i := by unfold fundM K2; unit_tac

/-- The central element `casX * M` acts on the fundamental module as the scalar
`m (q² + qi² + qi⁴)`; for `m = q^{-2/3}` it is `q^{-14/3} (1 + q² + q⁶)`. -/
theorem casC_fundamental (m : R) :
    casX q qi (E1 U) (E2 U) (F1 U) (F2 U) (K1 U q qi) (K2 U q qi) (K1 U qi q) (K2 U qi q)
      * fundM U q m = (m * (q ^ 2 + qi ^ 2 + qi ^ 4)) • (1 : A) := by
  rw [casX_fundamental U q qi h, ← U.one_three]
  unfold fundM; unit_tac

end

/-- **Bundle for `prop:uqsl3-colour-casimir`** (parts 1–3): (1) under the defining relations
`UqSl3Rel`, `X = casX` is twisted-central (eight identities); (2) for every companion `M` of the
opposite weights (`TwistCompanion`), `X M` commutes with all eight generators; (3) on the colour
triple, `X · M` with `M = m (q² e₁₁ + e₂₂ + e₃₃)` is the scalar `m (q² + qi² + qi⁴)`. -/
theorem colour_casimir :
    (∀ (A' : Type*) [Ring A'] [Algebra R A'] (q qi : R) (E1 E2 F1 F2 K1 K2 K1i K2i : A'),
      UqSl3Rel q qi E1 E2 F1 F2 K1 K2 K1i K2i →
      let X := casX q qi E1 E2 F1 F2 K1 K2 K1i K2i
      X * E1 = (qi ^ 2) • (E1 * X) ∧
      X * E2 = E2 * X ∧
      X * F1 = (q ^ 2) • (F1 * X) ∧
      X * F2 = F2 * X ∧
      X * K1 = K1 * X ∧
      X * K2 = K2 * X ∧
      X * K1i = K1i * X ∧
      X * K2i = K2i * X) ∧
    (∀ (A' : Type*) [Ring A'] [Algebra R A'] (q qi : R) (E1 E2 F1 F2 K1 K2 K1i K2i M : A'),
      UqSl3Rel q qi E1 E2 F1 F2 K1 K2 K1i K2i →
      TwistCompanion q qi E1 E2 F1 F2 K1 K2 K1i K2i M →
      let X := casX q qi E1 E2 F1 F2 K1 K2 K1i K2i
      X * M * E1 = E1 * (X * M) ∧
      X * M * E2 = E2 * (X * M) ∧
      X * M * F1 = F1 * (X * M) ∧
      X * M * F2 = F2 * (X * M) ∧
      X * M * K1 = K1 * (X * M) ∧
      X * M * K2 = K2 * (X * M) ∧
      X * M * K1i = K1i * (X * M) ∧
      X * M * K2i = K2i * (X * M)) ∧
    (∀ q qi : R, q * qi = 1 → ∀ m : R,
      casX q qi (E1 U) (E2 U) (F1 U) (F2 U) (K1 U q qi) (K2 U q qi) (K1 U qi q) (K2 U qi q)
        * fundM U q m = (m * (q ^ 2 + qi ^ 2 + qi ^ 4)) • (1 : A)) :=
  ⟨fun _ _ _ _ _ _ _ _ _ _ _ _ _ r =>
    ⟨casX_E1 r, casX_E2 r, casX_F1 r, casX_F2 r, casX_K1 r, casX_K2 r, casX_K1i r, casX_K2i r⟩,
   fun _ _ _ _ _ _ _ _ _ _ _ _ _ _ r hM =>
    ⟨casC_comm_E1 r hM, casC_comm_E2 r hM, casC_comm_F1 r hM,
     casC_comm_F2 r hM, casC_comm_K1 r hM, casC_comm_K2 r hM, casC_comm_K1i r hM,
     casC_comm_K2i r hM⟩,
   fun q qi h m => casC_fundamental U q qi h m⟩

end QOU.EightfoldWay.UqSl3Casimir
