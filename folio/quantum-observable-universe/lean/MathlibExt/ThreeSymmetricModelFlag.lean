import MathlibExt.ThreeSymmetricModels

/-!
# The model with isotropy `𝔲(1) ⊕ 𝔲(1)`

The Lie algebra `𝔰𝔲(3)` with the conjugation by `diag(1, ω, ω²)`, where `ω` is a primitive cube root
of unity. The fixed subalgebra is the diagonal, of dimension 2, and the complement `𝔪` has
dimension 6. The metric is `-Re tr(x y)`. This is the manifold of flags in `ℂ³` (`FlagModel.pair`).

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §3.
-/

namespace MathlibExt.ThreeSymmetric

open Module Commutant

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

/-- A primitive cube root of unity in `ℂ`. -/
theorem exists_cube_root_complex : ∃ ω : ℂ, ω * ω + ω + 1 = 0 ∧ star ω = ω * ω := by
  obtain ⟨s, hs⟩ := exists_sq_eq_three
  refine ⟨⟨-1 / 2, s / 2⟩, Complex.ext ?_ ?_, Complex.ext ?_ ?_⟩ <;>
    simp <;> linarith

namespace FlagModel

/-- The map with the diagonal `d`. -/
def diag (d : Fin 3 → ℂ) : End ℂ (Fin 3 → ℂ) where
  toFun v i := d i * v i
  map_add' _ _ := funext fun _ => mul_add _ _ _
  map_smul' _ _ := funext fun _ => mul_left_comm _ _ _

theorem diag_mul_diag (d d' : Fin 3 → ℂ) : diag d * diag d' = diag fun i => d i * d' i :=
  LinearMap.ext fun _ => funext fun _ => (mul_assoc _ _ _).symm

theorem diag_one : diag (fun _ => 1) = 1 := LinearMap.ext fun _ => funext fun _ => one_mul _

theorem entry_diag (d : Fin 3 → ℂ) (i j : Fin 3) :
    entry i j (diag d) = if i = j then d i else 0 := by
  change d i * (Pi.single j 1 : Fin 3 → ℂ) i = _
  rw [Pi.single_apply]; split_ifs <;> simp

theorem entry_conj (d d' : Fin 3 → ℂ) (x : End ℂ (Fin 3 → ℂ)) (i j : Fin 3) :
    entry i j (diag d * x * diag d') = d i * entry i j x * d' j := by
  simp only [entry_mul, entry_diag]
  simp

/-- The Lie algebra `𝔰𝔲(3)` of skew complex `3 × 3` arrays of trace zero. -/
noncomputable abbrev Su3 : LieSubalgebra ℝ (End ℂ (Fin 3 → ℂ)) := su3 ℝ ℂ complex_star

variable {ω : ℂ} (hω : ω * ω + ω + 1 = 0) (hstar : star ω = ω * ω)

/-- The diagonal `(1, ω, ω²)`. -/
def weights (ω : ℂ) : Fin 3 → ℂ := ![1, ω, ω * ω]

include hω hstar in
theorem weights_mul (i : Fin 3) : weights ω i * star (weights ω i) = 1 := by
  have h4 : star (ω * ω) = ω := by rw [← hstar, star_star]
  have h3 : ω * ω * ω = 1 := by linear_combination (ω - 1) * hω
  fin_cases i
  · change (1 : ℂ) * star 1 = 1
    rw [star_one, one_mul]
  · change ω * star ω = 1
    rw [hstar, ← mul_assoc, h3]
  · change ω * ω * star (ω * ω) = 1
    rw [h4, h3]

include hω hstar in
/-- The weight of the coefficient `(i, j)` is a primitive cube root of unity for `i ≠ j`. -/
theorem weights_root {i j : Fin 3} (hij : i ≠ j) {z : ℂ}
    (hz : z = weights ω i * star (weights ω j)) : z * z + z + 1 = 0 := by
  have h4 : star (ω * ω) = ω := by rw [← hstar, star_star]
  have h0 : weights ω 0 = 1 := rfl
  have h1 : weights ω 1 = ω := rfl
  have h2 : weights ω 2 = ω * ω := rfl
  subst hz
  fin_cases i <;> fin_cases j <;> try exact absurd rfl hij
  all_goals
    simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue, h0, h1, h2, h4, hstar,
      star_one]
  · linear_combination (ω * ω - ω + 1) * hω
  · linear_combination hω
  · linear_combination hω
  · linear_combination (ω * ω - ω + 1) * hω
  · linear_combination (ω * ω - ω + 1) * hω
  · linear_combination (ω * ω * ω * ω * ω * ω - ω * ω * ω * ω * ω + ω * ω * ω - ω + 1) * hω

/-- The unit `diag(1, ω, ω²)`. -/
def unit : (End ℂ (Fin 3 → ℂ))ˣ where
  val := diag (weights ω)
  inv := diag fun i => star (weights ω i)
  val_inv := by simp only [diag_mul_diag, weights_mul hω hstar, diag_one]
  inv_val := by
    simp only [diag_mul_diag, mul_comm (star _), weights_mul hω hstar, diag_one]

theorem entry_shift (x : End ℂ (Fin 3 → ℂ)) (i j : Fin 3) :
    entry i j (conj ℝ (unit hω hstar) x) = weights ω i * star (weights ω j) * entry i j x := by
  rw [conj_apply]
  refine (entry_conj _ _ x i j).trans ?_
  ring

/-- The conjugation by `diag(1, ω, ω²)` on `𝔰𝔲(3)`. -/
noncomputable def shift : Su3 →ₗ⁅ℝ⁆ Su3 where
  toFun x := ⟨conj ℝ (unit hω hstar) x.1, fun i j => by
      rw [entry_shift, entry_shift, star_mul', x.2.1, star_mul', star_star]; ring, by
      rw [conj_apply, tr_mul_comm, Units.inv_mul_cancel_left, x.2.2]⟩
  map_add' x y := Subtype.ext (map_add _ x.1 y.1)
  map_smul' c x := Subtype.ext (map_smul _ c x.1)
  map_lie' {x y} := Subtype.ext (LieHom.map_lie _ x.1 y.1)

theorem coe_shift (x : Su3) (i j : Fin 3) : entry i j (shift hω hstar x).1 =
    weights ω i * star (weights ω j) * entry i j x.1 := entry_shift hω hstar x.1 i j

theorem shift_cube (x : Su3) :
    shift hω hstar (shift hω hstar (shift hω hstar x)) = x := Subtype.ext (entry_ext fun i j => by
  rw [coe_shift, coe_shift, coe_shift]
  by_cases hij : i = j
  · subst hij; rw [weights_mul hω hstar]; ring
  · have := weights_root hω hstar hij rfl
    generalize weights ω i * star (weights ω j) = z at *
    linear_combination (z - 1) * entry i j x.1 * this)

theorem mem_fixed_shift {x : Su3} :
    x ∈ fixed (shift hω hstar) ↔ ∀ i j, i ≠ j → entry i j x.1 = 0 := by
  rw [mem_fixed]
  constructor
  · intro h i j hij
    have h1 := coe_shift hω hstar x i j
    rw [h] at h1
    have := weights_root hω hstar hij rfl
    generalize weights ω i * star (weights ω j) = z at *
    refine (mul_eq_zero.mp (?_ : (3 : ℂ) * entry i j x.1 = 0)).resolve_left three_ne_zero
    linear_combination (z + 2) * h1 + entry i j x.1 * this
  · refine fun h => Subtype.ext (entry_ext fun i j => ?_)
    rw [coe_shift]
    by_cases hij : i = j
    · subst hij; rw [weights_mul hω hstar, one_mul]
    · rw [h i j hij, mul_zero]

theorem mem_compl_shift {x : Su3} :
    x ∈ compl (shift hω hstar) ↔ ∀ i, entry i i x.1 = 0 := by
  rw [mem_compl]
  have h0 : ∀ i j, entry i j (shift hω hstar (shift hω hstar x) + shift hω hstar x + x).1 =
      weights ω i * star (weights ω j) * (weights ω i * star (weights ω j) * entry i j x.1) +
        weights ω i * star (weights ω j) * entry i j x.1 + entry i j x.1 := fun i j => by
    change entry i j ((shift hω hstar (shift hω hstar x)).1 + (shift hω hstar x).1 + x.1) = _
    rw [map_add, map_add, coe_shift, coe_shift]
  constructor
  · intro h i
    have h1 := h0 i i
    rw [h, weights_mul hω hstar] at h1
    refine (mul_eq_zero.mp (?_ : (3 : ℂ) * entry i i x.1 = 0)).resolve_left three_ne_zero
    have h2 : entry i i (0 : Su3).1 = 0 := map_zero _
    linear_combination h2 - h1
  · refine fun h => Subtype.ext (entry_ext fun i j => ?_)
    rw [h0]
    refine Eq.trans ?_ (map_zero _).symm
    by_cases hij : i = j
    · subst hij; rw [h i]; ring
    · have := weights_root hω hstar hij rfl
      generalize weights ω i * star (weights ω j) = z at *
      linear_combination entry i j x.1 * this

/-- A skew element with trace zero from its coefficients. -/
theorem exists_su3 {a b : ℂ} (ha : star a = -a) (hb : star b = -b) (p q r : ℂ) :
    ∃ x : Su3, entry 0 0 x.1 = a ∧ entry 1 1 x.1 = b ∧ entry 0 1 x.1 = p ∧ entry 0 2 x.1 = q ∧
      entry 1 2 x.1 = r := by
  obtain ⟨x, h1, h2, h3⟩ := exists_skew ha hb p q r
  exact ⟨⟨x, h1, h2⟩, h3⟩

/-- The form `-Re tr(x y)`. -/
noncomputable def form : LinearMap.BilinForm ℝ Su3 :=
  LinearMap.mk₂ ℝ (fun x y => -(tr (x.1 * y.1)).re)
    (fun x x' y => by
      change -(tr ((x.1 + x'.1) * y.1)).re = _
      rw [add_mul, map_add, Complex.add_re, neg_add])
    (fun c x y => by
      change -(tr (c • x.1 * y.1)).re = _
      rw [smul_mul_assoc, LinearMap.map_smul_of_tower, Complex.smul_re, smul_neg])
    (fun x y y' => by
      change -(tr (x.1 * (y.1 + y'.1))).re = _
      rw [mul_add, map_add, Complex.add_re, neg_add])
    fun c x y => by
      change -(tr (x.1 * c • y.1)).re = _
      rw [mul_smul_comm, LinearMap.map_smul_of_tower, Complex.smul_re, smul_neg]

theorem form_apply (x y : Su3) : form x y = -(tr (x.1 * y.1)).re := rfl

theorem form_self (x : Su3) : form x x = ∑ i, ∑ j, Complex.normSq (entry i j x.1) := by
  rw [form_apply, tr_apply, Complex.re_sum, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [entry_mul, Complex.re_sum, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← neg_neg (entry j i x.1), ← x.2.1, mul_neg, Complex.neg_re, neg_neg, Complex.star_def,
    Complex.mul_conj, Complex.ofReal_re]

theorem form_pos {x : Su3} (hx : x ≠ 0) : 0 < form x x := by
  rw [form_self]
  have h0 : ∃ i j, entry i j x.1 ≠ 0 := by
    by_contra! h
    exact hx (Subtype.ext (entry_ext fun i j => (h i j).trans (map_zero _).symm))
  obtain ⟨i, j, hij⟩ := h0
  exact Finset.sum_pos' (fun i _ => Finset.sum_nonneg fun j _ => Complex.normSq_nonneg _)
    ⟨i, Finset.mem_univ i, Finset.sum_pos' (fun j _ => Complex.normSq_nonneg _)
      ⟨j, Finset.mem_univ j, Complex.normSq_pos.mpr hij⟩⟩

theorem form_shift (x y : Su3) : form (shift hω hstar x) (shift hω hstar y) = form x y := by
  rw [form_apply, form_apply]
  change -(tr (conj ℝ (unit hω hstar) x.1 * conj ℝ (unit hω hstar) y.1)).re = _
  rw [conj_apply, conj_apply, tr_mul_comm]
  simp only [mul_assoc, Units.inv_mul_cancel_left]
  rw [tr_mul_comm]
  simp only [mul_assoc, Units.inv_mul, mul_one]
  rw [tr_mul_comm]

theorem form_lie (x y z : Su3) : form ⁅x, y⁆ z = -form y ⁅x, z⁆ := by
  rw [form_apply, form_apply]
  change -(tr ((x.1 * y.1 - y.1 * x.1) * z.1)).re = - -(tr (y.1 * (x.1 * z.1 - z.1 * x.1))).re
  rw [sub_mul, mul_sub, map_sub, map_sub, mul_assoc, tr_mul_comm x.1, mul_assoc, mul_assoc]
  simp only [Complex.sub_re]; ring

/-- The diagonal is determined by two real numbers. -/
noncomputable def fixedShift : fixed (shift hω hstar) →ₗ[ℝ] ℝ × ℝ where
  toFun x := ((entry 0 0 x.1.1).im, (entry 1 1 x.1.1).im)
  map_add' x y := by
    change ((entry 0 0 (x.1.1 + y.1.1)).im, (entry 1 1 (x.1.1 + y.1.1)).im) = _
    simp only [map_add, Complex.add_im, Prod.mk_add_mk]
  map_smul' c x := by
    change ((entry 0 0 (c • x.1.1)).im, (entry 1 1 (c • x.1.1)).im) = _
    simp only [LinearMap.map_smul_of_tower, Complex.smul_im, RingHom.id_apply, Prod.smul_mk]

theorem eq_im (x : Su3) (i : Fin 3) : entry i i x.1 = ⟨0, (entry i i x.1).im⟩ := by
  refine Complex.ext ?_ rfl
  have := congrArg Complex.re (x.2.1 i i)
  simp at this
  change (entry i i x.1).re = 0
  linarith

theorem finrank_fixed : finrank ℝ (fixed (shift hω hstar)) = 2 := by
  have hb : Function.Bijective (fixedShift hω hstar) := by
    refine ⟨(injective_iff_map_eq_zero _).mpr fun x hx => ?_, fun p => ?_⟩
    · have h0 : (entry 0 0 x.1.1).im = 0 := congrArg Prod.fst hx
      have h1 : (entry 1 1 x.1.1).im = 0 := congrArg Prod.snd hx
      have a0 : entry 0 0 x.1.1 = 0 := by rw [eq_im, h0]; rfl
      have a1 : entry 1 1 x.1.1 = 0 := by rw [eq_im, h1]; rfl
      have a2 : entry 2 2 x.1.1 = 0 := by
        have := x.1.2.2
        rwa [tr_apply, Fin.sum_univ_three, a0, a1, zero_add, zero_add] at this
      refine Subtype.ext (Subtype.ext (entry_ext fun i j => ?_))
      refine Eq.trans ?_ (map_zero _).symm
      by_cases hij : i = j
      · subst hij; fin_cases i
        exacts [a0, a1, a2]
      · exact (mem_fixed_shift hω hstar).mp x.2 i j hij
    · have hs : ∀ r : ℝ, star (⟨0, r⟩ : ℂ) = -⟨0, r⟩ := fun r =>
        Complex.ext (by simp) (by simp)
      obtain ⟨x, h0, h1, h2, h3, h4⟩ := exists_su3 (hs p.1) (hs p.2) 0 0 0
      have k : ∀ i j, entry i j x.1 = 0 → entry j i x.1 = 0 := fun i j h => by
        rw [← neg_eq_zero, ← x.2.1, h, star_zero]
      refine ⟨⟨x, (mem_fixed_shift hω hstar).mpr fun i j hij => ?_⟩,
        Prod.ext (congrArg Complex.im h0) (congrArg Complex.im h1)⟩
      fin_cases i <;> fin_cases j
      exacts [absurd rfl hij, h2, h3, k _ _ h2, absurd rfl hij, h4, k _ _ h3, k _ _ h4,
        absurd rfl hij]
  rw [(LinearEquiv.ofBijective _ hb).finrank_eq, finrank_prod, finrank_self]

variable [Invertible (3 : ℝ)] [Invertible (2 : ℝ)]

/-- **The flag manifold** as a nearly Kähler pair. -/
theorem pair {s : ℝ} (hs : s * s = 3) :
    IsNearlyKahlerPair (form.restrict (compl (shift hω hstar)))
        (s⁻¹ • twice (shiftCompl (shift_cube hω hstar)))
        (⅟(2 : ℝ) • bracket (shift_cube hω hstar)) (compl (shift hω hstar)).subtype
        (proj (shift_cube hω hstar)) ∧
      finrank ℝ (LinearMap.ker (proj (shift_cube hω hstar))) = 2 ∧
      finrank ℝ (compl (shift hω hstar)) = 6 := by
  have h2 : finrank ℝ (LinearMap.ker (proj (shift_cube hω hstar))) = 2 := by
    rw [ker_proj]; exact finrank_fixed hω hstar
  have : FiniteDimensional ℝ Su3 := FiniteDimensional.of_finrank_pos (by
    rw [finrank_su3_complex]; norm_num)
  have h8 := finrank_ker_proj_add (shift_cube hω hstar)
  rw [h2, finrank_su3_complex] at h8
  have hz : star (0 : ℂ) = -0 := by simp
  refine ⟨isNearlyKahlerPair_of_invariantForm (shift_cube hω hstar) hs (form_shift hω hstar)
    (fun x y => by rw [form_apply, form_apply, tr_mul_comm]) form_lie
    (fun x _ hx => form_pos hx) (fun a ha h => ?_) ?_, h2, by omega⟩
  · -- the diagonal entries of `a` are equal, and their sum is zero
    have ha' := (mem_fixed_shift hω hstar).mp ha
    have key : ∀ x : Su3, (∀ i, entry i i x.1 = 0) → ∀ i j,
        (entry i i a.1 - entry j j a.1) * entry i j x.1 = 0 := fun x hx i j => by
      have h1 : entry i j ⁅a, x⁆.1 = 0 := by
        rw [h x ((mem_compl_shift hω hstar).mpr hx)]; exact map_zero _
      change entry i j (a.1 * x.1 - x.1 * a.1) = 0 at h1
      rw [map_sub, entry_mul, entry_mul,
        Finset.sum_eq_single i (fun k _ hk => by rw [ha' _ _ hk.symm, zero_mul]) (by simp),
        Finset.sum_eq_single j (fun k _ hk => by rw [ha' _ _ hk, mul_zero]) (by simp)] at h1
      linear_combination h1
    obtain ⟨x, h0, h1, h01, h02, h12⟩ := exists_su3 hz hz 1 1 1
    have hx : ∀ i, entry i i x.1 = 0 := fun i => by
      have := x.2.2
      rw [tr_apply, Fin.sum_univ_three, h0, h1, zero_add, zero_add] at this
      fin_cases i
      exacts [h0, h1, this]
    have k1 := key x hx 0 1
    have k2 := key x hx 0 2
    rw [h01, mul_one] at k1
    rw [h02, mul_one] at k2
    have k3 := a.2.2
    rw [tr_apply, Fin.sum_univ_three] at k3
    have a0 : entry 0 0 a.1 = 0 :=
      (mul_eq_zero.mp (show (3 : ℂ) * entry 0 0 a.1 = 0 by
        linear_combination k1 + k2 + k3)).resolve_left three_ne_zero
    refine Subtype.ext (entry_ext fun i j => Eq.trans ?_ (map_zero _).symm)
    by_cases hij : i = j
    · subst hij; fin_cases i
      exacts [a0, (sub_eq_zero.mp k1).symm.trans a0, (sub_eq_zero.mp k2).symm.trans a0]
    · exact ha' i j hij
  · obtain ⟨x, h0, h1, h01, h02, h12⟩ := exists_su3 hz hz 1 0 0
    obtain ⟨y, h0', h1', h01', h02', h12'⟩ := exists_su3 hz hz 0 0 1
    have hd : ∀ x : Su3, entry 0 0 x.1 = 0 → entry 1 1 x.1 = 0 → x ∈ compl (shift hω hstar) :=
      fun x h0 h1 => (mem_compl_shift hω hstar).mpr fun i => by
        have := x.2.2
        rw [tr_apply, Fin.sum_univ_three, h0, h1, zero_add, zero_add] at this
        fin_cases i
        exacts [h0, h1, this]
    refine ⟨⟨x, hd x h0 h1⟩, ⟨y, hd y h0' h1'⟩, fun h => ?_⟩
    rw [bracket_apply, proj_eq_zero_iff, mem_fixed_shift] at h
    have h3 : entry 0 2 (x.1 * y.1 - y.1 * x.1) = 0 := h 0 2 (by decide)
    rw [map_sub, entry_mul, entry_mul, Fin.sum_univ_three, Fin.sum_univ_three, h0, h01, h02, h12',
      h02', h0', h01'] at h3
    simp at h3

end FlagModel

end MathlibExt.ThreeSymmetric
