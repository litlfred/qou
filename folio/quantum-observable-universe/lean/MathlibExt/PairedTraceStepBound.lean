import Mathlib.Algebra.Star.Module
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# Paired traces under Hecke letters — one letter moves `τ (x * star x)` by at most `p²`

Let `A` be a star algebra over an ordered commutative ring `K`, and `τ : A → K` a linear functional
that is tracial (`τ (a * b) = τ (b * a)`) and positive on paired elements (`0 ≤ τ (x * star x)`).
Let `p, p' > 0` with `p * p' = 1` (so `p'` plays the role of `p⁻¹`, and no division is used), and let
`s ∈ A` be self-adjoint with `s * s = 1 + (p - p') • s`, so that `s` has the two eigenvalues `p`
and `-p'`.  Then

  `τ ((s * x) * star (s * x)) = p'² · τ (x * star x) + (p − p') · r`,  with `0 ≤ r ≤ (p + p') · τ (x * star x)`.

## Where it comes from

`R = s + p' • 1` and `S = p • 1 − s` are self-adjoint, `R * R = (p + p') • R`, `S * S = (p + p') • S`,
`R + S = (p + p') • 1`, and `s * s = p'² • 1 + (p − p') • R`.  The trace property turns
`τ (s x x* s)` into `τ (x x* s s)`, and `(p + p') · τ (x x* R) = τ ((R x)(R x)*) ≥ 0`, likewise for `S`.

## Use

With the Hecke normalisation `σᵢ² = 1 + (q − q⁻¹) σᵢ`, every `σᵢ` is a letter for `(q, q⁻¹)` and
every `σᵢ⁻¹ = σᵢ − (q − q⁻¹)` is a letter for `(q⁻¹, q)` (`heckeLetter_inv`).  For `q ≥ 1` a braid
word of length `ℓ` therefore changes `τ (x x*)` by a factor in `[q'^{2ℓ}, q^{2ℓ}]`
(`le_paired_list_prod`, `paired_list_prod_le`).  For the Markov trace of `H₃(q)` the hypotheses
are the trace property and the positivity of the star form.

No numerical value enters this file.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace PairedTraceStepBound

variable {K A : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
  [Ring A] [StarRing A] [Algebra K A] [StarRing K] [TrivialStar K] [StarModule K A]

/-- The paired trace `x ↦ τ (x * star x)`. -/
def paired (τ : A →ₗ[K] K) (x : A) : K := τ (x * star x)

/-- A self-adjoint element whose eigenvalues are `p` and `-p'`. -/
structure HeckeLetter (p p' : K) (s : A) : Prop where
  self_adjoint : star s = s
  quadratic : s * s = 1 + (p - p') • s

/-- A self-adjoint element sandwiched in a paired trace: `(c · τ (x x* e))` is a paired trace
when `e * e = c • e`. -/
lemma trace_mul_quasi_idem (τ : A →ₗ[K] K) (hτ : ∀ a b : A, τ (a * b) = τ (b * a)) (x e : A)
    (c : K) (he : star e = e) (hee : e * e = c • e) :
    c * τ (x * star x * e) = paired τ (e * x) := by
  unfold paired
  rw [star_mul, he]
  calc c * τ (x * star x * e) = τ (x * star x * (e * e)) := by
        rw [hee, mul_smul_comm, map_smul, smul_eq_mul]
    _ = τ (e * (x * star x * e)) := by rw [← mul_assoc, hτ]
    _ = τ (e * x * (star x * e)) := by simp only [mul_assoc]

section letter

variable {p p' : K} {s : A}

/-- **The step identity.** One Hecke letter acts on the paired trace as an interpolation between
`p'²` and `p²`. -/
theorem paired_mul_eq (τ : A →ₗ[K] K) (hτ : ∀ a b : A, τ (a * b) = τ (b * a))
    (hpos : ∀ x : A, 0 ≤ paired τ x) (hp : 0 < p) (hp' : 0 < p') (hpp : p * p' = 1)
    (hs : HeckeLetter p p' s) (x : A) :
    ∃ r : K, 0 ≤ r ∧ r ≤ (p + p') * paired τ x ∧
      paired τ (s * x) = p' * p' * paired τ x + (p - p') * r := by
  set R : A := s + p' • (1 : A)
  set S : A := p • (1 : A) - s
  have hR : star R = R := by simp [R, star_smul, hs.self_adjoint]
  have hS : star S = S := by simp [S, star_smul, hs.self_adjoint]
  have hRR : R * R = (p + p') • R := by
    simp only [R, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul]
    rw [hs.quadratic]
    match_scalars <;> first | ring1 | linear_combination hpp | linear_combination -hpp
  have hSS : S * S = (p + p') • S := by
    simp only [S, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul]
    rw [hs.quadratic]
    match_scalars <;> first | ring1 | linear_combination hpp | linear_combination -hpp
  have hRS : R + S = (p + p') • (1 : A) := by
    simp only [R, S]; module
  have hsq : s * s = (p' * p') • (1 : A) + (p - p') • R := by
    rw [hs.quadratic]; simp only [R]
    match_scalars <;> first | ring1 | linear_combination hpp | linear_combination -hpp
  have hc : 0 < p + p' := by positivity
  refine ⟨τ (x * star x * R), ?_, ?_, ?_⟩
  · have h := trace_mul_quasi_idem τ hτ x R (p + p') hR hRR
    have := hpos (R * x)
    rw [← h] at this
    exact nonneg_of_mul_nonneg_right (by linarith) hc
  · have hR' := trace_mul_quasi_idem τ hτ x R (p + p') hR hRR
    have hS' := trace_mul_quasi_idem τ hτ x S (p + p') hS hSS
    have h1 := hpos (R * x)
    have h2 := hpos (S * x)
    rw [← hR'] at h1
    rw [← hS'] at h2
    have hsum : (p + p') * paired τ x = τ (x * star x * R) + τ (x * star x * S) := by
      rw [← map_add, ← mul_add, hRS, mul_smul_comm, map_smul, mul_one, smul_eq_mul]; rfl
    have hSnn : 0 ≤ τ (x * star x * S) := nonneg_of_mul_nonneg_right (by linarith) hc
    linarith
  · have hrot : paired τ (s * x) = τ (x * star x * (s * s)) := by
      unfold paired
      rw [star_mul, hs.self_adjoint]
      calc τ (s * x * (star x * s)) = τ (s * (x * star x * s)) := by simp only [mul_assoc]
        _ = τ (x * star x * s * s) := by rw [hτ]
        _ = τ (x * star x * (s * s)) := by rw [mul_assoc]
    rw [hrot, hsq, mul_add, map_add, mul_smul_comm, mul_smul_comm, map_smul,
      map_smul, mul_one, smul_eq_mul, smul_eq_mul]
    rfl

/-- One letter for `(q, q')` or `(q', q)`, with `q * q' = 1` and `1 ≤ q`: upper bound `q²`. -/
theorem paired_mul_le (τ : A →ₗ[K] K) (hτ : ∀ a b : A, τ (a * b) = τ (b * a))
    (hpos : ∀ x : A, 0 ≤ paired τ x) {q q' : K} (hq : 1 ≤ q) (hq' : 0 < q') (hqq : q * q' = 1)
    (hp : (p = q ∧ p' = q') ∨ (p = q' ∧ p' = q)) (hs : HeckeLetter p p' s) (x : A) :
    paired τ (s * x) ≤ q * q * paired τ x := by
  have hq0 : 0 < q := lt_of_lt_of_le one_pos hq
  have hq'1 : q' ≤ q := by nlinarith
  have ha := hpos x
  rcases hp with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · obtain ⟨r, hr0, hr1, he⟩ := paired_mul_eq τ hτ hpos hq0 hq' hqq hs x
    rw [he]
    nlinarith [mul_le_mul_of_nonneg_left hr1 (sub_nonneg.mpr hq'1)]
  · obtain ⟨r, hr0, hr1, he⟩ :=
      paired_mul_eq τ hτ hpos hq' hq0 (by rw [mul_comm]; exact hqq) hs x
    rw [he]
    nlinarith [mul_nonneg (sub_nonneg.mpr hq'1) hr0]

/-- One letter, lower bound `q'²`. -/
theorem le_paired_mul (τ : A →ₗ[K] K) (hτ : ∀ a b : A, τ (a * b) = τ (b * a))
    (hpos : ∀ x : A, 0 ≤ paired τ x) {q q' : K} (hq : 1 ≤ q) (hq' : 0 < q') (hqq : q * q' = 1)
    (hp : (p = q ∧ p' = q') ∨ (p = q' ∧ p' = q)) (hs : HeckeLetter p p' s) (x : A) :
    q' * q' * paired τ x ≤ paired τ (s * x) := by
  have hq0 : 0 < q := lt_of_lt_of_le one_pos hq
  have hq'1 : q' ≤ q := by nlinarith
  have ha := hpos x
  rcases hp with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · obtain ⟨r, hr0, hr1, he⟩ := paired_mul_eq τ hτ hpos hq0 hq' hqq hs x
    rw [he]
    nlinarith [mul_nonneg (sub_nonneg.mpr hq'1) hr0]
  · obtain ⟨r, hr0, hr1, he⟩ :=
      paired_mul_eq τ hτ hpos hq' hq0 (by rw [mul_comm]; exact hqq) hs x
    rw [he]
    nlinarith [mul_le_mul_of_nonneg_left hr1 (sub_nonneg.mpr hq'1)]

end letter

/-- **Word bound, upper.** A product of `ℓ` Hecke letters (each `σᵢ` or `σᵢ⁻¹`, for one `q ≥ 1`)
multiplies the paired trace by at most `q^(2ℓ)`. -/
theorem paired_list_prod_le (τ : A →ₗ[K] K) (hτ : ∀ a b : A, τ (a * b) = τ (b * a))
    (hpos : ∀ x : A, 0 ≤ paired τ x) {q q' : K} (hq : 1 ≤ q) (hq' : 0 < q') (hqq : q * q' = 1)
    (w : List A)
    (hw : ∀ s ∈ w, ∃ p p' : K, ((p = q ∧ p' = q') ∨ (p = q' ∧ p' = q)) ∧ HeckeLetter p p' s)
    (x : A) : paired τ (w.prod * x) ≤ (q * q) ^ w.length * paired τ x := by
  induction w with
  | nil => simp
  | cons a w ih =>
    obtain ⟨p, p', hp, ha⟩ := hw a (List.mem_cons_self ..)
    have ih' := ih (fun s hs => hw s (List.mem_cons_of_mem _ hs))
    rw [List.prod_cons, mul_assoc, List.length_cons, pow_succ']
    calc paired τ (a * (w.prod * x)) ≤ q * q * paired τ (w.prod * x) :=
          paired_mul_le τ hτ hpos hq hq' hqq hp ha _
      _ ≤ q * q * ((q * q) ^ w.length * paired τ x) := by
          have hq0 : 0 < q := lt_of_lt_of_le one_pos hq
          apply mul_le_mul_of_nonneg_left ih'; positivity
      _ = q * q * (q * q) ^ w.length * paired τ x := by ring

/-- **Word bound, lower.** The same product multiplies the paired trace by at least `q'^(2ℓ)`. -/
theorem le_paired_list_prod (τ : A →ₗ[K] K) (hτ : ∀ a b : A, τ (a * b) = τ (b * a))
    (hpos : ∀ x : A, 0 ≤ paired τ x) {q q' : K} (hq : 1 ≤ q) (hq' : 0 < q') (hqq : q * q' = 1)
    (w : List A)
    (hw : ∀ s ∈ w, ∃ p p' : K, ((p = q ∧ p' = q') ∨ (p = q' ∧ p' = q)) ∧ HeckeLetter p p' s)
    (x : A) : (q' * q') ^ w.length * paired τ x ≤ paired τ (w.prod * x) := by
  induction w with
  | nil => simp
  | cons a w ih =>
    obtain ⟨p, p', hp, ha⟩ := hw a (List.mem_cons_self ..)
    have ih' := ih (fun s hs => hw s (List.mem_cons_of_mem _ hs))
    rw [List.prod_cons, mul_assoc, List.length_cons, pow_succ']
    calc q' * q' * (q' * q') ^ w.length * paired τ x
        = q' * q' * ((q' * q') ^ w.length * paired τ x) := by ring
      _ ≤ q' * q' * paired τ (w.prod * x) := by
          apply mul_le_mul_of_nonneg_left ih'; positivity
      _ ≤ paired τ (a * (w.prod * x)) := le_paired_mul τ hτ hpos hq hq' hqq hp ha _

/-- **Hecke inverse letter.** If `s` is a letter for `(p, p')`, then `s - (p - p') • 1` (which is
`s⁻¹` when `p * p' = 1`) is a letter for `(p', p)`. -/
lemma heckeLetter_inv {p p' : K} {s : A} (hs : HeckeLetter p p' s) :
    HeckeLetter p' p (s - (p - p') • (1 : A)) where
  self_adjoint := by simp [star_sub, star_smul, hs.self_adjoint]
  quadratic := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    rw [hs.quadratic]
    match_scalars <;> ring

end PairedTraceStepBound
