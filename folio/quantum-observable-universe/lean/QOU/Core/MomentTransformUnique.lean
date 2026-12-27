import QOU.Core.LaplaceProductObstruction

/-!
# The Laplace and Fourier transforms of moment sequences exist and are unique

Beans `qou-gm4q`, `qou-kdos`, `qou-wmcj`. For `u` in a commutative ring `R` let
`T_u[m](s) = Σ uⁿ eₙ mₙ sⁿ` on sequences of moments, with `eₙ = 1/[n]_q!`. The categorical
Laplace transform is `u = -1`, the categorical Fourier transform is `u = i` with `i² = -1`.

* `momentTransform_mul`: `T_u` turns the product dual to `Δ_q` into the product of power series.
* `momentTransform_unique`: for a unit `u`, `T_u` is the only `R`-linear map to `R⟦s⟧` that turns
  the dual product into the product and sends the sequence with the single entry `m₁ = 1` to `u s`.
  No continuity is assumed: it follows, because every sequence is its zeroth entry plus a dual
  multiple of that sequence.
* `fourier_eq_wick`: `T_i[m](ξ) = T_{-1}[m](-i ξ)`.
* `fourier_pairing`: on the moments of an endomorphism, `T_i` is `tr (exp_q(i ξ X) f)`.

As in `QOU.Core.LaplaceProductObstruction`, `e` and `b` are arbitrary with
`e (i+j) * b i j = e i * e j`.

Ref: [leitner2026] docs/audits/2026-12-27-moment-transform-unique.md
-/

set_option autoImplicit false

namespace QOU.Core.MomentTransformUnique

open PowerSeries Finset QOU.Core.LaplaceProductObstruction

variable {R : Type*} [CommRing R]

/-- The transform `T_u[m](s) = Σ uⁿ eₙ mₙ sⁿ`. -/
noncomputable def momentTransform (u : R) (e : ℕ → R) (m : ℕ → R) : PowerSeries R :=
  PowerSeries.mk fun n => u ^ n * e n * m n

/-- The sequence with the single entry `mₖ = 1`. -/
def unitSeq (k : ℕ) : ℕ → R := fun n => if n = k then 1 else 0

theorem momentTransform_neg_one (e m : ℕ → R) : momentTransform (-1) e m = dualLaplace e m := rfl

theorem momentTransform_add (u : R) (e m m' : ℕ → R) :
    momentTransform u e (fun n => m n + m' n) = momentTransform u e m + momentTransform u e m' := by
  ext n; simp only [momentTransform, coeff_mk, map_add]; ring

theorem momentTransform_smul (u : R) (e : ℕ → R) (r : R) (m : ℕ → R) :
    momentTransform u e (fun n => r * m n) = C r * momentTransform u e m := by
  ext n; rw [coeff_C_mul]; simp only [momentTransform, coeff_mk]; ring

/-- `T_u` turns the dual product into the product, for every `u`. -/
theorem momentTransform_mul (u : R) (e : ℕ → R) (b : ℕ → ℕ → R)
    (hb : ∀ i j, e (i + j) * b i j = e i * e j) (m m' : ℕ → R) :
    momentTransform u e (dualMul b m m') = momentTransform u e m * momentTransform u e m' := by
  ext n
  rw [coeff_mul]
  simp only [momentTransform, dualMul, coeff_mk]
  rw [mul_sum]
  refine sum_congr rfl fun p hp => ?_
  have hn : p.1 + p.2 = n := mem_antidiagonal.mp hp
  have h1 := hb p.1 p.2
  rw [hn] at h1
  have h2 : u ^ n = u ^ p.1 * u ^ p.2 := by rw [← hn, pow_add]
  rw [h2]
  linear_combination (u ^ p.1 * u ^ p.2 * (m p.1 * m' p.2)) * h1

/-- `T_u` sends the sequence with the single entry `m₁ = 1` to `u s`. -/
theorem momentTransform_unitSeq_one (u : R) (e : ℕ → R) (h1 : e 1 = 1) :
    momentTransform u e (unitSeq 1) = C u * X := by
  ext n
  rw [coeff_C_mul, coeff_X]
  simp only [momentTransform, unitSeq, coeff_mk]
  split_ifs with h
  · subst h; rw [h1]; ring
  · ring

/-- For a unit `u` and invertible `eₙ`, `T_u` is a bijection onto power series. -/
theorem momentTransform_bijective (u v : R) (hu : v * u = 1) (e ei : ℕ → R)
    (hei : ∀ n, ei n * e n = 1) : Function.Bijective (momentTransform u e) := by
  have hun : ∀ n : ℕ, v ^ n * u ^ n = 1 := fun n => by rw [← mul_pow, hu, one_pow]
  constructor
  · intro m m' H
    funext n
    have hn := congrArg (coeff n) H
    simp only [momentTransform, coeff_mk] at hn
    linear_combination (v ^ n * ei n) * hn - (ei n * e n * (m n - m' n)) * hun n
      - (m n - m' n) * hei n
  · intro F
    refine ⟨fun n => v ^ n * ei n * coeff n F, ?_⟩
    ext n
    simp only [momentTransform, coeff_mk]
    linear_combination (ei n * e n * coeff n F) * hun n + coeff n F * hei n

/-- The dual product with the sequence `m₁ = 1` shifts by one place. -/
theorem dualMul_unitSeq_one (b : ℕ → ℕ → R) (m : ℕ → R) (n : ℕ) :
    dualMul b (unitSeq 1) m n = if n = 0 then 0 else b 1 (n - 1) * m (n - 1) := by
  unfold dualMul unitSeq
  rcases n with _ | n
  · simp
  · rw [sum_eq_single (1, n)]
    · simp
    · rintro ⟨i, j⟩ hij hne
      have h1 : i ≠ 1 := by
        rintro rfl
        have := mem_antidiagonal.mp hij
        exact hne (by simp only [Prod.mk.injEq, true_and]; omega)
      simp [h1]
    · intro h
      exact absurd (mem_antidiagonal.mpr (by omega)) h

/-- Every sequence is its zeroth entry plus a dual multiple of the sequence `m₁ = 1`. -/
theorem seq_decomp (e ei : ℕ → R) (b : ℕ → ℕ → R) (hei : ∀ n, ei n * e n = 1)
    (hb : ∀ i j, e (i + j) * b i j = e i * e j) (h1 : e 1 = 1) (m : ℕ → R) :
    m = fun n => m 0 * unitSeq 0 n
      + dualMul b (unitSeq 1) (fun k => e (k + 1) * ei k * m (k + 1)) n := by
  funext n
  rw [dualMul_unitSeq_one]
  rcases n with _ | n
  · simp [unitSeq]
  · have h := hb 1 n
    rw [h1, one_mul, Nat.add_comm 1 n] at h
    simp only [unitSeq, Nat.succ_ne_zero, if_false, Nat.add_sub_cancel]
    linear_combination (-(ei n * m (n + 1))) * h - m (n + 1) * hei n

/-- **Uniqueness.** Let `u` be a unit and the `eₙ` invertible, with `e₀ = e₁ = 1`. An additive and
`R`-homogeneous map `Λ` from sequences to power series that turns the dual product into the product
and sends the sequence `m₁ = 1` to `u s` is `T_u`. -/
theorem momentTransform_unique (u v : R) (hu : v * u = 1) (e ei : ℕ → R) (b : ℕ → ℕ → R)
    (hei : ∀ n, ei n * e n = 1) (hb : ∀ i j, e (i + j) * b i j = e i * e j) (h0 : e 0 = 1)
    (h1 : e 1 = 1) (Λ : (ℕ → R) → PowerSeries R)
    (hadd : ∀ m m', Λ (fun n => m n + m' n) = Λ m + Λ m')
    (hsmul : ∀ r m, Λ (fun n => r * m n) = C r * Λ m)
    (hmul : ∀ m m', Λ (dualMul b m m') = Λ m * Λ m')
    (hone : Λ (unitSeq 1) = C u * X) : Λ = momentTransform u e := by
  have dec := seq_decomp e ei b hei hb h1
  have tmul := momentTransform_mul u e b hb
  have tone := momentTransform_unitSeq_one u e h1
  -- the unit sequence goes to `1`
  have b10 : b 1 0 = 1 := by
    have h := hb 1 0
    simpa [h0, h1] using h
  have unit_mul : dualMul b (unitSeq 1) (unitSeq 0) = unitSeq 1 := by
    funext n
    rw [dualMul_unitSeq_one]
    rcases n with _ | _ | n
    · simp [unitSeq]
    · simp [unitSeq, b10]
    · simp [unitSeq]
  have t0 : momentTransform u e (unitSeq 0) = 1 := by
    ext n
    rw [coeff_one]
    simp only [momentTransform, unitSeq, coeff_mk]
    split_ifs with h
    · subst h; rw [h0]; ring
    · ring
  have l0 : Λ (unitSeq 0) = 1 := by
    have h := hmul (unitSeq 1) (unitSeq 0)
    rw [unit_mul, hone] at h
    ext n
    have hn := congrArg (coeff (n + 1)) h
    rw [mul_assoc, coeff_C_mul, coeff_C_mul, coeff_succ_X_mul, coeff_X] at hn
    rw [coeff_one]
    have hs : (if n + 1 = 1 then (1 : R) else 0) = if n = 0 then 1 else 0 := by simp
    rw [hs] at hn
    linear_combination (-v) * hn + ((if n = 0 then 1 else 0) - coeff n (Λ (unitSeq 0))) * hu
  -- the two maps agree to every order
  have main : ∀ N m, ∀ n < N, coeff n (Λ m) = coeff n (momentTransform u e m) := by
    intro N
    induction N with
    | zero => intro m n hn; exact absurd hn (Nat.not_lt_zero n)
    | succ N ih =>
      intro m n hn
      rw [dec m, hadd, momentTransform_add, hsmul, momentTransform_smul, hmul, tmul, hone, tone,
        l0, t0, map_add, map_add, mul_assoc, mul_assoc, coeff_C_mul n (X * _), coeff_C_mul n (X * _)]
      rcases n with _ | n
      · simp
      · rw [coeff_succ_X_mul, coeff_succ_X_mul, ih _ n (Nat.lt_of_succ_lt_succ hn)]
  funext m
  ext n
  exact main (n + 1) m n (Nat.lt_succ_self n)

/-- **Wick rotation.** `T_i[m](ξ) = T_{-1}[m](-i ξ)`: the coefficients differ by `(-i)ⁿ`. -/
theorem fourier_eq_wick (i : R) (e m : ℕ → R) :
    momentTransform i e m = rescale (-i) (dualLaplace e m) := by
  ext n
  rw [coeff_rescale]
  simp only [momentTransform, dualLaplace, coeff_mk]
  have h : (-i) ^ n * (-1) ^ n = i ^ n := by rw [← mul_pow]; congr 1; ring
  rw [← h]; ring

/-- **The categorical Fourier transform** `𝓕[f](ξ) = tr (exp_q(i ξ Y) f)` of an endomorphism `f`,
as a power series in `ξ`: the coefficient of `ξⁿ` is `tr (eₙ (i Y)ⁿ f)`. -/
noncomputable def fourier {A : Type*} [Ring A] [Algebra R A] (i : R) (e : ℕ → R) (tr : A → R)
    (Y f : A) : PowerSeries R :=
  PowerSeries.mk fun n => tr ((e n • (i • Y) ^ n) * f)

/-- **The pairing with `exp_q(i ξ X)`.** On the moments `mₙ = tr (Xⁿ f)` of an endomorphism the
coefficient of `ξⁿ` is `tr` of the coefficient `eₙ (i X)ⁿ` of the exponential, times `f`. -/
theorem fourier_pairing {A : Type*} [Ring A] [Algebra R A] {tr : A → R} (ht : IsTrace tr)
    (i : R) (e : ℕ → R) (Y f : A) :
    momentTransform i e (fun n => tr (Y ^ n * f))
      = fourier i e tr Y f := by
  ext n
  simp only [momentTransform, fourier, coeff_mk]
  rw [smul_pow, smul_smul, smul_mul_assoc, ht.smul]
  ring

/-- **Existence and uniqueness of the Laplace transform.** It is the only additive homogeneous map
from sequences to `R⟦s⟧` that turns the dual product into the product and sends `m₁ = 1` to `-s`. -/
theorem laplace_characterisation (e ei : ℕ → R) (b : ℕ → ℕ → R) (hei : ∀ n, ei n * e n = 1)
    (hb : ∀ i j, e (i + j) * b i j = e i * e j) (h0 : e 0 = 1) (h1 : e 1 = 1)
    (Λ : (ℕ → R) → PowerSeries R) :
    ((∀ m m', Λ (fun n => m n + m' n) = Λ m + Λ m') ∧ (∀ r m, Λ (fun n => r * m n) = C r * Λ m) ∧
      (∀ m m', Λ (dualMul b m m') = Λ m * Λ m') ∧ Λ (unitSeq 1) = -X) ↔ Λ = dualLaplace e := by
  have hc : (C (-1 : R)) * X = -X := by rw [map_neg, map_one, neg_one_mul]
  have ht : momentTransform (-1 : R) e = dualLaplace e := rfl
  constructor
  · rintro ⟨ha, hs, hm, ho⟩
    rw [← ht]
    exact momentTransform_unique (-1) (-1) (by ring) e ei b hei hb h0 h1 Λ ha hs hm (by rw [ho, hc])
  · rintro rfl
    rw [← ht]
    exact ⟨momentTransform_add _ e, momentTransform_smul _ e, momentTransform_mul _ e b hb,
      by rw [momentTransform_unitSeq_one _ e h1, hc]⟩

/-- **Existence of the Fourier transform.** Let `i² = -1`. The Wick rotation of the Laplace
transform is the pairing with `exp_q(i ξ X)` on every endomorphism, and on sequences of moments it
is a bijection onto power series that turns the dual product into the product. -/
theorem fourier_exists {A : Type*} [Ring A] [Algebra R A] {tr : A → R} (ht : IsTrace tr)
    (i : R) (hi : i * i = -1) (e ei : ℕ → R) (b : ℕ → ℕ → R) (hei : ∀ n, ei n * e n = 1)
    (hb : ∀ i j, e (i + j) * b i j = e i * e j) :
    (∀ Y f : A, fourier i e tr Y f = rescale (-i) (laplace e tr Y f)) ∧
    Function.Bijective (fun m => rescale (-i) (dualLaplace e m)) ∧
    ∀ m m', rescale (-i) (dualLaplace e (dualMul b m m'))
      = rescale (-i) (dualLaplace e m) * rescale (-i) (dualLaplace e m') := by
  refine ⟨fun Y f => ?_, ?_, fun m m' => ?_⟩
  · rw [← fourier_pairing ht, fourier_eq_wick]
    rfl
  · have h : (fun m => rescale (-i) (dualLaplace e m)) = momentTransform i e :=
      funext fun m => (fourier_eq_wick i e m).symm
    rw [h]
    exact momentTransform_bijective i (-i) (by linear_combination -hi) e ei hei
  · rw [dualLaplace_mul e b hb, map_mul]

/-- **Uniqueness of the Fourier transform.** Let `i² = -1`. The Wick rotation of the Laplace
transform is the only additive homogeneous map from sequences to `R⟦ξ⟧` that turns the dual product
into the product and sends `m₁ = 1` to `i ξ`. -/
theorem fourier_characterisation (i : R) (hi : i * i = -1) (e ei : ℕ → R) (b : ℕ → ℕ → R)
    (hei : ∀ n, ei n * e n = 1) (hb : ∀ i j, e (i + j) * b i j = e i * e j) (h0 : e 0 = 1)
    (h1 : e 1 = 1) (Λ : (ℕ → R) → PowerSeries R) :
    ((∀ m m', Λ (fun n => m n + m' n) = Λ m + Λ m') ∧ (∀ r m, Λ (fun n => r * m n) = C r * Λ m) ∧
      (∀ m m', Λ (dualMul b m m') = Λ m * Λ m') ∧ Λ (unitSeq 1) = C i * X) ↔
      Λ = fun m => rescale (-i) (dualLaplace e m) := by
  have h : (fun m => rescale (-i) (dualLaplace e m)) = momentTransform i e :=
    funext fun m => (fourier_eq_wick i e m).symm
  rw [h]
  constructor
  · rintro ⟨ha, hs, hm, ho⟩
    exact momentTransform_unique i (-i) (by linear_combination -hi) e ei b hei hb h0 h1 Λ ha hs hm ho
  · rintro rfl
    exact ⟨momentTransform_add _ e, momentTransform_smul _ e, momentTransform_mul _ e b hb,
      momentTransform_unitSeq_one _ e h1⟩

end QOU.Core.MomentTransformUnique
