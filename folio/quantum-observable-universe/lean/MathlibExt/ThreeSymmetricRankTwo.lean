import MathlibExt.ThreeSymmetricTorusCurvature

/-!
# A homogeneous nearly Kähler space with isotropy of rank 2 is determined by its isotropy algebra

Let `𝔤 = 𝔥 ⊕ 𝔪` and `𝔤' = 𝔥' ⊕ 𝔪` be reductive pairs whose isotropy algebras act on `𝔪` and preserve
nearly Kähler structures of dimension 6 with the same tensors `g`, `J` and `P`. Suppose that `𝔥` and
`𝔥'` contain an element that acts by `e i ↦ α i • J (e i)` with generic non-resonant weights, and
that for each pair `i ≠ j` one of the following holds.

* No element of `𝔥` or `𝔥'` mixes the complex lines of `e i` and `e j`.
* Both `𝔥` and `𝔥'` contain an element that acts as the rotation of `e i` to `e j`.

The torus, `𝔲(2)` and `𝔰𝔲(3)` have this property. Then the two pairs have the same connection and
the same curvature (`curvature_unique`). If the isotropy actions are faithful, then a linear
bijection `𝔤 → 𝔤'` that respects the actions of `𝔥` and `𝔥'` and the identity of `𝔪` is an
isomorphism of Lie algebras (`map_lie_of_torus`).

This is the step of Lemma 5.1 for isotropy of rank 2. It uses no classification of compact Lie
algebras: `𝔤` is recovered from the action of `𝔥` on `𝔪`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module

variable {R L L' M : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] [LieRing L'] [LieAlgebra R L']
  [AddCommGroup M] [Module R M]

/-- A reductive pair whose isotropy algebra preserves `g` and `J`, with a connection `Λ` whose
torsion is zero and that preserves `g`. -/
structure IsHermitianPair (g : LinearMap.BilinForm R M) (J : Module.End R M)
    (Λ : M →ₗ[R] Module.End R M) (ι : M →ₗ[R] L) (π : L →ₗ[R] M) : Prop where
  red : IsReductive ι π
  torsion : ∀ x y, Λ x y - Λ y x = π ⁅ι x, ι y⁆
  form : ∀ a x y, π a = 0 → g (π ⁅a, ι x⁆) y = -g x (π ⁅a, ι y⁆)
  complex : ∀ a x, π a = 0 → π ⁅a, ι (J x)⁆ = J (π ⁅a, ι x⁆)

variable {g : LinearMap.BilinForm R M} {J : Module.End R M} {P : M →ₗ[R] M →ₗ[R] M} {μ : R}
  {b : Basis (Fin 3 ⊕ Fin 3) R M} {Λ Λ' : M →ₗ[R] Module.End R M}
  {ι : M →ₗ[R] L} {π : L →ₗ[R] M} {ι' : M →ₗ[R] L'} {π' : L' →ₗ[R] M}

/-- The isotropy curvature is equivariant under the isotropy algebra. -/
theorem IsReductive.isotropyCurvature_equivariant (hr : IsReductive ι π) {a : L} (ha : π a = 0)
    (x y z : M) : π ⁅a, ι (isotropyCurvature ι π x y z)⁆ =
      isotropyCurvature ι π (π ⁅a, ι x⁆) y z + isotropyCurvature ι π x (π ⁅a, ι y⁆) z +
        isotropyCurvature ι π x y (π ⁅a, ι z⁆) := by
  have e : ⁅a, isotropyPart ι π x y⁆ =
      isotropyPart ι π (π ⁅a, ι x⁆) y + isotropyPart ι π x (π ⁅a, ι y⁆) := by
    have h1 : ⁅a, ⁅ι x, ι y⁆⁆ = ⁅ι (π ⁅a, ι x⁆), ι y⁆ + ⁅ι x, ι (π ⁅a, ι y⁆)⁆ := by
      rw [hr.lie_stable a x ha, hr.lie_stable a y ha, leibniz_lie]
    have h3 : π ⁅a, ι (π ⁅ι x, ι y⁆)⁆ = π ⁅a, ⁅ι x, ι y⁆⁆ := by
      have := hr.lie_mem a _ ha (hr.part_mem x y)
      rw [isotropyPart, lie_sub, map_sub, sub_eq_zero] at this
      exact this.symm
    rw [isotropyPart, isotropyPart, isotropyPart, lie_sub, h1,
      ← hr.lie_stable a (π ⁅ι x, ι y⁆) ha, h3, h1, map_add, map_add]
    abel
  change π ⁅a, ι (π ⁅isotropyPart ι π x y, ι z⁆)⁆ = π ⁅isotropyPart ι π (π ⁅a, ι x⁆) y, ι z⁆ +
    π ⁅isotropyPart ι π x (π ⁅a, ι y⁆), ι z⁆ + π ⁅isotropyPart ι π x y, ι (π ⁅a, ι z⁆)⁆
  rw [hr.lie_stable _ z (hr.part_mem x y), hr.lie_stable a z ha, leibniz_lie, e, add_lie, map_add,
    map_add]

theorem isotropyCurvature_anti (x y : M) :
    isotropyCurvature ι π x y = -isotropyCurvature ι π y x := by
  change isotropyAction ι π _ = -isotropyAction ι π _
  rw [← map_neg]
  refine congrArg _ ?_
  rw [isotropyPart, isotropyPart, ← lie_skew (ι x) (ι y), map_neg, map_neg]
  abel

/-- The difference of the curvatures of two pairs with the same connection is a curvature tensor of
Kähler type. -/
theorem IsHermitianPair.sub_curvature (h : IsAdapted g J P μ b) (h2 : IsUnit (2 : R))
    (hsymm : ∀ x y, g x y = g y x) (hgJ : ∀ x y, g (J x) y = -g x (J y))
    (hp : IsHermitianPair g J Λ ι π) (hp' : IsHermitianPair g J Λ ι' π') :
    (∀ x y, (isotropyCurvature ι π - isotropyCurvature ι' π') x y =
      -(isotropyCurvature ι π - isotropyCurvature ι' π') y x) ∧
    (∀ x y z w, g ((isotropyCurvature ι π - isotropyCurvature ι' π') x y z) w =
      -g z ((isotropyCurvature ι π - isotropyCurvature ι' π') x y w)) ∧
    (∀ x y z, (isotropyCurvature ι π - isotropyCurvature ι' π') x y (J z) =
      J ((isotropyCurvature ι π - isotropyCurvature ι' π') x y z)) ∧
    (∀ x y, (isotropyCurvature ι π - isotropyCurvature ι' π') (J x) y =
      -(isotropyCurvature ι π - isotropyCurvature ι' π') x (J y)) ∧
    (∀ x y z, (isotropyCurvature ι π - isotropyCurvature ι' π') x y z +
      (isotropyCurvature ι π - isotropyCurvature ι' π') y z x +
      (isotropyCurvature ι π - isotropyCurvature ι' π') z x y = 0) := by
  have hDg : ∀ x y z w, g ((isotropyCurvature ι π - isotropyCurvature ι' π') x y z) w =
      -g z ((isotropyCurvature ι π - isotropyCurvature ι' π') x y w) := fun x y z w => by
    have e1 := hp.form _ z w (hp.red.part_mem x y)
    have e2 := hp'.form _ z w (hp'.red.part_mem x y)
    simp only [LinearMap.sub_apply, map_sub]
    change g (π ⁅isotropyPart ι π x y, ι z⁆) w - g (π' ⁅isotropyPart ι' π' x y, ι' z⁆) w =
      -(g z (π ⁅isotropyPart ι π x y, ι w⁆) - g z (π' ⁅isotropyPart ι' π' x y, ι' w⁆))
    rw [e1, e2]; ring
  have hD : ∀ x y, (isotropyCurvature ι π - isotropyCurvature ι' π') x y =
      -(isotropyCurvature ι π - isotropyCurvature ι' π') y x := fun x y => by
    simp only [LinearMap.sub_apply]
    rw [isotropyCurvature_anti x y, isotropyCurvature_anti (ι := ι') x y]; abel
  have hDJ : ∀ x y z, (isotropyCurvature ι π - isotropyCurvature ι' π') x y (J z) =
      J ((isotropyCurvature ι π - isotropyCurvature ι' π') x y z) := fun x y z => by
    simp only [LinearMap.sub_apply, map_sub]
    exact congrArg₂ _ (hp.complex _ z (hp.red.part_mem x y))
      (hp'.complex _ z (hp'.red.part_mem x y))
  have hB : ∀ x y z, (isotropyCurvature ι π - isotropyCurvature ι' π') x y z +
      (isotropyCurvature ι π - isotropyCurvature ι' π') y z x +
      (isotropyCurvature ι π - isotropyCurvature ι' π') z x y = 0 := fun x y z => by
    have e1 := bianchi_isotropy hp.torsion x y z
    have e2 := bianchi_isotropy hp'.torsion x y z
    simp only [curvature_apply] at e1 e2
    simp only [LinearMap.sub_apply]
    rw [← sub_self (0 : M)]
    nth_rewrite 1 [← e2]
    rw [← e1]
    abel
  have hJD : ∀ x y, (isotropyCurvature ι π - isotropyCurvature ι' π') (J x) y =
      -(isotropyCurvature ι π - isotropyCurvature ι' π') x (J y) := fun x y => by
    refine LinearMap.ext fun z => h.bijective.1 (LinearMap.ext fun t => ?_)
    have s := pair_symm h2 hsymm (fun x y z => by rw [hD x y]; rfl) hDg hB
    rw [s (J x) y z t, LinearMap.neg_apply, map_neg, LinearMap.neg_apply, s x (J y) z t, hDJ, hgJ]
  exact ⟨hD, hDg, hDJ, hJD, hB⟩

section unique

variable (h : IsAdapted g J P μ b) (hμ : ∀ r : R, r * μ = 0 → r = 0)
  (h2 : IsUnit (2 : R)) (hsymm : ∀ x y, g x y = g y x)
  (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hP : ∀ x y, P x y = -P y x)
  (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z)) (hdJ : ∀ x y, Λ x (J y) - J (Λ x y) = P x y)
include h hμ h2 hsymm hJ hgJ hP hΛ hdJ

/-- The isotropy algebra of a nearly Kähler pair of dimension 6 has complex trace zero. -/
theorem IsHermitianPair.trace_eq_zero (hp : IsHermitianPair g J Λ ι π) {a : L} (ha : π a = 0) :
    ∑ k, g (π ⁅a, ι (b (Sum.inl k))⁆) (J (b (Sum.inl k))) = 0 := by
  have hg : ∀ x, (∀ y, g x y = 0) → x = 0 := fun x hx =>
    h.bijective.1 (by rw [map_zero]; exact LinearMap.ext hx)
  have hcon := hp.red.connection_invariant hp.torsion hg h2 hsymm hΛ hp.form ha
  have hPinv : ∀ x y, π ⁅a, ι (P x y)⁆ = P (π ⁅a, ι x⁆) y + P x (π ⁅a, ι y⁆) := fun x y => by
    rw [← hdJ, ← hdJ, ← hdJ, map_sub, lie_sub, map_sub, hcon, hp.complex _ _ ha,
      hp.complex _ _ ha, hcon, map_add]
    abel
  have hPself : ∀ x, P x x = 0 := fun x => h2.smul_left_cancel.1 (by
    rw [smul_zero, two_smul]
    exact add_eq_zero_iff_eq_neg.2 (hP x x))
  have u := unitary_action h hsymm hJ hgJ hP hPself (P_J_right hJ hdJ)
    (A := isotropyAction ι π a) (fun x y => hp.form a x y ha) (fun x => hp.complex a x ha)
    (b (Sum.inl 0)) (b (Sum.inl 1))
  simp only [isotropyAction_apply] at u
  rw [hPinv, add_sub_cancel_left, sub_self, smul_zero, h.p01, map_smul, ← h.inr] at u
  have t0 : LinearMap.trace R M (J * isotropyAction ι π a) = 0 := hμ _ (by
    have := congrArg (fun v => g v (b (Sum.inr 2))) u
    simp only [map_zero, LinearMap.zero_apply, map_neg, LinearMap.neg_apply, map_smul,
      LinearMap.smul_apply, h.orthonormal, if_true, smul_eq_mul, mul_one] at this
    exact neg_eq_zero.1 this.symm)
  rw [h.trace_eq, Fintype.sum_sum_type] at t0
  refine h2.mul_right_eq_zero.1 ?_
  rw [Finset.mul_sum, ← neg_eq_zero, ← t0, ← Finset.sum_add_distrib, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  have e1 : g (b (Sum.inl k)) ((J * isotropyAction ι π a) (b (Sum.inl k))) =
      -g (π ⁅a, ι (b (Sum.inl k))⁆) (J (b (Sum.inl k))) := by
    change g _ (J (π ⁅a, ι (b (Sum.inl k))⁆)) = _
    rw [hsymm, hgJ]
  have e2 : g (b (Sum.inr k)) ((J * isotropyAction ι π a) (b (Sum.inr k))) =
      -g (π ⁅a, ι (b (Sum.inl k))⁆) (J (b (Sum.inl k))) := by
    change g _ (J (π ⁅a, ι (b (Sum.inr k))⁆)) = _
    rw [h.inr, hp.complex a _ ha, hJ, map_neg, hsymm]
  rw [e1, e2]
  ring

/-- **Two pairs with the same connection have the same curvature** when their isotropy algebras
contain the same maximal torus and mix the same pairs of complex lines. -/
theorem IsHermitianPair.curvature_unique (h3 : IsUnit (3 : R)) (hp : IsHermitianPair g J Λ ι π)
    (hp' : IsHermitianPair g J Λ ι' π') {c : L} {c' : L'} (hc : π c = 0) (hc' : π' c' = 0)
    {α : Fin 3 → R} (hα : ∀ i, π ⁅c, ι (b (Sum.inl i))⁆ = α i • b (Sum.inr i))
    (hcc : ∀ x, π' ⁅c', ι' x⁆ = π ⁅c, ι x⁆) (hn : IsGeneric α)
    (hpair : ∀ i j, i ≠ j →
      ((∀ a, π a = 0 → g (π ⁅a, ι (b (Sum.inl i))⁆) (J (b (Sum.inl j))) = 0) ∧
        ∀ a, π' a = 0 → g (π' ⁅a, ι' (b (Sum.inl i))⁆) (J (b (Sum.inl j))) = 0) ∨
      ∃ a a', π a = 0 ∧ π' a' = 0 ∧ (∀ x, π' ⁅a', ι' x⁆ = π ⁅a, ι x⁆) ∧
        π ⁅a, ι (b (Sum.inl i))⁆ = b (Sum.inl j) ∧ π ⁅a, ι (b (Sum.inl j))⁆ = -b (Sum.inl i)) :
    isotropyCurvature ι π = isotropyCurvature ι' π' := by
  have hinv : ∀ {a : L} {a' : L'}, π a = 0 → π' a' = 0 → (∀ x, π' ⁅a', ι' x⁆ = π ⁅a, ι x⁆) →
      ∀ x y z, isotropyAction ι π a ((isotropyCurvature ι π - isotropyCurvature ι' π') x y z) =
        (isotropyCurvature ι π - isotropyCurvature ι' π') (isotropyAction ι π a x) y z +
        (isotropyCurvature ι π - isotropyCurvature ι' π') x (isotropyAction ι π a y) z +
        (isotropyCurvature ι π - isotropyCurvature ι' π') x y (isotropyAction ι π a z) :=
    fun {a a'} ha ha' haa x y z => by
      have e1 := hp.red.isotropyCurvature_equivariant ha x y z
      have e2 := hp'.red.isotropyCurvature_equivariant ha' x y z
      simp only [haa] at e2
      simp only [LinearMap.sub_apply, map_sub, isotropyAction_apply, e1, e2]
      abel
  obtain ⟨hD, hDg, hDJ, hJD, hB⟩ := hp.sub_curvature h h2 hsymm hgJ hp'
  rw [← sub_eq_zero]
  refine h.eq_zero_of_torus (fun r hr => h2.mul_right_eq_zero.1 hr)
    (fun r hr => h3.mul_right_eq_zero.1 hr) hJ hgJ hsymm hD hDg hDJ hJD hB (fun x y => ?_)
    (A := isotropyAction ι π c) (fun x y => hp.form c x y hc) (fun x => hp.complex c x hc)
    (fun i => by rw [← h.inr]; exact hα i) hn (hinv hc hc' hcc) fun i j hij => ?_
  · have e1 := hp.trace_eq_zero h hμ h2 hsymm hJ hgJ hP hΛ hdJ (hp.red.part_mem x y)
    have e2 := hp'.trace_eq_zero h hμ h2 hsymm hJ hgJ hP hΛ hdJ (hp'.red.part_mem x y)
    simp only [LinearMap.sub_apply, map_sub, Finset.sum_sub_distrib]
    exact (congrArg₂ _ e1 e2).trans (sub_self 0)
  · refine (hpair i j hij).imp (fun hq x y => ?_) ?_
    · simp only [LinearMap.sub_apply, map_sub]
      exact (congrArg₂ _ (hq.1 _ (hp.red.part_mem x y)) (hq.2 _ (hp'.red.part_mem x y))).trans
        (sub_self 0)
    · rintro ⟨a, a', ha, ha', haa, e1, e2⟩
      exact ⟨isotropyAction ι π a, fun x y => hp.form a x y ha, fun x => hp.complex a x ha, e1, e2,
        hinv ha ha' haa⟩

end unique

/-- A linear map that is the identity on `𝔪` and respects the isotropy actions respects the
brackets, if the two pairs have the same connection and the same curvature. -/
theorem IsHermitianPair.map_lie_of_curvature (hp : IsHermitianPair g J Λ ι π)
    (hp' : IsHermitianPair g J Λ ι' π') (φ : L →ₗ[R] L') (hφι : ∀ x, φ (ι x) = ι' x)
    (hφ : ∀ a, π a = 0 → π' (φ a) = 0) (hφπ : ∀ a x, π a = 0 → π' ⁅φ a, ι' x⁆ = π ⁅a, ι x⁆)
    (hfaith : ∀ a, π' a = 0 → (∀ x, π' ⁅a, ι' x⁆ = 0) → a = 0)
    (hW : isotropyCurvature ι π = isotropyCurvature ι' π') (x y : L) :
    φ ⁅x, y⁆ = ⁅φ x, φ y⁆ := by
  -- the three kinds of brackets
  have mm : ∀ x y, φ ⁅ι x, ι y⁆ = ⁅ι' x, ι' y⁆ := fun x y => by
    have e : φ (isotropyPart ι π x y) = isotropyPart ι' π' x y := by
      rw [← sub_eq_zero]
      refine hfaith _ (by rw [map_sub, hφ _ (hp.red.part_mem x y), hp'.red.part_mem, sub_zero])
        fun z => ?_
      rw [sub_lie, map_sub, hφπ _ z (hp.red.part_mem x y), sub_eq_zero]
      exact LinearMap.congr_fun (LinearMap.congr_fun (LinearMap.congr_fun hW x) y) z
    have e1 : ⁅ι x, ι y⁆ = isotropyPart ι π x y + ι (π ⁅ι x, ι y⁆) := (sub_add_cancel _ _).symm
    rw [e1, map_add, e, hφι, ← hp.torsion, hp'.torsion]
    exact sub_add_cancel _ _
  have hm : ∀ a x, π a = 0 → φ ⁅a, ι x⁆ = ⁅φ a, ι' x⁆ := fun a x ha => by
    rw [← hp.red.lie_stable a x ha, hφι, ← hφπ a x ha, hp'.red.lie_stable _ x (hφ a ha)]
  have hh : ∀ a c, π a = 0 → π c = 0 → φ ⁅a, c⁆ = ⁅φ a, φ c⁆ := fun a c ha hc => by
    rw [← sub_eq_zero]
    refine hfaith _ (by rw [map_sub, hφ _ (hp.red.lie_mem a c ha hc),
      hp'.red.lie_mem _ _ (hφ a ha) (hφ c hc), sub_zero]) fun x => ?_
    rw [sub_lie, map_sub, hφπ _ x (hp.red.lie_mem a c ha hc), lie_lie, lie_lie, map_sub, map_sub,
      ← hm a x ha, ← hm c x hc, ← hp.red.lie_stable a x ha, ← hp.red.lie_stable c x hc, hφι, hφι,
      hφπ a _ ha, hφπ c _ hc, sub_self]
  -- the general case
  have split : ∀ x, x = (x - ι (π x)) + ι (π x) := fun x => (sub_add_cancel _ _).symm
  have hz : ∀ x, π (x - ι (π x)) = 0 := fun x => by rw [map_sub, hp.red.proj, sub_self]
  have key : ∀ a c x y, π a = 0 → π c = 0 → φ ⁅a + ι x, c + ι y⁆ = ⁅φ (a + ι x), φ (c + ι y)⁆ :=
    fun a c x y ha hc => by
      have e : φ ⁅ι x, c⁆ = ⁅ι' x, φ c⁆ := by
        rw [← lie_skew (ι x) c, map_neg, hm c x hc, lie_skew]
      simp only [add_lie, lie_add, map_add, hφι, mm, hh a c ha hc, hm a y ha, e]
  rw [split x, split y]
  exact key _ _ _ _ (hz x) (hz y)

/-- **The Lie algebra is determined by its isotropy action.** Let `φ : 𝔤 → 𝔤'` be a linear map that
is the identity on `𝔪` and respects the actions of `𝔥` and `𝔥'`. If the two connections have the
same tensors `g`, `J`, `P` and the action of `𝔥'` is faithful, then `φ` respects the brackets. -/
theorem IsHermitianPair.map_lie_of_torus (h : IsAdapted g J P μ b)
    (hμ : ∀ r : R, r * μ = 0 → r = 0) (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R))
    (hsymm : ∀ x y, g x y = g y x) (hJ : ∀ x, J (J x) = -x)
    (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hP : ∀ x y, P x y = -P y x)
    (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z)) (hdJ : ∀ x y, Λ x (J y) - J (Λ x y) = P x y)
    (hΛ' : ∀ x y z, g (Λ' x y) z = -g y (Λ' x z)) (hdJ' : ∀ x y, Λ' x (J y) - J (Λ' x y) = P x y)
    (hp : IsHermitianPair g J Λ ι π) (hp' : IsHermitianPair g J Λ' ι' π')
    {c : L} (hc : π c = 0) {α : Fin 3 → R}
    (hα : ∀ i, π ⁅c, ι (b (Sum.inl i))⁆ = α i • b (Sum.inr i)) (hn : IsGeneric α)
    (hn' : IsNonResonant α) (φ : L →ₗ[R] L') (hφι : ∀ x, φ (ι x) = ι' x)
    (hφ : ∀ a, π a = 0 → π' (φ a) = 0) (hφπ : ∀ a x, π a = 0 → π' ⁅φ a, ι' x⁆ = π ⁅a, ι x⁆)
    (hfaith : ∀ a, π' a = 0 → (∀ x, π' ⁅a, ι' x⁆ = 0) → a = 0)
    (hpair : ∀ i j, i ≠ j →
      ((∀ a, π a = 0 → g (π ⁅a, ι (b (Sum.inl i))⁆) (J (b (Sum.inl j))) = 0) ∧
        ∀ a, π' a = 0 → g (π' ⁅a, ι' (b (Sum.inl i))⁆) (J (b (Sum.inl j))) = 0) ∨
      ∃ a, π a = 0 ∧ π ⁅a, ι (b (Sum.inl i))⁆ = b (Sum.inl j) ∧
        π ⁅a, ι (b (Sum.inl j))⁆ = -b (Sum.inl i)) (x y : L) :
    φ ⁅x, y⁆ = ⁅φ x, φ y⁆ := by
  have t := hp.red.torsion_eq_zero hp.torsion h2 hsymm hΛ hp.form h hJ hgJ hp.complex hdJ hc hα hn'
  have t' := hp'.red.torsion_eq_zero hp'.torsion h2 hsymm hΛ' hp'.form h hJ hgJ hp'.complex hdJ'
    (hφ c hc) (fun i => (hφπ c _ hc).trans (hα i)) hn'
  obtain rfl : Λ = Λ' := LinearMap.ext fun x => LinearMap.ext fun y =>
    h2.smul_left_cancel.1 ((t x y).trans (t' x y).symm)
  have hW := hp.curvature_unique h hμ h2 hsymm hJ hgJ hP hΛ hdJ h3 hp' hc (hφ c hc) hα
    (fun x => hφπ c x hc) hn fun i j hij => (hpair i j hij).imp_right
      fun ⟨a, ha, e1, e2⟩ => ⟨a, φ a, ha, hφ a ha, fun x => hφπ a x ha, e1, e2⟩
  exact hp.map_lie_of_curvature hp' φ hφι hφ hφπ hfaith hW x y

end MathlibExt.ThreeSymmetric
