import CompactQuantumMetrics.OqSLSector
import MathlibExt.CorepTower

/-!
# `O_q(SL_k)` as a factor of a product of Hopf algebras

`spanned_strand`: over a field in which no `q`-integer is zero, `O_q(SL_k)`, `k ≥ 1`, with the strand as its one
generator, satisfies `Spanned`. So `Spanned.tensor` gives generation and scalar endomorphisms for every finite product of such
algebras and group algebras.
-/

set_option autoImplicit false

universe u

namespace QOU.AlgebraicSubstrate.OqMat

open MathlibExt.HopfIntegral MathlibExt.ForceOfAStrand

theorem spanned_strand {K : Type u} [CommRing K] {q : Kˣ} (hK : IsField K) (h : QIntNeZero q) {k : ℕ} (hk : 1 ≤ k) :
    Spanned (K := K) (H := OqSL K q k) fun _ _ _ f S => Generated S ((strandCorep q k).map f).obj where
  exists_integral := (existsUnique_isIntegral hK h hk).exists
  exists_family := ⟨ULift ℕ, fun M => WordTower.W k M.down, fun _ => inferInstance, fun _ => inferInstance,
    fun M => strandPow q k M.down, top_le_iff.1 (span_strandPow.symm.le.trans (Submodule.span_mono (by
      rintro _ ⟨M, i, j, rfl⟩; exact ⟨⟨M⟩, i, j, rfl⟩))), fun M => splits_strandPow hK h hk _,
    fun _ _ _ f _ hS M => generated_strandPow f hS M.down⟩

end QOU.AlgebraicSubstrate.OqMat
