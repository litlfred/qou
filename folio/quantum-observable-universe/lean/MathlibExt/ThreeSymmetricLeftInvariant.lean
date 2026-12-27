import MathlibExt.ThreeSymmetricAdapted
import MathlibExt.ThreeSymmetricSo3Pair
import MathlibExt.ThreeSymmetricCompactSix

/-!
# The left-invariant nearly Kähler structure of `S³ × S³`

Let `V` be a real Lie algebra of dimension 6 with centre zero and an invariant inner product, so
`V = 𝔰𝔬(3) ⊕ 𝔰𝔬(3)`. This file proves that `V` has only one nearly Kähler structure that is not
Kähler, up to an automorphism and a factor of the metric. This is the case of isotropy zero in
Theorem 1 of Butruille. No symmetry of the structure besides left translation is assumed, in
contrast to `ThreeSymmetricLedgerObataUnique`.

The proof has four steps.

1. `bracketForm_eq`, `nijenhuis_eq_smul`: the nearly Kähler identity expresses the differential of the
   Kähler form `w` and the Nijenhuis tensor of `J` by `P x y = (∇_x J) y`.
2. `IsCompactBracket.exists_pair`: the two copies of `𝔰𝔬(3)` have orthogonal bases `e i`, `f i` with
   `w (e i) (f j) = 0` for `i ≠ j` (singular vectors of a matrix).
3. `IsAdapted.exists_coefficients`: the form of `P` is zero on `e i`, `f i`. In dimension 6, `P x y`
   is zero only for `x` and `y` on one complex line. So `J` preserves the plane of `e i` and `f i`.
4. `PairCoefficients.solution` in `ThreeSymmetricSo3Pair`: the equations for the coefficients of `J`
   have only the standard solution.

* `IsStandardPair`: the standard structure. The vectors `e i` and `f i` have equal length, the
  cosine of their angle is `-1/2`, and `J` rotates their plane.
* `IsAdapted.exists_standardPair`: every structure is standard.
* `IsStandardPair.exists_equiv`: two standard structures are isomorphic, up to a factor.
* `IsStrictNearlyKaehler.unique`: the result without a choice of basis.

The invariant inner product is a hypothesis: it states that the group is compact.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Section 3.
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.ThreeSymmetric

open Module
open scoped InnerProductSpace

section Identities

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
  {g : LinearMap.BilinForm R M} {J : Module.End R M} {P : M →ₗ[R] M →ₗ[R] M}
  {Λ : M →ₗ[R] Module.End R M} {br : M →ₗ[R] M →ₗ[R] M}
  (hsymm : ∀ x y, g x y = g y x) (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y))
  (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z)) (hbr : ∀ x y, Λ x y - Λ y x = br x y)
  (hdJ : ∀ x y, Λ x (J y) - J (Λ x y) = P x y) (hP : ∀ x y, P x y = -P y x)

include hsymm hgJ hΛ hbr hdJ hP in
/-- The differential of the Kähler form is three times the form of `P`. -/
theorem bracketForm_eq (x y z : M) :
    bracketForm br (g ∘ₗ J) x y z = -(3 * g (P x y) z) := by
  have k : ∀ x y z, g (J (Λ x y)) z - g (J (Λ x z)) y = -g (P x y) z := fun x y z => by
    rw [← hdJ, map_sub, LinearMap.sub_apply]
    linear_combination hΛ x (J y) z - hgJ (Λ x z) y + hsymm (Λ x z) (J y)
  have c1 := form_P_right hsymm hΛ hgJ hdJ
  simp only [bracketForm, ← hbr, map_sub, LinearMap.sub_apply, LinearMap.comp_apply]
  have p1 : g (P y z) x = g (P x y) z := by
    rw [c1, hP y x, map_neg, LinearMap.neg_apply, neg_neg]
  have p2 : g (P z x) y = g (P x y) z := by
    rw [hP z x, map_neg, LinearMap.neg_apply, c1 x z y, neg_neg]
  linear_combination k x y z + k y z x + k z x y - p1 - p2

include hJ hbr hdJ hP in
/-- The Nijenhuis tensor is `J P`, up to a factor. -/
theorem nijenhuis_eq_smul (x y : M) : nijenhuis br J x y = (4 : R) • J (P y x) := by
  have a1 := P_J_right hJ hdJ
  have a2 := apply_J_left hP a1
  have e1 : Λ (J x) (J y) = P (J x) y + J (Λ (J x) y) := by rw [← hdJ]; abel
  have e2 : Λ (J y) (J x) = P (J y) x + J (Λ (J y) x) := by rw [← hdJ]; abel
  have e3 : Λ x (J y) = P x y + J (Λ x y) := by rw [← hdJ]; abel
  have e4 : Λ y (J x) = P y x + J (Λ y x) := by rw [← hdJ]; abel
  simp only [nijenhuis, ← hbr, map_sub, e1, e2, e3, e4, map_add, hJ, a2, hP x y, map_neg]
  module

include hsymm hJ hgJ hΛ hbr hdJ hP in
/-- The equations of `PairCoefficients` that do not depend on a basis. -/
theorem kaehlerForm_equations :
    (∀ x y, (g ∘ₗ J) x y = -(g ∘ₗ J) y x) ∧ (∀ x y, (g ∘ₗ J) (J x) y = -(g ∘ₗ J) x (J y)) ∧
    (∀ x y z, bracketForm br (g ∘ₗ J) (J x) y z = bracketForm br (g ∘ₗ J) x (J y) z) ∧
    ∀ x y z, (g ∘ₗ J) (nijenhuis br J x y) (J z) = (g ∘ₗ J) (nijenhuis br J y z) (J x) := by
  have a1 := P_J_right hJ hdJ
  have a2 := apply_J_left hP a1
  have c1 := form_P_right hsymm hΛ hgJ hdJ
  have c := bracketForm_eq hsymm hgJ hΛ hbr hdJ hP
  refine ⟨fun x y => ?_, fun x y => ?_, fun x y z => ?_, fun x y z => ?_⟩
  · change g (J x) y = -g (J y) x
    rw [hgJ, hsymm]
  · exact hgJ _ _
  · rw [c, c, a1, a2]
  · rw [nijenhuis_eq_smul hJ hbr hdJ hP, nijenhuis_eq_smul hJ hbr hdJ hP]
    simp only [LinearMap.comp_apply, map_smul, LinearMap.smul_apply, hJ, map_neg,
      LinearMap.neg_apply, smul_eq_mul]
    have : g (P y x) (J z) = g (P z y) (J x) := by
      have h1 := c1 y (J x) z
      rw [a1, map_neg, LinearMap.neg_apply, hgJ, neg_neg] at h1
      rw [h1, hP y z, map_neg, LinearMap.neg_apply, neg_neg]
    rw [this]

end Identities

section Constant

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
  {g : LinearMap.BilinForm R M} {J : Module.End R M} {P : M →ₗ[R] M →ₗ[R] M} {μ : R}
  {b : Basis (Fin 3 ⊕ Fin 3) R M} (h : IsAdapted g J P μ b)

include h in
/-- If `P x y = 0`, then `x` and `y` lie on one complex line. -/
theorem IsAdapted.smul_eq_of_apply_eq_zero
    (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hP : ∀ x y, P x y = -P y x)
    (hPself : ∀ x, P x x = 0) (hPJ : ∀ x y, P x (J y) = -J (P x y))
    (hμ : ∀ x : M, μ ^ 2 • x = 0 → x = 0)
    (h0 : ∀ x, g (J x) x = 0) {x y : M} (hxy : P x y = 0) :
    g x x • y = g x y • x + g (J x) y • J x := by
  have e := cross_cross h hJ hgJ hP hPself hPJ x x y
  rw [hxy, map_zero] at e
  rw [h0, zero_smul, sub_zero] at e
  have := hμ _ e.symm
  exact (sub_eq_zero.1 this).symm

end Constant

/-- **Singular vectors.** A bilinear form on two inner product spaces of the same dimension is
diagonal in two orthonormal bases. -/
theorem exists_diagonal {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]
    {n : ℕ} (hE : finrank ℝ E = n) (hF : finrank ℝ F = n) (B : E →ₗ[ℝ] F →ₗ[ℝ] ℝ) :
    ∃ (e : OrthonormalBasis (Fin n) ℝ E) (f : OrthonormalBasis (Fin n) ℝ F),
      ∀ i j, i ≠ j → B (e i) (f j) = 0 := by
  obtain ⟨A, hA⟩ : ∃ A : E →ₗ[ℝ] F, ∀ x y, ⟪A x, y⟫_ℝ = B x y := by
    refine ⟨(InnerProductSpace.toDual ℝ F).symm.toLinearEquiv.toLinearMap ∘ₗ
      (LinearMap.toContinuousLinearMap (𝕜 := ℝ) (E := F) (F' := ℝ)).toLinearMap ∘ₗ B,
      fun x y => ?_⟩
    change ⟪(InnerProductSpace.toDual ℝ F).symm (LinearMap.toContinuousLinearMap (B x)), y⟫_ℝ = _
    rw [InnerProductSpace.toDual_symm_apply]
    rfl
  have hT : (LinearMap.adjoint A ∘ₗ A).IsSymmetric := fun x y => by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.adjoint_inner_left,
      LinearMap.adjoint_inner_right]
  let e := hT.eigenvectorBasis hE
  have orth : ∀ i j, i ≠ j → ⟪A (e i), A (e j)⟫_ℝ = 0 := fun i j hij => by
    have h1 := hT.apply_eigenvectorBasis hE j
    rw [← LinearMap.adjoint_inner_right]
    change ⟪e i, (LinearMap.adjoint A ∘ₗ A) (e j)⟫_ℝ = 0
    rw [h1, inner_smul_right, e.orthonormal.2 hij, mul_zero]
  let v : Fin n → F := fun i => ‖A (e i)‖⁻¹ • A (e i)
  have hv : Orthonormal ℝ (({i | A (e i) ≠ 0} : Set (Fin n)).restrict v) := by
    refine ⟨fun i => ?_, fun i j hij => ?_⟩
    · have hi : ‖A (e i)‖ ≠ 0 := norm_ne_zero_iff.2 i.2
      change ‖‖A (e i)‖⁻¹ • A (e i)‖ = 1
      rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hi]
    · change ⟪‖A (e i)‖⁻¹ • A (e i), ‖A (e j)‖⁻¹ • A (e j)⟫_ℝ = 0
      rw [real_inner_smul_left, real_inner_smul_right, orth _ _ fun k => hij (Subtype.ext k),
        mul_zero, mul_zero]
  obtain ⟨f, hf⟩ := hv.exists_orthonormalBasis_extension_of_card_eq (by simp [hF])
  refine ⟨e, f, fun i j hij => ?_⟩
  rw [← hA]
  by_cases hi : A (e i) = 0
  · rw [hi, inner_zero_left]
  · have h1 : A (e i) = ‖A (e i)‖ • f i := by
      rw [hf i hi, smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.2 hi), one_smul]
    rw [h1, real_inner_smul_left, f.orthonormal.2 hij, mul_zero]

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
  {br : V →ₗ[ℝ] V →ₗ[ℝ] V}

/-- In dimension 6 there are bases of the two ideals in which a given form is diagonal. -/
theorem IsCompactBracket.exists_pair (h : IsCompactBracket br) (h6 : finrank ℝ V = 6)
    (w : LinearMap.BilinForm ℝ V) :
    ∃ e f : Fin 3 → V, IsSo3Pair br e f ∧ (∀ i j, i ≠ j → w (e i) (f j) = 0) ∧
      LinearIndependent ℝ (Sum.elim e f) := by
  obtain ⟨I, h1, h2, h3, h4, h5⟩ := h.exists_ideals h6
  obtain ⟨e, f, hef⟩ := exists_diagonal h1 h2 ((w.domRestrict₁₂ I Iᗮ))
  obtain ⟨l, hl, l0, l1, l2⟩ := h.basis_relations h3 h5 e
  have h5' : ∀ x ∈ Iᗮᗮ, ∀ y ∈ Iᗮ, br x y = 0 := fun x hx y hy => by
    rw [Submodule.orthogonal_orthogonal] at hx
    rw [h.anti, h5 y hy x hx, neg_zero]
  obtain ⟨m, hm, m0, m1, m2⟩ := h.basis_relations h4 h5' f
  have scale : ∀ (l : ℝ) (x y z : V), l ≠ 0 → br x y = l • z →
      br (l⁻¹ • x) (l⁻¹ • y) = l⁻¹ • z := fun l x y z hl e => by
    rw [map_smul, map_smul, LinearMap.smul_apply, e, smul_smul l⁻¹ l, inv_mul_cancel₀ hl, one_smul]
  refine ⟨fun i => l⁻¹ • (e i : V), fun i => m⁻¹ • (f i : V), ⟨h.anti, scale _ _ _ _ hl l0,
    scale _ _ _ _ hl l1, scale _ _ _ _ hl l2, scale _ _ _ _ hm m0, scale _ _ _ _ hm m1,
    scale _ _ _ _ hm m2, fun i j => ?_⟩, fun i j hij => ?_, ?_⟩
  · rw [map_smul, map_smul, LinearMap.smul_apply, h.anti, h5 _ (f j).2 _ (e i).2, neg_zero,
      smul_zero, smul_zero]
  · have := hef i j hij
    rw [map_smul, map_smul, LinearMap.smul_apply]
    change m⁻¹ • l⁻¹ • w (e i) (f j) = 0
    change w (e i) (f j) = 0 at this
    rw [this, smul_zero, smul_zero]
  · have o : ∀ i j, ⟪(e i : V), f j⟫_ℝ = 0 := fun i j => (f j).2 _ (e i).2
    refine linearIndependent_of_ne_zero_of_inner_eq_zero (fun s => ?_) fun s t hst => ?_
    · rcases s with i | i
      · exact smul_ne_zero (inv_ne_zero hl) fun k => e.orthonormal.ne_zero i (Subtype.ext k)
      · exact smul_ne_zero (inv_ne_zero hm) fun k => f.orthonormal.ne_zero i (Subtype.ext k)
    · rcases s with i | i <;> rcases t with j | j
      · have : ⟪(e i : V), e j⟫_ℝ = 0 := e.orthonormal.2 fun k => hst (congrArg _ k)
        simp [real_inner_smul_left, real_inner_smul_right, this]
      · simp [real_inner_smul_left, real_inner_smul_right, o]
      · simp [real_inner_smul_left, real_inner_smul_right, real_inner_comm, o]
      · have : ⟪(f i : V), f j⟫_ℝ = 0 := f.orthonormal.2 fun k => hst (congrArg _ k)
        simp [real_inner_smul_left, real_inner_smul_right, this]

section Pair

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M] {br : M →ₗ[R] M →ₗ[R] M}
  {w : LinearMap.BilinForm R M} {e f : Fin 3 → M}

/-- The bracket form of `e j` and `f j` is zero. -/
theorem IsSo3Pair.bracketForm_ef (hp : IsSo3Pair br e f) (h0 : ∀ x, br x x = 0)
    (w1 : ∀ x y, w x y = -w y x) (hef : ∀ i j, i ≠ j → w (e i) (f j) = 0) (j i : Fin 3) :
    bracketForm br w (e j) (f j) (e i) = 0 ∧ bracketForm br w (e j) (f j) (f i) = 0 := by
  have fe : ∀ i j, br (f i) (e j) = 0 := fun i j => by rw [hp.anti, hp.comm, neg_zero]
  have wfe : ∀ i j, i ≠ j → w (f i) (e j) = 0 := fun i j hij => by
    rw [w1, hef j i hij.symm, neg_zero]
  have e10 := (hp.anti (e 1) (e 0)).trans (congrArg _ hp.e01)
  have e21 := (hp.anti (e 2) (e 1)).trans (congrArg _ hp.e12)
  have e02 := (hp.anti (e 0) (e 2)).trans (congrArg _ hp.e20)
  have f10 := (hp.anti (f 1) (f 0)).trans (congrArg _ hp.f01)
  have f21 := (hp.anti (f 2) (f 1)).trans (congrArg _ hp.f12)
  have f02 := (hp.anti (f 0) (f 2)).trans (congrArg _ hp.f20)
  fin_cases j <;> fin_cases i <;>
    simp [bracketForm, hp.e01, hp.e12, hp.e20, hp.f01, hp.f12, hp.f20, e10, e21, e02, f10, f21,
      f02, fe, hp.comm, h0, hef, wfe]

/-- If `w (e k) (f k) = 0`, then the bracket form of the two other vectors `e` is zero. -/
theorem IsSo3Pair.bracketForm_ee (hp : IsSo3Pair br e f) (h0 : ∀ x, br x x = 0)
    (w0 : ∀ x, w x x = 0) (hef : ∀ i j, i ≠ j → w (e i) (f j) = 0) (k i : Fin 3)
    (hk : w (e k) (f k) = 0) :
    bracketForm br w (e (k + 1)) (e (k + 2)) (e i) = 0 ∧
      bracketForm br w (e (k + 1)) (e (k + 2)) (f i) = 0 := by
  have fe : ∀ i j, br (f i) (e j) = 0 := fun i j => by rw [hp.anti, hp.comm, neg_zero]
  have e10 := (hp.anti (e 1) (e 0)).trans (congrArg _ hp.e01)
  have e21 := (hp.anti (e 2) (e 1)).trans (congrArg _ hp.e12)
  have e02 := (hp.anti (e 0) (e 2)).trans (congrArg _ hp.e20)
  have a11 : (1 : Fin 3) + 1 = 2 := rfl
  have a12 : (1 : Fin 3) + 2 = 0 := rfl
  have a21 : (2 : Fin 3) + 1 = 0 := rfl
  have a22 : (2 : Fin 3) + 2 = 1 := rfl
  have hk' : ∀ i, w (e k) (f i) = 0 := fun i => by
    by_cases h : k = i
    · rw [← h, hk]
    · exact hef _ _ h
  fin_cases k <;> fin_cases i <;> simp at hk' <;>
    simp [bracketForm, hp.e01, hp.e12, hp.e20, e10, e21, e02, fe, hp.comm, h0, w0, hk', a11, a12,
      a21, a22]

end Pair

section Main

variable {g : LinearMap.BilinForm ℝ V} {J : Module.End ℝ V} {P : V →ₗ[ℝ] V →ₗ[ℝ] V} {μ : ℝ}
  {b : Basis (Fin 3 ⊕ Fin 3) ℝ V} {Λ : V →ₗ[ℝ] Module.End ℝ V}

omit [FiniteDimensional ℝ V] in
/-- The form of an adapted basis is positive. -/
theorem IsAdapted.pos (hb : IsAdapted g J P μ b) {x : V}
    (hx : x ≠ 0) : 0 < g x x := by
  have e := hb.sum_eq x
  have e2 := congrArg (fun y => g y x) e
  simp only [map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul] at e2
  rw [← e2]
  refine (Finset.sum_nonneg fun s _ => mul_self_nonneg _).lt_of_ne fun k => hx ?_
  have z := (Finset.sum_eq_zero_iff_of_nonneg fun s _ => mul_self_nonneg (g (b s) x)).1 k.symm
  rw [← e]
  exact Finset.sum_eq_zero fun s hs => by rw [mul_self_eq_zero.1 (z s hs), zero_smul]

/-- The coefficients of `J` in a pair of bases for which the Kähler form is diagonal. -/
theorem IsAdapted.exists_coefficients (hb : IsAdapted g J P μ b) (hμ : μ ≠ 0)
    (hself : ∀ x, br x x = 0) (hsymm : ∀ x y, g x y = g y x) (hJ : ∀ x, J (J x) = -x)
    (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z))
    (hbr : ∀ x y, Λ x y - Λ y x = br x y) (hdJ : ∀ x y, Λ x (J y) - J (Λ x y) = P x y)
    (hP : ∀ x y, P x y = -P y x) {e f : Fin 3 → V} (hp : IsSo3Pair br e f)
    (hef : ∀ i j, i ≠ j → (g ∘ₗ J) (e i) (f j) = 0)
    (hli : LinearIndependent ℝ (Sum.elim e f)) :
    ∃ p q r s l : Fin 3 → ℝ, PairCoefficients br (g ∘ₗ J) J e f p q r s l ∧ (∀ i, l i ≠ 0) ∧
      ∀ i, q i ≠ 0 := by
  obtain ⟨w1, w2, w3, w4⟩ := kaehlerForm_equations hsymm hJ hgJ hΛ hbr hdJ hP
  have w0 : ∀ x, g (J x) x = 0 := fun x => by
    have : g (J x) x = -g (J x) x := w1 x x
    linarith
  have hPself : ∀ x, P x x = 0 := fun x => (self_eq_neg ℝ V).1 (hP x x)
  have hform := bracketForm_eq hsymm hgJ hΛ hbr hdJ hP
  -- the basis and the vectors on one complex line
  have hcard : Fintype.card (Fin 3 ⊕ Fin 3) = finrank ℝ V := (finrank_eq_card_basis b).symm
  have hspan := hli.span_eq_top_of_card_eq_finrank' hcard
  have line : ∀ x y, x ≠ 0 → (∀ i, bracketForm br (g ∘ₗ J) x y (e i) = 0) →
      (∀ i, bracketForm br (g ∘ₗ J) x y (f i) = 0) → ∃ s t : ℝ, y = s • x + t • J x :=
    fun x y hx h1 h2 => by
      have hz : g (P x y) = 0 := LinearMap.ext_on_range hspan fun s => by
        rcases s with i | i
        · have := h1 i; rw [hform] at this
          change g (P x y) (e i) = 0
          linarith
        · have := h2 i; rw [hform] at this
          change g (P x y) (f i) = 0
          linarith
      have hz' : P x y = 0 := by
        by_contra hne
        exact (hb.pos hne).ne' (by rw [hz]; rfl)
      have k := hb.smul_eq_of_apply_eq_zero hJ hgJ hP hPself (P_J_right hJ hdJ)
        (fun x hx => (smul_eq_zero.1 hx).resolve_left (pow_ne_zero 2 hμ)) w0 hz'
      have k0 := (hb.pos hx).ne'
      refine ⟨(g x x)⁻¹ * g x y, (g x x)⁻¹ * g (J x) y, ?_⟩
      rw [mul_smul, mul_smul, ← smul_add, ← k, smul_smul, inv_mul_cancel₀ k0, one_smul]
  have ne_e : ∀ i, e i ≠ 0 := fun i => hli.ne_zero (Sum.inl i)
  have ne : ∀ i j (x y : ℝ), i ≠ j → e j ≠ x • e i + y • f i := fun i j x y hij hx => by
    have := (linearIndependent_iff'.1 hli) Finset.univ
      (fun s => Sum.elim (fun k => (if k = j then 1 else 0) - if k = i then x else 0)
        (fun k => -if k = i then y else 0) s) (by
      simp [Fintype.sum_sum_type, sub_smul, Finset.sum_sub_distrib, hx]) (Sum.inl j)
      (Finset.mem_univ _)
    simp [hij.symm] at this
  have ne' : ∀ i (x : ℝ), f i ≠ x • e i := fun i x hx => by
    have := (linearIndependent_iff'.1 hli) Finset.univ
      (fun s => Sum.elim (fun k => -if k = i then x else 0) (fun k => if k = i then 1 else 0) s)
      (by simp [Fintype.sum_sum_type, hx]) (Sum.inr i) (Finset.mem_univ _)
    simp at this
  have A : ∀ i, ∃ s t : ℝ, t ≠ 0 ∧ f i = s • e i + t • J (e i) := fun i => by
    obtain ⟨s, t, hst⟩ := line (e i) (f i) (ne_e i)
      (fun j => (hp.bracketForm_ef hself w1 hef i j).1) fun j =>
        (hp.bracketForm_ef hself w1 hef i j).2
    refine ⟨s, t, fun h0 => ne' i s ?_, hst⟩
    rw [hst, h0, zero_smul, add_zero]
  choose s t ht hst using A
  have hJe : ∀ i, J (e i) = (-((t i)⁻¹ * s i)) • e i + (t i)⁻¹ • f i := fun i => by
    have : (t i)⁻¹ • f i = ((t i)⁻¹ * s i) • e i + J (e i) := by
      rw [hst i, smul_add, smul_smul, smul_smul, inv_mul_cancel₀ (ht i), one_smul]
    rw [this]; module
  have hJf : ∀ i, J (f i) = (-t i - s i * ((t i)⁻¹ * s i)) • e i + (s i * (t i)⁻¹) • f i :=
    fun i => by
      have : J (f i) = s i • J (e i) - t i • e i := by
        conv_lhs => rw [hst i, map_add, map_smul, map_smul, hJ]
        module
      rw [this, hJe]; module
  refine ⟨_, _, _, _, fun i => (g ∘ₗ J) (e i) (f i), ⟨hp, hself, w1, w0, hJ, w2, w3, w4, hJe, hJf,
    fun _ => rfl, hef⟩, fun k hk => ?_, fun i => inv_ne_zero (ht i)⟩
  obtain ⟨x, y, hxy⟩ := line (e (k + 1)) (e (k + 2)) (ne_e _)
    (fun i => (hp.bracketForm_ee hself w0 hef k i hk).1) fun i =>
      (hp.bracketForm_ee hself w0 hef k i hk).2
  rw [hJe, smul_add, smul_smul, smul_smul, ← add_assoc, ← add_smul] at hxy
  exact ne _ _ _ _ (fun h => by revert h; fin_cases k <;> decide) hxy

/-- The standard structure on `𝔰𝔬(3) ⊕ 𝔰𝔬(3)`: the vectors `e i` and `f i` have the same length, the
angle between them has cosine `-1/2`, and `J` rotates the plane that they span. -/
structure IsStandardPair (br : V →ₗ[ℝ] V →ₗ[ℝ] V) (g : LinearMap.BilinForm ℝ V)
    (J : Module.End ℝ V) (e f : Fin 3 → V) (k c : ℝ) : Prop where
  pair : IsSo3Pair br e f
  indep : LinearIndependent ℝ (Sum.elim e f)
  symm : ∀ x y, g x y = g y x
  J_e : ∀ i, J (e i) = k • e i + (2 * k) • f i
  J_f : ∀ i, J (f i) = -((2 * k) • e i) - k • f i
  g_ee : ∀ i j, g (e i) (e j) = if i = j then c else 0
  g_ff : ∀ i j, g (f i) (f j) = if i = j then c else 0
  g_ef : ∀ i j, g (e i) (f j) = if i = j then -(c / 2) else 0

omit [FiniteDimensional ℝ V] in
theorem linearIndependent_swap {e f : Fin 3 → V} (h : LinearIndependent ℝ (Sum.elim e f)) :
    LinearIndependent ℝ (Sum.elim f e) := by
  have := h.comp Sum.swap Sum.swap_leftInverse.injective
  rwa [show Sum.elim e f ∘ Sum.swap = Sum.elim f e by ext s; rcases s <;> rfl] at this

omit [FiniteDimensional ℝ V] in
theorem IsStandardPair.swap {e f : Fin 3 → V} {k c : ℝ}
    (h : IsStandardPair br g J e f k c) : IsStandardPair br g J f e (-k) c where
  pair := ⟨h.pair.anti, h.pair.f01, h.pair.f12, h.pair.f20, h.pair.e01, h.pair.e12, h.pair.e20,
    fun i j => by rw [h.pair.anti, h.pair.comm, neg_zero]⟩
  indep := linearIndependent_swap h.indep
  symm := h.symm
  J_e i := by rw [h.J_f]; module
  J_f i := by rw [h.J_e]; module
  g_ee := h.g_ff
  g_ff := h.g_ee
  g_ef i j := by
    rw [h.symm, h.g_ef]
    simp only [eq_comm]

/-- **The left-invariant nearly Kähler structure of `S³ × S³`.** Let `V` be a real Lie algebra with
centre zero and an invariant inner product, of dimension 6. Every nearly Kähler structure `(g, J)`
on `V` that is not Kähler is the standard one in a basis of `V = 𝔰𝔬(3) ⊕ 𝔰𝔬(3)`. The connection `Λ`
is the Levi-Civita connection of `g` on left-invariant vector fields. -/
theorem IsAdapted.exists_standardPair (h : IsCompactBracket br) (hb : IsAdapted g J P μ b)
    (hμ : μ ≠ 0) (hsymm : ∀ x y, g x y = g y x) (hJ : ∀ x, J (J x) = -x)
    (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hΛ : ∀ x y z, g (Λ x y) z = -g y (Λ x z))
    (hbr : ∀ x y, Λ x y - Λ y x = br x y) (hdJ : ∀ x y, Λ x (J y) - J (Λ x y) = P x y)
    (hP : ∀ x y, P x y = -P y x) :
    ∃ (e f : Fin 3 → V) (k c : ℝ), IsStandardPair br g J e f k c ∧ 0 < k ∧ 3 * k ^ 2 = 1 ∧
      0 < c := by
  have h6 : finrank ℝ V = 6 := by rw [finrank_eq_card_basis b]; rfl
  obtain ⟨e₀, f, hp₀, hef₀, hli₀⟩ := h.exists_pair h6 (g ∘ₗ J)
  -- change two signs, so that all `g (J (e i)) (f i)` agree
  obtain ⟨e, l, hp, hef, hli, hl⟩ : ∃ (e : Fin 3 → V) (l : ℝ), IsSo3Pair br e f ∧
      (∀ i j, i ≠ j → (g ∘ₗ J) (e i) (f j) = 0) ∧ LinearIndependent ℝ (Sum.elim e f) ∧
      ∀ i, (g ∘ₗ J) (e i) (f i) = l := by
    obtain ⟨p, q, r, s, l, H, hl, hq⟩ := hb.exists_coefficients hμ h.self hsymm hJ hgJ hΛ hbr hdJ hP
      hp₀ hef₀ hli₀
    obtain ⟨-, -, -, m1, m2, -⟩ := H.solution two_ne_zero hl (hq 0)
    have flip : ∀ k : Fin 3, (∀ i, (if i = k then (1 : ℝ) else -1) * l i = l k) →
        ∃ (e : Fin 3 → V) (l : ℝ), IsSo3Pair br e f ∧
          (∀ i j, i ≠ j → (g ∘ₗ J) (e i) (f j) = 0) ∧ LinearIndependent ℝ (Sum.elim e f) ∧
          ∀ i, (g ∘ₗ J) (e i) (f i) = l := fun k hk => by
      refine ⟨_, l k, hp₀.flip k, fun i j hij => ?_, ?_, fun i => ?_⟩
      · rw [map_smul, LinearMap.smul_apply, hef₀ i j hij, smul_zero]
      · have u : ∀ i, (if i = k then (1 : ℝ) else -1) ≠ 0 := fun i => by split_ifs <;> norm_num
        have := hli₀.units_smul (Sum.elim (fun i => Units.mk0 _ (u i)) fun _ => 1)
        convert this using 1
        ext s
        rcases s with i | i
        · rfl
        · exact (one_smul _ _).symm
      · rw [map_smul, LinearMap.smul_apply, H.form_ef]
        exact hk i
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 m1 with n1 | n1 <;>
      rcases sq_eq_sq_iff_eq_or_eq_neg.1 m2 with n2 | n2
    · exact ⟨e₀, l 0, hp₀, hef₀, hli₀, fun i => by
        rw [H.form_ef]; fin_cases i <;> [rfl; exact n1; exact n2]⟩
    · exact flip 2 fun i => by fin_cases i <;> simp [n1, n2]
    · exact flip 1 fun i => by fin_cases i <;> simp [n1, n2]
    · exact flip 0 fun i => by fin_cases i <;> simp [n1, n2]
  obtain ⟨p, q, r, s, l', H, hl', hq⟩ := hb.exists_coefficients hμ h.self hsymm hJ hgJ hΛ hbr hdJ hP
    hp hef hli
  obtain ⟨k1, k2, k3, -, -, rs, q0, q1, q2, we, wf⟩ := H.solution two_ne_zero hl' (hq 0)
  have hll : ∀ i, l' i = l := fun i => by rw [← H.form_ef, hl]
  simp only [hll] at q0 q1 q2 hl'
  have l0 := hl' 0
  have hp' : ∀ i, p i = p 0 := fun i => by fin_cases i <;> [rfl; exact k1; exact k2]
  have hq' : ∀ i, q i = 2 * p 0 := fun i => by
    fin_cases i
    exacts [mul_right_cancel₀ l0 q0, mul_right_cancel₀ l0 q1, mul_right_cancel₀ l0 q2]
  have hJe : ∀ i, J (e i) = p 0 • e i + (2 * p 0) • f i := fun i => by rw [H.J_e, hp', hq']
  have hJf : ∀ i, J (f i) = -((2 * p 0) • e i) - p 0 • f i := fun i => by
    rw [H.J_f, (rs i).1, (rs i).2, hp', hq']; module
  have gw : ∀ x y, g x y = (g ∘ₗ J) x (J y) := fun x y => by
    change _ = g (J x) (J y)
    rw [hgJ, hJ, map_neg, neg_neg]
  have wfe : ∀ i j, (g ∘ₗ J) (f i) (e j) = -(g ∘ₗ J) (e j) (f i) := fun i j => H.skew _ _
  have wef : ∀ i j, (g ∘ₗ J) (e i) (f j) = if i = j then l else 0 := fun i j => by
    split_ifs with hij
    · rw [← hij, hl]
    · exact hef i j hij
  have S : IsStandardPair br g J e f (p 0) (2 * p 0 * l) := by
    refine ⟨hp, hli, hsymm, hJe, hJf, fun i j => ?_, fun i j => ?_, fun i j => ?_⟩
    · rw [gw, hJe, map_add, map_smul, map_smul, we, wef]
      split_ifs <;> simp
    · rw [gw, hJf, map_sub, map_neg, map_smul, map_smul, wf, wfe, wef]
      by_cases hij : i = j
      · simp [hij]
      · simp [hij, Ne.symm hij]
    · rw [gw, hJf, map_sub, map_neg, map_smul, map_smul, we, wef]
      split_ifs
      · simp only [smul_eq_mul]; ring
      · simp
  have hc : 0 < 2 * p 0 * l := by
    have := hb.pos (hli.ne_zero (Sum.inl 0))
    change 0 < g (e 0) (e 0) at this
    rwa [S.g_ee, if_pos rfl] at this
  have p0 : p 0 ≠ 0 := fun e => by rw [e] at k3; norm_num at k3
  rcases p0.lt_or_gt with hneg | hpos
  · exact ⟨f, e, _, _, S.swap, by linarith, by rw [neg_sq]; exact k3, hc⟩
  · exact ⟨e, f, _, _, S, hpos, k3, hc⟩

end Main

section Equiv

variable {V' : Type*} [NormedAddCommGroup V'] [InnerProductSpace ℝ V'] [FiniteDimensional ℝ V']
  {br' : V' →ₗ[ℝ] V' →ₗ[ℝ] V'} {g : LinearMap.BilinForm ℝ V} {g' : LinearMap.BilinForm ℝ V'}
  {J : Module.End ℝ V} {J' : Module.End ℝ V'}

omit [FiniteDimensional ℝ V] [FiniteDimensional ℝ V'] in
/-- A linear map that sends one basis of `𝔰𝔬(3) ⊕ 𝔰𝔬(3)` to another preserves the bracket. -/
theorem IsSo3Pair.map_bracket {e f : Fin 3 → V} {e' f' : Fin 3 → V'} (h : IsSo3Pair br e f)
    (h' : IsSo3Pair br' e' f') (φ : V →ₗ[ℝ] V') (he : ∀ i, φ (e i) = e' i)
    (hf : ∀ i, φ (f i) = f' i) (s t : Fin 3 ⊕ Fin 3) :
    φ (br (Sum.elim e f s) (Sum.elim e f t)) =
      br' (φ (Sum.elim e f s)) (φ (Sum.elim e f t)) := by
  have z : ∀ x, br x x = 0 := fun x => (self_eq_neg ℝ V).1 (h.anti x x)
  have z' : ∀ x, br' x x = 0 := fun x => (self_eq_neg ℝ V').1 (h'.anti x x)
  have fe : ∀ i j, br (f i) (e j) = 0 := fun i j => by rw [h.anti, h.comm, neg_zero]
  have fe' : ∀ i j, br' (f' i) (e' j) = 0 := fun i j => by rw [h'.anti, h'.comm, neg_zero]
  have e10 := (h.anti (e 1) (e 0)).trans (congrArg _ h.e01)
  have e21 := (h.anti (e 2) (e 1)).trans (congrArg _ h.e12)
  have e02 := (h.anti (e 0) (e 2)).trans (congrArg _ h.e20)
  have f10 := (h.anti (f 1) (f 0)).trans (congrArg _ h.f01)
  have f21 := (h.anti (f 2) (f 1)).trans (congrArg _ h.f12)
  have f02 := (h.anti (f 0) (f 2)).trans (congrArg _ h.f20)
  have e10' := (h'.anti (e' 1) (e' 0)).trans (congrArg _ h'.e01)
  have e21' := (h'.anti (e' 2) (e' 1)).trans (congrArg _ h'.e12)
  have e02' := (h'.anti (e' 0) (e' 2)).trans (congrArg _ h'.e20)
  have f10' := (h'.anti (f' 1) (f' 0)).trans (congrArg _ h'.f01)
  have f21' := (h'.anti (f' 2) (f' 1)).trans (congrArg _ h'.f12)
  have f02' := (h'.anti (f' 0) (f' 2)).trans (congrArg _ h'.f20)
  rcases s with s | s <;> rcases t with t | t
  · fin_cases s <;> fin_cases t <;>
      simp [he, z, z', h.e01, h.e12, h.e20, h'.e01, h'.e12, h'.e20, e10, e21, e02, e10', e21', e02']
  · simp [he, hf, h.comm, h'.comm]
  · simp [he, hf, fe, fe']
  · fin_cases s <;> fin_cases t <;>
      simp [hf, z, z', h.f01, h.f12, h.f20, h'.f01, h'.f12, h'.f20, f10, f21, f02, f10', f21', f02']

/-- **Uniqueness.** Two standard structures differ by an isomorphism of Lie algebras that preserves
`J` and multiplies the metric by a positive constant. -/
theorem IsStandardPair.exists_equiv {e f : Fin 3 → V} {e' f' : Fin 3 → V'} {k c k' c' : ℝ}
    (h : IsStandardPair br g J e f k c) (h' : IsStandardPair br' g' J' e' f' k' c')
    (h6 : finrank ℝ V = 6) (h6' : finrank ℝ V' = 6) (hk : 0 < k) (hk' : 0 < k')
    (h3 : 3 * k ^ 2 = 1) (h3' : 3 * k' ^ 2 = 1) (hc : 0 < c) (hc' : 0 < c') :
    ∃ φ : V ≃ₗ[ℝ] V', (∀ x y, φ (br x y) = br' (φ x) (φ y)) ∧ (∀ x, φ (J x) = J' (φ x)) ∧
      ∃ r : ℝ, 0 < r ∧ ∀ x y, g' (φ x) (φ y) = r * g x y := by
  obtain rfl : k = k' := (pow_left_inj₀ hk.le hk'.le two_ne_zero).1 (by linarith)
  let B := basisOfLinearIndependentOfCardEqFinrank h.indep (by rw [h6]; rfl)
  let B' := basisOfLinearIndependentOfCardEqFinrank h'.indep (by rw [h6']; rfl)
  have hB : ∀ s, B s = Sum.elim e f s := fun s => by simp [B]
  let φ : V ≃ₗ[ℝ] V' := B.equiv B' (Equiv.refl _)
  have hφ : ∀ s, φ (Sum.elim e f s) = Sum.elim e' f' s := fun s => by
    rw [← hB, Basis.equiv_apply]; simp [B']
  have he : ∀ i, φ (e i) = e' i := fun i => hφ (Sum.inl i)
  have hf : ∀ i, φ (f i) = f' i := fun i => hφ (Sum.inr i)
  refine ⟨φ, fun x y => ?_, fun x => ?_, c' / c, div_pos hc' hc, fun x y => ?_⟩
  · have : br.compr₂ φ.toLinearMap = br'.compl₁₂ φ.toLinearMap φ.toLinearMap :=
      B.ext fun s => B.ext fun t => by
        rw [hB, hB]
        exact h.pair.map_bracket h'.pair φ.toLinearMap he hf s t
    exact LinearMap.congr_fun₂ this x y
  · have : φ.toLinearMap ∘ₗ J = J' ∘ₗ φ.toLinearMap := B.ext fun s => by
      rw [hB]
      rcases s with i | i
      · change φ (J (e i)) = J' (φ (e i))
        rw [h.J_e, he, h'.J_e, map_add, map_smul, map_smul, he, hf]
      · change φ (J (f i)) = J' (φ (f i))
        rw [h.J_f, hf, h'.J_f, map_sub, map_neg, map_smul, map_smul, he, hf]
    exact LinearMap.congr_fun this x
  · have fe : ∀ i j, g (f i) (e j) = if i = j then -(c / 2) else 0 := fun i j => by
      rw [h.symm, h.g_ef]; simp only [eq_comm]
    have fe' : ∀ i j, g' (f' i) (e' j) = if i = j then -(c' / 2) else 0 := fun i j => by
      rw [h'.symm, h'.g_ef]; simp only [eq_comm]
    have e1 : c' = c' / c * c := (div_mul_cancel₀ _ hc.ne').symm
    have e2 : -(c' / 2) = c' / c * -(c / 2) := by linear_combination -(1 / 2) * e1
    have : LinearMap.compl₁₂ g' φ.toLinearMap φ.toLinearMap = (c' / c) • g :=
      B.ext fun s => B.ext fun t => by
        rw [hB, hB]
        change g' (φ _) (φ _) = c' / c * g _ _
        rw [hφ, hφ]
        rcases s with i | i <;> rcases t with j | j <;>
          simp only [Sum.elim_inl, Sum.elim_inr, h.g_ee, h.g_ff, h.g_ef, h'.g_ee, h'.g_ff, h'.g_ef,
            fe, fe'] <;> split_ifs <;> first | exact e1 | exact e2 | exact (mul_zero _).symm
    exact LinearMap.congr_fun₂ this x y

end Equiv

section Unique

/-- A nearly Kähler structure on a Lie algebra that is not Kähler. The map `L` is the Levi-Civita
connection of `g` on left-invariant vector fields. -/
structure IsStrictNearlyKaehler (br : V →ₗ[ℝ] V →ₗ[ℝ] V) (g : LinearMap.BilinForm ℝ V)
    (J : Module.End ℝ V) (L : V →ₗ[ℝ] Module.End ℝ V) : Prop where
  symm : ∀ x y, g x y = g y x
  pos : ∀ x, x ≠ 0 → 0 < g x x
  J_sq : ∀ x, J (J x) = -x
  J_skew : ∀ x y, g (J x) y = -g x (J y)
  metric : ∀ x y z, g (L x y) z = -g y (L x z)
  torsionFree : ∀ x y, L x y - L y x = br x y
  nearly : ∀ x, L x (J x) = J (L x x)
  strict : ∃ x y, L x (J y) ≠ J (L x y)

/-- Every strict nearly Kähler structure on a Lie algebra of dimension 6 with centre zero and an
invariant inner product is standard. -/
theorem IsStrictNearlyKaehler.exists_standardPair (h : IsCompactBracket br)
    (h6 : finrank ℝ V = 6) {g : LinearMap.BilinForm ℝ V} {J : Module.End ℝ V}
    {L : V →ₗ[ℝ] Module.End ℝ V} (H : IsStrictNearlyKaehler br g J L) :
    ∃ (e f : Fin 3 → V) (k c : ℝ), IsStandardPair br g J e f k c ∧ 0 < k ∧ 3 * k ^ 2 = 1 ∧
      0 < c := by
  obtain ⟨P, hdJ⟩ : ∃ P : V →ₗ[ℝ] V →ₗ[ℝ] V, ∀ x y, L x (J y) - J (L x y) = P x y :=
    ⟨LinearMap.mk₂ ℝ (fun x y => L x (J y) - J (L x y))
      (fun a b c => by simp only [map_add, LinearMap.add_apply]; abel)
      (fun a b c => by simp only [map_smul, LinearMap.smul_apply, smul_sub])
      (fun a b c => by simp only [map_add]; abel)
      (fun a b c => by simp only [map_smul, smul_sub]), fun _ _ => rfl⟩
  have hself : ∀ x, P x x = 0 := fun x => by rw [← hdJ, H.nearly, sub_self]
  have hP : ∀ x y, P x y = -P y x := fun x y => by
    have := hself (x + y)
    rw [map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, hself, hself, zero_add,
      add_zero] at this
    exact eq_neg_of_add_eq_zero_right this
  have hP0 : P ≠ 0 := fun e => by
    obtain ⟨x, y, hxy⟩ := H.strict
    exact hxy (sub_eq_zero.1 (by rw [hdJ, e]; rfl))
  obtain ⟨μ, hμ, b, hb⟩ := exists_isAdapted H.symm H.J_sq H.J_skew hP (P_J_right H.J_sq hdJ)
    (form_P_right H.symm H.metric H.J_skew hdJ) h6 H.pos hP0
  exact hb.exists_standardPair h hμ.ne' H.symm H.J_sq H.J_skew H.metric H.torsionFree hdJ hP

/-- **Two strict nearly Kähler structures on `𝔰𝔬(3) ⊕ 𝔰𝔬(3)` are isomorphic up to scale.** The
isomorphism is one of Lie algebras. -/
theorem IsStrictNearlyKaehler.unique (h : IsCompactBracket br) (h6 : finrank ℝ V = 6)
    {V' : Type*} [NormedAddCommGroup V'] [InnerProductSpace ℝ V'] [FiniteDimensional ℝ V']
    {br' : V' →ₗ[ℝ] V' →ₗ[ℝ] V'} (h' : IsCompactBracket br') (h6' : finrank ℝ V' = 6)
    {g : LinearMap.BilinForm ℝ V} {J : Module.End ℝ V} {L : V →ₗ[ℝ] Module.End ℝ V}
    {g' : LinearMap.BilinForm ℝ V'} {J' : Module.End ℝ V'} {L' : V' →ₗ[ℝ] Module.End ℝ V'}
    (H : IsStrictNearlyKaehler br g J L) (H' : IsStrictNearlyKaehler br' g' J' L') :
    ∃ φ : V ≃ₗ[ℝ] V', (∀ x y, φ (br x y) = br' (φ x) (φ y)) ∧ (∀ x, φ (J x) = J' (φ x)) ∧
      ∃ r : ℝ, 0 < r ∧ ∀ x y, g' (φ x) (φ y) = r * g x y := by
  obtain ⟨e, f, k, c, S, hk, h3, hc⟩ := H.exists_standardPair h h6
  obtain ⟨e', f', k', c', S', hk', h3', hc'⟩ := H'.exists_standardPair h' h6'
  exact S.exists_equiv S' h6 h6' hk hk' h3 h3' hc hc'

end Unique

end MathlibExt.ThreeSymmetric
