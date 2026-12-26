/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.EightfoldWay.OctetWeightDegeneracy
import QOU.EightfoldWay.HyperbolicMesonClaspAndDiquarkSplit

/-!
# The baryon octet: weights and diquark projectors (`prop:baryon-octet-decomposition`)

`baryon_octet_decomposition` collects the statement.

* **Weights.**  A letter `u, d, s` has weight `(2I₃, 3Y) = (1,1), (-1,1), (0,-2)`.  The `27` words
  of length three have, as a multiset, the weights of `10 ⊕ 8 ⊕ 8 ⊕ 1`, where the ten decuplet
  weights are those of the unordered words.  So the octet table is the difference, not an input.
* **The collision.**  The eight octet weights repeat `(0,0)` twice and nothing else; the ten
  decuplet weights are distinct; no function of the weight tells `Λ` from `Σ⁰`; isospin is not a
  function of the weight.
* **The projectors.**  On the two-dimensional `S^{(2,1)}` over a commutative ring in which
  `[2] = q + q⁻¹` has an inverse `u`, the operators `u (q - σ₁)` and `u (σ₁ + q⁻¹)` are
  complementary orthogonal idempotents of trace one, with the traces that the statement gives.
-/

set_option autoImplicit false

namespace QOU.Eightfold.BaryonOctet

open OctetWeightDegeneracy USpinColemanGlashowLambdaSigma HyperbolicMesonClaspAndDiquarkSplit

/-- `(2I₃, 3Y)` of the letters `u, d, s`. -/
def letterWeight : Fin 3 → ℤ × ℤ := ![(1, 1), (-1, 1), (0, -2)]

/-- `(2I₃, 3Y)` of a weight `(2I₃, Y)`. -/
def tripled (w : Weight) : ℤ × ℤ := (w.1, 3 * w.2)

/-- The weights of the `27` basis words of `V^{⊗3}`. -/
def cubeWeights : Multiset (ℤ × ℤ) :=
  (Finset.univ : Finset (Fin 3 × Fin 3 × Fin 3)).val.map
    fun w => letterWeight w.1 + letterWeight w.2.1 + letterWeight w.2.2

/-- The weights of the ten unordered words, that is, of the symmetric cube. -/
def symWeights : Multiset (ℤ × ℤ) :=
  ((Finset.univ : Finset (Fin 3 × Fin 3 × Fin 3)).filter
    fun w => w.1 ≤ w.2.1 ∧ w.2.1 ≤ w.2.2).val.map
    fun w => letterWeight w.1 + letterWeight w.2.1 + letterWeight w.2.2

theorem symWeights_eq : symWeights = (decupletWeights.map tripled : Multiset (ℤ × ℤ)) := by
  decide +kernel

theorem cubeWeights_eq :
    cubeWeights = (decupletWeights.map tripled : Multiset (ℤ × ℤ))
      + 2 • (octetWeights.map tripled : Multiset (ℤ × ℤ)) + {(0, 0)} := by
  decide +kernel

variable {R : Type*} [CommRing R]

/-- **The baryon octet (`prop:baryon-octet-decomposition`).** -/
theorem baryon_octet_decomposition :
    -- the weights of `3 ⊗ 3 ⊗ 3 = 10 ⊕ 8 ⊕ 8 ⊕ 1`
    (symWeights = (decupletWeights.map tripled : Multiset (ℤ × ℤ)) ∧
      cubeWeights = (decupletWeights.map tripled : Multiset (ℤ × ℤ))
        + 2 • (octetWeights.map tripled : Multiset (ℤ × ℤ)) + {(0, 0)}) ∧
    -- the collision
    (decupletWeights.Nodup ∧ octetWeights.count (0, 0) = 2 ∧
      ∀ w ∈ octetWeights, w ≠ (0, 0) → octetWeights.count w = 1) ∧
    -- no function of the weight separates `Σ⁰` (entry 3) from `Λ` (entry 4)
    (∀ {S : Type*} (f : Weight → S), f (octetWeights.get ⟨3, by decide⟩)
      = f (octetWeights.get ⟨4, by decide⟩)) ∧
    -- isospin is not a function of the weight
    (¬ ∃ f : Weight → ℤ, ∀ i : Fin 8, ∀ hw : i.val < octetWeights.length,
      ∀ hI : i.val < octetTwoIsospin.length,
        f (octetWeights.get ⟨i.val, hw⟩) = octetTwoIsospin.get ⟨i.val, hI⟩) ∧
    -- the matrices of `σ₁, σ₂` on `S^{(2,1)}` satisfy the relations of `H_3(q)`
    (∀ q qi : R, q * qi = 1 →
      (op21Sigma0 q qi - Op2.smul q 1) * (op21Sigma0 q qi + Op2.smul qi 1) = 0 ∧
      (op21Sigma1 q qi - Op2.smul q 1) * (op21Sigma1 q qi + Op2.smul qi 1) = 0 ∧
      op21Sigma0 q qi * op21Sigma1 q qi * op21Sigma0 q qi
        = op21Sigma1 q qi * op21Sigma0 q qi * op21Sigma1 q qi ∧
      op21Sigma1 q qi * op21Sigma1Inv q qi = 1) ∧
    -- the diquark projectors on `S^{(2,1)}`
    (∀ q qi u : R, q * qi = 1 → u * (q + qi) = 1 →
      let pL := Op2.smul u (Op2.smul q 1 - op21Sigma0 q qi)
      let pS := Op2.smul u (op21Sigma0 q qi + Op2.smul qi 1)
      (pL + pS = 1 ∧ pL * pL = pL ∧ pS * pS = pS ∧ pL * pS = 0 ∧ pS * pL = 0 ∧
        pL.trace = 1 ∧ pS.trace = 1) ∧
      -- the same traces as the projectors on the words of content `uud`, the `(3)` part removed
      ((pL * op21Sigma0 q qi).trace = -qi ∧ (pS * op21Sigma0 q qi).trace = q ∧
        (pL * op21Sigma0 q qi).trace = u * (eLambdaCleared q qi * opA1 q qi).trace ∧
        qInt3 q qi * (pS * op21Sigma0 q qi).trace = u * (eSigma0Cleared q qi * opA1 q qi).trace ∧
        (pL * op21Sigma1 q qi).trace = u * (eLambdaCleared q qi * opA2 q qi).trace ∧
        qInt3 q qi * (pS * op21Sigma1 q qi).trace
          = u * (eSigma0Cleared q qi * opA2 q qi).trace) ∧
      jm2 q qi * jm3 q qi = jm3 q qi * jm2 q qi ∧
      (pS * jm2 q qi).trace = q ^ 2 ∧ (pL * jm2 q qi).trace = qi ^ 2 ∧
      (pS * op21V q qi).trace = q ^ 6 * (pL * op21V q qi).trace ∧
      (pL * op21V q qi ^ 3).trace - (pS * op21V q qi ^ 3).trace
        = u * ((q - qi) ^ 3 * (q ^ 2 + qi ^ 2) * qBracket3 q qi)) := by
  refine ⟨⟨symWeights_eq, cubeWeights_eq⟩, ⟨decuplet_weights_nodup, lambda_sigma0_same_weight.1,
    octet_degeneracy_only_at_origin⟩, fun f => rfl, isospin_not_a_function_of_weight,
    fun q qi hq => ?_, fun q qi u hq hu => ?_⟩
  · refine ⟨?_, ?_, ?_, ?_⟩ <;> ext <;> simp [op21Sigma0, op21Sigma1, op21Sigma1Inv] <;> grind
  intro pL pS
  have tr : ∀ X : Op2 R, (Op2.smul u X).trace = u * X.trace := fun X => by
    simp only [Op2.trace, Op2.smul]; ring
  have ml : ∀ X Y : Op2 R, Op2.smul u X * Y = Op2.smul u (X * Y) := fun X Y => by
    ext <;> simp <;> ring
  obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := projDiquark_complete_orthogonal_idempotents q qi
  obtain ⟨j1, j2, j3, -, j5, j6⟩ := jm2_jm3_comm_and_diquark_split hq
  obtain ⟨-, -, v1, v2⟩ := trace_projDiquark_V_and_V3_split hq
  have eL : pL = Op2.smul u (projDiquarkLambda q qi) := rfl
  have eS : pS = Op2.smul u (projDiquarkSigma0 q qi) := rfl
  have hu2 : u * (u * (q + qi)) = u := by rw [hu, mul_one]
  have sq : ∀ X : Op2 R, X * X = Op2.smul (q + qi) X →
      Op2.smul u X * Op2.smul u X = Op2.smul u X := fun X hX => by
    have : Op2.smul u X * Op2.smul u X = Op2.smul (u * u) (X * X) := by
      ext <;> simp <;> ring
    rw [this, hX, show Op2.smul (u * u) (Op2.smul (q + qi) X) = Op2.smul (u * (u * (q + qi))) X by
      ext <;> simp <;> ring, hu2]
  have zr : ∀ X Y : Op2 R, X * Y = 0 → Op2.smul u X * Op2.smul u Y = 0 := fun X Y hX => by
    have : Op2.smul u X * Op2.smul u Y = Op2.smul (u * u) (X * Y) := by
      ext <;> simp <;> ring
    rw [this, hX]
    ext <;> simp
  obtain ⟨-, -, -, r4, r5, r6, -⟩ := eLambda_eSigma0_commRing_resolution hq
  have tL1 : (projDiquarkLambda q qi * op21Sigma0 q qi).trace = -qi * (q + qi) := by
    rw [projDiquarkLambda_eq]; simp [op21Sigma0, Op2.trace]; ring
  have tS1 : (projDiquarkSigma0 q qi * op21Sigma0 q qi).trace = q * (q + qi) := by
    rw [projDiquarkSigma0_eq]; simp [op21Sigma0, Op2.trace]; ring
  have tL : (eLambdaCleared q qi).trace = q + qi := by
    simp [eLambdaCleared, opA1, Op3.trace]
  have tr3 : ∀ (c : R) (X : Op3 R), (Op3.smul c X).trace = c * X.trace := fun c X => by
    simp only [Op3.trace, Op3.smul]; ring
  rw [eL, eS]
  refine ⟨⟨?_, sq _ h2, sq _ h3, zr _ _ h4, zr _ _ h5, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_, ?_⟩, j1, ?_, ?_, ?_, ?_⟩
  · have : Op2.smul u (projDiquarkLambda q qi) + Op2.smul u (projDiquarkSigma0 q qi)
        = Op2.smul u (projDiquarkLambda q qi + projDiquarkSigma0 q qi) := by
      ext <;> simp <;> ring
    rw [this, h1]
    ext <;> simp [hu]
  · rw [tr, h6, hu]
  · rw [tr, h7, hu]
  · rw [ml, tr, tL1]; linear_combination -qi * hu
  · rw [ml, tr, tS1]; linear_combination q * hu
  · rw [ml, tr, tL1, r5, tr3, tL]
  · rw [ml, tr, tS1, r6, tr3, r4]; unfold qInt2; ring
  · rw [ml, tr, j5]
  · rw [ml, tr, ← j6]; ring
  · rw [ml, tr, j2]; linear_combination q ^ 2 * hu
  · rw [ml, tr, j3]; linear_combination qi ^ 2 * hu
  · rw [ml, ml, tr, tr, v1]; ring
  · rw [ml, ml, tr, tr, ← mul_sub, v2]

end QOU.Eightfold.BaryonOctet
