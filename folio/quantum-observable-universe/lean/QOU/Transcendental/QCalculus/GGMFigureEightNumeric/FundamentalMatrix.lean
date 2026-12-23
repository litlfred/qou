import QOU.Transcendental.QCalculus.GGMFigureEightNumeric.Casoratian

/-!
# Garoufalidis–Gu–Mariño, Theorem 9, for numerical `q` with `|q| ≠ 1`

Let `𝕜` be a complete normed field, for example `ℂ`, and let `s ∈ 𝕜` be nonzero with `‖s‖ ≠ 1`. The sums

  `G⁰_m(s) = Σ_n t_{m,n}(s)`,   `G¹_m(s; e) = Σ_n t_{m,n}(s) (2m + e + 2 H_n(s))`

of eq. (51) satisfy Theorem 9 for all integers `m, ℓ` and every constant `e`; the source takes
`e = E₁(s)`, with `E₁(s⁻¹) = -E₁(s)`. The case `‖s‖ < 1` is `isSol_columns` and
`casoratian_of_norm_lt_one`. The case `‖s‖ > 1` follows from the symmetry `s ↦ s⁻¹`, which holds term by
term. The corrected form of eq. (53) is the one of `QCalculus.GGMFigureEight.AllIndices.symmetry`: the
index on the right is `-m`.

-- Ref: [garoufalidis-gu-marino2023peacock] Theorem 9, eqs. (49)–(55), §3.1, pp. 14–15

Archimedean step: T3 fundamental_matrix
-/

set_option autoImplicit false

open QCalculus.GGMFigureEight.AllIndices QCalculus.ThreeTerm

namespace QOU.QCalculus.GGMFigureEightNumeric

/-- **Theorem 9** for a nonzero `s` with `‖s‖ ≠ 1` in a complete normed field:

* the symmetry `s ↦ s⁻¹`, eq. (53) with the index corrected;
* both columns solve `y_{m+1} - (2 - s^m) y_m + y_{m-1} = 0`, eq. (49);
* the Casoratian is `2`, eqs. (52) and (54);
* eq. (55): the `(i, j)` entry of `W_m J W_ℓᵀ` is twice the `(i, j)` entry of
  `P_{m,ℓ} ∈ SL(2, ℤ[T, T⁻¹])` (`det_P`) at `T = s`;
* twice any solution of (49) is the combination of the two columns with its Casoratians as constant
  coefficients, so in characteristic other than `2` the columns are a basis of the solutions.

Cited result: arxiv-2012.00062v3#theorem:9 -/
theorem fundamental_matrix {𝕜 : Type*} [NormedField 𝕜] [CompleteSpace 𝕜] (s : 𝕜ˣ)
    (hs : ‖(s : 𝕜)‖ ≠ 1) (e : 𝕜) :
    (∀ m, G0 s⁻¹ m = G0 s (-m) ∧ G1 s⁻¹ (-e) m = -G1 s e (-m)) ∧
    IsSol (fun m => 2 - ((s ^ m : 𝕜ˣ) : 𝕜)) (G0 s) ∧
    IsSol (fun m => 2 - ((s ^ m : 𝕜ˣ) : 𝕜)) (G1 s e) ∧
    (∀ m, G0 s m * G1 s e (m + 1) - G1 s e m * G0 s (m + 1) = 2) ∧
    (∀ (m l : ℤ) (i j : Fin 2),
      G0 s (m + (i : ℕ)) * G1 s e (l + (j : ℕ)) - G1 s e (m + (i : ℕ)) * G0 s (l + (j : ℕ)) =
        2 * LaurentPolynomial.eval₂ (Int.castRingHom 𝕜) s (P m l i j)) ∧
    ∀ z : ℤ → 𝕜, IsSol (fun m => 2 - ((s ^ m : 𝕜ˣ) : 𝕜)) z → ∀ m,
      2 * z m = (z 0 * G1 s e 1 - G1 s e 0 * z 1) * G0 s m +
        (G0 s 0 * z 1 - z 0 * G0 s 1) * G1 s e m := by
  -- the symmetry, term by term
  have sym : ∀ (u : 𝕜ˣ), ‖(u : 𝕜)‖ ≠ 1 → ∀ (c : 𝕜) (m : ℤ),
      G0 u⁻¹ m = G0 u (-m) ∧ G1 u⁻¹ (-c) m = -G1 u c (-m) := fun u hu c m => by
    have hunit : ∀ j : ℕ, IsUnit (1 - (u : 𝕜) ^ (j + 1)) := fun j => by
      refine isUnit_iff_ne_zero.2 (sub_ne_zero.2 fun h => hu ?_)
      have h1 := congrArg norm h
      rw [norm_one, norm_pow] at h1
      exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) j.succ_ne_zero).1 h1.symm
    refine ⟨tsum_congr fun n => term_inv u hunit m n, ?_⟩
    unfold G1
    rw [← tsum_neg]
    refine tsum_congr fun n => ?_
    rw [term_inv u hunit, harm_inv u hunit]
    push_cast
    ring
  -- eqs. (49) and (52), first for `‖s‖ < 1`, then through the symmetry
  obtain ⟨h0, h1, hW⟩ : IsSol (fun m => 2 - ((s ^ m : 𝕜ˣ) : 𝕜)) (G0 s) ∧
      IsSol (fun m => 2 - ((s ^ m : 𝕜ˣ) : 𝕜)) (G1 s e) ∧
      ∀ m, G0 s m * G1 s e (m + 1) - G1 s e m * G0 s (m + 1) = 2 := by
    rcases hs.lt_or_gt with h | h
    · exact ⟨(isSol_columns s h e).1, (isSol_columns s h e).2.1, casoratian_of_norm_lt_one s h e⟩
    · have h' : ‖((s⁻¹ : 𝕜ˣ) : 𝕜)‖ < 1 := by
        rw [Units.val_inv_eq_inv_val, norm_inv]
        exact inv_lt_one_of_one_lt₀ h
      obtain ⟨k0, k1, -⟩ := isSol_columns s⁻¹ h' (-e)
      have e0 : ∀ m, G0 s m = G0 s⁻¹ (-m) := fun m => by
        rw [(sym s hs e (-m)).1, neg_neg]
      have e1 : ∀ m, G1 s e m = -G1 s⁻¹ (-e) (-m) := fun m => by
        rw [(sym s hs e (-m)).2, neg_neg, neg_neg]
      have hc : ∀ m : ℤ, ((s⁻¹ ^ (-m) : 𝕜ˣ) : 𝕜) = ((s ^ m : 𝕜ˣ) : 𝕜) := fun m => by
        rw [inv_zpow', neg_neg]
      refine ⟨fun m => ?_, fun m => ?_, fun m => ?_⟩
      · have k := k0 (-m)
        dsimp only at k ⊢
        rw [hc] at k
        rw [e0, e0, e0, neg_add', neg_sub', sub_neg_eq_add]
        linear_combination k
      · have k := k1 (-m)
        dsimp only at k ⊢
        rw [hc] at k
        rw [e1, e1, e1, neg_add', neg_sub', sub_neg_eq_add]
        linear_combination -k
      · have k := casoratian_of_norm_lt_one s⁻¹ h' (-e) (-m - 1)
        rw [sub_add_cancel] at k
        rw [e0, e0, e1, e1, neg_add']
        linear_combination k
  have c := hW 0
  rw [zero_add] at c
  refine ⟨sym s hs e, h0, h1, hW, fun m l i j => ?_, fun z hz m => ?_⟩
  · have hT : ∀ k : ℤ, LaurentPolynomial.eval₂ (Int.castRingHom 𝕜) s (polyCoef k) =
        2 - ((s ^ k : 𝕜ˣ) : 𝕜) := fun k => by
      rw [polyCoef, map_sub, map_ofNat]
      congr 1
      obtain ⟨n, rfl | rfl⟩ := k.eq_nat_or_neg
      · rw [LaurentPolynomial.eval₂_T_n, zpow_natCast, Units.val_pow_eq_pow_val]
      · rw [LaurentPolynomial.eval₂_T_neg_n, zpow_neg, zpow_natCast, ← inv_pow,
          Units.val_pow_eq_pow_val]
    rw [h0.casoratian_two h1, c, P, map_conn]
    simp only [hT]
    exact mul_comm _ _
  · rw [hz.eq_sol m, h0.eq_sol m, h1.eq_sol m]
    linear_combination (-(sol (fun m => 2 - ((s ^ m : 𝕜ˣ) : 𝕜)) (1, 0) m * z 0 +
      sol (fun m => 2 - ((s ^ m : 𝕜ˣ) : 𝕜)) (0, 1) m * z 1)) * c

end QOU.QCalculus.GGMFigureEightNumeric
