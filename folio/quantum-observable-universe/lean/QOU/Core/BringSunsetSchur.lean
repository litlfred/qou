import Mathlib.RepresentationTheory.Invariants
import QOU.Core.BringSpectralSunset

/-!
# The sunset selection rule from invariance and Schur's lemma

Bean `qou-kmno`, for `prop:bring-spectral-sunset-selection`.
The selection rule `(S)` (the field `TypedCut.selection`) is derived here from two facts about the
triple integral `T(u, v, w) = ∫ u v w`: it is invariant under the isometries, and the modes of the
eigenbasis lie in isotypic pieces and are eigenvectors of the reflection. Everything is over a
commutative ring `R` in which `|G|` and `2` are units; no fraction and no field is used.

## Results

* `invariant_functional_eq_zero` (**Schur, averaging form**): a `G`-invariant linear functional on a
  representation with no nonzero invariants is zero. The sum `s = Σ_g g·w` is invariant, so `s = 0`,
  and `|G| · f(w) = f(s) = 0`.
* `invariant_trilinear_eq_zero`: a `G`-invariant trilinear form on `V₁ × V₂ × V₃` is zero when
  `V₁ ⊗ (V₂ ⊗ V₃)` has no nonzero invariants (it factors through an invariant functional there).
* `trilinear_isotypic_eq_zero`: the same for an invariant trilinear form on one representation `M`
  evaluated on three vectors in the isotypic pieces of types `V₁, V₂, V₃` (sums of images of
  equivariant maps).
* `trilinear_parity_eq_zero`: if the form is invariant under an operator `c` and the three vectors
  are `c`-eigenvectors with signs whose product is `-1`, it vanishes on them (`2` a unit).
* `SchurDatum.toTypedCut`, `SchurDatum.selection`: a type-adapted datum (invariant form, modes in
  isotypic pieces, reflection signs, and no invariants on every type triple with `N = 0`) gives
  a `TypedCut` whose selection field is proved, not assumed.

What stays a hypothesis: the invariance of the integral (an analytic fact: isometries preserve the
area form), and, for each of the 200 type triples with `N = 0`, that `ρ_a ⊗ ρ_b ⊗ ρ_c` has no
nonzero invariants. The latter is the character formula `dim (ρ_a ⊗ ρ_b ⊗ ρ_c)^{S₅} = N`
(`serre1977` §2.3; Mathlib's `FDRep.average_char_eq_finrank_invariants` over a field).
-/

namespace QOU.Core.BringSunsetSchur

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
  TensorProduct.lift ((TensorProduct.uncurry R V₂ V₃ R) ∘ₗ T)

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

open QOU.Brings.TripleSelection QOU.Transcendental.Brings.SpectralSunset

/-- **A type-adapted datum for the sunset.** `M` stands for the functions on Bring's surface,
`ρ` for the `S₅`-action (`G = S₅`), `V t` with `ρV t` for the seven irreducible types, `refl` for
the reflection, `T` for the triple integral, and `φ a` for the eigenmode `a`, in the isotypic piece
of its type and a reflection eigenvector. The fields are the facts the Schur argument uses; the
selection rule is then proved (`SchurDatum.selection`), not assumed. -/
structure SchurDatum (Λ R G M : Type*) (V : Fin 7 → Type*) [CommRing R] [Group G] [Fintype G]
    [AddCommGroup M] [Module R M] [∀ t, AddCommGroup (V t)] [∀ t, Module R (V t)] where
  /-- The seven isotypic types, as representations of `G`. -/
  ρV : ∀ t, Representation R G (V t)
  /-- The action on functions, the reflection and the triple form. -/
  ρ : Representation R G M
  refl : M →ₗ[R] M
  T : M →ₗ[R] M →ₗ[R] M →ₗ[R] R
  /-- `|G|` and `2` are units of `R`. -/
  card_unit : IsUnit (Fintype.card G : R)
  two_unit : IsUnit (2 : R)
  /-- The triple form is invariant under `G` and under the reflection. -/
  invariant : ∀ g x y z, T (ρ g x) (ρ g y) (ρ g z) = T x y z
  refl_invariant : ∀ x y z, T (refl x) (refl y) (refl z) = T x y z
  /-- The labelled modes in a finite cut, with weights, types and parities. -/
  cut : Finset Λ
  weight : Λ → R
  type : Λ → Fin 7
  parity : Λ → Bool
  φ : Λ → M
  mem_isotypic : ∀ a, φ a ∈ isotypic (ρV (type a)) ρ
  refl_eigen : ∀ a, refl (φ a) = (sign (parity a) : R) • φ a
  /-- The character formula: a type triple with `N = 0` has no nonzero invariants. -/
  no_invariants : ∀ ta tb tc, tripleMult ta tb tc = 0 →
    ∀ w ∈ ((ρV ta).tprod ((ρV tb).tprod (ρV tc))).invariants, w = 0

namespace SchurDatum

variable {Λ M : Type*} {V : Fin 7 → Type*} [AddCommGroup M] [Module R M]
  [∀ t, AddCommGroup (V t)] [∀ t, Module R (V t)]

/-- The triple products `C_{abc} = T(φ_a, φ_b, φ_c)`. -/
def C (D : SchurDatum Λ R G M V) (a b c : Λ) : R := D.T (D.φ a) (D.φ b) (D.φ c)

/-- **The selection rule (S), proved.** `C_{abc} = 0` on every forbidden typed triple: by Schur
when `N = 0`, by the reflection when an odd number of the modes are odd. -/
theorem selection (D : SchurDatum Λ R G M V) (a b c : Λ)
    (h : allowedParity (D.type a) (D.type b) (D.type c) (D.parity a) (D.parity b) (D.parity c)
      = false) : D.C a b c = 0 := by
  unfold allowedParity at h
  rcases Bool.and_eq_false_iff.1 h with hN | hp
  · have hN' : tripleMult (D.type a) (D.type b) (D.type c) = 0 := by
      simpa using hN
    exact trilinear_isotypic_eq_zero _ _ _ D.ρ D.card_unit (D.no_invariants _ _ _ hN') D.T
      D.invariant (D.mem_isotypic a) (D.mem_isotypic b) (D.mem_isotypic c)
  · exact trilinear_parity_eq_zero D.two_unit D.T D.refl D.refl_invariant (D.refl_eigen a)
      (D.refl_eigen b) (D.refl_eigen c) (sign_mul_of_odd _ _ _ hp)

/-- The `TypedCut` of a Schur datum: its selection field is `SchurDatum.selection`. -/
def toTypedCut (D : SchurDatum Λ R G M V) : TypedCut Λ R where
  cut := D.cut
  weight := D.weight
  type := D.type
  parity := D.parity
  C := D.C
  selection := D.selection

/-- **`prop:bring-spectral-sunset-selection` from invariance and Schur.** For a type-adapted
datum, the cut sunset is the sum over allowed typed triples, it regroups by type, and every
forbidden partial sunset vanishes. -/
theorem sunset_selection_of_schur [DecidableEq Λ] (D : SchurDatum Λ R G M V) :
    D.toTypedCut.sunset = ∑ a ∈ D.cut, ∑ b ∈ D.cut, ∑ c ∈ D.cut,
        (if D.toTypedCut.allowed a b c then D.toTypedCut.term a b c else 0)
    ∧ D.toTypedCut.sunset = ∑ ta : Fin 7 × Bool, ∑ tb : Fin 7 × Bool, ∑ tc : Fin 7 × Bool,
        D.toTypedCut.partial ta.1 tb.1 tc.1 ta.2 tb.2 tc.2
    ∧ ∀ (ta tb tc : Fin 7) (pa pb pc : Bool), allowedParity ta tb tc pa pb pc = false →
        D.toTypedCut.partial ta tb tc pa pb pc = 0 :=
  ⟨sunset_eq_allowed _, sunset_by_type _, partial_forbidden _⟩

/-- **`prop:bring-spectral-sunset-selection`.** For every type-adapted Schur datum (an invariant
triple form, modes in isotypic pieces and reflection eigenvectors, and no invariants on the type
triples with `N = 0`), the selection rule holds, the cut sunset is the sum over allowed typed
triples, it regroups by type with every forbidden partial sunset zero; `572` typed triples are
allowed, `200` of the `343` type triples have `N = 0`, `0 ≤ N ≤ 2`, and `N([2,1³]³) = 0`. -/
theorem spectral_sunset_statement_of_schur {Λ : Type*} [DecidableEq Λ] :
    (∀ D : SchurDatum Λ R G M V, (∀ a b c, D.toTypedCut.allowed a b c = false → D.C a b c = 0)
      ∧ D.toTypedCut.sunset = ∑ a ∈ D.cut, ∑ b ∈ D.cut, ∑ c ∈ D.cut,
          (if D.toTypedCut.allowed a b c then D.toTypedCut.term a b c else 0)
      ∧ D.toTypedCut.sunset = ∑ ta : Fin 7 × Bool, ∑ tb : Fin 7 × Bool, ∑ tc : Fin 7 × Bool,
          D.toTypedCut.partial ta.1 tb.1 tc.1 ta.2 tb.2 tc.2
      ∧ ∀ (ta tb tc : Fin 7) (pa pb pc : Bool), allowedParity ta tb tc pa pb pc = false →
          D.toTypedCut.partial ta tb tc pa pb pc = 0)
    ∧ ((triples.flatMap fun t => [false, true].flatMap fun pa => [false, true].flatMap fun pb =>
        [false, true].map fun pc => allowedParity t.1 t.2.1 t.2.2 pa pb pc).filter id).length = 572
    ∧ ((triples.filter (fun t => tripleMult t.1 t.2.1 t.2.2 = 0)).length = 200
        ∧ triples.length = 343)
    ∧ (∀ a b c : Fin 7, 0 ≤ tripleMult a b c ∧ tripleMult a b c ≤ 2)
    ∧ tripleMult 3 3 3 = 0 :=
  ⟨fun D => ⟨D.selection, D.sunset_selection_of_schur⟩,
    allowed_parity_count, forbidden_count, tripleMult_nonneg_le_two, holomorphic_cubic_forbidden⟩

end SchurDatum

end QOU.Core.BringSunsetSchur
