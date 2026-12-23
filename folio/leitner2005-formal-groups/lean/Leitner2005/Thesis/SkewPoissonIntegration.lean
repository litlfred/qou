import Leitner2005.Thesis.FreeProductRigidity
import Leitner2005.Thesis.LazardTheorem
import Leitner2005.Thesis.DistAffineTorsion
import Leitner2005.Thesis.DistFiltration

/-!
# Integration of skewed Poisson structures, over commutative rings

* `dist_eq_zero_of_stronglyFiltered`: a strongly filtered Poisson structure on the free product of
  the `Dist(Hᵢ)` vanishes, for commutative formal group laws `Hᵢ` of any dimensions.
* `skew_poisson_integration`: Proposition 6.2.13 for one-dimensional laws over a commutative ring
  of characteristic `p`, together with that vanishing.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Prop. 6.2.13.
-- Ref: [leitner2006] F. Leitner, arXiv:math/0602138, Thm. 3.7.
-/

namespace Leitner2005.Thesis.SkewPoissonIntegration

open FormalGroups FormalGroups.PBW Leitner2005.Thesis.FreeProductRigidity Leitner2005.DistPresentation Leitner2005.Thesis.DistFiltration

noncomputable section

section Dist

variable {R : Type*} [CommRing R]

/-- `Dist(H)` of a commutative formal group law, as a commutative ring. -/
def CommDist {κ : Type*} [Finite κ] (H : FormalGroupLaw R κ) (_ : H.IsComm) : Type _ :=
  DistConvAlg H

variable {κ : Type*} [Finite κ] (H : FormalGroupLaw R κ) (hc : H.IsComm)

instance : CommRing (CommDist H hc) :=
  { (inferInstance : Ring (DistConvAlg H)) with
    mul_comm := fun x y => DistAffineTorsion.conv_comm_of_isComm hc x y }

instance : Algebra R (CommDist H hc) := inferInstanceAs (Algebra R (DistConvAlg H))

/-- Non-zero multi-indices; with the unit `δ₀ = 1` these index the basis `δ_I` of `Dist(H)`. -/
abbrev PosIdx (κ : Type*) := {I : κ →₀ ℕ // I ≠ 0}

/-- The basis `δ_I` of `Dist(H)`, with `none` for the unit `δ₀`. -/
def distBasis [DecidableEq (κ →₀ ℕ)] : Module.Basis (Option (PosIdx κ)) R (CommDist H hc) :=
  (Finsupp.basisSingleOne (R := R) (ι := κ →₀ ℕ) : Module.Basis _ R (Dist R κ)).reindex
    (Equiv.optionSubtypeNe 0).symm

lemma distBasis_apply [DecidableEq (κ →₀ ℕ)] (o : Option (PosIdx κ)) :
    distBasis H hc o = (Finsupp.single (Equiv.optionSubtypeNe 0 o) 1 : Dist R κ) := by
  change (Finsupp.basisSingleOne.reindex _ : Module.Basis _ R (Dist R κ)) o = _
  rw [Module.Basis.reindex_apply]; simp

lemma distBasis_repr [DecidableEq (κ →₀ ℕ)] (x : CommDist H hc) (o : Option (PosIdx κ)) :
    (distBasis H hc).repr x o = (show Dist R κ from x) (Equiv.optionSubtypeNe 0 o) := by
  change (Finsupp.basisSingleOne.reindex _ : Module.Basis _ R (Dist R κ)).repr x o = _
  rw [Module.Basis.repr_reindex_apply]; rfl

/-- **The hypotheses of [leitner2006], Theorem 3.7, force the bracket to vanish.** Let the `Hᵢ` be
commutative formal group laws over a commutative ring `R`, of any dimensions, two of them of
positive dimension. A Poisson structure on the free product of the algebras `Dist(Hᵢ)` that is
strongly filtered, `π(T(m), T(n)) ⊆ T(m + n - 1)`, is zero. -/
theorem dist_eq_zero_of_stronglyFiltered {I : Type*} [DecidableEq I] {κ : I → Type*}
    [∀ i, Finite (κ i)] [∀ i, DecidableEq (κ i →₀ ℕ)] (H : ∀ i, FormalGroupLaw R (κ i))
    (hc : ∀ i, (H i).IsComm) {i j : I} (hij : i ≠ j) [Nonempty (κ i)] [Nonempty (κ j)]
    (π : PoissonStructure R (SplayAlgebra R fun i => CommDist (H i) (hc i)))
    (hπ : π.StronglyFiltered (splayFilt (fun i => distBasis (H i) (hc i))
      fun _ I => I.1.degree)) (f g : SplayAlgebra R fun i => CommDist (H i) (hc i)) :
    π.bracket f g = 0 := by
  obtain ⟨x⟩ := ‹Nonempty (κ i)›
  obtain ⟨y⟩ := ‹Nonempty (κ j)›
  have h1 : ∀ {l : I} (z : κ l) {n : ℕ}, n ≠ 0 → Finsupp.single z n ≠ 0 := fun z n hn =>
    Finsupp.single_ne_zero.2 hn
  refine eq_zero_of_stronglyFiltered _ _ (fun l => ?_) (fun l I => ?_) (fun l a c o ho => ?_) hij
    ⟨Finsupp.single x 1, h1 x one_ne_zero⟩ ⟨Finsupp.single x 2, h1 x two_ne_zero⟩ (by simp)
    ⟨Finsupp.single y 1, h1 y one_ne_zero⟩ π hπ f g
  · rw [distBasis_apply]; rfl
  · exact Nat.pos_of_ne_zero fun h => I.2 ((Finsupp.degree_eq_zero_iff _).1 h)
  · by_contra hlt
    refine ho ?_
    rw [distBasis_repr, distBasis_apply, distBasis_apply]
    exact conv_single_single_eq_zero (H l) (not_le.1 hlt)

end Dist

/-! ### Proposition 6.2.13 and the printed hypotheses -/

section Integration

open UGB.GrobnerShirshov UGB.GrobnerShirshov.Diamond QOU.GrobnerShirshov
  QOU.GrobnerShirshov.BlockSplay

/-- **Integration of skewed Poisson structures.** Let `R` be a commutative ring of prime
characteristic `p`, and `H = ∏ Hᵢ` a product of one-dimensional formal group laws over `R`. Suppose
that `H` is commutative, or that `R` is reduced, which implies it (Lazard).

1. A bracket `π` on the letters that is filtered, has internal symmetry, satisfies the
   Gröbner–Shirshov condition and is strongly multiplicative integrates to a formal group law `G`
   with 1-geometric coordinates and one-parameter subgroups `Hᵢ`: `Dist(G)` is the algebra
   presented by the letters, and the commutator of two letters is their bracket.
2. A bracket on the whole free product of the algebras `Dist(Kᵢ)` that is a bi-derivation and
   strongly filtered vanishes, for commutative formal group laws `Kᵢ` of any dimensions, two of
   them of positive dimension. -/
theorem skew_poisson_integration {R : Type*} [CommRing R] {p : ℕ} [hp : Fact p.Prime] [CharP R p]
    {ι : Type*} [Fintype ι] [LinearOrder ι] [Nonempty ι] {H : FormalGroupLaw R ι}
    (hH : DistProduct.IsProductLaw H) (hc : H.IsComm ∨ IsReduced R)
    {κ : ι → Type*} [∀ i, Finite (κ i)] [∀ i, DecidableEq (κ i →₀ ℕ)]
    (K : ∀ i, FormalGroupLaw R (κ i)) (hK : ∀ i, (K i).IsComm) :
    haveI : Nontrivial R := CharP.nontrivial_of_char_ne_one (R := R) hp.out.ne_one
    (∀ S : DistIntegration.SkewData (R := R) (ι := ι) p, S.IsGS H → S.IsStronglyMultiplicative H →
      ∃ G : FormalGroupLaw R ι, DistCommutativeModel.IsOneGeometric G H ∧
        ∃ e : (S.data H).PresentedAlg ≃ₐ[R] DistConvAlg G,
          (∀ x, e (S.q H (ofW [x])) = DistPresentationFull.gen G p x) ∧
          ∀ η ζ : ι × ℕ, ζ.1 < η.1 →
            DistPresentationFull.gen G p η * DistPresentationFull.gen G p ζ -
              DistPresentationFull.gen G p ζ * DistPresentationFull.gen G p η =
            DistPresentationData.evalMA R (DistPresentationFull.gen G p) (S.π η ζ)) ∧
    ∀ i j, i ≠ j → Nonempty (κ i) → Nonempty (κ j) →
      ∀ π : PoissonStructure R (SplayAlgebra R fun i => CommDist (K i) (hK i)),
        π.StronglyFiltered (splayFilt (fun i => distBasis (K i) (hK i)) fun _ I => I.1.degree) →
        ∀ f g, π.bracket f g = 0 := by
  haveI : Nontrivial R := CharP.nontrivial_of_char_ne_one (R := R) hp.out.ne_one
  refine ⟨fun S hgs hm => ?_, fun i j hij _ _ π hπ f g =>
    dist_eq_zero_of_stronglyFiltered K hK hij π hπ f g⟩
  refine DistIntegration.integration hH ?_ hm hgs
  rcases hc with hc | hc
  · exact DistAffineTorsion.conv_comm_of_isComm hc
  · exact LazardCommutativity.conv_comm_of_isProductLaw
      (LazardCommutativity.noNilpotentTorsion_of_isReduced R) hH

end Integration

end

end Leitner2005.Thesis.SkewPoissonIntegration
