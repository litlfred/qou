import QOU.MathlibExt.Hyperelliptic.Rebase

/-!
# Every curve of genus two with a faithful `ℤ₅`-symmetry is `y² = x⁵ - 1`

Over an algebraically closed field `k` with `2 ≠ 0 ≠ 5`, for any function field `F / k` of
genus two (finite and separable over some `k(x)`) and any `k`-automorphism `σ` of `F` with
`σ⁵ = 1 ≠ σ`: `F = k(x', y')` with `y'² = x'⁵ - 1` (`bolza_of_genus_two`).

The double cover is the canonical pencil `L(W) = span{1, h}` (`V3`), and `σ` preserves `k(h)`
because it carries `L(W)` to a multiple of itself (`V2`); nothing about `σ` and `x` is assumed.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open IsDedekindDomain Polynomial nonZeroDivisors

namespace RiemannRoch

/-- An extension of degree two is separable when `2 ≠ 0`. -/
theorem isSeparable_of_finrank_two {K L : Type*} [Field K] [Field L] [Algebra K L]
    [FiniteDimensional K L] (h2 : (2 : K) ≠ 0) (hd : Module.finrank K L = 2) :
    Algebra.IsSeparable K L := by
  refine ⟨fun z => ?_⟩
  have hint := Algebra.IsIntegral.isIntegral (R := K) z
  have hirr := minpoly.irreducible hint
  rw [IsSeparable, Polynomial.separable_iff_derivative_ne_zero hirr]
  have hdeg : (minpoly K z).natDegree ≤ 2 := hd ▸ minpoly.natDegree_le z
  have hpos : 0 < (minpoly K z).natDegree := minpoly.natDegree_pos hint
  have hm := minpoly.monic hint
  intro h0
  have h1 := congrArg (coeff · ((minpoly K z).natDegree - 1)) h0
  simp only [coeff_derivative, coeff_zero] at h1
  rw [Nat.sub_add_cancel hpos, hm.coeff_natDegree, one_mul] at h1
  interval_cases hd' : (minpoly K z).natDegree
  · norm_num at h1
  · norm_num at h1; exact h2 (by linear_combination h1)

theorem liftAlgHom_algebraMap' {k L : Type*} [Field k] [Field L] [Algebra k L]
    (φ : k[X] →ₐ[k] L) (hφ : k[X]⁰ ≤ L⁰.comap φ) (p : k[X]) :
    RatFunc.liftAlgHom φ hφ (algebraMap k[X] (RatFunc k) p) = φ p := by
  have := RatFunc.liftAlgHom_apply_div φ hφ p 1
  rwa [map_one, div_one, map_one, div_one] at this

section main

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

theorem closed_of_isAlgClosed [IsAlgClosed k] :
    ∀ f : F, IsAlgebraic k f → f ∈ Set.range (algebraMap k F) := fun f hf =>
  minpoly.mem_range_of_degree_eq_one k f
    (IsAlgClosed.degree_eq_one_of_irreducible k (minpoly.irreducible hf.isIntegral))

/-- An automorphism of `F` maps `h` into `k(h)`, for `L(W) = span{1, h}` canonical. -/
theorem exists_frac_of_pencil (σ : F ≃ₐ[k] F) {W : Divisor (chart₁ k F) (chart₂ k F)} {h : F}
    (hW0 : 0 ≤ W)
    (hRR : ∀ D : Divisor (chart₁ k F) (chart₂ k F),
      (Module.finrank k (L k F D) : ℤ) - Module.finrank k (L k F (W - D)) =
        deg k D + 1 - genus k F)
    (hdW : deg k W = 2 * genus k F - 2) (hlW : Module.finrank k (L k F W) = genus k F)
    (hLW : L k F W = Submodule.span k {1, h}) :
    ∃ a b c d : k, (algebraMap k F a + algebraMap k F b * h) * σ h =
      algebraMap k F c + algebraMap k F d * h ∧ algebraMap k F a + algebraMap k F b * h ≠ 0 := by
  obtain ⟨f, hf0, hf⟩ := map_L_canonical σ hRR hdW hlW
  have h1 := hf 1 (one_mem_L_of_nonneg hW0)
  rw [map_one, mul_one, hLW] at h1
  have h2 := hf h (by rw [hLW]; exact Submodule.subset_span (by simp))
  rw [hLW] at h2
  obtain ⟨a, b, hab⟩ := Submodule.mem_span_pair.1 h1
  obtain ⟨c, d, hcd⟩ := Submodule.mem_span_pair.1 h2
  simp only [Algebra.smul_def, mul_one] at hab hcd
  exact ⟨a, b, c, d, by rw [hab, hcd], by rw [hab]; exact hf0⟩

variable [DecidableEq k] [IsAlgClosed k]

set_option maxHeartbeats 1000000 in
/-- **Bolza's theorem, with no hypothesis on the coordinate.**  A function field of genus two
over an algebraically closed field with `2 ≠ 0 ≠ 5`, with a `k`-automorphism `σ`,
`σ⁵ = 1 ≠ σ`, is `k(x', y')` with `y'² = x'⁵ - 1`. -/
theorem bolza_of_genus_two (h2 : (2 : k) ≠ 0) (h5k : (5 : k) ≠ 0) (hg : genus k F = 2)
    (σ : F ≃ₐ[k] F) (h5 : σ ^ 5 = 1) (h1 : σ ≠ 1) :
    ∃ x' y' : F, y' ^ 2 = x' ^ 5 - 1 ∧ IntermediateField.adjoin k {x', y'} = ⊤ := by
  have hk := closed_of_isAlgClosed (k := k) (F := F)
  obtain ⟨W, h, hW0, hRR, hdW, hlW, htr, hLW⟩ := exists_canonical_pencil k F hk hg
  haveI : Fact (Transcendental k h) := ⟨htr⟩
  have hhW : h ∈ L k F W := by rw [hLW]; exact Submodule.subset_span (by simp)
  -- `[F : k(h)] ≤ 2`
  have hnot3 : ∀ w : Fin 3 → Rebase k F h, ¬ LinearIndependent (RatFunc k) w := by
    intro w hw
    refine no_three hW0 hdW hhW w fun p hp l => ?_
    have := (Fintype.linearIndependent_iff.1 hw) (fun l => algebraMap k[X] (RatFunc k) (p l))
      (by simp only [Algebra.smul_def, Rebase.algebraMap_ratFunc, Rebase.lift_algebraMap] at hp ⊢
          exact hp) l
    exact (map_eq_zero_iff _ (IsFractionRing.injective k[X] (RatFunc k))).1 this
  have hrank : Module.rank (RatFunc k) (Rebase k F h) ≤ 2 := by
    refine rank_le fun s hs => ?_
    by_contra hc
    push_neg at hc
    have hc' : Fintype.card (Fin 3) ≤ Fintype.card s := by
      rw [Fintype.card_fin, Fintype.card_coe]; omega
    obtain ⟨e⟩ : Nonempty (Fin 3 ↪ s) := Function.Embedding.nonempty_of_card_le hc'
    exact hnot3 (fun i => (e i : Rebase k F h)) (hs.comp e e.injective)
  haveI : FiniteDimensional (RatFunc k) (Rebase k F h) :=
    Module.rank_lt_aleph0_iff.1 (lt_of_le_of_lt hrank (Cardinal.natCast_lt_aleph0))
  have hle : Module.finrank (RatFunc k) (Rebase k F h) ≤ 2 := by
    have := Module.finrank_eq_rank (R := RatFunc k) (M := Rebase k F h)
    exact_mod_cast this ▸ hrank
  -- `[F : k(h)] ≠ 1`: otherwise `F = k(h)` has genus zero
  have hne1 : Module.finrank (RatFunc k) (Rebase k F h) ≠ 1 := by
    intro h1'
    have htop := Subalgebra.bot_eq_top_of_finrank_eq_one h1'
    have hrat : IsRational k h := by
      refine ⟨htr, ?_⟩
      rw [eq_top_iff]
      intro z _
      have hz : Rebase.equiv h z ∈ (⊥ : Subalgebra (RatFunc k) (Rebase k F h)) := by
        rw [htop]; exact Algebra.mem_top
      obtain ⟨u, hu⟩ := Algebra.mem_bot.1 hz
      rw [Rebase.algebraMap_ratFunc] at hu
      have hzu : z = Rebase.lift h u := hu.symm
      rw [hzu, Rebase.lift]; erw [RatFunc.liftAlgHom_apply]
      have hm : ∀ p : k[X], aeval h p ∈ IntermediateField.adjoin k {h} := fun p =>
        IntermediateField.algebra_adjoin_le_adjoin k _ (Polynomial.aeval_mem_adjoin_singleton k _)
      exact div_mem (hm _) (hm _)
    have := (genus_rational hrat).1
    omega
  have hpos : 0 < Module.finrank (RatFunc k) (Rebase k F h) := Module.finrank_pos
  have hd : Module.finrank (RatFunc k) (Rebase k F h) = 2 := by omega
  have h2R : (2 : RatFunc k) ≠ 0 := by
    have := (_root_.map_ne_zero (algebraMap k (RatFunc k))).2 h2; rwa [map_ofNat] at this
  haveI : Algebra.IsSeparable (RatFunc k) (Rebase k F h) := isSeparable_of_finrank_two h2R hd
  have hgR : genus k (Rebase k F h) = 2 := by rw [← genus_congr (Rebase.equiv h), hg]
  -- `σ` preserves `k(h)`
  have hdW' : deg k W = 2 * genus k F - 2 := by rw [hdW, hg]; norm_num
  have hlW' : Module.finrank k (L k F W) = genus k F := by rw [hlW, hg]
  have hfrac : ∀ σ' : F ≃ₐ[k] F, ∃ r : RatFunc k, σ' h = Rebase.lift h r := by
    intro σ'
    obtain ⟨a, b, c, d, he, hne⟩ := exists_frac_of_pencil σ' hW0 hRR hdW' hlW' hLW
    refine ⟨algebraMap k[X] (RatFunc k) (C c + C d * X) /
      algebraMap k[X] (RatFunc k) (C a + C b * X), ?_⟩
    rw [map_div₀, Rebase.lift_algebraMap, Rebase.lift_algebraMap]
    simp only [map_add, map_mul, aeval_C, aeval_X]
    erw [eq_div_iff hne]; rw [mul_comm]; exact he
  -- the restriction of an automorphism to `k(h)`
  have hρ : ∀ σ' : F ≃ₐ[k] F, ∃ ρ : RatFunc k →ₐ[k] RatFunc k,
      ∀ u, σ' (Rebase.lift h u) = Rebase.lift h (ρ u) := by
    intro σ'
    obtain ⟨r, hr⟩ := hfrac σ'
    have hlr : ∀ p : k[X], Rebase.lift h (aeval r p) = σ' (aeval h p) := fun p => by
      rw [← Polynomial.aeval_algHom_apply, ← hr]
      exact Polynomial.aeval_algHom_apply (σ' : F →ₐ[k] F) h p
    have hne : k[X]⁰ ≤ (RatFunc k)⁰.comap (aeval r : k[X] →ₐ[k] RatFunc k) := fun p hp => by
      refine mem_nonZeroDivisors_of_ne_zero fun h0 => ?_
      have h1 := hlr p
      rw [show (aeval r : k[X] →ₐ[k] RatFunc k) p = aeval r p from rfl] at h0
      rw [h0, map_zero] at h1
      exact Rebase.aeval_ne_zero h (nonZeroDivisors.ne_zero hp)
        (σ'.injective (by rw [← h1, map_zero]; (try rfl)))
    refine ⟨RatFunc.liftAlgHom (aeval r) hne, fun u => ?_⟩
    let σR' : Rebase k F h ≃ₐ[k] Rebase k F h :=
      (Rebase.equiv h).symm.trans (σ'.trans (Rebase.equiv h))
    have key : (σR' : Rebase k F h →ₐ[k] Rebase k F h).comp (Rebase.lift h) =
        (Rebase.lift h).comp (RatFunc.liftAlgHom (aeval r) hne) := by
      refine algHom_ext_X _ _ ?_
      rw [AlgHom.comp_apply, AlgHom.comp_apply, ← RatFunc.algebraMap_X,
        liftAlgHom_algebraMap', aeval_X, Rebase.lift_algebraMap, aeval_X]
      exact hr
    exact congrArg (fun φ : RatFunc k →ₐ[k] Rebase k F h => φ u) key
  obtain ⟨ρ, hρσ⟩ := hρ σ
  obtain ⟨ρ', hρσ'⟩ := hρ σ.symm
  have hinjL : Function.Injective (Rebase.lift h) :=
    (algebraMap (RatFunc k) (Rebase k F h)).injective
  let τ : RatFunc k ≃ₐ[k] RatFunc k := AlgEquiv.ofAlgHom ρ ρ'
    (AlgHom.ext fun u => hinjL (by
      rw [AlgHom.comp_apply, ← hρσ, ← hρσ']; erw [AlgEquiv.apply_symm_apply]; rw [AlgHom.id_apply]))
    (AlgHom.ext fun u => hinjL (by
      rw [AlgHom.comp_apply, ← hρσ', ← hρσ]; erw [AlgEquiv.symm_apply_apply]; rw [AlgHom.id_apply]))
  let σR : Rebase k F h ≃ₐ[k] Rebase k F h :=
    (Rebase.equiv h).symm.trans (σ.trans (Rebase.equiv h))
  have hpow : ∀ (n : ℕ) (z : F), (σR ^ n) z = (σ ^ n) z := by
    intro n
    induction n with
    | zero => intro z; rfl
    | succ n ih => intro z; rw [pow_succ, pow_succ]; erw [AlgEquiv.mul_apply, AlgEquiv.mul_apply, ih]; (try rfl)
  have hτ : ∀ u, σR (algebraMap (RatFunc k) (Rebase k F h) u) =
      algebraMap (RatFunc k) (Rebase k F h) (τ u) := fun u => hρσ u
  have hσ5 : σR ^ 5 = 1 := by
    ext z; erw [hpow, h5]; rfl
  have hσ1 : σR ≠ 1 := by
    intro he
    apply h1
    ext z
    have := congrArg (fun φ : Rebase k F h ≃ₐ[k] Rebase k F h => φ z) he
    exact this
  obtain ⟨x', y', hxy, hadj⟩ := Hyperelliptic.bolza_equation (F := Rebase k F h) h2 h5k hd hgR σR τ hτ hσ5 hσ1
  exact ⟨x', y', hxy, hadj⟩

open BraidKnotOctonion.HyperellipticZ5 in
/-- **Hyperelliptic curves with a symmetry of order five.**  Over an algebraically closed `k`
with `2 ≠ 0 ≠ 5`: the least genus `g ≥ 2` of a curve `y² = G(x, z)` with a faithful
`ℤ₅`-symmetry is `2`, attained by `y² = x⁵ z - z⁶`; a function field of degree 2 over `k(x)`
with an automorphism of order 5 preserving `k(x)` is `y² = G(x, 1)` with `G` such a curve of its
genus; a function field of genus 2 with an automorphism of order 5 is `y'² = x'⁵ - 1`. -/
theorem Hyperelliptic.hyperelliptic_z5_curves (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0) :
    IsLeast {g : ℕ | 2 ≤ g ∧ ∃ G : MvPolynomial (Fin 2) k, IsCurve g G ∧ HasZ5Symmetry g G} 2 ∧
    (IsCurve 2 (bolza k) ∧ HasZ5Symmetry 2 (bolza k)) ∧
    (Module.finrank (RatFunc k) F = 2 → ∀ (σ : F ≃ₐ[k] F) (τ : RatFunc k ≃ₐ[k] RatFunc k),
      (∀ w, σ (algebraMap (RatFunc k) F w) = algebraMap (RatFunc k) F (τ w)) →
      σ ^ 5 = 1 → σ ≠ 1 →
      ∃ (y : F) (G : MvPolynomial (Fin 2) k), y ^ 2 = algebraMap k[X] F (dehom G) ∧
        IntermediateField.adjoin (RatFunc k) {y} = ⊤ ∧
        IsCurve (genus k F) G ∧ HasZ5Symmetry (genus k F) G) ∧
    (genus k F = 2 → ∀ σ : F ≃ₐ[k] F, σ ^ 5 = 1 → σ ≠ 1 →
      ∃ x' y' : F, y' ^ 2 = x' ^ 5 - 1 ∧ IntermediateField.adjoin k {x', y'} = ⊤) := by
  obtain ⟨h1, h2', -⟩ := hyperelliptic_z5_classification h2 h5
  exact ⟨h1, h2', fun hd σ τ hτ hσ5 hσ1 => Hyperelliptic.exists_z5 h2 hd σ τ hτ hσ5 hσ1,
    fun hg σ hσ5 hσ1 => bolza_of_genus_two h2 h5 hg σ hσ5 hσ1⟩

end main

end RiemannRoch
