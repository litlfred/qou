import QOU.LiftingDescent.FormalGroupLaw
import QOU.LiftingDescent.PBWFormalGroup
import MathlibExt.SplayPoisson
import Leitner2005.DistPresentation

/-!
# Non-commutative formal groups in positive characteristic

Lean names for the definitions and main theorems of F. Leitner, *Non-Commutative Formal Groups in
Positive Characteristic*, arXiv:math/0602138 (`library/arxiv-math-0602138v1`), the owner's source
for `[leitner2005]`. The foundational constructions live in `QOU.FormalGroups`, `QOU.FormalGroups.PBW`,
`UGB.GrobnerShirshov`, and `Leitner2005.DistPresentation`; this file exposes them under the names
referenced by the `leitner2005-formal-groups` chapter blocks.

| Chapter block | Paper | Declaration |
|---|---|---|
| `def:commutative-formal-group` | §2, formal group; commutative | `CommutativeFormalGroup` |
| `def:non-commutative-formal-group` | §2 ("non-commutative" = not necessarily commutative) | `NoncommutativeFormalGroup` |
| `def:skewed-poisson-structure` | Def. 1.1.3, Poisson structure on a splay | `SkewedPoissonStructure` |
| `def:strong-multiplicativity` | Def. 1.11, strong multiplicativity | `Leitner2005.StrongMult.IsStronglyMultiplicative` |
| `def:grobner-shirshov-basis` | Prop. 2.4 (general notion in `ugb`) | `UGB.GrobnerShirshov.NormalFormBasis`, `Leitner2005.DistPresentation.compositionDiamond_of_unit_lc` |
| `thm:grobner-shirshov-basis-exists` | Prop. 2.4 & Thm. 1.9, presentation of `Dist(G)` and PBW for splays | `dist_groebner_shirshov_presentation`, `splay_pbw_basis` |
| `thm:skew-poisson-integrates` | Thm. 3.7, `U = T / J` is `Dist(G)` of a formal group `G` | `IntegrationQuotient`, `integration_commutator`, `skew_poisson_integrates` |

The paper works over a field of characteristic `p` throughout; all formalizations here hold
division-free over a general commutative ring `R`.

-- Ref: [leitner2006] F. Leitner, arXiv:math/0602138, Thm. 1.9, Prop. 2.4, Thm. 3.7.
-/

namespace Leitner2005

open QOU.FormalGroups QOU.FormalGroups.PBW
open UGB.GrobnerShirshov QOU.GrobnerShirshov UGB.GrobnerShirshov.Diamond QOU.GrobnerShirshov.Diamond QOU.GrobnerShirshov.BlockSplay
open LinearAlgebra TensorProduct

/-- A formal group law over `R` of dimension `ι` (§2 of arXiv:math/0602138). "Non-commutative"
means not necessarily commutative, as in the paper. -/
abbrev NoncommutativeFormalGroup (R : Type*) [CommRing R] (ι : Type*) [Finite ι] : Type _ :=
  FormalGroupLaw R ι

/-- A commutative formal group law: `F(X, Y) = F(Y, X)`. -/
abbrev CommutativeFormalGroup (R : Type*) [CommRing R] (ι : Type*) [Finite ι] : Type _ :=
  {G : FormalGroupLaw R ι // G.IsComm}

/-- Def. 1.1.3 of arXiv:math/0602138: a Poisson structure on the splay of commutative algebras
`Aᵢ`, i.e. a skew-symmetric bi-derivation with Jacobi identity on the free product `∐ᵢ Aᵢ`
that vanishes on each `Aᵢ`. -/
abbrev SkewedPoissonStructure (R : Type*) [CommRing R] {I : Type*} [DecidableEq I]
    (A : I → Type*) [∀ i, CommRing (A i)] [∀ i, Algebra R (A i)] : Type _ :=
  SplayPoisson R A

/-- Thm. 3.7 of arXiv:math/0602138, the construction: the quotient `U = T / J` of the splay
algebra by `J = (fg − gf − π(f, g))`. -/
abbrev IntegrationQuotient (R : Type*) [CommRing R] {I : Type*} [DecidableEq I]
    (A : I → Type*) [∀ i, CommRing (A i)] [∀ i, Algebra R (A i)]
    (π : SkewedPoissonStructure R A) : Type _ :=
  QOU.FormalGroups.IntegrationQuotient π.toPoissonStructure

/-- In `U = T / J` the bracket becomes the commutator. -/
theorem integration_commutator {R : Type*} [CommRing R] {I : Type*} [DecidableEq I]
    {A : I → Type*} [∀ i, CommRing (A i)] [∀ i, Algebra R (A i)]
    (π : SkewedPoissonStructure R A) (f g : SplayAlgebra R A) :
    integrationMk π.toPoissonStructure f * integrationMk π.toPoissonStructure g -
        integrationMk π.toPoissonStructure g * integrationMk π.toPoissonStructure f =
      integrationMk π.toPoissonStructure (π.toPoissonStructure.bracket f g) :=
  integrationMk_commutator _ f g

/-- **Theorem 1.9 of arXiv:math/0602138 (PBW theorem for strongly filtered splays)**: for a splay
`T = ∐ᵢ Aᵢ` of commutative `R`-algebras with filtration-compatible bases `bᵢ` and a strongly
filtered splay Poisson structure `ρ`, the ordered monomials form an `R`-module basis of the
integration quotient `U = T / (fg − gf − ρ(f, g))`. -/
theorem splay_pbw_basis {R : Type*} [CommRing R] [Nontrivial R] [DecidableEq R]
    {I : Type*} [DecidableEq I] [LinearOrder I]
    {A : I → Type*} [∀ i, CommRing (A i)] [∀ i, Algebra R (A i)]
    {L : I → Type*} [∀ i, DecidableEq (L i)] [Nonempty (Σ i, L i)]
    (b : ∀ i, Module.Basis (Option (L i)) R (A i))
    (wtL : ∀ i, L i → ℕ)
    {β : Type*} [LinearOrder β] [WellFoundedLT β] (rank : (Σ i, L i) → β)
    (rank_inj : Function.Injective rank)
    (π : (Σ i, L i) → (Σ i, L i) → MA (Σ i, L i) R)
    (hshort : ∀ i (x y o : L i), (b i).repr (b i (some x) * b i (some y)) (some o) ≠ 0 →
      wtL i o ≤ wtL i x + wtL i y)
    (hmono : ∀ a c : Σ i, L i, c.1 < a.1 → rank c < rank a)
    (hπwt : ∀ a c : Σ i, L i, c.1 < a.1 → ∀ p ∈ (π a c).support,
      wsum (splayWt wtL) (FreeMonoid.toList p) < splayWt wtL a + splayWt wtL c)
    (hb1 : ∀ i, b i none = 1)
    (ρ : SkewedPoissonStructure R A)
    (hπ : ∀ a c : Σ i, L i, c.1 < a.1 →
      qT b (π a c) = ρ.toPoissonStructure.bracket (letter b a) (letter b c)) :
    ∃ B : Module.Basis
        {m : Monomial (Σ i, L i) //
          NormalFormMonomial (weightedOrderWF (splayWt wtL) rank rank_inj)
            (splayFD b wtL rank rank_inj π hshort hmono hπwt hb1).quad.sys m}
        R (IntegrationQuotient R A ρ),
      ∀ m, B m = integrationMk ρ.toPoissonStructure (qT b (ofW m.val)) :=
  splay_integrationBasis b wtL rank rank_inj π hshort hmono hπwt hb1 ρ hπ

/-- **Proposition 2.4 of arXiv:math/0602138 (Gröbner–Shirshov basis and presentation of
`Dist(G)`)**: for a formal group law `G : FormalGroupLaw R ι`, any filtered `p`-power presentation
data `P` whose `p`-restricted normal-form monomials map to a multiplicative basis of `Dist(G)`
(`DistConvAlg G`) yields a Gröbner–Shirshov basis `Σ = {f_η, g_{η,ζ}}`, a normal-form basis of
`QuotAlg P.sys`, and an `R`-algebra isomorphism `TX / I ≃ₐ[R] DistConvAlg G`. -/
theorem dist_groebner_shirshov_presentation
    {R : Type*} [CommRing R] [Nontrivial R] [DecidableEq R]
    {ι : Type*} [Finite ι] (G : NoncommutativeFormalGroup R ι)
    {X : Type*} [DecidableEq X] {β : Type*} [LinearOrder β] [WellFoundedLT β]
    (P : DistPresentation.DistPresentationData X R β)
    (gen : X → DistPresentation.DistConvAlg G)
    (hpow : ∀ η, DistPresentation.DistPresentationData.evalMA R gen (ofW (List.replicate P.p η)) =
      DistPresentation.DistPresentationData.evalMA R gen (P.Fpow η))
    (hcomm : ∀ η ζ, P.rank ζ < P.rank η →
      DistPresentation.DistPresentationData.evalMA R gen (ofW [η, ζ]) =
        DistPresentation.DistPresentationData.evalMA R gen (ofW [ζ, η] + P.πtilde η ζ))
    (B : Module.Basis {m : Monomial X // NormalFormMonomial P.ord P.sys m}
      R (DistPresentation.DistConvAlg G))
    (hB : ∀ m, B m = DistPresentation.DistPresentationData.evalMA R gen (ofW m.val)) :
    NormalFormBasis P.ord P.sys ∧
      IsGrobnerShirshovBasis X R P.ord P.sys ∧
      Nonempty (P.PresentedAlg ≃ₐ[R] DistPresentation.DistConvAlg G) :=
  DistPresentation.DistConvAlg.dist_formalGroup_gs_presentation G P gen hpow hcomm B hB

/-- **Theorem 3.7 of arXiv:math/0602138 (Integration of a strongly multiplicative skewed Poisson
structure)**: for a splay `T = ∐ᵢ Aᵢ` of divided-power commutative bialgebras equipped with a
strongly filtered, strongly multiplicative counit-preserving Poisson structure `ρ`, the quotient
`U = T / (fg − gf − ρ(f, g))` has PBW basis `δ^J = ∏_{i increasing} [ιᵢ bᵢ(Jᵢ)]` and carries a
formal group law `G : FormalGroupLaw R I` whose Cartier series is `G.F` and whose convolution `conv G`
is the multiplication of `U`. -/
theorem skew_poisson_integrates {R : Type*} [CommRing R] [Nontrivial R] [DecidableEq R]
    {I : Type*} [DecidableEq I] [LinearOrder I] [Fintype I] [Nonempty I]
    {A : I → Type*} [∀ i, CommRing (A i)] [∀ i, Bialgebra R (A i)]
    (b : ∀ i, Module.Basis (Option ℕ+) R (A i))
    (wtL : ∀ _ : I, ℕ+ → ℕ)
    {β : Type*} [LinearOrder β] [WellFoundedLT β] (rank : (Σ _ : I, ℕ+) → β)
    (rank_inj : Function.Injective rank)
    (π : (Σ _ : I, ℕ+) → (Σ _ : I, ℕ+) → MA (Σ _ : I, ℕ+) R)
    (hshort : ∀ i (x y o : ℕ+), (b i).repr (b i (some x) * b i (some y)) (some o) ≠ 0 →
      wtL i o ≤ wtL i x + wtL i y)
    (hmono : ∀ a c : Σ _ : I, ℕ+, c.1 < a.1 → rank c < rank a)
    (hπwt : ∀ a c : Σ _ : I, ℕ+, c.1 < a.1 → ∀ p ∈ (π a c).support,
      wsum (splayWt wtL) (FreeMonoid.toList p) < splayWt wtL a + splayWt wtL c)
    (hb1 : ∀ i, b i none = 1)
    (hcomul : ∀ i n, Coalgebra.comul (R := R) (b i (optOf n)) =
      ∑ p ∈ Finset.antidiagonal n, b i (optOf p.1) ⊗ₜ[R] b i (optOf p.2))
    (ρ : SkewedPoissonStructure R A)
    (hπ : ∀ a c : Σ _ : I, ℕ+, c.1 < a.1 →
      qT b (π a c) = ρ.toPoissonStructure.bracket (letter b a) (letter b c))
    (hΔ : IsStronglyMultiplicative (opMul R _) (splayComul R A).toLinearMap
      ρ.toPoissonStructure.bracket)
    (hε : ∀ f g, splayCounit R A (ρ.toPoissonStructure.bracket f g) = 0) :
    ∃ (B : Module.Basis (I →₀ ℕ) R (IntegrationQuotient R A ρ)),
      (∀ J, B J = QOU.FormalGroups.orderedMono (divPow b ρ) allIdx J) ∧
      letI := quotBialgebra ρ.toPoissonStructure hΔ hε
      ∃ G : NoncommutativeFormalGroup R I, G.F = cartierF B ∧
        (∀ u v, B.repr (u * v) = conv G (B.repr u) (B.repr v)) ∧ B.repr 1 = one :=
  formalGroup_of_splay b wtL rank rank_inj π hshort hmono hπwt hb1 hcomul ρ hπ hΔ hε

end Leitner2005
