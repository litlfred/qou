import QOU.MathlibExt.Hyperelliptic.Bolza

/-!
# The equation `y² = x⁵ - 1`

A double cover of the line, of genus two, with a faithful `ℤ₅`-symmetry over the line, is
generated over `k` by `x', y'` with `y'² = x'⁵ - 1`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

namespace RiemannRoch.Hyperelliptic

open Polynomial BraidKnotOctonion.HyperellipticZ5

variable {k : Type*} [Field k]
variable {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]

theorem aeval_eq_algebraMap_dehom (G : MvPolynomial (Fin 2) k) :
    MvPolynomial.aeval ![algebraMap (RatFunc k) F RatFunc.X, 1] G =
      algebraMap k[X] F (dehom G) := by
  rw [show algebraMap k[X] F (dehom G) = (IsScalarTower.toAlgHom k k[X] F) (dehom G) from rfl,
    algHom_dehom, IsScalarTower.toAlgHom_apply, IsScalarTower.algebraMap_apply k[X] (RatFunc k) F,
    RatFunc.algebraMap_X]

theorem aeval_subst {L : Type*} [CommRing L] [Algebra k L] (a b c d : k) (v : Fin 2 → L)
    (G : MvPolynomial (Fin 2) k) :
    MvPolynomial.aeval v (subst a b c d G) =
      MvPolynomial.aeval ![algebraMap k L a * v 0 + algebraMap k L b * v 1,
        algebraMap k L c * v 0 + algebraMap k L d * v 1] G := by
  rw [subst, ← AlgHom.comp_apply, MvPolynomial.comp_aeval]
  congr 2
  funext i
  fin_cases i <;> simp [MvPolynomial.aeval_X, Algebra.smul_def]

theorem mem_adjoin_of_x_y (hd : Module.finrank (RatFunc k) F = 2) {y : F}
    (hyL : y ∉ Set.range (algebraMap (RatFunc k) F)) (E : IntermediateField k F)
    (hx : algebraMap (RatFunc k) F RatFunc.X ∈ E) (hy : y ∈ E) (z : F) : z ∈ E := by
  have hL : ∀ u : RatFunc k, algebraMap (RatFunc k) F u ∈ E := by
    have hp : ∀ p : k[X], algebraMap (RatFunc k) F (algebraMap k[X] (RatFunc k) p) ∈ E := by
      intro p
      rw [← RatFunc.aeval_X_left_eq_algebraMap, ← Polynomial.aeval_algebraMap_apply]
      exact IntermediateField.algebra_adjoin_le_adjoin k _
        (Polynomial.aeval_mem_adjoin_singleton k _) |> fun h =>
          (IntermediateField.adjoin_simple_le_iff.2 hx) h
    intro u
    rw [← RatFunc.num_div_denom u, map_div₀]
    exact div_mem (hp _) (hp _)
  obtain ⟨u, v, rfl⟩ := exists_decomp hd hyL z
  exact add_mem (hL u) (mul_mem (hL v) hy)

variable [DecidableEq k] [IsAlgClosed k] [Algebra.IsSeparable (RatFunc k) F]

/-- **Bolza's equation.**  Over an algebraically closed field with `2 ≠ 0 ≠ 5`, a double
cover `F` of the line of genus two with a faithful `ℤ₅`-symmetry over the line is
`k(x', y')`, `y'² = x'⁵ - 1`. -/
theorem bolza_equation (h2 : (2 : k) ≠ 0) (h5k : (5 : k) ≠ 0)
    (hd : Module.finrank (RatFunc k) F = 2) (hg : genus k F = 2)
    (σ : F ≃ₐ[k] F) (τ : RatFunc k ≃ₐ[k] RatFunc k)
    (hτ : ∀ u, σ (algebraMap (RatFunc k) F u) = algebraMap (RatFunc k) F (τ u))
    (h5 : σ ^ 5 = 1) (h1 : σ ≠ 1) :
    ∃ x' y' : F, y' ^ 2 = x' ^ 5 - 1 ∧ IntermediateField.adjoin k {x', y'} = ⊤ := by
  obtain ⟨y, G, hy, htop, hC, ⟨ψ⟩⟩ := iso_bolza_of_genus_two h2 h5k hd hg σ τ hτ h5 h1
  set x := algebraMap (RatFunc k) F RatFunc.X
  have hyL : y ∉ Set.range (algebraMap (RatFunc k) F) := by
    rintro ⟨w, hw⟩
    have : IntermediateField.adjoin (RatFunc k) {y} = ⊥ := by
      rw [IntermediateField.adjoin_simple_eq_bot_iff, ← hw]
      exact IntermediateField.algebraMap_mem _ _
    rw [htop] at this
    have h1' := congrArg (fun E : IntermediateField (RatFunc k) F => Module.finrank (RatFunc k) E)
      this
    simp only [IntermediateField.finrank_top', IntermediateField.finrank_bot, hd] at h1'
    omega
  set a := ψ.a; set b := ψ.b; set c := ψ.c; set d := ψ.d; set e := ψ.e
  have hdet : a * d - b * c ≠ 0 := ψ.det_unit.ne_zero
  have he : e ≠ 0 := ψ.e_unit.ne_zero
  have htr : Transcendental k x := transcendental_x
  set a' := algebraMap k F a; set b' := algebraMap k F b
  set c' := algebraMap k F c; set d' := algebraMap k F d
  have hQ : c' * x + d' ≠ 0 := by
    intro h0
    have := eq_of_transcendental htr (α := 0) (β := -d) (γ := 0) (δ := c)
      (by simp only [map_zero, zero_mul, zero_add, map_neg]; linear_combination h0)
    apply hdet
    rw [← this.2.2, neg_eq_zero.1 this.2.1]
    ring
  -- `(a x + b)⁵ (c x + d) - (c x + d)⁶ = e² y²`
  have hmap := congrArg (MvPolynomial.aeval ![x, 1]) ψ.map_eq
  rw [aeval_subst, map_mul, MvPolynomial.aeval_C, aeval_eq_algebraMap_dehom, ← hy] at hmap
  simp only [bolza, map_sub, map_mul, map_pow, MvPolynomial.aeval_X, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_fin_one, map_one, mul_one] at hmap
  refine ⟨(a' * x + b') / (c' * x + d'), algebraMap k F e * y / (c' * x + d') ^ 3, ?_, ?_⟩
  · field_simp
    linear_combination -hmap
  · rw [eq_top_iff]
    intro z _
    set E := IntermediateField.adjoin k {(a' * x + b') / (c' * x + d'),
      algebraMap k F e * y / (c' * x + d') ^ 3}
    have hx' : (a' * x + b') / (c' * x + d') ∈ E :=
      IntermediateField.subset_adjoin _ _ (Set.mem_insert _ _)
    have hy' : algebraMap k F e * y / (c' * x + d') ^ 3 ∈ E :=
      IntermediateField.subset_adjoin _ _ (Set.mem_insert_of_mem _ rfl)
    set s := (a' * x + b') / (c' * x + d')
    have hs : s * (c' * x + d') = a' * x + b' := div_mul_cancel₀ _ hQ
    have hden : c' * s - a' ≠ 0 := by
      intro h0
      have h3 : d' * s - b' = 0 := by
        have : x * (c' * s - a') = b' - d' * s := by linear_combination hs
        rw [h0, mul_zero] at this; linear_combination this
      apply hdet
      apply (algebraMap k F).injective
      simp only [map_sub, map_mul, map_zero]
      linear_combination c' * h3 - d' * h0
    have hxE : x ∈ E := by
      have : x = (b' - d' * s) / (c' * s - a') := by
        rw [eq_div_iff hden]; linear_combination hs
      rw [this]
      exact div_mem (sub_mem (E.algebraMap_mem b) (mul_mem (E.algebraMap_mem d) hx'))
        (sub_mem (mul_mem (E.algebraMap_mem c) hx') (E.algebraMap_mem a))
    have hyE : y ∈ E := by
      have hQE : c' * x + d' ∈ E := add_mem (mul_mem (E.algebraMap_mem c) hxE) (E.algebraMap_mem d)
      have : y = algebraMap k F e * y / (c' * x + d') ^ 3 * (c' * x + d') ^ 3 /
          algebraMap k F e := by
        have he' : algebraMap k F e ≠ 0 := (_root_.map_ne_zero _).2 he
        simp only [div_eq_mul_inv]
        have eQ := mul_inv_cancel₀ (pow_ne_zero 3 hQ)
        have eE := mul_inv_cancel₀ he'
        linear_combination (-y * (algebraMap k F e * (algebraMap k F e)⁻¹)) * eQ - y * eE
      rw [this]
      exact div_mem (mul_mem hy' (pow_mem hQE 3)) (E.algebraMap_mem e)
    exact mem_adjoin_of_x_y hd hyL E hxE hyE z

end RiemannRoch.Hyperelliptic
