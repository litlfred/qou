import QOU.Transcendental.MathlibExt.QBorelLevel.Criterion

/-!
# Theorem 3.8 of Ramis and Sauloy

Let `|q| > 1`. A q-difference module with the two slopes `μ < ν`, and level `δ = ν - μ`, has the
matrix `(z^μ A, z^μ U B; 0, z^ν B)`. The gauge transformation `(1, F; 0, 1)` takes the graded
module, with `U = 0`, to it exactly when `z^δ σ_q F - A F B⁻¹ = U`. Let `A₁`, `B₁` be `δ`-th roots
of `A` and `B`, and let `L F = A₁ F B₁⁻¹`. The q-Borel transform of level `δ` of `U` is
`∑ t₋ₙ Uₙ ξⁿ`, where `t` is a kernel of level `δ` (`IsLevelKernel`).

`ramis_sauloy_theorem_3_8` states that the equation has a convergent solution exactly when the
q-Borel transform of `U` vanishes at `j L` for all `δ`-th roots of unity `j`, and that these `δ`
values are a complete set of invariants, which take every value.

## A condition that the source does not state

The source takes for `t` the Laurent coefficients of `θ^δ` and uses that none of them is zero. This
is a condition on `q`. For `δ = 3` the coefficient `t₀` is `a(p) = ∑ p^{(k² + l² + m²)/2}`, the sum
over the integers with `k + l + m = 0`, with `p = q⁻¹`. This is the theta function of the hexagonal
lattice. It satisfies `a(-1/(3τ)) = -i √3 τ a(τ)` and `a(τ + 1) = a(τ)` for `p = exp(2πi τ)`. At
`τ₀ = -1/2 + i/(2√3)` one has `-1/(3τ₀) = τ₀ + 1`, but `-i √3 τ₀` is not one, so `a` is zero there.
Hence `t₀ = 0` for `q = -exp(π/√3)`. For this `q` a constant `U ≠ 0` has q-Borel transform zero, and
the equation has no convergent solution. So the theorem needs `t n ≠ 0`, which is a hypothesis here.
(This remark is a proof on paper, not in Lean.)

For real `q > 1` the coefficients of `θ^δ` are positive for every `δ`, so the hypothesis holds there:
see `ThetaPower.lean` and `ThetaSummable.lean`.

The field may be any normed field in which `δ ≠ 0` and which has a primitive `δ`-th root of unity,
and the spaces may be infinite-dimensional Banach spaces.

Archimedean step: T1 ramis_sauloy_theorem_3_8
-/

namespace MathlibExt.QBorelLevel

open Finset

section Conj

variable {K V W : Type*} [NontriviallyNormedField K] [NormedAddCommGroup V] [NormedSpace K V]
  [NormedAddCommGroup W] [NormedSpace K W]

/-- The bounded operator `F ↦ A F B` on the maps from `W` to `V`. -/
noncomputable def sandwichL (A : V →L[K] V) (B : W →L[K] W) : (W →L[K] V) →L[K] (W →L[K] V) :=
  (ContinuousLinearMap.compL K W V V A).comp ((ContinuousLinearMap.compL K W W V).flip B)

/-- The operator `L F = A F B⁻¹`, as an invertible operator. -/
noncomputable def conjOp (A : (V →L[K] V)ˣ) (B : (W →L[K] W)ˣ) :
    ((W →L[K] V) →L[K] (W →L[K] V))ˣ where
  val := sandwichL A (↑B⁻¹ : W →L[K] W)
  inv := sandwichL (↑A⁻¹ : V →L[K] V) B
  val_inv := by
    ext F w
    change (A : V →L[K] V) ((↑A⁻¹ : V →L[K] V) (F ((B : W →L[K] W) ((↑B⁻¹ : W →L[K] W) w)))) = F w
    rw [← ContinuousLinearMap.mul_apply, A.mul_inv, ← ContinuousLinearMap.mul_apply (B : W →L[K] W),
      B.mul_inv]
    rfl
  inv_val := by
    ext F w
    change (↑A⁻¹ : V →L[K] V) ((A : V →L[K] V) (F ((↑B⁻¹ : W →L[K] W) ((B : W →L[K] W) w)))) = F w
    rw [← ContinuousLinearMap.mul_apply, A.inv_mul,
      ← ContinuousLinearMap.mul_apply (↑B⁻¹ : W →L[K] W), B.inv_mul]
    rfl

end Conj

variable {K V W : Type*} [NontriviallyNormedField K] [NormedAddCommGroup V] [NormedSpace K V]
  [NormedAddCommGroup W] [NormedSpace K W] [CompleteSpace V]

/-- **Theorem 3.8 of Ramis and Sauloy**, for a kernel without zeros. Let `|q| > 1`, let `δ ≥ 1`, let
`t` be a kernel of level `δ` with `t n ≠ 0` for all `n`, and let `A₁`, `B₁` be `δ`-th roots of `A`
and `B`. Write `𝓑U(jL)` for the q-Borel transform of `U` at `j L`, with `L F = A₁ F B₁⁻¹`.

1. For convergent `U`, the equation `z^δ σ_q F - A F B⁻¹ = U`, in coefficients
   `q^{n-δ} F_{n-δ} - A Fₙ B⁻¹ = Uₙ`, has a convergent solution `F` if and only if `𝓑U(jL) = 0` for
   every `δ`-th root of unity `j`.
2. The modules of `U` and `U'` are isomorphic by a convergent gauge transformation `(1, F; 0, 1)`
   if and only if `𝓑U(jL) = 𝓑U'(jL)` for every `j`.
3. Every family of `δ` values is the family of a unique polynomial `U` of degree less than `δ`.

-- Cited result: arxiv-math-0611521v1#theorem:3.8
-/
theorem ramis_sauloy_theorem_3_8 {q : Kˣ} (hq : 1 < ‖(q : K)‖) {δ : ℕ} (hδ : 0 < δ)
    (hδK : (δ : K) ≠ 0) {t : ℤ → K} (ht : IsLevelKernel q δ t) (ht0 : ∀ n, t n ≠ 0) {ζ : Kˣ}
    (hζ : IsPrimitiveRoot ζ δ) (A A₁ : (V →L[K] V)ˣ) (B B₁ : (W →L[K] W)ˣ) (hA : A₁ ^ δ = A)
    (hB : B₁ ^ δ = B) :
    (∀ U : ℤ → W →L[K] V, IsConvLaurent U →
      ((∃ F : ℤ → W →L[K] V, IsConvLaurent F ∧ ∀ n : ℤ, ((q ^ (n - δ) : Kˣ) : K) • F (n - δ)
          - (A : V →L[K] V) ∘L F n ∘L (↑B⁻¹ : W →L[K] W) = U n) ↔
        ∀ j ∈ range δ, ∑' n, borelTerm ζ t (conjOp A₁ B₁) U j n = 0)) ∧
    (∀ U U' : ℤ → W →L[K] V, IsConvLaurent U → IsConvLaurent U' →
      ((∃ F : ℤ → W →L[K] V, IsConvLaurent F ∧ ∀ n : ℤ, ((q ^ (n - δ) : Kˣ) : K) • F (n - δ)
          - (A : V →L[K] V) ∘L F n ∘L (↑B⁻¹ : W →L[K] W) = U' n - U n) ↔
        ∀ j ∈ range δ, ∑' n, borelTerm ζ t (conjOp A₁ B₁) U j n
          = ∑' n, borelTerm ζ t (conjOp A₁ B₁) U' j n)) ∧
    (∀ w : ℕ → W →L[K] V, ∃! U : ℤ → W →L[K] V,
      (∀ n : ℤ, ¬ (0 ≤ n ∧ n < (δ : ℤ)) → U n = 0) ∧
      ∀ j ∈ range δ, ∑' n, borelTerm ζ t (conjOp A₁ B₁) U j n = w j) := by
  set L := conjOp A₁ B₁ with hL
  have hLF : ∀ F : W →L[K] V, ((L ^ (δ : ℤ) : ((W →L[K] V) →L[K] (W →L[K] V))ˣ) :
      (W →L[K] V) →L[K] (W →L[K] V)) F = (A : V →L[K] V) ∘L F ∘L (↑B⁻¹ : W →L[K] W) := by
    rw [← hA, ← hB, zpow_natCast]
    generalize δ = d
    induction d with
    | zero => intro F; ext w; simp
    | succ d ih =>
      intro F
      rw [pow_succ', Units.val_mul, ContinuousLinearMap.mul_apply, ih]
      change (A₁ : V →L[K] V) ∘L ((↑(A₁ ^ d) : V →L[K] V) ∘L F ∘L (↑(B₁ ^ d)⁻¹ : W →L[K] W)) ∘L
        (↑B₁⁻¹ : W →L[K] W) = _
      rw [pow_succ' A₁, pow_succ' B₁, mul_inv_rev, Units.val_mul, Units.val_mul]
      rfl
  have h1 : ∀ U : ℤ → W →L[K] V, IsConvLaurent U →
      ((∃ F : ℤ → W →L[K] V, IsConvLaurent F ∧ ∀ n : ℤ, ((q ^ (n - δ) : Kˣ) : K) • F (n - δ)
          - (A : V →L[K] V) ∘L F n ∘L (↑B⁻¹ : W →L[K] W) = U n) ↔
        ∀ j ∈ range δ, ∑' n, borelTerm ζ t L U j n = 0) := by
    intro U hU
    rw [← convergent_solution_iff hq hδ hδK ht ht0 hζ L hU]
    simp only [hLF]
  have hsum : ∀ U : ℤ → W →L[K] V, IsConvLaurent U → ∀ j, Summable (borelTerm ζ t L U j) := by
    intro U hU j
    have hζ1 : ‖(ζ : K)‖ = 1 := by
      refine (pow_eq_one_iff_of_nonneg (norm_nonneg _) hδ.ne').1 ?_
      rw [← norm_pow, ← Units.val_pow_eq_pow_val, hζ.pow_eq_one, Units.val_one, norm_one]
    refine Summable.of_norm ((summable_norm_borel hq hδ ht L hU).congr fun m => ?_)
    rw [borelTerm, norm_smul, Units.val_zpow_eq_zpow_val, norm_zpow, hζ1, one_zpow, one_mul]
  have hsub : ∀ U U' : ℤ → W →L[K] V, IsConvLaurent U → IsConvLaurent U' →
      IsConvLaurent (fun n => U' n - U n) := by
    rintro U U' ⟨⟨N, hN⟩, C, R, hR, hC⟩ ⟨⟨N', hN'⟩, C', R', hR', hC'⟩
    refine ⟨⟨min N N', fun n hn => ?_⟩, |C'| + |C|, max R' R, lt_max_of_lt_left hR', fun n => ?_⟩
    · change U' n - U n = 0
      rw [hN n (lt_of_lt_of_le hn (min_le_left _ _)),
        hN' n (lt_of_lt_of_le hn (min_le_right _ _)), sub_zero]
    · refine (norm_sub_le _ _).trans ?_
      rw [add_mul]
      refine add_le_add ((hC' n).trans ?_) ((hC n).trans ?_)
      · exact mul_le_mul (le_abs_self _) (pow_le_pow_left₀ hR'.le (le_max_left _ _) n)
          (by positivity) (abs_nonneg _)
      · exact mul_le_mul (le_abs_self _) (pow_le_pow_left₀ hR.le (le_max_right _ _) n)
          (by positivity) (abs_nonneg _)
  have hpoly : ∀ U : ℤ → W →L[K] V, (∀ n, ¬ (0 ≤ n ∧ n < (δ : ℤ)) → U n = 0) → ∀ j,
      ∑' n, borelTerm ζ t L U j n = ∑ r ∈ range δ, ((ζ ^ ((j : ℤ) * r) : Kˣ) : K) •
        ((L ^ (r : ℤ) : ((W →L[K] V) →L[K] (W →L[K] V))ˣ) :
          (W →L[K] V) →L[K] (W →L[K] V)) (t (-r) • U r) := by
    intro U hU j
    rw [tsum_eq_sum (s := (range δ).map Nat.castEmbedding)]
    · rw [sum_map]; rfl
    · intro n hn
      rw [borelTerm, hU n, smul_zero, map_zero, smul_zero]
      rintro ⟨h0, h1⟩
      apply hn
      rw [mem_map]
      exact ⟨n.toNat, by rw [mem_range]; omega, Int.toNat_of_nonneg h0⟩
  have hinv : ∀ (r : ℤ) (v : W →L[K] V),
      ((L ^ r : ((W →L[K] V) →L[K] (W →L[K] V))ˣ) : (W →L[K] V) →L[K] (W →L[K] V))
        (((L ^ (-r) : ((W →L[K] V) →L[K] (W →L[K] V))ˣ) :
          (W →L[K] V) →L[K] (W →L[K] V)) v) = v := by
    intro r v
    rw [← ContinuousLinearMap.mul_apply, ← Units.val_mul, ← zpow_add, add_neg_cancel, zpow_zero,
      Units.val_one, ContinuousLinearMap.one_apply]
  refine ⟨h1, fun U U' hU hU' => ?_, fun w => ?_⟩
  · rw [h1 _ (hsub U U' hU hU')]
    refine forall₂_congr fun j _ => ?_
    have e : borelTerm ζ t L (fun n => U' n - U n) j
        = fun n => borelTerm ζ t L U' j n - borelTerm ζ t L U j n := by
      funext n
      simp only [borelTerm, smul_sub, map_sub]
    rw [e, (hsum U' hU' j).tsum_sub (hsum U hU j), sub_eq_zero, eq_comm]
  · set P : ℤ → W →L[K] V := fun n => if 0 ≤ n ∧ n < δ then (t (-n))⁻¹ •
        ((L ^ (-n) : ((W →L[K] V) →L[K] (W →L[K] V))ˣ) : (W →L[K] V) →L[K] (W →L[K] V))
          ((δ : K)⁻¹ • ∑ j ∈ range δ, ((ζ ^ ((j : ℤ) * -n) : Kˣ) : K) • w j) else 0 with hP
    have hP0 : ∀ n, ¬ (0 ≤ n ∧ n < (δ : ℤ)) → P n = 0 := fun n hn => if_neg hn
    have hPv : ∀ j ∈ range δ, ∑' n, borelTerm ζ t L P j n = w j := by
      intro i hi
      rw [hpoly P hP0]
      have h2 := sum_root_inversion hζ w 0 hi
      simp only [zero_add] at h2
      rw [← inv_smul_smul₀ hδK (w i), ← h2, smul_sum]
      refine sum_congr rfl fun r hr => ?_
      rw [mem_range] at hr
      have e : P (r : ℤ) = (t (-(r : ℤ)))⁻¹ •
        ((L ^ (-(r : ℤ)) : ((W →L[K] V) →L[K] (W →L[K] V))ˣ) :
          (W →L[K] V) →L[K] (W →L[K] V))
          ((δ : K)⁻¹ • ∑ j ∈ range δ, ((ζ ^ ((j : ℤ) * -(r : ℤ)) : Kˣ) : K) • w j) :=
        if_pos ⟨by omega, by omega⟩
      rw [e, smul_smul (t _), mul_inv_cancel₀ (ht0 _), one_smul, hinv, smul_comm]
    refine ⟨P, ⟨hP0, hPv⟩, ?_⟩
    rintro U' ⟨hU'0, hU'⟩
    funext n
    by_cases hn : 0 ≤ n ∧ n < (δ : ℤ)
    · obtain ⟨r, rfl⟩ := Int.eq_ofNat_of_zero_le hn.1
      have hr : r ∈ range δ := by rw [mem_range]; omega
      have h2 := smul_eq_zero_of_sum_root hζ.inv
        (fun r : ℕ => ((L ^ (r : ℤ) : ((W →L[K] V) →L[K] (W →L[K] V))ˣ) :
          (W →L[K] V) →L[K] (W →L[K] V)) (t (-r) • (U' r - P r))) 0 (fun j hj => by
          have h3 : ∀ x : ℕ, ((ζ⁻¹ ^ ((x : ℤ) * -(0 + (j : ℤ))) : Kˣ) : K)
              = ((ζ ^ ((j : ℤ) * x) : Kˣ) : K) := by
            intro x; rw [inv_zpow', zero_add]; congr 2; ring
          have h4 := hU' j hj
          rw [← hPv j hj, hpoly U' hU'0, hpoly P hP0] at h4
          simp only [h3, smul_sub, map_sub, sum_sub_distrib]
          exact sub_eq_zero.2 h4) hr
      have h5 := (eq_zero_or_eq_zero_of_smul_eq_zero h2).resolve_left hδK
      have h6 := congrArg ((L ^ (-(r : ℤ)) : ((W →L[K] V) →L[K] (W →L[K] V))ˣ) :
          (W →L[K] V) →L[K] (W →L[K] V)) h5
      rw [map_zero, ← ContinuousLinearMap.mul_apply, ← Units.val_mul, ← zpow_add, neg_add_cancel,
        zpow_zero, Units.val_one, ContinuousLinearMap.one_apply] at h6
      exact sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero h6).resolve_left (ht0 _))
    · rw [hU'0 n hn, hP0 n hn]

end MathlibExt.QBorelLevel
