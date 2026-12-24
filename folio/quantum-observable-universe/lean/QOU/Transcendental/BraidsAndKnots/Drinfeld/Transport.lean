import QOU.Transcendental.BraidsAndKnots.Drinfeld.Assoc
import QOU.Transcendental.BraidsAndKnots.KZIntertwine
import QOU.BraidsAndKnots.NonResonantInt

/-!
# Transporting `ΦB` along reindexing and whiskering

Stage S2 of bean `qou-zoyv`.

* `reidx_ΦB`: `reidx e · Φ(ℏt_{S,T}, ℏt_{T,U}) = Φ(ℏt_{eS,eT}, ℏt_{eT,eU}) · reidx e`, from
  `KZIntertwine.Φ_intertwine`. The block-diagonal residues are integer matrices, hence
  non-resonant for transcendental `ℏ`.
* `kron_ΦB_one`, `one_kron_ΦB`: whiskering maps `ΦB` to `ΦB` of the mapped blocks.
* `kron_reidx_one`, `one_kron_reidx`: whiskering a reindexing is a reindexing.

Sorry-free.

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S2)

`kron_reidx_one`, `one_kron_reidx` are algebraic and live in
`QOU/BraidsAndKnots/Drinfeld/LegBlocks.lean` (bean `qou-tnz5`).
-/

noncomputable section

namespace QOU.KZ.Drinfeld

open Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues QOU.KZ.DrinfeldAssociator

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable (Ψ : Associator.{0}) {c : ℂ} (hc : Transcendental ℚ c)
include Ψ hc

variable {L L' : Type} [Fintype L] [DecidableEq L] [Fintype L'] [DecidableEq L']

theorem nonResonant_fromBlocks_tB (S T : Finset L) (S' T' : Finset L') :
    NonResonant (Matrix.fromBlocks (c • tB ℂ 2 S T) 0 0 (c • tB ℂ 2 S' T')) := by
  have e : Matrix.fromBlocks (c • tB ℂ 2 S T) 0 0 (c • tB ℂ 2 S' T') =
      c • (Matrix.fromBlocks (tBZ 2 S T) 0 0 (tBZ 2 S' T')).map (Int.cast : ℤ → ℂ) := by
    rw [tB_intCast, tB_intCast]
    ext (i | i) (j | j) <;> simp [RingHom.mapMatrix_apply]
  rw [e]
  exact NonResonantInt.nonResonant_smul_intMatrix _ c hc

theorem reidx_ΦB (e : L ≃ L') (S T U : Finset L) :
    reidx e * ΦB Ψ hc S T U =
      ΦB Ψ hc (S.map e.toEmbedding) (T.map e.toEmbedding) (U.map e.toEmbedding) * reidx e :=
  Ψ.ΦN_intertwine _ _ _ _ (reidx e)
    (by rw [Matrix.mul_smul, Matrix.smul_mul, reidx_tB])
    (by rw [Matrix.mul_smul, Matrix.smul_mul, reidx_tB])
    _ _ _ _ (nonResonant_fromBlocks_tB Ψ hc _ _ _ _) (nonResonant_fromBlocks_tB Ψ hc _ _ _ _)

theorem ΦB_congr {S T U S' T' U' : Finset L} (h1 : S = S') (h2 : T = T') (h3 : U = U') :
    ΦB Ψ hc S T U = ΦB Ψ hc S' T' U' := by
  subst h1 h2 h3; rfl

theorem kron_ΦB_one (S T U : Finset L) :
    kron (ΦB Ψ hc S T U) (1 : EndL L') =
      ΦB Ψ hc (S.map Function.Embedding.inl) (T.map Function.Embedding.inl)
        (U.map Function.Embedding.inl) := by
  unfold ΦB
  rw [kron_Φ_one Ψ _ _ _ _ (by rw [kron_smul_left, kron_tB_one]; exact nonResonant_tB Ψ hc _ _)
    (by rw [kron_smul_left, kron_tB_one]; exact nonResonant_tB Ψ hc _ _)]
  exact Ψ.ΦN_congr (by rw [kron_smul_left, kron_tB_one])
    (by rw [kron_smul_left, kron_tB_one]) _ _ _ _

theorem one_kron_ΦB (S T U : Finset L') :
    kron (1 : EndL L) (ΦB Ψ hc S T U) =
      ΦB Ψ hc (S.map Function.Embedding.inr) (T.map Function.Embedding.inr)
        (U.map Function.Embedding.inr) := by
  unfold ΦB
  rw [one_kron_Φ Ψ _ _ _ _ (by rw [kron_smul_right, one_kron_tB]; exact nonResonant_tB Ψ hc _ _)
    (by rw [kron_smul_right, one_kron_tB]; exact nonResonant_tB Ψ hc _ _)]
  exact Ψ.ΦN_congr (by rw [kron_smul_right, one_kron_tB])
    (by rw [kron_smul_right, one_kron_tB]) _ _ _ _

end QOU.KZ.Drinfeld
