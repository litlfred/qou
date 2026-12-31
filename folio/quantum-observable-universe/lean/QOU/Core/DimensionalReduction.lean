import QOU.Core.DerivationInstanton
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.LinearAlgebra.SesquilinearForm.Basic
import Mathlib.RingTheory.Derivation.Lie

/-!
# Self-duality on a product with a line, reduced along the line

Let `M` be an oriented three-manifold and `s` the coordinate of the line in `ℝ × M`. In an oriented
orthonormal frame `e₀, e₁, e₂` of `M` write the covariant derivatives as elements of a Lie ring:
`D i` along `eᵢ`, and `S + Φ` along `∂/∂s`, where `S` is the bare derivative and `Φ` the component
of the potential. Since `[∂/∂s, eᵢ] = 0`, the mixed curvature is `F(∂/∂s, eᵢ) = [S + Φ, D i]`. The
curvature `F i` of `M` on the plane opposite to `eᵢ` is left arbitrary, so that the frame need not
commute.

* `selfDual_iff_flow`: `F = ⋆F` for the orientation `ds ∧ e⁰ ∧ e¹ ∧ e²` is
  `[S, D i] = F i + [D i, Φ]`; at `Φ = 0` this is the gradient flow of the Chern–Simons functional.
* `selfDual_iff_bogomolny`: if nothing depends on `s`, it is the Bogomolny equation `F = -⋆₃ DΦ`.
* `antiSelfDual_iff_bogomolny`: the other orientation gives `F = ⋆₃ DΦ`.
* `connection_selfDual_iff_bogomolny`: the same for the connection of four derivations.
* `constantField`: a solution with `F ≠ 0`.
* `star_conformal`, `star_conformal_middle`: under `g ↦ u g` in dimension `2m` the star on
  `p`-forms is multiplied by `u ^ (m - p)`, so in the middle degree it does not change.
* `flat_of_bogomolny`: where integration by parts has no boundary term and the pairing is
  anisotropic, a solution of the Bogomolny equation has `F = 0` and `DΦ = 0`.
* `circleBundle_selfDual_iff`: on a circle bundle with `dΘ = κ ω` the field `d(e^{λs} Θ)` is
  self-dual exactly for `λ = κ` and anti-self-dual exactly for `λ = -κ`.
* `two_smul_eq_zero_of_star_sq_neg`: if `⋆² = -1` then `⋆F = F` forces `2F = 0`.
-/

set_option autoImplicit false

namespace QOU.DimensionalReduction

attribute [local instance 100] LieRing.ofAssociativeRing

/-! ### The reduction -/

section Lie

variable {L : Type*} [LieRing L] (S Φ : L) (D F : Fin 3 → L)

/-- Self-duality on `ℝ × M` is a flow equation in `s`. -/
theorem selfDual_iff_flow :
    (∀ i, ⁅S + Φ, D i⁆ = F i) ↔ ∀ i, ⁅S, D i⁆ = F i + ⁅D i, Φ⁆ := by
  refine forall_congr' fun i => ?_
  rw [add_lie, ← lie_skew Φ (D i), ← sub_eq_add_neg, sub_eq_iff_eq_add]

variable {S D}

/-- **Self-duality without dependence on `s` is the Bogomolny equation `F = -⋆₃ DΦ`.** -/
theorem selfDual_iff_bogomolny (hS : ∀ i, ⁅S, D i⁆ = 0) :
    (∀ i, ⁅S + Φ, D i⁆ = F i) ↔ ∀ i, F i = -⁅D i, Φ⁆ := by
  rw [selfDual_iff_flow]
  exact forall_congr' fun i => by rw [hS i, eq_comm, add_eq_zero_iff_eq_neg]

/-- For the opposite orientation of the product the equation is `F = ⋆₃ DΦ`. -/
theorem antiSelfDual_iff_bogomolny (hS : ∀ i, ⁅S, D i⁆ = 0) :
    (∀ i, ⁅S + Φ, D i⁆ = -F i) ↔ ∀ i, F i = ⁅D i, Φ⁆ := by
  rw [selfDual_iff_bogomolny Φ (fun i => -F i) hS]
  exact forall_congr' fun i => neg_inj

end Lie

/-! ### The connection of four derivations -/

section Category

open CategoryTheory MonoidalCategory Limits DerivationInstanton

universe u v

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [MonoidalPreadditive C] [BraidedCategory C] [HasFiniteBiproducts C] {fh : FrobeniusHopfData C}

omit [MonoidalCategory C] [MonoidalPreadditive C] [BraidedCategory C] [HasFiniteBiproducts C] in
/-- One component of the reduction, for endomorphisms of an object. -/
lemma comm_add_eq_iff {X : C} {S D : X ⟶ X} (Φ : X ⟶ X)
    (hS : DerivationInstanton.comm S D = 0) (F : X ⟶ X) :
    DerivationInstanton.comm (S + Φ) D = F ↔ F = -DerivationInstanton.comm D Φ := by
  have h : DerivationInstanton.comm (S + Φ) D = -DerivationInstanton.comm D Φ := by
    rw [← sub_eq_zero, ← hS]
    simp only [DerivationInstanton.comm, Preadditive.comp_add, Preadditive.add_comp]
    abel
  rw [h, eq_comm]

/-- The Hodge star fixes the curvature of `∇ = ∑ₘ Dₘ ⊗ dxₘ`, with `D₀ = S + Φ` and `S` commuting
with `D₁, D₂, D₃`, exactly when `[D₂, D₃] = -[D₁, Φ]`, `[D₃, D₁] = -[D₂, Φ]` and
`[D₁, D₂] = -[D₃, Φ]`. -/
theorem connection_selfDual_iff_bogomolny (D : Fin 4 → (fh.obj ⟶ fh.obj))
    (hD : ∀ m, IsDer fh (D m)) (S Φ : fh.obj ⟶ fh.obj) (h0 : D 0 = S + Φ)
    (hS : ∀ i : Fin 3, comm S (D i.succ) = 0) :
    (connection D hD).curvature wedge 0 ≫ fh.obj ◁ (hodge C).star =
        (connection D hD).curvature wedge 0 ↔
      comm (D 2) (D 3) = -comm (D 1) Φ ∧ comm (D 3) (D 1) = -comm (D 2) Φ ∧
        comm (D 1) (D 2) = -comm (D 3) Φ := by
  rw [selfDual_iff, h0]
  exact and_congr (comm_add_eq_iff Φ (hS 0) _)
    (and_congr (comm_add_eq_iff Φ (hS 1) _) (comm_add_eq_iff Φ (hS 2) _))

end Category

/-! ### A solution with constant field -/

section ConstantField

/-- The bracket computation behind `constantField`. -/
private lemma constantField_lie {L : Type*} [LieRing L] (d₀ d₁ d₂ d₃ x₁ x₃ c : L)
    (h01 : ⁅d₀, d₁⁆ = 0) (h02 : ⁅d₀, d₂⁆ = 0) (h03 : ⁅d₀, d₃⁆ = 0) (h12 : ⁅d₁, d₂⁆ = 0)
    (h23 : ⁅d₂, d₃⁆ = 0) (h31 : ⁅d₃, d₁⁆ = 0) (k01 : ⁅d₀, x₁⁆ = 0) (k11 : ⁅d₁, x₁⁆ = c)
    (k13 : ⁅d₁, x₃⁆ = 0) (k23 : ⁅d₂, x₃⁆ = 0) (k31 : ⁅d₃, x₁⁆ = 0) (k33 : ⁅d₃, x₃⁆ = c)
    (hx : ⁅x₁, x₃⁆ = 0) :
    ⁅d₀, d₁⁆ = 0 ∧ ⁅d₀, d₂ + x₁⁆ = 0 ∧ ⁅d₀, d₃⁆ = 0 ∧
      ⁅d₂ + x₁, d₃⁆ = -⁅d₁, -x₃⁆ ∧ ⁅d₃, d₁⁆ = -⁅d₂ + x₁, -x₃⁆ ∧
      ⁅d₁, d₂ + x₁⁆ = -⁅d₃, -x₃⁆ ∧ ⁅d₁, d₂ + x₁⁆ = c := by
  have k13' : ⁅x₁, d₃⁆ = 0 := by rw [← lie_skew, k31, neg_zero]
  simp [h01, h02, h03, h12, h23, h31, k01, k11, k13, k23, k33, hx, k13']

open MvPolynomial

variable (R : Type*) [CommRing R]

/-- The derivative in the variable `m` on polynomials in `s = x₀, x₁, x₂, x₃`. -/
noncomputable abbrev del (m : Fin 4) : Module.End R (MvPolynomial (Fin 4) R) :=
  (pderiv m).toLinearMap

/-- Multiplication by the variable `m`. -/
noncomputable abbrev mulX (m : Fin 4) : Module.End R (MvPolynomial (Fin 4) R) :=
  LinearMap.mulLeft R (X m)

lemma del_mulX (m n : Fin 4) : ⁅del R m, mulX R n⁆ = if m = n then 1 else 0 := by
  refine LinearMap.ext fun p => ?_
  rw [Ring.lie_def]
  by_cases h : m = n
  · subst h; simp [Derivation.leibniz, mul_comm]
  · simp [Derivation.leibniz, pderiv_X_of_ne (Ne.symm h), h]

lemma del_del (m n : Fin 4) : ⁅del R m, del R n⁆ = 0 := by
  have h : ⁅(pderiv m : Derivation R (MvPolynomial (Fin 4) R) (MvPolynomial (Fin 4) R)),
      (pderiv n : Derivation R (MvPolynomial (Fin 4) R) (MvPolynomial (Fin 4) R))⁆ = 0 := by
    refine MvPolynomial.derivation_ext fun k => ?_
    rw [Derivation.commutator_apply, pderiv_X, pderiv_X]
    simp [Pi.single_apply, apply_ite]
  refine LinearMap.ext fun p => ?_
  simpa [Ring.lie_def, Derivation.commutator_apply] using DFunLike.congr_fun h p

/-- The covariant derivatives `∂₁, ∂₂ + x₁, ∂₃` of a unit constant field along `x₃`. -/
noncomputable def constD : Fin 3 → Module.End R (MvPolynomial (Fin 4) R) :=
  ![del R 1, del R 2 + mulX R 1, del R 3]

/-- **A solution with `F ≠ 0`.** With `Φ = -x₃`, the field of `constD` is independent of `s`,
satisfies the Bogomolny equation, and has curvature `1` on the plane of `x₁, x₂`. -/
theorem constantField :
    (∀ i, ⁅del R 0, constD R i⁆ = 0) ∧
      ⁅constD R 1, constD R 2⁆ = -⁅constD R 0, -mulX R 3⁆ ∧
      ⁅constD R 2, constD R 0⁆ = -⁅constD R 1, -mulX R 3⁆ ∧
      ⁅constD R 0, constD R 1⁆ = -⁅constD R 2, -mulX R 3⁆ ∧
      ⁅constD R 0, constD R 1⁆ = 1 := by
  have hx : ⁅mulX R 1, mulX R 3⁆ = 0 := by
    refine LinearMap.ext fun p => ?_
    simp [Ring.lie_def, mul_left_comm]
  have h := constantField_lie (del R 0) (del R 1) (del R 2) (del R 3) (mulX R 1) (mulX R 3) 1
    (del_del R 0 1) (del_del R 0 2) (del_del R 0 3) (del_del R 1 2) (del_del R 2 3)
    (del_del R 3 1) (del_mulX R 0 1) (del_mulX R 1 1) (del_mulX R 1 3) (del_mulX R 2 3)
    (del_mulX R 3 1) (del_mulX R 3 3) hx
  exact ⟨fun i => by fin_cases i; exacts [h.1, h.2.1, h.2.2.1], h.2.2.2⟩

end ConstantField

/-! ### The star under a change of scale -/

section Conformal

variable {R V W : Type*} [CommRing R] [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]

/-- `star` is a Hodge star for the pairing `B` of `p`-forms and the coefficient `P` of the volume
form in the wedge product: `a ∧ ⋆b = B(a, b) vol`. -/
def IsStar (B : V →ₗ[R] V →ₗ[R] R) (P : V →ₗ[R] W →ₗ[R] R) (star : V →ₗ[R] W) : Prop :=
  ∀ a b, P a (star b) = B a b

variable {B B' : V →ₗ[R] V →ₗ[R] R} {P P' : V →ₗ[R] W →ₗ[R] R} {star star' : V →ₗ[R] W}

/-- **Scaling of the star.** Replacing the metric `g` by `u g` in dimension `2m` multiplies the
pairing of `p`-forms by `u ^ (-p)` and the volume form by `u ^ m`. The star on `p`-forms is then
multiplied by `u ^ (m - p)`. -/
theorem star_conformal (u : Rˣ) (m p : ℤ) (hP : P.SeparatingRight) (h : IsStar B P star)
    (h' : IsStar B' P' star') (hB : B' = (u ^ (-p) : Rˣ) • B) (hW : P' = (u ^ (-m) : Rˣ) • P) :
    star' = (u ^ (m - p) : Rˣ) • star := by
  refine LinearMap.ext fun b => sub_eq_zero.1 (hP _ fun a => ?_)
  have e := h' a b
  rw [hB, hW, LinearMap.smul_apply, LinearMap.smul_apply, LinearMap.smul_apply,
    LinearMap.smul_apply, ← h a b] at e
  have e' := congrArg (fun r => (u ^ m : Rˣ) • r) e
  simp only [smul_smul, ← zpow_add, add_neg_cancel, zpow_zero, one_smul] at e'
  rw [map_sub, e', LinearMap.smul_apply, sub_eq_zero, Units.smul_def, Units.smul_def, map_smul,
    sub_eq_add_neg]

/-- In the middle degree, such as two-forms in dimension four, the star depends only on the
conformal class of the metric. -/
theorem star_conformal_middle (u : Rˣ) (m : ℤ) (hP : P.SeparatingRight) (h : IsStar B P star)
    (h' : IsStar B' P' star') (hB : B' = (u ^ (-m) : Rˣ) • B) (hW : P' = (u ^ (-m) : Rˣ) • P) :
    star' = star := by
  rw [star_conformal u m m hP h h' hB hW, sub_self, zpow_zero, one_smul]

end Conformal

/-! ### No solution with curvature on a closed base -/

section Flat

variable {R V₀ V₁ V₂ V₃ : Type*} [CommRing R] [AddCommGroup V₀] [Module R V₀] [AddCommGroup V₁]
  [Module R V₁] [AddCommGroup V₂] [Module R V₂] [AddCommGroup V₃] [Module R V₃]

/-- Let `d₀ : V₀ → V₁` and `d₂ : V₂ → V₃` be the covariant derivatives on functions and two-forms
with values in the adjoint bundle, and `Q` the integrated pairing of functions with three-forms.
If `⟨d₀ φ, a⟩ = -Q(φ, d₂ ⋆a)`, which is Stokes' theorem on a closed base, and `⟨a, a⟩ = 0` only for
`a = 0`, then `F = ε ⋆ d₀Φ` and the Bianchi identity `d₂ F = 0` give `d₀Φ = 0` and `F = 0`. -/
theorem flat_of_bogomolny (d₀ : V₀ →ₗ[R] V₁) (d₂ : V₂ →ₗ[R] V₃) (star : V₁ →ₗ[R] V₂)
    (B : V₁ →ₗ[R] V₁ →ₗ[R] R) (Q : V₀ →ₗ[R] V₃ →ₗ[R] R)
    (stokes : ∀ φ a, B (d₀ φ) a = -Q φ (d₂ (star a))) (aniso : ∀ a, B a a = 0 → a = 0)
    (ε : Rˣ) (Φ : V₀) (F : V₂) (hF : F = ε • star (d₀ Φ)) (bianchi : d₂ F = 0) :
    d₀ Φ = 0 ∧ F = 0 := by
  have h : d₂ (star (d₀ Φ)) = 0 := by
    rw [hF, Units.smul_def, map_smul, ← Units.smul_def] at bianchi
    simpa using congrArg (fun x => ε⁻¹ • x) bianchi
  have h0 : d₀ Φ = 0 := aniso _ (by rw [stokes, h, map_zero, neg_zero])
  exact ⟨h0, by rw [hF, h0, map_zero, smul_zero]⟩

end Flat

/-! ### An abelian solution on a circle bundle -/

section CircleBundle

variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]

/-- Let `a = ds ∧ Θ` and `ω` be the area form of the base, exchanged by the star, and `dΘ = κ ω`.
Then `d(e^{λs} Θ) = e^{λs} (λ a + κ ω)`, with the unit `f` for the exponential, is self-dual
exactly when `λ = κ`. -/
theorem circleBundle_selfDual_iff (star : V →ₗ[R] V) {a ω : V} (ha : star a = ω)
    (hω : star ω = a) (hli : LinearIndependent R ![a, ω]) (f : Rˣ) (lam κ : R) :
    star (f • (lam • a + κ • ω)) = f • (lam • a + κ • ω) ↔ lam = κ := by
  rw [Units.smul_def, map_smul, ← Units.smul_def, ← Units.smul_def, (MulAction.injective f).eq_iff,
    map_add, map_smul, map_smul, ha, hω]
  refine ⟨fun h => ?_, fun h => by rw [h, add_comm]⟩
  have := (LinearIndependent.pair_iff.1 hli) (κ - lam) (lam - κ) (by
    rw [sub_smul, sub_smul, ← sub_eq_zero.2 h]; abel)
  exact (sub_eq_zero.1 this.1).symm

/-- The same field is anti-self-dual exactly when `λ = -κ`. -/
theorem circleBundle_antiSelfDual_iff (star : V →ₗ[R] V) {a ω : V} (ha : star a = ω)
    (hω : star ω = a) (hli : LinearIndependent R ![a, ω]) (f : Rˣ) (lam κ : R) :
    star (f • (lam • a + κ • ω)) = -(f • (lam • a + κ • ω)) ↔ lam = -κ := by
  rw [Units.smul_def, map_smul, ← Units.smul_def, ← Units.smul_def, ← smul_neg,
    (MulAction.injective f).eq_iff, map_add, map_smul, map_smul, ha, hω]
  refine ⟨fun h => ?_, fun h => by rw [h]; module⟩
  have := (LinearIndependent.pair_iff.1 hli) (κ + lam) (lam + κ) (by
    rw [add_smul, add_smul, ← sub_eq_zero.2 h]; abel)
  exact eq_neg_of_add_eq_zero_left this.2

end CircleBundle

/-- If the star on two-forms squares to `-1`, as for a Lorentzian metric in dimension four, a
self-dual form is killed by `2`. -/
theorem two_smul_eq_zero_of_star_sq_neg {V : Type*} [AddCommGroup V] (star : V →+ V)
    (hsq : ∀ x, star (star x) = -x) {F : V} (hF : star F = F) : 2 • F = 0 := by
  have h := hsq F
  rw [hF, hF] at h
  rw [two_nsmul]
  exact eq_neg_iff_add_eq_zero.1 h

end QOU.DimensionalReduction
