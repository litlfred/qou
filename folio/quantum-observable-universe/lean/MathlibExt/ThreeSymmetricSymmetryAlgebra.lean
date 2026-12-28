import MathlibExt.ThreeSymmetricRotationForm
import MathlibExt.ThreeSymmetricSu3List
import MathlibExt.ThreeSymmetricCompactSeven

/-!
# The algebra of infinitesimal symmetries of a nearly Kähler space in dimension 6

The infinitesimal symmetries of the metric `g`, the complex structure `J` and the tensor
`P x y = (∇_x J) y` form a Lie algebra (`symmetryAlgebra`). In an adapted basis the coordinates
`g (e j) v + i g (J e j) v` identify the space with `ℂ³`, and the symmetries go to `𝔰𝔲(3)`
(`IsAdapted.exists_su3_hom`): the trace is zero because a symmetry preserves `P`. So the list of the
subalgebras of `𝔰𝔲(3)` holds for the subalgebras of the symmetry algebra
(`IsAdapted.subalgebra_symmetry`).

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

section ring

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- The Lie algebra of the infinitesimal symmetries of `g`, `J` and `P`. -/
def symmetryAlgebra (g : LinearMap.BilinForm R M) (J : Module.End R M) (P : M →ₗ[R] M →ₗ[R] M) :
    LieSubalgebra R (Module.End R M) where
  carrier := {A | IsSymmetry g J P A}
  add_mem' {A B} hA hB := ⟨fun x y => by
      rw [LinearMap.add_apply, map_add, LinearMap.add_apply, hA.skew, hB.skew, LinearMap.add_apply,
        map_add, neg_add], fun x => by
      rw [LinearMap.add_apply, LinearMap.add_apply, map_add, hA.complex, hB.complex], fun x y => by
      simp only [LinearMap.add_apply, map_add, hA.derivation, hB.derivation]; abel⟩
  zero_mem' := ⟨fun x y => by simp, fun x => by simp, fun x y => by simp⟩
  smul_mem' c A hA := ⟨fun x y => by
      rw [LinearMap.smul_apply, map_smul, LinearMap.smul_apply, hA.skew, LinearMap.smul_apply,
        map_smul, smul_neg], fun x => by
      rw [LinearMap.smul_apply, LinearMap.smul_apply, map_smul, hA.complex], fun x y => by
      simp only [LinearMap.smul_apply, map_smul, hA.derivation, smul_add]⟩
  lie_mem' {A B} hA hB := by
    have e : ∀ v, ⁅A, B⁆ v = A (B v) - B (A v) := fun v => rfl
    refine ⟨fun x y => ?_, fun x => ?_, fun x y => ?_⟩
    · rw [e, e, map_sub, map_sub, LinearMap.sub_apply, hA.skew, hB.skew, hB.skew, hA.skew]; ring
    · rw [e, e, map_sub, hB.complex, hA.complex, hA.complex, hB.complex]
    · simp only [e, hA.derivation, hB.derivation, map_add, map_sub, LinearMap.sub_apply]; abel

theorem mem_symmetryAlgebra {g : LinearMap.BilinForm R M} {J : Module.End R M}
    {P : M →ₗ[R] M →ₗ[R] M} {A : Module.End R M} : A ∈ symmetryAlgebra g J P ↔ IsSymmetry g J P A :=
  Iff.rfl

variable {g : LinearMap.BilinForm R M} {J : Module.End R M} {P : M →ₗ[R] M →ₗ[R] M} {μ : R}
  {b : Basis (Fin 3 ⊕ Fin 3) R M}

/-- **The complex trace of a symmetry is zero**, because it preserves `P`. -/
theorem IsAdapted.trace_symmetry (h : IsAdapted g J P μ b) (hμ : ∀ r : R, r * μ = 0 → r = 0)
    (hsymm : ∀ x y, g x y = g y x) (hP : ∀ x y, P x y = -P y x)
    (hPJ : ∀ x y, P x (J y) = -J (P x y)) (hPg : ∀ x y z, g (P x y) z = -g (P x z) y)
    {A : Module.End R M} (hA : IsSymmetry g J P A) :
    ∑ i, g (J (b (Sum.inl i))) (A (b (Sum.inl i))) = 0 := by
  refine hμ _ ?_
  have k := congrArg (g (J (b (Sum.inl 2)))) (hA.derivation (b (Sum.inl 0)) (b (Sum.inl 1)))
  have e1 : ∀ x, g (J (b (Sum.inl 2))) (P x (b (Sum.inl 1))) =
      -(μ * g (J (b (Sum.inl 0))) x) := fun x => by
    rw [hP, map_neg, hsymm, hPg, neg_neg, hPJ, h.p12, map_neg, LinearMap.neg_apply, map_smul,
      map_smul, LinearMap.smul_apply, smul_eq_mul]
  have e2 : ∀ x, g (J (b (Sum.inl 2))) (P (b (Sum.inl 0)) x) =
      -(μ * g (J (b (Sum.inl 1))) x) := fun x => by
    rw [hsymm, hPg, hPJ, hP, h.p20]
    simp only [map_neg, map_smul, LinearMap.smul_apply, smul_eq_mul, neg_neg]
  rw [h.p01, map_smul, map_smul, map_add, e1, e2, smul_eq_mul] at k
  rw [Fin.sum_univ_three]
  linear_combination k

end ring

section transfer

variable {R L L' : Type*} [CommRing R] [LieRing L] [LieAlgebra R L] [LieRing L'] [LieAlgebra R L']

/-- The properties of the subalgebras of `𝔰𝔲(3)` in `subalgebra_su3`, for a Lie algebra `L` with a
form `B`. -/
def IsSu3List (B : LinearMap.BilinForm R L) : Prop :=
  (∀ x y, B x y = B y x) ∧
    (∀ x y z : L, B ⁅x, y⁆ z = -B y ⁅x, z⁆) ∧ (∀ x, B x x = 0 → x = 0) ∧
    ∀ H : LieSubalgebra R L, finrank R H < 8 →
      finrank R H ≤ 4 ∧
      (finrank R H ≤ 2 → ∀ x ∈ H, ∀ y ∈ H, ⁅x, y⁆ = 0) ∧
      (finrank R H = 3 → ∀ x ∈ H, ∀ y ∈ H, ⁅x, y⁆ = 0 → ¬ LinearIndependent R ![x, y]) ∧
      (finrank R H = 4 → ∃ c ∈ H, c ≠ 0 ∧ (∀ x ∈ H, ⁅c, x⁆ = 0) ∧
        ∀ x ∈ H, ∀ y ∈ H, B c x = 0 → B c y = 0 → ⁅x, y⁆ = 0 →
          ¬ LinearIndependent R ![x, y])

/-- The list holds for a Lie algebra with an injective homomorphism to one for which it holds. -/
theorem IsSu3List.comap {B : LinearMap.BilinForm R L'} (hB : IsSu3List B) (Φ : L →ₗ⁅R⁆ L')
    (hΦ : Function.Injective Φ) : IsSu3List (B.compl₁₂ (Φ : L →ₗ[R] L') (Φ : L →ₗ[R] L')) := by
  obtain ⟨hB, hinv, han, hH⟩ := hB
  refine ⟨fun x y => hB _ _, fun x y z => ?_, fun x hx => ?_, fun H => ?_⟩
  · change B (Φ ⁅x, y⁆) (Φ z) = -B (Φ y) (Φ ⁅x, z⁆)
    rw [LieHom.map_lie, LieHom.map_lie, hinv]
  · exact hΦ ((han _ hx).trans (map_zero Φ).symm)
  · have hr : finrank R (H.map Φ) = finrank R H :=
      (LinearEquiv.finrank_eq (Submodule.equivMapOfInjective (Φ : L →ₗ[R] L') hΦ
        H.toSubmodule)).symm
    have hm : ∀ x ∈ H, Φ x ∈ H.map Φ := fun x hx => ⟨x, hx, rfl⟩
    have hl : ∀ x y, ⁅x, y⁆ = 0 ↔ ⁅Φ x, Φ y⁆ = 0 := fun x y => by
      rw [← LieHom.map_lie]
      exact ⟨fun h => by rw [h, map_zero], fun h => hΦ (h.trans (map_zero Φ).symm)⟩
    have hd : ∀ x y, LinearIndependent R ![x, y] → LinearIndependent R ![Φ x, Φ y] :=
        fun x y k => by
      have := k.map' (Φ : L →ₗ[R] L') (LinearMap.ker_eq_bot.2 hΦ)
      convert this using 1
      funext i; fin_cases i <;> rfl
    have := hH (H.map Φ)
    rw [hr] at this
    intro hlt
    obtain ⟨a1, a2, a3, a4⟩ := this hlt
    refine ⟨a1, fun e x hx y hy => (hl x y).2 (a2 e _ (hm x hx) _ (hm y hy)),
      fun e x hx y hy h0 k => a3 e _ (hm x hx) _ (hm y hy) ((hl x y).1 h0) (hd x y k), fun e => ?_⟩
    obtain ⟨_, ⟨c, hc, rfl⟩, c0, c1, c2⟩ := a4 e
    exact ⟨c, hc, fun h => c0 (by rw [h]; exact map_zero Φ),
      fun x hx => (hl c x).2 (c1 _ (hm x hx)), fun x hx y hy bx by' h0 k =>
      c2 _ (hm x hx) _ (hm y hy) bx by' ((hl x y).1 h0) (hd x y k)⟩

end transfer

section real

open Commutant

variable {V : Type*} [AddCommGroup V] [Module ℝ V]
  {g : LinearMap.BilinForm ℝ V} {J : Module.End ℝ V} {P : V →ₗ[ℝ] V →ₗ[ℝ] V}
  {μ : ℝ} {b : Basis (Fin 3 ⊕ Fin 3) ℝ V} (h : IsAdapted g J P μ b)
  (hμ : μ ≠ 0) (hsymm : ∀ x y, g x y = g y x) (hJ : ∀ x, J (J x) = -x)
  (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hP : ∀ x y, P x y = -P y x)
  (hPJ : ∀ x y, P x (J y) = -J (P x y)) (hPg : ∀ x y z, g (P x y) z = -g (P x z) y)
include h hμ hsymm hJ hgJ hP hPJ hPg

/-- **The symmetries are elements of `𝔰𝔲(3)`** in the coordinates of an adapted basis. -/
theorem IsAdapted.exists_su3_hom : ∃ Φ : symmetryAlgebra g J P →ₗ⁅ℝ⁆ su3 ℝ ℂ Complex.conj_ofReal,
    Function.Injective Φ := by
  let z : V →ₗ[ℝ] (Fin 3 → ℂ) := LinearMap.pi fun j =>
    Complex.ofRealCLM.toLinearMap ∘ₗ g (b (Sum.inl j)) +
      Complex.I • (Complex.ofRealCLM.toLinearMap ∘ₗ g (J (b (Sum.inl j))))
  let w : (Fin 3 → ℂ) →ₗ[ℝ] V := ∑ j,
    ((Complex.reLm ∘ₗ LinearMap.proj j).smulRight (b (Sum.inl j)) +
      (Complex.imLm ∘ₗ LinearMap.proj j).smulRight (J (b (Sum.inl j))))
  have hz : ∀ v j, z v j = g (b (Sum.inl j)) v + Complex.I * g (J (b (Sum.inl j))) v :=
    fun v j => rfl
  have hw : ∀ c, w c = ∑ j, ((c j).re • b (Sum.inl j) + (c j).im • J (b (Sum.inl j))) :=
    fun c => by simp [w, LinearMap.sum_apply]
  have JJ : ∀ x y, g (J x) (J y) = g x y := fun x y => by rw [hgJ, hJ, map_neg, neg_neg]
  have wz : ∀ v, w (z v) = v := fun v => by
    conv_rhs => rw [← h.sum_eq v]
    rw [hw, Fintype.sum_sum_type, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [hz, h.inr]
    simp
  have ee : ∀ i j, g (b (Sum.inl i)) (b (Sum.inl j)) = if i = j then 1 else 0 := fun i j => by
    rw [h.orthonormal]; simp
  have eJ : ∀ i j, g (J (b (Sum.inl i))) (b (Sum.inl j)) = 0 := fun i j => by
    rw [← h.inr, h.orthonormal]; simp
  have zJ : ∀ v, z (J v) = Complex.I • z v := fun v => funext fun j => by
    rw [Pi.smul_apply, hz, hz, JJ, show g (b (Sum.inl j)) (J v) = -g (J (b (Sum.inl j))) v by
      rw [hgJ, neg_neg], smul_eq_mul, mul_add, ← mul_assoc, Complex.I_mul_I]
    push_cast; ring
  have ze : ∀ i, z (b (Sum.inl i)) = Pi.single i 1 := fun i => funext fun j => by
    rw [hz, ee, eJ, Pi.single_apply]
    by_cases hij : i = j
    · simp [hij]
    · simp [Ne.symm hij]
  have zw : ∀ c, z (w c) = c := fun c => by
    rw [hw, map_sum]
    simp only [map_add, map_smul, zJ, ze]
    funext j
    rw [Finset.sum_apply, Finset.sum_eq_single j]
    · simp only [Pi.add_apply, Pi.smul_apply, Pi.single_eq_same, Complex.real_smul, smul_eq_mul,
        mul_one]
      exact Complex.re_add_im (c j)
    · intro i _ hi; simp [hi.symm]
    · exact fun hj => (hj (Finset.mem_univ _)).elim
  have wI : ∀ (a : ℂ) c, w (a • c) = a.re • w c + a.im • J (w c) := fun a c => by
    have e : z (a.re • w c + a.im • J (w c)) = a • c := by
      rw [map_add, map_smul, map_smul, zJ, zw]
      funext j
      simp only [Pi.add_apply, Pi.smul_apply, Complex.real_smul, smul_eq_mul]
      conv_rhs => rw [← Complex.re_add_im a]
      ring
    rw [← e, wz]
  -- the conjugation by the coordinates
  let Ψ : symmetryAlgebra g J P → Module.End ℂ (Fin 3 → ℂ) := fun A =>
    { toFun := fun c => z (A.1 (w c))
      map_add' := fun c d => by rw [map_add, map_add, map_add]
      map_smul' := fun a c => by
        rw [wI, map_add, map_smul, map_smul, A.2.complex, map_add, map_smul, map_smul, zJ,
          RingHom.id_apply]
        funext j
        simp only [Pi.add_apply, Pi.smul_apply, Complex.real_smul, smul_eq_mul]
        conv_rhs => rw [← Complex.re_add_im a]
        ring }
  have hΨ : ∀ A c, Ψ A c = z (A.1 (w c)) := fun A c => rfl
  have we : ∀ i, w (Pi.single i 1) = b (Sum.inl i) := fun i => by rw [← ze, wz]
  have ent : ∀ A i j, entry i j (Ψ A) = g (b (Sum.inl i)) (A.1 (b (Sum.inl j))) +
      Complex.I * g (J (b (Sum.inl i))) (A.1 (b (Sum.inl j))) := fun A i j => by
    change Ψ A (Pi.single j 1) i = _
    rw [hΨ, we, hz]
  have mem : ∀ A, Ψ A ∈ su3 ℝ ℂ Complex.conj_ofReal := fun A => by
    refine mem_su3.2 ⟨fun i j => ?_, ?_⟩
    · have e1 : g (b (Sum.inl j)) (A.1 (b (Sum.inl i))) =
          -g (b (Sum.inl i)) (A.1 (b (Sum.inl j))) := by
        rw [hsymm, A.2.skew]
      have e2 : g (J (b (Sum.inl j))) (A.1 (b (Sum.inl i))) =
          g (J (b (Sum.inl i))) (A.1 (b (Sum.inl j))) := by
        rw [hsymm, A.2.skew, A.2.complex, hgJ]
      rw [ent, ent, e1, e2]
      simp only [star_add, star_mul', Complex.star_def, Complex.conj_ofReal, Complex.conj_I]
      push_cast; ring
    · have t := h.trace_symmetry (fun r hr => (mul_eq_zero.1 hr).resolve_right hμ) hsymm hP hPJ hPg
        A.2
      have t0 : ∀ i, g (b (Sum.inl i)) (A.1 (b (Sum.inl i))) = 0 := fun i => by
        have e1 := A.2.skew (b (Sum.inl i)) (b (Sum.inl i))
        rw [hsymm] at e1; linarith
      rw [tr_apply]
      simp only [ent, t0, Complex.ofReal_zero, zero_add]
      rw [← Finset.mul_sum, ← Complex.ofReal_sum, t, Complex.ofReal_zero, mul_zero]
  refine ⟨{ toFun := fun A => ⟨Ψ A, mem A⟩
            map_add' := fun A B => Subtype.ext (LinearMap.ext fun c => ?_)
            map_smul' := fun r A => Subtype.ext (LinearMap.ext fun c => ?_)
            map_lie' := fun {A B} => Subtype.ext (LinearMap.ext fun c => ?_) }, fun A B hAB => ?_⟩
  · change z ((A.1 + B.1) (w c)) = z (A.1 (w c)) + z (B.1 (w c))
    rw [LinearMap.add_apply, map_add]
  · change z ((r • A.1) (w c)) = r • z (A.1 (w c))
    rw [LinearMap.smul_apply, map_smul]
  · change z (A.1 (B.1 (w c)) - B.1 (A.1 (w c))) =
      z (A.1 (w (z (B.1 (w c))))) - z (B.1 (w (z (A.1 (w c)))))
    rw [wz, wz, map_sub]
  · refine Subtype.ext (LinearMap.ext fun v => ?_)
    have e := LinearMap.congr_fun (congrArg Subtype.val hAB) (z v)
    change z (A.1 (w (z v))) = z (B.1 (w (z v))) at e
    rw [wz] at e
    rw [← wz (A.1 v), e, wz]

/-- **The list of the possible isotropy algebras.** The subalgebras of the symmetry algebra have
dimension 8 or at most 4, with the properties of `subalgebra_su3`. -/
theorem IsAdapted.subalgebra_symmetry : finrank ℝ (symmetryAlgebra g J P) ≤ 8 ∧
    ∃ B : LinearMap.BilinForm ℝ (symmetryAlgebra g J P), IsSu3List B := by
  obtain ⟨Φ, hΦ⟩ := h.exists_su3_hom hμ hsymm hJ hgJ hP hPJ hPg
  have hinj : Function.Injective (algebraMap ℝ ℂ) := Complex.ofReal_injective
  have hfix : ∀ s : ℂ, star s = s → ∃ r : ℝ, algebraMap ℝ ℂ r = s := fun s hs =>
    ⟨s.re, Complex.conj_eq_iff_re.1 hs⟩
  have hstar : ∃ s : ℂ, star s ≠ s := ⟨Complex.I, fun h => by
    have := congrArg Complex.im h
    simp at this
    norm_num at this⟩
  have hpos : ∀ a : Fin 3 → Fin 3 → ℂ, ∑ i, ∑ k, star (a i k) * a i k = 0 → a = 0 := fun a ha => by
    have e : ∀ c : ℂ, star c * c = (Complex.normSq c : ℂ) := fun c =>
      Complex.normSq_eq_conj_mul_self.symm
    simp only [e, ← Complex.ofReal_sum, Complex.ofReal_eq_zero] at ha
    rw [Finset.sum_eq_zero_iff_of_nonneg fun i _ => Finset.sum_nonneg fun k _ =>
      Complex.normSq_nonneg _] at ha
    funext i k
    have := (Finset.sum_eq_zero_iff_of_nonneg fun k _ => Complex.normSq_nonneg _).1
      (ha i (Finset.mem_univ _)) k (Finset.mem_univ _)
    exact Complex.normSq_eq_zero.1 this
  obtain ⟨B, hB⟩ := subalgebra_su3 (R := ℝ) (K := ℂ) Complex.conj_ofReal hinj hfix
    hstar two_ne_zero three_ne_zero hpos
  have h8 := finrank_su3 (R := ℝ) (K := ℂ) (hR := Complex.conj_ofReal) hinj hfix hstar two_ne_zero
  have fin : Module.Finite ℝ (su3 ℝ ℂ Complex.conj_ofReal) := finite_of_finrank_pos (by omega)
  exact ⟨h8 ▸ LinearMap.finrank_le_finrank_of_injective (f := (Φ : _ →ₗ[ℝ] _)) hΦ, _,
    IsSu3List.comap hB Φ hΦ⟩

end real

end MathlibExt.ThreeSymmetric
