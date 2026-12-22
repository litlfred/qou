import QOU.BraidsAndKnots.NonResonantInt
import QOU.BraidsAndKnots.BlockResiduesAlgebra
import QOU.Transcendental.BraidsAndKnots.KZShiftPhi
import QOU.Transcendental.BraidsAndKnots.GLnKZ
import QOU.Transcendental.BraidsAndKnots.KZHexagonCentral
import QOU.Transcendental.BraidsAndKnots.KZHexagonCentral.HexagonRearranged

/-!
# Block KZ residues on `V^{⊗N}` and the pentagon for every four-block partition

Stage S2 of bean `qou-zoyv`. For pairwise disjoint sets of tensor legs `X, Y ⊆ {0, …, N−1}`
the block Casimir is `t_{X,Y} = ∑_{i ∈ X, j ∈ Y} P_{ij}` (`tB`). This is the split `𝔤𝔩_n`
Casimir between the sub-tensor products `V^{⊗X}` and `V^{⊗Y}`
(`GLnResidues.casimirLeg_eq_flipL`). It is the residue of the associator `α_{X,Y,Z}` of the
Drinfeld category.

* `commute_flip_tB`: `P_{ab}` commutes with `t_{X,Y}` when the transposition `(ab)` preserves
  `X` and `Y`. Conjugation by `P_{ab}` permutes the summands.
* `blockRes_rel`: the infinitesimal pure-braid relations `KZ4.Res.Rel` for the block residues
  of any four pairwise disjoint blocks.
* `nonResonant_smul_tB…`: every block residue and every sum of block residues is an integer
  matrix, so `ℏ` times it is non-resonant for transcendental `ℏ`
  (`NonResonantInt.nonResonant_smul_intMatrix`).
* `pentagon_blocks`: Drinfeld's pentagon `Φ^{234} Φ^{1,23,4} Φ^{123} = Φ^{1,2,34} Φ^{12,3,4}` for
  the block residues of any four disjoint blocks. This is the identity behind Mathlib's
  `MonoidalCategory.pentagon` for `α_{X,Y,Z} = Φ(ℏ t_{X,Y}, ℏ t_{Y,Z})`.

Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S2)

Archimedean step: T2 pentagon_blocks (the KZ associator evaluated on block residues; the
hexagon `hexagon_blocks` is the same evaluation). The block Casimirs, the pure-braid relations
`blockRes_rel` and integrality are algebraic and live in `QOU/BraidsAndKnots/BlockResiduesAlgebra.lean`
(bean `qou-tnz5`).
-/



namespace QOU.KZ.BlockResidues

open QOU.KZ.FuchsianFormal QOU.KZ.GLnResidues QOU.KZ.KZ4

section Blocks

variable (n : ℕ) {L : Type*} [Fintype L] [DecidableEq L]

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable {n}

/-- `ℏ M` is non-resonant for an integer matrix `M` and transcendental `ℏ`. -/
theorem nonResonant_cast {c : ℂ} (hc : Transcendental ℚ c) (M : Matrix (L → Fin n)
    (L → Fin n) ℤ) : NonResonant (c • (Int.castRingHom ℂ).mapMatrix M) :=
  NonResonantInt.nonResonant_smul_intMatrix M c hc

variable {c : ℂ} (hc : Transcendental ℚ c) (B : Blocks L)
include hc

theorem nr12 : NonResonant (blockRes n c B).t12 := by
  simp only [blockRes, tB_intCast]; exact nonResonant_cast hc _
theorem nr23 : NonResonant (blockRes n c B).t23 := by
  simp only [blockRes, tB_intCast]; exact nonResonant_cast hc _
theorem nr34 : NonResonant (blockRes n c B).t34 := by
  simp only [blockRes, tB_intCast]; exact nonResonant_cast hc _
theorem nr123 : NonResonant (blockRes n c B).T123 := by
  simp only [Res.T123, blockRes, tB_intCast, ← smul_add, ← map_add]; exact nonResonant_cast hc _
theorem nr234 : NonResonant (blockRes n c B).T234 := by
  simp only [Res.T234, blockRes, tB_intCast, ← smul_add, ← map_add]; exact nonResonant_cast hc _
theorem nr1213 : NonResonant ((blockRes n c B).t12 + (blockRes n c B).t13) := by
  simp only [blockRes, tB_intCast, ← smul_add, ← map_add]; exact nonResonant_cast hc _
theorem nr2434 : NonResonant ((blockRes n c B).t24 + (blockRes n c B).t34) := by
  simp only [blockRes, tB_intCast, ← smul_add, ← map_add]; exact nonResonant_cast hc _
theorem nr2324 : NonResonant ((blockRes n c B).t23 + (blockRes n c B).t24) := by
  simp only [blockRes, tB_intCast, ← smul_add, ← map_add]; exact nonResonant_cast hc _
theorem nr1323 : NonResonant ((blockRes n c B).t13 + (blockRes n c B).t23) := by
  simp only [blockRes, tB_intCast, ← smul_add, ← map_add]; exact nonResonant_cast hc _

/-- **The pentagon for every four-block partition of `V^{⊗N}`**, `ℏ` transcendental:
`Φ^{234} Φ^{1,23,4} Φ^{123} = Φ^{1,2,34} Φ^{12,3,4}` with `t_{ab} = ℏ t_{X_a, X_b}`. -/
theorem pentagon_blocks :
    KZPentagon.Φ (blockRes n c B).t23 (blockRes n c B).t34 (nr23 hc B) (nr34 hc B) *
      KZPentagon.Φ ((blockRes n c B).t12 + (blockRes n c B).t13)
        ((blockRes n c B).t24 + (blockRes n c B).t34) (nr1213 hc B) (nr2434 hc B) *
      KZPentagon.Φ (blockRes n c B).t12 (blockRes n c B).t23 (nr12 hc B) (nr23 hc B) =
    KZPentagon.Φ (blockRes n c B).t12 ((blockRes n c B).t23 + (blockRes n c B).t24)
        (nr12 hc B) (nr2324 hc B) *
      KZPentagon.Φ ((blockRes n c B).t13 + (blockRes n c B).t23) (blockRes n c B).t34
        (nr1323 hc B) (nr34 hc B) :=
  KZShiftPhi.pentagon_drinfeld _ (blockRes_rel n c B) _ _ _ (nr123 hc B) (nr234 hc B) _ _ _ _

end Blocks

/-! ### The hexagon for three blocks -/

section Hexagon

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable {n : ℕ} {L : Type*} [Fintype L] [DecidableEq L] {c : ℂ}

/-- **The central hexagon for three disjoint blocks**, `ℏ` transcendental. With
`t_{ab} = t_{X_a, X_b}` and `T = t₁₂ + t₂₃ + t₁₃`:
`e^{−iπℏt₁₂} Φ(ℏt₁₃, ℏt₁₂) e^{−iπℏt₁₃} Φ(ℏt₂₃, ℏt₁₃) e^{−iπℏt₂₃} Φ(ℏt₁₂, ℏt₂₃) = e^{−iπℏT}`. -/
theorem hexagon_blocks (hc : Transcendental ℚ c) {X1 X2 X3 : Finset L}
    (d12 : Disjoint X1 X2) (d13 : Disjoint X1 X3) (d23 : Disjoint X2 X3) :
    KZHexagon.eπ (c • tB ℂ n X1 X2) *
      KZPentagon.Φ (c • tB ℂ n X1 X3) (c • tB ℂ n X1 X2)
        (by rw [tB_intCast]; exact nonResonant_cast hc _)
        (by rw [tB_intCast]; exact nonResonant_cast hc _) *
      KZHexagon.eπ (c • tB ℂ n X1 X3) *
      KZPentagon.Φ (c • tB ℂ n X2 X3) (c • tB ℂ n X1 X3)
        (by rw [tB_intCast]; exact nonResonant_cast hc _)
        (by rw [tB_intCast]; exact nonResonant_cast hc _) *
      KZHexagon.eπ (c • tB ℂ n X2 X3) *
      KZPentagon.Φ (c • tB ℂ n X1 X2) (c • tB ℂ n X2 X3)
        (by rw [tB_intCast]; exact nonResonant_cast hc _)
        (by rw [tB_intCast]; exact nonResonant_cast hc _) =
    KZHexagon.eπ (c • tB ℂ n X1 X2 + c • tB ℂ n X2 X3 + c • tB ℂ n X1 X3) := by
  have nm := @not_mem_of_disjoint L
  have smc : ∀ {x y : Matrix (L → Fin n) (L → Fin n) ℂ}, Commute x y →
      Commute (c • x) (c • y) := fun h => (h.smul_left c).smul_right c
  -- `A = ℏt₁₂` commutes with `ℏ(t₁₃ + t₂₃) = ℏ t_{X₁ ∪ X₂, X₃}`
  have cA : Commute (c • tB ℂ n X1 X2) (c • tB ℂ n X2 X3 + c • tB ℂ n X1 X3) := by
    rw [← smul_add, add_comm, ← tB_union_left d12]
    exact smc (commute_tB_tB (fun a ha b hb => by simp [ha, hb])
      (fun a ha b hb => by simp [nm d13 ha, nm d23 hb]))
  have cB : Commute (c • tB ℂ n X2 X3) (c • tB ℂ n X1 X2 + c • tB ℂ n X1 X3) := by
    rw [← smul_add, ← tB_union_right d23]
    exact smc (commute_tB_tB (fun a ha b hb => by simp [nm d12.symm ha, nm d13.symm hb])
      (fun a ha b hb => by simp [ha, hb]))
  have cC : Commute (c • tB ℂ n X1 X3) (c • tB ℂ n X1 X2 + c • tB ℂ n X2 X3) := by
    rw [← smul_add, tB_comm X1 X2, ← tB_union_right d13]
    exact smc (commute_tB_tB (fun a ha b hb => by simp [nm d12 ha, nm d23.symm hb])
      (fun a ha b hb => by simp [ha, hb]))
  have h := KZHexagonCentral.hexagon_central (c • tB ℂ n X1 X2) (c • tB ℂ n X2 X3)
    (c • tB ℂ n X1 X3) (by rw [tB_intCast]; exact nonResonant_cast hc _)
    (by rw [tB_intCast]; exact nonResonant_cast hc _)
    (by rw [tB_intCast]; exact nonResonant_cast hc _)
    (by
      have e : -(c • tB ℂ n X1 X2) - c • tB ℂ n X2 X3 =
          c • (Int.castRingHom ℂ).mapMatrix (-(tBZ n X1 X2 + tBZ n X2 X3)) := by
        rw [tB_intCast, tB_intCast, map_neg, map_add, smul_neg, smul_add]; abel
      rw [e]; exact nonResonant_cast hc _)
    (by rw [add_assoc]; exact ((Commute.refl _).add_right cA).symm)
    (by rw [add_comm (c • tB ℂ n X1 X2), add_assoc]; exact ((Commute.refl _).add_right cB).symm)
    (by rw [add_comm _ (c • tB ℂ n X1 X3)]; exact ((Commute.refl _).add_right cC).symm)
  exact h

end Hexagon

end QOU.KZ.BlockResidues


