import QOU.PreTranscription.T2VacuumAetherHypothesisStrata
import QOU.StandardModel.VacuumRingDescent
import QOU.StandardModel.VacuumAetherElectroweakEightfoldHiggsAndGeorgiJarlskog
import MathlibExt.QuantumSixJ.QInt

/-!
# One vacuum ring, one aether ring: bridges between the corpus's duplicate carriers

The sequences `u_n(δ)`, `s_n(δ)` and the quadratic extension `k[x]/(x² − δx + 1)` are defined
several times in the library. This module proves the copies equal, so a result proved for one
carrier applies to the others:

* `chebU_eq_descent`, `chebS_eq_descent`: the strata module's `chebU`, `chebS` are those of
  `QOU.StandardModel.VacuumRingDescent`.
* `chebU_eq_uCheb`: and `uCheb` of the eightfold module.
* `chebU_eq_qInt`, `chebU_succ_eq_aeval_chebyshevS`: and `MathlibExt.QuantumSixJ.qInt`, hence
  Mathlib's `Polynomial.Chebyshev.S`, the canonical `u_n(δ)` (owner ruling 2026-12-17).
* `aetherExtEquiv`: the two coordinate-pair rings named `AetherExt` are isomorphic by the
  identity on coordinates.
* `aetherExtEquivQuadExt`: the coordinate-pair ring is isomorphic to
  `QuadExt δ = AdjoinRoot (X² − δX + 1)`, sending the pair `⟨0, 1⟩` to the root.

No field, no order; stratum `V1`/`V2`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.VacuumRingCarrierBridges

open QOU.PreTranscription

variable {K : Type*} [CommRing K]

private theorem chebU_eq_descent_aux (δ : K) : ∀ n : ℕ,
    T2VacuumAetherHypothesisStrata.chebU δ n = VacuumRingDescent.chebU δ n ∧
      T2VacuumAetherHypothesisStrata.chebU δ (n + 1) = VacuumRingDescent.chebU δ (n + 1) := by
  intro n
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ k ih =>
    refine ⟨ih.2, ?_⟩
    show δ * T2VacuumAetherHypothesisStrata.chebU δ (k + 1)
        - T2VacuumAetherHypothesisStrata.chebU δ k
      = δ * VacuumRingDescent.chebU δ (k + 1) - VacuumRingDescent.chebU δ k
    rw [ih.1, ih.2]

/-- The two definitions of `u_n(δ)` (strata module, descent module) agree. -/
theorem chebU_eq_descent (δ : K) (n : ℕ) :
    T2VacuumAetherHypothesisStrata.chebU δ n = VacuumRingDescent.chebU δ n :=
  (chebU_eq_descent_aux δ n).1

private theorem chebS_eq_descent_aux (δ : K) : ∀ n : ℕ,
    T2VacuumAetherHypothesisStrata.chebS δ n = VacuumRingDescent.chebS δ n ∧
      T2VacuumAetherHypothesisStrata.chebS δ (n + 1) = VacuumRingDescent.chebS δ (n + 1) := by
  intro n
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ k ih =>
    refine ⟨ih.2, ?_⟩
    show δ * T2VacuumAetherHypothesisStrata.chebS δ (k + 1)
        - T2VacuumAetherHypothesisStrata.chebS δ k
      = δ * VacuumRingDescent.chebS δ (k + 1) - VacuumRingDescent.chebS δ k
    rw [ih.1, ih.2]

/-- The two definitions of `s_n(δ)` (strata module, descent module) agree. -/
theorem chebS_eq_descent (δ : K) (n : ℕ) :
    T2VacuumAetherHypothesisStrata.chebS δ n = VacuumRingDescent.chebS δ n :=
  (chebS_eq_descent_aux δ n).1

private theorem chebU_eq_uCheb_aux (δ : K) : ∀ n : ℕ,
    T2VacuumAetherHypothesisStrata.chebU δ n
        = VacuumAetherElectroweakEightfoldHiggsAndGeorgiJarlskog.uCheb δ n ∧
      T2VacuumAetherHypothesisStrata.chebU δ (n + 1)
        = VacuumAetherElectroweakEightfoldHiggsAndGeorgiJarlskog.uCheb δ (n + 1) := by
  intro n
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ k ih =>
    refine ⟨ih.2, ?_⟩
    show δ * T2VacuumAetherHypothesisStrata.chebU δ (k + 1)
        - T2VacuumAetherHypothesisStrata.chebU δ k
      = δ * VacuumAetherElectroweakEightfoldHiggsAndGeorgiJarlskog.uCheb δ (k + 1)
        - VacuumAetherElectroweakEightfoldHiggsAndGeorgiJarlskog.uCheb δ k
    rw [ih.1, ih.2]

/-- `u_n(δ)` of the strata module is `uCheb` of the eightfold module. -/
theorem chebU_eq_uCheb (δ : K) (n : ℕ) :
    T2VacuumAetherHypothesisStrata.chebU δ n
      = VacuumAetherElectroweakEightfoldHiggsAndGeorgiJarlskog.uCheb δ n :=
  (chebU_eq_uCheb_aux δ n).1

private theorem chebU_eq_qInt_aux (δ : K) : ∀ n : ℕ,
    T2VacuumAetherHypothesisStrata.chebU δ n = MathlibExt.QuantumSixJ.qInt δ n ∧
      T2VacuumAetherHypothesisStrata.chebU δ (n + 1) = MathlibExt.QuantumSixJ.qInt δ (n + 1) := by
  intro n
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ k ih =>
    refine ⟨ih.2, ?_⟩
    have a : T2VacuumAetherHypothesisStrata.chebU δ (k + 2)
        = δ * T2VacuumAetherHypothesisStrata.chebU δ (k + 1)
          - T2VacuumAetherHypothesisStrata.chebU δ k := rfl
    show T2VacuumAetherHypothesisStrata.chebU δ (k + 2) = MathlibExt.QuantumSixJ.qInt δ (k + 2)
    rw [a, MathlibExt.QuantumSixJ.qInt_add_two, ih.1, ih.2]

/-- `u_n(δ)` of the strata module is the 6j library's `qInt`. -/
theorem chebU_eq_qInt (δ : K) (n : ℕ) :
    T2VacuumAetherHypothesisStrata.chebU δ n = MathlibExt.QuantumSixJ.qInt δ n :=
  (chebU_eq_qInt_aux δ n).1

/-- **Canonical form.** `u_{n+1}(δ)` is Mathlib's `Polynomial.Chebyshev.S ℤ n` evaluated at `δ`. -/
theorem chebU_succ_eq_aeval_chebyshevS (δ : K) (n : ℕ) :
    T2VacuumAetherHypothesisStrata.chebU δ (n + 1)
      = Polynomial.aeval δ (Polynomial.Chebyshev.S ℤ (n : ℤ)) := by
  rw [chebU_eq_qInt, MathlibExt.QuantumSixJ.qInt_succ_eq_aeval_chebyshevS]

/-- The two coordinate-pair implementations of `k[x]/(x² − δx + 1)` are the same ring. -/
def aetherExtEquiv (δ : K) :
    T2VacuumAetherHypothesisStrata.AetherExt K δ ≃+*
      VacuumAetherElectroweakEightfoldHiggsAndGeorgiJarlskog.AetherExt K δ where
  toFun u := ⟨u.fst, u.snd⟩
  invFun v := ⟨v.c0, v.c1⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl
  map_add' _ _ := rfl

open Polynomial HeckeRelationsFromBraiding in
/-- The map from the coordinate-pair ring to `AdjoinRoot (X² − δX + 1)`: `⟨a, b⟩ ↦ a + b·root`. -/
noncomputable def aetherExtToQuadExt (δ : K) :
    T2VacuumAetherHypothesisStrata.AetherExt K δ →+* QuadExt δ :=
  T2VacuumAetherHypothesisStrata.AetherExt.liftAetherExt (algebraMap K (QuadExt δ))
    (qRoot_mul_inv δ) (by ring)

open Polynomial HeckeRelationsFromBraiding in
/-- The map back: the root goes to the pair `⟨0, 1⟩`. -/
noncomputable def quadExtToAetherExt (δ : K) :
    QuadExt δ →+* T2VacuumAetherHypothesisStrata.AetherExt K δ :=
  AdjoinRoot.lift (T2VacuumAetherHypothesisStrata.AetherExt.ofBase K δ)
    (T2VacuumAetherHypothesisStrata.AetherExt.qRoot δ) (by
      have h := (T2VacuumAetherHypothesisStrata.AetherExt.aetherExt_defining_relations_and_deck
        δ 0 0).1
      simpa [eval₂_add, eval₂_sub, eval₂_mul, eval₂_pow] using h)

open Polynomial HeckeRelationsFromBraiding in
/-- **The coordinate-pair aether ring is `AdjoinRoot (X² − δX + 1)`.** -/
noncomputable def aetherExtEquivQuadExt (δ : K) :
    T2VacuumAetherHypothesisStrata.AetherExt K δ ≃+* QuadExt δ :=
  RingEquiv.ofRingHom (aetherExtToQuadExt δ) (quadExtToAetherExt δ)
    (by
      apply Ideal.Quotient.ringHom_ext
      apply Polynomial.ringHom_ext
      · intro c
        show (aetherExtToQuadExt δ) ((quadExtToAetherExt δ) (AdjoinRoot.mk _ (C c)))
          = AdjoinRoot.mk _ (C c)
        simp [aetherExtToQuadExt, quadExtToAetherExt,
          T2VacuumAetherHypothesisStrata.AetherExt.liftAetherExt,
          T2VacuumAetherHypothesisStrata.AetherExt.ofBase, AdjoinRoot.algebraMap_eq]
      · show (aetherExtToQuadExt δ) ((quadExtToAetherExt δ) (AdjoinRoot.mk _ X))
          = AdjoinRoot.mk _ X
        simp [aetherExtToQuadExt, quadExtToAetherExt,
          T2VacuumAetherHypothesisStrata.AetherExt.liftAetherExt,
          T2VacuumAetherHypothesisStrata.AetherExt.qRoot, AdjoinRoot.algebraMap_eq])
    (by
      ext u
      · simp [aetherExtToQuadExt, quadExtToAetherExt,
          T2VacuumAetherHypothesisStrata.AetherExt.liftAetherExt,
          T2VacuumAetherHypothesisStrata.AetherExt.ofBase,
          T2VacuumAetherHypothesisStrata.AetherExt.qRoot, AdjoinRoot.algebraMap_eq]
      · simp [aetherExtToQuadExt, quadExtToAetherExt,
          T2VacuumAetherHypothesisStrata.AetherExt.liftAetherExt,
          T2VacuumAetherHypothesisStrata.AetherExt.ofBase,
          T2VacuumAetherHypothesisStrata.AetherExt.qRoot, AdjoinRoot.algebraMap_eq])

end QOU.StandardModel.VacuumRingCarrierBridges
