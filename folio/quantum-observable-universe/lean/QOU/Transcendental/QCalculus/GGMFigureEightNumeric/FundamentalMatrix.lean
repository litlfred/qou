import QOU.Transcendental.QCalculus.GGMFigureEightNumeric.Casoratian

/-!
# Garoufalidis–Gu–Mariño, Theorem 9, in complete normed commutative rings

Let `A` be a complete normed commutative ring and `s` a unit of `A` with `sⁿ → 0` or `s⁻ⁿ → 0`. In a
complete normed field, for example `ℂ`, these are the nonzero `s` with `‖s‖ ≠ 1`; another example is `s = q`
in the Laurent series `R⸨q⸩` over any commutative ring `R`, with the `q`-adic norm. The sums

  `G⁰_m(s) = Σ_n t_{m,n}(s)`,   `G¹_m(s; e) = Σ_n t_{m,n}(s) (2m + e + 2 H_n(s))`

of eq. (51) satisfy Theorem 9 for all integers `m, ℓ` and every constant `e`; the source takes
`e = E₁(s)`, with `E₁(s⁻¹) = -E₁(s)`. The case `sⁿ → 0` is `isSol_columns` and
`casoratian_of_tendsto`. The case `s⁻ⁿ → 0` follows from the symmetry `s ↦ s⁻¹`, which holds term by
term. The corrected form of eq. (53) is the one of `QCalculus.GGMFigureEight.AllIndices.symmetry`: the
index on the right is `-m`.

-- Ref: [garoufalidis-gu-marino2023peacock] Theorem 9, eqs. (49)–(55), §3.1, pp. 14–15

Archimedean step: T3 fundamental_matrix
-/

set_option autoImplicit false

open Filter Topology QCalculus.GGMFigureEight.AllIndices QCalculus.ThreeTerm

namespace QOU.QCalculus.GGMFigureEightNumeric

/-- **Theorem 9** for a unit `s` of a complete normed commutative ring with `sⁿ → 0` or `s⁻ⁿ → 0`. In a
field this says `‖s‖ ≠ 1`.

* the symmetry `s ↦ s⁻¹`, eq. (53) with the index corrected;
* both columns solve `y_{m+1} - (2 - s^m) y_m + y_{m-1} = 0`, eq. (49);
* the Casoratian is `2`, eqs. (52) and (54);
* eq. (55): the `(i, j)` entry of `W_m J W_ℓᵀ` is twice the `(i, j)` entry of
  `P_{m,ℓ} ∈ SL(2, ℤ[T, T⁻¹])` (`det_P`) at `T = s`;
* twice any solution of (49) is the combination of the two columns with its Casoratians as constant
  coefficients, so the columns are a basis of the solutions when `2` is a unit.

Cited result: arxiv-2012.00062v3#theorem:9 -/
theorem fundamental_matrix {A : Type*} [NormedCommRing A] [CompleteSpace A] (s : Aˣ)
    (hs : Tendsto (fun n : ℕ => (s : A) ^ n) atTop (𝓝 0) ∨
      Tendsto (fun n : ℕ => ((s⁻¹ : Aˣ) : A) ^ n) atTop (𝓝 0)) (e : A) :
    (∀ m, G0 s⁻¹ m = G0 s (-m) ∧ G1 s⁻¹ (-e) m = -G1 s e (-m)) ∧
    IsSol (fun m => 2 - ((s ^ m : Aˣ) : A)) (G0 s) ∧
    IsSol (fun m => 2 - ((s ^ m : Aˣ) : A)) (G1 s e) ∧
    (∀ m, G0 s m * G1 s e (m + 1) - G1 s e m * G0 s (m + 1) = 2) ∧
    (∀ (m l : ℤ) (i j : Fin 2),
      G0 s (m + (i : ℕ)) * G1 s e (l + (j : ℕ)) - G1 s e (m + (i : ℕ)) * G0 s (l + (j : ℕ)) =
        2 * LaurentPolynomial.eval₂ (Int.castRingHom A) s (P m l i j)) ∧
    ∀ z : ℤ → A, IsSol (fun m => 2 - ((s ^ m : Aˣ) : A)) z → ∀ m,
      2 * z m = (z 0 * G1 s e 1 - G1 s e 0 * z 1) * G0 s m +
        (G0 s 0 * z 1 - z 0 * G0 s 1) * G1 s e m := by
  -- the symmetry, term by term
  have hunit : ∀ j : ℕ, IsUnit (1 - (s : A) ^ (j + 1)) := fun j => by
    rcases hs with h | h
    · exact (MathlibExt.QEulerSeries.isUnit_one_sub_pow h).1 j
    · have h1 := (s ^ (j + 1)).isUnit.mul ((MathlibExt.QEulerSeries.isUnit_one_sub_pow h).1 j)
      rw [mul_sub, mul_one, Units.val_pow_eq_pow_val, ← mul_pow, Units.mul_inv, one_pow] at h1
      simpa using h1.neg
  have sym : ∀ (c : A) (m : ℤ),
      G0 s⁻¹ m = G0 s (-m) ∧ G1 s⁻¹ (-c) m = -G1 s c (-m) := fun c m => by
    refine ⟨tsum_congr fun n => term_inv s hunit m n, ?_⟩
    unfold G1
    rw [← tsum_neg]
    refine tsum_congr fun n => ?_
    rw [term_inv s hunit, harm_inv s hunit]
    push_cast
    ring
  -- eqs. (49) and (52), first for `sⁿ → 0`, then through the symmetry
  obtain ⟨h0, h1, hW⟩ : IsSol (fun m => 2 - ((s ^ m : Aˣ) : A)) (G0 s) ∧
      IsSol (fun m => 2 - ((s ^ m : Aˣ) : A)) (G1 s e) ∧
      ∀ m, G0 s m * G1 s e (m + 1) - G1 s e m * G0 s (m + 1) = 2 := by
    rcases hs with h | h'
    · exact ⟨(isSol_columns s h e).1, (isSol_columns s h e).2.1, casoratian_of_tendsto s h e⟩
    · obtain ⟨k0, k1, -⟩ := isSol_columns s⁻¹ h' (-e)
      have e0 : ∀ m, G0 s m = G0 s⁻¹ (-m) := fun m => by
        rw [(sym e (-m)).1, neg_neg]
      have e1 : ∀ m, G1 s e m = -G1 s⁻¹ (-e) (-m) := fun m => by
        rw [(sym e (-m)).2, neg_neg, neg_neg]
      have hc : ∀ m : ℤ, ((s⁻¹ ^ (-m) : Aˣ) : A) = ((s ^ m : Aˣ) : A) := fun m => by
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
      · have k := casoratian_of_tendsto s⁻¹ h' (-e) (-m - 1)
        rw [sub_add_cancel] at k
        rw [e0, e0, e1, e1, neg_add']
        linear_combination k
  have c := hW 0
  rw [zero_add] at c
  refine ⟨sym e, h0, h1, hW, fun m l i j => ?_, fun z hz m => ?_⟩
  · have hT : ∀ k : ℤ, LaurentPolynomial.eval₂ (Int.castRingHom A) s (polyCoef k) =
        2 - ((s ^ k : Aˣ) : A) := fun k => by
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
    linear_combination (-(sol (fun m => 2 - ((s ^ m : Aˣ) : A)) (1, 0) m * z 0 +
      sol (fun m => 2 - ((s ^ m : Aˣ) : A)) (0, 1) m * z 1)) * c

end QOU.QCalculus.GGMFigureEightNumeric
