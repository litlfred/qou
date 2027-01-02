import MathlibExt.ThreeSymmetricCompactSix
import MathlibExt.ThreeSymmetricSphereProduct

/-!
# Nearly Kähler structures on compact Lie algebras of dimension 6

Let `V` be a real Lie algebra of dimension 6 with centre zero and an invariant inner product. By
`ThreeSymmetricCompactSix` it is the sum of two copies of `𝔰𝔬(3)`. This file writes that result as
an isomorphism with `So3 ℝ × So3 ℝ` (`IsCompactBracket.exists_lieEquiv`) and applies the uniqueness
theorem of `ThreeSymmetricSphereProduct`.

* `IsCompactBracket.nearlyKahler_standard`: every nearly Kähler structure on `V` is the standard one
  for a suitable isomorphism, up to a factor of the metric. No sign remains, because the exchange of
  the two copies changes the sign of the complex structure.

* `IsCompactBracket.nearlyKahler_unique`: two such structures are isomorphic up to a factor.

This settles isotropy zero in Lemma 5.1 and Theorem 1 of Butruille on the level of Lie algebras. The
Lie algebra is not given in advance: only its dimension, its centre and the invariant inner product
are. The inner product states that the group is compact, and it has no relation to the metric `g` of
the nearly Kähler structure.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Proposition 2.5 and Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module So3
open scoped InnerProductSpace

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
  {br : V →ₗ[ℝ] V →ₗ[ℝ] V}

omit [FiniteDimensional ℝ V] in
/-- An ideal of dimension 3 with a basis as in `exists_basis` is a copy of `So3 ℝ`. -/
theorem exists_so3_map {I : Submodule ℝ V} (e : OrthonormalBasis (Fin 3) ℝ I) {l : ℝ} (hl : l ≠ 0)
    (anti : ∀ x y, br x y = -br y x) (h0 : br (e 0) (e 1) = l • (e 2 : V))
    (h1 : br (e 1) (e 2) = l • (e 0 : V)) (h2 : br (e 2) (e 0) = l • (e 1 : V)) :
    ∃ ψ : So3 ℝ →ₗ[ℝ] V, (∀ x, ψ x ∈ I) ∧ Function.Injective ψ ∧
      ∀ x y, ψ ⁅x, y⁆ = br (ψ x) (ψ y) := by
  have z : ∀ x, br x x = 0 := fun x => by
    have h2 : (2 : ℝ) • br x x = 0 := by rw [two_smul]; nth_rw 1 [anti x x]; exact neg_add_cancel _
    exact (smul_eq_zero.mp h2).resolve_left two_ne_zero
  have h0' := (anti (e 1) (e 0)).trans (congrArg _ h0)
  have h1' := (anti (e 2) (e 1)).trans (congrArg _ h1)
  have h2' := (anti (e 0) (e 2)).trans (congrArg _ h2)
  let ψ : So3 ℝ →ₗ[ℝ] V :=
    { toFun := fun x => l⁻¹ • (x 0 • (e 0 : V) + x 1 • (e 1 : V) + x 2 • (e 2 : V))
      map_add' := fun x y => by
        change l⁻¹ • ((x 0 + y 0) • (e 0 : V) + (x 1 + y 1) • (e 1 : V) +
          (x 2 + y 2) • (e 2 : V)) = _
        module
      map_smul' := fun c x => by
        change l⁻¹ • ((c * x 0) • (e 0 : V) + (c * x 1) • (e 1 : V) + (c * x 2) • (e 2 : V)) = _
        simp only [RingHom.id_apply]
        module }
  have hψ : ∀ x, ψ x = l⁻¹ • (x 0 • (e 0 : V) + x 1 • (e 1 : V) + x 2 • (e 2 : V)) := fun _ => rfl
  refine ⟨ψ, fun x => ?_, fun x y hxy => ?_, fun x y => ?_⟩
  · exact I.smul_mem _ (I.add_mem (I.add_mem (I.smul_mem _ (e 0).2) (I.smul_mem _ (e 1).2))
      (I.smul_mem _ (e 2).2))
  · have k : ∀ x i, ⟪(e i : V), ψ x⟫_ℝ = l⁻¹ * x i := fun x i => by
      have o : ∀ i j, ⟪(e i : V), e j⟫_ℝ = if i = j then 1 else 0 := fun i j =>
        orthonormal_iff_ite.1 e.orthonormal i j
      rw [hψ, real_inner_smul_right, inner_add_right, inner_add_right, real_inner_smul_right,
        real_inner_smul_right, real_inner_smul_right, o, o, o]
      fin_cases i <;> simp
    funext i
    have := k x i
    rw [hxy, k] at this
    exact (mul_left_cancel₀ (inv_ne_zero hl) this).symm
  · have hi : l⁻¹ * l = 1 := inv_mul_cancel₀ hl
    let T : V := (x 1 * y 2 - x 2 * y 1) • (e 0 : V) + (x 2 * y 0 - x 0 * y 2) • (e 1 : V) +
      (x 0 * y 1 - x 1 * y 0) • (e 2 : V)
    calc ψ ⁅x, y⁆ = l⁻¹ • T := rfl
      _ = (l⁻¹ * l⁻¹ * l) • T := by rw [mul_assoc, hi, mul_one]
      _ = _ := by
        rw [hψ, hψ]
        simp only [map_smul, map_add, LinearMap.smul_apply, LinearMap.add_apply, z, h0, h1, h2,
          h0', h1', h2', T]
        module

/-- **A Lie algebra of dimension 6 with centre zero and an invariant inner product is
`𝔰𝔬(3) ⊕ 𝔰𝔬(3)`.** -/
theorem IsCompactBracket.exists_lieEquiv (h : IsCompactBracket br) (h6 : finrank ℝ V = 6) :
    ∃ φ : V ≃ₗ[ℝ] So3 ℝ × So3 ℝ, ∀ x y, φ (br x y) = prodLie ℝ (φ x) (φ y) := by
  obtain ⟨I, h1, h2, h3, h4, h5⟩ := h.exists_ideals h6
  have h5' : ∀ x ∈ Iᗮᗮ, ∀ y ∈ Iᗮ, br x y = 0 := fun x hx y hy => by
    rw [Submodule.orthogonal_orthogonal] at hx
    rw [h.anti, h5 y hy x hx, neg_zero]
  obtain ⟨e, l, hl, l0, l1, l2⟩ := h.exists_basis h3 h5 h1
  obtain ⟨f, m, hm, m0, m1, m2⟩ := h.exists_basis h4 h5' h2
  obtain ⟨ψ, a1, a2, a3⟩ := exists_so3_map e hl h.anti l0 l1 l2
  obtain ⟨χ, b1, b2, b3⟩ := exists_so3_map f hm h.anti m0 m1 m2
  let Ψ : So3 ℝ × So3 ℝ →ₗ[ℝ] V := ψ.coprod χ
  have hΨ : ∀ X, Ψ X = ψ X.1 + χ X.2 := fun X => LinearMap.coprod_apply _ _ _
  have inj : Function.Injective Ψ := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro X hX
    rw [hΨ] at hX
    have k1 : ψ X.1 = -χ X.2 := eq_neg_of_add_eq_zero_left hX
    have k2 : ψ X.1 = 0 := by
      have : ⟪ψ X.1, ψ X.1⟫_ℝ = 0 := by
        conv_lhs => rw [k1, inner_neg_left, ← k1]
        rw [real_inner_comm, b1 X.2 _ (a1 X.1), neg_zero]
      exact inner_self_eq_zero.1 this
    have k3 : χ X.2 = 0 := by rw [k2, zero_add] at hX; exact hX
    exact Prod.ext (a2 (k2.trans (map_zero ψ).symm)) (b2 (k3.trans (map_zero χ).symm))
  have dim : finrank ℝ (So3 ℝ × So3 ℝ) = finrank ℝ V := by
    have : finrank ℝ (So3 ℝ) = 3 := finrank_fin_fun ℝ
    have hf : Module.Finite ℝ (So3 ℝ) := inferInstanceAs (Module.Finite ℝ (Fin 3 → ℝ))
    have hr : Module.Free ℝ (So3 ℝ) := inferInstanceAs (Module.Free ℝ (Fin 3 → ℝ))
    rw [finrank_prod, this, h6]
  have hf : Module.Finite ℝ (So3 ℝ) := inferInstanceAs (Module.Finite ℝ (Fin 3 → ℝ))
  let E := LinearEquiv.ofInjectiveOfFinrankEq Ψ inj dim
  have hE : ∀ X, E X = Ψ X := fun _ => rfl
  have mul : ∀ X Y, Ψ (prodLie ℝ X Y) = br (Ψ X) (Ψ Y) := fun X Y => by
    have c1 : br (χ X.2) (ψ Y.1) = 0 := h5 _ (b1 _) _ (a1 _)
    have c2 : br (ψ X.1) (χ Y.2) = 0 := by rw [h.anti, h5 _ (b1 _) _ (a1 _), neg_zero]
    rw [hΨ, hΨ, hΨ, prodLie_apply, a3, b3, map_add, map_add, LinearMap.add_apply,
      LinearMap.add_apply, c1, c2, add_zero, zero_add]
  refine ⟨E.symm, fun x y => ?_⟩
  rw [LinearEquiv.symm_apply_eq, hE, mul, ← hE, ← hE, E.apply_symm_apply, E.apply_symm_apply]

/-- **Every nearly Kähler structure on `V` is the standard one,** for a suitable isomorphism of `V`
with `𝔰𝔬(3) ⊕ 𝔰𝔬(3)`, up to a factor `m` of the metric. Here `K = √3 J`. -/
theorem IsCompactBracket.nearlyKahler_standard (h : IsCompactBracket br) (h6 : finrank ℝ V = 6)
    {g : LinearMap.BilinForm ℝ V} {K : V →ₗ[ℝ] V} {Λ : V →ₗ[ℝ] V →ₗ[ℝ] V}
    (hg : Function.Bijective g) (hsymm : ∀ X Y, g X Y = g Y X)
    (hskew : ∀ X Y, g (K X) Y = -g X (K Y)) (hK : ∀ X, K (K X) = -((3 : ℝ) • X))
    (hΛ : IsLeviCivita g br Λ) (hnk : ∀ X, Λ X (K X) = K (Λ X X)) :
    ∃ φ : V ≃ₗ[ℝ] So3 ℝ × So3 ℝ, (∀ X Y, φ (br X Y) = prodLie ℝ (φ X) (φ Y)) ∧
      (∀ X, φ (K X) = ((φ X).1 - (2 : ℝ) • (φ X).2, (2 : ℝ) • (φ X).1 - (φ X).2)) ∧
      ∃ m : ℝ, m ≠ 0 ∧ ∀ X Y, g X Y = m * (2 * dot ℝ (φ X).1 (φ Y).1 - dot ℝ (φ X).1 (φ Y).2 -
        dot ℝ (φ X).2 (φ Y).1 + 2 * dot ℝ (φ X).2 (φ Y).2) := by
  obtain ⟨φ, hφ⟩ := h.exists_lieEquiv h6
  have hφ' : ∀ X Y, φ.symm (prodLie ℝ X Y) = br (φ.symm X) (φ.symm Y) := fun X Y => by
    rw [LinearEquiv.symm_apply_eq, hφ, φ.apply_symm_apply, φ.apply_symm_apply]
  -- transport the structure
  let g' : LinearMap.BilinForm ℝ (So3 ℝ × So3 ℝ) :=
    LinearMap.compl₁₂ g φ.symm.toLinearMap φ.symm.toLinearMap
  let K' : So3 ℝ × So3 ℝ →ₗ[ℝ] So3 ℝ × So3 ℝ := φ.toLinearMap ∘ₗ K ∘ₗ φ.symm.toLinearMap
  let Λ' : So3 ℝ × So3 ℝ →ₗ[ℝ] So3 ℝ × So3 ℝ →ₗ[ℝ] So3 ℝ × So3 ℝ :=
    (LinearMap.compl₁₂ Λ φ.symm.toLinearMap φ.symm.toLinearMap).compr₂ φ.toLinearMap
  have eg : ∀ X Y, g' X Y = g (φ.symm X) (φ.symm Y) := fun _ _ => rfl
  have eK : ∀ X, K' X = φ (K (φ.symm X)) := fun _ => rfl
  have eΛ : ∀ X Y, Λ' X Y = φ (Λ (φ.symm X) (φ.symm Y)) := fun _ _ => rfl
  have bij : Function.Bijective g' := by
    have hf : Module.Finite ℝ (So3 ℝ) := inferInstanceAs (Module.Finite ℝ (Fin 3 → ℝ))
    have inj : Function.Injective g' := by
      rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      intro X hX
      have : g (φ.symm X) = 0 := LinearMap.ext fun Y => by
        have := LinearMap.congr_fun hX (φ Y)
        rwa [eg, φ.symm_apply_apply] at this
      exact φ.symm.map_eq_zero_iff.1 (hg.1 (this.trans (map_zero g).symm))
    exact ⟨inj, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
      (Subspace.dual_finrank_eq).symm).1 inj⟩
  obtain ⟨α, m, Q, Q', hα, hm, q1, q2, q3, k1, k2, g1, g2, g3⟩ :=
    prod_nearlyKahler_unique (R := ℝ) (IsUnit.mk0 2 two_ne_zero) (IsUnit.mk0 3 three_ne_zero)
      (g := g') (K := K') (Λ := Λ') bij (fun X Y => hsymm _ _)
      (fun X Y => by rw [eg, eg, eK, eK, φ.symm_apply_apply, φ.symm_apply_apply, hskew])
      (fun X => by rw [eK, eK, φ.symm_apply_apply, hK, map_neg, map_smul, φ.apply_symm_apply])
      ⟨fun X Y => by rw [eΛ, eΛ, ← map_sub, hΛ.torsionFree, hφ, φ.apply_symm_apply,
        φ.apply_symm_apply], fun X Y Z => by
          rw [eg, eg, eΛ, eΛ, φ.symm_apply_apply, φ.symm_apply_apply, hΛ.metric]⟩
      (fun X => by rw [eΛ, eΛ, eK, eK, φ.symm_apply_apply, φ.symm_apply_apply, hnk])
  have q4 : ∀ x y, Q' ⁅x, y⁆ = ⁅Q' x, Q' y⁆ := fun x y => by
    rw [← q1 ⁅Q' x, Q' y⁆, q3, q2, q2]
  have split : ∀ X : So3 ℝ × So3 ℝ, X = (X.1, 0) + (0, X.2) := fun X => by simp
  have sym' : ∀ x y : So3 ℝ, g' (0, x) (y, 0) = g' (y, 0) (0, x) := fun _ _ => hsymm _ _
  -- the automorphism preserves the scalar product
  have hQ : ∀ x y, dot ℝ (Q x) (Q y) = dot ℝ x y := fun x y => by
    have k := hskew (φ.symm (x, 0)) (φ.symm (y, 0))
    have k3 : g' (K' (x, 0)) (y, 0) = -g' (x, 0) (K' (y, 0)) := by
      rw [eg, eg, eK, eK, φ.symm_apply_apply, φ.symm_apply_apply, k]
    rw [k1, k1, split (α • x, (2 * α) • Q x), split (α • y, (2 * α) • Q y), map_add, map_add,
      LinearMap.add_apply, g1, sym', g2, g1, g2] at k3
    simp only [map_smul, LinearMap.smul_apply, smul_eq_mul] at k3
    rw [dot_symm (Q y)] at k3
    have ha : α ≠ 0 := fun e => by rw [e, zero_mul] at hα; exact zero_ne_one hα
    exact mul_left_cancel₀ (mul_ne_zero (mul_ne_zero four_ne_zero hm.ne_zero) ha)
      (by linear_combination -k3)
  have gX : ∀ X Y, g' X Y = m * (2 * dot ℝ X.1 Y.1 - dot ℝ X.1 (Q' Y.2) - dot ℝ (Q' X.2) Y.1 +
      2 * dot ℝ (Q' X.2) (Q' Y.2)) := fun X Y => by
    conv_lhs => rw [split X, split Y, map_add, map_add, LinearMap.add_apply,
      LinearMap.add_apply, g1, g2, g3, sym', g2]
    rw [← hQ (Q' X.2) (Q' Y.2), ← hQ X.1 (Q' Y.2), ← hQ (Q' X.2) Y.1, q2, q2, dot_symm (Q Y.1)]
    ring
  have KX : ∀ X, K' X = (α • (X.1 - (2 : ℝ) • Q' X.2), α • Q ((2 : ℝ) • X.1 - Q' X.2)) :=
    fun X => by
      conv_lhs => rw [split X, map_add, k1, k2]
      rw [map_sub, map_smul, q2]
      exact Prod.ext (by change α • X.1 + -((2 * α) • Q' X.2) = _; module)
        (by change (2 * α) • Q X.1 + -(α • X.2) = _; module)
  let S : So3 ℝ ≃ₗ[ℝ] So3 ℝ := LinearEquiv.ofLinear Q' Q (LinearMap.ext q1) (LinearMap.ext q2)
  let φ₁ : V ≃ₗ[ℝ] So3 ℝ × So3 ℝ := φ.trans ((LinearEquiv.refl ℝ _).prodCongr S)
  have e1 : ∀ X, φ₁ X = ((φ X).1, Q' (φ X).2) := fun _ => rfl
  have b1 : ∀ X Y, φ₁ (br X Y) = prodLie ℝ (φ₁ X) (φ₁ Y) := fun X Y => by
    rw [e1, e1, e1, hφ, prodLie_apply, prodLie_apply, q4]
  have hKφ : ∀ X, φ (K X) = K' (φ X) := fun X => by rw [eK, φ.symm_apply_apply]
  have c1 : ∀ X, φ₁ (K X) = α • ((φ₁ X).1 - (2 : ℝ) • (φ₁ X).2, (2 : ℝ) • (φ₁ X).1 - (φ₁ X).2) :=
    fun X => by
      rw [e1, hKφ, KX, e1]
      exact Prod.ext rfl (by
        change Q' (α • Q _) = α • _
        rw [map_smul, q1])
  have d1 : ∀ X Y, g X Y = m * (2 * dot ℝ (φ₁ X).1 (φ₁ Y).1 - dot ℝ (φ₁ X).1 (φ₁ Y).2 -
      dot ℝ (φ₁ X).2 (φ₁ Y).1 + 2 * dot ℝ (φ₁ X).2 (φ₁ Y).2) := fun X Y => by
    have := gX (φ X) (φ Y)
    rwa [eg, φ.symm_apply_apply, φ.symm_apply_apply] at this
  rcases mul_self_eq_one_iff.1 hα with ha | ha
  · exact ⟨φ₁, b1, fun X => by rw [c1, ha, one_smul], m, hm.ne_zero, d1⟩
  · -- the exchange of the two copies changes the sign
    refine ⟨φ₁.trans (LinearEquiv.prodComm ℝ _ _), fun X Y => ?_, fun X => ?_, m, hm.ne_zero,
      fun X Y => ?_⟩
    · change Prod.swap (φ₁ (br X Y)) = prodLie ℝ (φ₁ X).swap (φ₁ Y).swap
      rw [b1]; rfl
    · change Prod.swap (φ₁ (K X)) = ((φ₁ X).2 - (2 : ℝ) • (φ₁ X).1, (2 : ℝ) • (φ₁ X).2 - (φ₁ X).1)
      rw [c1, ha]
      exact Prod.ext (by change (-1 : ℝ) • ((2 : ℝ) • (φ₁ X).1 - (φ₁ X).2) = _; module)
        (by change (-1 : ℝ) • ((φ₁ X).1 - (2 : ℝ) • (φ₁ X).2) = _; module)
    · change _ = m * (2 * dot ℝ (φ₁ X).2 (φ₁ Y).2 - dot ℝ (φ₁ X).2 (φ₁ Y).1 -
        dot ℝ (φ₁ X).1 (φ₁ Y).2 + 2 * dot ℝ (φ₁ X).1 (φ₁ Y).1)
      rw [d1]; ring

/-- **Uniqueness.** Two nearly Kähler structures on Lie algebras of dimension 6 with centre zero and
an invariant inner product are isomorphic, up to a factor of the metric. -/
theorem IsCompactBracket.nearlyKahler_unique (h : IsCompactBracket br) (h6 : finrank ℝ V = 6)
    {V' : Type*} [NormedAddCommGroup V'] [InnerProductSpace ℝ V'] [FiniteDimensional ℝ V']
    {br' : V' →ₗ[ℝ] V' →ₗ[ℝ] V'} (h' : IsCompactBracket br') (h6' : finrank ℝ V' = 6)
    {g : LinearMap.BilinForm ℝ V} {K : V →ₗ[ℝ] V} {Λ : V →ₗ[ℝ] V →ₗ[ℝ] V}
    (hg : Function.Bijective g) (hsymm : ∀ X Y, g X Y = g Y X)
    (hskew : ∀ X Y, g (K X) Y = -g X (K Y)) (hK : ∀ X, K (K X) = -((3 : ℝ) • X))
    (hΛ : IsLeviCivita g br Λ) (hnk : ∀ X, Λ X (K X) = K (Λ X X))
    {g' : LinearMap.BilinForm ℝ V'} {K' : V' →ₗ[ℝ] V'} {Λ' : V' →ₗ[ℝ] V' →ₗ[ℝ] V'}
    (hg' : Function.Bijective g') (hsymm' : ∀ X Y, g' X Y = g' Y X)
    (hskew' : ∀ X Y, g' (K' X) Y = -g' X (K' Y)) (hK' : ∀ X, K' (K' X) = -((3 : ℝ) • X))
    (hΛ' : IsLeviCivita g' br' Λ') (hnk' : ∀ X, Λ' X (K' X) = K' (Λ' X X)) :
    ∃ φ : V ≃ₗ[ℝ] V', (∀ X Y, φ (br X Y) = br' (φ X) (φ Y)) ∧ (∀ X, φ (K X) = K' (φ X)) ∧
      ∃ r : ℝ, r ≠ 0 ∧ ∀ X Y, g' (φ X) (φ Y) = r * g X Y := by
  obtain ⟨φ, a1, a2, m, hm, a3⟩ := h.nearlyKahler_standard h6 hg hsymm hskew hK hΛ hnk
  obtain ⟨ψ, b1, b2, n, hn, b3⟩ := h'.nearlyKahler_standard h6' hg' hsymm' hskew' hK' hΛ' hnk'
  refine ⟨φ.trans ψ.symm, fun X Y => ?_, fun X => ?_, n / m, div_ne_zero hn hm, fun X Y => ?_⟩ <;>
    simp only [LinearEquiv.trans_apply]
  · rw [LinearEquiv.symm_apply_eq, a1, b1, ψ.apply_symm_apply, ψ.apply_symm_apply]
  · rw [LinearEquiv.symm_apply_eq, a2, b2, ψ.apply_symm_apply]
  · rw [b3, a3, ψ.apply_symm_apply, ψ.apply_symm_apply, ← mul_assoc, div_mul_cancel₀ _ hm]

end MathlibExt.ThreeSymmetric
