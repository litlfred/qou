import MathlibExt.MayerVietorisEuler
import MathlibExt.EulerCharFinite

/-!
# Mayer–Vietoris with finite homology

For two sieves `A`, `B` of an affine simplicial set `Y` that cover it in the Lebesgue sense, if
`A`, `B` and `A ∩ B` have finite homology bounded by `N`, then so does `Y`, with bound `N + 1`,
and `χ(Y) = χ(A) + χ(B) − χ(A ∩ B)` (`mayerVietoris_finite`). With no simplices at all the
homology is `0` (`empty`). Finiteness of `Y` is not assumed
here, unlike in `MathlibExt.MayerVietorisEuler.eulerChar_mayerVietoris`: it follows from the long
exact sequence (`MathlibExt.EulerCharFinite.ShortExact.finLen₃`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.MayerVietorisFinite

open CategoryTheory MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains
  MathlibExt.MayerVietorisChains MathlibExt.EulerCharExactSequence MathlibExt.EulerCharFinite
  MathlibExt.MayerVietorisEuler

universe u

variable {k : Type u} [CommRing k] {Y : AffineSimplicial.{u}}

theorem finLen_prod (A B : Sieve Y) (hA : FinLen (onSetCpx k A).cpx)
    (hB : FinLen (onSetCpx k B).cpx) : FinLen (prodCpx k A B) := fun n =>
  haveI : ∀ n, IsNoetherian k ((onSetCpx k A).cpx.homology n) := fun n => (hA n).1
  haveI : ∀ n, IsArtinian k ((onSetCpx k A).cpx.homology n) := fun n => (hA n).2
  haveI : ∀ n, IsNoetherian k ((onSetCpx k B).cpx.homology n) := fun n => (hB n).1
  haveI : ∀ n, IsArtinian k ((onSetCpx k B).cpx.homology n) := fun n => (hB n).2
  ⟨homology_isNoetherian A B n, homology_isArtinian A B n⟩

theorem bdd_prod (A B : Sieve Y) (hA : FinLen (onSetCpx k A).cpx)
    (hB : FinLen (onSetCpx k B).cpx) {N : ℕ} (bA : Bdd (onSetCpx k A).cpx N)
    (bB : Bdd (onSetCpx k B).cpx N) : Bdd (prodCpx k A B) N := fun n hn => by
  haveI : IsNoetherian k ((prodSC k A B).X₁.homology n) := (hA n).1
  haveI : IsArtinian k ((prodSC k A B).X₁.homology n) := (hA n).2
  haveI : IsNoetherian k ((prodSC k A B).X₂.homology n) := (finLen_prod A B hA hB n).1
  haveI : IsArtinian k ((prodSC k A B).X₂.homology n) := (finLen_prod A B hA hB n).2
  haveI : IsNoetherian k ((prodCpx k A B).homology n) := (finLen_prod A B hA hB n).1
  haveI : IsArtinian k ((prodCpx k A B).homology n) := (finLen_prod A B hA hB n).2
  haveI : IsNoetherian k ((onSetCpx k A).cpx.homology n) := (hA n).1
  haveI : IsArtinian k ((onSetCpx k A).cpx.homology n) := (hA n).2
  haveI : IsNoetherian k ((onSetCpx k B).cpx.homology n) := (hB n).1
  haveI : IsArtinian k ((onSetCpx k B).cpx.homology n) := (hB n).2
  haveI : IsNoetherian k ((prodSC k A B).X₃.homology n) := (hB n).1
  haveI : IsArtinian k ((prodSC k A B).X₃.homology n) := (hB n).2
  exact len_eq_zero_of_exact (HomologicalComplex.homologyMap (prodSC k A B).f n).hom
    (HomologicalComplex.homologyMap (prodSC k A B).g n).hom
    ((ShortComplex.moduleCat_exact_iff_range_eq_ker _).1
      ((prodSC_shortExact A B).homology_exact₂ n)) (bA n hn) (bB n hn)

/-- With no simplices the homology is `0`: finite, bounded by `0`, of Euler characteristic `0`. -/
theorem empty (hY : ∀ n, IsEmpty (Y.S n)) :
    FinLen (fullCpx k Y) ∧ Bdd (fullCpx k Y) 0 ∧ ∀ M, eulerChar (fullCpx k Y) M = 0 := by
  have hz : ∀ n, Subsingleton ((fullCpx k Y).homology n) := fun n =>
    haveI := hY n
    (ModuleCat.isZero_iff_subsingleton).1 (ShortComplex.isZero_homology_of_isZero_X₂ _
      ((ModuleCat.isZero_iff_subsingleton).2 (inferInstanceAs (Subsingleton (Y.S n →₀ k)))))
  have hl : ∀ n, len (k := k) ((fullCpx k Y).homology n) = 0 := fun n => by
    haveI := hz n
    simp [len, Module.length_eq_zero]
  refine ⟨fun n => ?_, fun n _ => hl n, fun M => ?_⟩
  · haveI := hz n
    exact ⟨inferInstance, inferInstance⟩
  · simp [eulerChar, hl]

/-- **Mayer–Vietoris with finite homology.** -/
theorem mayerVietoris_finite (A B : Sieve Y)
    (hL : ∀ {n : ℕ} (σ : Y.S n), ∃ r, Leb (A.sup B) σ r)
    (hA : FinLen (onSetCpx k A).cpx) (hB : FinLen (onSetCpx k B).cpx)
    (hAB : FinLen (onSetCpx k (A.inf B)).cpx) {N : ℕ} (bA : Bdd (onSetCpx k A).cpx N)
    (bB : Bdd (onSetCpx k B).cpx N) (bAB : Bdd (onSetCpx k (A.inf B)).cpx N) :
    FinLen (fullCpx k Y) ∧ Bdd (fullCpx k Y) (N + 1) ∧ ∀ M, N + 1 ≤ M →
      eulerChar (fullCpx k Y) M = eulerChar (onSetCpx k A).cpx M +
        eulerChar (onSetCpx k B).cpx M - eulerChar (onSetCpx k (A.inf B)).cpx M := by
  let e : HomotopyEquiv (smallCpx k A B).cpx (fullCpx k Y) := smallHomotopyEquiv hL
  have hS := mv_shortExact (k := k) A B
  have h₃ : FinLen (smallCpx k A B).cpx := ShortExact.finLen₃ hS hAB (finLen_prod A B hA hB)
  have b₃ : Bdd (smallCpx k A B).cpx (N + 1) :=
    ShortExact.bdd₃ hS hAB (finLen_prod A B hA hB) bAB (bdd_prod A B hA hB bA bB)
  have hY := h₃.of_homotopyEquiv e
  have bY := b₃.of_homotopyEquiv e
  refine ⟨hY, bY, fun M hM => ?_⟩
  haveI : ∀ n, IsNoetherian k ((onSetCpx k A).cpx.homology n) := fun n => (hA n).1
  haveI : ∀ n, IsArtinian k ((onSetCpx k A).cpx.homology n) := fun n => (hA n).2
  haveI : ∀ n, IsNoetherian k ((onSetCpx k B).cpx.homology n) := fun n => (hB n).1
  haveI : ∀ n, IsArtinian k ((onSetCpx k B).cpx.homology n) := fun n => (hB n).2
  haveI : ∀ n, IsNoetherian k ((onSetCpx k (A.inf B)).cpx.homology n) := fun n => (hAB n).1
  haveI : ∀ n, IsArtinian k ((onSetCpx k (A.inf B)).cpx.homology n) := fun n => (hAB n).2
  haveI : ∀ n, IsNoetherian k ((fullCpx k Y).homology n) := fun n => (hY n).1
  haveI : ∀ n, IsArtinian k ((fullCpx k Y).homology n) := fun n => (hY n).2
  exact eulerChar_mayerVietoris A B hL M (bB.mono (by omega)) (bY.mono hM)

end MathlibExt.MayerVietorisFinite

end
