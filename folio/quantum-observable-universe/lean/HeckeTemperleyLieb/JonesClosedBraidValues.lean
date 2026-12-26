import HeckeTemperleyLieb.JonesClosedBraid
import QOU.BraidsAndKnots.LinkCarrierConway

/-!
# Parity, mirror image and the value at a cube root of unity of the Jones polynomial

For the Jones polynomial `V` of closed braids at `√t = s` (`IsJones`), `p` the number of components:

* `IsJones.neg`: replacing `√t` by `−√t` multiplies `V` by `(−1)^{p − 1}`. Hence `jones_coeff_eq_zero`: only the powers
  `√t ^ n` with `n ≡ p − 1` modulo `2` occur in `V`. For an odd number of components `V` is a Laurent polynomial in `t`
  over the integers, for an even number it is `√t` times one. This is Jones 1985, Theorem 2.
* `IsJones.mirror`: the mirror image has `V(1/t)`. This is Theorem 3.
* `IsJones.eq_closureSign`: if `√t + 1/√t = 1`, then `V = (−1)^{p − 1}`; in particular `V = 1` on a knot
  (`IsJones.knot_eq_one`). At `√t = e^{πi/3}` this is `V_K(e^{2πi/3}) = 1`, Theorem 14.

Each is an instance of uniqueness: the claimed value has the three properties of a Jones polynomial.

Cited result: s0273-0979-1985-15304-2#theorem:2 (closed-braid form)
Cited result: s0273-0979-1985-15304-2#theorem:3 (closed-braid form)
Cited result: s0273-0979-1985-15304-2#theorem:14 (closed-braid form)
-/

namespace QOU.LinkCarrier

open LaurentPolynomial

theorem closureSign_stab {m : ℕ} (b : Braid m) :
    closureSign (close ⟨m + 1, QOU.LinkCarrier.stab m b⟩) = -closureSign (close ⟨m, b⟩) := by
  simp only [closureSign_close, braidSign, permHom_stab, sign_extHom]
  ring

theorem closureSign_mul_self (c : BraidClosure) : closureSign c * closureSign c = 1 := by
  rw [closureSign_eq, ← mul_pow]; simp

variable {R : Type*} [CommRing R] {s : Rˣ} {V : BraidClosure → R}

/-- Replacing `√t` by `−√t` multiplies the Jones polynomial by `(−1)^{p − 1}`. -/
theorem IsJones.neg (h : IsJones s V) : IsJones (-s) (fun c => (closureSign c : R) * V c) where
  skein m β γ i := by
    have := h.skein m β γ i
    simp only [Units.val_pow_eq_pow_val, Units.val_neg, inv_neg, neg_sq, closureSign_cross, closureSign_cross_inv,
      Int.cast_neg] at this ⊢
    linear_combination -(closureSign (close ⟨m, β * γ⟩) : R) * this
  unknot := by simp [h.unknot]
  stab m b := by
    simp only [h.stab, closureSign_stab, Units.val_neg, inv_neg, Int.cast_neg]
    ring

/-- If `√t + 1/√t = 1`, the Jones polynomial is `(−1)^{p − 1}`, `p` the number of components. -/
theorem IsJones.eq_closureSign (h : IsJones s V) (hs : (s : R) + ↑s⁻¹ = 1) (c : BraidClosure) :
    V c = (-1) ^ (components c - 1) := by
  have hi : (s : R) * ↑s⁻¹ = 1 := Units.mul_inv s
  have hc : IsJones s (fun c => (closureSign c : R)) :=
    { skein := fun m β γ i => by
        simp only [Units.val_pow_eq_pow_val, closureSign_cross, closureSign_cross_inv, Int.cast_neg]
        linear_combination (closureSign (close ⟨m, β * γ⟩) : R) * ((s : R) - ↑s⁻¹) * hs
      unknot := by simp
      stab := fun m b => by rw [closureSign_stab, hs]; push_cast; ring }
  rw [congrFun (h.unique hc) c, closureSign_eq]
  push_cast; rfl

/-- **Jones 1985, Theorem 14, on closed braids**: `V_K(e^{2πi/3}) = 1` for a knot `K`. -/
theorem IsJones.knot_eq_one (h : IsJones s V) (hs : (s : R) + ↑s⁻¹ = 1) {c : BraidClosure} (hc : components c = 1) :
    V c = 1 := by
  rw [h.eq_closureSign hs, hc, Nat.sub_self, pow_zero]

/-! ## Mirror image -/

/-- The mirror image of a braid: every crossing is reversed. -/
def mirrorHom (m : ℕ) : Braid m →* Braid m :=
  lift (fun i => (σ i)⁻¹)
    (fun i j h => by rw [← mul_inv_rev, ← mul_inv_rev, ← mul_inv_rev, ← mul_inv_rev, ← mul_assoc, ← mul_assoc,
      σ_braid i j h])
    (fun i j h => by rw [← mul_inv_rev, ← mul_inv_rev, σ_comm i j h])

@[simp] theorem mirrorHom_σ {m : ℕ} (i : Fin m) : mirrorHom m (σ i) = (σ i)⁻¹ := lift_σ _ _ _ _

theorem mirrorHom_stab (m : ℕ) (b : Braid m) :
    mirrorHom (m + 1) (QOU.LinkCarrier.stab m b) = QOU.LinkCarrier.stab m (mirrorHom m b) :=
  DFunLike.congr_fun (hom_ext (φ := (mirrorHom (m + 1)).comp (QOU.LinkCarrier.stab m))
    (ψ := (QOU.LinkCarrier.stab m).comp (mirrorHom m)) fun i => by simp) b

/-- The mirror image of a closed braid. -/
def mirror : BraidClosure → BraidClosure :=
  Quot.lift (fun a => close ⟨a.1, mirrorHom a.1 a.2⟩) fun a b h => by
    cases h with
    | conj m g b =>
      simp only [_root_.map_mul, _root_.map_inv]
      exact Quot.sound (MarkovStep.conj m _ _)
    | stabPos m b =>
      simp only [_root_.map_mul, mirrorHom_stab, σlast, mirrorHom_σ]
      exact Quot.sound (MarkovStep.stabNeg m _)
    | stabNeg m b =>
      simp only [_root_.map_mul, _root_.map_inv, mirrorHom_stab, σlast, mirrorHom_σ, inv_inv]
      exact Quot.sound (MarkovStep.stabPos m _)

theorem mirror_close (m : ℕ) (b : Braid m) : mirror (close ⟨m, b⟩) = close ⟨m, mirrorHom m b⟩ := rfl

/-- **Jones 1985, Theorem 3, on closed braids**: the mirror image has the Jones polynomial `V(1/t)`. -/
theorem IsJones.mirror (h : IsJones s V) : IsJones s⁻¹ (fun c => V (mirror c)) where
  skein m β γ i := by
    have := h.skein m (mirrorHom m β) (mirrorHom m γ) i
    simp only [mirror_close, _root_.map_mul, _root_.map_inv, mirrorHom_σ, inv_inv]
    linear_combination -this
  unknot := by
    change V (close ⟨0, mirrorHom 0 1⟩) = 1
    rw [_root_.map_one]; exact h.unknot
  stab m b := by
    simp only [mirror_close, mirrorHom_stab, h.stab, inv_inv]
    ring

/-! ## Parity -/

theorem sqrtT_zpow (k : ℤ) : ((sqrtT ^ k : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = T k := by
  induction k with
  | zero => simp
  | succ k ih => rw [zpow_add_one, Units.val_mul, ih, T_add]; rfl
  | pred k ih => rw [zpow_sub_one, Units.val_mul, ih, sub_eq_add_neg, T_add]; rfl

theorem laurent_eval_neg_apply (p : ℤ[T;T⁻¹]) (n : ℤ) :
    (eval₂ (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]) (-sqrtT) p).coeff n = (n.negOnePow : ℤ) * p.coeff n := by
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, AddMonoidAlgebra.coeff_add, AddMonoidAlgebra.coeff_add, Finsupp.add_apply,
      Finsupp.add_apply, hp, hq]; ring
  | C_mul_T k a =>
    have hT : (((-sqrtT) ^ k : ℤ[T;T⁻¹]ˣ) : ℤ[T;T⁻¹]) = LaurentPolynomial.C (k.negOnePow : ℤ) * T k := by
      have h1 : (-1 : ℤ[T;T⁻¹]ˣ) = Units.map (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]).toMonoidHom (-1) := by
        ext; simp
      rw [neg_eq_neg_one_mul, mul_zpow, Units.val_mul, sqrtT_zpow, h1, ← map_zpow]; rfl
    rw [map_mul, eval₂_C, eval₂_T, hT, ← mul_assoc, ← map_mul, ← single_eq_C_mul_T, ← single_eq_C_mul_T]
    rw [AddMonoidAlgebra.coeff_single, AddMonoidAlgebra.coeff_single, Finsupp.single_apply, Finsupp.single_apply]
    split_ifs with e
    · rw [e]; ring
    · simp

/-- **Jones 1985, Theorem 2, on closed braids.** Over `ℤ[√t, 1/√t]`, only the powers `√t ^ n` with `n ≡ p − 1` modulo
`2` occur in the Jones polynomial, `p` the number of components. -/
theorem jones_coeff_eq_zero {V : BraidClosure → ℤ[T;T⁻¹]} (h : IsJones sqrtT V) (c : BraidClosure) {n : ℤ}
    (hn : ¬ Even (n - (components c - 1))) : (V c).coeff n = 0 := by
  have hs : Units.map (eval₂ (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]) (-sqrtT)).toMonoidHom sqrtT = -sqrtT := by
    ext1
    change eval₂ (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]) (-sqrtT) (T 1) = _
    rw [eval₂_T, zpow_one]
  have h1 := h.map (eval₂ (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]) (-sqrtT))
  rw [hs] at h1
  have h2 := congrArg (fun p : ℤ[T;T⁻¹] => p.coeff n) (congrFun (h1.unique h.neg) c)
  simp only [laurent_eval_neg_apply, closureSign_eq] at h2
  rw [← zsmul_eq_mul] at h2
  rw [AddMonoidAlgebra.coeff_smul_apply] at h2
  have hp := components_pos c
  rcases Int.even_or_odd n with e | e <;> rcases Nat.even_or_odd (components c - 1) with e' | e'
  · exact absurd (by rw [← Nat.cast_pred hp]; exact e.sub ((Int.even_coe_nat _).2 e')) hn
  · rw [Int.negOnePow_even _ e, e'.neg_one_pow] at h2
    simp at h2; omega
  · rw [Int.negOnePow_odd _ e, e'.neg_one_pow] at h2
    simp at h2; omega
  · exact absurd (by rw [← Nat.cast_pred hp]; exact e.sub_odd ((Int.odd_coe_nat _).2 e')) hn

/-- `t = √t ^ 2`: a Laurent polynomial in `t`, read as one in `√t`. -/
noncomputable def ofT : ℤ[T;T⁻¹] →+* ℤ[T;T⁻¹] := eval₂ (LaurentPolynomial.C : ℤ →+* ℤ[T;T⁻¹]) (sqrtT ^ 2)

theorem ofT_C_mul_T (a n : ℤ) : ofT (LaurentPolynomial.C a * T n) = LaurentPolynomial.C a * T (2 * n) := by
  rw [ofT, map_mul, eval₂_C, eval₂_T, ← zpow_natCast, ← zpow_mul, sqrtT_zpow]; rfl

/-- A Laurent polynomial in `√t` with even powers only is a Laurent polynomial in `t`. -/
theorem exists_ofT_eq {p : ℤ[T;T⁻¹]} (hp : ∀ n, ¬ Even n → p.coeff n = 0) : ∃ w, ofT w = p := by
  refine ⟨∑ n ∈ p.coeff.support, LaurentPolynomial.C (p.coeff n) * T (n / 2), ?_⟩
  rw [map_sum]
  have e : p = ∑ n ∈ p.coeff.support, LaurentPolynomial.C (p.coeff n) * T n := by
    simp only [← single_eq_C_mul_T]; exact (AddMonoidAlgebra.sum_coeff_single p).symm
  conv_rhs => rw [e]
  refine Finset.sum_congr rfl fun n hn => ?_
  have h2 : Even n := by
    by_contra h; exact (Finsupp.mem_support_iff.1 hn) (hp n h)
  rw [ofT_C_mul_T, Int.two_mul_ediv_two_of_even h2]

/-- **Jones 1985, Theorem 2, as printed, on closed braids.** For an odd number of components the Jones polynomial is a
Laurent polynomial in `t` over the integers; for an even number it is `√t` times one. -/
theorem jones_eq_ofT {V : BraidClosure → ℤ[T;T⁻¹]} (h : IsJones sqrtT V) (c : BraidClosure) :
    (Odd (components c) → ∃ w, V c = ofT w) ∧ (Even (components c) → ∃ w, V c = T 1 * ofT w) := by
  refine ⟨fun hc => ?_, fun hc => ?_⟩
  · obtain ⟨w, hw⟩ := exists_ofT_eq (p := V c) fun n hn => jones_coeff_eq_zero h c fun h' => hn (by
      have := h'.add ((Int.odd_coe_nat _).2 hc |>.sub_odd odd_one)
      rwa [sub_add_cancel] at this)
    exact ⟨w, hw.symm⟩
  · have e : ∀ n, (T (-1) * V c : ℤ[T;T⁻¹]).coeff n = (V c).coeff (n + 1) := fun n => by
      have := AddMonoidAlgebra.coeff_single_mul_apply (V c) (1 : ℤ) (-1 : ℤ) n
      rw [one_mul, neg_neg, add_comm] at this
      exact this
    obtain ⟨w, hw⟩ := exists_ofT_eq (p := T (-1) * V c) fun n hn => by
      rw [e]
      refine jones_coeff_eq_zero h c fun h' => hn ?_
      have := h'.add ((Int.even_coe_nat _).2 hc)
      have e2 : n + 1 - ((components c : ℤ) - 1) + components c = n + 2 := by ring
      rw [e2] at this
      exact (Int.even_add.1 this).2 even_two
    refine ⟨w, ?_⟩
    rw [hw, ← mul_assoc, ← T_add]; simp

end QOU.LinkCarrier
