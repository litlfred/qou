import Mathlib.Algebra.Algebra.Bilinear
import Mathlib.Algebra.Order.Antidiag.Finsupp
import Mathlib.Data.ENat.Basic
import Mathlib.Data.Nat.Digits.Defs
import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.LinearAlgebra.Multilinear.Basic
import Mathlib.LinearAlgebra.PiTensorProduct
import Mathlib.RingTheory.Bialgebra.Basic
import Mathlib.RingTheory.LocalRing.ResidueField.Defs
import Mathlib.RingTheory.MvPowerSeries.Basic
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Data.ENat.Monoid

/-!
# Definitions of the 2005 thesis

Lean statements of the definitions in F. C. Leitner, *Deformation Theory of Non-Commutative
Formal Groups in Positive Characteristic*, PhD dissertation, University of Arizona, 2005
(`library/leitner2005-thesis`), for the blocks of the `leitner2005-formal-groups` folio that
point here. Each declaration names the numbered item it states.

Choices made by the formalisation, each recorded in the block's `authorNotes`:

* The maps `⋆ᵢ` of a deformation (Def. 2.1.1) are `k`-bilinear maps on `A`; the thesis's
  `k[λ]/λⁿ⁺¹`-linear maps on `A[λ]/λⁿ⁺¹` are determined by these.
* A weak formal deformation (Def. 2.1.4) is given by its quotient map `q : B → A`, whose kernel
  is `λB`, rather than by a quotient ring, because `B` need not be commutative.
* The weak deformation data (Def. 2.1.5) is stated as a property of a candidate `π`: every way of
  writing the commutator as `λ • c` gives `q c = π`. When `B` has `λ`-torsion this can fail,
  which is the suspected erratum to Def. 2.1.5 in the folio.
* 1-geometricity (Def. 6.1.1) is stated for distribution bialgebras: commutative sub-bialgebras
  whose ordered products give a linear isomorphism. That the sub-bialgebras come from
  one-dimensional formal subgroups is not encoded.

Two errata are proved here: `zero_not_isStrictlyNoncommutative` (erratum E3.9, Def. 3.2.4.2
as printed excludes `⋆₁ = 0` once `X` has two elements) and
`isStrictlyNoncommutative'_zero` (the corrected Def. 6.2.4.2 admits it).

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, hdl:10150/193802.
-/

namespace Leitner2005.Thesis

open scoped TensorProduct

section Deformations

variable (k : Type*) [CommRing k] (A : Type*) [Ring A] [Algebra k A]

/-- Def. 2.1.1.1: a deformation of order `n` of `A` (a formal deformation when `n = ⊤`).
The maps `⋆ᵢ` are `k`-bilinear, `⋆₀` is the multiplication of `A`, `⋆ᵢ = 0` for `i > n`, the
product `⋆_λ = Σ λⁱ ⋆ᵢ` is associative modulo `λⁿ⁺¹` (coefficient of `λᴺ` for `N ≤ n`), and `1`
is its unit. -/
structure Deformation (n : ℕ∞) where
  /-- The coefficient maps `⋆ᵢ`. -/
  star : ℕ → A →ₗ[k] A →ₗ[k] A
  one_le : 1 ≤ n
  star_zero : star 0 = LinearMap.mul k A
  star_eq_zero : ∀ i : ℕ, n < (i : ℕ∞) → star i = 0
  assoc : ∀ N : ℕ, (N : ℕ∞) ≤ n → ∀ a b c : A,
    ∑ ij ∈ Finset.antidiagonal N, star ij.1 (star ij.2 a b) c =
      ∑ ij ∈ Finset.antidiagonal N, star ij.1 a (star ij.2 b c)
  one_star : ∀ i : ℕ, 0 < i → ∀ a : A, star i 1 a = 0
  star_one : ∀ i : ℕ, 0 < i → ∀ a : A, star i a 1 = 0

variable {k A}

/-- Def. 2.1.1.4: two deformations of order `n` are equivalent if there are `k`-linear maps
`fᵢ : A → A` with `f₀ = id` such that `f = Σ λⁱ fᵢ` satisfies `f(a ⋆_λ b) = f(a) ⋆̂_λ f(b)`
modulo `λⁿ⁺¹`. (Such an `f` is invertible modulo `λⁿ⁺¹` because `f₀ = id`.) -/
def Deformation.Equivalent {n : ℕ∞} (D E : Deformation k A n) : Prop :=
  ∃ f : ℕ → A →ₗ[k] A, f 0 = LinearMap.id ∧
    ∀ N : ℕ, (N : ℕ∞) ≤ n → ∀ a b : A,
      ∑ ij ∈ Finset.antidiagonal N, f ij.1 (D.star ij.2 a b) =
        ∑ im ∈ Finset.antidiagonal N, ∑ jl ∈ Finset.antidiagonal im.2,
          E.star im.1 (f jl.1 a) (f jl.2 b)

/-- Def. 2.1.1.5: a deformation is trivial if it is equivalent to the one with `⋆ᵢ = 0` for
`i ≥ 1`, i.e. there is `f = Σ λⁱ fᵢ`, `f₀ = id`, with `f(a ⋆_λ b) = f(a) · f(b)` mod `λⁿ⁺¹`. -/
def Deformation.IsTrivial {n : ℕ∞} (D : Deformation k A n) : Prop :=
  ∃ f : ℕ → A →ₗ[k] A, f 0 = LinearMap.id ∧
    ∀ N : ℕ, (N : ℕ∞) ≤ n → ∀ a b : A,
      ∑ ij ∈ Finset.antidiagonal N, f ij.1 (D.star ij.2 a b) =
        ∑ jl ∈ Finset.antidiagonal N, f jl.1 a * f jl.2 b

variable (k A) in
/-- Def. 2.1.2.1: the Hochschild `n`-cochains `Cⁿ(A, A) = Hom_k(A^{⊗n}, A)`, as `k`-multilinear
maps `Aⁿ → A`. -/
abbrev HochschildCochain (n : ℕ) : Type _ :=
  MultilinearMap k (fun _ : Fin n => A) A

end Deformations

section WeakDeformations

variable {k : Type*} [CommRing k] {A : Type*} [CommRing A] [Algebra k A]
  {B : Type*} [Ring B] [Algebra k B] [Algebra (PowerSeries k) B]
  [IsScalarTower k (PowerSeries k) B]

variable (A B) in
/-- Def. 2.1.4: `B`, a `k[[λ]]`-algebra, is a weak formal deformation of the commutative
`k`-algebra `A` with respect to the basis `𝒜` and the `k`-linear map `ι : A → B`:
(1) `B/λB ≅ A`, through the quotient map `q`; (2) the `ι(aᵢ)` span `B` over `k[[λ]]`;
(3) `q ∘ ι = id_A`. -/
structure WeakFormalDeformation {I : Type*} (𝒜 : Module.Basis I k A) where
  /-- The quotient map `B → B/λB ≅ A`. -/
  q : B →ₐ[k] A
  q_surjective : Function.Surjective q
  ker_q : ∀ b : B, q b = 0 ↔ ∃ c : B, b = (PowerSeries.X : PowerSeries k) • c
  /-- The `k`-linear lift `A → B`. -/
  ι : A →ₗ[k] B
  span_eq_top : Submodule.span (PowerSeries k) (Set.range fun i => ι (𝒜 i)) = ⊤
  q_ι : ∀ a : A, q (ι a) = a

/-- Def. 2.1.5: `π` is the weak deformation data of `W`, i.e.
`π(a₁, a₂) = q(λ⁻¹(ι(a₁) ⋆ ι(a₂) − ι(a₂) ⋆ ι(a₁)))`, stated as: every `c` with
`ι(a₁) ⋆ ι(a₂) − ι(a₂) ⋆ ι(a₁) = λ • c` has `q c = π(a₁, a₂)`. -/
def IsWeakDeformationData {I : Type*} {𝒜 : Module.Basis I k A} (W : WeakFormalDeformation A B 𝒜)
    (π : A →ₗ[k] A →ₗ[k] A) : Prop :=
  ∀ (a₁ a₂ : A) (c : B), W.ι a₁ * W.ι a₂ - W.ι a₂ * W.ι a₁ = (PowerSeries.X : PowerSeries k) • c →
    W.q c = π a₁ a₂

end WeakDeformations

section FirstOrderConditions

variable {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A]

/-- Def. 3.2.4.1: `⋆₁` is filtered for the increasing filtration `F` if
`⋆₁(FᵢA, FⱼA) ⊆ F_{i+j−1}A`. -/
def IsFiltered (F : ℤ → Submodule k A) (star₁ : A →ₗ[k] A →ₗ[k] A) : Prop :=
  ∀ (i j : ℤ) (a b : A), a ∈ F i → b ∈ F j → star₁ a b ∈ F (i + j - 1)

/-- Def. 3.2.4.2, as printed: `⋆₁` is strictly non-commutative with respect to `X` if
`⋆₁(a, b) = ⋆₁(b, a) → a = b` for `a, b ∈ X`. See erratum E3.9 and
`zero_not_isStrictlyNoncommutative`. -/
def IsStrictlyNoncommutative (X : Set A) (star₁ : A →ₗ[k] A →ₗ[k] A) : Prop :=
  ∀ a ∈ X, ∀ b ∈ X, star₁ a b = star₁ b a → a = b

/-- Def. 6.2.4.2, the thesis's replacement: `⋆₁(η, ζ) = ⋆₁(ζ, η) → ⋆₁(η, ζ) = 0` for
`η, ζ ∈ X`. -/
def IsStrictlyNoncommutative' (X : Set A) (star₁ : A →ₗ[k] A →ₗ[k] A) : Prop :=
  ∀ a ∈ X, ∀ b ∈ X, star₁ a b = star₁ b a → star₁ a b = 0

/-- Def. 3.2.4.3: `⋆₁` has internal symmetry with respect to the sub-algebras `Aᵢ` if
`⋆₁(Aᵢ, Aᵢ) = 0`. -/
def HasInternalSymmetry {ι : Type*} (S : ι → Subalgebra k A) (star₁ : A →ₗ[k] A →ₗ[k] A) :
    Prop :=
  ∀ i, ∀ a ∈ S i, ∀ b ∈ S i, star₁ a b = 0

/-- Def. 3.2.4.5: `⋆₁` is skewed with respect to the ordered generators `(a_λ)` if
`a_λ < a_λ'` implies `⋆₁(a_λ, a_λ') = 0`. -/
def IsSkewed {Λ : Type*} [LT Λ] (a : Λ → A) (star₁ : A →ₗ[k] A →ₗ[k] A) : Prop :=
  ∀ l l' : Λ, l < l' → star₁ (a l) (a l') = 0

/-- Erratum E3.9: as printed, Def. 3.2.4.2 does not admit `⋆₁ = 0` once `X` has two distinct
elements, contrary to the note that follows it. -/
theorem zero_not_isStrictlyNoncommutative {X : Set A} {a b : A} (ha : a ∈ X) (hb : b ∈ X)
    (hab : a ≠ b) : ¬ IsStrictlyNoncommutative X (0 : A →ₗ[k] A →ₗ[k] A) :=
  fun h => hab (h a ha b hb rfl)

/-- The corrected Def. 6.2.4.2 does admit `⋆₁ = 0`, as its note says. -/
theorem isStrictlyNoncommutative'_zero (X : Set A) :
    IsStrictlyNoncommutative' X (0 : A →ₗ[k] A →ₗ[k] A) :=
  fun _ _ _ _ _ => rfl

/-- A strictly non-commutative `⋆₁` in the printed sense is one in the corrected sense. -/
theorem IsStrictlyNoncommutative.prime {X : Set A} {star₁ : A →ₗ[k] A →ₗ[k] A}
    (h : IsStrictlyNoncommutative X star₁) (hskew : ∀ a b, star₁ a b = - star₁ b a)
    [NoZeroSMulDivisors ℕ A] : IsStrictlyNoncommutative' X star₁ := by
  intro a ha b hb hab
  obtain rfl := h a ha b hb hab
  have h2 : star₁ a a + star₁ a a = 0 := by
    have := hskew a a
    rw [eq_neg_iff_add_eq_zero] at this
    exact this
  have h2' : (2 : ℕ) • star₁ a a = 0 := by rw [two_nsmul]; exact h2
  exact (eq_zero_or_eq_zero_of_smul_eq_zero h2').resolve_left (by norm_num)

end FirstOrderConditions

section FormalGroups

variable (k : Type*) [CommRing k]

/-- Def. 4.1.4.2: `A = k[[X]]` is the ring of formal functions of a formal variety of
dimension `n`, i.e. `A ≅ k[[x₁, …, xₙ]]` as `k`-algebras. -/
def IsFormalVariety (A : Type*) [CommRing A] [Algebra k A] (n : ℕ) : Prop :=
  Nonempty (A ≃ₐ[k] MvPowerSeries (Fin n) k)

/-- Def. 4.1.5: `A` is infinitesimal if it is a local ring with residue field `k`, i.e. the
composite `k → A → A/𝔪` is bijective. -/
def IsInfinitesimal (A : Type*) [CommRing A] [Algebra k A] : Prop :=
  ∃ _ : IsLocalRing A,
    Function.Bijective ((IsLocalRing.residue A).comp (algebraMap k A))

/-- Def. 4.2.2 (the discrete case): a `k`-bialgebra structure on `A`. The profinite case, with
the completed tensor product, is not formalised. -/
abbrev BialgebraStructure (A : Type*) [Ring A] : Type _ :=
  Bialgebra k A

variable {k}

/-- Def. 4.2.6.2: `A` is a DVPS-bialgebra with the sequence of divided powers `φ`: the `φ_I`,
`I` ranging over finitely supported multi-indices, form a `k`-basis of `A`, the
co-multiplication is co-commutative (Def. 4.2.6.1), and `Δ(φ_I) = Σ_{J+K=I} φ_J ⊗ φ_K`. -/
def IsDVPS {A : Type*} [Ring A] [Bialgebra k A] {σ : Type*} [DecidableEq σ]
    (φ : (σ →₀ ℕ) → A) : Prop :=
  LinearIndependent k φ ∧ Submodule.span k (Set.range φ) = ⊤ ∧
    (∀ a : A, TensorProduct.comm k A A (Coalgebra.comul a) = Coalgebra.comul a) ∧
    ∀ I : σ →₀ ℕ,
      Coalgebra.comul (R := k) (φ I) = ∑ JK ∈ Finset.antidiagonal I, φ JK.1 ⊗ₜ[k] φ JK.2

/-- Def. 4.2.9.2: the total degree `|δ_I| = Σᵢ Iᵢ` of a multi-index. -/
def totalDegree {σ : Type*} (I : σ →₀ ℕ) : ℕ :=
  I.sum fun _ m => m

/-- Def. 5.1.2.1: the `p`-factorial `a!_p = ∏_r a_r!`, where `a = Σ_r a_r pʳ` is the
`p`-adic expansion of `a`. -/
def pFactorial (p a : ℕ) : ℕ :=
  ((Nat.digits p a).map Nat.factorial).prod

/-- Def. 5.1.2.1, for a multi-index: `I!_p = ∏ᵢ (Iᵢ)!_p`. -/
def pFactorialMulti (p : ℕ) {σ : Type*} (I : σ →₀ ℕ) : ℕ :=
  I.prod fun _ m => pFactorial p m

/-- For `0 < a < p` the `p`-factorial is the ordinary factorial. -/
theorem pFactorial_of_lt {p a : ℕ} (ha0 : 0 < a) (hap : a < p) :
    pFactorial p a = a.factorial := by
  unfold pFactorial
  rw [Nat.digits_of_lt p a (Nat.pos_iff_ne_zero.mp ha0) hap]
  simp

/-- The `p`-factorial of `0` is `1`. -/
theorem pFactorial_zero (p : ℕ) : pFactorial p 0 = 1 := by
  simp [pFactorial]

end FormalGroups

section OneGeometric

variable {k : Type*} [CommRing k] {D : Type*} [Ring D] [Bialgebra k D]

/-- The ordered product `D₁ ⊗ ⋯ ⊗ Dₙ → D`, `d₁ ⊗ ⋯ ⊗ dₙ ↦ d₁ ⋯ dₙ`, of a family of
sub-algebras. -/
noncomputable def orderedProduct {n : ℕ} (S : Fin n → Subalgebra k D) :
    (⨂[k] i, S i) →ₗ[k] D :=
  PiTensorProduct.lift
    ((MultilinearMap.mkPiAlgebraFin k n D).compLinearMap fun i => (S i).val.toLinearMap)

/-- Def. 6.1.1, at the level of distribution bialgebras (Remark 6.1.2.1): `D` is 1-geometric of
dimension `n` if it has `n` commutative sub-algebras `Sᵢ`, each closed under the
co-multiplication, whose ordered product `S₁ ⊗ ⋯ ⊗ Sₙ → D` is a `k`-linear isomorphism.
That each `Sᵢ` is `Dist(Hᵢ)` of a one-dimensional formal subgroup `Hᵢ` is not encoded. -/
def IsOneGeometric (D : Type*) [Ring D] [Bialgebra k D] (n : ℕ) : Prop :=
  ∃ S : Fin n → Subalgebra k D,
    (∀ i, ∀ a ∈ S i, ∀ b ∈ S i, a * b = b * a) ∧
    (∀ i, ∀ a ∈ S i, Coalgebra.comul (R := k) a ∈
      LinearMap.range (TensorProduct.map (S i).val.toLinearMap (S i).val.toLinearMap)) ∧
    Function.Bijective (orderedProduct S)

end OneGeometric

end Leitner2005.Thesis
