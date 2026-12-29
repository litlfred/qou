import MathlibExt.SymSquareInvariantForm

/-!
# The symmetric-square gate, every item

`knot_holonomy_self_dual_routes_every_item` puts the four results of `MathlibExt.SymSquareInvariantForm` on symmetric invariant forms
into one statement, for a group acting on a free module of finite rank `≥ 2` over a nonzero commutative ring.
-/

set_option autoImplicit false

namespace MathlibExt.SymSq

/-- **Every item of `prop:knot-holonomy-self-dual-routes`.** `Γ` is a group and `V` a free module of finite rank `r ≥ 2` over a
nonzero commutative ring `R`. (1) If `V` is self-dual by an invariant form that is symmetric or antisymmetric, `Sym² V` has a nonzero
symmetric invariant form. (2) So it does if `r = 2` and `Γ` acts with determinant one; its rank is `3`. (3) If `Γ` acts by
automorphisms up to scalars, `g ↦ T g` with `T (g h) = c (g, h) T g T h` for units `c (g, h)`, conjugation is an action on the
endomorphisms of trace `0`, a module of rank `r² - 1`, and the trace form is nonzero, symmetric and invariant. (4) If some `g` acts
unipotently and `χ(g)² - 1` is not a zero divisor, `χ ⊗ Sym² V` has no nonzero invariant bilinear form; if `r = 2` and `Γ` acts with
determinant one, its determinant is `χ³`. -/
theorem knot_holonomy_self_dual_routes_every_item {R V Γ : Type*} [CommRing R] [Nontrivial R] [AddCommGroup V] [Module R V]
    [Module.Free R V] [Module.Finite R V] [Group Γ] (hr : 2 ≤ Module.finrank R V) :
    (∀ (ρ : Representation R Γ V) (ω : V →ₗ[R] V →ₗ[R] R), Function.Surjective ω.flip → ∀ ε : R, ε ^ 2 = 1 →
      (∀ x y, ω y x = ε * ω x y) → (∀ g x y, ω (ρ g x) (ρ g y) = ω x y) →
      ∃ B : SymSq R V →ₗ[R] SymSq R V →ₗ[R] R, B ≠ 0 ∧ (∀ s t, B t s = B s t) ∧ ∀ g s t, B (rep ρ g s) (rep ρ g t) = B s t) ∧
    (Module.finrank R V = 2 → ∀ ρ : Representation R Γ V, (∀ g, LinearMap.det (ρ g) = 1) →
      Module.finrank R (SymSq R V) = 3 ∧
      ∃ B : SymSq R V →ₗ[R] SymSq R V →ₗ[R] R, B ≠ 0 ∧ (∀ s t, B t s = B s t) ∧ ∀ g s t, B (rep ρ g s) (rep ρ g t) = B s t) ∧
    (∀ (T : Γ → V ≃ₗ[R] V) (c : Γ → Γ → Rˣ), (∀ g h x, T (g * h) x = (c g h : R) • T g (T h x)) →
      (∀ g h x, conjTraceless (T (g * h)) x = conjTraceless (T g) (conjTraceless (T h) x)) ∧
      Module.finrank R (LinearMap.ker (LinearMap.trace R V)) = Module.finrank R V ^ 2 - 1 ∧
      ∃ B : LinearMap.ker (LinearMap.trace R V) →ₗ[R] LinearMap.ker (LinearMap.trace R V) →ₗ[R] R,
        B ≠ 0 ∧ (∀ x y, B y x = B x y) ∧ ∀ g x y, B (conjTraceless (T g) x) (conjTraceless (T g) y) = B x y) ∧
    ∀ (ρ : Representation R Γ V) (χ : Γ →* Rˣ),
      (∀ g, IsNilpotent (ρ g - 1) → (χ g : R) ^ 2 - 1 ∈ nonZeroDivisors R → ∀ B : SymSq R V →ₗ[R] SymSq R V →ₗ[R] R,
        (∀ h s t, B ((χ h : R) • rep ρ h s) ((χ h : R) • rep ρ h t) = B s t) → B = 0) ∧
      (Module.finrank R V = 2 → (∀ g, LinearMap.det (ρ g) = 1) → ∀ g, LinearMap.det ((χ g : R) • rep ρ g) = (χ g : R) ^ 3) := by
  refine ⟨fun ρ ω hω ε hε hs hG => exists_symm_invariant_form hr ρ ω hω ((sq ε).symm.trans hε) hs hG,
    fun h2 ρ hd => exists_symm_invariant_form_of_rank_two h2 ρ hd, fun T c hT => ?_, fun ρ χ => ⟨fun g hg hχ B hB => ?_, fun h2 hd g => ?_⟩⟩
  · obtain ⟨h1, h2, h3, h4⟩ := traceForm_symm_invariant_ne_zero (R := R) (V := V) hr
    refine ⟨fun g h x => Subtype.ext (LinearMap.ext fun v => ?_), by omega, traceForm R V, h2, h3, fun g => h4 (T g)⟩
    change T (g * h) (x.1 ((T (g * h)).symm v)) = T g (T h (x.1 ((T h).symm ((T g).symm v))))
    have e : (T (g * h)).symm v = (((c g h)⁻¹ : Rˣ) : R) • (T h).symm ((T g).symm v) := by
      rw [LinearEquiv.symm_apply_eq, map_smul, hT, smul_smul, Units.inv_mul, one_smul, LinearEquiv.apply_symm_apply,
        LinearEquiv.apply_symm_apply]
    rw [e, map_smul, map_smul, hT, smul_smul, Units.inv_mul, one_smul]
  · exact no_invariant_form_twist ρ ((Units.coeHom R).comp χ) hg (by rw [← sq]; exact hχ) hB
  · have h := det_map (Module.finBasisOfFinrankEq R V h2) (ρ g)
    haveI := (finrank_eq (R := R) (V := V)).1
    have h3 : Module.finrank R (SymSq R V) = 3 := by rw [finrank_eq.2, h2]; rfl
    rw [LinearMap.det_smul, h3]
    change _ * LinearMap.det (map (ρ g)) = _
    rw [h, hd, one_pow, mul_one]

end MathlibExt.SymSq
