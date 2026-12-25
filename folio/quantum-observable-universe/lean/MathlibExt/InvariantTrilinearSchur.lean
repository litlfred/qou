import Mathlib.RepresentationTheory.Invariants

/-!
# Invariant trilinear forms vanish on triples without invariants (Schur, averaging form)

Generic representation theory over a commutative ring `R` in which `|G|` (and, for parities, `2`)
is a unit; no field and no fraction. Used by `QOU/Core/BringSunsetSchur.lean` (bean `qou-kmno`).

* `invariant_functional_eq_zero`: a `G`-invariant linear functional on a representation with no
  nonzero invariants is zero (`|G| f(w) = f(Σ_g g·w) = 0`).
* `invariant_trilinear_eq_zero`: the same for an invariant trilinear form on `V₁ × V₂ × V₃` when
  `V₁ ⊗ (V₂ ⊗ V₃)` has no nonzero invariants.
* `trilinear_isotypic_eq_zero`: an invariant trilinear form on `M` vanishes on three isotypic
  pieces (spans of images of equivariant maps) whose types have no invariants in their tensor
  product.
* `productForm`, `productForm_invariant`: `(u, v, w) ↦ I(u v w)` for a linear functional `I` on a
  commutative algebra, and its invariance under an algebra endomorphism that preserves `I`.
* `trilinear_parity_eq_zero`: vanishing on three eigenvectors of an invariance operator with
  signs multiplying to `-1`.
* `SchurTypedDatum`, `SchurTypedDatum.selection`: modes of given types and parities in a
  representation with an invariant trilinear form; the triple products vanish whenever the
  multiplicity table is `0` on their types or an odd number of them are odd.

-- Ref: [serre1977] J.-P. Serre, *Linear representations of finite groups*, §2.
-/

namespace MathlibExt.InvariantTrilinearSchur

variable {R G : Type*} [CommRing R] [Group G] [Fintype G]

open TensorProduct

variable {R G : Type*} [CommRing R] [Group G] [Fintype G]

/-- **Schur, averaging form.** A `G`-invariant linear functional on a representation with no
nonzero invariants vanishes, when `|G|` is a unit. -/
theorem invariant_functional_eq_zero {W : Type*} [AddCommGroup W] [Module R W]
    (ρ : Representation R G W) (hG : IsUnit (Fintype.card G : R))
    (hW : ∀ w ∈ ρ.invariants, w = 0) (f : W →ₗ[R] R) (hf : ∀ g w, f (ρ g w) = f w) (w : W) :
    f w = 0 := by
  have hs : (∑ g : G, ρ g w) ∈ ρ.invariants := by
    intro h
    simp only [map_sum, ← Module.End.mul_apply, ← map_mul]
    exact Fintype.sum_equiv (Equiv.mulLeft h) _ _ (fun _ => rfl)
  have h0 := hW _ hs
  have : (Fintype.card G : R) * f w = 0 := by
    have := congrArg f h0
    rw [map_sum, map_zero] at this
    simp only [hf, Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at this
    exact this
  exact (hG.mul_right_eq_zero).1 this

/-- The linear functional on `V₁ ⊗ (V₂ ⊗ V₃)` induced by a trilinear form. -/
noncomputable def triFunctional {V₁ V₂ V₃ : Type*} [AddCommGroup V₁] [Module R V₁]
    [AddCommGroup V₂] [Module R V₂] [AddCommGroup V₃] [Module R V₃]
    (T : V₁ →ₗ[R] V₂ →ₗ[R] V₃ →ₗ[R] R) : V₁ ⊗[R] (V₂ ⊗[R] V₃) →ₗ[R] R :=
  TensorProduct.lift ((TensorProduct.uncurry (RingHom.id R) V₂ V₃ R) ∘ₗ T)

theorem triFunctional_tmul {V₁ V₂ V₃ : Type*} [AddCommGroup V₁] [Module R V₁]
    [AddCommGroup V₂] [Module R V₂] [AddCommGroup V₃] [Module R V₃]
    (T : V₁ →ₗ[R] V₂ →ₗ[R] V₃ →ₗ[R] R) (x : V₁) (y : V₂) (z : V₃) :
    triFunctional T (x ⊗ₜ (y ⊗ₜ z)) = T x y z := by
  simp [triFunctional]

/-- **An invariant trilinear form on a triple with no invariants is zero.** -/
theorem invariant_trilinear_eq_zero {V₁ V₂ V₃ : Type*} [AddCommGroup V₁] [Module R V₁]
    [AddCommGroup V₂] [Module R V₂] [AddCommGroup V₃] [Module R V₃]
    (ρ₁ : Representation R G V₁) (ρ₂ : Representation R G V₂) (ρ₃ : Representation R G V₃)
    (hG : IsUnit (Fintype.card G : R))
    (hW : ∀ w ∈ (ρ₁.tprod (ρ₂.tprod ρ₃)).invariants, w = 0)
    (T : V₁ →ₗ[R] V₂ →ₗ[R] V₃ →ₗ[R] R)
    (hT : ∀ g x y z, T (ρ₁ g x) (ρ₂ g y) (ρ₃ g z) = T x y z) (x : V₁) (y : V₂) (z : V₃) :
    T x y z = 0 := by
  rw [← triFunctional_tmul]
  refine invariant_functional_eq_zero _ hG hW _ (fun g w => ?_) _
  induction w using TensorProduct.induction_on with
  | zero => simp
  | add u v hu hv => rw [map_add, map_add, map_add, hu, hv]
  | tmul x t =>
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add u v hu hv => simp only [tmul_add, map_add, hu, hv]
    | tmul y z =>
      simp [Representation.tprod_apply, triFunctional_tmul, hT]

/-- The isotypic piece of type `V` in a representation `M`: the span of the images of all
`G`-equivariant linear maps `V → M`. -/
def isotypic {V M : Type*} [AddCommGroup V] [Module R V] [AddCommGroup M] [Module R M]
    (ρV : Representation R G V) (ρM : Representation R G M) : Submodule R M :=
  Submodule.span R {m | ∃ (f : V →ₗ[R] M) (_ : ∀ g v, f (ρV g v) = ρM g (f v)) (v : V), f v = m}

/-- **An invariant trilinear form on `M` vanishes on three isotypic pieces whose types have no
invariants in their tensor product.** -/
theorem trilinear_isotypic_eq_zero {V₁ V₂ V₃ M : Type*} [AddCommGroup V₁] [Module R V₁]
    [AddCommGroup V₂] [Module R V₂] [AddCommGroup V₃] [Module R V₃]
    [AddCommGroup M] [Module R M]
    (ρ₁ : Representation R G V₁) (ρ₂ : Representation R G V₂) (ρ₃ : Representation R G V₃)
    (ρ : Representation R G M) (hG : IsUnit (Fintype.card G : R))
    (hW : ∀ w ∈ (ρ₁.tprod (ρ₂.tprod ρ₃)).invariants, w = 0)
    (T : M →ₗ[R] M →ₗ[R] M →ₗ[R] R)
    (hT : ∀ g x y z, T (ρ g x) (ρ g y) (ρ g z) = T x y z)
    {x y z : M} (hx : x ∈ isotypic ρ₁ ρ) (hy : y ∈ isotypic ρ₂ ρ) (hz : z ∈ isotypic ρ₃ ρ) :
    T x y z = 0 := by
  -- on generators: vectors in the images of equivariant maps
  have key : ∀ x' ∈ {m | ∃ (f : V₁ →ₗ[R] M) (_ : ∀ g v, f (ρ₁ g v) = ρ g (f v)) (v : V₁), f v = m},
      ∀ y' ∈ {m | ∃ (f : V₂ →ₗ[R] M) (_ : ∀ g v, f (ρ₂ g v) = ρ g (f v)) (v : V₂), f v = m},
      ∀ z' ∈ {m | ∃ (f : V₃ →ₗ[R] M) (_ : ∀ g v, f (ρ₃ g v) = ρ g (f v)) (v : V₃), f v = m},
      T x' y' z' = 0 := by
    rintro _ ⟨f₁, h₁, a, rfl⟩ _ ⟨f₂, h₂, b, rfl⟩ _ ⟨f₃, h₃, c, rfl⟩
    let T' : V₁ →ₗ[R] V₂ →ₗ[R] V₃ →ₗ[R] R :=
      (T.compl₁₂ f₁ f₂).compr₂ (LinearMap.lcomp R R f₃)
    have hT' : ∀ a b c, T' a b c = T (f₁ a) (f₂ b) (f₃ c) := fun _ _ _ => rfl
    rw [← hT']
    refine invariant_trilinear_eq_zero ρ₁ ρ₂ ρ₃ hG hW T' (fun g a b c => ?_) a b c
    simp only [hT', h₁, h₂, h₃, hT]
  -- extend linearly in each variable, one at a time
  have l3 : ∀ x' ∈ {m | ∃ (f : V₁ →ₗ[R] M) (_ : ∀ g v, f (ρ₁ g v) = ρ g (f v)) (v : V₁), f v = m},
      ∀ y' ∈ {m | ∃ (f : V₂ →ₗ[R] M) (_ : ∀ g v, f (ρ₂ g v) = ρ g (f v)) (v : V₂), f v = m},
      ∀ z' ∈ isotypic ρ₃ ρ, T x' y' z' = 0 := fun x' hx' y' hy' z' hz' =>
    (Submodule.span_le (p := LinearMap.ker (T x' y'))).2
      (fun z'' hz'' => key x' hx' y' hy' z'' hz'')
      hz'
  have l2 : ∀ x' ∈ {m | ∃ (f : V₁ →ₗ[R] M) (_ : ∀ g v, f (ρ₁ g v) = ρ g (f v)) (v : V₁), f v = m},
      ∀ y' ∈ isotypic ρ₂ ρ, ∀ z' ∈ isotypic ρ₃ ρ, T x' y' z' = 0 :=
    fun x' hx' y' hy' z' hz' =>
    (Submodule.span_le (p := LinearMap.ker ((T x').flip z'))).2
      (fun y'' hy'' => l3 x' hx' y'' hy'' z' hz') hy'
  exact (Submodule.span_le (p := LinearMap.ker ((T.flip y).flip z))).2
      (fun x'' hx'' => l2 x'' hx'' y hy z hz) hx

/-- The trilinear form `(u, v, w) ↦ I(u v w)` of a linear functional on a commutative algebra. -/
def productForm {A : Type*} [CommRing A] [Algebra R A] (I : A →ₗ[R] R) :
    A →ₗ[R] A →ₗ[R] A →ₗ[R] R :=
  ((LinearMap.mul R A).compr₂ (LinearMap.mul R A)).compr₂ (LinearMap.llcomp R A A R I)

theorem productForm_apply {A : Type*} [CommRing A] [Algebra R A] (I : A →ₗ[R] R) (u v w : A) :
    productForm I u v w = I (u * v * w) := rfl

/-- **The product form is invariant under every algebra endomorphism that preserves `I`.** -/
theorem productForm_invariant {A : Type*} [CommRing A] [Algebra R A] (I : A →ₗ[R] R)
    (f : A →ₐ[R] A) (hf : ∀ u, I (f u) = I u) (u v w : A) :
    productForm I (f u) (f v) (f w) = productForm I u v w := by
  rw [productForm_apply, productForm_apply, ← map_mul, ← map_mul, hf]

/-- **Reflection parity.** If a trilinear form is invariant under an operator `c` and `x, y, z`
are `c`-eigenvectors with signs `ε₁ ε₂ ε₃ = -1`, it vanishes on them (`2` a unit). -/
theorem trilinear_parity_eq_zero {M : Type*} [AddCommGroup M] [Module R M]
    (h2 : IsUnit (2 : R)) (T : M →ₗ[R] M →ₗ[R] M →ₗ[R] R) (c : M →ₗ[R] M)
    (hT : ∀ x y z, T (c x) (c y) (c z) = T x y z) {x y z : M} {ε₁ ε₂ ε₃ : R}
    (hx : c x = ε₁ • x) (hy : c y = ε₂ • y) (hz : c z = ε₃ • z) (hε : ε₁ * ε₂ * ε₃ = -1) :
    T x y z = 0 := by
  have h := hT x y z
  rw [hx, hy, hz] at h
  simp only [map_smul, LinearMap.smul_apply, smul_eq_mul] at h
  have h' : (2 : R) * T x y z = 0 := by
    linear_combination (-1 : R) * h + T x y z * hε
  exact h2.mul_right_eq_zero.1 h'

/-- The sign of a reflection parity (`true` = odd). -/
def sign (p : Bool) : R := if p then -1 else 1

theorem sign_mul_of_odd (pa pb pc : Bool) (h : (Bool.xor pa (Bool.xor pb pc) == false) = false) :
    (sign pa : R) * sign pb * sign pc = -1 := by
  cases pa <;> cases pb <;> cases pc <;> simp_all [sign]


/-- **A typed Schur datum.** A representation `M` of `G` (for Bring's surface: functions, with
`G = S₅`), a reflection `refl`, an invariant trilinear form `T`, a family `V` of types with a
multiplicity table `mult`, and modes `φ a` in the isotypic piece of their type that are reflection
eigenvectors with sign `sign (parity a)`. The field `no_invariants` says that a type triple with
`mult = 0` has no nonzero invariants in its tensor product. -/
structure SchurTypedDatum (ι Λ R G : Type) [CommRing R] [Group G] [Fintype G]
    (mult : ι → ι → ι → ℤ) where
  /-- The representation (functions on the surface). -/
  M : Type
  [addM : AddCommGroup M]
  [modM : Module R M]
  /-- The types, as representations of `G`. -/
  V : ι → Type
  [addV : ∀ t, AddCommGroup (V t)]
  [modV : ∀ t, Module R (V t)]
  ρV : ∀ t, Representation R G (V t)
  ρ : Representation R G M
  refl : M →ₗ[R] M
  T : M →ₗ[R] M →ₗ[R] M →ₗ[R] R
  card_unit : IsUnit (Fintype.card G : R)
  two_unit : IsUnit (2 : R)
  invariant : ∀ g x y z, T (ρ g x) (ρ g y) (ρ g z) = T x y z
  refl_invariant : ∀ x y z, T (refl x) (refl y) (refl z) = T x y z
  type : Λ → ι
  parity : Λ → Bool
  φ : Λ → M
  mem_isotypic : ∀ a, φ a ∈ isotypic (ρV (type a)) ρ
  refl_eigen : ∀ a, refl (φ a) = (sign (parity a) : R) • φ a
  no_invariants : ∀ ta tb tc, mult ta tb tc = 0 →
    ∀ w ∈ ((ρV ta).tprod ((ρV tb).tprod (ρV tc))).invariants, w = 0

namespace SchurTypedDatum

variable {ι Λ R G : Type} [CommRing R] [Group G] [Fintype G] {mult : ι → ι → ι → ℤ}

attribute [instance] addM modM addV modV

/-- The triple products `C_{abc} = T(φ_a, φ_b, φ_c)`. -/
def C (D : SchurTypedDatum ι Λ R G mult) (a b c : Λ) : R := D.T (D.φ a) (D.φ b) (D.φ c)

/-- **The selection rule.** `C_{abc} = 0` when the table vanishes on the three types (Schur) or
an odd number of the three modes are odd (the reflection). -/
theorem selection (D : SchurTypedDatum ι Λ R G mult) (a b c : Λ)
    (h : mult (D.type a) (D.type b) (D.type c) = 0 ∨
      (Bool.xor (D.parity a) (Bool.xor (D.parity b) (D.parity c)) == false) = false) :
    D.C a b c = 0 := by
  rcases h with hN | hp
  · exact trilinear_isotypic_eq_zero _ _ _ D.ρ D.card_unit (D.no_invariants _ _ _ hN) D.T
      D.invariant (D.mem_isotypic a) (D.mem_isotypic b) (D.mem_isotypic c)
  · exact trilinear_parity_eq_zero D.two_unit D.T D.refl D.refl_invariant (D.refl_eigen a)
      (D.refl_eigen b) (D.refl_eigen c) (sign_mul_of_odd _ _ _ hp)

end SchurTypedDatum

end MathlibExt.InvariantTrilinearSchur
