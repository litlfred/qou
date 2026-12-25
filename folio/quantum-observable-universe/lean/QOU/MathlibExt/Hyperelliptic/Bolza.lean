import QOU.MathlibExt.Hyperelliptic.CurveIsomorphism

/-!
# Hyperelliptic function fields with a `ℤ₅`-symmetry: Bolza's curve

Let `k` be algebraically closed with `2 ≠ 0`, and `F / k(x)` of degree 2.

* `exists_curve`: `F = k(x)(y)`, `y² = G(x, 1)`, with `G` a squarefree binary form of
  degree `2g + 2`, `g` the genus of `F`.
* `exists_z5`: an automorphism `σ` of `F` over the line (it preserves `k(x)`), with
  `σ⁵ = 1 ≠ σ`, makes `G` a curve with a faithful `ℤ₅`-symmetry.
* `iso_bolza_of_genus_two`: with `5 ≠ 0` and genus two, `G` is isomorphic to `x⁵ z - z⁶`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

namespace RiemannRoch.Hyperelliptic

open Polynomial BraidKnotOctonion.HyperellipticZ5

variable {k : Type*} [Field k]

/-- A `k`-automorphism of `k(x)` fixing `x` is the identity. -/
theorem eq_of_fix_X (τ : RatFunc k ≃ₐ[k] RatFunc k) (h : τ RatFunc.X = RatFunc.X)
    (u : RatFunc k) : τ u = u := by
  have hp : ∀ p : k[X], τ (algebraMap k[X] (RatFunc k) p) = algebraMap k[X] (RatFunc k) p := by
    intro p
    rw [← RatFunc.aeval_X_left_eq_algebraMap]
    rw [show τ (aeval RatFunc.X p) = aeval (τ RatFunc.X) p from
      (Polynomial.aeval_algHom_apply (τ : RatFunc k →ₐ[k] RatFunc k) _ p).symm, h]
  rw [← RatFunc.num_div_denom u, map_div₀, hp, hp]

variable {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]

/-- **An automorphism over the line fixing `x` and `y` is the identity.** -/
theorem eq_one_of_fixes (hd : Module.finrank (RatFunc k) F = 2) {y : F}
    (hyL : y ∉ Set.range (algebraMap (RatFunc k) F)) (σ : F ≃ₐ[k] F)
    (τ : RatFunc k ≃ₐ[k] RatFunc k)
    (hτ : ∀ u, σ (algebraMap (RatFunc k) F u) = algebraMap (RatFunc k) F (τ u))
    (hx : σ (algebraMap (RatFunc k) F RatFunc.X) = algebraMap (RatFunc k) F RatFunc.X)
    (hy : σ y = y) : σ = 1 := by
  have hτX : τ RatFunc.X = RatFunc.X := by
    apply (algebraMap (RatFunc k) F).injective; rw [← hτ, hx]
  ext z
  obtain ⟨u, v, rfl⟩ := exists_decomp hd hyL z
  rw [map_add, map_mul, hτ, hτ, hy, eq_of_fix_X τ hτX, eq_of_fix_X τ hτX, AlgEquiv.one_apply]

theorem transcendental_x :
    Transcendental k (algebraMap (RatFunc k) F RatFunc.X) :=
  (transcendental_algebraMap_iff (algebraMap (RatFunc k) F).injective).2
    RatFunc.transcendental_X

variable [DecidableEq k] [IsAlgClosed k] [Algebra.IsSeparable (RatFunc k) F]

/-- **A double cover of the line is `y² = G(x, 1)`**, `G` a squarefree binary form of
degree `2g + 2`, `g` the genus. -/
theorem exists_curve (h2 : (2 : k) ≠ 0) (hd : Module.finrank (RatFunc k) F = 2) :
    ∃ (y : F) (G : MvPolynomial (Fin 2) k), y ∉ Set.range (algebraMap (RatFunc k) F) ∧
      y ^ 2 = algebraMap k[X] F (dehom G) ∧ IsCurve (genus k F) G ∧
      2 * genus k F + 2 ≤ (dehom G).natDegree + 1 ∧ Squarefree (dehom G) ∧ dehom G ≠ 0 := by
  obtain ⟨y, f, hf, hsf, hy, hyL⟩ := exists_hyperelliptic_eq h2 hd
  obtain ⟨pb, hgen, hdim⟩ := exists_powerBasis_of_finrank_two hd hyL
  have hg := (genus_hyperelliptic h2 hf hsf hy pb hgen hdim).1
  -- `deg f ≥ 1`: a constant is a square in `k`
  have hD : 1 ≤ f.natDegree := by
    by_contra h0
    push_neg at h0
    obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq (f.coeff 0) two_pos
    have hfc : f = C (s ^ 2) := by rw [hs]; exact eq_C_of_natDegree_eq_zero (by omega)
    apply hyL
    have : (y - algebraMap k F s) * (y + algebraMap k F s) = 0 := by
      rw [hfc, show algebraMap k[X] F (C (s ^ 2)) = algebraMap k F (s ^ 2) from
        (IsScalarTower.algebraMap_apply k k[X] F _).symm, map_pow] at hy
      linear_combination hy
    rcases mul_eq_zero.1 this with h | h
    · exact ⟨algebraMap k (RatFunc k) s, by
        rw [← IsScalarTower.algebraMap_apply]; linear_combination -h⟩
    · exact ⟨-algebraMap k (RatFunc k) s, by
        rw [map_neg, ← IsScalarTower.algebraMap_apply]; linear_combination -h⟩
  obtain ⟨G, hG, hsG, hGf⟩ := exists_form (n := 2 * genus k F + 2) hf hsf (by omega) (by omega)
  exact ⟨y, G, hyL, hGf ▸ hy, ⟨hG, hsG⟩, by rw [hGf]; omega, hGf ▸ hsf, hGf ▸ hf⟩

/-- **A faithful `ℤ₅`-symmetry over the line is a faithful `ℤ₅`-symmetry of the form.** -/
theorem exists_z5 (h2 : (2 : k) ≠ 0) (hd : Module.finrank (RatFunc k) F = 2)
    (σ : F ≃ₐ[k] F) (τ : RatFunc k ≃ₐ[k] RatFunc k)
    (hτ : ∀ u, σ (algebraMap (RatFunc k) F u) = algebraMap (RatFunc k) F (τ u))
    (h5 : σ ^ 5 = 1) (h1 : σ ≠ 1) :
    ∃ (y : F) (G : MvPolynomial (Fin 2) k), y ^ 2 = algebraMap k[X] F (dehom G) ∧
      IntermediateField.adjoin (RatFunc k) {y} = ⊤ ∧
      IsCurve (genus k F) G ∧ HasZ5Symmetry (genus k F) G := by
  obtain ⟨y, G, hyL, hy, hC, hn, hsf, hf⟩ := exists_curve h2 hd
  obtain ⟨φ, hq, hx, hyφ⟩ := exists_curveIso h2 hd hf hsf hy hyL hC.homogeneous rfl hn σ τ hτ
  have hy0 : y ≠ 0 := fun h => hyL ⟨0, by rw [h, map_zero]⟩
  refine ⟨y, G, hy, adjoin_eq_top_of_finrank_two hd hyL, hC,
    φ, isTrivial_iterate σ φ _ transcendental_x hy0 hq hx hyφ h5, fun ht => h1 ?_⟩
  obtain ⟨h1x, h1y⟩ := fixes_of_isTrivial σ φ _ hq hx hyφ ht
  exact eq_one_of_fixes hd hyL σ τ hτ h1x h1y

/-- **Bolza's curve.**  A double cover of the line of genus two with a faithful
`ℤ₅`-symmetry over the line is `y² = G(x, 1)` with `G` isomorphic to `x⁵ z - z⁶`. -/
theorem iso_bolza_of_genus_two (h2 : (2 : k) ≠ 0) (h5k : (5 : k) ≠ 0)
    (hd : Module.finrank (RatFunc k) F = 2) (hg : genus k F = 2)
    (σ : F ≃ₐ[k] F) (τ : RatFunc k ≃ₐ[k] RatFunc k)
    (hτ : ∀ u, σ (algebraMap (RatFunc k) F u) = algebraMap (RatFunc k) F (τ u))
    (h5 : σ ^ 5 = 1) (h1 : σ ≠ 1) :
    ∃ (y : F) (G : MvPolynomial (Fin 2) k), y ^ 2 = algebraMap k[X] F (dehom G) ∧
      IntermediateField.adjoin (RatFunc k) {y} = ⊤ ∧ IsCurve 2 G ∧
      Nonempty (CurveIso (bolza k) G) := by
  obtain ⟨y, G, hy, htop, hC, hZ⟩ := exists_z5 h2 hd σ τ hτ h5 h1
  rw [hg] at hC hZ
  exact ⟨y, G, hy, htop, hC, (hyperelliptic_z5_classification h2 h5k).2.2 G hC hZ⟩

end RiemannRoch.Hyperelliptic
