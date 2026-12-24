import HeckeTemperleyLieb.TwBasisField

/-!
# The classical specialisation `H_{n+1}(1) ≅ R[S_{n+1}]`

Work item `qou-gmfz`, the part of `conj:kazhdan-lusztig-classical-limit` that the literature
gives (Iwahori 1964; Kassel 1995 §X; Mathas 1999 §1.2): at `q = 1` the type-`A` Iwahori–Hecke
algebra *is* the group algebra of the symmetric group, over every commutative ring.

* `specialise`: the algebra map `H_{n+1}(1) → R[S_{n+1}]`, `σ_i ↦ s_i`. At `q = 1` the
  quadratic relation `σ_i² = (q - 1) σ_i + q` reads `σ_i² = 1`, and the braid and commutation
  relations are the Coxeter relations of `S_{n+1}`.
* `specialise_Tw`: it sends the standard basis element `T_w` to `w⁻¹` (the word defining `T_w`
  multiplies its letters on the left, so it lands on the reversed word).
* `specialiseEquiv`: it is an algebra isomorphism. It carries the `T_w` basis
  (`basisTwOfField`, valid over any commutative ring) onto the basis of group elements.

Nothing here needs a field, a Kazhdan–Lusztig basis or a limit: `q = 1` is a ring element and
the specialisation is exact.
-/

namespace QOU.Hecke.ClassicalSpecialisation

open QOU.Hecke QOU.Hecke.TwBasis QOU.Hecke.SymmetricCoxeter
open QOU.Hecke.IwahoriHecke (σ)

variable (R : Type*) [CommRing R] (n : ℕ)

local notation "cs" => permCoxeterSystem n

/-- The images of the generators: the simple reflections, as group-algebra elements. -/
noncomputable def gen (i : Fin n) : MonoidAlgebra R (Equiv.Perm (Fin (n + 1))) :=
  MonoidAlgebra.of R _ ((cs).simple i)

theorem An_adj (i : Fin n) (hi : (i : ℕ) + 1 < n) :
    CoxeterMatrix.Aₙ n i ⟨(i : ℕ) + 1, hi⟩ = 3 := by
  rw [An_val]; simp

theorem An_far (i j : Fin n) (h : (j : ℕ) + 2 ≤ (i : ℕ)) : CoxeterMatrix.Aₙ n i j = 2 := by
  rw [An_val]
  have h1 : (i : ℕ) ≠ j := by omega
  have h2 : ¬((j : ℕ) + 1 = i ∨ (i : ℕ) + 1 = j) := by omega
  simp [h1, h2]

/-- **The specialisation `q = 1`**: `σ_i ↦ s_i`. -/
noncomputable def specialise :
    IwahoriHecke R 1 n →ₐ[R] MonoidAlgebra R (Equiv.Perm (Fin (n + 1))) :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (gen R n), by
    intro x y hxy
    induction hxy with
    | quadratic i =>
        rw [map_mul, FreeAlgebra.lift_ι_apply, gen, ← map_mul,
          CoxeterSystem.simple_mul_simple_self, map_one]
        simp
    | braid i hi =>
        simp only [map_mul, FreeAlgebra.lift_ι_apply, gen]
        simp only [← map_mul]
        congr 1
        refine braid_of_pow_three ((cs).simple_mul_simple_self i)
          ((cs).simple_mul_simple_self _) ?_
        simpa [An_adj n i hi] using (cs).simple_mul_simple_pow i ⟨(i : ℕ) + 1, hi⟩
    | commute i j h =>
        simp only [map_mul, FreeAlgebra.lift_ι_apply, gen]
        simp only [← map_mul]
        congr 1
        refine comm_of_sq_one ((cs).simple_mul_simple_self i) ((cs).simple_mul_simple_self j) ?_
        have := (cs).simple_mul_simple_pow i j
        rw [An_far n i j h, pow_two] at this
        exact this⟩

@[simp] theorem specialise_σ (i : Fin n) : specialise R n (σ R 1 n i) = gen R n i := by
  unfold specialise σ IwahoriHecke.mk
  erw [RingQuot.liftAlgHom_mkAlgHom_apply, FreeAlgebra.lift_ι_apply]

theorem specialise_foldl (ω : List (Fin n)) (h : IwahoriHecke R 1 n) :
    specialise R n (ω.foldl (fun a i => σ R 1 n i * a) h)
      = MonoidAlgebra.of R _ ((cs).wordProd ω.reverse) * specialise R n h := by
  induction ω generalizing h with
  | nil => rw [List.foldl_nil, List.reverse_nil, CoxeterSystem.wordProd_nil, map_one, one_mul]
  | cons i ω ih =>
      rw [List.foldl_cons, ih, map_mul, specialise_σ, gen, List.reverse_cons,
        CoxeterSystem.wordProd_append, CoxeterSystem.wordProd_singleton, map_mul, mul_assoc]

/-- **`T_w ↦ w⁻¹`.** -/
theorem specialise_Tw (w : Equiv.Perm (Fin (n + 1))) :
    specialise R n (Tw R 1 n w) = MonoidAlgebra.of R _ w⁻¹ := by
  rw [Tw, TwOf, specialise_foldl, map_one, mul_one, CoxeterSystem.wordProd_reverse,
    wordProd_reducedWord]

/-- The group-element basis of `R[S_{n+1}]`, indexed through `w ↦ w⁻¹`. -/
noncomputable def invBasis :
    Module.Basis (Equiv.Perm (Fin (n + 1))) R (MonoidAlgebra R (Equiv.Perm (Fin (n + 1)))) :=
  (Finsupp.basisSingleOne).reindex (Equiv.inv _)

theorem invBasis_apply (w : Equiv.Perm (Fin (n + 1))) :
    invBasis R n w = MonoidAlgebra.of R _ w⁻¹ := by
  unfold invBasis
  erw [Module.Basis.reindex_apply, Finsupp.coe_basisSingleOne]
  rfl

theorem specialise_toLinearMap :
    (specialise R n).toLinearMap
      = ((basisTwOfField R 1 n).equiv (invBasis R n) (Equiv.refl _)).toLinearMap :=
  (basisTwOfField R 1 n).ext fun w => by
    rw [AlgHom.toLinearMap_apply, LinearEquiv.coe_coe, Module.Basis.equiv_apply, Equiv.refl_apply,
      invBasis_apply, coe_basisTwOfField, specialise_Tw]

theorem specialise_bijective : Function.Bijective (specialise R n) := by
  have h : ⇑(specialise R n)
      = ⇑((basisTwOfField R 1 n).equiv (invBasis R n) (Equiv.refl _)) :=
    congrArg DFunLike.coe (specialise_toLinearMap R n)
  rw [h]; exact LinearEquiv.bijective _

/-- **`H_{n+1}(1) ≅ R[S_{n+1}]` as `R`-algebras**, over every commutative ring `R`. -/
noncomputable def specialiseEquiv :
    IwahoriHecke R 1 n ≃ₐ[R] MonoidAlgebra R (Equiv.Perm (Fin (n + 1))) :=
  AlgEquiv.ofBijective (specialise R n) (specialise_bijective R n)

@[simp] theorem specialiseEquiv_σ (i : Fin n) :
    specialiseEquiv R n (σ R 1 n i) = MonoidAlgebra.of R _ ((cs).simple i) :=
  specialise_σ R n i

end QOU.Hecke.ClassicalSpecialisation
