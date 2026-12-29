import MathlibExt.ThreeSymmetricStandardForm
import MathlibExt.ThreeSymmetricIsotropyCircle

/-!
# Homogeneous nearly Kähler structures of dimension 6 on the level of Lie algebras

A homogeneous nearly Kähler space `G/H` of dimension 6 that is not Kähler gives a real reductive
pair `𝔤 = 𝔥 ⊕ 𝔪` with an invariant metric `g`, complex structure `J` and Levi-Civita connection `Λ`
on `𝔪` (`IsNearlyKahlerPair`). This file joins the cases of Butruille's Lemma 5.1.

* `IsNearlyKahlerPair.classification`: `𝔥` has dimension 0, 1, 2, 3, 4 or 8. In dimension 0 and 1
  the space is locally `S³ × S³` with its standard structure.
* `IsNearlyKahlerPair.unique`: in dimension 2, 3, 4 and 8 two pairs with isotropy algebras of the
  same dimension are isomorphic. The isomorphism `𝔤 → 𝔤'` maps `𝔥` to `𝔥'`, and on the tangent
  spaces it is complex linear and multiplies the metric by a positive number.

The proof of uniqueness has three steps. In a suitable adapted basis the isotropy algebra is a
standard subalgebra of `𝔰𝔲(3)` (`ThreeSymmetricStandardForm`). A unitary map takes the adapted basis
of one space to that of the other, so both isotropy algebras have the same image in `End 𝔪`. Then
the connection and the curvature agree, and they determine the bracket. For `𝔥 = 𝔰𝔬(3)` the
complement `𝔪` is first replaced by the 3-symmetric one.

The proof uses no compactness, no classification of Lie algebras and no fundamental group. In the
literature these enter through the theorem of Myers and the list of compact Lie algebras. The
passage from the space `G/H` to the pair, and back, is not part of this file.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1 and Theorem 1.
-/

namespace MathlibExt.ThreeSymmetric

open Module So3

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

section ring

variable {R L L' M : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] [LieRing L']
  [LieAlgebra R L'] [AddCommGroup M] [Module R M] {ι : M →ₗ[R] L} {π : L →ₗ[R] M}
  {ι' : M →ₗ[R] L'} {π' : L' →ₗ[R] M}

/-- **A pair is known from its isotropy action as a linear space.** If the isotropy algebras of two
faithful reductive pairs have the same image in `End 𝔪`, then there is a linear bijection `𝔤 → 𝔤'`
that respects the projections to `𝔪`, the complements and the isotropy actions. -/
theorem IsReductive.exists_equiv (hr : IsReductive ι π) (hr' : IsReductive ι' π')
    (hf : ∀ a, π a = 0 → (∀ x, π ⁅a, ι x⁆ = 0) → a = 0)
    (hf' : ∀ a, π' a = 0 → (∀ x, π' ⁅a, ι' x⁆ = 0) → a = 0)
    (hH : ∀ A, (∃ a, π a = 0 ∧ isotropyAction ι π a = A) ↔
      ∃ a, π' a = 0 ∧ isotropyAction ι' π' a = A) :
    ∃ φ : L ≃ₗ[R] L', (∀ x, φ (ι x) = ι' x) ∧ (∀ a, π' (φ a) = π a) ∧
      ∀ a x, π a = 0 → π' ⁅φ a, ι' x⁆ = π ⁅a, ι x⁆ := by
  let F : LinearMap.ker π →ₗ[R] Module.End R M := isotropyAction ι π ∘ₗ (LinearMap.ker π).subtype
  let F' : LinearMap.ker π' →ₗ[R] Module.End R M :=
    isotropyAction ι' π' ∘ₗ (LinearMap.ker π').subtype
  have iF : Function.Injective F := LinearMap.ker_eq_bot.1 (LinearMap.ker_eq_bot'.2 fun a ha =>
    Subtype.ext (hf a a.2 fun x => LinearMap.congr_fun ha x))
  have iF' : Function.Injective F' := LinearMap.ker_eq_bot.1 (LinearMap.ker_eq_bot'.2 fun a ha =>
    Subtype.ext (hf' a a.2 fun x => LinearMap.congr_fun ha x))
  have hrange : LinearMap.range F = LinearMap.range F' := by
    ext A
    constructor
    · rintro ⟨a, rfl⟩
      obtain ⟨a', h1, h2⟩ := (hH _).1 ⟨a, a.2, rfl⟩
      exact ⟨⟨a', h1⟩, h2⟩
    · rintro ⟨a, rfl⟩
      obtain ⟨a', h1, h2⟩ := (hH _).2 ⟨a, a.2, rfl⟩
      exact ⟨⟨a', h1⟩, h2⟩
  let ψ : LinearMap.ker π ≃ₗ[R] LinearMap.ker π' := (LinearEquiv.ofInjective F iF).trans
    ((LinearEquiv.ofEq _ _ hrange).trans (LinearEquiv.ofInjective F' iF').symm)
  have hψ : ∀ a, F' (ψ a) = F a := fun a => by
    have := LinearEquiv.apply_symm_apply (LinearEquiv.ofInjective F' iF')
      (LinearEquiv.ofEq _ _ hrange (LinearEquiv.ofInjective F iF a))
    exact congrArg Subtype.val this
  let pr : L →ₗ[R] LinearMap.ker π := (LinearMap.id - ι ∘ₗ π).codRestrict _ fun a => by
    rw [LinearMap.mem_ker, LinearMap.sub_apply, map_sub, LinearMap.comp_apply, hr.proj,
      LinearMap.id_apply, sub_self]
  let φ : L →ₗ[R] L' := (LinearMap.ker π').subtype ∘ₗ (ψ : _ →ₗ[R] _) ∘ₗ pr + ι' ∘ₗ π
  have hφ : ∀ a, φ a = (ψ (pr a) : L') + ι' (π a) := fun a => rfl
  have prι : ∀ x, pr (ι x) = 0 := fun x => Subtype.ext (by
    change ι x - ι (π (ι x)) = 0
    rw [hr.proj, sub_self])
  have prk : ∀ a : LinearMap.ker π, pr a = a := fun a => Subtype.ext (by
    change (a : L) - ι (π a) = a
    rw [LinearMap.mem_ker.1 a.2, map_zero, sub_zero])
  have hφι : ∀ x, φ (ι x) = ι' x := fun x => by
    rw [hφ, prι, map_zero, hr.proj, Submodule.coe_zero, zero_add]
  have hφk : ∀ a : LinearMap.ker π, φ a = ψ a := fun a => by
    rw [hφ, prk, LinearMap.mem_ker.1 a.2, map_zero, add_zero]
  have hφπ : ∀ a, π' (φ a) = π a := fun a => by
    rw [hφ, map_add, LinearMap.mem_ker.1 (ψ (pr a)).2, hr'.proj, zero_add]
  refine ⟨LinearEquiv.ofBijective φ ⟨?_, fun z => ?_⟩, hφι, hφπ, fun a x ha => ?_⟩
  · refine LinearMap.ker_eq_bot.1 (LinearMap.ker_eq_bot'.2 fun a ha => ?_)
    have h0 : π a = 0 := by rw [← hφπ, ha, map_zero]
    have h1 := hφk ⟨a, h0⟩
    rw [ha] at h1
    have h2 : ψ ⟨a, h0⟩ = 0 := Subtype.ext h1.symm
    exact congrArg Subtype.val ((LinearEquiv.map_eq_zero_iff ψ).1 h2)
  · have hz : z - ι' (π' z) ∈ LinearMap.ker π' := by
      rw [LinearMap.mem_ker, map_sub, hr'.proj, sub_self]
    refine ⟨(ψ.symm ⟨_, hz⟩ : L) + ι (π' z), ?_⟩
    rw [map_add, hφι, hφk, LinearEquiv.apply_symm_apply, sub_add_cancel]
  · have h1 := hφk ⟨a, ha⟩
    change π' ⁅φ a, ι' x⁆ = _
    rw [show φ a = ψ ⟨a, ha⟩ from h1]
    exact LinearMap.congr_fun (hψ ⟨a, ha⟩) x

/-- The tensor `P x y = (∇_x J) y` is known from an adapted basis. -/
theorem IsAdapted.tensor_unique {g : LinearMap.BilinForm R M} {J : Module.End R M}
    {P P' : M →ₗ[R] M →ₗ[R] M} {μ : R} {b : Basis (Fin 3 ⊕ Fin 3) R M} (h : IsAdapted g J P μ b)
    (h' : IsAdapted g J P' μ b) (hP : ∀ x y, P x y = -P y x) (hP' : ∀ x y, P' x y = -P' y x)
    (hP0 : ∀ x, P x x = 0) (hP0' : ∀ x, P' x x = 0) (hPJ : ∀ x y, P x (J y) = -J (P x y))
    (hPJ' : ∀ x y, P' x (J y) = -J (P' x y)) : P = P' := by
  have e : ∀ i j, P (b (Sum.inl i)) (b (Sum.inl j)) = P' (b (Sum.inl i)) (b (Sum.inl j)) := by
    have q10 := hP (b (Sum.inl 1)) (b (Sum.inl 0))
    have q21 := hP (b (Sum.inl 2)) (b (Sum.inl 1))
    have q02 := hP (b (Sum.inl 0)) (b (Sum.inl 2))
    have q10' := hP' (b (Sum.inl 1)) (b (Sum.inl 0))
    have q21' := hP' (b (Sum.inl 2)) (b (Sum.inl 1))
    have q02' := hP' (b (Sum.inl 0)) (b (Sum.inl 2))
    intro i j
    fin_cases i <;> fin_cases j
    exacts [(hP0 _).trans (hP0' _).symm, h.p01.trans h'.p01.symm,
      q02.trans ((congrArg Neg.neg (h.p20.trans h'.p20.symm)).trans q02'.symm),
      q10.trans ((congrArg Neg.neg (h.p01.trans h'.p01.symm)).trans q10'.symm),
      (hP0 _).trans (hP0' _).symm, h.p12.trans h'.p12.symm, h.p20.trans h'.p20.symm,
      q21.trans ((congrArg Neg.neg (h.p12.trans h'.p12.symm)).trans q21'.symm),
      (hP0 _).trans (hP0' _).symm]
  have JP := apply_J_left hP hPJ
  have JP' := apply_J_left hP' hPJ'
  refine LinearMap.ext_basis b b fun s t => ?_
  rcases s with i | i <;> rcases t with j | j <;> simp only [h.inr, JP, JP', hPJ, hPJ', e]

end ring

section real

variable {L M : Type*} [LieRing L] [LieAlgebra ℝ L] [AddCommGroup M] [Module ℝ M]

/-- A real reductive pair with faithful isotropy action and an invariant nearly Kähler structure on
`𝔪` that is not Kähler. Here `Λ` is the Levi-Civita connection of the homogeneous space. -/
structure IsNearlyKahlerPair (g : LinearMap.BilinForm ℝ M) (J : Module.End ℝ M)
    (Λ : M →ₗ[ℝ] Module.End ℝ M) (ι : M →ₗ[ℝ] L) (π : L →ₗ[ℝ] M) : Prop where
  pair : IsHermitianPair g J Λ ι π
  faithful : ∀ a, π a = 0 → (∀ x, π ⁅a, ι x⁆ = 0) → a = 0
  symm : ∀ x y, g x y = g y x
  pos : ∀ x, x ≠ 0 → 0 < g x x
  sq : ∀ x, J (J x) = -x
  skew : ∀ x y, g (J x) y = -g x (J y)
  metric : ∀ x y z, g (Λ x y) z = -g y (Λ x z)
  nearly : ∀ x, Λ x (J x) = J (Λ x x)
  strict : ¬ ∀ x y, Λ x (J y) = J (Λ x y)

/-- The tensor `(∇_x J) y`. -/
def covDerivJ (J : Module.End ℝ M) (Λ : M →ₗ[ℝ] Module.End ℝ M) : M →ₗ[ℝ] M →ₗ[ℝ] M :=
  Λ.compl₂ J - Λ.compr₂ J

theorem covDerivJ_apply (J : Module.End ℝ M) (Λ : M →ₗ[ℝ] Module.End ℝ M) (x y : M) :
    Λ x (J y) - J (Λ x y) = covDerivJ J Λ x y := rfl

variable {g : LinearMap.BilinForm ℝ M} {J : Module.End ℝ M} {Λ : M →ₗ[ℝ] Module.End ℝ M}
  {ι : M →ₗ[ℝ] L} {π : L →ₗ[ℝ] M}

/-- The metric can be multiplied by a positive number. -/
theorem IsNearlyKahlerPair.smul (h : IsNearlyKahlerPair g J Λ ι π) {m : ℝ} (hm : 0 < m) :
    IsNearlyKahlerPair (m • g) J Λ ι π where
  pair := ⟨h.pair.red, h.pair.torsion, fun a x y ha => by
    simp only [LinearMap.smul_apply, h.pair.form a x y ha, smul_neg], h.pair.complex⟩
  faithful := h.faithful
  symm x y := by simp only [LinearMap.smul_apply, h.symm x y]
  pos x hx := by
    simp only [LinearMap.smul_apply, smul_eq_mul]; exact mul_pos hm (h.pos x hx)
  sq := h.sq
  skew x y := by simp only [LinearMap.smul_apply, h.skew x y, smul_neg]
  metric x y z := by simp only [LinearMap.smul_apply, h.metric x y z, smul_neg]
  nearly := h.nearly
  strict := h.strict

variable (h : IsNearlyKahlerPair g J Λ ι π)
include h

theorem IsNearlyKahlerPair.anti (x y : M) : covDerivJ J Λ x y = -covDerivJ J Λ y x := by
  change Λ x (J y) - J (Λ x y) = -(Λ y (J x) - J (Λ y x))
  have k := h.nearly (x + y)
  simp only [map_add, LinearMap.add_apply, h.nearly] at k
  linear_combination (norm := abel) k

theorem IsNearlyKahlerPair.self (x : M) : covDerivJ J Λ x x = 0 := sub_eq_zero.2 (h.nearly x)

theorem IsNearlyKahlerPair.J_right (x y : M) : covDerivJ J Λ x (J y) = -J (covDerivJ J Λ x y) :=
  P_J_right h.sq (fun _ _ => rfl) x y

theorem IsNearlyKahlerPair.form_right (x y z : M) :
    g (covDerivJ J Λ x y) z = -g (covDerivJ J Λ x z) y :=
  form_P_right h.symm h.metric h.skew (fun _ _ => rfl) x y z

/-- The isotropy algebra acts by symmetries of `g`, `J` and `∇ J`. -/
theorem IsNearlyKahlerPair.isSymmetry {a : L} (ha : π a = 0) :
    IsSymmetry g J (covDerivJ J Λ) (isotropyAction ι π a) := by
  have hg : ∀ x, (∀ y, g x y = 0) → x = 0 := fun x hx => by
    by_contra hne
    exact (h.pos x hne).ne' (hx x)
  have hcon := h.pair.red.connection_invariant h.pair.torsion hg (IsUnit.mk0 2 two_ne_zero) h.symm
    h.metric h.pair.form ha
  refine ⟨fun x y => h.pair.form a x y ha, fun x => h.pair.complex a x ha, fun x y => ?_⟩
  change π ⁅a, ι (Λ x (J y) - J (Λ x y))⁆ = (Λ (π ⁅a, ι x⁆) (J y) - J (Λ (π ⁅a, ι x⁆) y)) +
    (Λ x (J (π ⁅a, ι y⁆)) - J (Λ x (π ⁅a, ι y⁆)))
  rw [map_sub, lie_sub, map_sub, hcon, h.pair.complex _ _ ha, h.pair.complex _ _ ha, hcon, map_add]
  abel

/-- The isotropy algebra as an algebra of symmetries, with the same dimension. -/
theorem IsNearlyKahlerPair.exists_algebra :
    ∃ H : LieSubalgebra ℝ (symmetryAlgebra g J (covDerivJ J Λ)),
      (∀ A, A ∈ H ↔ ∃ a, π a = 0 ∧ isotropyAction ι π a = A.1) ∧
      finrank ℝ H = finrank ℝ (LinearMap.ker π) := by
  let F : LinearMap.ker π →ₗ[ℝ] symmetryAlgebra g J (covDerivJ J Λ) :=
    { toFun := fun a => ⟨isotropyAction ι π a, h.isSymmetry a.2⟩
      map_add' := fun a c => Subtype.ext (map_add _ _ _)
      map_smul' := fun r a => Subtype.ext (map_smul _ _ _) }
  have iF : Function.Injective F := LinearMap.ker_eq_bot.1 (LinearMap.ker_eq_bot'.2 fun a ha =>
    Subtype.ext (h.faithful a a.2 fun x => LinearMap.congr_fun (congrArg Subtype.val ha) x))
  refine ⟨{ LinearMap.range F with lie_mem' := ?_ }, fun A => ?_, ?_⟩
  · rintro _ _ ⟨a, rfl⟩ ⟨c, rfl⟩
    refine ⟨⟨⁅(a : L), (c : L)⁆, h.pair.red.lie_mem _ _ a.2 c.2⟩, Subtype.ext (LinearMap.ext
      fun x => ?_)⟩
    change π ⁅⁅(a : L), (c : L)⁆, ι x⁆ = π ⁅(a : L), ι (π ⁅(c : L), ι x⁆)⁆ -
      π ⁅(c : L), ι (π ⁅(a : L), ι x⁆)⁆
    rw [h.pair.red.lie_stable _ _ a.2, h.pair.red.lie_stable _ _ c.2, lie_lie, map_sub]
  · constructor
    · rintro ⟨a, rfl⟩; exact ⟨a, a.2, rfl⟩
    · rintro ⟨a, ha, e⟩; exact ⟨⟨a, ha⟩, Subtype.ext e⟩
  · exact LinearMap.finrank_range_of_inj iF

/-- **The isotropy algebra in standard form.** After a change of scale there is an adapted basis
with `μ = 1` in which the isotropy algebra is the standard algebra of its dimension, and this
dimension is 2, 3, 4 or 8. -/
theorem IsNearlyKahlerPair.exists_basis (h6 : finrank ℝ M = 6)
    (hd : 1 < finrank ℝ (LinearMap.ker π)) :
    ∃ m : ℝ, 0 < m ∧ ∃ b : Basis (Fin 3 ⊕ Fin 3) ℝ M, IsAdapted (m • g) J (covDerivJ J Λ) 1 b ∧
      (finrank ℝ (LinearMap.ker π) = 2 ∨ finrank ℝ (LinearMap.ker π) = 3 ∨
        finrank ℝ (LinearMap.ker π) = 4 ∨ finrank ℝ (LinearMap.ker π) = 8) ∧
      ∀ A, (∃ a, π a = 0 ∧ isotropyAction ι π a = A) ↔ IsSymmetry (m • g) J (covDerivJ J Λ) A ∧
        IsStandard (m • g) J b (finrank ℝ (LinearMap.ker π)) A := by
  obtain ⟨μ, hμ, b, hb, -⟩ := exists_isAdapted_of_nearlyKahler h6 h.pos h.symm h.sq h.skew h.metric
    h.nearly h.strict
  change IsAdapted g J (covDerivJ J Λ) μ b at hb
  have hm : 0 < μ ^ 2 := by positivity
  have S := h.smul hm
  refine ⟨μ ^ 2, hm, ?_⟩
  -- the basis `b / μ` is adapted with constant one
  have hu : IsUnit μ⁻¹ := (IsUnit.mk0 μ hμ.ne').inv
  let c := b.isUnitSMul (w := fun _ => μ⁻¹) fun _ => hu
  have hc : ∀ s, c s = μ⁻¹ • b s := fun s => b.isUnitSMul_apply _ s
  have hcA : IsAdapted (μ ^ 2 • g) J (covDerivJ J Λ) 1 c := by
    have p : ∀ i j k, covDerivJ J Λ (b i) (b j) = μ • b k →
        covDerivJ J Λ (c i) (c j) = (1 : ℝ) • c k := fun i j k e => by
      rw [hc, hc, hc, map_smul, map_smul, LinearMap.smul_apply, e, smul_smul, smul_smul, smul_smul]
      congr 1
      rw [mul_assoc, inv_mul_cancel₀ hμ.ne', mul_one, one_mul]
    refine ⟨fun i => by rw [hc, hc, hb.inr, map_smul], fun s t => ?_, p _ _ _ hb.p01,
      p _ _ _ hb.p12, p _ _ _ hb.p20⟩
    rw [hc, hc, LinearMap.smul_apply, LinearMap.smul_apply, map_smul, map_smul,
      LinearMap.smul_apply, hb.orthonormal, smul_eq_mul, smul_eq_mul, smul_eq_mul, ← mul_assoc,
      ← mul_assoc, pow_two, mul_inv_cancel_right₀ hμ.ne', mul_inv_cancel₀ hμ.ne', one_mul]
  obtain ⟨H, hH, hHd⟩ := S.exists_algebra
  obtain ⟨b', hb', ⟨hdim, hst⟩ | ⟨X, hX, x1, x2, x3, x4, hX2⟩⟩ := hcA.exists_standard one_ne_zero
    S.symm S.sq S.skew S.anti S.J_right S.form_right one_pos S.pos H (by rwa [hHd])
  · rw [hHd] at hdim hst
    refine ⟨b', hb', hdim, fun A => ⟨?_, fun hA => ?_⟩⟩
    · rintro ⟨a, ha, rfl⟩
      have : (⟨_, S.isSymmetry ha⟩ : symmetryAlgebra (μ ^ 2 • g) J (covDerivJ J Λ)) ∈
        H.toSubmodule := (hH _).2 ⟨a, ha, rfl⟩
      rw [hst] at this
      exact ⟨S.isSymmetry ha, this⟩
    · have : (⟨A, hA.1⟩ : symmetryAlgebra (μ ^ 2 • g) J (covDerivJ J Λ)) ∈ H.toSubmodule := by
        rw [hst]; exact hA.2
      exact (hH _).1 this
  · -- the standard `𝔰𝔲(2)` does not occur
    exfalso
    obtain ⟨t, ht, et⟩ := (hH _).1 (hX 0)
    obtain ⟨r, hr, er⟩ := (hH _).1 (hX 1)
    have ev : ∀ {a : L} {A : Module.End ℝ M}, isotropyAction ι π a = A → ∀ x, π ⁅a, ι x⁆ = A x :=
      fun e x => LinearMap.congr_fun e x
    obtain ⟨a, ha, hne⟩ := S.pair.not_su2 hb' (fun r hr => by simpa using hr)
      (IsUnit.mk0 2 two_ne_zero) (IsUnit.mk0 3 three_ne_zero) S.symm S.sq S.skew S.anti S.metric
      (fun _ _ => rfl) (fun p q => by positivity) ht hr ((ev et _).trans x1) ((ev et _).trans x2)
      ((ev er _).trans x3) ((ev er _).trans x4)
    exact hne (hX2 _ ((hH ⟨_, S.isSymmetry ha⟩).2 ⟨a, ha, rfl⟩))

/-- **The isotropy algebras of Butruille's Lemma 5.1.** Let `𝔤 = 𝔥 ⊕ 𝔪` be a real reductive
pair with faithful isotropy action, and let `𝔪` have dimension 6 with an invariant nearly
Kähler structure that is not Kähler. Then one of the following holds.

* `𝔥` has dimension 0 or 1. Then there is a complement `ι' 𝔪` that is a Lie algebra, and `φ`
  identifies it with `𝔰𝔬(3) ⊕ 𝔰𝔬(3)` and the structure on `𝔪` with the standard one.
* `𝔥` has dimension 2, 3, 4 or 8. Then the pair is unique up to isomorphism and scale
  (`IsNearlyKahlerPair.unique`).

There is no hypothesis on compactness or on the fundamental group. -/
theorem IsNearlyKahlerPair.classification [FiniteDimensional ℝ L] (h6 : finrank ℝ M = 6) {s : ℝ}
    (hs : s ^ 2 = 3) :
    (finrank ℝ (LinearMap.ker π) ≤ 1 ∧ ∃ (ι' : M →ₗ[ℝ] L) (φ : M ≃ₗ[ℝ] So3 ℝ × So3 ℝ),
      (∀ x, π (ι' x) = x) ∧ (∀ x y, ⁅ι' x, ι' y⁆ = ι' (π ⁅ι' x, ι' y⁆)) ∧
      (∀ x y, φ (π ⁅ι' x, ι' y⁆) = prodLie ℝ (φ x) (φ y)) ∧
      (∀ x, φ (s • J x) = ((φ x).1 - (2 : ℝ) • (φ x).2, (2 : ℝ) • (φ x).1 - (φ x).2)) ∧
      ∃ m : ℝ, m ≠ 0 ∧ ∀ x y, g x y = m * (2 * dot ℝ (φ x).1 (φ y).1 - dot ℝ (φ x).1 (φ y).2 -
        dot ℝ (φ x).2 (φ y).1 + 2 * dot ℝ (φ x).2 (φ y).2)) ∨
    finrank ℝ (LinearMap.ker π) = 2 ∨ finrank ℝ (LinearMap.ker π) = 3 ∨
      finrank ℝ (LinearMap.ker π) = 4 ∨ finrank ℝ (LinearMap.ker π) = 8 := by
  have : FiniteDimensional ℝ M := FiniteDimensional.of_finrank_pos (by omega)
  have surj : Function.Surjective π := fun x => ⟨ι x, h.pair.red.proj x⟩
  have hL : 6 + finrank ℝ (LinearMap.ker π) = finrank ℝ L := by
    rw [← π.finrank_range_add_finrank_ker, LinearMap.range_eq_top.2 surj, finrank_top, h6]
  by_cases hd : 1 < finrank ℝ (LinearMap.ker π)
  · obtain ⟨-, -, -, -, hdim, -⟩ := h.exists_basis h6 hd
    exact Or.inr hdim
  refine Or.inl ⟨by omega, ?_⟩
  by_cases h1 : finrank ℝ (LinearMap.ker π) = 1
  · exact h.pair.standard_of_finrank_seven (by omega) h6 h.pos h.symm h.sq h.skew h.metric h.nearly
      h.strict hs
  -- isotropy zero
  have hk : LinearMap.ker π = ⊥ := Submodule.finrank_eq_zero.1 (by omega)
  have ιπ : ∀ a, ι (π a) = a := fun a => LinearMap.ker_eq_bot.1 hk (h.pair.red.proj (π a))
  let br : M →ₗ[ℝ] M →ₗ[ℝ] M := ((lieBilin L).compl₁₂ ι ι).compr₂ π
  have hbr : ∀ x y, br x y = π ⁅ι x, ι y⁆ := fun x y => rfl
  have s0 : s ≠ 0 := fun h => by rw [h] at hs; norm_num at hs
  obtain ⟨φ, f1, f2, f3⟩ := nearlyKahler_standard_of_bracket (br := br) (K := s • J) h6
    (fun x y => by rw [hbr, hbr, ← map_neg, lie_skew])
    (fun x y z => by simp only [hbr, ιπ]; rw [← map_add, ← leibniz_lie]) h.pos h.symm
    (fun x y => by
      simp only [LinearMap.smul_apply, map_smul, h.skew, smul_neg])
    (fun x => by
      simp only [LinearMap.smul_apply, map_smul, h.sq, smul_neg, smul_smul]
      rw [← pow_two, hs])
    ⟨h.pair.torsion, fun x y z => by rw [h.metric, neg_add_cancel]⟩
    (fun x => by simp only [LinearMap.smul_apply, map_smul, h.nearly])
    fun hK => h.strict fun x y => by
      have := hK x y
      rw [LinearMap.smul_apply, map_smul] at this
      exact smul_right_injective M s0 this
  exact ⟨ι, φ, h.pair.red.proj, fun x y => (ιπ _).symm, f1, f2, f3⟩

end real

section compare

variable {L L' M M' : Type*} [LieRing L] [LieAlgebra ℝ L] [LieRing L'] [LieAlgebra ℝ L']
  [AddCommGroup M] [Module ℝ M] [AddCommGroup M'] [Module ℝ M'] {g : LinearMap.BilinForm ℝ M}
  {J : Module.End ℝ M} {Λ : M →ₗ[ℝ] Module.End ℝ M} {ι : M →ₗ[ℝ] L} {π : L →ₗ[ℝ] M}
  {b : Basis (Fin 3 ⊕ Fin 3) ℝ M}

/-- The rotation of `e i` to `e j` is a symmetry. -/
theorem IsNearlyKahlerPair.exists_rotation (S : IsNearlyKahlerPair g J Λ ι π)
    (hb : IsAdapted g J (covDerivJ J Λ) 1 b) {i j : Fin 3} (hij : i ≠ j) :
    ∃ A, IsSymmetry g J (covDerivJ J Λ) A ∧ A (b (Sum.inl i)) = b (Sum.inl j) ∧
      A (b (Sum.inl j)) = -b (Sum.inl i) ∧ ∀ k, k ≠ i → k ≠ j → A (b (Sum.inl k)) = 0 := by
  obtain ⟨A, hA, hA'⟩ := hb.exists_symmetry S.sq S.skew S.anti S.self S.J_right
    (p := fun k l => (if k = i ∧ l = j then 1 else 0) - if k = j ∧ l = i then 1 else 0)
    (q := fun _ _ => 0) (fun k l => by simp only [and_comm, neg_sub])
    (fun k => by
      beta_reduce
      rw [if_neg fun h => hij (h.1.symm.trans h.2), if_neg fun h => hij (h.2.symm.trans h.1),
        sub_zero]) (fun _ _ => rfl) (by simp)
  refine ⟨A, hA, ?_, ?_, fun k k1 k2 => ?_⟩ <;> rw [hA'] <;> simp only [zero_smul, add_zero]
  · rw [Finset.sum_eq_single j (fun l _ hl => by simp [hl, hij]) (by simp)]; simp [hij]
  · rw [Finset.sum_eq_single i (fun l _ hl => by simp [hl, hij.symm]) (by simp)]
    simp [hij.symm]
  · exact Finset.sum_eq_zero fun l _ => by simp [k1, k2]

/-- **The 3-symmetric complement for isotropy `𝔰𝔬(3)`.** -/
theorem IsNearlyKahlerPair.exists_so3_complement (S : IsNearlyKahlerPair g J Λ ι π)
    (hb : IsAdapted g J (covDerivJ J Λ) 1 b)
    (hH : ∀ A, IsSymmetry g J (covDerivJ J Λ) A → IsStandard g J b 3 A →
      ∃ a, π a = 0 ∧ isotropyAction ι π a = A) :
    ∃ (ι₁ : M →ₗ[ℝ] L) (Λ₁ : M →ₗ[ℝ] Module.End ℝ M), IsHermitianPair g J Λ₁ ι₁ π ∧
      (∀ x y, (2 : ℝ) • Λ₁ x y = J (covDerivJ J Λ x y)) ∧
      ∀ a x, π a = 0 → π ⁅a, ι₁ x⁆ = π ⁅a, ι x⁆ := by
  have eJ : ∀ i j, g (b (Sum.inl i)) (J (b (Sum.inl j))) = 0 := fun i j => by
    rw [← hb.inr, hb.orthonormal]; simp
  have rot : ∀ i j : Fin 3, i ≠ j → ∃ x, π x = 0 ∧ π ⁅x, ι (b (Sum.inl i))⁆ = b (Sum.inl j) ∧
      π ⁅x, ι (b (Sum.inl j))⁆ = -b (Sum.inl i) ∧
      ∀ k, k ≠ i → k ≠ j → π ⁅x, ι (b (Sum.inl k))⁆ = 0 := fun i j hij => by
    obtain ⟨A, hA, a1, a2, a3⟩ := S.exists_rotation hb hij
    obtain ⟨x, hx, e⟩ := hH A hA ⟨fun h => absurd h (by decide), fun _ k l => by
      by_cases k1 : k = i
      · rw [k1, a1, eJ]
      · by_cases k2 : k = j
        · rw [k2, a2, map_neg, LinearMap.neg_apply, eJ, neg_zero]
        · rw [a3 k k1 k2, map_zero, LinearMap.zero_apply], fun h => absurd h (by decide)⟩
    have ev : ∀ v, π ⁅x, ι v⁆ = A v := fun v => LinearMap.congr_fun e v
    exact ⟨x, hx, (ev _).trans a1, (ev _).trans a2, fun k k1 k2 => (ev _).trans (a3 k k1 k2)⟩
  obtain ⟨x0, h0, p0, q0, r0⟩ := rot 1 2 (by decide)
  obtain ⟨x1, h1, p1, q1, r1⟩ := rot 2 0 (by decide)
  obtain ⟨x2, h2, p2, q2, r2⟩ := rot 0 1 (by decide)
  obtain ⟨κ, hκ, hp, h3⟩ := S.pair.exists_complement_of_so3 hb (IsUnit.mk0 2 two_ne_zero) S.symm
    S.sq S.skew S.metric (fun _ _ => rfl) (x := ![x0, x1, x2])
    (fun i => by fin_cases i; exacts [h0, h1, h2])
    ⟨fun i => by
      fin_cases i
      exacts [r0 0 (by decide) (by decide), r1 1 (by decide) (by decide),
        r2 2 (by decide) (by decide)], p0, p1, p2, q1, q2, q0⟩ S.faithful
  refine ⟨_, _, hp, h3, fun a x ha => ?_⟩
  rw [LinearMap.sub_apply, lie_sub, map_sub, S.pair.red.lie_mem a _ ha (hκ x), sub_zero]

/-- **Two pairs on the same space with the same standard isotropy algebra are isomorphic.** -/
theorem IsNearlyKahlerPair.exists_lieEquiv {Λ' : M →ₗ[ℝ] Module.End ℝ M} {ι' : M →ₗ[ℝ] L'}
    {π' : L' →ₗ[ℝ] M} (S : IsNearlyKahlerPair g J Λ ι π) (S' : IsNearlyKahlerPair g J Λ' ι' π')
    (hP : covDerivJ J Λ = covDerivJ J Λ') {d : ℕ}
    (hb : IsAdapted g J (covDerivJ J Λ) 1 b) (hd : d = 2 ∨ d = 3 ∨ d = 4 ∨ d = 8)
    (hH : ∀ A, (∃ a, π a = 0 ∧ isotropyAction ι π a = A) ↔
      IsSymmetry g J (covDerivJ J Λ) A ∧ IsStandard g J b d A)
    (hH' : ∀ A, (∃ a, π' a = 0 ∧ isotropyAction ι' π' a = A) ↔
      IsSymmetry g J (covDerivJ J Λ) A ∧ IsStandard g J b d A) :
    ∃ φ : L ≃ₗ⁅ℝ⁆ L', ∀ a, π' (φ a) = π a := by
  have h2 : IsUnit (2 : ℝ) := IsUnit.mk0 2 two_ne_zero
  have h3 : IsUnit (3 : ℝ) := IsUnit.mk0 3 three_ne_zero
  have hdJ' : ∀ x y, Λ' x (J y) - J (Λ' x y) = covDerivJ J Λ x y := fun x y => by rw [hP]; rfl
  have ee : ∀ i j, g (b (Sum.inl i)) (b (Sum.inl j)) = if i = j then 1 else 0 := fun i j => by
    rw [hb.orthonormal]; simp
  have eJ : ∀ i j, g (b (Sum.inl i)) (J (b (Sum.inl j))) = 0 := fun i j => by
    rw [← hb.inr, hb.orthonormal]; simp
  have JJ : ∀ i j, i ≠ j → g (J (b (Sum.inl i))) (J (b (Sum.inl j))) = 0 :=
    fun i j hij => by rw [← hb.inr, ← hb.inr, hb.orthonormal]; simp [hij]
  have Je : ∀ i j, g (J (b (Sum.inl i))) (b (Sum.inl j)) = 0 := fun i j => by rw [S.symm, eJ]
  by_cases hd3 : d = 3
  · subst hd3
    obtain ⟨κ, Γ, hp, e1, e2⟩ := S.exists_so3_complement hb fun A h1 h2 => (hH A).2 ⟨h1, h2⟩
    obtain ⟨κ', Γ', hp', e1', e2'⟩ := S'.exists_so3_complement (hP ▸ hb) fun A h1 h2 =>
      (hH' A).2 ⟨hP ▸ h1, h2⟩
    rw [← hP] at e1'
    have ac : ∀ a, π a = 0 → isotropyAction κ π a = isotropyAction ι π a := fun a ha =>
      LinearMap.ext fun x => e2 a x ha
    have ac' : ∀ a, π' a = 0 → isotropyAction κ' π' a = isotropyAction ι' π' a := fun a ha =>
      LinearMap.ext fun x => e2' a x ha
    have f' : ∀ a, π' a = 0 → (∀ x, π' ⁅a, κ' x⁆ = 0) → a = 0 := fun a ha hx =>
      S'.faithful a ha fun x => by rw [← e2' a x ha, hx]
    obtain ⟨φ, φ1, φ2, φ3⟩ := hp.red.exists_equiv hp'.red
      (fun a ha hx => S.faithful a ha fun x => by rw [← e2 a x ha, hx]) f' fun A => by
        constructor
        · rintro ⟨a, ha, rfl⟩
          obtain ⟨c, hc, e⟩ := (hH' _).2 ((hH _).1 ⟨a, ha, rfl⟩)
          exact ⟨c, hc, by rw [ac' c hc, e, ac a ha]⟩
        · rintro ⟨a, ha, rfl⟩
          obtain ⟨c, hc, e⟩ := (hH _).2 ((hH' _).1 ⟨a, ha, rfl⟩)
          exact ⟨c, hc, by rw [ac c hc, e, ac' a ha]⟩
    refine ⟨{ φ with map_lie' := fun {x y} => ?_ }, φ2⟩
    exact hp.map_lie_of_so3 hp' hb h2 S.symm S.sq S.skew e1 e1' (φ : L →ₗ[ℝ] L') φ1
      (fun a ha => (φ2 a).trans ha) φ3 f'
      (fun a ha k l => by
        rw [e2 a _ ha]; exact ((hH _).1 ⟨a, ha, rfl⟩).2.2.1 rfl k l)
      (fun a ha k l => by
        rw [e2' a _ ha]; exact ((hH' _).1 ⟨a, ha, rfl⟩).2.2.1 rfl k l) x y
  · obtain ⟨φ, φ1, φ2, φ3⟩ := S.pair.red.exists_equiv S'.pair.red S.faithful S'.faithful fun A =>
      (hH A).trans (hH' A).symm
    -- a generic element of the torus
    obtain ⟨C, hC, hC'⟩ := hb.exists_symmetry S.sq S.skew S.anti S.self S.J_right
      (p := fun _ _ => 0) (q := fun k l => if k = l then (![1, 3, -4] : Fin 3 → ℝ) k else 0)
      (fun _ _ => by simp) (fun _ => rfl) (fun k l => by
        beta_reduce
        by_cases hkl : k = l
        · rw [hkl]
        · rw [if_neg hkl, if_neg (Ne.symm hkl)]) (by simp; norm_num)
    have hCe : ∀ i, C (b (Sum.inl i)) = (![1, 3, -4] : Fin 3 → ℝ) i • J (b (Sum.inl i)) :=
      fun i => by
        rw [hC', Finset.sum_eq_single i (fun l _ hl => by simp [hl.symm]) (by simp)]; simp
    obtain ⟨c, hc, ec⟩ := (hH C).2 ⟨hC, fun _ i j hij => by
        rw [hCe, map_smul, LinearMap.smul_apply, LinearMap.smul_apply, Je, JJ i j hij, smul_zero]
        exact ⟨rfl, rfl⟩, fun h => absurd h hd3, fun _ i hi => by
        rw [hCe, map_smul, LinearMap.smul_apply, LinearMap.smul_apply, Je, JJ i 2 hi, smul_zero]
        exact ⟨rfl, rfl⟩⟩
    have hgen : IsGeneric (![1, 3, -4] : Fin 3 → ℝ) := by
      refine ⟨fun i j hij r hr => (mul_eq_zero.1 hr).resolve_left ?_,
        fun i j k l hij hkl n1 n2 r hr => (mul_eq_zero.1 hr).resolve_left ?_⟩
      · fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | norm_num
      · fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | skip
        all_goals fin_cases k <;> fin_cases l <;>
          first | exact absurd rfl hkl | exact absurd ⟨rfl, rfl⟩ n1 | exact absurd ⟨rfl, rfl⟩ n2 |
            norm_num
    have hnon : IsNonResonant (![1, 3, -4] : Fin 3 → ℝ) := fun i j k r hr =>
      (mul_eq_zero.1 hr).resolve_left (by
        fin_cases i <;> fin_cases j <;> fin_cases k <;> norm_num)
    have st : ∀ a, π a = 0 → IsSymmetry g J (covDerivJ J Λ) (isotropyAction ι π a) ∧
      IsStandard g J b d (isotropyAction ι π a) := fun a ha => (hH _).1 ⟨a, ha, rfl⟩
    have st' : ∀ a, π' a = 0 → IsSymmetry g J (covDerivJ J Λ) (isotropyAction ι' π' a) ∧
      IsStandard g J b d (isotropyAction ι' π' a) := fun a ha => (hH' _).1 ⟨a, ha, rfl⟩
    have sw : ∀ {A}, IsSymmetry g J (covDerivJ J Λ) A → ∀ i j,
        g (A (b (Sum.inl i))) (J (b (Sum.inl j))) = g (A (b (Sum.inl j))) (J (b (Sum.inl i))) :=
      fun hA i j => by rw [hA.skew, hA.complex, S.symm, S.skew, neg_neg]
    -- a pair of vectors that a rotation in the algebra exchanges
    have rot : ∀ i j, i ≠ j → (∀ A, IsSymmetry g J (covDerivJ J Λ) A →
        A (b (Sum.inl i)) = b (Sum.inl j) → A (b (Sum.inl j)) = -b (Sum.inl i) →
        (∀ k, k ≠ i → k ≠ j → A (b (Sum.inl k)) = 0) → IsStandard g J b d A) →
        ∃ a, π a = 0 ∧ π ⁅a, ι (b (Sum.inl i))⁆ = b (Sum.inl j) ∧
          π ⁅a, ι (b (Sum.inl j))⁆ = -b (Sum.inl i) := fun i j hij hs => by
      obtain ⟨A, hA, a1, a2, a3⟩ := S.exists_rotation hb hij
      obtain ⟨a, ha, e⟩ := (hH A).2 ⟨hA, hs A hA a1 a2 a3⟩
      exact ⟨a, ha, (LinearMap.congr_fun e _).trans a1, (LinearMap.congr_fun e _).trans a2⟩
    refine ⟨{ φ with map_lie' := fun {x y} => ?_ }, φ2⟩
    refine S.pair.map_lie_of_torus hb (fun r hr => by rwa [mul_one] at hr) h2 h3 S.symm S.sq S.skew
      S.anti S.metric (fun _ _ => rfl) S'.metric hdJ' S'.pair hc (α := ![1, 3, -4])
      (fun i => ((LinearMap.congr_fun ec _).trans (hCe i)).trans (by rw [hb.inr])) hgen hnon
      (φ : L →ₗ[ℝ] L') φ1 (fun a ha => (φ2 a).trans ha) φ3 S'.faithful (fun i j hij => ?_) x y
    rcases hd with rfl | rfl | rfl | rfl
    · exact Or.inl ⟨fun a ha => ((st a ha).2.1 rfl i j hij).2,
        fun a ha => ((st' a ha).2.1 rfl i j hij).2⟩
    · exact absurd rfl hd3
    · by_cases hj : j = 2
      · subst hj
        exact Or.inl ⟨fun a ha => ((st a ha).2.2.2 rfl i hij).2,
          fun a ha => ((st' a ha).2.2.2 rfl i hij).2⟩
      by_cases hi : i = 2
      · subst hi
        exact Or.inl ⟨fun a ha => (sw (st a ha).1 2 j).trans ((st a ha).2.2.2 rfl j hj).2,
          fun a ha => (sw (st' a ha).1 2 j).trans ((st' a ha).2.2.2 rfl j hj).2⟩
      refine Or.inr (rot i j hij fun A _ a1 a2 _ => ⟨fun h => absurd h (by decide),
        fun h => absurd h (by decide), fun _ k hk => ?_⟩)
      have hk' : k = i ∨ k = j := by omega
      rcases hk' with rfl | rfl
      · rw [a1, ee, eJ, if_neg hj]; exact ⟨rfl, rfl⟩
      · rw [a2, map_neg, LinearMap.neg_apply, LinearMap.neg_apply, ee, eJ, if_neg hi, neg_zero]
        exact ⟨rfl, rfl⟩
    · exact Or.inr (rot i j hij fun A _ _ _ _ => ⟨fun h => absurd h (by decide),
        fun h => absurd h (by decide), fun h => absurd h (by decide)⟩)

section transport

variable {g' : LinearMap.BilinForm ℝ M'} {J' : Module.End ℝ M'} {Λ' : M' →ₗ[ℝ] Module.End ℝ M'}
  {ι' : M' →ₗ[ℝ] L'} {π' : L' →ₗ[ℝ] M'}

/-- The connection that corresponds to `Λ'` under a linear bijection `U : 𝔪 → 𝔪'`. -/
def pullConnection (U : M ≃ₗ[ℝ] M') (Λ' : M' →ₗ[ℝ] Module.End ℝ M') : M →ₗ[ℝ] Module.End ℝ M :=
  (Λ'.compl₁₂ (U : M →ₗ[ℝ] M') (U : M →ₗ[ℝ] M')).compr₂ (U.symm : M' →ₗ[ℝ] M)

theorem pullConnection_apply (U : M ≃ₗ[ℝ] M') (Λ' : M' →ₗ[ℝ] Module.End ℝ M') (x y : M) :
    pullConnection U Λ' x y = U.symm (Λ' (U x) (U y)) := rfl

/-- A unitary map carries a pair over to another space. -/
theorem IsNearlyKahlerPair.transport (S : IsNearlyKahlerPair g' J' Λ' ι' π') (U : M ≃ₗ[ℝ] M')
    (hg : ∀ x y, g' (U x) (U y) = g x y) (hJ : ∀ x, U (J x) = J' (U x)) :
    IsNearlyKahlerPair g J (pullConnection U Λ') (ι' ∘ₗ (U : M →ₗ[ℝ] M'))
      ((U.symm : M' →ₗ[ℝ] M) ∘ₗ π') := by
  have z : ∀ a, ((U.symm : M' →ₗ[ℝ] M) ∘ₗ π') a = 0 → π' a = 0 := fun a ha =>
    (LinearEquiv.map_eq_zero_iff U.symm).1 ha
  have hJ' : ∀ x, J (U.symm x) = U.symm (J' x) := fun x => U.injective (by
    rw [hJ, U.apply_symm_apply, U.apply_symm_apply])
  have e : ∀ x y, U.symm x = y ↔ x = U y := fun x y => U.symm_apply_eq
  refine ⟨⟨⟨fun x => ?_, fun a c ha hc => ?_, fun a x ha => ?_⟩, fun x y => ?_, fun a x y ha => ?_,
    fun a x ha => ?_⟩, fun a ha hx => S.faithful a (z a ha) fun x => ?_, fun x y => ?_,
    fun x hx => ?_, fun x => ?_, fun x y => ?_, fun x y v => ?_, fun x => ?_, fun hs => ?_⟩
  · change U.symm (π' (ι' (U x))) = x
    rw [S.pair.red.proj, U.symm_apply_apply]
  · change U.symm (π' ⁅a, c⁆) = 0
    rw [S.pair.red.lie_mem a c (z a ha) (z c hc), map_zero]
  · change ι' (U (U.symm (π' ⁅a, ι' (U x)⁆))) = ⁅a, ι' (U x)⁆
    rw [U.apply_symm_apply, S.pair.red.lie_stable a _ (z a ha)]
  · change U.symm (Λ' (U x) (U y)) - U.symm (Λ' (U y) (U x)) = U.symm (π' ⁅ι' (U x), ι' (U y)⁆)
    rw [← map_sub, S.pair.torsion]
  · change g (U.symm (π' ⁅a, ι' (U x)⁆)) y = -g x (U.symm (π' ⁅a, ι' (U y)⁆))
    rw [← hg, ← hg, U.apply_symm_apply, U.apply_symm_apply, S.pair.form a _ _ (z a ha)]
  · change U.symm (π' ⁅a, ι' (U (J x))⁆) = J (U.symm (π' ⁅a, ι' (U x)⁆))
    rw [hJ, hJ', S.pair.complex a _ (z a ha)]
  · have := hx (U.symm x)
    change U.symm (π' ⁅a, ι' (U (U.symm x))⁆) = 0 at this
    rwa [U.apply_symm_apply, LinearEquiv.map_eq_zero_iff] at this
  · rw [← hg, S.symm, hg]
  · rw [← hg]; exact S.pos _ fun h => hx ((LinearEquiv.map_eq_zero_iff U).1 h)
  · exact U.injective (by rw [hJ, hJ, S.sq, map_neg])
  · rw [← hg, ← hg, hJ, hJ, S.skew]
  · rw [pullConnection_apply, pullConnection_apply, ← hg, ← hg, U.apply_symm_apply,
      U.apply_symm_apply, S.metric]
  · rw [pullConnection_apply, pullConnection_apply, hJ, hJ', S.nearly]
  · refine S.strict fun x y => U.symm.injective ?_
    have := hs (U.symm x) (U.symm y)
    rwa [pullConnection_apply, pullConnection_apply, hJ, hJ', U.apply_symm_apply,
      U.apply_symm_apply] at this

/-- **The step of Butruille's Lemma 5.1 for isotropy of dimension at least two.** Two homogeneous
nearly Kähler structures of dimension 6 that are not Kähler, with isotropy algebras of the same
dimension `d > 1` that act faithfully, are isomorphic up to scale: there is an isomorphism
`φ : 𝔤 → 𝔤'` of Lie algebras that maps `𝔥` to `𝔥'` and induces a complex linear homothety `U` of the
tangent spaces. -/
theorem IsNearlyKahlerPair.unique (S : IsNearlyKahlerPair g J Λ ι π)
    (S' : IsNearlyKahlerPair g' J' Λ' ι' π') (h6 : finrank ℝ M = 6) (h6' : finrank ℝ M' = 6)
    (hd : 1 < finrank ℝ (LinearMap.ker π))
    (hdd : finrank ℝ (LinearMap.ker π) = finrank ℝ (LinearMap.ker π')) :
    ∃ (φ : L ≃ₗ⁅ℝ⁆ L') (U : M ≃ₗ[ℝ] M') (m : ℝ), 0 < m ∧ (∀ a, π' (φ a) = U (π a)) ∧
      (∀ x, U (J x) = J' (U x)) ∧ ∀ x y, g' (U x) (U y) = m * g x y := by
  obtain ⟨m, hm, b, hb, hdim, hH⟩ := S.exists_basis h6 hd
  obtain ⟨m', hm', b', hb', -, hH'⟩ := S'.exists_basis h6' (hdd ▸ hd)
  rw [← hdd] at hH'
  obtain ⟨d, hd'⟩ : ∃ d, finrank ℝ (LinearMap.ker π) = d := ⟨_, rfl⟩
  rw [hd'] at hdim hH hH'
  have T := S.smul hm
  have T' := S'.smul hm'
  let U : M ≃ₗ[ℝ] M' := b.equiv b' (Equiv.refl _)
  have hU : ∀ s, U (b s) = b' s := fun s => b.equiv_apply s b' _
  have hUg : ∀ x y, (m' • g') (U x) (U y) = (m • g) x y := LinearMap.congr_fun₂
    (LinearMap.ext_basis b b fun s t => by
      change (m' • g') (U (b s)) (U (b t)) = _
      rw [hU, hU, hb.orthonormal, hb'.orthonormal] :
      (m' • g').compl₁₂ (U : M →ₗ[ℝ] M') (U : M →ₗ[ℝ] M') = m • g)
  have hUJ : ∀ x, U (J x) = J' (U x) := LinearMap.congr_fun (b.ext fun s => by
    change U (J (b s)) = J' (U (b s))
    rcases s with i | i
    · rw [← hb.inr, hU, hU, hb'.inr]
    · rw [hb.inr, S.sq, map_neg, hU, ← hb.inr, hU, hb'.inr, S'.sq] :
      (U : M →ₗ[ℝ] M') ∘ₗ J = J' ∘ₗ (U : M →ₗ[ℝ] M'))
  have hUJ' : ∀ x, J (U.symm x) = U.symm (J' x) := fun x => U.injective (by
    rw [hUJ, U.apply_symm_apply, U.apply_symm_apply])
  have T'' := T'.transport U hUg hUJ
  -- the two tensors `∇ J` agree
  have D : ∀ x y, covDerivJ J (pullConnection U Λ') x y = U.symm (covDerivJ J' Λ' (U x) (U y)) :=
    fun x y => by
      change U.symm (Λ' (U x) (U (J y))) - J (U.symm (Λ' (U x) (U y))) =
        U.symm (Λ' (U x) (J' (U y)) - J' (Λ' (U x) (U y)))
      rw [hUJ, hUJ', map_sub]
  have hb'' : IsAdapted (m • g) J (covDerivJ J (pullConnection U Λ')) 1 b := by
    have p : ∀ i j k, covDerivJ J' Λ' (b' i) (b' j) = (1 : ℝ) • b' k →
        covDerivJ J (pullConnection U Λ') (b i) (b j) = (1 : ℝ) • b k := fun i j k e => by
      rw [D, hU, hU, e, map_smul, ← hU, U.symm_apply_apply]
    exact ⟨hb.inr, hb.orthonormal, p _ _ _ hb'.p01, p _ _ _ hb'.p12, p _ _ _ hb'.p20⟩
  have hP : covDerivJ J Λ = covDerivJ J (pullConnection U Λ') :=
    hb.tensor_unique hb'' T.anti T''.anti T.self T''.self T.J_right T''.J_right
  have H'' : ∀ A, (∃ a, ((U.symm : M' →ₗ[ℝ] M) ∘ₗ π') a = 0 ∧
      isotropyAction (ι' ∘ₗ (U : M →ₗ[ℝ] M')) ((U.symm : M' →ₗ[ℝ] M) ∘ₗ π') a = A) ↔
      IsSymmetry (m • g) J (covDerivJ J Λ) A ∧ IsStandard (m • g) J b d A := fun A => by
    obtain ⟨A', hA'⟩ : ∃ A' : Module.End ℝ M', A' = U.conj A := ⟨_, rfl⟩
    have cA : ∀ x, A' (U x) = U (A x) := fun x => by
      rw [hA', LinearEquiv.conj_apply_apply, U.symm_apply_apply]
    have s1 : (∃ a, ((U.symm : M' →ₗ[ℝ] M) ∘ₗ π') a = 0 ∧
        isotropyAction (ι' ∘ₗ (U : M →ₗ[ℝ] M')) ((U.symm : M' →ₗ[ℝ] M) ∘ₗ π') a = A) ↔
        ∃ a, π' a = 0 ∧ isotropyAction ι' π' a = A' := by
      refine exists_congr fun a => and_congr (LinearEquiv.map_eq_zero_iff U.symm) ⟨fun h => ?_,
        fun h => ?_⟩
      · refine LinearMap.ext fun x => ?_
        rw [← U.apply_symm_apply x, cA, ← h]
        exact (U.apply_symm_apply _).symm
      · refine LinearMap.ext fun x => U.injective ?_
        rw [← cA, ← h]
        exact U.apply_symm_apply _
    have s2 : IsSymmetry (m' • g') J' (covDerivJ J' Λ') A' ↔
        IsSymmetry (m • g) J (covDerivJ J Λ) A := by
      rw [hP]
      constructor
      · intro h
        refine ⟨fun x y => ?_, fun x => U.injective ?_, fun x y => U.injective ?_⟩
        · rw [← hUg, ← hUg, ← cA, ← cA, h.skew]
        · rw [← cA, hUJ, hUJ, h.complex, cA]
        · rw [← cA, map_add, D, D, D, U.apply_symm_apply, U.apply_symm_apply, U.apply_symm_apply,
            h.derivation, cA, cA]
      · intro h
        refine ⟨fun x y => ?_, fun x => ?_, fun x y => ?_⟩
        · rw [← U.apply_symm_apply x, ← U.apply_symm_apply y, cA, cA, hUg, hUg, h.skew]
        · rw [← U.apply_symm_apply x, ← hUJ, cA, h.complex, hUJ, cA]
        · rw [← U.apply_symm_apply x, ← U.apply_symm_apply y, cA, cA]
          have e := congrArg U (h.derivation (U.symm x) (U.symm y))
          rw [map_add, ← cA, D, D, D] at e
          simpa only [U.apply_symm_apply] using e
    have s3 : IsStandard (m' • g') J' b' d A' ↔ IsStandard (m • g) J b d A := by
      have k1 : ∀ i j, (m' • g') (A' (b' (Sum.inl i))) (b' (Sum.inl j)) =
          (m • g) (A (b (Sum.inl i))) (b (Sum.inl j)) := fun i j => by
        rw [← hU, ← hU, cA, hUg]
      have k2 : ∀ i j, (m' • g') (A' (b' (Sum.inl i))) (J' (b' (Sum.inl j))) =
          (m • g) (A (b (Sum.inl i))) (J (b (Sum.inl j))) := fun i j => by
        rw [← hU, ← hU, cA, ← hUJ, hUg]
      simp only [IsStandard, k1, k2]
    rw [s1, hH', s2, s3]
  obtain ⟨φ, hφ⟩ := T.exists_lieEquiv T'' hP hb hdim hH H''
  refine ⟨φ, U, m / m', by positivity, fun a => ?_, hUJ, fun x y => ?_⟩
  · rw [← hφ]; exact (U.apply_symm_apply _).symm
  · have e := hUg x y
    simp only [LinearMap.smul_apply, smul_eq_mul] at e
    rw [div_mul_eq_mul_div, ← e, mul_div_cancel_left₀ _ hm'.ne']

end transport

end compare

end MathlibExt.ThreeSymmetric
