import CompactQuantumMetrics.BringCanonicalRing.Duality
import Mathlib.RingTheory.MvPolynomial.Homogeneous

/-!
# The graded form of the duality: `ω_R ≅ R(1)`

`piece k n` is the degree-`n` part of `BringRing k`. The form `topForm : R → k[u, v]` lowers
degrees by three, and an element `r` is homogeneous of degree `m` exactly when `topForm (r s)` has
degree `m + n - 3` for every `s` of degree `n` (`mem_piece_iff_topForm`). With
`ω_R = Hom_{k[u, v]}(R, k[u, v](-2))` this says that `r ↦ topForm (r ·)` is an isomorphism
`R(1) → ω_R` of graded modules.
-/

namespace QOU.BringCanonicalRing

open MvPolynomial

variable {k : Type*} [CommRing k]

section Scale

variable {σ : Type*}

/-- Multiply every variable by the degree variable. -/
noncomputable def scaleHom (σ k : Type*) [CommRing k] :
    MvPolynomial σ k →ₐ[k] Polynomial (MvPolynomial σ k) :=
  aeval fun i => Polynomial.C (X i) * Polynomial.X

theorem scaleHom_monomial (d : σ →₀ ℕ) (a : k) :
    scaleHom σ k (monomial d a) = Polynomial.C (monomial d a) * Polynomial.X ^ d.degree := by
  rw [scaleHom, aeval_monomial, monomial_eq, Finsupp.prod, Finsupp.prod]
  simp only [mul_pow, Finset.prod_mul_distrib, map_mul, map_prod, map_pow]
  rw [Finset.prod_pow_eq_pow_sum, mul_assoc]
  rfl

/-- The coefficients of the scaled polynomial are the homogeneous components. -/
theorem coeff_scaleHom (p : MvPolynomial σ k) (n : ℕ) :
    (scaleHom σ k p).coeff n = homogeneousComponent n p := by
  induction p using MvPolynomial.induction_on' with
  | monomial d a =>
    rw [scaleHom_monomial, Polynomial.coeff_C_mul_X_pow]
    split_ifs with h
    · exact (homogeneousComponent_of_mem (isHomogeneous_monomial a h.symm)).symm ▸ by simp
    · rw [homogeneousComponent_of_mem (isHomogeneous_monomial a rfl), if_neg (fun e => h e)]
  | add p q hp hq => rw [map_add, Polynomial.coeff_add, hp, hq, map_add]

end Scale

variable (k) in
/-- The degree-`n` part of the canonical ring. -/
noncomputable def piece (n : ℕ) : Submodule k (BringRing k) :=
  (homogeneousSubmodule (Fin 5) k n).map (Ideal.Quotient.mkₐ k (relations k)).toLinearMap

variable (k) in
/-- Multiply every coordinate by the degree variable. -/
noncomputable def scale : BringRing k →ₐ[k] Polynomial (BringRing k) :=
  lift (fun i => Polynomial.C (coord k i) * Polynomial.X)
    (by
      have h := congrArg Polynomial.C (rel_one (k := k))
      simp only [map_add, map_zero] at h
      linear_combination Polynomial.X * h)
    (by
      have h := congrArg Polynomial.C (rel_two (k := k))
      simp only [map_add, map_mul, map_zero] at h
      linear_combination Polynomial.X ^ 2 * h)
    (by
      have h := congrArg Polynomial.C (rel_three (k := k))
      simp only [map_add, map_mul, map_zero] at h
      linear_combination Polynomial.X ^ 3 * h)

theorem coeff_scale_mk (p : MvPolynomial (Fin 5) k) (n : ℕ) :
    (scale k (Ideal.Quotient.mk _ p)).coeff n =
      Ideal.Quotient.mk (relations k) (homogeneousComponent n p) := by
  have h : (scale k).comp (Ideal.Quotient.mkₐ k (relations k)) =
      (Polynomial.mapAlgHom (Ideal.Quotient.mkₐ k (relations k))).comp (scaleHom (Fin 5) k) :=
    MvPolynomial.algHom_ext fun i => by
      change scale k (coord k i) = Polynomial.map _ (scaleHom (Fin 5) k (X i))
      rw [scale, lift_coord, scaleHom, aeval_X, Polynomial.map_mul, Polynomial.map_C,
        Polynomial.map_X]
      rfl
  have h' : scale k (Ideal.Quotient.mk _ p) =
      Polynomial.map (Ideal.Quotient.mkₐ k (relations k)).toRingHom (scaleHom (Fin 5) k p) :=
    DFunLike.congr_fun h p
  rw [h', Polynomial.coeff_map, coeff_scaleHom]
  rfl

/-- The part of degree `n` of an element. -/
theorem coeff_scale_mem (r : BringRing k) (n : ℕ) : (scale k r).coeff n ∈ piece k n := by
  obtain ⟨p, rfl⟩ := Ideal.Quotient.mk_surjective r
  rw [coeff_scale_mk]
  exact ⟨_, homogeneousComponent_isHomogeneous n p, rfl⟩

/-- An element is the sum of its parts. -/
theorem sum_coeff_scale (r : BringRing k) :
    ∑ i ∈ Finset.range ((scale k r).natDegree + 1), (scale k r).coeff i = r := by
  have h : ((Polynomial.aeval (1 : BringRing k)).restrictScalars k).comp (scale k) =
      AlgHom.id k _ := hom_ext fun i => by
    change Polynomial.aeval (1 : BringRing k) (scale k (coord k i)) = coord k i
    rw [scale, lift_coord, map_mul, Polynomial.aeval_C, Polynomial.aeval_X, mul_one]
    rfl
  have h' : Polynomial.aeval (1 : BringRing k) (scale k r) = r := DFunLike.congr_fun h r
  conv_rhs => rw [← h', Polynomial.aeval_eq_sum_range]
  simp

theorem mem_piece_iff {r : BringRing k} {n : ℕ} :
    r ∈ piece k n ↔ scale k r = Polynomial.C r * Polynomial.X ^ n := by
  constructor
  · rintro ⟨p, hp, rfl⟩
    ext m
    change (scale k (Ideal.Quotient.mk _ p)).coeff m = _
    rw [coeff_scale_mk, homogeneousComponent_of_mem hp, Polynomial.coeff_C_mul_X_pow]
    split_ifs <;> simp_all
  · intro h
    have := coeff_scale_mem r n
    rwa [h, Polynomial.coeff_C_mul_X_pow, if_pos rfl] at this

theorem mul_mem_piece {r s : BringRing k} {m n : ℕ} (hr : r ∈ piece k m) (hs : s ∈ piece k n) :
    r * s ∈ piece k (m + n) := by
  rw [mem_piece_iff] at *
  rw [map_mul, hr, hs, map_mul, pow_add]; ring

theorem coord_mem_piece (i : Fin 5) : coord k i ∈ piece k 1 :=
  mem_piece_iff.2 (by rw [scale, lift_coord, pow_one])

/-- Elements of the canonical ring in the basis `x₀ⁱ x₁ʲ`. -/
theorem exists_expansion (r : BringRing k) : ∃ a : Fin 3 → Fin 2 → Param k,
    r = ∑ i, ∑ j, param k (a i j) * (coord k 0 ^ (i : ℕ) * coord k 1 ^ (j : ℕ)) := by
  obtain ⟨b₀, b₁, hb⟩ := exists_step₂ _ _ (toTower k r)
  obtain ⟨a₀₀, a₁₀, a₂₀, h₀⟩ := exists_step₁ _ _ b₀
  obtain ⟨a₀₁, a₁₁, a₂₁, h₁⟩ := exists_step₁ _ _ b₁
  refine ⟨![![a₀₀, a₀₁], ![a₁₀, a₁₁], ![a₂₀, a₂₁]], ?_⟩
  have e : ∀ a b c, ofStep₁ k (ι₁ _ _ a + ι₁ _ _ b * r₀ _ _ + ι₁ _ _ c * r₀ _ _ ^ 2) =
      param k a + param k b * coord k 0 + param k c * coord k 0 ^ 2 := fun a b c => by
    simp only [map_add, map_mul, map_pow, ofStep₁_ι, ofStep₁_r₀]
  have h : ofTower k (toTower k r) = ofStep₁ k b₀ + ofStep₁ k b₁ * coord k 1 := by
    rw [hb]
    change ofTower k (ι₂ _ _ b₀ + ι₂ _ _ b₁ * r₁ _ _) = _
    rw [map_add, map_mul, ofTower_ι₂, ofTower_ι₂, ofTower_r₁]
  rw [ofTower_toTower] at h
  rw [h, h₀, h₁]
  refine (congrArg₂ (· + · * coord k 1) (e _ _ _) (e _ _ _)).trans ?_
  simp only [Fin.sum_univ_three, Fin.sum_univ_two, Matrix.cons_val]
  simp
  ring

/-- The coefficients in the basis `x₀ⁱ x₁ʲ` are unique. -/
theorem expansion_eq_zero {a : Fin 3 → Fin 2 → Param k}
    (h : ∑ i, ∑ j, param k (a i j) * (coord k 0 ^ (i : ℕ) * coord k 1 ^ (j : ℕ)) = 0) :
    a = 0 := by
  have h' := congrArg (toTower k) h
  simp only [map_sum, map_mul (toTower k), map_pow (toTower k), toTower_param, toTower_zero,
    toTower_one, map_zero] at h'
  have e : ι₂ (A := Param k) (X 0) (X 1)
        (ι₁ _ _ (a 0 0) + ι₁ _ _ (a 1 0) * r₀ _ _ + ι₁ _ _ (a 2 0) * r₀ _ _ ^ 2) +
      ι₂ _ _ (ι₁ _ _ (a 0 1) + ι₁ _ _ (a 1 1) * r₀ _ _ + ι₁ _ _ (a 2 1) * r₀ _ _ ^ 2) *
        r₁ _ _ = 0 := by
    refine Eq.trans ?_ h'
    simp only [Fin.sum_univ_three, Fin.sum_univ_two, map_add, map_mul, map_pow, towerMap,
      RingHom.comp_apply, Fin.val_zero, Fin.val_one, Fin.val_two, pow_zero, pow_one, mul_one,
      one_mul]
    ring
  obtain ⟨e₀, e₁⟩ := step₂_eq_zero _ _ e
  obtain ⟨h00, h10, h20⟩ := step₁_eq_zero _ _ e₀
  obtain ⟨h01, h11, h21⟩ := step₁_eq_zero _ _ e₁
  funext i j
  fin_cases i <;> fin_cases j <;> assumption

/-- **The canonical ring is free over `k[u, v]` on the six products `x₀ⁱ x₁ʲ`.** -/
theorem existsUnique_expansion (r : BringRing k) : ∃! a : Fin 3 → Fin 2 → Param k,
    r = ∑ i, ∑ j, param k (a i j) * (coord k 0 ^ (i : ℕ) * coord k 1 ^ (j : ℕ)) := by
  obtain ⟨a, ha⟩ := exists_expansion r
  refine ⟨a, ha, fun b hb => sub_eq_zero.1 (expansion_eq_zero ?_)⟩
  simp only [Pi.sub_apply, map_sub, sub_mul, Finset.sum_sub_distrib]
  rw [← ha, ← hb, sub_self]

theorem topForm_param_mul (a : Param k) (r : BringRing k) :
    topForm k (param k a * r) = a * topForm k r := (perfectForm_topForm k).map_mul' a r

theorem toTower_monomial (i j : ℕ) : toTower k (coord k 0 ^ i * coord k 1 ^ j) =
    ι₂ _ _ (r₀ _ _ ^ i) * r₁ _ _ ^ j := by
  rw [map_mul, map_pow, map_pow, toTower_zero, toTower_one, ← map_pow]

/-- `topForm` reads off the coefficient of `x₀² x₁`. -/
theorem topForm_monomial (i : Fin 3) (j : Fin 2) :
    topForm k (coord k 0 ^ (i : ℕ) * coord k 1 ^ (j : ℕ)) = if i = 2 ∧ j = 1 then 1 else 0 := by
  have h : topForm k (coord k 0 ^ (i : ℕ) * coord k 1 ^ (j : ℕ)) =
      top₁ _ _ (top₂ _ _ (toTower k (coord k 0 ^ (i : ℕ) * coord k 1 ^ (j : ℕ)))) := rfl
  rw [h, toTower_monomial, top_monomial]

theorem coeff_scale_param (a : Param k) (n : ℕ) :
    (scale k (param k a)).coeff n = param k (homogeneousComponent n a) := by
  have h : (scale k).comp (param k) =
      (Polynomial.mapAlgHom (param k)).comp (scaleHom (Fin 2) k) :=
    MvPolynomial.algHom_ext fun i => by
      change scale k (param k (X i)) = Polynomial.map (param k).toRingHom (scaleHom (Fin 2) k (X i))
      rw [scaleHom, aeval_X, Polynomial.map_mul, Polynomial.map_C, Polynomial.map_X]
      fin_cases i
      · change scale k (param k (X 0)) = Polynomial.C (param k (X 0)) * _
        rw [param_zero, scale, lift_coord]
      · change scale k (param k (X 1)) = Polynomial.C (param k (X 1)) * _
        rw [param_one, scale, lift_coord]
  have h' : scale k (param k a) =
      Polynomial.map (param k).toRingHom (scaleHom (Fin 2) k a) := DFunLike.congr_fun h a
  rw [h', Polynomial.coeff_map, coeff_scaleHom]
  rfl

theorem topForm_coeff_term (a : Param k) (i : Fin 3) (j : Fin 2) (n : ℕ) :
    topForm k ((scale k (param k a * (coord k 0 ^ (i : ℕ) * coord k 1 ^ (j : ℕ)))).coeff n) =
      if 3 ≤ n then homogeneousComponent (n - 3)
        (topForm k (param k a * (coord k 0 ^ (i : ℕ) * coord k 1 ^ (j : ℕ)))) else 0 := by
  have hm : scale k (coord k 0 ^ (i : ℕ) * coord k 1 ^ (j : ℕ)) =
      Polynomial.C (coord k 0 ^ (i : ℕ) * coord k 1 ^ (j : ℕ)) * Polynomial.X ^ (i + j : ℕ) := by
    rw [map_mul, map_pow, map_pow, scale, lift_coord, lift_coord]
    simp only [map_mul, map_pow]; ring
  rw [map_mul, hm, ← mul_assoc, Polynomial.coeff_mul_X_pow', apply_ite (topForm k), map_zero,
    Polynomial.coeff_mul_C, coeff_scale_param, topForm_param_mul, topForm_param_mul,
    topForm_monomial]
  by_cases h : i = 2 ∧ j = 1
  · obtain ⟨rfl, rfl⟩ := h
    simp
  · simp [h]

theorem topForm_coeff_all (r : BringRing k) (n : ℕ) : topForm k ((scale k r).coeff n) =
    if 3 ≤ n then homogeneousComponent (n - 3) (topForm k r) else 0 := by
  obtain ⟨a, ha⟩ := exists_expansion r
  rw [ha]
  simp only [map_sum, Polynomial.finset_sum_coeff, topForm_coeff_term]
  split_ifs <;> simp

/-- `topForm` lowers degrees by three. -/
theorem topForm_coeff_scale (r : BringRing k) (n : ℕ) :
    topForm k ((scale k r).coeff (n + 3)) = homogeneousComponent n (topForm k r) := by
  rw [topForm_coeff_all, if_pos (Nat.le_add_left 3 n), Nat.add_sub_cancel]

theorem topForm_coeff_scale_of_lt (r : BringRing k) {n : ℕ} (hn : n < 3) :
    topForm k ((scale k r).coeff n) = 0 := by
  rw [topForm_coeff_all, if_neg (by omega)]

/-- **`r` has degree `m` exactly when `topForm (r s)` has degree `m + n - 3` for every `s` of
degree `n`.** So `r ↦ topForm (r ·)` identifies `R(1)` with `Hom_{k[u, v]}(R, k[u, v](-2))` as
graded modules. -/
theorem mem_piece_iff_topForm {r : BringRing k} {m : ℕ} :
    r ∈ piece k m ↔ ∀ n, ∀ s ∈ piece k n, ∀ d, d + 3 ≠ m + n →
      homogeneousComponent d (topForm k (r * s)) = 0 := by
  constructor
  · intro hr n s hs d hd
    rw [← topForm_coeff_scale, mem_piece_iff.1 (mul_mem_piece hr hs),
      Polynomial.coeff_C_mul_X_pow, if_neg hd, map_zero]
  · intro h
    have key : ∀ i, i ≠ m → (scale k r).coeff i = 0 := fun i hi => by
      refine (perfectForm_topForm k).eq_of_forall fun s => ?_
      rw [zero_mul, map_zero]
      conv_lhs => rw [← sum_coeff_scale s]
      rw [Finset.mul_sum, map_sum]
      refine Finset.sum_eq_zero fun n _ => ?_
      have hs := coeff_scale_mem s n
      generalize (scale k s).coeff n = t at hs ⊢
      have e : (scale k (r * t)).coeff (i + n) = (scale k r).coeff i * t := by
        rw [map_mul, mem_piece_iff.1 hs, ← mul_assoc, Polynomial.coeff_mul_X_pow,
          Polynomial.coeff_mul_C]
      rw [← e]
      rcases lt_or_ge (i + n) 3 with h3 | h3
      · exact topForm_coeff_scale_of_lt _ h3
      · obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le' h3
        rw [hd, topForm_coeff_scale]
        exact h n t hs d (by omega)
    have hr := sum_coeff_scale r
    rw [← hr]
    refine Submodule.sum_mem _ fun i _ => ?_
    by_cases hi : i = m
    · exact hi ▸ coeff_scale_mem r i
    · rw [key i hi]; exact Submodule.zero_mem _

end QOU.BringCanonicalRing
