import CompactQuantumMetrics.OqSLFundamentalMaps
import CompactQuantumMetrics.OqSLTorusWeights

/-!
# The characters of `O_q(SL_n)`, and the weights of its fundamental comodule

`R` is a commutative ring and `q` a unit of `R`. A character is an algebra map `O_q(SL_n) → R`.

* `char_offDiag`: if `q² − 1` is not a zero divisor, every character sends `x_ij` to zero for `i ≠ j`. For a unit
  `q² − 1` this is `frt_offDiag`.
* `charEquiv`: so the characters are the tuples `t` with `∏ t_i = 1`. `diagChar_mul`: convolution of characters is the
  product of tuples. For `n = 1` there is one character (`char_unique_one`).
* `exists_char_one`, `exists_char_neg_one`: for `q = 1` and for `q = -1` this fails for every `n ≥ 2`. At `q = 1` there is
  a unipotent character. At `q = -1` every permutation matrix is a character.
* `diagChar_act`: the character `t` acts on the fundamental comodule by `e_i ↦ t_i e_i`. So the basis states `e_i`
  carry the `n` coordinate characters `t ↦ t_i` of the torus of tuples.
* `torus_weight_iff`: on a circle `ρ` of the torus, a vector `v` has weight `s` exactly if `v` is a combination of the
  `e_i` with `ρ_i = s`. If the `ρ_i` are distinct, the weight spaces are the lines `R e_i`.

Reference: A. Klimyk, K. Schmüdgen, *Quantum groups and their representations*, Springer 1997, §9.2.
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqMat

open Finset

variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ}

section Char

variable {y : Fin n → Fin n → R}

/-- An array of determinant one with the FRT relations is diagonal, if `q² − 1` is not a zero divisor. -/
theorem IsFRT.offDiag (hq : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) (hy : IsFRT (R := R) (q := q) y)
    (hd : minor q y univ univ = 1) : (∏ a, y a a = 1) ∧ ∀ {i j : Fin n}, i ≠ j → y i j = 0 := by
  have hz : ∀ a, ((q : R) ^ 2 - 1) * a = 0 → a = 0 := fun a h => (mul_left_mem_nonZeroDivisors_eq_zero_iff hq).mp h
  have hrow : ∀ i j l, j < l → y i j * y i l = 0 := fun i j l h => by
    have := hy.row (i := i) h
    rw [smul_eq_mul] at this
    exact hz _ (by linear_combination (-((q : R) + 1)) * this)
  have hanti : ∀ i k j l, i < k → j < l → y i l * y k j = 0 := fun i k j l h h' => by
    have := hy.diag h h'
    rw [smul_eq_mul] at this
    exact hz _ (by linear_combination (-(q : R)) * this + (y i l * y k j) * q.mul_inv)
  have h1 : ∏ a, y a a = 1 := by
    rw [det_eq_sum_perm, sum_eq_single 1] at hd
    · simpa [List.prod_ofFn, inversions_one] using hd
    · intro σ _ hσ
      obtain ⟨c, b, hcb, hlt⟩ := exists_descent hσ
      have hlt' : c < b := by rw [Fin.lt_def]; omega
      rw [List.prod_ofFn, ← mul_prod_erase _ _ (mem_univ c),
        ← mul_prod_erase _ _ (mem_erase.mpr ⟨hlt'.ne', mem_univ b⟩), ← mul_assoc,
        hanti c b (σ b) (σ c) hlt' hlt, zero_mul, smul_zero]
    · simp
  refine ⟨h1, fun {i j} hij => ?_⟩
  have hu : IsUnit (y i i) := isUnit_of_dvd_one (h1 ▸ dvd_prod_of_mem _ (mem_univ i))
  refine (hu.mul_right_eq_zero).mp ?_
  rcases lt_or_gt_of_ne hij with h | h
  · exact hrow i i j h
  · rw [mul_comm]; exact hrow i j i h

theorem char_det (χ : OqSL R q n →ₐ[R] R) : minor q (fun i j => χ (slx R q n i j)) univ univ = 1 := by
  rw [← minor_map, det_slx, map_one]

/-- **Every character of `O_q(SL_n)` is diagonal**, if `q² − 1` is not a zero divisor. -/
theorem char_offDiag (hq : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) (χ : OqSL R q n →ₐ[R] R) {i j : Fin n} (h : i ≠ j) :
    χ (slx R q n i j) = 0 :=
  (IsFRT.offDiag hq (isFRT_slx.map χ) (char_det χ)).2 h

/-- The diagonal values of a character have product one. -/
theorem prod_char (hq : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) (χ : OqSL R q n →ₐ[R] R) :
    ∏ i, χ (slx R q n i i) = 1 :=
  (IsFRT.offDiag hq (isFRT_slx.map χ) (char_det χ)).1

variable (n) in
/-- **The characters of `O_q(SL_n)` are the tuples of product one**, if `q² − 1` is not a zero divisor. -/
noncomputable def charEquiv (hq : (q : R) ^ 2 - 1 ∈ nonZeroDivisors R) :
    (OqSL R q n →ₐ[R] R) ≃ {t : Fin n → R // ∏ i, t i = 1} where
  toFun χ := ⟨fun i => χ (slx R q n i i), prod_char hq χ⟩
  invFun t := diagChar t.1 t.2
  left_inv χ := slHom_ext fun i j => by
    rw [diagChar_slx]
    split_ifs with h
    · rw [h]
    · exact (char_offDiag hq χ h).symm
  right_inv t := Subtype.ext (funext fun i => (diagChar_slx t.1 t.2 i i).trans (ite_eq_left rfl))

/-- **Convolution of characters is the product of tuples.** -/
theorem diagChar_mul (t s : Fin n → R) (ht : ∏ i, t i = 1) (hs : ∏ i, s i = 1) :
    (Algebra.TensorProduct.lift (diagChar (q := q) t ht) (diagChar s hs) fun _ _ => Commute.all _ _).comp
      (slComul R q n) = diagChar (fun i => t i * s i) (by rw [prod_mul_distrib, ht, hs, one_mul]) := by
  refine slHom_ext fun i j => ?_
  rw [AlgHom.comp_apply, slComul_x, map_sum, diagChar_slx]
  simp only [Algebra.TensorProduct.lift_tmul, diagChar_slx]
  rw [sum_eq_single i (fun k _ hk => by rw [ite_eq_right hk.symm, zero_mul]) (fun h => absurd (mem_univ i) h), ite_eq_left rfl,
    mul_ite, mul_zero]

/-- A strand of degree one has one character. -/
theorem char_unique_one (χ ψ : OqSL R q 1 →ₐ[R] R) : χ = ψ := by
  have h : ∀ χ : OqSL R q 1 →ₐ[R] R, χ (slx R q 1 0 0) = 1 := fun χ => by
    have h := char_det χ
    rw [det_eq_sum_perm, sum_eq_single 1 (fun σ _ hσ => absurd (Subsingleton.elim σ 1) hσ) (by simp)] at h
    simpa [List.prod_ofFn, inversions_one] using h
  refine slHom_ext fun i j => ?_
  rw [Subsingleton.elim i 0, Subsingleton.elim j 0, h, h]

/-! ### The cases `q = 1` and `q = -1` -/

/-- **At `q = 1` there is a character that is not diagonal**, for every pair of indices. -/
theorem exists_char_one {c b : Fin n} (hcb : c ≠ b) : ∃ χ : OqSL R 1 n →ₐ[R] R, χ (slx R 1 n c b) = 1 := by
  let y : Fin n → Fin n → R := fun i j => if i = j then 1 else if i = c ∧ j = b then 1 else 0
  have hy : IsFRT (R := R) (q := 1) y :=
    { row := fun _ => by rw [Units.val_one, one_smul, mul_comm]
      col := fun _ => by rw [Units.val_one, one_smul, mul_comm]
      anti := fun _ _ => mul_comm _ _
      diag := fun _ _ => by rw [inv_one, sub_self, zero_smul, add_zero, mul_comm] }
  have hd : minor (R := R) 1 y univ univ = 1 := by
    rw [det_eq_sum_perm, sum_eq_single 1]
    · simp [inversions_one, y]
    · intro σ _ hσ
      obtain ⟨i, hi, hic⟩ : ∃ i, σ i ≠ i ∧ i ≠ c := by
        by_contra hc
        push Not at hc
        have h1 : ∀ i, i ≠ c → σ i = i := fun i h => by_contra fun h' => h (hc i h')
        refine hσ (Equiv.ext fun i => ?_)
        by_cases h : i = c
        · by_contra h'
          exact h' ((σ.injective (h1 (σ i) fun e => h' (e.trans h.symm))))
        · exact h1 i h
      rw [List.prod_ofFn, prod_eq_zero (mem_univ i), smul_zero]
      simp [y, hi.symm, hic]
    · simp
  refine ⟨slLift (lift y hy) (by rw [qdet, qminor, minor_map]; simpa only [lift_x] using hd), ?_⟩
  rw [slx, slLift_toSL, lift_x]
  simp [y, hcb]

/-- **At `q = -1` every permutation matrix is a character.** -/
theorem exists_char_neg_one (σ : Equiv.Perm (Fin n)) :
    ∃ χ : OqSL R (-1) n →ₐ[R] R, ∀ i j, χ (slx R (-1) n i j) = if σ i = j then 1 else 0 := by
  let y : Fin n → Fin n → R := fun i j => if σ i = j then 1 else 0
  have hr : ∀ {i j l}, j ≠ l → y i j * y i l = 0 := fun {i j l} h => by
    by_cases h1 : σ i = j
    · simp [y, h1, h]
    · simp [y, h1]
  have hc : ∀ {i k j}, i ≠ k → y i j * y k j = 0 := fun {i k j} h => by
    by_cases h1 : σ i = j
    · have : σ k ≠ j := fun e => h (σ.injective (h1.trans e.symm))
      simp [y, this]
    · simp [y, h1]
  have hy : IsFRT (R := R) (q := -1) y :=
    { row := fun h => by rw [hr h.ne, hr h.ne', smul_zero]
      col := fun h => by rw [hc h.ne, hc h.ne', smul_zero]
      anti := fun _ _ => mul_comm _ _
      diag := fun _ _ => by rw [inv_neg_one, sub_self, zero_smul, add_zero, mul_comm] }
  have hd : minor (R := R) (-1) y univ univ = 1 := by
    rw [det_eq_sum_perm, sum_eq_single σ]
    · simp [y]
    · intro τ _ hτ
      obtain ⟨i, hi⟩ : ∃ i, σ i ≠ τ i := by
        by_contra h; push Not at h; exact hτ (Equiv.ext h).symm
      rw [List.prod_ofFn, prod_eq_zero (mem_univ i), smul_zero]
      simp [y, hi]
    · simp
  refine ⟨slLift (lift y hy) (by rw [qdet, qminor, minor_map]; simpa only [lift_x] using hd), fun i j => ?_⟩
  rw [slx, slLift_toSL, lift_x]

/-! ### Weights -/

/-- **A character `t` acts on the fundamental comodule by `e_i ↦ t_i e_i`.** -/
theorem diagChar_act (t : Fin n → R) (ht : ∏ i, t i = 1) (v : Fin n → R) (j : Fin n) :
    ∑ i, v i * diagChar (q := q) t ht (slx R q n i j) = t j * v j := by
  simp only [diagChar_slx]
  rw [sum_eq_single j (fun k _ hk => by rw [ite_eq_right hk, mul_zero]) (fun h => absurd (mem_univ j) h), ite_eq_left rfl, mul_comm]

/-- **The vectors of weight `s` on the circle `ρ` are the combinations of the `e_i` with `ρ_i = s`.** -/
theorem torus_weight_iff {ρ : Fin n → ℤ} {hρ : ∑ i, ρ i = 0} (v : Fin n → R) (s : ℤ) :
    (∀ j, ∑ i, v i • torusRestrict R q ρ hρ (slx R q n i j) = AddMonoidAlgebra.single s (v j)) ↔
      ∀ j, ρ j ≠ s → v j = 0 := by
  refine forall_congr' fun j => ?_
  have h : ∑ i, v i • torusRestrict R q ρ hρ (slx R q n i j) = AddMonoidAlgebra.single (ρ j) (v j) := by
    simp only [torusRestrict_slx]
    rw [sum_eq_single j (fun k _ hk => by rw [ite_eq_right hk, smul_zero]) (fun h => absurd (mem_univ j) h), ite_eq_left rfl,
      AddMonoidAlgebra.smul_single, smul_eq_mul, mul_one]
  rw [h]
  constructor
  · intro h hs
    have := congrArg (fun f : AddMonoidAlgebra R ℤ => f.coeff (ρ j)) h
    simpa [Finsupp.single_apply, hs.symm] using this
  · intro h
    by_cases hs : ρ j = s
    · rw [hs]
    · rw [h hs, AddMonoidAlgebra.single_zero, AddMonoidAlgebra.single_zero]

end Char

end QOU.AlgebraicSubstrate.OqMat
