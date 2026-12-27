import Mathlib.RingTheory.PowerSeries.Binomial
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Which ladder variable detects bar-evenness

Bean `qou-zm9b`. The precision ladder is a product `∏_k (1 + c_k u^k)` with `u = b ℏ²`,
`ℏ = 1 − q⁻¹`, `b² = [3]/[2]²`. The claim under test: *a kernel has a clean ladder in integer powers
of `u` exactly when it is bar-even.*

**Precise form.** Work at `q = 1 + X` in `R⟦X⟧`. "Clean" means that the coefficients `c_k` are
constants, elements of `R`. With coefficients that may depend on `q` every kernel close to `1` has a
one-factor ladder (`exists_ladder_of_q_dependent`), so the claim would be empty. "Bar-even" has two
readings in the corpus: fixed by `q ↦ q⁻¹` (`IsBar`), and even in `X = q − 1` (`IsNeg`).

**The claim is false in both readings, in the strongest way.** A kernel that has a clean ladder in
`u` and is even is a constant (`const_of_bar_even_of_ladder_u`, `const_of_even_of_ladder_u`). The
reason is that `u` is not even itself: the bar involution sends `u` to `q² u`. Both directions fail
on kernels of the corpus:

* `1 − u²`, the N=2 factor, has a clean ladder in `u` and is not even (`one_sub_u_sq_not_even`);
  the same holds for every clean expansion `1 − u² + O(u³)` (`not_even_of_c2_shadow`);
* the kernel `[2](1 − h² α)` is bar-even and has no clean expansion in `u`
  (`kernelH_no_series_u`).

**The corrected statement.** `q·u` is bar-even, and it has the same double zero as `u`. A kernel is
bar-even exactly when it has a clean expansion in integer powers of `q·u`
(`bar_even_iff_series_qu`), and, if its value at `q = 1` is `1`, exactly when it has a clean ladder
in `q·u` (`bar_even_iff_ladder_qu`). The same holds with `q ℏ² = q + q⁻¹ − 2` in place of `q·u`
(`bar_even_iff_series_x`), and there no hypothesis on `b` is needed.

The general fact is `invariant_iff_isSeriesIn`: for an involution of `R⟦X⟧` that reverses `X` to
first order, the invariant series are the power series in any invariant `v = X² · unit`. The
hypotheses are met: both involutions exist (`exists_isBar`, `exists_isNeg`), and so does `b`
(`exists_isCoupling`).

Over a commutative ring in which `2` (or every positive integer) is a non-zero-divisor. No measured
value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.BarEvenLadderVariable

open PowerSeries

variable {R : Type*} [CommRing R]

/-! ## 1. Clean expansions and clean ladders -/

/-- `F = Σ_k f_k v^k` with constant coefficients `f_k ∈ R`, as a congruence modulo every `v^n`. -/
def IsSeriesIn (v F : R⟦X⟧) : Prop :=
  ∃ f : ℕ → R, ∀ n, v ^ n ∣ F - ∑ k ∈ Finset.range n, C (f k) * v ^ k

/-- `F = ∏_{k ≥ 1} (1 + c_k v^k)` with constant coefficients `c_k ∈ R`, as a congruence modulo every
`v^n`. -/
def IsLadderIn (v F : R⟦X⟧) : Prop :=
  ∃ c : ℕ → R, ∀ n, v ^ (n + 1) ∣ F - ∏ k ∈ Finset.range n, (1 + C (c (k + 1)) * v ^ (k + 1))

section Ladder

open Polynomial in
/-- Replacing the variable of a polynomial by `v`. -/
noncomputable def evalAt (v : R⟦X⟧) : R[X] →+* R⟦X⟧ :=
  Polynomial.eval₂RingHom (PowerSeries.C (R := R)) v

theorem evalAt_X (v : R⟦X⟧) : evalAt v Polynomial.X = v := by simp [evalAt]
theorem evalAt_C (v : R⟦X⟧) (a : R) : evalAt v (Polynomial.C a) = C a := by simp [evalAt]

/-- The first `n` factors of a ladder, as a polynomial. -/
noncomputable def ladderPoly (c : ℕ → R) (n : ℕ) : Polynomial R :=
  ∏ k ∈ Finset.range n, (1 + Polynomial.C (c (k + 1)) * Polynomial.X ^ (k + 1))

/-- The first `n` terms of an expansion, as a polynomial. -/
noncomputable def seriesPoly (f : ℕ → R) (n : ℕ) : Polynomial R :=
  ∑ k ∈ Finset.range n, Polynomial.C (f k) * Polynomial.X ^ k

theorem evalAt_ladderPoly (v : R⟦X⟧) (c : ℕ → R) (n : ℕ) : evalAt v (ladderPoly c n) =
    ∏ k ∈ Finset.range n, (1 + C (c (k + 1)) * v ^ (k + 1)) := by
  simp [ladderPoly, map_prod, evalAt_X, evalAt_C]

theorem evalAt_seriesPoly (v : R⟦X⟧) (f : ℕ → R) (n : ℕ) : evalAt v (seriesPoly f n) =
    ∑ k ∈ Finset.range n, C (f k) * v ^ k := by
  simp [seriesPoly, map_sum, evalAt_X, evalAt_C]

theorem coeff_seriesPoly (f : ℕ → R) (n k : ℕ) :
    (seriesPoly f n).coeff k = if k < n then f k else 0 := by
  simp [seriesPoly, Polynomial.finset_sum_coeff, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow]

theorem ladderPoly_succ (c : ℕ → R) (n : ℕ) : ladderPoly c (n + 1) =
    ladderPoly c n + Polynomial.X ^ (n + 1) * (Polynomial.C (c (n + 1)) * ladderPoly c n) := by
  rw [ladderPoly, Finset.prod_range_succ, ← ladderPoly]; ring

theorem ladderPoly_coeff_zero (c : ℕ → R) (n : ℕ) : (ladderPoly c n).coeff 0 = 1 := by
  induction n with
  | zero => simp [ladderPoly]
  | succ n ih => rw [ladderPoly_succ, Polynomial.coeff_add, ih]; simp

theorem ladderPoly_coeff_succ (c : ℕ → R) (n : ℕ) :
    (ladderPoly c (n + 1)).coeff (n + 1) = (ladderPoly c n).coeff (n + 1) + c (n + 1) := by
  rw [ladderPoly_succ, Polynomial.coeff_add, Polynomial.coeff_X_pow_mul', if_pos le_rfl,
    Nat.sub_self,
    Polynomial.coeff_C_mul, ladderPoly_coeff_zero, mul_one]

theorem ladderPoly_coeff_stable (c : ℕ → R) {n m k : ℕ} (hk : k ≤ n) (h : n ≤ m) :
    (ladderPoly c m).coeff k = (ladderPoly c n).coeff k := by
  induction m, h using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    rw [ladderPoly_succ, Polynomial.coeff_add, Polynomial.coeff_X_pow_mul',
      if_neg (by omega), add_zero, ih]

/-- The coefficients of the ladder that has a given expansion, one at a time. -/
noncomputable def ladderState (f : ℕ → R) : ℕ → Polynomial R
  | 0 => 1
  | n + 1 => ladderState f n + Polynomial.X ^ (n + 1) *
      (Polynomial.C (f (n + 1) - (ladderState f n).coeff (n + 1)) * ladderState f n)

theorem exists_ladder_coeff (f : ℕ → R) (h0 : f 0 = 1) :
    ∃ c : ℕ → R, ∀ n k, k ≤ n → (ladderPoly c n).coeff k = f k := by
  let c : ℕ → R := fun
    | 0 => 0
    | n + 1 => f (n + 1) - (ladderState f n).coeff (n + 1)
  have hc : ∀ n, ladderPoly c n = ladderState f n := by
    intro n
    induction n with
    | zero => simp [ladderPoly, ladderState]
    | succ n ih => rw [ladderPoly_succ, ih]; rfl
  refine ⟨c, fun n => ?_⟩
  induction n with
  | zero => intro k hk; rw [Nat.le_zero.1 hk, ladderPoly_coeff_zero, h0]
  | succ n ih =>
    intro k hk
    rcases Nat.lt_or_ge n k with h | h
    · obtain rfl : k = n + 1 := by omega
      rw [ladderPoly_coeff_succ, hc]
      change _ + (f (n + 1) - _) = _
      ring
    · rw [ladderPoly_coeff_stable c h (Nat.le_succ n), ih k h]

theorem dvd_evalAt_sub (v : R⟦X⟧) {P Q : Polynomial R} {n : ℕ}
    (h : ∀ k < n, P.coeff k = Q.coeff k) : v ^ n ∣ evalAt v P - evalAt v Q := by
  have : Polynomial.X ^ n ∣ P - Q := by
    rw [Polynomial.X_pow_dvd_iff]
    intro k hk
    rw [Polynomial.coeff_sub, h k hk, sub_self]
  have := map_dvd (evalAt v) this
  rwa [map_pow, evalAt_X, map_sub] at this

/-- **A clean ladder is the same as a clean expansion with constant term `1`.** -/
theorem isLadderIn_iff (v F : R⟦X⟧) : IsLadderIn v F ↔
    ∃ f : ℕ → R, f 0 = 1 ∧ ∀ n, v ^ n ∣ F - ∑ k ∈ Finset.range n, C (f k) * v ^ k := by
  constructor
  · rintro ⟨c, hc⟩
    refine ⟨fun k => (ladderPoly c k).coeff k, ladderPoly_coeff_zero c 0, fun n => ?_⟩
    have h1 := (pow_dvd_pow v (Nat.le_succ n)).trans (hc n)
    rw [← evalAt_ladderPoly] at h1
    have h2 : v ^ n ∣ evalAt v (ladderPoly c n)
        - evalAt v (seriesPoly (fun k => (ladderPoly c k).coeff k) n) :=
      dvd_evalAt_sub v fun k hk => by
        rw [coeff_seriesPoly, if_pos hk, ladderPoly_coeff_stable c le_rfl hk.le]
    rw [← evalAt_seriesPoly]
    simpa using dvd_add h1 h2
  · rintro ⟨f, h0, hf⟩
    obtain ⟨c, hc⟩ := exists_ladder_coeff f h0
    refine ⟨c, fun n => ?_⟩
    have h1 := hf (n + 1)
    rw [← evalAt_seriesPoly] at h1
    have h2 : v ^ (n + 1) ∣ evalAt v (seriesPoly f (n + 1)) - evalAt v (ladderPoly c n) :=
      dvd_evalAt_sub v fun k hk => by
        rw [coeff_seriesPoly, if_pos hk, hc n k (by omega)]
    rw [← evalAt_ladderPoly]
    simpa using dvd_add h1 h2

theorem IsLadderIn.isSeriesIn {v F : R⟦X⟧} (h : IsLadderIn v F) : IsSeriesIn v F := by
  obtain ⟨f, -, hf⟩ := (isLadderIn_iff v F).1 h
  exact ⟨f, hf⟩

end Ladder

/-- **If the coefficients may depend on `q`, "clean" says nothing**: every `F ≡ 1` modulo `v` is the
one-factor ladder `1 + c v` with `c ∈ R⟦X⟧`. -/
theorem exists_ladder_of_q_dependent {v F : R⟦X⟧} (h : v ∣ F - 1) : ∃ c : R⟦X⟧, F = 1 + c * v := by
  obtain ⟨c, hc⟩ := h
  exact ⟨c, by linear_combination hc⟩

/-! ## 2. Involutions that reverse `X` to first order -/

/-- `φ` reverses `X` to first order. -/
def Reverses (φ : R⟦X⟧ →ₐ[R] R⟦X⟧) : Prop := constantCoeff (φ X) = 0 ∧ coeff 1 (φ X) = -1

theorem eq_jet (G : R⟦X⟧) : ∃ H, G = C (constantCoeff G) + C (coeff 1 G) * X + X ^ 2 * H := by
  have : X ^ 2 ∣ G - (C (constantCoeff G) + C (coeff 1 G) * X) := by
    rw [X_pow_dvd_iff]
    intro m hm
    interval_cases m <;> simp
  obtain ⟨H, hH⟩ := this
  exact ⟨H, by linear_combination hH⟩

section Phi
variable {φ : R⟦X⟧ →ₐ[R] R⟦X⟧}

theorem map_C' (a : R) : φ (C a) = C a := φ.commutes a

theorem Reverses.jet (hφ : Reverses φ) (G : R⟦X⟧) :
    constantCoeff (φ G) = constantCoeff G ∧ coeff 1 (φ G) = -coeff 1 G := by
  obtain ⟨H, hH⟩ := eq_jet G
  obtain ⟨K, hK⟩ := eq_jet (φ X)
  rw [hφ.1, hφ.2] at hK
  have e : φ G = C (constantCoeff G) + C (coeff 1 G) * φ X + φ X ^ 2 * φ H := by
    conv_lhs => rw [hH]
    simp [map_C']
  have hX : φ X = X * (-1 + X * K) := by rw [hK]; simp; ring
  have e' : φ G = C (constantCoeff G) + X * (C (coeff 1 G) * (-1 + X * K)
      + X * ((-1 + X * K) ^ 2 * φ H)) := by rw [e, hX]; ring
  constructor
  · rw [e']; simp
  · rw [e', map_add, ← zero_add 1, coeff_succ_X_mul]; simp

theorem X_sq_mul_regular {y : R⟦X⟧} (hy : IsUnit y) {G H : R⟦X⟧}
    (h : X ^ 2 * y * G = X ^ 2 * y * H) : G = H := by
  have h1 : y * G = y * H := by
    refine PowerSeries.ext fun n => ?_
    have := congrArg (coeff (n + 2)) h
    rwa [mul_assoc, mul_assoc, coeff_X_pow_mul, coeff_X_pow_mul] at this
  exact hy.mul_left_cancel h1

/-- One step: an invariant series is a constant plus `v` times an invariant series. -/
theorem Reverses.step (hφ : Reverses φ) (h2 : IsLeftRegular (2 : R)) {v y G : R⟦X⟧}
    (hv : v = X ^ 2 * y) (hy : IsUnit y) (hφv : φ v = v) (hG : φ G = G) :
    ∃ G', φ G' = G' ∧ G = C (constantCoeff G) + v * G' := by
  have h1 : coeff 1 G = 0 := h2 (by
    have := (hφ.jet G).2
    rw [hG] at this
    change 2 * _ = 2 * _
    linear_combination this)
  obtain ⟨H, hH⟩ := eq_jet G
  obtain ⟨z, hz⟩ := hy.exists_right_inv
  have e : G = C (constantCoeff G) + v * (z * H) := by
    conv_lhs => rw [hH, h1]
    rw [hv, map_zero]
    linear_combination (-(X ^ 2 * H)) * hz
  refine ⟨z * H, ?_, e⟩
  have e2 := congrArg φ e
  rw [hG, map_add, map_C', map_mul, hφv] at e2
  refine (X_sq_mul_regular hy ?_)
  rw [← hv]
  linear_combination e - e2

/-- `X^n` divides `v^n` when `v = X² y`. -/
theorem X_pow_dvd_pow {v y : R⟦X⟧} (hv : v = X ^ 2 * y) (n : ℕ) : X ^ n ∣ v ^ n := by
  rw [hv, show X ^ 2 * y = X * (X * y) by ring]
  exact pow_dvd_pow_of_dvd (dvd_mul_right _ _) n

theorem eq_of_forall_dvd {F G : R⟦X⟧} (h : ∀ n, X ^ n ∣ F - G) : F = G := by
  refine PowerSeries.ext fun n => ?_
  have := X_pow_dvd_iff.1 (h (n + 1)) n (Nat.lt_succ_self n)
  rwa [map_sub, sub_eq_zero] at this

/-- **Invariant series are the power series in an invariant variable.** Let `φ` reverse `X` to first
order and fix `v = X² · unit`. Then `φ F = F` exactly when `F` has an expansion in integer powers of
`v` with constant coefficients. -/
theorem invariant_iff_isSeriesIn (hφ : Reverses φ) (h2 : IsLeftRegular (2 : R)) {v y : R⟦X⟧}
    (hv : v = X ^ 2 * y) (hy : IsUnit y) (hφv : φ v = v) (F : R⟦X⟧) :
    φ F = F ↔ IsSeriesIn v F := by
  constructor
  · intro hF
    choose! g hg using fun (G : R⟦X⟧) (hG : φ G = G) => hφ.step h2 hv hy hφv hG
    let G : ℕ → R⟦X⟧ := fun n => Nat.rec F (fun _ H => g H) n
    have hinv : ∀ n, φ (G n) = G n := fun n => by
      induction n with
      | zero => exact hF
      | succ n ih => exact (hg _ ih).1
    refine ⟨fun k => constantCoeff (G k), fun n => ⟨G n, ?_⟩⟩
    induction n with
    | zero => simp [G]
    | succ n ih =>
      have hs := (hg _ (hinv n)).2
      rw [Finset.sum_range_succ, pow_succ]
      change _ = v ^ n * v * g (G n)
      linear_combination ih + v ^ n * hs
  · rintro ⟨f, hf⟩
    refine eq_of_forall_dvd fun n => (X_pow_dvd_pow hv n).trans ?_
    have h1 := map_dvd φ (hf n)
    simp only [map_pow, hφv, map_sub, map_sum, map_mul, map_C'] at h1
    simpa using dvd_sub h1 (hf n)

/-- **Two variables cannot both be clean.** Let `φ` send `v = X² y` to `X² y'`, where `y'` and `y`
agree at `X = 0` and differ to first order there. Then a series in `v` with constant coefficients
that `φ` fixes is a constant. -/
theorem const_of_invariant_of_isSeriesIn {v y y' F : R⟦X⟧} (hv : v = X ^ 2 * y)
    (hφv : φ v = X ^ 2 * y') (h0 : constantCoeff y' = constantCoeff y)
    (hreg : ∀ k : ℕ, k ≠ 0 →
      IsLeftRegular ((k : R) * constantCoeff y ^ (k - 1) * (coeff 1 y' - coeff 1 y)))
    (hF : φ F = F) (hs : IsSeriesIn v F) : F = C (constantCoeff F) := by
  obtain ⟨f, hf⟩ := hs
  have hzero : ∀ k, k ≠ 0 → f k = 0 := by
    intro k
    induction k using Nat.strong_induction_on with
    | _ k ih =>
      intro hk
      have hsum : ∑ i ∈ Finset.range (k + 1), C (f i) * v ^ i = C (f 0) + C (f k) * v ^ k := by
        rw [Finset.sum_range_succ]
        congr 1
        rw [Finset.sum_eq_single 0 (fun i hi hi0 => by
          rw [ih i (Finset.mem_range.1 hi) hi0, map_zero, zero_mul])
          (fun h => absurd (Finset.mem_range.2 (Nat.pos_of_ne_zero hk)) h), pow_zero, mul_one]
      obtain ⟨E, hE⟩ := hf (k + 1)
      rw [hsum] at hE
      have hE' := congrArg φ hE
      simp only [map_sub, map_add, map_mul, map_pow, map_C', hF, hφv] at hE'
      rw [hv] at hE
      have h1 : X ^ (2 * k) * (C (f k) * (y' ^ k - y ^ k))
          = X ^ (2 * k) * (X ^ 2 * (y ^ (k + 1) * E - y' ^ (k + 1) * φ E)) := by
        linear_combination hE - hE'
      have h2 : C (f k) * (y' ^ k - y ^ k) = X ^ 2 * (y ^ (k + 1) * E - y' ^ (k + 1) * φ E) := by
        refine PowerSeries.ext fun n => ?_
        have := congrArg (coeff (n + 2 * k)) h1
        rwa [coeff_X_pow_mul, coeff_X_pow_mul] at this
      have hpow : ∀ (z : R⟦X⟧) (m : ℕ),
          coeff 1 (z ^ m) = (m : R) * constantCoeff z ^ (m - 1) * coeff 1 z := by
        intro z m
        have := coeff_one_pow m z
        simpa [mul_comm, mul_left_comm, mul_assoc] using this
      have h3 := congrArg (coeff 1) h2
      rw [coeff_C_mul, map_sub, hpow, hpow, h0, coeff_X_pow_mul', if_neg (by norm_num)] at h3
      refine hreg k hk ?_
      change _ * f k = _ * 0
      linear_combination h3
  have hF0 : F = C (f 0) := by
    refine eq_of_forall_dvd fun n => ?_
    have h1 := (pow_dvd_pow X (Nat.le_succ n)).trans ((X_pow_dvd_pow hv (n + 1)).trans (hf (n + 1)))
    rwa [Finset.sum_range_succ', Finset.sum_eq_zero (fun i _ => by
      rw [hzero _ (Nat.succ_ne_zero i), map_zero, zero_mul]), zero_add, pow_zero, mul_one] at h1
  conv_lhs => rw [hF0]
  rw [hF0]; simp

end Phi

/-! ## 3. The two readings of "even", and the ladder variable -/

/-- The variable `q = 1 + X`. -/
noncomputable def qS : R⟦X⟧ := 1 + X
/-- `q⁻¹`. -/
noncomputable def qiS : R⟦X⟧ := invOfUnit (1 + X) 1

theorem q_mul_qi : (qS : R⟦X⟧) * qiS = 1 := mul_invOfUnit _ _ (by simp [qS])

theorem qi_isUnit : IsUnit (qiS : R⟦X⟧) :=
  ⟨⟨qiS, qS, by rw [mul_comm]; exact q_mul_qi, q_mul_qi⟩, rfl⟩

theorem qi_jet : constantCoeff (qiS : R⟦X⟧) = 1 ∧ coeff 1 (qiS : R⟦X⟧) = -1 := by
  obtain ⟨H, hH⟩ := eq_jet (qiS : R⟦X⟧)
  have h := q_mul_qi (R := R)
  rw [hH, qS] at h
  have e : (1 + X) * (C (constantCoeff (qiS : R⟦X⟧)) + C (coeff 1 (qiS : R⟦X⟧)) * X + X ^ 2 * H)
      = C (constantCoeff (qiS : R⟦X⟧)) + X * (C (constantCoeff (qiS : R⟦X⟧))
        + C (coeff 1 (qiS : R⟦X⟧)) + X * (C (coeff 1 (qiS : R⟦X⟧)) + H + X * H)) := by ring
  rw [e] at h
  have h0 := congrArg constantCoeff h
  have h1 := congrArg (coeff 1) h
  rw [map_add, ← zero_add 1, coeff_succ_X_mul] at h1
  simp [coeff_one] at h0 h1
  exact ⟨h0, by rw [h0] at h1; linear_combination h1⟩

/-- The bar involution `q ↦ q⁻¹`, characterised by `φ(q) q = 1`. -/
def IsBar (φ : R⟦X⟧ →ₐ[R] R⟦X⟧) : Prop := φ qS * qS = 1
/-- The reflection `q − 1 ↦ −(q − 1)`. -/
def IsNeg (φ : R⟦X⟧ →ₐ[R] R⟦X⟧) : Prop := φ X = -X

/-- The bar involution exists. -/
theorem exists_isBar : ∃ φ : R⟦X⟧ →ₐ[R] R⟦X⟧, IsBar φ := by
  have h : HasSubst (qiS - 1 : R⟦X⟧) :=
    HasSubst.of_constantCoeff_zero' (by rw [map_sub, qi_jet.1, map_one, sub_self])
  refine ⟨substAlgHom h, ?_⟩
  have : substAlgHom h (X : R⟦X⟧) = qiS - 1 := substAlgHom_X h
  rw [IsBar, qS, map_add, map_one, this]
  have hq := q_mul_qi (R := R); rw [qS] at hq
  linear_combination hq

/-- The reflection exists. -/
theorem exists_isNeg : ∃ φ : R⟦X⟧ →ₐ[R] R⟦X⟧, IsNeg φ := by
  have h : HasSubst (-X : R⟦X⟧) := HasSubst.of_constantCoeff_zero' (by simp)
  exact ⟨substAlgHom h, substAlgHom_X h⟩

/-- `ℏ = 1 − q⁻¹`. -/
noncomputable def hbarS : R⟦X⟧ := 1 - qiS
/-- `[2] = q + q⁻¹`. -/
noncomputable def twoS : R⟦X⟧ := qS + qiS
/-- The ladder variable `u = b ℏ²`. -/
noncomputable def uS (b : R⟦X⟧) : R⟦X⟧ := b * hbarS ^ 2
/-- `b` is the coupling: `b² [2]² = [3]`. -/
def IsCoupling (b : R⟦X⟧) : Prop := b ^ 2 * twoS ^ 2 = qS ^ 2 + 1 + qiS ^ 2

theorem hbar_eq : (hbarS : R⟦X⟧) = X * qiS := by
  have := q_mul_qi (R := R); rw [qS] at this
  rw [hbarS]; linear_combination -this

theorem u_eq (b : R⟦X⟧) : uS b = X ^ 2 * (b * qiS ^ 2) := by rw [uS, hbar_eq]; ring

section Readings
variable {φ : R⟦X⟧ →ₐ[R] R⟦X⟧}

theorem IsBar.map_q (h : IsBar φ) : φ qS = qiS := by
  have h1 : φ qS * qS = 1 := h
  linear_combination qiS * h1 - φ qS * q_mul_qi (R := R)

theorem IsBar.map_qi (h : IsBar φ) : φ qiS = qS := by
  have h1 := congrArg φ (q_mul_qi (R := R))
  rw [map_mul, map_one, h.map_q] at h1
  linear_combination qS * h1 - φ qiS * q_mul_qi (R := R)

theorem IsBar.map_X (h : IsBar φ) : φ X = qiS - 1 := by
  have := h.map_q; rw [qS, map_add, map_one] at this
  linear_combination this

theorem IsBar.reverses (h : IsBar φ) : Reverses φ := by
  rw [Reverses, h.map_X]; simp [qi_jet.1, qi_jet.2, coeff_one]

theorem IsNeg.reverses (h : IsNeg φ) : Reverses φ := by
  rw [IsNeg] at h; rw [Reverses, h]; simp

theorem IsBar.map_two (h : IsBar φ) : φ twoS = twoS := by
  rw [twoS, map_add, h.map_q, h.map_qi, add_comm]

/-- `q ℏ² = q + q⁻¹ − 2` is bar-even. -/
theorem x_eq : (qS : R⟦X⟧) * hbarS ^ 2 = twoS - 2 := by
  rw [hbarS, twoS]; linear_combination (qiS - 2) * q_mul_qi (R := R)

/-- **The corrected statement, without `b`.** A series is bar-even exactly when it has a clean
expansion in integer powers of `q ℏ² = q + q⁻¹ − 2`. -/
theorem bar_even_iff_series_x (h : IsBar φ) (h2 : IsLeftRegular (2 : R)) (F : R⟦X⟧) :
    φ F = F ↔ IsSeriesIn (qS * hbarS ^ 2) F := by
  refine invariant_iff_isSeriesIn h.reverses h2 (y := qiS) ?_ ?_ ?_ F
  · rw [hbar_eq]; linear_combination X ^ 2 * qiS * q_mul_qi (R := R)
  · exact qi_isUnit
  · rw [x_eq, map_sub, h.map_two, map_ofNat]

end Readings

/-! ## 4. The coupling `b` -/

theorem coeff_n_X_pow_mul (n : ℕ) (K : R⟦X⟧) : coeff n (X ^ n * K) = constantCoeff K := by
  have := coeff_X_pow_mul K n 0
  rwa [Nat.zero_add, coeff_zero_eq_constantCoeff_apply] at this

/-- A series whose constant term is a non-zero-divisor is one. -/
theorem regular_of_constantCoeff {a G H : R⟦X⟧} (ha : IsLeftRegular (constantCoeff a))
    (h : a * G = a * H) : G = H := by
  have key : ∀ n, coeff n (G - H) = 0 := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      have h0 : a * (G - H) = 0 := by linear_combination h
      have h1 : X ^ n ∣ G - H := X_pow_dvd_iff.2 ih
      obtain ⟨K, hK⟩ := h1
      have h2 := congrArg (coeff n) h0
      rw [hK, show a * (X ^ n * K) = X ^ n * (a * K) by ring, coeff_n_X_pow_mul,
        map_mul, map_zero] at h2
      rw [hK, coeff_n_X_pow_mul]
      exact ha (by change _ * _ = _ * _; rw [h2, mul_zero])
  exact sub_eq_zero.1 (PowerSeries.ext fun n => by rw [key n, map_zero])

section Coupling
variable {b : R⟦X⟧}

theorem two_jet : constantCoeff (twoS : R⟦X⟧) = 2 ∧ coeff 1 (twoS : R⟦X⟧) = 0 := by
  rw [twoS, qS]
  constructor
  · rw [map_add, qi_jet.1, map_add, map_one, constantCoeff_X]; norm_num
  · rw [map_add, qi_jet.2]; simp [coeff_one]

/-- **The coupling exists.** Over a `ℚ`-algebra with an element `β` such that
`4 β² = 3`, some series
`b` with `b(1) = β` satisfies `b² [2]² = [3]`, so the theorems of this section are not vacuous. -/
theorem exists_isCoupling {A : Type*} [CommRing A] [Algebra ℚ A] (β : A) (hβ : 4 * β ^ 2 = 3) :
    ∃ b : A⟦X⟧, IsCoupling b ∧ constantCoeff b = β := by
  obtain ⟨t, ht⟩ : ∃ t : A, t * 4 = 1 := ⟨algebraMap ℚ A (1 / 4), by
    rw [← map_ofNat (algebraMap ℚ A) 4, ← map_mul]; norm_num⟩
  obtain ⟨w, hw⟩ : ∃ w : A, w * 3 = 4 := ⟨algebraMap ℚ A (4 / 3), by
    rw [← map_ofNat (algebraMap ℚ A) 3, ← map_mul, ← map_ofNat (algebraMap ℚ A) 4]; norm_num⟩
  have hc2 : constantCoeff ((twoS : A⟦X⟧) ^ 2) = 4 := by rw [map_pow, two_jet.1]; norm_num
  have hinv : (twoS : A⟦X⟧) ^ 2 * invOfUnit (twoS ^ 2) ⟨4, t, by linear_combination ht, ht⟩ = 1 :=
    mul_invOfUnit _ _ hc2
  set I : A⟦X⟧ := invOfUnit (twoS ^ 2) ⟨4, t, by linear_combination ht, ht⟩ with hI
  have hI0 : 4 * constantCoeff I = 1 := by
    have := congrArg constantCoeff hinv
    rwa [map_mul, hc2, map_one] at this
  set T : A⟦X⟧ := qS ^ 2 + 1 + qiS ^ 2 with hT
  have hT0 : constantCoeff T = 3 := by
    rw [hT, map_add, map_add, map_pow, map_pow, qi_jet.1]; simp [qS]; norm_num
  have ha : constantCoeff (C w * T * I - 1) = 0 := by
    rw [map_sub, map_mul, map_mul, hT0, map_one, constantCoeff_C]
    linear_combination constantCoeff I * hw + hI0
  have hs := HasSubst.of_constantCoeff_zero' ha
  have hS : (binomialSeries A (1 / 2 : ℚ)) ^ 2 = 1 + X := by
    rw [sq, ← binomialSeries_add]
    have := binomialSeries_nat (R := ℚ) (A := A) 1
    rw [pow_one] at this
    rw [← this]; norm_num
  have hS2 := congrArg (substAlgHom hs) hS
  rw [map_pow, map_add, map_one, substAlgHom_X] at hS2
  have hS0 : constantCoeff (substAlgHom hs (binomialSeries A (1 / 2 : ℚ))) = 1 := by
    have hd : (X : A⟦X⟧) ∣ binomialSeries A (1 / 2 : ℚ) - 1 := by
      rw [X_dvd_iff, map_sub, binomialSeries_constantCoeff, map_one, sub_self]
    obtain ⟨G, hG⟩ := hd
    have h1 := congrArg (fun F => constantCoeff (substAlgHom hs F)) hG
    simp only [map_mul, map_sub, map_one, substAlgHom_X] at h1
    simp only [map_mul, map_sub, map_one] at ha
    rw [ha, zero_mul] at h1
    linear_combination h1
  have hwβ : w * β ^ 2 = 1 := by linear_combination t * w * hβ - w * β ^ 2 * ht + t * hw + ht
  have hwC : C w * C β ^ 2 = (1 : A⟦X⟧) := by rw [← map_pow, ← map_mul, hwβ, map_one]
  refine ⟨C β * substAlgHom hs (binomialSeries A (1 / 2 : ℚ)), ?_, by
    rw [map_mul, hS0, constantCoeff_C, mul_one]⟩
  change (C β * substAlgHom hs (binomialSeries A (1 / 2 : ℚ))) ^ 2 * twoS ^ 2 = T
  rw [mul_pow, hS2]
  linear_combination T * I * twoS ^ 2 * hwC + T * hinv

theorem IsCoupling.at_one (hb : IsCoupling b) : 4 * constantCoeff b ^ 2 = 3 := by
  have := congrArg constantCoeff hb
  rw [map_mul, map_pow, map_pow, two_jet.1, map_add, map_add, map_pow, map_pow, qi_jet.1] at this
  simp [qS] at this
  linear_combination this

theorem IsCoupling.regular (hb : IsCoupling b) (h3 : IsLeftRegular (3 : R)) :
    IsLeftRegular (constantCoeff b) := by
  intro x y h
  apply h3
  change _ * x = _ * y
  have h' : constantCoeff b * x = constantCoeff b * y := h
  linear_combination 4 * constantCoeff b * h' - (x - y) * hb.at_one

theorem coeff_one_X_mul' (K : R⟦X⟧) : coeff 1 (X * K) = constantCoeff K := by
  have := coeff_n_X_pow_mul 1 K
  rwa [pow_one] at this

/-- The coupling is bar-even. -/
theorem IsCoupling.bar (hb : IsCoupling b) (h2 : IsLeftRegular (2 : R)) (h3 : IsLeftRegular (3 : R))
    {φ : R⟦X⟧ →ₐ[R] R⟦X⟧} (h : IsBar φ) : φ b = b := by
  have h1 := congrArg φ hb
  simp only [map_mul, map_pow, map_add, map_one, h.map_two, h.map_q, h.map_qi] at h1
  have hs : IsLeftRegular (constantCoeff ((twoS : R⟦X⟧) ^ 2)) := by
    rw [map_pow, two_jet.1]; exact h2.pow 2
  have e : φ b ^ 2 = b ^ 2 := regular_of_constantCoeff hs (by
    have hb' : b ^ 2 * twoS ^ 2 = qS ^ 2 + 1 + qiS ^ 2 := hb
    linear_combination h1 - hb')
  have hc : constantCoeff (φ b + b) = 2 * constantCoeff b := by
    rw [map_add, (h.reverses.jet b).1]; ring
  refine regular_of_constantCoeff (a := φ b + b) ?_ (by linear_combination e)
  rw [hc]; exact h2.mul (hb.regular h3)

theorem IsCoupling.coeff_one (hb : IsCoupling b) (h2 : IsLeftRegular (2 : R))
    (h3 : IsLeftRegular (3 : R)) : coeff 1 b = 0 := by
  obtain ⟨φ, hφ⟩ := exists_isBar (R := R)
  have := (hφ.reverses.jet b).2
  rw [hb.bar h2 h3 hφ] at this
  exact h2 (by change _ * _ = _ * _; linear_combination this)

theorem u_unit_jet (hb : IsCoupling b) (h2 : IsLeftRegular (2 : R)) (h3 : IsLeftRegular (3 : R)) :
    constantCoeff (b * qiS ^ 2) = constantCoeff b ∧
      coeff 1 (b * qiS ^ 2) = -2 * constantCoeff b := by
  constructor
  · rw [map_mul, map_pow, qi_jet.1]; ring
  · obtain ⟨H, hH⟩ := eq_jet b
    obtain ⟨K, hK⟩ := eq_jet (qiS : R⟦X⟧)
    rw [hb.coeff_one h2 h3, map_zero, zero_mul, add_zero] at hH
    rw [qi_jet.1, qi_jet.2, map_neg, map_one] at hK
    have e : b * qiS ^ 2 = C (constantCoeff b) + X * (-2 * C (constantCoeff b) + X *
        (C (constantCoeff b) * (1 + 2 * (1 - X) * K + X ^ 2 * K ^ 2)
          + H * (1 - X + X ^ 2 * K) ^ 2)) := by
      conv_lhs => rw [hH, hK]
      ring
    rw [e, map_add, coeff_one_X_mul']
    simp [map_ofNat]

variable (htf : ∀ n : ℕ, n ≠ 0 → IsLeftRegular (n : R))
include htf

theorem reg_two : IsLeftRegular (2 : R) := by simpa using htf 2 (by norm_num)
theorem reg_three : IsLeftRegular (3 : R) := by simpa using htf 3 (by norm_num)

/-- **First reading.** A kernel that is fixed by `q ↦ q⁻¹` and has a clean expansion in integer
powers of `u` is a constant. -/
theorem const_of_bar_even_of_series_u (hb : IsCoupling b) {φ : R⟦X⟧ →ₐ[R] R⟦X⟧} (h : IsBar φ)
    {F : R⟦X⟧} (hF : φ F = F) (hs : IsSeriesIn (uS b) F) : F = C (constantCoeff F) := by
  have h2 := reg_two htf
  have h3 := reg_three htf
  have hj := u_unit_jet hb h2 h3
  refine const_of_invariant_of_isSeriesIn (u_eq b) (y' := b) ?_ hj.1.symm (fun k hk => ?_) hF hs
  · rw [uS, map_mul, map_pow, hb.bar h2 h3 h, hbarS, map_sub, map_one, h.map_qi, qS]; ring
  · rw [hj.1, hj.2, hb.coeff_one h2 h3,
      show (0 : R) - -2 * constantCoeff b = 2 * constantCoeff b by ring]
    exact ((htf k hk).mul ((hb.regular h3).pow _)).mul (h2.mul (hb.regular h3))

/-- **Second reading.** A kernel that is even in `q − 1` and has a clean expansion in integer powers
of `u` is a constant. -/
theorem const_of_even_of_series_u (hb : IsCoupling b) {φ : R⟦X⟧ →ₐ[R] R⟦X⟧} (h : IsNeg φ)
    {F : R⟦X⟧} (hF : φ F = F) (hs : IsSeriesIn (uS b) F) : F = C (constantCoeff F) := by
  have h2 := reg_two htf
  have h3 := reg_three htf
  have hj := u_unit_jet hb h2 h3
  have hr := h.reverses.jet (b * qiS ^ 2)
  refine const_of_invariant_of_isSeriesIn (u_eq b) (y' := φ (b * qiS ^ 2)) ?_ hr.1 (fun k hk => ?_)
    hF hs
  · rw [u_eq, map_mul, map_pow, show φ X = -X from h]; ring
  · rw [hr.2, hj.1, hj.2, show - (-2 * constantCoeff b) - -2 * constantCoeff b
      = 2 * 2 * constantCoeff b by ring]
    exact ((htf k hk).mul ((hb.regular h3).pow _)).mul ((h2.mul h2).mul (hb.regular h3))

/-- The claim refuted, first reading: a bar-even kernel with a clean ladder in `u` is `1`. -/
theorem const_of_bar_even_of_ladder_u (hb : IsCoupling b) {φ : R⟦X⟧ →ₐ[R] R⟦X⟧} (h : IsBar φ)
    {F : R⟦X⟧} (hF : φ F = F) (hs : IsLadderIn (uS b) F) : F = C (constantCoeff F) :=
  const_of_bar_even_of_series_u htf hb h hF hs.isSeriesIn

/-- The claim refuted, second reading. -/
theorem const_of_even_of_ladder_u (hb : IsCoupling b) {φ : R⟦X⟧ →ₐ[R] R⟦X⟧} (h : IsNeg φ)
    {F : R⟦X⟧} (hF : φ F = F) (hs : IsLadderIn (uS b) F) : F = C (constantCoeff F) :=
  const_of_even_of_series_u htf hb h hF hs.isSeriesIn

omit htf in
/-- The N=2 factor `1 − u²` has a clean ladder, with `c₂ = −1` and every other `c_k = 0`. -/
theorem one_sub_sq_isLadderIn (v : R⟦X⟧) : IsLadderIn v (1 - v ^ 2) := by
  refine ⟨fun k => if k = 2 then -1 else 0, fun n => ?_⟩
  match n with
  | 0 => exact ⟨-v, by simp; ring⟩
  | 1 => exact ⟨-1, by simp⟩
  | m + 2 =>
    rw [Finset.prod_eq_single 1 (fun k _ hk => by simp [show k + 1 ≠ 2 by omega])
      (fun h => absurd (Finset.mem_range.2 (by omega)) h)]
    exact ⟨0, by simp; ring⟩

/-- **The `c₂ = −1` shadow is incompatible with evenness in `u`.** A kernel with a clean expansion
in
`u` that starts `1 − u² + O(u³)` is fixed neither by `q ↦ q⁻¹` nor by `q − 1 ↦ −(q − 1)`. -/
theorem not_even_of_c2_shadow [Nontrivial R] (hb : IsCoupling b) {φ : R⟦X⟧ →ₐ[R] R⟦X⟧}
    (h : IsBar φ ∨ IsNeg φ) {F E : R⟦X⟧} (hs : IsSeriesIn (uS b) F)
    (hE : F = 1 - uS b ^ 2 + uS b ^ 3 * E) : φ F ≠ F := by
  intro hF
  have hc : F = C (constantCoeff F) := h.elim
    (fun h => const_of_bar_even_of_series_u htf hb h hF hs)
    (fun h => const_of_even_of_series_u htf hb h hF hs)
  have hj := u_unit_jet hb (reg_two htf) (reg_three htf)
  have h1 := congrArg (coeff 4) hc
  rw [hE, u_eq, show 1 - (X ^ 2 * (b * qiS ^ 2)) ^ 2 + (X ^ 2 * (b * qiS ^ 2)) ^ 3 * E
      = 1 - X ^ 4 * ((b * qiS ^ 2) ^ 2 - X ^ 2 * ((b * qiS ^ 2) ^ 3 * E)) by ring, map_sub,
    coeff_n_X_pow_mul, map_sub, map_pow, hj.1, map_mul, map_pow, constantCoeff_X, coeff_C,
    if_neg (by norm_num), PowerSeries.coeff_one, if_neg (by norm_num)] at h1
  have hβ := (hb.regular (reg_three htf)).pow 2
  exact one_ne_zero (hβ (by change _ * (1 : R) = _ * 0; linear_combination -h1))

/-- **Clean, not even.** The N=2 factor `1 − u²` is fixed neither by `q ↦ q⁻¹` nor by
`q − 1 ↦ −(q − 1)`, although it has a clean ladder in `u`. -/
theorem one_sub_u_sq_not_even [Nontrivial R] (hb : IsCoupling b) {φ : R⟦X⟧ →ₐ[R] R⟦X⟧}
    (h : IsBar φ ∨ IsNeg φ) : φ (1 - uS b ^ 2) ≠ 1 - uS b ^ 2 :=
  not_even_of_c2_shadow htf hb h (one_sub_sq_isLadderIn (uS b)).isSeriesIn (E := 0) (by ring)

/-- **Bar-even, not clean.** The kernel `[2](1 − h² α)`, `h = q − q⁻¹`, is bar-even and has no
expansion in integer powers of `u` with constant coefficients, whatever `α`. -/
theorem kernelH_no_series_u [Nontrivial R] (hb : IsCoupling b) (α : R) {φ : R⟦X⟧ →ₐ[R] R⟦X⟧}
    (h : IsBar φ) : φ (twoS * (1 - (qS - qiS) ^ 2 * C α)) = twoS * (1 - (qS - qiS) ^ 2 * C α) ∧
      ¬ IsSeriesIn (uS b) (twoS * (1 - (qS - qiS) ^ 2 * C α)) := by
  have hF : φ (twoS * (1 - (qS - qiS) ^ 2 * C α)) = twoS * (1 - (qS - qiS) ^ 2 * C α) := by
    simp only [map_mul, map_sub, map_one, map_pow, h.map_two, h.map_q, h.map_qi, map_C']; ring
  refine ⟨hF, fun hs => ?_⟩
  have hc := const_of_bar_even_of_series_u htf hb h hF hs
  have h0 : constantCoeff (twoS * (1 - (qS - qiS) ^ 2 * C α)) = (2 : R) := by
    rw [map_mul, two_jet.1, map_sub, map_mul, map_pow, map_sub, qi_jet.1]; simp [qS]
  rw [h0] at hc
  have hq := q_mul_qi (R := R)
  have hq' : (1 + X) * (qiS : R⟦X⟧) = 1 := hq
  have hC2 : (C (2 : R) : R⟦X⟧) = 2 := map_ofNat _ 2
  rw [hC2] at hc
  -- with `x = X² q⁻¹`, `[2] = 2 + x` and `h² = x (x + 4)`
  have e : X ^ 2 * qiS * (1 - 8 * C α - X ^ 2 * (qiS * (6 * C α + C α * (X ^ 2 * qiS))))
      = X ^ 2 * qiS * (0 : R⟦X⟧) := by
    have e1 : (twoS : R⟦X⟧) = 2 + X ^ 2 * qiS := by
      rw [twoS, qS]; linear_combination (1 - X) * hq'
    have e2 : (qS - qiS : R⟦X⟧) ^ 2 = X ^ 2 * qiS * (X ^ 2 * qiS + 4) := by
      have : (qS - qiS : R⟦X⟧) ^ 2 = twoS ^ 2 - 4 := by rw [twoS]; linear_combination -4 * hq
      rw [this, e1]; ring
    rw [e2, e1] at hc
    linear_combination hc
  have hu : IsUnit (qiS : R⟦X⟧) := qi_isUnit
  have e3 := X_sq_mul_regular hu e
  have c0 := congrArg constantCoeff e3
  have c2 := congrArg (coeff 2) e3
  have h8 : (8 * C α : R⟦X⟧) = C (8 * α) := by rw [map_mul, map_ofNat]
  have h6 : (6 * C α : R⟦X⟧) = C (6 * α) := by rw [map_mul, map_ofNat]
  rw [h8, h6] at c0 c2
  rw [map_sub, coeff_n_X_pow_mul] at c2
  simp [PowerSeries.coeff_one, qi_jet.1] at c0 c2
  exact one_ne_zero (reg_three htf
    (by change (3 : R) * 1 = 3 * 0; linear_combination 3 * c0 + 4 * c2))

omit htf in
/-- `q·u` is bar-even: the bar involution sends `u` to `q² u`. -/
theorem bar_u (hb : IsCoupling b) (h2 : IsLeftRegular (2 : R)) (h3 : IsLeftRegular (3 : R))
    {φ : R⟦X⟧ →ₐ[R] R⟦X⟧} (h : IsBar φ) :
    φ (uS b) = qS ^ 2 * uS b ∧ φ (qS * uS b) = qS * uS b := by
  have e : φ (uS b) = b * (1 - qS) ^ 2 := by
    rw [uS, map_mul, map_pow, hb.bar h2 h3 h, hbarS, map_sub, map_one, h.map_qi]
  have hq := q_mul_qi (R := R)
  constructor
  · rw [e, uS, hbarS]; linear_combination b * (2 * qS - qS * qiS - 1) * hq
  · rw [map_mul, e, h.map_q, uS, hbarS]; linear_combination b * (qS - qiS) * hq

omit htf in
/-- **The corrected statement.** If `b(1)` is a unit, a kernel is bar-even exactly when it has a
clean expansion in integer powers of `q·u`. -/
theorem bar_even_iff_series_qu (hb : IsCoupling b) (h2 : IsLeftRegular (2 : R))
    (hβ : IsUnit (constantCoeff b)) (h3 : IsLeftRegular (3 : R)) {φ : R⟦X⟧ →ₐ[R] R⟦X⟧}
    (h : IsBar φ) (F : R⟦X⟧) : φ F = F ↔ IsSeriesIn (qS * uS b) F := by
  refine invariant_iff_isSeriesIn h.reverses h2 (y := b * qiS) ?_ ?_ (bar_u hb h2 h3 h).2 F
  · rw [u_eq]; linear_combination X ^ 2 * b * qiS * q_mul_qi (R := R)
  · exact (isUnit_iff_constantCoeff.2 hβ).mul
      (qi_isUnit)

omit htf in
/-- **The corrected statement for ladders.** A kernel with value `1` at `q = 1` is bar-even exactly
when it is a product `∏ (1 + c_k (q u)^k)` with constant coefficients. -/
theorem bar_even_iff_ladder_qu (hb : IsCoupling b) (h2 : IsLeftRegular (2 : R))
    (hβ : IsUnit (constantCoeff b)) (h3 : IsLeftRegular (3 : R)) {φ : R⟦X⟧ →ₐ[R] R⟦X⟧}
    (h : IsBar φ) {F : R⟦X⟧} (hF : constantCoeff F = 1) :
    φ F = F ↔ IsLadderIn (qS * uS b) F := by
  rw [bar_even_iff_series_qu hb h2 hβ h3 h, isLadderIn_iff]
  constructor
  · rintro ⟨f, hf⟩
    refine ⟨f, ?_, hf⟩
    obtain ⟨E, hE⟩ := hf 1
    have := congrArg constantCoeff hE
    rw [u_eq] at this
    simp [hF] at this
    linear_combination -this
  · rintro ⟨f, -, hf⟩
    exact ⟨f, hf⟩

end Coupling

/-! ## 5. The statement of the paper block -/

/-- **`prop:bar-even-ladder-variable`.** Let `R` have no additive torsion, let `b(1)` be a unit, and
let `φ` be the bar involution `q ↦ q⁻¹` of `R⟦q − 1⟧`.
1. A kernel with a clean ladder in `u = b ℏ²` that is fixed by `φ`, or by `q − 1 ↦ −(q − 1)`, is a
   constant.
2. A kernel with value `1` at `q = 1` is fixed by `φ` exactly when it has a clean ladder in `q u`. -/
theorem bar_even_ladder_variable {b : R⟦X⟧} (htf : ∀ n : ℕ, n ≠ 0 → IsLeftRegular (n : R))
    (hb : IsCoupling b) (hβ : IsUnit (constantCoeff b)) {φ : R⟦X⟧ →ₐ[R] R⟦X⟧} (h : IsBar φ) :
    (∀ (ψ : R⟦X⟧ →ₐ[R] R⟦X⟧) (F : R⟦X⟧), IsBar ψ ∨ IsNeg ψ → ψ F = F → IsLadderIn (uS b) F →
      F = C (constantCoeff F)) ∧
    ∀ F : R⟦X⟧, constantCoeff F = 1 → (φ F = F ↔ IsLadderIn (qS * uS b) F) :=
  ⟨fun _ _ hψ hF hs => hψ.elim (fun h => const_of_bar_even_of_ladder_u htf hb h hF hs)
      (fun h => const_of_even_of_ladder_u htf hb h hF hs),
    fun _ hF => bar_even_iff_ladder_qu hb (reg_two htf) hβ (reg_three htf) h hF⟩

end QOU.MassTheory.BarEvenLadderVariable
