import MathlibExt.HopfIntegral

/-!
# Peter–Weyl for a Hopf algebra with a Schur family of corepresentations

`A` is a Hopf algebra over a commutative ring `R` with a normalised invariant integral `h`, and `D i` are
square arrays of coefficients of finite free corepresentations.

* `orthogonality`: if the family satisfies Schur's lemma, then `h(D_ab S(D'_cd))` vanishes for two
  different members, and for one member it is `δ_ad` times a weight that depends on `b` and `c` only.
* `sum_weight`: the weights of a member have trace one.
* `peter_weyl`: if the weights are invertible and the coefficients span `A`, they are a basis, and the
  functionals on `A` with convolution are the product of the algebras of square arrays.

The weights are where quantum integers come from: for the corepresentation of spin `n/2` of
`O_q(SU(2))` they are powers of `q` divided by the quantum integer `[n+1]`.
-/

set_option autoImplicit false

open TensorProduct Coalgebra HopfAlgebra

namespace MathlibExt.PeterWeyl

variable {R A : Type*} [CommRing R] [Ring A] [HopfAlgebra R A]

/-- The square array `D` consists of the coefficients of a finite free corepresentation. -/
structure IsCorep {n : Type*} [Fintype n] [DecidableEq n] (D : n → n → A) : Prop where
  comul : ∀ a b, comul (R := R) (D a b) = ∑ k, D a k ⊗ₜ[R] D k b
  counit : ∀ a b, counit (R := R) (D a b) = if a = b then 1 else 0

variable {I : Type*} [DecidableEq I] {n : I → Type*} [∀ i, Fintype (n i)] [∀ i, DecidableEq (n i)]

/-- A family of corepresentations that satisfies Schur's lemma: a map between two different ones is
zero, and a map from one to itself is a scalar. A map is an array `T` with `D T = T D'`. -/
structure IsSchurFamily (D : ∀ i, n i → n i → A) : Prop where
  corep : ∀ i, IsCorep (R := R) (D i)
  disjoint : ∀ i j, i ≠ j → ∀ T : n i → n j → R,
    (∀ a d, ∑ k, T k d • D i a k = ∑ k, T a k • D j k d) → T = 0
  scalar : ∀ i, ∀ T : n i → n i → R,
    (∀ a d, ∑ k, T k d • D i a k = ∑ k, T a k • D i k d) → ∃ r : R, ∀ a d, T a d = if a = d then r else 0

variable {D : ∀ i, n i → n i → A} {h : A →ₗ[R] R}

omit [DecidableEq I] in
/-- The pairings `h(D_ab S(D'_cd))`, as an array in `(a, d)`, are a map of corepresentations. -/
theorem intertwine (hh : HopfIntegral.IsIntegral h) (hD : ∀ i, IsCorep (R := R) (D i)) {i j : I}
    (b : n i) (c : n j) (a : n i) (d : n j) :
    ∑ k, h (D i k b * antipode R (D j c d)) • D i a k =
      ∑ k, h (D i a b * antipode R (D j c k)) • D j k d := by
  have h1 := HopfIntegral.exchange hh.left (D i a b) (D j c d)
  rw [(hD i).comul, (hD j).comul] at h1
  simpa only [map_sum, LinearMap.lTensor_tmul, LinearMap.rTensor_tmul, TensorProduct.rid_tmul,
    TensorProduct.lid_tmul, LinearMap.flip_apply, HopfIntegral.pairS_apply] using h1

omit [DecidableEq I] in
/-- **Orthogonality.** The pairings of the coefficients of two different members vanish, and for one
member they are `δ_ad` times an array that does not depend on `a`. -/
theorem orthogonality (hh : HopfIntegral.IsIntegral h) (hS : IsSchurFamily (R := R) D) :
    (∀ i j, i ≠ j → ∀ a b c d, h (D i a b * antipode R (D j c d)) = 0) ∧
    ∀ i (a₀ a b c d : n i), h (D i a b * antipode R (D i c d)) =
      if a = d then h (D i a₀ b * antipode R (D i c a₀)) else 0 := by
  constructor
  · intro i j hij a b c d
    exact congrFun (congrFun (hS.disjoint i j hij
      (fun a d => h (D i a b * antipode R (D j c d))) (intertwine hh hS.corep b c)) a) d
  · intro i a₀ a b c d
    obtain ⟨r, hr⟩ := hS.scalar i (fun a d => h (D i a b * antipode R (D i c d)))
      (intertwine hh hS.corep b c)
    rw [hr a d, hr a₀ a₀, ite_eq_left rfl]

omit [DecidableEq I] in
/-- The weights of a member have trace one. -/
theorem sum_weight (hh : HopfIntegral.IsIntegral h) (hS : IsSchurFamily (R := R) D) (i : I)
    (a₀ : n i) : ∑ b, h (D i a₀ b * antipode R (D i b a₀)) = 1 := by
  have h1 := HopfAlgebra.mul_antipode_lTensor_comul_apply (R := R) (D i a₀ a₀)
  rw [(hS.corep i).comul, map_sum, map_sum, (hS.corep i).counit, ite_eq_left rfl, map_one] at h1
  rw [← map_sum, ← hh.one, ← h1]
  exact congrArg h (Finset.sum_congr rfl fun b _ => by simp)

/-- The weights are invertible: `μ` is a left inverse of the array `h(D_ab S(D_ca))` in `(b, c)`. -/
def InvertibleWeights (h : A →ₗ[R] R) (D : ∀ i, n i → n i → A) : Prop :=
  ∀ i, ∃ (a₀ : n i) (μ : n i → n i → R), ∀ e c,
    ∑ b, μ e b * h (D i a₀ b * antipode R (D i c a₀)) = if e = c then 1 else 0

/-- Index set of all matrix coefficients. -/
abbrev Idx (n : I → Type*) := Σ i, n i × n i

/-- All matrix coefficients. -/
def coeff (D : ∀ i, n i → n i → A) (x : Idx n) : A := D x.1 x.2.1 x.2.2

/-- Each coefficient is read off by a functional. -/
theorem exists_dual (hh : HopfIntegral.IsIntegral h) (hS : IsSchurFamily (R := R) D)
    (hw : InvertibleWeights h D) (x : Idx n) :
    ∃ ψ : A →ₗ[R] R, ∀ y, ψ (coeff D y) = if y = x then 1 else 0 := by
  obtain ⟨i, e, f⟩ := x
  obtain ⟨a₀, μ, hμ⟩ := hw i
  refine ⟨∑ b, μ e b • (h ∘ₗ LinearMap.mulLeft R (D i f b) ∘ₗ antipode R), ?_⟩
  rintro ⟨j, c, d⟩
  simp only [coeff, LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.comp_apply,
    LinearMap.mulLeft_apply, smul_eq_mul]
  by_cases hij : j = i
  · subst hij
    have h1 : ∀ b, h (D j f b * antipode R (D j c d)) =
        if f = d then h (D j a₀ b * antipode R (D j c a₀)) else 0 :=
      fun b => (orthogonality hh hS).2 j a₀ f b c d
    simp only [h1]
    by_cases hfd : f = d
    · subst hfd
      simp only [ite_true, hμ]
      by_cases hec : e = c
      · subst hec; simp
      · rw [ite_eq_right hec, ite_eq_right]
        intro h2
        have h3 : c = e := by simpa using h2
        exact hec h3.symm
    · simp only [ite_eq_right hfd, mul_zero, Finset.sum_const_zero]
      rw [ite_eq_right]
      intro h2
      have h3 : c = e ∧ d = f := by simpa using h2
      exact hfd h3.2.symm
  · rw [ite_eq_right (fun h2 => hij (congrArg Sigma.fst h2))]
    exact Finset.sum_eq_zero fun b _ => by
      rw [(orthogonality hh hS).1 i j (Ne.symm hij), mul_zero]

theorem linearIndependent_coeff (hh : HopfIntegral.IsIntegral h) (hS : IsSchurFamily (R := R) D)
    (hw : InvertibleWeights h D) : LinearIndependent R (coeff D) := by
  rw [linearIndependent_iff]
  intro l hl
  ext x
  obtain ⟨ψ, hψ⟩ := exists_dual hh hS hw x
  have := congrArg ψ hl
  rw [Finsupp.linearCombination_apply, map_finsuppSum, map_zero] at this
  simpa [hψ, Finsupp.sum] using this

/-- The convolution of two functionals, `(φ ⊗ ψ)Δ`. -/
noncomputable def conv (φ ψ : A →ₗ[R] R) : A →ₗ[R] R :=
  LinearMap.mul' R R ∘ₗ TensorProduct.map φ ψ ∘ₗ comul

/-- The transform: the values of a functional on the coefficients. -/
def fourier (D : ∀ i, n i → n i → A) (φ : A →ₗ[R] R) : ∀ i, n i → n i → R :=
  fun i a b => φ (D i a b)

/-- **Peter–Weyl for a Hopf algebra with a Schur family.** Let `h` be a normalised invariant integral on
a Hopf algebra `A` over a commutative ring, and `D` a family of finite free corepresentations that
satisfies Schur's lemma, has invertible weights, and whose coefficients span `A`. Then the
coefficients are a basis, the transform is a bijection onto all families of square arrays, and it
takes convolution to the row-by-column product and the counit to the identity arrays. -/
theorem peter_weyl (hh : HopfIntegral.IsIntegral h) (hS : IsSchurFamily (R := R) D)
    (hw : InvertibleWeights h D) (hspan : ⊤ ≤ Submodule.span R (Set.range (coeff D))) :
    (∃ B : Module.Basis (Idx n) R A, ∀ x, B x = coeff D x) ∧
    Function.Bijective (fourier (R := R) D) ∧
    (∀ (φ ψ : A →ₗ[R] R) i a b,
      fourier D (conv φ ψ) i a b = ∑ k, fourier D φ i a k * fourier D ψ i k b) ∧
    ∀ i a b, fourier D (counit (R := R) (A := A)) i a b = if a = b then 1 else 0 := by
  let B := Module.Basis.mk (linearIndependent_coeff hh hS hw) hspan
  have hB : ∀ x, B x = coeff D x := fun x => Module.Basis.mk_apply _ _ x
  refine ⟨⟨B, hB⟩, ⟨fun φ ψ hφ => B.ext fun x => ?_, fun F => ?_⟩, fun φ ψ i a b => ?_,
    fun i a b => (hS.corep i).counit a b⟩
  · rw [hB]
    exact congrFun (congrFun (congrFun hφ x.1) x.2.1) x.2.2
  · refine ⟨B.constr R fun x => F x.1 x.2.1 x.2.2, ?_⟩
    funext i a b
    have := B.constr_basis R (fun x => F x.1 x.2.1 x.2.2) ⟨i, a, b⟩
    rwa [hB] at this
  · simp [fourier, conv, (hS.corep i).comul]

end MathlibExt.PeterWeyl
