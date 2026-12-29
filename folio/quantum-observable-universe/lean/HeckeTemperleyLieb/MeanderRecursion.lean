import HeckeTemperleyLieb.MeanderGram
import HeckeTemperleyLieb.BlockDeterminant

/-!
# The recursion for the Gram determinants of the noncrossing diagrams
-/

set_option autoImplicit false

universe u

namespace QOU.HeckeTemperleyLieb.Meander

open QOU.LinkCarrier QOU.HeckeTemperleyLieb.KaroubiTLDecomp

open CategoryTheory RTL QOU.HeckeTemperleyLieb.TLRect
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open MathlibExt.QuantumSL2 (Arc)

variable {K : Type u} [CommRing K] {δ : K} (hg : ∀ k, IsUnit (qint δ (k + 1)))

theorem sc_add (k : ℕ) (f g : obj δ k ⟶ obj δ k) : sc hg k (f + g) = sc hg k f + sc hg k g :=
  sc_eq hg (by rw [Preadditive.add_comp, Preadditive.comp_add, sc_spec, sc_spec, add_smul])

theorem sc_smul (k : ℕ) (c : K) (f : obj δ k ⟶ obj δ k) : sc hg k (c • f) = c * sc hg k f :=
  sc_eq hg (by rw [Linear.smul_comp, Linear.comp_smul, sc_spec, mul_smul])

theorem sc_sum (k : ℕ) {ι : Type*} (s : Finset ι) (f : ι → (obj δ k ⟶ obj δ k)) :
    sc hg k (∑ i ∈ s, f i) = ∑ i ∈ s, sc hg k (f i) :=
  map_sum (AddMonoidHom.mk' (sc hg k) (sc_add hg k)) f s

theorem sc_congr {k : ℕ} {f g : obj δ k ⟶ obj δ k} (h : p δ k ≫ f ≫ p δ k = p δ k ≫ g ≫ p δ k) : sc hg k f = sc hg k g :=
  sc_eq hg (h.trans (sc_spec hg k g))

/-- The scalar product of two diagrams with `k` passing strands. -/
noncomputable def gram {m k : ℕ} (D E : Arc m k) : K := sc hg k (dg (arcD D) ≫ dg (arcC E))

/-- The diagram read upwards. -/
noncomputable abbrev hD (δ : K) {m k : ℕ} (D : Arc m k) : obj δ k ⟶ obj δ m := dg (arcD D)

/-- The diagram read downwards. -/
noncomputable abbrev hC (δ : K) {m k : ℕ} (D : Arc m k) : obj δ m ⟶ obj δ k := dg (arcC D)

theorem hD_keep {m k : ℕ} (D : Arc m k) : hD δ (.keep D) = addMap δ (hD δ D) := by rw [addMap_dg, addD_arcD]

theorem hC_keep {m k : ℕ} (D : Arc m k) : hC δ (.keep D) = addMap δ (hC δ D) := by rw [addMap_dg, addD_arcC]

theorem hD_close {m k : ℕ} (D : Arc m (k + 1)) : hD δ (.close D) = cupH k ≫ addMap δ (hD δ D) := by
  rw [addMap_dg, dg_comp (cup_arcD D), pow_zero, one_smul]

theorem hC_close {m k : ℕ} (D : Arc m (k + 1)) : hC δ (.close D) = addMap δ (hC δ D) ≫ capH k := by
  rw [addMap_dg, dg_comp (arcC_cap D), pow_zero, one_smul]

include hg in
/-- **The diagrams of `Arc m k` span, below the projector.** -/
theorem p_span {m k : ℕ} (f : obj δ k ⟶ obj δ m) : ∃ x : Arc m k → K, p δ k ≫ f = ∑ E, x E • (p δ k ≫ hD δ E) := by
  refine ⟨fun E => f (arcD E), ?_⟩
  have h0 : ∀ d : TLDiagram k m, d ∉ Finset.univ.map ⟨arcD, arcD_injective⟩ → f d • (p δ k ≫ dg d) = 0 := fun d hd => by
    have : ∃ q < k, partner d.w q < q := by
      by_contra hc
      push_neg at hc
      refine hd (Finset.mem_map.2 ?_)
      obtain ⟨D, hD⟩ := exists_arcD d fun q hq => by
        rw [getD_eq_partner d (by omega), decide_eq_true_eq]
        exact lt_of_le_of_ne (hc q hq) (pinv d (by omega)).2.1.symm
      exact ⟨D, Finset.mem_univ _, hD⟩
    obtain ⟨q, hq, hq'⟩ := this
    obtain ⟨hpp, -, -⟩ := pinv d (p := q) (by omega)
    obtain ⟨P, h1, h2, h3⟩ := exists_adj (isInvol_partner d) (nonCross_partner d) _ (partner d.w q) (by omega)
      (by rw [hpp]; exact hq') rfl
    rw [hpp] at h2
    obtain ⟨n, rfl⟩ : ∃ n, k = n + 1 := ⟨k - 1, by omega⟩
    change f d • ((toEnd δ n (jw δ n)).asHom ≫ dg d) = 0
    rw [KaroubiTLSemisimple.jw_comp_cap δ (by omega) (hgB hg n) d (by omega) h3, smul_zero]
  conv_lhs => rw [eq_sum_dg δ f, Preadditive.comp_sum]
  simp only [Linear.comp_smul]
  rw [← Finset.sum_subset (Finset.subset_univ (Finset.univ.map ⟨arcD, arcD_injective⟩)) fun d _ hd => h0 d hd, Finset.sum_map]
  rfl

theorem addMap_addMap {a b c : ℕ} (f : obj δ a ⟶ obj δ b) (g : obj δ b ⟶ obj δ c) {Z : TLCat K δ} (h : obj δ (c + 1) ⟶ Z) :
    addMap δ f ≫ addMap δ g ≫ h = addMap δ (f ≫ g) ≫ h := by rw [addMap_comp, Category.assoc]

include hg in
theorem addMap_p {a j : ℕ} (f : obj δ a ⟶ obj δ j) : addMap δ f ≫ p δ (j + 1) = addMap δ (f ≫ p δ j) ≫ p δ (j + 1) := by
  rw [← addMap_addMap, (absorb hg j).2]

include hg in
theorem p_addMap {a j : ℕ} (f : obj δ j ⟶ obj δ a) : p δ (j + 1) ≫ addMap δ f = p δ (j + 1) ≫ addMap δ (p δ j ≫ f) := by
  rw [addMap_comp, ← Category.assoc, (absorb hg j).1]

theorem gram_keep {m j : ℕ} (D E : Arc m j) : gram hg (.keep D) (.keep E) = gram hg D E := by
  refine sc_eq hg ?_
  change p δ (j + 1) ≫ (hD δ (.keep D) ≫ hC δ (.keep E)) ≫ p δ (j + 1) = _
  rw [hD_keep, hC_keep, ← addMap_comp, addMap_p hg, ← Category.assoc, p_addMap hg, sc_spec, map_smul, Linear.comp_smul,
    (absorb hg j).1, Linear.smul_comp, p_idem hg]
  rfl

/-- The row of `close D`, made orthogonal to the rows of the diagrams whose last strand passes. -/
noncomputable def vv {m j : ℕ} (D : Arc m (j + 2)) : obj δ (j + 1) ⟶ obj δ (m + 1) :=
  cupH (j + 1) ≫ addMap δ (p δ (j + 2) ≫ hD δ D)

include hg in
theorem vv_eq {m j : ℕ} (D : Arc m (j + 2)) : ∃ x : Arc m j → K,
    p δ (j + 1) ≫ hD δ (.close D) = p δ (j + 1) ≫ (vv D + ∑ F, x F • hD δ (.keep F)) := by
  obtain ⟨x, hx⟩ := p_span hg ((rat δ j • (cupH j ≫ addMap δ (p δ (j + 1)))) ≫ hD δ D)
  refine ⟨x, ?_⟩
  have h := congrArg (· ≫ addMap δ (hD δ D)) (cup_split hg j)
  have ha := absorb hg j
  have hs : p δ (j + 1) ≫ addMap δ (rat δ j • (cupH j ≫ addMap δ (p δ (j + 1)))) ≫ addMap δ (hD δ D) =
      p δ (j + 1) ≫ ∑ F, x F • hD δ (.keep F) := by
    rw [← addMap_comp, p_addMap hg, hx, map_sum, Preadditive.comp_sum, Preadditive.comp_sum]
    refine Finset.sum_congr rfl fun F _ => ?_
    rw [map_smul, Linear.comp_smul, Linear.comp_smul, addMap_comp, hD_keep, ← Category.assoc, ha.1]
  simp only [Preadditive.sub_comp, Category.assoc, hs] at h
  rw [Preadditive.comp_add, vv, addMap_comp, h, hD_close, sub_add_cancel]

theorem sc_vv_keep {m j : ℕ} (D : Arc m (j + 2)) (E : Arc m j) : sc hg (j + 1) (vv D ≫ hC δ (.keep E)) = 0 := by
  refine sc_eq hg ?_
  have h : addMap δ (p δ (j + 2) ≫ hD δ D) ≫ addMap δ (hC δ E) ≫ p δ (j + 1) = 0 := by
    rw [addMap_addMap, addMap_p hg, Category.assoc, Category.assoc, ← Category.assoc (hD δ D), p_off hg (by omega), map_zero,
      Limits.zero_comp]
  rw [vv, hC_keep, Category.assoc, Category.assoc, h, Limits.comp_zero, Limits.comp_zero, zero_smul]

theorem sc_vv_close {m j : ℕ} (D E : Arc m (j + 2)) : sc hg (j + 1) (vv D ≫ hC δ (.close E)) =
    qint δ (j + 3) * Ring.inverse (qint δ (j + 2)) * gram hg D E := by
  refine sc_eq hg ?_
  have h1 : capH (j + 1) ≫ p δ (j + 1) = addMap δ (p δ (j + 2)) ≫ capH (j + 1) ≫ p δ (j + 1) +
      addMap δ (rat δ j • (addMap δ (p δ (j + 1)) ≫ capH j)) ≫ p δ (j + 1) := by rw [cap_split hg, sub_add_cancel]
  have h2 : addMap δ (p δ (j + 2) ≫ hD δ D ≫ hC δ E) ≫ addMap δ (rat δ j • (addMap δ (p δ (j + 1)) ≫ capH j)) ≫ p δ (j + 1) = 0 := by
    rw [addMap_addMap, addMap_p hg, Category.assoc, Category.assoc, ← Category.assoc (hD δ D ≫ hC δ E), p_off hg (by omega), map_zero,
      Limits.zero_comp]
  have h3 : addMap δ (p δ (j + 2) ≫ hD δ D ≫ hC δ E) ≫ addMap δ (p δ (j + 2)) = gram hg D E • addMap δ (p δ (j + 2)) := by
    rw [← addMap_comp, Category.assoc, sc_spec, map_smul]; rfl
  have h4 : (vv D ≫ hC δ (.close E)) ≫ p δ (j + 1) =
      cupH (j + 1) ≫ addMap δ (p δ (j + 2) ≫ hD δ D ≫ hC δ E) ≫ capH (j + 1) ≫ p δ (j + 1) := by
    rw [vv, hC_close, Category.assoc, Category.assoc, Category.assoc, addMap_addMap, Category.assoc]
  rw [h4, h1, Preadditive.comp_add, h2, add_zero, ← Category.assoc (addMap δ _) (addMap δ (p δ (j + 2))), h3,
    Linear.smul_comp, Linear.comp_smul, Linear.comp_smul, partial_trace hg, smul_smul, mul_comm]

/-- The endomorphism of the functions on a finite set with the kernel `x`. -/
def rowOp {ι κ : Type*} [Fintype κ] (x : ι → κ → K) : (κ → K) →ₗ[K] (ι → K) :=
  LinearMap.pi fun i => ∑ j, x i j • LinearMap.proj j

theorem rowOp_apply {ι κ : Type*} [Fintype κ] (x : ι → κ → K) (v : κ → K) (i : ι) : rowOp x v i = ∑ j, x i j * v j := by
  simp [rowOp, LinearMap.sum_apply]

/-- The determinant does not depend on the names of the points. -/
theorem det_rowOp_equiv {ι κ : Type*} [Fintype ι] [Fintype κ] (e : κ ≃ ι) (x : ι → ι → K) :
    LinearMap.det (rowOp fun a b => x (e a) (e b)) = LinearMap.det (rowOp x) := by
  rw [← LinearMap.det_conj (rowOp x) (LinearEquiv.funCongrLeft K K e)]
  congr 1
  refine LinearMap.ext fun v => funext fun a => ?_
  change _ = rowOp x (fun b => v (e.symm b)) (e a)
  rw [rowOp_apply, rowOp_apply, ← e.sum_comp]
  simp only [Equiv.symm_apply_apply]

/-- The endomorphism with the kernel `gram`. -/
noncomputable def gramOp (m k : ℕ) : (Arc m k → K) →ₗ[K] (Arc m k → K) := rowOp (gram hg)

/-- **The recursion with passing strands.** -/
theorem gram_det_succ (m j : ℕ) : LinearMap.det (gramOp hg (m + 1) (j + 1)) = LinearMap.det (gramOp hg m j) *
      ((qint δ (j + 3) * Ring.inverse (qint δ (j + 2))) ^ Fintype.card (Arc m (j + 2)) * LinearMap.det (gramOp hg m (j + 2))) := by
  rcases subsingleton_or_nontrivial K with hK | hK
  · exact Subsingleton.elim _ _
  choose x hx using fun D : Arc m (j + 2) => vv_eq hg D
  have hc : ∀ (D : Arc m (j + 2)) (E : Arc (m + 1) (j + 1)), gram hg (.close D) E =
      sc hg (j + 1) (vv D ≫ hC δ E) + ∑ F, x D F * gram hg (.keep F) E := fun D E => by
    have : gram hg (.close D) E = sc hg (j + 1) ((vv D + ∑ F, x D F • hD δ (.keep F)) ≫ hC δ E) := sc_congr hg (by
      rw [Category.assoc, ← Category.assoc, hx D]; simp only [Category.assoc])
    rw [this, Preadditive.add_comp, sc_add, Preadditive.sum_comp, sc_sum]
    congr 1
    refine Finset.sum_congr rfl fun F _ => ?_
    rw [Linear.smul_comp, sc_smul]; rfl
  let e : (Arc (m + 1) (j + 1) → K) ≃ₗ[K] (Arc m j → K) × (Arc m (j + 2) → K) :=
    (LinearEquiv.funCongrLeft K K (Arc.equivSucc m j).symm).trans (LinearEquiv.sumArrowLequivProdArrow _ _ K K)
  have hb : e.toLinearMap ∘ₗ gramOp hg (m + 1) (j + 1) ∘ₗ e.symm.toLinearMap =
      blk 1 0 (rowOp x) 1 * blk (gramOp hg m j) (rowOp fun D E => gram hg (.keep D) (.close E)) 0
        ((qint δ (j + 3) * Ring.inverse (qint δ (j + 2))) • gramOp hg m (j + 2)) := by
    refine LinearMap.ext fun w => ?_
    obtain ⟨v, rfl⟩ := e.surjective w
    have hs : ∀ f : Arc (m + 1) (j + 1) → K, ∑ E, f E = ∑ E, f (.keep E) + ∑ E, f (.close E) := fun f => by
      rw [← (Arc.equivSucc m j).symm.sum_comp, Fintype.sum_sum_type]; rfl
    have h1 : ∀ D, (e v).1 D = v (.keep D) := fun _ => rfl
    have h2 : ∀ D, (e v).2 D = v (.close D) := fun _ => rfl
    rw [Module.End.mul_apply, blk_apply, blk_apply]
    refine Prod.ext (funext fun D => ?_) (funext fun D => ?_)
    · change gramOp hg (m + 1) (j + 1) (e.symm (e v)) (.keep D) = _
      rw [LinearEquiv.symm_apply_apply, gramOp, rowOp_apply, hs]
      simp only [Module.End.one_apply, LinearMap.zero_apply, Pi.zero_apply, add_zero, Pi.add_apply, gramOp, rowOp_apply, gram_keep, h1, h2]
    · change gramOp hg (m + 1) (j + 1) (e.symm (e v)) (.close D) = _
      rw [LinearEquiv.symm_apply_apply, gramOp, rowOp_apply, hs]
      simp only [Module.End.one_apply, LinearMap.zero_apply, zero_add, Pi.add_apply, Pi.smul_apply, LinearMap.smul_apply, gramOp,
        rowOp_apply, h1, h2, hc, sc_vv_keep, sc_vv_close, gram_keep, add_mul, mul_add, Finset.sum_add_distrib, Finset.sum_mul,
        Finset.mul_sum, smul_eq_mul]
      rw [Finset.sum_comm, add_left_comm, add_comm, Finset.sum_comm (f := fun E F => x D F * gram hg (.keep F) (.close E) * v (.close E))]
      simp only [mul_assoc]
  rw [← LinearMap.det_conj _ e, hb, map_mul, det_blk_lower, det_blk_upper, LinearMap.det_smul, map_one, map_one, one_mul, one_mul,
    Module.finrank_pi]

/-- **The recursion without passing strands.** -/
theorem gram_det_zero (m : ℕ) : LinearMap.det (gramOp hg (m + 1) 0) =
    δ ^ Fintype.card (Arc m 1) * LinearMap.det (gramOp hg m 1) := by
  rcases subsingleton_or_nontrivial K with hK | hK
  · exact Subsingleton.elim _ _
  have hc : ∀ D E : Arc m 1, gram hg (.close D) (.close E) = δ * gram hg D E := fun D E => by
    have h1 : hD δ D ≫ hC δ E = gram hg D E • 𝟙 _ := by
      have := sc_spec hg 1 (hD δ D ≫ hC δ E)
      rwa [p_one, Category.comp_id, Category.id_comp] at this
    refine sc_eq hg ?_
    change p δ 0 ≫ (hD δ (.close D) ≫ hC δ (.close E)) ≫ p δ 0 = _
    have h2 : hD δ (.close D) ≫ hC δ (.close E) = (δ * gram hg D E) • 𝟙 (obj δ 0) := by
      rw [hD_close, hC_close, Category.assoc, addMap_addMap, h1, map_smul, addMap_id, Linear.smul_comp, Category.id_comp, Linear.comp_smul,
        cupH_capH, smul_smul, mul_comm]
    rw [h2, Linear.smul_comp, Linear.comp_smul, Category.id_comp, p_idem hg]
  rw [gramOp, ← det_rowOp_equiv (Arc.equivZero m).symm, show
    (rowOp fun a b => gram hg ((Arc.equivZero m).symm a) ((Arc.equivZero m).symm b)) =
    δ • gramOp hg m 1 from LinearMap.ext fun v => funext fun D => by
      rw [LinearMap.smul_apply, Pi.smul_apply, gramOp, rowOp_apply, rowOp_apply, smul_eq_mul, Finset.mul_sum]
      exact Finset.sum_congr rfl fun E _ => by rw [← mul_assoc, ← hc]; rfl, LinearMap.det_smul, Module.finrank_pi]

/-! ## The closed form -/

/-- `[a + 1] / [b + 1]`. -/
noncomputable def rr (δ : K) (a b : ℕ) : K := qint δ (a + 1) * Ring.inverse (qint δ (b + 1))

include hg in
theorem rr_mul (a b c : ℕ) : rr δ a b * rr δ b c = rr δ a c := by
  have h := Ring.inverse_mul_cancel _ (hg b)
  unfold rr
  linear_combination (qint δ (a + 1) * Ring.inverse (qint δ (c + 1))) * h

theorem card_eq_zero_of_lt {m k : ℕ} (h : m < k) : Fintype.card (Arc m k) = 0 :=
  Fintype.card_eq_zero_iff.2 (Arc.isEmpty_of_lt h)

/-- A product over the first `N` exponents may be shifted when the exponents end before `N`. -/
theorem prod_shift (t : ℕ → K) (e : ℕ → ℕ) (N : ℕ) (hN : e N = 0) :
    ∏ i ∈ Finset.range N, t i ^ e i = t 0 ^ e 0 * ∏ i ∈ Finset.range N, t (i + 1) ^ e (i + 1) := by
  have h1 := Finset.prod_range_succ (fun i => t i ^ e i) N
  have h2 := Finset.prod_range_succ' (fun i => t i ^ e i) N
  rw [hN, pow_zero, mul_one] at h1
  rw [← h1, h2, mul_comm]

/-- **The Gram determinant with `k` passing strands:** the product of `([k + i + 2] / [i + 1]) ^ #(Arc m (k + 2 i + 2))`. -/
theorem gram_det : ∀ (m N : ℕ), m ≤ N → ∀ k, LinearMap.det (gramOp hg m k) =
    ∏ i ∈ Finset.range N, rr δ (k + i + 1) i ^ Fintype.card (Arc m (k + 2 * i + 2))
  | 0, N, _, k => by
    rw [Finset.prod_eq_one fun i _ => by rw [card_eq_zero_of_lt (by omega), pow_zero]]
    match k with
    | 0 =>
      have h : gramOp hg 0 0 = 1 := LinearMap.ext fun v => funext fun D => by
        have hu : gram hg Arc.nil Arc.nil = 1 := sc_eq hg (by
          change p δ 0 ≫ (𝟙 (obj δ 0) ≫ 𝟙 (obj δ 0)) ≫ p δ 0 = _
          simp only [p, Category.comp_id, one_smul])
        rw [gramOp, rowOp_apply, Fintype.sum_unique, Subsingleton.elim D default]
        change gram hg Arc.nil Arc.nil * _ = _
        rw [hu, one_mul]; rfl
      rw [h, map_one]
    | k + 1 => exact LinearMap.det_eq_one_of_subsingleton _
  | m + 1, N, hN, 0 => by
    have hz : Fintype.card (Arc m (2 * N + 1)) = 0 := card_eq_zero_of_lt (by omega)
    have hs := prod_shift (fun i => rr δ (i + 1) i) (fun i => Fintype.card (Arc m (2 * i + 1))) N hz
    beta_reduce at hs
    have h0 : rr δ (0 + 1) 0 = δ := by simp [rr, qint]
    rw [gram_det_zero, gram_det m N (by omega) 1]
    simp only [Nat.zero_add]
    simp only [show ∀ i, Fintype.card (Arc (m + 1) (2 * i + 2)) = Fintype.card (Arc m (2 * i + 1)) + Fintype.card (Arc m (2 * (i + 1) + 1))
      from fun i => Arc.card_succ m (2 * i + 1), pow_add, Finset.prod_mul_distrib]
    rw [hs, h0, mul_assoc, ← Finset.prod_mul_distrib]
    congr 1
    refine Finset.prod_congr rfl fun i _ => ?_
    rw [← mul_pow, rr_mul hg, show 1 + 2 * i + 2 = 2 * (i + 1) + 1 by omega, show 1 + i + 1 = i + 1 + 1 by omega]
  | m + 1, N, hN, k + 1 => by
    have hz : Fintype.card (Arc m (k + 2 * N + 2)) = 0 := card_eq_zero_of_lt (by omega)
    have hs := prod_shift (fun i => rr δ (k + i + 2) (k + i + 1)) (fun i => Fintype.card (Arc m (k + 2 * i + 2))) N hz
    beta_reduce at hs
    rw [gram_det_succ, gram_det m N (by omega) k, gram_det m N (by omega) (k + 2)]
    simp only [show ∀ i, Fintype.card (Arc (m + 1) (k + 1 + 2 * i + 2)) = Fintype.card (Arc m (k + 2 * i + 2)) +
      Fintype.card (Arc m (k + 2 * (i + 1) + 2)) from fun i => by
        rw [show k + 1 + 2 * i + 2 = k + 2 * i + 2 + 1 by omega, Arc.card_succ]; rfl,
      pow_add, Finset.prod_mul_distrib]
    have e1 : ∏ i ∈ Finset.range N, rr δ (k + 1 + i + 1) i ^ Fintype.card (Arc m (k + 2 * i + 2)) =
        (∏ i ∈ Finset.range N, rr δ (k + i + 1) i ^ Fintype.card (Arc m (k + 2 * i + 2))) *
          ∏ i ∈ Finset.range N, rr δ (k + i + 2) (k + i + 1) ^ Fintype.card (Arc m (k + 2 * i + 2)) := by
      rw [← Finset.prod_mul_distrib]
      refine Finset.prod_congr rfl fun i _ => ?_
      rw [← mul_pow, mul_comm (rr δ (k + i + 1) i), rr_mul hg, show k + 1 + i + 1 = k + i + 2 by omega]
    have e2 : ∏ i ∈ Finset.range N, rr δ (k + 2 + i + 1) i ^ Fintype.card (Arc m (k + 2 + 2 * i + 2)) =
        (∏ i ∈ Finset.range N, rr δ (k + (i + 1) + 2) (k + (i + 1) + 1) ^ Fintype.card (Arc m (k + 2 * (i + 1) + 2))) *
          ∏ i ∈ Finset.range N, rr δ (k + 1 + i + 1) i ^ Fintype.card (Arc m (k + 2 * (i + 1) + 2)) := by
      rw [← Finset.prod_mul_distrib]
      refine Finset.prod_congr rfl fun i _ => ?_
      rw [← mul_pow, show k + 1 + i + 1 = k + (i + 1) + 1 by omega, rr_mul hg, show k + 2 + i + 1 = k + (i + 1) + 2 by omega,
        show k + 2 + 2 * i + 2 = k + 2 * (i + 1) + 2 by omega]
    rw [e1, e2, hs, show qint δ (k + 3) * Ring.inverse (qint δ (k + 2)) = rr δ (k + 0 + 2) (k + 0 + 1) from rfl]
    simp only [Nat.mul_zero, Nat.add_zero, mul_assoc]

end QOU.HeckeTemperleyLieb.Meander
