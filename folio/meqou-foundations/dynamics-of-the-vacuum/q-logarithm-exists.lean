import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.Algebra.Polynomial.Div
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Ring.Units

/-!
# prop:q-logarithm-exists — the `q`-logarithm as the inverse series of `exp_q`

Over a commutative ring `R` with a unit `q`, let `E` be the `q`-exponential with
divided-power coefficients, `coeff n E * [n]_q! = 1`. Then:

* `log_exists_unique`: there is exactly one `ℓ ∈ y R⟦y⟧` with `E ∘ ℓ = 1 + y`;
* `log_exp`: the same `ℓ` satisfies `ℓ ∘ (E - 1) = id`;
* `log_coeff_two_three`: `ℓ₂ [2]_q = -1` and `ℓ₃ [2]_q² [3]_q = 2 [3]_q - [2]_q`;
* `log_coeff_three_sub_naive`: `(ℓ₃ - n₃) [2]_q² [3]_q = ([2]_q - 2)([2]_q + 1)` when `n₃ [3]_q = 1`.

The general engine is the compositional inverse of any series `e` with `e(0) = 0` and
linear coefficient `1` (`subst_inverse`, `eq_of_subst_eq_X`, `subst_eq_X_of_subst_eq_X`),
built one coefficient at a time with no division: `subst_add_sub_dvd` says that changing the
argument by a multiple of `X ^ k` changes `e ∘ f` by the same amount modulo `X ^ (k + 1)`.
Ring-first: no field, no fraction; `[n]_q` is the symmetric Jackson integer of a unit `q`.

LaTeX: `\label{prop:q-logarithm-exists}`

## References

- [leitner2026] §2-quantum-observable-universes/q-logarithm-exists
- [kassel1995] Quantum Groups (Springer GTM 155), §IV.2 (Jackson integers)
-/

set_option autoImplicit false

namespace QOU.QLogarithm

open PowerSeries

variable {R : Type*} [CommRing R]

/-- Coefficients of a power series vanish below `n` exactly when `X ^ n` divides it; a series
divisible by every power of `X` is zero. -/
theorem eq_zero_of_forall_X_pow_dvd {D : R⟦X⟧} (h : ∀ n : ℕ, X ^ (n + 1) ∣ D) : D = 0 := by
  ext n
  simpa using X_pow_dvd_iff.mp (h n) n (Nat.lt_succ_self n)

/-- Substituting into `X` returns the series. -/
theorem subst_X_left (e : R⟦X⟧) : (subst (X : R⟦X⟧) e : R⟦X⟧) = e := by
  rw [← map_algebraMap_eq_subst_X]
  simp

/-- **Locality.** If `f ≡ g` modulo `X ^ k` (both without constant term) then
`e ∘ f ≡ e ∘ g` modulo `X ^ k`. -/
theorem subst_sub_dvd (e : R⟦X⟧) {f g : R⟦X⟧} (hf : constantCoeff f = 0)
    (hg : constantCoeff g = 0) {k : ℕ} (h : X ^ k ∣ f - g) :
    X ^ k ∣ (subst f e : R⟦X⟧) - subst g e := by
  have hfs : HasSubst f := HasSubst.of_constantCoeff_zero' hf
  have hgs : HasSubst g := HasSubst.of_constantCoeff_zero' hg
  have he : e = X ^ k * (mk fun i => coeff (i + k) e) + ((e.trunc k : Polynomial R) : R⟦X⟧) :=
    eq_X_pow_mul_shift_add_trunc k e
  set r : R⟦X⟧ := mk fun i => coeff (i + k) e
  set p : Polynomial R := e.trunc k
  have hfX : (X : R⟦X⟧) ∣ f := X_dvd_iff.mpr hf
  have hgX : (X : R⟦X⟧) ∣ g := X_dvd_iff.mpr hg
  rw [he, subst_add hfs, subst_add hgs, subst_mul hfs, subst_mul hgs, subst_pow hfs,
    subst_pow hgs, subst_X hfs, subst_X hgs, subst_coe hfs, subst_coe hgs]
  have hp : f - g ∣ Polynomial.aeval f p - Polynomial.aeval g p := by
    simpa [Polynomial.aeval_def, Polynomial.eval₂_eq_eval_map] using
      Polynomial.sub_dvd_eval_sub f g (p.map (algebraMap R R⟦X⟧))
  have h1 : X ^ k ∣ f ^ k * (subst f r : R⟦X⟧) :=
    Dvd.dvd.mul_right (pow_dvd_pow_of_dvd hfX k) _
  have h2 : X ^ k ∣ g ^ k * (subst g r : R⟦X⟧) :=
    Dvd.dvd.mul_right (pow_dvd_pow_of_dvd hgX k) _
  have hsplit : (f ^ k * (subst f r : R⟦X⟧) + Polynomial.aeval f p) -
      (g ^ k * (subst g r : R⟦X⟧) + Polynomial.aeval g p) =
      (f ^ k * (subst f r : R⟦X⟧) - g ^ k * (subst g r : R⟦X⟧)) +
        (Polynomial.aeval f p - Polynomial.aeval g p) := by ring
  rw [hsplit]
  exact dvd_add (dvd_sub h1 h2) (h.trans hp)


/-- A series with constant term `0` and linear coefficient `1` is `X + X ^ 2 · s`. -/
theorem eq_X_add_X_sq_mul (e : R⟦X⟧) (he0 : constantCoeff e = 0) (he1 : coeff 1 e = 1) :
    e = X + X ^ 2 * (mk fun i => coeff (i + 2) e) := by
  conv_lhs => rw [eq_X_pow_mul_shift_add_trunc 2 e]
  have ht : ((e.trunc 2 : Polynomial R) : R⟦X⟧) = X := by
    ext n
    rw [Polynomial.coeff_coe, coeff_trunc]
    rcases n with _ | _ | n
    · simpa using he0
    · simpa using he1
    · simp [coeff_X]
  rw [ht, add_comm]

/-- Substitution into `X + X ^ 2 · s`. -/
theorem subst_eq_of_eq (e s y : R⟦X⟧) (hes : e = X + X ^ 2 * s) (hy : constantCoeff y = 0) :
    (subst y e : R⟦X⟧) = y + y ^ 2 * (subst y s : R⟦X⟧) := by
  have hys : HasSubst y := HasSubst.of_constantCoeff_zero' hy
  rw [hes, subst_add hys, subst_mul hys, subst_pow hys, subst_X hys]

/-- **First-order step.** Changing `f` by `h ≡ 0 (mod X ^ k)`, `k ≥ 1`, changes `e ∘ f` by `h`
modulo `X ^ (k + 1)`, when `e` has linear coefficient `1`. -/
theorem subst_add_sub_dvd (e : R⟦X⟧) (he0 : constantCoeff e = 0) (he1 : coeff 1 e = 1)
    {f h : R⟦X⟧} (hf : constantCoeff f = 0) {k : ℕ} (hk : 1 ≤ k) (hh : X ^ k ∣ h) :
    X ^ (k + 1) ∣ (subst (f + h) e : R⟦X⟧) - subst f e - h := by
  set s : R⟦X⟧ := mk fun i => coeff (i + 2) e
  have hes : e = X + X ^ 2 * s := eq_X_add_X_sq_mul e he0 he1
  have hXh : (X : R⟦X⟧) ∣ h := (dvd_pow_self X (by omega)).trans hh
  have hh0 : constantCoeff h = 0 := X_dvd_iff.mp hXh
  have hfh : constantCoeff (f + h) = 0 := by simp [hf, hh0]
  have hXf : (X : R⟦X⟧) ∣ f := X_dvd_iff.mpr hf
  rw [subst_eq_of_eq e s (f + h) hes hfh, subst_eq_of_eq e s f hes hf]
  set A : R⟦X⟧ := subst (f + h) s
  set B : R⟦X⟧ := subst f s
  have hAB : X ^ k ∣ A - B := subst_sub_dvd s hfh hf (by simpa using hh)
  have hsplit' : f + h + (f + h) ^ 2 * A - (f + f ^ 2 * B) - h =
      (2 * (f * h) + h * h) * A + f ^ 2 * (A - B) := by ring
  rw [hsplit']
  have hfh' : X ^ (k + 1) ∣ f * h := by
    rw [pow_succ']; exact mul_dvd_mul hXf hh
  have hhh : X ^ (k + 1) ∣ h * h := by
    have : X ^ (k + k) ∣ h * h := by rw [pow_add]; exact mul_dvd_mul hh hh
    exact (pow_dvd_pow X (by omega)).trans this
  have hlast : X ^ (k + 1) ∣ f ^ 2 * (A - B) := by
    have : X ^ (2 + k) ∣ f ^ 2 * (A - B) := by
      rw [pow_add]; exact mul_dvd_mul (pow_dvd_pow_of_dvd hXf 2) hAB
    exact (pow_dvd_pow X (by omega)).trans this
  exact dvd_add (Dvd.dvd.mul_right (dvd_add (Dvd.dvd.mul_left hfh' 2) hhh) A) hlast

/-- Peeling off the next coefficient. -/
theorem X_pow_succ_dvd_sub {D : R⟦X⟧} {k : ℕ} (h : X ^ k ∣ D) :
    X ^ (k + 1) ∣ D - C (coeff k D) * X ^ k := by
  rw [X_pow_dvd_iff]
  intro m hm
  rw [map_sub, coeff_C_mul_X_pow]
  rcases Nat.lt_succ_iff_lt_or_eq.mp hm with hlt | rfl
  · simp [X_pow_dvd_iff.mp h m hlt, hlt.ne]
  · simp

/-- The approximants: `approx e k` inverts `e` modulo `X ^ (k + 1)`. Each step corrects one
coefficient; no division occurs, because the linear coefficient of `e` is `1`. -/
noncomputable def approx (e : R⟦X⟧) : ℕ → R⟦X⟧
  | 0 => X
  | k + 1 => approx e k - C (coeff (k + 1) ((subst (approx e k) e : R⟦X⟧) - X)) * X ^ (k + 1)

theorem approx_spec (e : R⟦X⟧) (he0 : constantCoeff e = 0) (he1 : coeff 1 e = 1) (k : ℕ) :
    constantCoeff (approx e k) = 0 ∧
      X ^ (k + 1) ∣ (subst (approx e k) e : R⟦X⟧) - X := by
  induction k with
  | zero =>
    refine ⟨by simp [approx], ?_⟩
    rw [approx, subst_X_left, pow_one, X_dvd_iff]
    simp [he0]
  | succ k ih =>
    obtain ⟨h0, hdvd⟩ := ih
    set a := approx e k
    set D : R⟦X⟧ := (subst a e : R⟦X⟧) - X
    set hk : R⟦X⟧ := -(C (coeff (k + 1) D) * X ^ (k + 1))
    have happ : approx e (k + 1) = a + hk := by
      simp only [approx, hk, D, a, sub_eq_add_neg]
    have hhk : X ^ (k + 1) ∣ hk := by
      exact (Dvd.intro_left _ rfl).neg_right
    have hk0 : constantCoeff hk = 0 := by simp [hk]
    refine ⟨by rw [happ, map_add, h0, hk0, add_zero], ?_⟩
    have h1 := subst_add_sub_dvd e he0 he1 h0 (k := k + 1) (by omega) hhk
    have h2 := X_pow_succ_dvd_sub hdvd
    rw [happ]
    have hsplit : (subst (a + hk) e : R⟦X⟧) - X =
        ((subst (a + hk) e : R⟦X⟧) - subst a e - hk) +
          (D - C (coeff (k + 1) D) * X ^ (k + 1)) := by
      simp only [hk, D]; ring
    rw [hsplit]
    exact dvd_add h1 h2

theorem approx_sub_dvd (e : R⟦X⟧) {n m : ℕ} (hnm : n ≤ m) :
    X ^ (n + 1) ∣ approx e m - approx e n := by
  induction m, hnm using Nat.le_induction with
  | base => simp
  | succ m hnm ih =>
    have : approx e (m + 1) - approx e n = (approx e m - approx e n) -
        C (coeff (m + 1) ((subst (approx e m) e : R⟦X⟧) - X)) * X ^ (m + 1) := by
      simp only [approx]; ring
    rw [this]
    exact dvd_sub ih (Dvd.dvd.mul_left (pow_dvd_pow X (by omega)) _)

/-- The compositional inverse, assembled coefficient by coefficient from the approximants. -/
noncomputable def inverse (e : R⟦X⟧) : R⟦X⟧ := mk fun n => coeff n (approx e n)

theorem inverse_sub_approx_dvd (e : R⟦X⟧) (n : ℕ) :
    X ^ (n + 1) ∣ inverse e - approx e n := by
  rw [X_pow_dvd_iff]
  intro j hj
  have hj' : j ≤ n := Nat.lt_succ_iff.mp hj
  have := X_pow_dvd_iff.mp (approx_sub_dvd e hj') j (Nat.lt_succ_self j)
  simp only [map_sub, inverse, coeff_mk] at this ⊢
  rw [sub_eq_zero] at this ⊢
  exact this.symm

/-- **Existence of the right inverse.** -/
theorem subst_inverse (e : R⟦X⟧) (he0 : constantCoeff e = 0) (he1 : coeff 1 e = 1) :
    constantCoeff (inverse e) = 0 ∧ (subst (inverse e) e : R⟦X⟧) = X := by
  have hc : constantCoeff (inverse e) = 0 := by
    rw [← coeff_zero_eq_constantCoeff_apply, inverse, coeff_mk]
    simp [approx]
  refine ⟨hc, ?_⟩
  rw [← sub_eq_zero]
  apply eq_zero_of_forall_X_pow_dvd
  intro n
  obtain ⟨hn0, hn⟩ := approx_spec e he0 he1 n
  have hloc := subst_sub_dvd e hc hn0 (inverse_sub_approx_dvd e n)
  have : (subst (inverse e) e : R⟦X⟧) - X =
      ((subst (inverse e) e : R⟦X⟧) - subst (approx e n) e) +
        ((subst (approx e n) e : R⟦X⟧) - X) := by ring
  rw [this]
  exact dvd_add hloc hn

/-- **Uniqueness of the right inverse.** -/
theorem eq_of_subst_eq_X (e : R⟦X⟧) (he0 : constantCoeff e = 0) (he1 : coeff 1 e = 1)
    {l₁ l₂ : R⟦X⟧} (h₁0 : constantCoeff l₁ = 0) (h₂0 : constantCoeff l₂ = 0)
    (h₁ : (subst l₁ e : R⟦X⟧) = X) (h₂ : (subst l₂ e : R⟦X⟧) = X) : l₁ = l₂ := by
  rw [← sub_eq_zero]
  apply eq_zero_of_forall_X_pow_dvd
  intro n
  induction n with
  | zero => rw [zero_add, pow_one, X_dvd_iff]; simp [h₁0, h₂0]
  | succ n ih =>
    have := subst_add_sub_dvd e he0 he1 h₂0 (h := l₁ - l₂) (k := n + 1) (by omega) ih
    rw [add_sub_cancel, h₁, h₂, sub_self, zero_sub, dvd_neg] at this
    exact this


/-- A right inverse of `e` has linear coefficient `1`. -/
theorem coeff_one_of_subst_eq_X (e : R⟦X⟧) (he0 : constantCoeff e = 0) (he1 : coeff 1 e = 1)
    {l : R⟦X⟧} (hl0 : constantCoeff l = 0) (hl : (subst l e : R⟦X⟧) = X) : coeff 1 l = 1 := by
  have h := subst_add_sub_dvd e he0 he1 (f := 0) (h := l) (by simp) (k := 1) le_rfl
    (by rw [pow_one, X_dvd_iff]; exact hl0)
  have hs0 : (subst (0 : R⟦X⟧) e : R⟦X⟧) = 0 := by
    rw [subst_eq_of_eq e _ 0 (eq_X_add_X_sq_mul e he0 he1) (by simp)]; simp
  rw [zero_add, hl, hs0, sub_zero] at h
  have := X_pow_dvd_iff.mp h 1 (by norm_num)
  rw [map_sub, coeff_X, if_pos rfl, sub_eq_zero] at this
  exact this.symm

/-- **The inverse works on both sides.** -/
theorem subst_eq_X_of_subst_eq_X (e : R⟦X⟧) (he0 : constantCoeff e = 0) (he1 : coeff 1 e = 1)
    {l : R⟦X⟧} (hl0 : constantCoeff l = 0) (hl : (subst l e : R⟦X⟧) = X) :
    (subst e l : R⟦X⟧) = X := by
  have hl1 : coeff 1 l = 1 := coeff_one_of_subst_eq_X e he0 he1 hl0 hl
  obtain ⟨hf0, hf⟩ := subst_inverse l hl0 hl1
  set f := inverse l
  have hls : HasSubst l := HasSubst.of_constantCoeff_zero' hl0
  have hfs : HasSubst f := HasSubst.of_constantCoeff_zero' hf0
  have key : (subst f (subst l e : R⟦X⟧) : R⟦X⟧) = subst (subst f l : R⟦X⟧) e :=
    subst_comp_subst_apply hls hfs e
  rw [hl, hf, subst_X hfs, subst_X_left] at key
  rw [← key]
  exact hf

/-- Splitting off the coefficients of degree `1`, `2`, `3`. -/
theorem eq_cubic_add (f : R⟦X⟧) (h0 : constantCoeff f = 0) :
    f = coeff 1 f • X + coeff 2 f • X ^ 2 + coeff 3 f • X ^ 3 +
      X ^ 4 * (mk fun i => coeff (i + 4) f) := by
  conv_lhs => rw [eq_X_pow_mul_shift_add_trunc 4 f]
  have ht : ((f.trunc 4 : Polynomial R) : R⟦X⟧) =
      coeff 1 f • X + coeff 2 f • X ^ 2 + coeff 3 f • X ^ 3 := by
    ext n
    rw [Polynomial.coeff_coe, coeff_trunc]
    rcases n with _ | _ | _ | _ | n
    · simpa using h0
    all_goals simp [coeff_X, coeff_X_pow]
  rw [ht]; ring

/-- **The first coefficients of the inverse.** If `e ∘ l = X`, then
`l₂ + e₂ = 0` and `l₃ + 2 l₂ e₂ + e₃ = 0`. -/
theorem coeff_two_three_of_subst_eq_X (e : R⟦X⟧) (he0 : constantCoeff e = 0)
    (he1 : coeff 1 e = 1) {l : R⟦X⟧} (hl0 : constantCoeff l = 0)
    (hl : (subst l e : R⟦X⟧) = X) :
    coeff 2 l + coeff 2 e = 0 ∧ coeff 3 l + 2 * coeff 2 l * coeff 2 e + coeff 3 e = 0 := by
  have hl1 : coeff 1 l = 1 := coeff_one_of_subst_eq_X e he0 he1 hl0 hl
  have hls : HasSubst l := HasSubst.of_constantCoeff_zero' hl0
  have he' := eq_cubic_add e he0
  have hl' := eq_cubic_add l hl0
  rw [he1, one_smul] at he'
  rw [hl1, one_smul] at hl'
  set a := coeff 2 l
  set b := coeff 3 l
  set e₂ := coeff 2 e
  set e₃ := coeff 3 e
  set t : R⟦X⟧ := mk fun i => coeff (i + 4) l
  set s : R⟦X⟧ := mk fun i => coeff (i + 4) e
  have hsub : (subst l e : R⟦X⟧) =
      l + C e₂ * l ^ 2 + C e₃ * l ^ 3 + l ^ 4 * (subst l s : R⟦X⟧) := by
    conv_lhs => rw [he']
    rw [subst_add hls, subst_add hls, subst_add hls, subst_smul hls, subst_smul hls,
      subst_mul hls, subst_pow hls, subst_pow hls, subst_pow hls, subst_X hls,
      smul_eq_C_mul, smul_eq_C_mul]
  set S : R⟦X⟧ := subst l s
  have key : (subst l e : R⟦X⟧) -
      (X + (C a + C e₂) * X ^ 2 + (C b + 2 * C a * C e₂ + C e₃) * X ^ 3) =
      X ^ 4 * (t * (1 + C e₂ * (l + (X + C a * X ^ 2 + C b * X ^ 3)) +
          C e₃ * (l ^ 2 + l * (X + C a * X ^ 2 + C b * X ^ 3) +
            (X + C a * X ^ 2 + C b * X ^ 3) ^ 2)) +
        (X ^ 5 * C b ^ 3 * C e₃ + 3 * X ^ 4 * C a * C b ^ 2 * C e₃ +
          X ^ 3 * (3 * C a ^ 2 * C b * C e₃ + 3 * C b ^ 2 * C e₃) +
          X ^ 2 * (C a ^ 3 * C e₃ + 6 * C a * C b * C e₃ + C b ^ 2 * C e₂) +
          X * (3 * C a ^ 2 * C e₃ + 2 * C a * C b * C e₂ + 3 * C b * C e₃) +
          C a ^ 2 * C e₂ + 3 * C a * C e₃ + 2 * C b * C e₂) +
        (1 + C a * X + C b * X ^ 2 + X ^ 3 * t) ^ 4 * S) := by
    rw [hsub]
    have hlC : l = X + C a * X ^ 2 + C b * X ^ 3 + X ^ 4 * t := by
      rw [← smul_eq_C_mul, ← smul_eq_C_mul]; exact hl'
    rw [hlC]
    ring
  rw [hl] at key
  have hdvd : X ^ 4 ∣ X - (X + C (a + e₂) * X ^ 2 + C (b + 2 * a * e₂ + e₃) * X ^ 3) :=
    ⟨_, by simpa only [map_add, map_mul, map_ofNat] using key⟩
  generalize a + e₂ = u at hdvd ⊢
  generalize b + 2 * a * e₂ + e₃ = v at hdvd ⊢
  have c2 := X_pow_dvd_iff.mp hdvd 2 (by norm_num)
  have c3 := X_pow_dvd_iff.mp hdvd 3 (by norm_num)
  simp only [map_sub, map_add, coeff_C_mul_X_pow, coeff_X] at c2 c3
  norm_num at c2 c3
  exact ⟨c2, c3⟩

/-! ### The `q`-logarithm -/

/-- The symmetric Jackson integer `[n]_q = q^(n-1) + q^(n-3) + ⋯ + q^(1-n)`, for a unit `q`. -/
def qInt (q : Rˣ) (n : ℕ) : R :=
  ∑ k ∈ Finset.range n, ((q ^ ((n : ℤ) - 1 - 2 * k) : Rˣ) : R)

/-- The Jackson factorial `[n]_q! = [1]_q [2]_q ⋯ [n]_q`. -/
def qFact (q : Rˣ) (n : ℕ) : R := ∏ i ∈ Finset.range n, qInt q (i + 1)

@[simp] theorem qInt_one (q : Rˣ) : qInt q 1 = 1 := by simp [qInt]

theorem qFact_zero (q : Rˣ) : qFact q 0 = 1 := by simp [qFact]
theorem qFact_one (q : Rˣ) : qFact q 1 = 1 := by simp [qFact]
theorem qFact_two (q : Rˣ) : qFact q 2 = qInt q 2 := by
  simp [qFact, Finset.prod_range_succ]
theorem qFact_three (q : Rˣ) : qFact q 3 = qInt q 2 * qInt q 3 := by
  simp [qFact, Finset.prod_range_succ]

/-- `[3]_q = [2]_q² - 1`. -/
theorem qInt_three (q : Rˣ) : qInt q 3 = qInt q 2 ^ 2 - 1 := by
  have h : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  simp [qInt, Finset.sum_range_succ]
  have e1 : ((q ^ 2 : Rˣ) : R) = (q : R) ^ 2 := by push_cast; ring
  have e2 : (((q ^ 2)⁻¹ : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 2 := by
    rw [← inv_pow]; push_cast; ring
  (try simp only [zpow_ofNat])
  (try rw [e1, e2])
  linear_combination (-2:R) * h

/-- Substituting into the constant `1` gives `1`. -/
theorem subst_one_right {l : R⟦X⟧} (hl : HasSubst l) : (subst l (1 : R⟦X⟧) : R⟦X⟧) = 1 := by
  rw [← coe_substAlgHom hl, map_one]

theorem subst_exp_iff (E : R⟦X⟧) {l : R⟦X⟧} (hl0 : constantCoeff l = 0) :
    (subst l E : R⟦X⟧) = 1 + X ↔ (subst l (E - 1) : R⟦X⟧) = X := by
  have hls : HasSubst l := HasSubst.of_constantCoeff_zero' hl0
  have : (subst l E : R⟦X⟧) = subst l (E - 1) + 1 := by
    conv_lhs => rw [show E = (E - 1) + 1 by ring]
    rw [subst_add hls, subst_one_right hls]
  rw [this, add_comm]
  exact add_right_inj 1

section exp
variable (q : Rˣ) (E : R⟦X⟧) (hE : ∀ n, coeff n E * qFact q n = 1)
include hE

/-- `exp_q - 1` has no constant term. -/
theorem constantCoeff_exp_sub_one : constantCoeff (E - 1) = 0 := by
  have h := hE 0
  rw [qFact_zero, mul_one] at h
  rw [← coeff_zero_eq_constantCoeff_apply, map_sub, h, coeff_zero_one, sub_self]

/-- `exp_q - 1` has linear coefficient `1`. -/
theorem coeff_one_exp_sub_one : coeff 1 (E - 1) = 1 := by
  have h := hE 1
  rw [qFact_one, mul_one] at h
  simp [h, coeff_one]

/-- **Existence and uniqueness of the `q`-logarithm.** Let `R` be a commutative ring, `q` a
unit of `R`, and `E` the `q`-exponential with divided-power coefficients:
`coeff n E * [n]_q! = 1` for every `n`. There is exactly one series `ℓ` without constant
term with `E ∘ ℓ = 1 + X`; it is `log_q (1 + y)`. -/
theorem log_exists_unique :
    ∃! l : R⟦X⟧, constantCoeff l = 0 ∧ (subst l E : R⟦X⟧) = 1 + X := by
  have he0 := constantCoeff_exp_sub_one q E hE
  have he1 := coeff_one_exp_sub_one q E hE
  obtain ⟨h0, h⟩ := subst_inverse (E - 1) he0 he1
  refine ⟨inverse (E - 1), ⟨h0, (subst_exp_iff E h0).mpr h⟩, ?_⟩
  rintro l ⟨hl0, hl⟩
  exact eq_of_subst_eq_X (E - 1) he0 he1 hl0 h0 ((subst_exp_iff E hl0).mp hl) h

/-- **`log_q ∘ exp_q = id`.** The same series is also a left inverse:
`ℓ (exp_q(x) - 1) = x`. -/
theorem log_exp {l : R⟦X⟧} (hl0 : constantCoeff l = 0) (hl : (subst l E : R⟦X⟧) = 1 + X) :
    (subst (E - 1) l : R⟦X⟧) = X :=
  subst_eq_X_of_subst_eq_X (E - 1) (constantCoeff_exp_sub_one q E hE)
    (coeff_one_exp_sub_one q E hE) hl0 ((subst_exp_iff E hl0).mp hl)

/-- **The first coefficients of `log_q (1 + y)`**, with denominators cleared:
`ℓ₂ [2]_q = -1` and `ℓ₃ [2]_q² [3]_q = 2 [3]_q - [2]_q`. -/
theorem log_coeff_two_three {l : R⟦X⟧} (hl0 : constantCoeff l = 0)
    (hl : (subst l E : R⟦X⟧) = 1 + X) :
    coeff 2 l * qInt q 2 = -1 ∧
      coeff 3 l * (qInt q 2 ^ 2 * qInt q 3) = 2 * qInt q 3 - qInt q 2 := by
  obtain ⟨c2, c3⟩ := coeff_two_three_of_subst_eq_X (E - 1) (constantCoeff_exp_sub_one q E hE)
    (coeff_one_exp_sub_one q E hE) hl0 ((subst_exp_iff E hl0).mp hl)
  have h2 := hE 2
  have h3 := hE 3
  rw [qFact_two] at h2
  rw [qFact_three] at h3
  have e2 : coeff 2 (E - 1) = coeff 2 E := by simp [coeff_one]
  have e3 : coeff 3 (E - 1) = coeff 3 E := by simp [coeff_one]
  rw [e2] at c2 c3
  rw [e3] at c3
  have ha : coeff 2 l * qInt q 2 = -1 := by linear_combination qInt q 2 * c2 - h2
  refine ⟨ha, ?_⟩
  linear_combination (qInt q 2 ^ 2 * qInt q 3) * c3 - 2 * qInt q 3 * (coeff 2 E * qInt q 2) * ha
    + 2 * qInt q 3 * h2 - qInt q 2 * h3

/-- **Comparison with the naive series.** If `n₃ [3]_q = 1` (the cubic coefficient `1/[3]_q`
of `∑ (-1)^(n-1) yⁿ/[n]_q`), then `(ℓ₃ - n₃) [2]_q² [3]_q = ([2]_q - 2)([2]_q + 1)`: the two
series agree at order `3` only where `[2]_q = 2` or `[2]_q = -1` (when `[2]_q² [3]_q` is a
unit). -/
theorem log_coeff_three_sub_naive {l : R⟦X⟧} (hl0 : constantCoeff l = 0)
    (hl : (subst l E : R⟦X⟧) = 1 + X) {n₃ : R} (hn₃ : n₃ * qInt q 3 = 1) :
    (coeff 3 l - n₃) * (qInt q 2 ^ 2 * qInt q 3) = (qInt q 2 - 2) * (qInt q 2 + 1) := by
  have h3 := (log_coeff_two_three q E hE hl0 hl).2
  have hq := qInt_three q
  linear_combination h3 - qInt q 2 ^ 2 * hn₃ + 2 * hq

end exp

end QOU.QLogarithm
