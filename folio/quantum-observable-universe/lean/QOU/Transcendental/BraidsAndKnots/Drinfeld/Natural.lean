import QOU.BraidsAndKnots.Drinfeld.Casimir
import QOU.Transcendental.BraidsAndKnots.Drinfeld.Transport

/-!
# Naturality of the associator of `D_ℏ`

Stage S2 of bean `qou-zoyv`. For equivariant `f₁, f₂, f₃`:

  `α_{Y₁,Y₂,Y₃} · ((f₁ ⊗ f₂) ⊗ f₃) = (f₁ ⊗ (f₂ ⊗ f₃)) · α_{X₁,X₂,X₃}`.

The key point: the `sl₂` block Casimirs `t^{sl}_{S,T} = E^S F^T + F^S E^T + ½ H^S H^T` are
intertwined by tensor products of equivariant maps. They differ from the `𝔤𝔩₂` residues
`t_{S,T}` by the central scalar `½ |S||T|`, which shift invariance removes from `Φ`. Then
`KZIntertwine.Φ_intertwine` applies.

Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S2)

`blk`, `tsl`, `tB_eq_tsl`, `intertwine_tsl` and the `T3_blk*` lemmas are algebraic and live in
`QOU/BraidsAndKnots/Drinfeld/LegBlocks.lean` (bean `qou-tnz5`).
-/

noncomputable section

namespace QOU.KZ.Drinfeld

open CategoryTheory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues QOU.KZ.DrinfeldAssociator Obj

section Shift

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable (Ψ : Associator.{0}) {c : ℂ} (hc : Transcendental ℚ c)
include Ψ hc

omit Ψ in
theorem transcendental_half : Transcendental ℚ (c / 2) := by
  intro h
  apply hc
  have := h.mul (isAlgebraic_algebraMap (R := ℚ) (A := ℂ) (2 : ℚ))
  rwa [show c / 2 * algebraMap ℚ ℂ 2 = c by simp] at this

variable {L L' : Type} [Fintype L] [DecidableEq L] [Fintype L'] [DecidableEq L']

omit Ψ hc in
theorem smul_tsl_eq {S T : Finset L} (h : Disjoint S T) :
    c • tsl S T = (c / 2) • (Int.castRingHom ℂ).mapMatrix
      ((2 : ℤ) • tBZ 2 S T - ((S.card * T.card : ℕ) : ℤ) • 1) := by
  have e : tsl S T = tB ℂ 2 S T - ((1 / 2 : ℂ) * (S.card * T.card : ℕ)) • 1 := by
    rw [tB_eq_tsl h]; abel
  rw [e, tB_intCast]
  ext i j
  simp only [Matrix.smul_apply, Matrix.sub_apply, RingHom.mapMatrix_apply, Matrix.map_apply,
    Matrix.one_apply, smul_eq_mul]
  split_ifs <;> simp only [eq_intCast] <;> push_cast <;> ring

theorem nonResonant_tsl {S T : Finset L} (h : Disjoint S T) : NonResonant (c • tsl S T) := by
  rw [smul_tsl_eq h]
  exact NonResonantInt.nonResonant_smul_intMatrix _ _ (transcendental_half hc)

theorem nonResonant_fromBlocks_tsl {S T : Finset L} {S' T' : Finset L'} (h : Disjoint S T)
    (h' : Disjoint S' T') :
    NonResonant (Matrix.fromBlocks (c • tsl S T) 0 0 (c • tsl S' T')) := by
  rw [smul_tsl_eq h, smul_tsl_eq h']
  have e : Matrix.fromBlocks ((c / 2) • (Int.castRingHom ℂ).mapMatrix
      ((2 : ℤ) • tBZ 2 S T - ((S.card * T.card : ℕ) : ℤ) • 1)) 0 0
      ((c / 2) • (Int.castRingHom ℂ).mapMatrix
      ((2 : ℤ) • tBZ 2 S' T' - ((S'.card * T'.card : ℕ) : ℤ) • 1)) =
      (c / 2) • (Matrix.fromBlocks ((2 : ℤ) • tBZ 2 S T - ((S.card * T.card : ℕ) : ℤ) • 1) 0 0
        ((2 : ℤ) • tBZ 2 S' T' - ((S'.card * T'.card : ℕ) : ℤ) • 1)).map (Int.cast : ℤ → ℂ) := by
    ext (i | i) (j | j) <;> simp [RingHom.mapMatrix_apply]
  rw [e]
  exact NonResonantInt.nonResonant_smul_intMatrix _ _ (transcendental_half hc)

omit Ψ hc in
theorem commute_scalar (r : ℂ) (X : EndL L) : Commute (r • (1 : EndL L)) X :=
  (Commute.one_left X).smul_left r

/-- `ΦB` computed with the `sl₂` residues. -/
theorem ΦB_eq_sl {S T U : Finset L} (hST : Disjoint S T) (hTU : Disjoint T U) :
    ΦB Ψ hc S T U = Ψ.ΦN (c • tsl S T) (c • tsl T U) (nonResonant_tsl Ψ hc hST)
      (nonResonant_tsl Ψ hc hTU) := by
  set z₁ : EndL L := (c * ((1 / 2 : ℂ) * (S.card * T.card : ℕ))) • 1
  set z₂ : EndL L := (c * ((1 / 2 : ℂ) * (T.card * U.card : ℕ))) • 1
  have e₁ : c • tB ℂ 2 S T = c • tsl S T + z₁ := by
    rw [tB_eq_tsl hST, smul_add, smul_smul]
  have e₂ : c • tB ℂ 2 T U = c • tsl T U + z₂ := by
    rw [tB_eq_tsl hTU, smul_add, smul_smul]
  have hB' : NonResonant (c • tsl T U + z₂) := e₂ ▸ nonResonant_tB Ψ hc T U
  have hA' : NonResonant (c • tsl S T + z₁) := e₁ ▸ nonResonant_tB Ψ hc S T
  rw [ΦB, Ψ.ΦN_congr e₁ e₂ _ _ hA' hB',
    Ψ.ΦN_shift_left _ _ z₁ (nonResonant_tsl Ψ hc hST) hB' hA' (commute_scalar _ _)
      (commute_scalar _ _),
    Ψ.ΦN_shift_right _ _ z₂ (nonResonant_tsl Ψ hc hST) (nonResonant_tsl Ψ hc hTU) hB'
      (commute_scalar _ _) (commute_scalar _ _)]

end Shift

theorem disj_blkXY (X Y Z : Obj) : Disjoint (blkX X Y Z) (blkY X Y Z) := by
  rw [Finset.disjoint_left]; intro k; rcases k with (k | k) | k <;> simp [blkX, blkY]

theorem disj_blkYZ (X Y Z : Obj) : Disjoint (blkY X Y Z) (blkZ X Y Z) := by
  rw [Finset.disjoint_left]; intro k; rcases k with (k | k) | k <;> simp [blkY, blkZ]

theorem reidx_T3 {X₁ X₂ X₃ Y₁ Y₂ Y₃ : Obj} (f₁ : X₁ ⟶ Y₁) (f₂ : X₂ ⟶ Y₂) (f₃ : X₃ ⟶ Y₃) :
    reidx (assocLegs Y₁ Y₂ Y₃) * T3 f₁ f₂ f₃ =
      kron f₁.1 (kron f₂.1 f₃.1) * reidx (assocLegs X₁ X₂ X₃) := by
  ext y x
  rw [reidx_mul_apply, mul_reidx_apply]
  simp only [T3, kron_apply, mul_assoc]
  rfl

section Nat

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable (Ψ : Associator.{0}) {c : ℂ} (hc : Transcendental ℚ c)
include Ψ hc

/-- **Naturality of the associator** (matrix form). -/
theorem natural_mat {X₁ X₂ X₃ Y₁ Y₂ Y₃ : Obj} (f₁ : X₁ ⟶ Y₁) (f₂ : X₂ ⟶ Y₂) (f₃ : X₃ ⟶ Y₃) :
    αmat Ψ hc Y₁ Y₂ Y₃ * T3 f₁ f₂ f₃ = kron f₁.1 (kron f₂.1 f₃.1) * αmat Ψ hc X₁ X₂ X₃ := by
  have hA : T3 f₁ f₂ f₃ * (c • tsl (blkX X₁ X₂ X₃) (blkY X₁ X₂ X₃)) =
      (c • tsl (blkX Y₁ Y₂ Y₃) (blkY Y₁ Y₂ Y₃)) * T3 f₁ f₂ f₃ := by
    rw [Matrix.mul_smul, Matrix.smul_mul,
      intertwine_tsl _ (T3_blkX f₁ f₂ f₃) (T3_blkY f₁ f₂ f₃)]
  have hB : T3 f₁ f₂ f₃ * (c • tsl (blkY X₁ X₂ X₃) (blkZ X₁ X₂ X₃)) =
      (c • tsl (blkY Y₁ Y₂ Y₃) (blkZ Y₁ Y₂ Y₃)) * T3 f₁ f₂ f₃ := by
    rw [Matrix.mul_smul, Matrix.smul_mul,
      intertwine_tsl _ (T3_blkY f₁ f₂ f₃) (T3_blkZ f₁ f₂ f₃)]
  have hΦ := Ψ.ΦN_intertwine _ _ _ _ (T3 f₁ f₂ f₃) hA hB
    (nonResonant_tsl Ψ hc (disj_blkXY X₁ X₂ X₃)) (nonResonant_tsl Ψ hc (disj_blkYZ X₁ X₂ X₃))
    (nonResonant_tsl Ψ hc (disj_blkXY Y₁ Y₂ Y₃)) (nonResonant_tsl Ψ hc (disj_blkYZ Y₁ Y₂ Y₃))
    (nonResonant_fromBlocks_tsl Ψ hc (disj_blkXY _ _ _) (disj_blkXY _ _ _))
    (nonResonant_fromBlocks_tsl Ψ hc (disj_blkYZ _ _ _) (disj_blkYZ _ _ _))
  rw [αmat, αmat, ΦB_eq_sl Ψ hc (disj_blkXY _ _ _) (disj_blkYZ _ _ _),
    ΦB_eq_sl Ψ hc (disj_blkXY _ _ _) (disj_blkYZ _ _ _), Matrix.mul_assoc, ← hΦ,
    ← Matrix.mul_assoc, reidx_T3, Matrix.mul_assoc]

end Nat

end QOU.KZ.Drinfeld
