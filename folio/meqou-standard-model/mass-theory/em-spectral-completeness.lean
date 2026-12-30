import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Group.Commute.Basic
import Mathlib.Algebra.GroupWithZero.Idempotent
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Ring.Idempotent


/-!
# QOU.Archimedean.EmSpectral — two-strand spectral completeness

LaTeX label: `thm:em-spectral-completeness`

Ring-first content (2026-12-11). `TwoStrand R E` packages the hypothesis of the
theorem: `E = End(A ⊗ A)` is a free `R`-module on `{1, c}`, the braiding `c`
satisfies `(c - λ₊)(c - λ₋) = 0`, and `λ₊ - λ₋` has an inverse `d`. In the
unimodular half-power normalisation `λ₊ = q^{1/2}`, `λ₋ = -q^{-1/2}`, and
`half_power_bezout` gives `d` from the unit `q - q⁻¹`.

`em_spectral_completeness_two_strand` (over an integral domain `R`): the Bezout
idempotents `e₊ = d(c - λ₋)`, `e₋ = d(λ₊ - c)` are nonzero, central and
orthogonal with `e₊ + e₋ = 1`; they are the only such splitting of `1`; each
corner `e± E e±` is `R e±`; `c = λ₊ e₊ + λ₋ e₋` and `λ₊, λ₋` are exactly the
eigenvalues of `c`; an `R`-linear trace adds over the splitting.
`qint_three_add_one` is `[3]_v + 1 = [2]_v²`. No fraction and no real number
is used.

## References
- [jones1987] https://doi.org/10.2307/1971403
-/

namespace QOU.Archimedean.EmSpectral

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- Two-strand data: `E = End(A ⊗ A)` is free over `R` on `{1, c}` and `c`
satisfies `(c - λ₊)(c - λ₋) = 0` with `d·(λ₊ - λ₋) = 1`. -/
structure TwoStrand (R E : Type*) [CommRing R] [Ring E] [Algebra R E] where
  c : E
  lp : R
  lm : R
  d : R
  hd : d * (lp - lm) = 1
  hecke : (c - lp • (1 : E)) * (c - lm • (1 : E)) = 0
  span : ∀ x : E, ∃ a b : R, x = a • (1 : E) + b • c
  indep : ∀ a b : R, a • (1 : E) + b • c = 0 → a = 0 ∧ b = 0

namespace TwoStrand

variable (T : TwoStrand R E)

def ep : E := T.d • (T.c - T.lm • (1 : E))
def em : E := T.d • (T.lp • (1 : E) - T.c)

lemma comm_c (r s : R) : (T.c - r • (1:E)) * (T.c - s • (1:E)) = (T.c - s • (1:E)) * (T.c - r • (1:E)) := by
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
  rw [smul_sub, smul_sub, smul_smul, smul_smul, mul_comm r s]; abel

theorem sum_eq_one : T.ep + T.em = 1 := by
  unfold ep em
  rw [← smul_add, sub_add_sub_cancel', ← sub_smul, smul_smul, T.hd, one_smul]

theorem ep_mul_em : T.ep * T.em = 0 := by
  unfold ep em
  have : (T.lp • (1:E) - T.c) = -(T.c - T.lp • (1:E)) := by abel
  rw [this, smul_mul_smul_comm, mul_neg, T.comm_c, T.hecke, neg_zero, smul_zero]

theorem em_mul_ep : T.em * T.ep = 0 := by
  unfold ep em
  have : (T.lp • (1:E) - T.c) = -(T.c - T.lp • (1:E)) := by abel
  rw [this, smul_mul_smul_comm, neg_mul, T.hecke, neg_zero, smul_zero]

theorem ep_idem : T.ep * T.ep = T.ep := by
  have h := congrArg (fun x => T.ep * x) T.sum_eq_one
  simpa [mul_add, T.ep_mul_em] using h

theorem em_idem : T.em * T.em = T.em := by
  have h := congrArg (fun x => T.em * x) T.sum_eq_one
  simpa [mul_add, T.em_mul_ep] using h

/-- `c = λ₊ e₊ + λ₋ e₋`. -/
theorem c_decomp : T.c = T.lp • T.ep + T.lm • T.em := by
  unfold ep em
  rw [smul_smul, smul_smul, smul_sub, smul_sub, smul_smul, smul_smul]
  have : T.c = (T.lp * T.d - T.lm * T.d) • T.c + ((T.lm * T.d) * T.lp - (T.lp * T.d) * T.lm) • (1:E) := by
    have h1 : T.lp * T.d - T.lm * T.d = 1 := by linear_combination T.hd
    have h2 : (T.lm * T.d) * T.lp - (T.lp * T.d) * T.lm = 0 := by ring
    rw [h1, h2, one_smul, zero_smul, add_zero]
  conv_lhs => rw [this]
  rw [sub_smul, sub_smul]; abel

/-- Every element has eigen-coordinates: `x = α e₊ + β e₋`. -/
theorem coords (x : E) : ∃ α β : R, x = α • T.ep + β • T.em := by
  obtain ⟨a, b, rfl⟩ := T.span x
  refine ⟨a + b * T.lp, a + b * T.lm, ?_⟩
  conv_lhs => rw [← T.sum_eq_one, T.c_decomp]
  simp only [smul_add, add_smul, smul_smul]; abel

/-- `e₊, e₋` are `R`-linearly independent. -/
theorem indep_e (α β : R) (h : α • T.ep + β • T.em = 0) : α = 0 ∧ β = 0 := by
  have h' : (β * T.d * T.lp - α * T.d * T.lm) • (1:E) + (α * T.d - β * T.d) • T.c = 0 := by
    rw [← h]; unfold ep em; module
  obtain ⟨ha, hb⟩ := T.indep _ _ h'
  have hab : α = β := by
    have : α - β = 0 := by linear_combination (T.lp - T.lm) * hb + (β - α) * T.hd
    exact sub_eq_zero.mp this
  subst hab
  have : α = 0 := by linear_combination ha - α * T.hd
  exact ⟨this, this⟩

theorem mul_coords (α β γ δ : R) :
    (α • T.ep + β • T.em) * (γ • T.ep + δ • T.em) = (α * γ) • T.ep + (β * δ) • T.em := by
  simp only [add_mul, mul_add, smul_mul_smul_comm, T.ep_idem, T.em_idem, T.ep_mul_em,
    T.em_mul_ep, smul_zero, add_zero, zero_add]

theorem ep_ne_zero [Nontrivial R] : T.ep ≠ 0 := by
  intro h
  have := (T.indep_e 1 0 (by rw [h, smul_zero, zero_smul, add_zero])).1
  exact one_ne_zero this

theorem em_ne_zero [Nontrivial R] : T.em ≠ 0 := by
  intro h
  have := (T.indep_e 0 1 (by rw [h, smul_zero, zero_smul, zero_add])).2
  exact one_ne_zero this

/-- `e₊, e₋` are central in `E`. -/
theorem ep_central (x : E) : T.ep * x = x * T.ep := by
  obtain ⟨α, β, rfl⟩ := T.coords x
  simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, T.ep_idem, T.em_mul_ep, T.ep_mul_em]

theorem em_central (x : E) : T.em * x = x * T.em := by
  obtain ⟨α, β, rfl⟩ := T.coords x
  simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, T.em_idem, T.em_mul_ep, T.ep_mul_em]

/-- Each corner `e₊ E e₊`, `e₋ E e₋` is `R·e₊`, `R·e₋` (rank one). -/
theorem corner (x : E) : (∃ r : R, T.ep * x * T.ep = r • T.ep) ∧ (∃ r : R, T.em * x * T.em = r • T.em) := by
  obtain ⟨α, β, rfl⟩ := T.coords x
  refine ⟨⟨α, ?_⟩, ⟨β, ?_⟩⟩ <;>
    simp [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, T.ep_idem, T.em_idem, T.em_mul_ep, T.ep_mul_em]

theorem idem_cases [IsDomain R] (f : E) (hf : f * f = f) :
    f = 0 ∨ f = T.ep ∨ f = T.em ∨ f = 1 := by
  obtain ⟨α, β, rfl⟩ := T.coords f
  rw [T.mul_coords] at hf
  have hd : (α * α - α) • T.ep + (β * β - β) • T.em = 0 := by
    rw [sub_smul, sub_smul]; rw [← sub_eq_zero] at hf; rw [← hf]; abel
  obtain ⟨ha, hb⟩ := T.indep_e _ _ hd
  have ha' : α = 0 ∨ α = 1 := by
    have : α * (α - 1) = 0 := by linear_combination ha
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inl h
    · exact Or.inr (sub_eq_zero.mp h)
  have hb' : β = 0 ∨ β = 1 := by
    have : β * (β - 1) = 0 := by linear_combination hb
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inl h
    · exact Or.inr (sub_eq_zero.mp h)
  rcases ha' with rfl | rfl <;> rcases hb' with rfl | rfl
  · left; simp
  · right; right; left; simp
  · right; left; simp
  · right; right; right; simp [T.sum_eq_one]

/-- Uniqueness: a splitting `1 = f + g` into nonzero orthogonal pieces is `{e₊, e₋}`. -/
theorem pair_unique [IsDomain R] (f g : E) (hsum : f + g = 1) (hfg : f * g = 0)
    (hf0 : f ≠ 0) (hg0 : g ≠ 0) :
    (f = T.ep ∧ g = T.em) ∨ (f = T.em ∧ g = T.ep) := by
  have hg : g = 1 - f := eq_sub_of_add_eq' hsum
  have hff : f * f = f := by
    have := congrArg (fun x => f * x) hsum
    simp only [mul_add, hfg, add_zero, mul_one] at this; exact this
  rcases T.idem_cases f hff with h | h | h | h
  · exact absurd h hf0
  · left; refine ⟨h, ?_⟩; rw [hg, h]; exact (eq_sub_of_add_eq' T.sum_eq_one).symm
  · right; refine ⟨h, ?_⟩; rw [hg, h]; exact (eq_sub_of_add_eq T.sum_eq_one).symm
  · exact absurd (by rw [hg, h, sub_self]) hg0

/-- The eigenvalues of `c` on `E` are exactly `λ₊, λ₋`. -/
theorem eigen_iff [IsDomain R] (μ : R) :
    (∃ x : E, x ≠ 0 ∧ T.c * x = μ • x) ↔ (μ = T.lp ∨ μ = T.lm) := by
  have hc : T.c = T.lp • T.ep + T.lm • T.em := T.c_decomp
  constructor
  · rintro ⟨x, hx0, hx⟩
    obtain ⟨α, β, rfl⟩ := T.coords x
    rw [hc, T.mul_coords, smul_add, smul_smul, smul_smul] at hx
    have hd : (T.lp * α - μ * α) • T.ep + (T.lm * β - μ * β) • T.em = 0 := by
      rw [sub_smul, sub_smul, ← sub_eq_zero.mpr hx]; abel
    obtain ⟨ha, hb⟩ := T.indep_e _ _ hd
    by_contra hne
    push_neg at hne
    have hα : α = 0 := by
      have : (T.lp - μ) * α = 0 := by linear_combination ha
      exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr (Ne.symm hne.1))
    have hβ : β = 0 := by
      have : (T.lm - μ) * β = 0 := by linear_combination hb
      exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr (Ne.symm hne.2))
    exact hx0 (by simp [hα, hβ])
  · rintro (rfl | rfl)
    · refine ⟨T.ep, T.ep_ne_zero, ?_⟩
      rw [hc, add_mul, smul_mul_assoc, smul_mul_assoc, T.ep_idem, T.em_mul_ep, smul_zero, add_zero]
    · refine ⟨T.em, T.em_ne_zero, ?_⟩
      rw [hc, add_mul, smul_mul_assoc, smul_mul_assoc, T.em_idem, T.ep_mul_em, smul_zero, zero_add]

/-- Trace completeness: an `R`-linear trace adds over the splitting. -/
theorem trace_split (t : E →ₗ[R] R) : t T.ep + t T.em = t 1 := by
  rw [← map_add, T.sum_eq_one]

/-- **Two-strand spectral completeness** (`thm:em-spectral-completeness`), under
the stated hypothesis that `E` is free on `{1, c}` with `(c - λ₊)(c - λ₋) = 0`
and `λ₊ - λ₋` a unit, over an integral domain `R`:
(1) `e₊, e₋` are nonzero, central, orthogonal, sum to `1`, and are the only
such splitting; (2) each corner `e± E e±` is `R·e±`; (3) `c = λ₊ e₊ + λ₋ e₋`
and `λ₊, λ₋` are exactly the eigenvalues of `c`; (4) any `R`-linear trace adds
over the splitting. -/
theorem em_spectral_completeness_two_strand [IsDomain R] (T : TwoStrand R E) :
    (T.ep + T.em = 1 ∧ T.ep * T.em = 0 ∧ T.ep ≠ 0 ∧ T.em ≠ 0 ∧
      (∀ x, T.ep * x = x * T.ep ∧ T.em * x = x * T.em) ∧
      (∀ f g : E, f + g = 1 → f * g = 0 → f ≠ 0 → g ≠ 0 →
        (f = T.ep ∧ g = T.em) ∨ (f = T.em ∧ g = T.ep))) ∧
    (∀ x, (∃ r : R, T.ep * x * T.ep = r • T.ep) ∧ (∃ r : R, T.em * x * T.em = r • T.em)) ∧
    (T.c = T.lp • T.ep + T.lm • T.em ∧
      ∀ μ : R, (∃ x : E, x ≠ 0 ∧ T.c * x = μ • x) ↔ (μ = T.lp ∨ μ = T.lm)) ∧
    (∀ t : E →ₗ[R] R, t T.ep + t T.em = t 1) :=
  ⟨⟨T.sum_eq_one, T.ep_mul_em, T.ep_ne_zero, T.em_ne_zero,
      fun x => ⟨T.ep_central x, T.em_central x⟩, T.pair_unique⟩,
    T.corner, ⟨T.c_decomp, T.eigen_iff⟩, T.trace_split⟩

end TwoStrand

/-- `[3]_v + 1 = [2]_v²` for a unit `v` (`[2]_v = v + v⁻¹`, `[3]_v = v² + 1 + v⁻²`). -/
theorem qint_three_add_one (v : Rˣ) :
    ((v:R)^2 + 1 + ((v⁻¹ : Rˣ):R)^2) + 1 = ((v:R) + ((v⁻¹ : Rˣ):R))^2 := by
  have h : (v:R) * ((v⁻¹ : Rˣ):R) = 1 := v.mul_inv
  linear_combination (-2 : R) * h

/-- Trace completeness, integer form: if `t 1 = [2]_v²` then `t e₋ = 1 ↔ t e₊ = [3]_v`. -/
theorem trace_singlet_iff (T : TwoStrand R E) (v : Rˣ) (t : E →ₗ[R] R)
    (h1 : t 1 = ((v:R) + ((v⁻¹ : Rˣ):R))^2) :
    t T.em = 1 ↔ t T.ep = (v:R)^2 + 1 + ((v⁻¹ : Rˣ):R)^2 := by
  have hs := T.trace_split t
  rw [h1, ← qint_three_add_one] at hs
  constructor
  · intro h; linear_combination hs - h
  · intro h; linear_combination hs - h

/-- Half-power normalisation: `λ₊ = s`, `λ₋ = -s⁻¹`; if `s² - s⁻²` is a unit, so is `λ₊ - λ₋`. -/
theorem half_power_bezout (s : Rˣ) (h : IsUnit ((s:R)^2 - ((s⁻¹ : Rˣ):R)^2)) :
    ∃ d : R, d * ((s:R) - (-((s⁻¹ : Rˣ):R))) = 1 := by
  obtain ⟨u, hu⟩ := h
  refine ⟨((u⁻¹ : Rˣ):R) * ((s:R) - ((s⁻¹ : Rˣ):R)), ?_⟩
  have : ((u⁻¹ : Rˣ):R) * (u:R) = 1 := u.inv_mul
  rw [hu] at this
  linear_combination this

end QOU.Archimedean.EmSpectral
