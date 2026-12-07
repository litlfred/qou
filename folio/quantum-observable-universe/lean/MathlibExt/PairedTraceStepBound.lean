import Mathlib.Algebra.Star.Module
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic.Module
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NoncommRing

/-!
# QOU.MathlibExt.PairedTraceStepBound — one Hecke letter moves a paired trace by at most `q²`

Let `A` be a star algebra over an ordered field `K`, and `τ : A → K` a linear functional that is
tracial (`τ (a * b) = τ (b * a)`) and positive on paired elements (`0 ≤ τ (x * star x)`).
Let `s ∈ A` be self-adjoint with `s * s = 1 + (p - p⁻¹) • s` for some `p > 0`, so that `s` has
the two eigenvalues `p` and `-p⁻¹`.  Then left multiplication by `s` changes the paired trace by a
factor between `p⁻²` and `p²`:

  `τ ((s * x) * star (s * x)) = p⁻² · τ (x * star x) + (p² − p⁻²) · b`,  with `0 ≤ b ≤ τ (x * star x)`.

## Where it comes from

`P = (p + p⁻¹)⁻¹ • (s + p⁻¹ • 1)` is a self-adjoint idempotent, and `s * s = p⁻² • 1 + (p² − p⁻²) • P`.
By the trace property `τ (s x x* s) = τ (x x* s s)`, and `b = τ (x x* P) = τ ((P x)(P x)*)`, while
`τ (x x*) − b = τ (((1 − P) x)((1 − P) x)*)`.  Positivity gives both inequalities.

## Use

With the Hecke normalisation `σᵢ² = 1 + (q − q⁻¹) σᵢ`, every `σᵢ` meets the hypothesis with `p = q`
and every `σᵢ⁻¹ = σᵢ − (q − q⁻¹)` meets it with `p = q⁻¹`.  For `q ≥ 1` a braid word of length `ℓ`
therefore changes `tr_M (x x*)` by a factor in `[q^{-2ℓ}, q^{2ℓ}]`
(`pairedTrace_list_prod_le`, `le_pairedTrace_list_prod`).  For the Markov trace of `H₃(q)` the
hypotheses are the trace property and the positivity `prop:markov-gram-star-positive`.

No numerical value enters this file.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.MathlibExt.PairedTraceStepBound

variable {K A : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
  [Ring A] [StarRing A] [Algebra K A] [StarRing K] [TrivialStar K] [StarModule K A]

/-- The paired trace `x ↦ τ (x * star x)`. -/
def paired (τ : A →ₗ[K] K) (x : A) : K := τ (x * star x)

/-- A self-adjoint element whose eigenvalues are `p` and `-p⁻¹`. -/
structure HeckeLetter (p : K) (s : A) : Prop where
  self_adjoint : star s = s
  quadratic : s * s = 1 + (p - p⁻¹) • s

/-- The spectral projection of a Hecke letter onto its `p`-eigenspace. -/
def proj (p : K) (s : A) : A := (p + p⁻¹)⁻¹ • (s + p⁻¹ • (1 : A))

section letter

variable {p : K} {s : A}

lemma proj_star (hs : HeckeLetter p s) : star (proj p s) = proj p s := by
  simp [proj, star_smul, star_add, hs.self_adjoint]

lemma proj_mul_self (hp : 0 < p) (hs : HeckeLetter p s) : proj p s * proj p s = proj p s := by
  have hp0 : p ≠ 0 := hp.ne'
  have hc : p + p⁻¹ ≠ 0 := by positivity
  unfold proj
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul, add_mul, mul_add, one_mul, mul_one]
  rw [hs.quadratic]
  match_scalars <;> field_simp <;> ring

lemma sq_eq_proj (hp : 0 < p) (hs : HeckeLetter p s) :
    s * s = (p⁻¹ * p⁻¹) • (1 : A) + (p * p - p⁻¹ * p⁻¹) • proj p s := by
  have hp0 : p ≠ 0 := hp.ne'
  have hc : p + p⁻¹ ≠ 0 := by positivity
  rw [hs.quadratic, proj]
  match_scalars <;> field_simp <;> ring

/-- A self-adjoint idempotent sandwiched in a paired trace is again a paired trace. -/
lemma trace_mul_idem (τ : A →ₗ[K] K) (hτ : ∀ a b : A, τ (a * b) = τ (b * a)) (x e : A)
    (he : star e = e) (hee : e * e = e) : τ (x * star x * e) = paired τ (e * x) := by
  unfold paired
  rw [star_mul, he]
  calc τ (x * star x * e) = τ (x * star x * e * e) := by rw [mul_assoc (x * star x), hee]
    _ = τ (e * (x * star x * e)) := by rw [hτ]
    _ = τ (e * x * (star x * e)) := by simp only [mul_assoc]

/-- **The step identity.** One Hecke letter acts on the paired trace as an interpolation between
`p⁻²` and `p²`. -/
theorem paired_mul_eq (τ : A →ₗ[K] K) (hτ : ∀ a b : A, τ (a * b) = τ (b * a))
    (hpos : ∀ x : A, 0 ≤ paired τ x) (hp : 0 < p) (hs : HeckeLetter p s) (x : A) :
    ∃ b : K, 0 ≤ b ∧ b ≤ paired τ x ∧
      paired τ (s * x) = (p⁻¹ * p⁻¹) * paired τ x + (p * p - p⁻¹ * p⁻¹) * b := by
  set P := proj p s
  have hP : star P = P := proj_star hs
  have hPP : P * P = P := proj_mul_self hp hs
  have h1P : star (1 - P) = 1 - P := by rw [star_sub, star_one, hP]
  have h1PP : (1 - P) * (1 - P) = 1 - P := by
    rw [sub_mul, mul_sub, mul_sub, hPP, one_mul, mul_one, one_mul]; abel
  refine ⟨τ (x * star x * P), ?_, ?_, ?_⟩
  · rw [trace_mul_idem τ hτ x P hP hPP]; exact hpos _
  · have hsplit : paired τ x = τ (x * star x * P) + τ (x * star x * (1 - P)) := by
      rw [← map_add, ← mul_add]; simp [paired]
    have := hpos ((1 - P) * x)
    rw [← trace_mul_idem τ hτ x (1 - P) h1P h1PP] at this
    linarith
  · have hrot : paired τ (s * x) = τ (x * star x * (s * s)) := by
      unfold paired
      rw [star_mul, hs.self_adjoint]
      calc τ (s * x * (star x * s)) = τ (s * (x * star x * s)) := by simp only [mul_assoc]
        _ = τ (x * star x * s * s) := by rw [hτ]
        _ = τ (x * star x * (s * s)) := by rw [mul_assoc]
    rw [hrot, sq_eq_proj hp hs, mul_add, map_add, mul_smul_comm, mul_smul_comm, map_smul,
      map_smul, mul_one, smul_eq_mul, smul_eq_mul]
    rfl

lemma inv_sq_le_sq {q : K} (hq : 1 ≤ q) : q⁻¹ * q⁻¹ ≤ q * q := by
  have hq0 : 0 < q := lt_of_lt_of_le one_pos hq
  have hqi : q⁻¹ ≤ q := le_trans (inv_le_one_of_one_le₀ hq) hq
  exact mul_le_mul hqi hqi (by positivity) hq0.le

/-- One letter, upper bound: at most `q²`. -/
theorem paired_mul_le (τ : A →ₗ[K] K) (hτ : ∀ a b : A, τ (a * b) = τ (b * a))
    (hpos : ∀ x : A, 0 ≤ paired τ x) {q : K} (hq : 1 ≤ q) (hp : p = q ∨ p = q⁻¹)
    (hs : HeckeLetter p s) (x : A) : paired τ (s * x) ≤ q * q * paired τ x := by
  have hq0 : 0 < q := lt_of_lt_of_le one_pos hq
  have hpp : 0 < p := by rcases hp with h | h <;> rw [h] <;> positivity
  obtain ⟨b, hb0, hb1, he⟩ := paired_mul_eq τ hτ hpos hpp hs x
  have hc : 0 ≤ q * q - q⁻¹ * q⁻¹ := sub_nonneg.mpr (inv_sq_le_sq hq)
  rw [he]
  rcases hp with h | h <;> subst h
  · nlinarith [mul_le_mul_of_nonneg_left hb1 hc]
  · rw [inv_inv]; nlinarith [mul_nonneg hc hb0]

/-- One letter, lower bound: at least `q⁻²`. -/
theorem le_paired_mul (τ : A →ₗ[K] K) (hτ : ∀ a b : A, τ (a * b) = τ (b * a))
    (hpos : ∀ x : A, 0 ≤ paired τ x) {q : K} (hq : 1 ≤ q) (hp : p = q ∨ p = q⁻¹)
    (hs : HeckeLetter p s) (x : A) : q⁻¹ * q⁻¹ * paired τ x ≤ paired τ (s * x) := by
  have hq0 : 0 < q := lt_of_lt_of_le one_pos hq
  have hpp : 0 < p := by rcases hp with h | h <;> rw [h] <;> positivity
  obtain ⟨b, hb0, hb1, he⟩ := paired_mul_eq τ hτ hpos hpp hs x
  have hc : 0 ≤ q * q - q⁻¹ * q⁻¹ := sub_nonneg.mpr (inv_sq_le_sq hq)
  rw [he]
  rcases hp with h | h <;> subst h
  · nlinarith [mul_nonneg hc hb0]
  · rw [inv_inv]; nlinarith [mul_nonneg hc (sub_nonneg.mpr hb1)]

end letter

/-- **Word bound, upper.** A product of `ℓ` Hecke letters (each `σᵢ` or `σᵢ⁻¹`, for one `q ≥ 1`)
multiplies the paired trace by at most `q^(2ℓ)`. -/
theorem pairedTrace_list_prod_le (τ : A →ₗ[K] K) (hτ : ∀ a b : A, τ (a * b) = τ (b * a))
    (hpos : ∀ x : A, 0 ≤ paired τ x) {q : K} (hq : 1 ≤ q) (w : List A)
    (hw : ∀ s ∈ w, ∃ p : K, (p = q ∨ p = q⁻¹) ∧ HeckeLetter p s) (x : A) :
    paired τ (w.prod * x) ≤ (q * q) ^ w.length * paired τ x := by
  induction w with
  | nil => simp
  | cons a w ih =>
    obtain ⟨p, hp, ha⟩ := hw a (List.mem_cons_self ..)
    have ih' := ih (fun s hs => hw s (List.mem_cons_of_mem _ hs))
    rw [List.prod_cons, mul_assoc, List.length_cons, pow_succ']
    calc paired τ (a * (w.prod * x)) ≤ q * q * paired τ (w.prod * x) :=
          paired_mul_le τ hτ hpos hq hp ha _
      _ ≤ q * q * ((q * q) ^ w.length * paired τ x) := by
          apply mul_le_mul_of_nonneg_left ih'; positivity
      _ = q * q * (q * q) ^ w.length * paired τ x := by ring

/-- **Word bound, lower.** The same product multiplies the paired trace by at least `q^(-2ℓ)`. -/
theorem le_pairedTrace_list_prod (τ : A →ₗ[K] K) (hτ : ∀ a b : A, τ (a * b) = τ (b * a))
    (hpos : ∀ x : A, 0 ≤ paired τ x) {q : K} (hq : 1 ≤ q) (w : List A)
    (hw : ∀ s ∈ w, ∃ p : K, (p = q ∨ p = q⁻¹) ∧ HeckeLetter p s) (x : A) :
    (q⁻¹ * q⁻¹) ^ w.length * paired τ x ≤ paired τ (w.prod * x) := by
  have hq0 : 0 < q := lt_of_lt_of_le one_pos hq
  induction w with
  | nil => simp
  | cons a w ih =>
    obtain ⟨p, hp, ha⟩ := hw a (List.mem_cons_self ..)
    have ih' := ih (fun s hs => hw s (List.mem_cons_of_mem _ hs))
    rw [List.prod_cons, mul_assoc, List.length_cons, pow_succ']
    calc q⁻¹ * q⁻¹ * (q⁻¹ * q⁻¹) ^ w.length * paired τ x
        = q⁻¹ * q⁻¹ * ((q⁻¹ * q⁻¹) ^ w.length * paired τ x) := by ring
      _ ≤ q⁻¹ * q⁻¹ * paired τ (w.prod * x) := by
          apply mul_le_mul_of_nonneg_left ih'; positivity
      _ ≤ paired τ (a * (w.prod * x)) := le_paired_mul τ hτ hpos hq hp ha _

/-- **Hecke inverse letter.** If `s` is a Hecke letter for `p`, then `s - (p - p⁻¹) • 1` (which is
`s⁻¹`) is a Hecke letter for `p⁻¹`. -/
lemma heckeLetter_inv {p : K} {s : A} (hp : 0 < p) (hs : HeckeLetter p s) :
    HeckeLetter p⁻¹ (s - (p - p⁻¹) • (1 : A)) where
  self_adjoint := by simp [star_sub, star_smul, hs.self_adjoint]
  quadratic := by
    have hp0 : p ≠ 0 := hp.ne'
    rw [inv_inv]
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    rw [hs.quadratic]
    match_scalars <;> ring

end QOU.MathlibExt.PairedTraceStepBound
