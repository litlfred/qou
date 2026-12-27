import MathlibExt.ThreeSymmetricRankTwo
import MathlibExt.ThreeSymmetricSu2Jacobi

/-!
# The standard `𝔰𝔲(2)` is not the isotropy algebra of a homogeneous nearly Kähler space

Let `𝔤 = 𝔥 ⊕ 𝔪` be a reductive pair with an invariant nearly Kähler structure of dimension 6, and
let `e 0, e 1, e 2` be an adapted unitary basis of `𝔪`. Suppose that `𝔥` contains the two elements
`t = diag(i, -i, 0)` and `r : e 0 ↦ e 1 ↦ -e 0` of the standard `𝔰𝔲(2) ⊂ 𝔰𝔲(3)`. If `𝔥` fixes `e 2`,
then the Jacobi identity gives `p ^ 2 + q ^ 2 + μ ^ 2 = 0` for two elements `p, q` of the base ring
(`IsHermitianPair.sq_add_sq_of_su2`). Over `ℝ` this is impossible, so some element of `𝔥` moves
`e 2` (`IsHermitianPair.not_su2`).

The proof has three steps.

1. The difference `S` between the Levi-Civita connection and the 3-symmetric connection is an
   equivariant map from `𝔪` to `𝔰𝔲(3)`. The weights of `t` leave six parameters for `S`
   (`IsAdapted.entry_eq_zero`).
2. The part of the Jacobi identity in `𝔪` contains the bracket given by `S` and the curvature. The
   curvature has values in `𝔥`, so it drops out of the components that involve `e 2`.
3. The remaining equations for the six parameters give the sum of squares
   (`IsAdapted.su2_jacobi`).

In Lemma 5.1 Butruille excludes the pair `(𝔰𝔲(3) ⊕ 𝔲(1), 𝔰𝔲(2))` with Myers' theorem. Here no list
of Lie algebras is needed.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
  {g : LinearMap.BilinForm R M} {J : Module.End R M} {P : M →ₗ[R] M →ₗ[R] M} {μ : R}

/-- The components of an equivariant map `𝔪 → 𝔰𝔲(3)` that the weights exclude. -/
theorem IsAdapted.entry_eq_zero {b : Basis (Fin 3 ⊕ Fin 3) R M} (h : IsAdapted g J P μ b)
    (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y))
    {A : Module.End R M} (hAg : ∀ x y, g (A x) y = -g x (A y)) (hAJ : ∀ x, A (J x) = J (A x))
    {α : Fin 3 → R} (hα : ∀ i, A (b (Sum.inl i)) = α i • J (b (Sum.inl i)))
    {S : M →ₗ[R] Module.End R M} (hSJ : ∀ x y, S x (J y) = J (S x y))
    (hS : ∀ x y, A (S x y) = S (A x) y + S x (A y)) (i j k : Fin 3)
    (hn : ∀ r : R, (α i ^ 2 - (α j - α k) ^ 2) * r = 0 → r = 0) :
    (g (S (b (Sum.inl i)) (b (Sum.inl k))) (b (Sum.inl j)) = 0 ∧
      g (S (b (Sum.inl i)) (b (Sum.inl k))) (J (b (Sum.inl j))) = 0) ∧
    g (S (J (b (Sum.inl i))) (b (Sum.inl k))) (b (Sum.inl j)) = 0 ∧
      g (S (J (b (Sum.inl i))) (b (Sum.inl k))) (J (b (Sum.inl j))) = 0 := by
  have hα' : ∀ i, A (J (b (Sum.inl i))) = -(α i • b (Sum.inl i)) := fun i => by
    rw [hAJ, hα, map_smul, hJ, smul_neg]
  set v := S (b (Sum.inl i)) (b (Sum.inl k)) with hv
  set w := S (J (b (Sum.inl i))) (b (Sum.inl k)) with hw
  have ev : A v = α i • w + α k • J v := by
    rw [hv, hS, hα, hα, map_smul, LinearMap.smul_apply, map_smul, hSJ]
  have ew : A w = -(α i • v) + α k • J w := by
    rw [hw, hS, hα', hα, map_neg, map_smul, LinearMap.neg_apply, LinearMap.smul_apply, map_smul,
      hSJ]
  have q : ∀ u, g (A u) (b (Sum.inl j)) = -(α j * g u (J (b (Sum.inl j)))) ∧
      g (A u) (J (b (Sum.inl j))) = α j * g u (b (Sum.inl j)) ∧
      g (J u) (b (Sum.inl j)) = -g u (J (b (Sum.inl j))) ∧
      g (J u) (J (b (Sum.inl j))) = g u (b (Sum.inl j)) := fun u => by
    refine ⟨?_, ?_, hgJ _ _, ?_⟩
    · rw [hAg, hα, map_smul, smul_eq_mul]
    · rw [hAg, hα', map_neg, neg_neg, map_smul, smul_eq_mul]
    · rw [hgJ, hJ, map_neg, neg_neg]
  obtain ⟨v1, v2, v3, v4⟩ := q v
  obtain ⟨w1, w2, w3, w4⟩ := q w
  rw [ev, map_add, LinearMap.add_apply, map_smul, map_smul, LinearMap.smul_apply,
    LinearMap.smul_apply, smul_eq_mul, smul_eq_mul] at v1 v2
  rw [ew, map_add, LinearMap.add_apply, map_neg, map_smul, map_smul, LinearMap.neg_apply,
    LinearMap.smul_apply, LinearMap.smul_apply, smul_eq_mul, smul_eq_mul] at w1 w2
  rw [v3] at v1
  rw [v4] at v2
  rw [w3] at w1
  rw [w4] at w2
  refine ⟨⟨hn _ ?_, hn _ ?_⟩, hn _ ?_, hn _ ?_⟩
  · linear_combination (α j - α k) * v2 - α i * w1
  · linear_combination -(α j - α k) * v1 - α i * w2
  · linear_combination α i * v1 + (α j - α k) * w2
  · linear_combination α i * v2 - (α j - α k) * w1

/-- The expansion of a vector in the adapted basis. -/
theorem IsAdapted.expand {b : Basis (Fin 3 ⊕ Fin 3) R M} (h : IsAdapted g J P μ b)
    (hsymm : ∀ x y, g x y = g y x) (v : M) {x0 x1 x2 y0 y1 y2 : R}
    (h0 : g v (b (Sum.inl 0)) = x0) (h1 : g v (b (Sum.inl 1)) = x1) (h2 : g v (b (Sum.inl 2)) = x2)
    (k0 : g v (J (b (Sum.inl 0))) = y0) (k1 : g v (J (b (Sum.inl 1))) = y1)
    (k2 : g v (J (b (Sum.inl 2))) = y2) :
    v = x0 • b (Sum.inl 0) + x1 • b (Sum.inl 1) + x2 • b (Sum.inl 2) +
      (y0 • J (b (Sum.inl 0)) + y1 • J (b (Sum.inl 1)) + y2 • J (b (Sum.inl 2))) := by
  conv_lhs => rw [← h.sum_eq v, Fintype.sum_sum_type, Fin.sum_univ_three, Fin.sum_univ_three]
  simp only [h.inr, hsymm _ v, h0, h1, h2, k0, k1, k2]

/-- The Jacobi identity in `𝔪`. -/
theorem isotropy_jacobi {L : Type*} [LieRing L] [LieAlgebra R L] {ι : M →ₗ[R] L} {π : L →ₗ[R] M}
    (x y z : M) :
    (π ⁅ι (π ⁅ι x, ι y⁆), ι z⁆ + π ⁅ι (π ⁅ι y, ι z⁆), ι x⁆ + π ⁅ι (π ⁅ι z, ι x⁆), ι y⁆) +
      (isotropyCurvature ι π x y z + isotropyCurvature ι π y z x +
        isotropyCurvature ι π z x y) = 0 := by
  have hW : ∀ x y z, isotropyCurvature ι π x y z =
      π ⁅⁅ι x, ι y⁆, ι z⁆ - π ⁅ι (π ⁅ι x, ι y⁆), ι z⁆ := fun x y z => by
    change π ⁅⁅ι x, ι y⁆ - ι (π ⁅ι x, ι y⁆), ι z⁆ = _
    rw [sub_lie, map_sub]
  have e : ⁅⁅ι x, ι y⁆, ι z⁆ + ⁅⁅ι y, ι z⁆, ι x⁆ + ⁅⁅ι z, ι x⁆, ι y⁆ = 0 := by
    rw [← lie_skew ⁅ι x, ι y⁆ (ι z), ← lie_skew ⁅ι y, ι z⁆ (ι x), ← lie_skew ⁅ι z, ι x⁆ (ι y),
      ← neg_eq_zero, ← lie_jacobi (ι x) (ι y) (ι z)]
    abel
  have hj : π ⁅⁅ι x, ι y⁆, ι z⁆ + π ⁅⁅ι y, ι z⁆, ι x⁆ + π ⁅⁅ι z, ι x⁆, ι y⁆ = 0 := by
    rw [← map_add, ← map_add, e, map_zero]
  rw [hW, hW, hW, ← hj]
  abel

/-- The Jacobi identity in `𝔪` for twice the bracket. -/
theorem isotropy_jacobi_double {L : Type*} [LieRing L] [LieAlgebra R L] {ι : M →ₗ[R] L}
    {π : L →ₗ[R] M} {B : M →ₗ[R] M →ₗ[R] M} (hB : ∀ x y, B x y = (2 : R) • π ⁅ι x, ι y⁆)
    (x y z : M) : B (B x y) z + B (B y z) x + B (B z x) y =
      (-4 : R) • (isotropyCurvature ι π x y z + isotropyCurvature ι π y z x +
        isotropyCurvature ι π z x y) := by
  have := isotropy_jacobi (R := R) (ι := ι) (π := π) x y z
  rw [← sub_eq_zero, ← smul_zero (4 : R), ← this]
  simp only [hB, map_smul, LinearMap.smul_apply]
  module

section pair

variable {L : Type*} [LieRing L] [LieAlgebra R L] {b : Basis (Fin 3 ⊕ Fin 3) R M}
  {Λ : M →ₗ[R] Module.End R M} {ι : M →ₗ[R] L} {π : L →ₗ[R] M}
  (h : IsAdapted g J P μ b) (hμ : ∀ r : R, r * μ = 0 → r = 0)
  (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R)) (hsymm : ∀ x y, g x y = g y x)
  (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hP : ∀ x y, P x y = -P y x)
  (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z)) (hdJ : ∀ x y, Λ x (J y) - J (Λ x y) = P x y)
  (hp : IsHermitianPair g J Λ ι π)
include h hμ h2 h3 hsymm hJ hgJ hP hΛ hdJ hp

/-- The torsion defect has values of complex trace zero. -/
theorem IsHermitianPair.torsionDefect_trace (x : M) :
    ∑ k, g (torsionDefect J P Λ x (b (Sum.inl k))) (J (b (Sum.inl k))) = 0 := by
  have hSJ : ∀ y, torsionDefect J P Λ x (J y) = J (torsionDefect J P Λ x y) := fun y => by
    have e : Λ x (J y) = P x y + J (Λ x y) := by rw [← hdJ, sub_add_cancel]
    rw [torsionDefect_apply, torsionDefect_apply, P_J_right hJ hdJ, e]
    rw [two_smul, two_smul, map_neg, hJ, neg_neg, map_sub, map_add, hJ]
    abel
  have f1 := covariantP_eq h h2 hsymm hΛ hJ hgJ hdJ hP x (b (Sum.inl 0)) (b (Sum.inl 1))
  have f2 := covariantP_formula h hμ h2 h3 hsymm hΛ (bianchi_isotropy hp.torsion)
    isotropyCurvature_anti (fun x y z t => hp.form (isotropyPart ι π x y) z t (hp.red.part_mem x y))
    hJ hgJ (fun x y z => hp.complex (isotropyPart ι π x y) z (hp.red.part_mem x y)) hdJ hP
    x (b (Sum.inl 0)) (b (Sum.inl 1))
  change covariantP Λ P x _ _ = _ at f2
  rw [f2, h.p01, map_smul, ← h.inr 2] at f1
  have t0 : LinearMap.trace R M (J * torsionDefect J P Λ x) = 0 := hμ _ (by
    have e : (LinearMap.trace R M (J * torsionDefect J P Λ x)) • (μ • b (Sum.inr 2)) = 0 := by
      change LinearMap.trace R M (J * ((2 : R) • Λ x - J * P x)) • (μ • b (Sum.inr 2)) = 0
      rw [← sub_eq_zero.2 f1]
      module
    have := congrArg (fun v => g v (b (Sum.inr 2))) e
    simpa only [map_smul, LinearMap.smul_apply, h.orthonormal, if_true, smul_eq_mul, mul_one,
      map_zero, LinearMap.zero_apply] using this)
  rw [h.trace_eq, Fintype.sum_sum_type] at t0
  refine h2.mul_right_eq_zero.1 ?_
  rw [Finset.mul_sum, ← neg_eq_zero, ← t0, ← Finset.sum_add_distrib, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  have e1 : g (b (Sum.inl k)) ((J * torsionDefect J P Λ x) (b (Sum.inl k))) =
      -g (torsionDefect J P Λ x (b (Sum.inl k))) (J (b (Sum.inl k))) := by
    change g _ (J (torsionDefect J P Λ x (b (Sum.inl k)))) = _
    rw [hsymm, hgJ]
  have e2 : g (b (Sum.inr k)) ((J * torsionDefect J P Λ x) (b (Sum.inr k))) =
      -g (torsionDefect J P Λ x (b (Sum.inl k))) (J (b (Sum.inl k))) := by
    change g _ (J (torsionDefect J P Λ x (b (Sum.inr k)))) = _
    rw [h.inr, hSJ, hJ, map_neg, hsymm]
  rw [e1, e2]
  ring

/-- **The Jacobi identity for the standard `𝔰𝔲(2)` isotropy.** Let `t` and `r` be elements of `𝔥`
that act as `diag(i, -i, 0)` and as the rotation of `e 0` to `e 1`, and let `𝔥` fix `e 2`. Then
`p ^ 2 + q ^ 2 + μ ^ 2 = 0` for two elements `p, q` of the base ring. -/
theorem IsHermitianPair.sq_add_sq_of_su2 {t r : L} (ht : π t = 0) (hr : π r = 0)
    (t0 : π ⁅t, ι (b (Sum.inl 0))⁆ = J (b (Sum.inl 0)))
    (t1 : π ⁅t, ι (b (Sum.inl 1))⁆ = -J (b (Sum.inl 1)))
    (r0 : π ⁅r, ι (b (Sum.inl 0))⁆ = b (Sum.inl 1))
    (r1 : π ⁅r, ι (b (Sum.inl 1))⁆ = -b (Sum.inl 0))
    (hfix : ∀ a, π a = 0 → π ⁅a, ι (b (Sum.inl 2))⁆ = 0) :
    ∃ p q : R, p ^ 2 + q ^ 2 + μ ^ 2 = 0 := by
  have hg : ∀ x, (∀ y, g x y = 0) → x = 0 := fun x hx =>
    h.bijective.1 (by rw [map_zero]; exact LinearMap.ext hx)
  have c2 : ∀ r : R, 2 * r = 0 → r = 0 := fun r hr => h2.mul_right_eq_zero.1 hr
  have c3 : ∀ r : R, 3 * r = 0 → r = 0 := fun r hr => h3.mul_right_eq_zero.1 hr
  have c4 : ∀ r : R, 4 * r = 0 → r = 0 := fun r hr => c2 _ (c2 _ (by linear_combination hr))
  have hPself : ∀ x, P x x = 0 := fun x => h2.smul_left_cancel.1 (by
    rw [smul_zero, two_smul]
    exact add_eq_zero_iff_eq_neg.2 (hP x x))
  have hPJ := P_J_right hJ hdJ
  -- the torsion defect
  obtain ⟨S, hS0, htr⟩ : ∃ S : M →ₗ[R] Module.End R M,
      (∀ x y, S x y = (2 : R) • Λ x y - J (P x y)) ∧
      ∀ x, ∑ k, g (S x (b (Sum.inl k))) (J (b (Sum.inl k))) = 0 :=
    ⟨torsionDefect J P Λ, fun _ _ => rfl,
      hp.torsionDefect_trace h hμ h2 h3 hsymm hJ hgJ hP hΛ hdJ⟩
  have hSJ : ∀ x y, S x (J y) = J (S x y) := fun x y => by
    have e : Λ x (J y) = P x y + J (Λ x y) := by rw [← hdJ, sub_add_cancel]
    rw [hS0, hS0, hPJ, e, two_smul, two_smul, map_neg, hJ, neg_neg, map_sub, map_add, hJ]
    abel
  have hSg : ∀ x y z, g (S x y) z = -g y (S x z) := fun x y z => by
    have e1 := form_P_right hsymm hΛ hgJ hdJ x y (J z)
    rw [hPJ, map_neg, LinearMap.neg_apply, neg_neg] at e1
    simp only [hS0, map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul]
    linear_combination 2 * hΛ x y z - hgJ (P x y) z + e1 + hsymm (J (P x z)) y
  have hSinv : ∀ {a : L}, π a = 0 → ∀ x y,
      isotropyAction ι π a (S x y) = S (isotropyAction ι π a x) y + S x (isotropyAction ι π a y) :=
    fun {a} ha x y => by
      have hcon := hp.red.connection_invariant hp.torsion hg h2 hsymm hΛ hp.form ha
      have hPi : π ⁅a, ι (P x y)⁆ = P (π ⁅a, ι x⁆) y + P x (π ⁅a, ι y⁆) := by
        rw [← hdJ, ← hdJ, ← hdJ, map_sub, lie_sub, map_sub, hcon, hp.complex _ _ ha,
          hp.complex _ _ ha, hcon, map_add]
        abel
      rw [hS0, hS0, hS0, isotropyAction_apply, isotropyAction_apply, isotropyAction_apply]
      rw [map_sub, lie_sub, map_sub, map_smul, lie_smul, map_smul, hcon, hp.complex _ _ ha, hPi,
        map_add, smul_add]
      abel
  -- the two elements of the isotropy algebra
  have t2 := hfix t ht
  have r2 := hfix r hr
  have aJ : ∀ {a : L}, π a = 0 → ∀ x, isotropyAction ι π a (J x) = J (isotropyAction ι π a x) :=
    fun ha x => hp.complex _ x ha
  have t0' : isotropyAction ι π t (b (Sum.inl 0)) = J (b (Sum.inl 0)) := t0
  have t1' : isotropyAction ι π t (b (Sum.inl 1)) = -J (b (Sum.inl 1)) := t1
  have t2' : isotropyAction ι π t (b (Sum.inl 2)) = 0 := t2
  have r0' : isotropyAction ι π r (b (Sum.inl 0)) = b (Sum.inl 1) := r0
  have r1' : isotropyAction ι π r (b (Sum.inl 1)) = -b (Sum.inl 0) := r1
  have r2' : isotropyAction ι π r (b (Sum.inl 2)) = 0 := r2
  have hα : ∀ i, isotropyAction ι π t (b (Sum.inl i)) =
      (![1, -1, 0] : Fin 3 → R) i • J (b (Sum.inl i)) := fun i => by
    fin_cases i
    · change _ = (1 : R) • J (b (Sum.inl 0)); rw [one_smul]; exact t0'
    · change _ = (-1 : R) • J (b (Sum.inl 1)); rw [neg_smul, one_smul]; exact t1'
    · change _ = (0 : R) • J (b (Sum.inl 2)); rw [zero_smul]; exact t2'
  have ent := h.entry_eq_zero hJ hgJ (fun x y => hp.form t x y ht) (aJ ht) hα (S := S) hSJ
    (hSinv ht)
  have z00 := (ent 0 0 0 fun r hr => by simpa using hr).1
  have z10 := (ent 0 1 0 fun r hr => c3 r (by simp at hr; linear_combination -hr)).1
  have z01 := (ent 0 0 1 fun r hr => c3 r (by simp at hr; linear_combination -hr)).1
  have z11 := (ent 0 1 1 fun r hr => by simpa using hr).1
  have z22 := (ent 0 2 2 fun r hr => by simpa using hr).1
  have y10 := ent 2 1 0 fun r hr => c4 r (by
    change ((0 : R) ^ 2 - (-1 - 1) ^ 2) * r = 0 at hr; linear_combination -hr)
  have y20 := ent 2 2 0 fun r hr => by simpa using hr
  have y21 := ent 2 2 1 fun r hr => by simpa using hr
  have y01 := ent 2 0 1 fun r hr => c4 r (by
    change ((0 : R) ^ 2 - (1 - -1) ^ 2) * r = 0 at hr; linear_combination -hr)
  have y02 := ent 2 0 2 fun r hr => by simpa using hr
  have y12 := ent 2 1 2 fun r hr => by simpa using hr
  have sk : ∀ x y, g (S x y) y = 0 := fun x y => c2 _ (by
    linear_combination hSg x y y - hsymm y (S x y))
  obtain ⟨d, hd⟩ : ∃ d, g (S (b (Sum.inl 0)) (b (Sum.inl 2))) (b (Sum.inl 0)) = d := ⟨_, rfl⟩
  obtain ⟨c, hc⟩ : ∃ c, g (S (b (Sum.inl 0)) (b (Sum.inl 2))) (J (b (Sum.inl 0))) = -c :=
    ⟨_, (neg_neg _).symm⟩
  obtain ⟨f, hf⟩ : ∃ f, g (S (b (Sum.inl 0)) (b (Sum.inl 2))) (b (Sum.inl 1)) = f := ⟨_, rfl⟩
  obtain ⟨a, ha⟩ : ∃ a, g (S (b (Sum.inl 0)) (b (Sum.inl 2))) (J (b (Sum.inl 1))) = -a :=
    ⟨_, (neg_neg _).symm⟩
  obtain ⟨p, hp0⟩ : ∃ p, g (S (b (Sum.inl 2)) (b (Sum.inl 0))) (J (b (Sum.inl 0))) = p := ⟨_, rfl⟩
  obtain ⟨q, hq0⟩ : ∃ q, g (S (J (b (Sum.inl 2))) (b (Sum.inl 0))) (J (b (Sum.inl 0))) = q :=
    ⟨_, rfl⟩
  have m1 : ∀ x k l, g (S x (b (Sum.inl k))) (b (Sum.inl l)) =
      -g (S x (b (Sum.inl l))) (b (Sum.inl k)) := fun x k l => by rw [hSg, hsymm]
  have m2 : ∀ x k l, g (S x (b (Sum.inl k))) (J (b (Sum.inl l))) =
      g (S x (b (Sum.inl l))) (J (b (Sum.inl k))) := fun x k l => by
    rw [hSg, hSJ, ← hgJ, hsymm]
  have s02 : S (b (Sum.inl 0)) (b (Sum.inl 2)) = d • b (Sum.inl 0) - c • J (b (Sum.inl 0)) +
      f • b (Sum.inl 1) - a • J (b (Sum.inl 1)) :=
    (h.expand hsymm _ hd hf z22.1 hc ha z22.2).trans (by module)
  have s00 : S (b (Sum.inl 0)) (b (Sum.inl 0)) = -d • b (Sum.inl 2) - c • J (b (Sum.inl 2)) :=
    (h.expand hsymm _ (sk _ _) z10.1 ((m1 _ _ _).trans (congrArg _ hd)) z00.2 z10.2
      ((m2 _ _ _).trans hc)).trans (by module)
  have s01 : S (b (Sum.inl 0)) (b (Sum.inl 1)) = -f • b (Sum.inl 2) - a • J (b (Sum.inl 2)) :=
    (h.expand hsymm _ z01.1 (sk _ _) ((m1 _ _ _).trans (congrArg _ hf)) z01.2 z11.2
      ((m2 _ _ _).trans ha)).trans (by module)
  have s20 : S (b (Sum.inl 2)) (b (Sum.inl 0)) = p • J (b (Sum.inl 0)) :=
    (h.expand hsymm _ (sk _ _) y10.1.1 y20.1.1 hp0 y10.1.2 y20.1.2).trans (by module)
  have s50 : S (J (b (Sum.inl 2))) (b (Sum.inl 0)) = q • J (b (Sum.inl 0)) :=
    (h.expand hsymm _ (sk _ _) y10.2.1 y20.2.1 hq0 y10.2.2 y20.2.2).trans (by module)
  have rr : ∀ x y, S (isotropyAction ι π r x) y =
      isotropyAction ι π r (S x y) - S x (isotropyAction ι π r y) := fun x y => by
    rw [hSinv hr, add_sub_cancel_right]
  have tt : ∀ x y, S (isotropyAction ι π t x) y =
      isotropyAction ι π t (S x y) - S x (isotropyAction ι π t y) := fun x y => by
    rw [hSinv ht, add_sub_cancel_right]
  have s21 : S (b (Sum.inl 2)) (b (Sum.inl 1)) = p • J (b (Sum.inl 1)) := by
    have := rr (b (Sum.inl 2)) (b (Sum.inl 0))
    rw [r2', map_zero, LinearMap.zero_apply, r0', s20, map_smul, aJ hr, r0'] at this
    exact (sub_eq_zero.1 this.symm).symm
  have s51 : S (J (b (Sum.inl 2))) (b (Sum.inl 1)) = q • J (b (Sum.inl 1)) := by
    have := rr (J (b (Sum.inl 2))) (b (Sum.inl 0))
    rw [aJ hr, r2', map_zero, map_zero, LinearMap.zero_apply, r0', s50, map_smul, aJ hr,
      r0'] at this
    exact (sub_eq_zero.1 this.symm).symm
  have o4 : ∀ i, g (J (b (Sum.inl i))) (J (b (Sum.inl i))) = 1 := fun i => by
    rw [← h.inr, h.orthonormal, if_pos rfl]
  have s22 : S (b (Sum.inl 2)) (b (Sum.inl 2)) = (-2 * p) • J (b (Sum.inl 2)) := by
    suffices hx : g (S (b (Sum.inl 2)) (b (Sum.inl 2))) (J (b (Sum.inl 2))) = -2 * p from
      (h.expand hsymm _ y02.1.1 y12.1.1 (sk _ _) y02.1.2 y12.1.2 hx).trans (by module)
    have := htr (b (Sum.inl 2))
    rw [Fin.sum_univ_three] at this
    rw [s20, s21, map_smul, map_smul, LinearMap.smul_apply, LinearMap.smul_apply, o4, o4,
      smul_eq_mul, mul_one] at this
    linear_combination this
  have s52 : S (J (b (Sum.inl 2))) (b (Sum.inl 2)) = (-2 * q) • J (b (Sum.inl 2)) := by
    suffices hx : g (S (J (b (Sum.inl 2))) (b (Sum.inl 2))) (J (b (Sum.inl 2))) = -2 * q from
      (h.expand hsymm _ y02.2.1 y12.2.1 (sk _ _) y02.2.2 y12.2.2 hx).trans (by module)
    have := htr (J (b (Sum.inl 2)))
    rw [Fin.sum_univ_three] at this
    rw [s50, s51, map_smul, map_smul, LinearMap.smul_apply, LinearMap.smul_apply, o4, o4,
      smul_eq_mul, mul_one] at this
    linear_combination this
  have q1 := fun y => rr (b (Sum.inl 0)) y
  have q3 := fun y => tt (b (Sum.inl 0)) y
  simp only [r0'] at q1
  simp only [t0'] at q3
  have s10 : S (b (Sum.inl 1)) (b (Sum.inl 0)) = f • b (Sum.inl 2) + a • J (b (Sum.inl 2)) := by
    rw [q1, s00, r0', s01]; simp only [map_sub, map_smul, aJ hr, r2', map_zero]; module
  have s11 : S (b (Sum.inl 1)) (b (Sum.inl 1)) = -d • b (Sum.inl 2) - c • J (b (Sum.inl 2)) := by
    rw [q1, s01, r1', map_neg, s00]; simp only [map_sub, map_smul, aJ hr, r2', map_zero]; module
  have s12 : S (b (Sum.inl 1)) (b (Sum.inl 2)) = -f • b (Sum.inl 0) + a • J (b (Sum.inl 0)) +
      d • b (Sum.inl 1) - c • J (b (Sum.inl 1)) := by
    rw [q1, s02, r2', map_zero]
    simp only [map_sub, map_add, map_smul, aJ hr, r0', r1', map_neg]; module
  have s30 : S (J (b (Sum.inl 0))) (b (Sum.inl 0)) =
      -c • b (Sum.inl 2) + d • J (b (Sum.inl 2)) := by
    rw [q3, s00, t0', hSJ, s00]
    simp only [map_sub, map_smul, aJ ht, t2', map_zero, hJ]; module
  have s31 : S (J (b (Sum.inl 0))) (b (Sum.inl 1)) = a • b (Sum.inl 2) - f • J (b (Sum.inl 2)) := by
    rw [q3, s01, t1', map_neg, hSJ, s01]
    simp only [map_sub, map_smul, aJ ht, t2', map_zero, hJ]; module
  have s32 : S (J (b (Sum.inl 0))) (b (Sum.inl 2)) = c • b (Sum.inl 0) + d • J (b (Sum.inl 0)) -
      a • b (Sum.inl 1) - f • J (b (Sum.inl 1)) := by
    rw [q3, s02, t2', map_zero]
    simp only [map_sub, map_add, map_smul, aJ ht, t0', t1', map_neg, hJ]; module
  have q4 : ∀ y, S (J (b (Sum.inl 1))) y =
      S (b (Sum.inl 1)) (isotropyAction ι π t y) - isotropyAction ι π t (S (b (Sum.inl 1)) y) :=
    fun y => by
      have := tt (b (Sum.inl 1)) y
      rw [t1', map_neg, LinearMap.neg_apply] at this
      rw [← neg_neg (S (J _) y), this, neg_sub]
  have s40 : S (J (b (Sum.inl 1))) (b (Sum.inl 0)) =
      -a • b (Sum.inl 2) + f • J (b (Sum.inl 2)) := by
    rw [q4, t0', hSJ, s10]
    simp only [map_add, map_smul, aJ ht, t2', map_zero, hJ]; module
  have s41 : S (J (b (Sum.inl 1))) (b (Sum.inl 1)) =
      -c • b (Sum.inl 2) + d • J (b (Sum.inl 2)) := by
    rw [q4, t1', map_neg, hSJ, s11]
    simp only [map_sub, map_smul, aJ ht, t2', map_zero, hJ]; module
  have s42 : S (J (b (Sum.inl 1))) (b (Sum.inl 2)) = a • b (Sum.inl 0) + f • J (b (Sum.inl 0)) +
      c • b (Sum.inl 1) + d • J (b (Sum.inl 1)) := by
    rw [q4, t2', map_zero, s12]
    simp only [map_sub, map_add, map_smul, aJ ht, t0', t1', map_neg, hJ]; module
  -- the isotropy curvature
  obtain ⟨W, hW0⟩ : ∃ W, W = isotropyCurvature ι π := ⟨_, rfl⟩
  have hW : ∀ x y z, W x y z = π ⁅isotropyPart ι π x y, ι z⁆ := fun x y z => by rw [hW0]; rfl
  have w2 : ∀ x y, W x y (b (Sum.inl 2)) = 0 := fun x y => by
    rw [hW]; exact hfix _ (hp.red.part_mem x y)
  have wJ : ∀ x y z, W x y (J z) = J (W x y z) := fun x y z => by
    rw [hW, hW]; exact hp.complex _ z (hp.red.part_mem x y)
  have wg : ∀ x y z w, g (W x y z) w = -g z (W x y w) := fun x y z w => by
    rw [hW, hW]; exact hp.form _ z w (hp.red.part_mem x y)
  have w2' : ∀ x y, W x y (J (b (Sum.inl 2))) = 0 := fun x y => by rw [wJ, w2, map_zero]
  have w3 : ∀ x y z, g (W x y z) (b (Sum.inl 2)) = 0 := fun x y z => by
    rw [wg, w2, map_zero, neg_zero]
  have w3' : ∀ x y z, g (W x y z) (J (b (Sum.inl 2))) = 0 := fun x y z => by
    rw [wg, w2', map_zero, neg_zero]
  have w4 : g (W (b (Sum.inl 2)) (J (b (Sum.inl 2))) (b (Sum.inl 0))) (J (b (Sum.inl 0))) = 0 := by
    have u1 := hp.trace_eq_zero h hμ h2 hsymm hJ hgJ hP hΛ hdJ
      (hp.red.part_mem (b (Sum.inl 2)) (J (b (Sum.inl 2))))
    rw [Fin.sum_univ_three] at u1
    rw [← hW, ← hW, ← hW, w2, map_zero, LinearMap.zero_apply, add_zero] at u1
    have u2 : isotropyAction ι π r (W (b (Sum.inl 2)) (J (b (Sum.inl 2))) (b (Sum.inl 0))) =
        W (isotropyAction ι π r (b (Sum.inl 2))) (J (b (Sum.inl 2))) (b (Sum.inl 0)) +
        W (b (Sum.inl 2)) (isotropyAction ι π r (J (b (Sum.inl 2)))) (b (Sum.inl 0)) +
        W (b (Sum.inl 2)) (J (b (Sum.inl 2))) (isotropyAction ι π r (b (Sum.inl 0))) := by
      rw [hW0]; exact hp.red.isotropyCurvature_equivariant hr _ _ _
    simp only [aJ hr, r2', r0', map_zero, LinearMap.zero_apply, zero_add] at u2
    have u3 : g (isotropyAction ι π r (W (b (Sum.inl 2)) (J (b (Sum.inl 2))) (b (Sum.inl 0))))
        (J (b (Sum.inl 1))) =
        g (W (b (Sum.inl 2)) (J (b (Sum.inl 2))) (b (Sum.inl 0))) (J (b (Sum.inl 0))) := by
      refine (hp.form r _ _ hr).trans ?_
      change -g _ (isotropyAction ι π r _) = _
      rw [aJ hr, r1', map_neg, map_neg, neg_neg]
    rw [u2] at u3
    exact c2 _ (by linear_combination u1 - u3)
  -- the bracket
  obtain ⟨B, hB⟩ : ∃ B : M →ₗ[R] M →ₗ[R] M, ∀ x y, B x y = (2 : R) • J (P x y) + S x y - S y x :=
    ⟨(2 : R) • P.compr₂ J + (S - LinearMap.flip S), fun x y => (add_sub_assoc _ _ _).symm⟩
  have hBπ : ∀ x y, B x y = (2 : R) • π ⁅ι x, ι y⁆ := fun x y => by
    rw [hB, ← hp.torsion]
    rw [hS0, hS0, hP y x, map_neg]
    module
  have jac : ∀ x y z w, g (W x y z) w + g (W y z x) w + g (W z x y) w = 0 →
      g (B (B x y) z + B (B y z) x + B (B z x) y) w = 0 := fun x y z w hw => by
    have e := isotropy_jacobi_double hBπ x y z
    rw [← hW0] at e
    rw [e, map_smul, LinearMap.smul_apply, map_add, map_add, LinearMap.add_apply,
      LinearMap.add_apply, hw, smul_zero]
  refine ⟨p, q, ?_⟩
  have := h.su2_jacobi hJ hP hPJ hPself (e := fun i => b (Sum.inl i)) (fun _ => rfl)
    (S := S) (B := B) hSJ hB s00 s01 s02 s10 s11 s12 s20 s21 s22 s30 s31 s32 s40 s41 s42 s50 s51 s52
    c2
    (jac _ _ _ _ (by rw [w3, w3, w3, add_zero, add_zero]))
    (jac _ _ _ _ (by rw [w3', w3', w3', add_zero, add_zero]))
    (jac _ _ _ _ (by rw [w3', w3', w3', add_zero, add_zero]))
    (jac _ _ _ _ (by rw [w3, w3, w3, add_zero, add_zero]))
    (jac _ _ _ _ (by rw [w2', w2, w4, map_zero, LinearMap.zero_apply, add_zero, add_zero]))
    (jac _ _ _ _ (by rw [w3, w3, w3, add_zero, add_zero]))
    (jac _ _ _ _ (by rw [w3', w3', w3', add_zero, add_zero]))
  exact hμ _ (hμ _ (by linear_combination this))

/-- **The standard `𝔰𝔲(2)` is not an isotropy algebra** of a homogeneous nearly Kähler space of
dimension 6. The hypothesis `hpos` holds over `ℝ`, because `μ ≠ 0`. -/
theorem IsHermitianPair.not_su2 (hpos : ∀ p q : R, p ^ 2 + q ^ 2 + μ ^ 2 ≠ 0) {t r : L}
    (ht : π t = 0) (hr : π r = 0) (t0 : π ⁅t, ι (b (Sum.inl 0))⁆ = J (b (Sum.inl 0)))
    (t1 : π ⁅t, ι (b (Sum.inl 1))⁆ = -J (b (Sum.inl 1)))
    (r0 : π ⁅r, ι (b (Sum.inl 0))⁆ = b (Sum.inl 1))
    (r1 : π ⁅r, ι (b (Sum.inl 1))⁆ = -b (Sum.inl 0)) :
    ∃ a, π a = 0 ∧ π ⁅a, ι (b (Sum.inl 2))⁆ ≠ 0 := by
  by_contra hfix
  push_neg at hfix
  obtain ⟨p, q, hpq⟩ := hp.sq_add_sq_of_su2 h hμ h2 h3 hsymm hJ hgJ hP hΛ hdJ ht hr t0 t1 r0 r1 hfix
  exact hpos p q hpq

end pair

end MathlibExt.ThreeSymmetric
