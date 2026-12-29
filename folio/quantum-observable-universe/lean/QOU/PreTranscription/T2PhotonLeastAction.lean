import QOU.PreTranscription.T2PhotonVertexInversion

/-!
# The photon vertex is the braid of least action among those of exponent sum zero

The action of a three-strand braid `g` is the `q`-degree of its Markov trace with
`z = q³/(q² + 1)`. That trace, multiplied by `(q² + 1)²`, is

  `trace q g = q^w (q⁴ + 1 + q² χ(g))`,

with `w` the exponent sum of `g` and `χ` the trace of the reduced Burau matrix at `t = q⁻²`.

* `trace_skein`, `trace_one`, …, `trace_delta`, `trace_unique`: over any commutative ring and any
  unit `q`, this is the only functional with the Hecke relation in every position and the values of
  the Markov trace on the six normal forms.
* `reciprocal`: for `w = 0`, `χ` is unchanged under `t ↦ t⁻¹`.
* `chi_root`: for `w = 0`, `χ = 2` wherever `t² + t + 1 = 0`.
* `isConj_of_trace_three`: a braid of exponent sum `0` with trace `3` in `SL(2, ℤ)` is conjugate
  to the photon vertex `V = σ₀σ₁⁻¹`.
* `least_action`: for `w = 0`, either `g` is conjugate to `V` and the scaled trace is `q²`,
  or the scaled trace has degree at least `4`. After division by `(q² + 1)²`, of degree `4`:
  the action is `-2` on the conjugates of `V` and at least `0` on every other braid.
* `trace_of_inverts`: on every braid that inverts `V` the scaled trace is `q^w (q⁴ + 1)`, so the
  action is `w`; it is `3` for the electron word `Δ = σ₀σ₁σ₀`.
* `trace_muon`: the muon word `σ₀⁴σ₁⁻¹`, which does not invert `V`, has action `1`. So the electron
  word is not of least action among all braids of exponent sum `3`.

* `photon_electron_muon_action`: these statements together, as degrees in `ℤ[q, q⁻¹]`.

No measured value enters.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.PhotonLeastAction

open QOU.MathlibExt.Braid QOU.Mass.BorromeanWordForcing
open QOU.Mass.BorromeanWordForcing.KernelProof
open QOU.BurauB3
open QOU.PreTranscription.PhotonVertexInversion

section Ring

variable {R : Type*} [CommRing R]

/-- The entries of the reduced Burau image. -/
def en (t : Rˣ) (g : BraidGroup 2) (i j : Fin 2) : R := (burau t g).val i j

/-- The trace of the reduced Burau image. -/
def chi (t : Rˣ) (g : BraidGroup 2) : R := en t g 0 0 + en t g 1 1

/-- Its determinant. -/
def dt (t : Rˣ) (g : BraidGroup 2) : R := en t g 0 0 * en t g 1 1 - en t g 0 1 * en t g 1 0

theorem en_mul (t : Rˣ) (g h : BraidGroup 2) (i j : Fin 2) :
    en t (g * h) i j = en t g i 0 * en t h 0 j + en t g i 1 * en t h 1 j := by
  unfold en
  rw [map_mul]
  exact Fin.sum_univ_two (fun k => (burau t g).val i k * (burau t h).val k j)

theorem en_one (t : Rˣ) : en t 1 0 0 = 1 ∧ en t 1 0 1 = 0 ∧ en t 1 1 0 = 0 ∧ en t 1 1 1 = 1 := by
  simp [en]

theorem en_s0 (t : Rˣ) : en t (σ 0) 0 0 = -(t : R) ∧ en t (σ 0) 0 1 = 1 ∧ en t (σ 0) 1 0 = 0 ∧
    en t (σ 0) 1 1 = 1 := by
  have h : burau t (σ 0) = bu1 t := burau_s1 t
  simp [en, h, bu1]

theorem en_s1 (t : Rˣ) : en t (σ 1) 0 0 = 1 ∧ en t (σ 1) 0 1 = 0 ∧ en t (σ 1) 1 0 = (t : R) ∧
    en t (σ 1) 1 1 = -(t : R) := by
  have h : burau t (σ 1) = bu2 t := burau_s2 t
  simp [en, h, bu2]

theorem en_s0i (t : Rˣ) : en t (σ 0)⁻¹ 0 0 = -((t⁻¹ : Rˣ) : R) ∧
    en t (σ 0)⁻¹ 0 1 = ((t⁻¹ : Rˣ) : R) ∧ en t (σ 0)⁻¹ 1 0 = 0 ∧ en t (σ 0)⁻¹ 1 1 = 1 := by
  have h : burau t (σ 0)⁻¹ = (bu1 t)⁻¹ := by rw [map_inv]; exact congrArg _ (burau_s1 t)
  have e : ∀ i j, en t (σ 0)⁻¹ i j = (bu1 t).inv i j := fun i j => by unfold en; rw [h]; rfl
  simp [e, bu1]

theorem en_s1i (t : Rˣ) : en t (σ 1)⁻¹ 0 0 = 1 ∧ en t (σ 1)⁻¹ 0 1 = 0 ∧ en t (σ 1)⁻¹ 1 0 = 1 ∧
    en t (σ 1)⁻¹ 1 1 = -((t⁻¹ : Rˣ) : R) := by
  have h : burau t (σ 1)⁻¹ = (bu2 t)⁻¹ := by rw [map_inv]; exact congrArg _ (burau_s2 t)
  have e : ∀ i j, en t (σ 1)⁻¹ i j = (bu2 t).inv i j := fun i j => by unfold en; rw [h]; rfl
  simp [e, bu2]

/-- Induction on a braid by multiplying a letter on the right. -/
theorem word_induction {p : BraidGroup 2 → Prop} (one : p 1)
    (h0 : ∀ g, p g → p (g * σ 0)) (h1 : ∀ g, p g → p (g * σ 1))
    (h0i : ∀ g, p g → p (g * (σ 0)⁻¹)) (h1i : ∀ g, p g → p (g * (σ 1)⁻¹)) (g : BraidGroup 2) :
    p g := by
  have hg : g ∈ Subgroup.closure (Set.range (fun i : Fin 2 => (σ i : BraidGroup 2))) := by
    rw [b3_closure]; trivial
  refine Subgroup.closure_induction_right (p := fun g _ => p g) one ?_ ?_ hg
  · rintro x _ _ ⟨i, rfl⟩ hx
    fin_cases i
    · exact h0 x hx
    · exact h1 x hx
  · rintro x _ _ ⟨i, rfl⟩ hx
    fin_cases i
    · exact h0i x hx
    · exact h1i x hx

theorem expSum_mul (g h : BraidGroup 2) : expSum (g * h) = expSum g + expSum h := by
  simp [expSum]

theorem expSum_σ (i : Fin 2) : expSum (σ i) = 1 := by simp [expSum]

theorem dt_mul (t : Rˣ) (g h : BraidGroup 2) : dt t (g * h) = dt t g * dt t h := by
  simp only [dt, en_mul]; ring

theorem dt_eq (t : Rˣ) (g : BraidGroup 2) : dt t g = (((-t) ^ expSum g : Rˣ) : R) := by
  induction g using word_induction with
  | one => simp [dt, en_one, expSum]
  | h0 g ih =>
    rw [dt_mul, ih, expSum_mul, expSum_σ, zpow_add_one]; simp [dt, en_s0]
  | h1 g ih =>
    rw [dt_mul, ih, expSum_mul, expSum_σ, zpow_add_one]; simp [dt, en_s1]
  | h0i g ih =>
    rw [dt_mul, ih, expSum_mul, expSum_inv, expSum_σ, ← sub_eq_add_neg, zpow_sub_one]
    simp [dt, en_s0i]
  | h1i g ih =>
    rw [dt_mul, ih, expSum_mul, expSum_inv, expSum_σ, ← sub_eq_add_neg, zpow_sub_one]
    simp [dt, en_s1i]

theorem dt_zero (t : Rˣ) {g : BraidGroup 2} (h : expSum g = 0) : dt t g = 1 := by
  rw [dt_eq, h]; simp

theorem chi_comm (t : Rˣ) (g h : BraidGroup 2) : chi t (g * h) = chi t (h * g) := by
  simp only [chi, en_mul]; ring

theorem chi_conj (t : Rˣ) {g h : BraidGroup 2} (c : IsConj g h) : chi t g = chi t h := by
  obtain ⟨x, hx⟩ := isConj_iff.mp c
  rw [← hx, chi_comm]; congr 1; group

/-- For determinant one, the trace of the inverse is the trace. -/
theorem chi_inv (t : Rˣ) {g : BraidGroup 2} (h : dt t g = 1) : chi t g⁻¹ = chi t g := by
  have e : ∀ i j, en t (g * g⁻¹) i j = en t 1 i j := fun i j => by rw [mul_inv_cancel]
  have a := e 0 0; have b := e 0 1; have c := e 1 0; have d := e 1 1
  rw [en_mul] at a b c d
  rw [(en_one t).1] at a
  rw [(en_one t).2.1] at b
  rw [(en_one t).2.2.1] at c
  rw [(en_one t).2.2.2] at d
  simp only [dt] at h
  simp only [chi]
  linear_combination (-(en t g⁻¹ 0 0) - en t g⁻¹ 1 1) * h + en t g 1 1 * a - en t g 0 1 * c
    + en t g 0 0 * d - en t g 1 0 * b

/-- **The Burau image at `t⁻¹` against the inverse transpose at `t`**, through the matrix
`[[1 + t⁻¹, 1], [t⁻¹, 1 + t⁻¹]]`. -/
theorem dual (t : Rˣ) (g : BraidGroup 2) :
    en t⁻¹ g 0 0 * (1 + (t⁻¹ : Rˣ)) + en t⁻¹ g 0 1 * (t⁻¹ : Rˣ)
        = (1 + (t⁻¹ : Rˣ)) * en t g⁻¹ 0 0 + en t g⁻¹ 0 1 ∧
    en t⁻¹ g 0 0 + en t⁻¹ g 0 1 * (1 + (t⁻¹ : Rˣ))
        = (1 + (t⁻¹ : Rˣ)) * en t g⁻¹ 1 0 + en t g⁻¹ 1 1 ∧
    en t⁻¹ g 1 0 * (1 + (t⁻¹ : Rˣ)) + en t⁻¹ g 1 1 * (t⁻¹ : Rˣ)
        = (t⁻¹ : Rˣ) * en t g⁻¹ 0 0 + (1 + (t⁻¹ : Rˣ)) * en t g⁻¹ 0 1 ∧
    en t⁻¹ g 1 0 + en t⁻¹ g 1 1 * (1 + (t⁻¹ : Rˣ))
        = (t⁻¹ : Rˣ) * en t g⁻¹ 1 0 + (1 + (t⁻¹ : Rˣ)) * en t g⁻¹ 1 1 := by
  have ht : (t : R) * ((t⁻¹ : Rˣ) : R) = 1 := t.mul_inv
  set u : R := ((t⁻¹ : Rˣ) : R) with hu
  induction g using word_induction with
  | one => simp only [inv_one, en_one]; refine ⟨?_, ?_, ?_, ?_⟩ <;> ring
  | h0 g ih =>
    obtain ⟨a, b, c, d⟩ := ih
    simp only [mul_inv_rev, en_mul, en_s0, en_s0i, ← hu]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination (-u) * a + u * b
    · linear_combination b
    · linear_combination (-u) * c + u * d
    · linear_combination d
  | h1 g ih =>
    obtain ⟨a, b, c, d⟩ := ih
    simp only [mul_inv_rev, en_mul, en_s1, en_s1i, ← hu]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination a
    · linear_combination a - u * b
    · linear_combination c
    · linear_combination c - u * d
  | h0i g ih =>
    obtain ⟨a, b, c, d⟩ := ih
    simp only [mul_inv_rev, inv_inv, en_mul, en_s0, en_s0i]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination (-(t : R)) * a + b + (en t⁻¹ g 0 1 + en t⁻¹ g 0 0) * ht
    · linear_combination b + (en t⁻¹ g 0 0) * ht
    · linear_combination (-(t : R)) * c + d + (en t⁻¹ g 1 1 + en t⁻¹ g 1 0) * ht
    · linear_combination d + (en t⁻¹ g 1 0) * ht
  | h1i g ih =>
    obtain ⟨a, b, c, d⟩ := ih
    simp only [mul_inv_rev, inv_inv, en_mul, en_s1, en_s1i]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination a - en t⁻¹ g 0 1 * ht
    · linear_combination (t : R) * a - (t : R) * b - (en t⁻¹ g 0 0 + en t⁻¹ g 0 1) * ht
    · linear_combination c - en t⁻¹ g 1 1 * ht
    · linear_combination (t : R) * c - (t : R) * d - (en t⁻¹ g 1 0 + en t⁻¹ g 1 1) * ht

/-- `χ` at `t⁻¹` and `χ` of the inverse at `t` agree after multiplication by `1 + t⁻¹ + t⁻²`. -/
theorem reciprocal_mul (t : Rˣ) (g : BraidGroup 2) :
    (1 + ((t⁻¹ : Rˣ) : R) + ((t⁻¹ : Rˣ) : R) ^ 2) * chi t⁻¹ g
      = (1 + ((t⁻¹ : Rˣ) : R) + ((t⁻¹ : Rˣ) : R) ^ 2) * chi t g⁻¹ := by
  obtain ⟨a, b, c, d⟩ := dual t g
  simp only [chi]
  set u : R := ((t⁻¹ : Rˣ) : R)
  linear_combination (1 + u) * a - u * b - c + (1 + u) * d

/-- The common eigenvector of the Burau matrices when `t² + t + 1 = 0`. -/
theorem eigen (t : Rˣ) (ht : (t : R) ^ 2 + t + 1 = 0) (g : BraidGroup 2) :
    -(1 + (t : R)) * en t g 0 0 + en t g 1 0 = -(1 + (t : R)) * dt t g ∧
    -(1 + (t : R)) * en t g 0 1 + en t g 1 1 = dt t g := by
  have hi : (t : R) * ((t⁻¹ : Rˣ) : R) = 1 := t.mul_inv
  have hu : ((t⁻¹ : Rˣ) : R) = -(1 + t) := by
    linear_combination ((t⁻¹ : Rˣ) : R) * ht - ((t : R) + 1) * hi
  induction g using word_induction with
  | one => simp [en_one, dt]
  | h0 g ih =>
    obtain ⟨a, b⟩ := ih
    rw [dt_mul]
    simp only [en_mul, en_s0]
    have e : dt t (σ 0) = -(t : R) := by simp [dt, en_s0]
    rw [e]
    constructor
    · linear_combination (-(t : R)) * a
    · linear_combination a + b
  | h1 g ih =>
    obtain ⟨a, b⟩ := ih
    rw [dt_mul]
    simp only [en_mul, en_s1]
    have e : dt t (σ 1) = -(t : R) := by simp [dt, en_s1]
    rw [e]
    constructor
    · linear_combination a + (t : R) * b - dt t g * ht
    · linear_combination (-(t : R)) * b
  | h0i g ih =>
    obtain ⟨a, b⟩ := ih
    rw [dt_mul]
    simp only [en_mul, en_s0i]
    have e : dt t (σ 0)⁻¹ = -((t⁻¹ : Rˣ) : R) := by simp [dt, en_s0i]
    rw [e, hu]
    constructor
    · linear_combination (1 + (t : R)) * a
    · linear_combination (-(1 + (t : R))) * a + b + dt t g * ht
  | h1i g ih =>
    obtain ⟨a, b⟩ := ih
    rw [dt_mul]
    simp only [en_mul, en_s1i]
    have e : dt t (σ 1)⁻¹ = -((t⁻¹ : Rˣ) : R) := by simp [dt, en_s1i]
    rw [e, hu]
    constructor
    · linear_combination a + b + dt t g * ht
    · linear_combination (1 + (t : R)) * b

/-- **At a root of `t² + t + 1` the trace is `2`** on every braid of exponent sum zero. -/
theorem chi_root (t : Rˣ) (ht : (t : R) ^ 2 + t + 1 = 0) {g : BraidGroup 2} (h : expSum g = 0) :
    chi t g = 2 := by
  obtain ⟨a, b⟩ := eigen t ht g
  have d := dt_zero t h
  rw [d] at a b
  simp only [dt] at d
  simp only [chi]
  linear_combination d + (1 - en t g 0 0) * b + en t g 0 1 * a

/-! ### The Markov trace -/

/-- The Markov trace with `z = q³/(q² + 1)`, multiplied by `(q² + 1)²`. -/
def trace (q : Rˣ) (g : BraidGroup 2) : R :=
  ((q ^ expSum g : Rˣ) : R) * ((q : R) ^ 4 + 1 + (q : R) ^ 2 * chi (q ^ (-2 : ℤ)) g)

theorem trace_comm (q : Rˣ) (g h : BraidGroup 2) : trace q (g * h) = trace q (h * g) := by
  simp only [trace, chi_comm _ g h, expSum_mul, add_comm]

/-- The Hecke relation `T = (q - q⁻¹) + T⁻¹` in any position. -/
def Skein (q : Rˣ) (f : BraidGroup 2 → R) : Prop :=
  ∀ g x i, f (g * σ i * x) = ((q : R) - ((q⁻¹ : Rˣ) : R)) * f (g * x) + f (g * (σ i)⁻¹ * x)

theorem trace_skein (q : Rˣ) : Skein q (trace q) := by
  intro g x i
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have ht : ((q ^ (-2 : ℤ) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 2 := by
    rw [zpow_neg, ← inv_zpow]; norm_cast
  have hti : (((q ^ (-2 : ℤ))⁻¹ : Rˣ) : R) = (q : R) ^ 2 := by
    rw [zpow_neg, inv_inv]; norm_cast
  have key : ∀ t : Rˣ, chi t (g * σ i * x) = (1 - (t : R)) * chi t (g * x)
      + (t : R) * chi t (g * (σ i)⁻¹ * x) := by
    intro t
    have h : (t : R) * ((t⁻¹ : Rˣ) : R) = 1 := t.mul_inv
    simp only [chi, en_mul]
    fin_cases i
    · simp only [Fin.zero_eta, en_s0, en_s0i]
      linear_combination (-(-(en t g 0 0) * en t x 0 0 + en t g 0 0 * en t x 1 0
        - en t g 1 0 * en t x 0 1 + en t g 1 0 * en t x 1 1)) * h
    · simp only [Fin.mk_one, en_s1, en_s1i]
      linear_combination (en t g 0 1 * en t x 1 0 + en t g 1 1 * en t x 1 1) * h
  simp only [trace, key, expSum_mul, expSum_inv, expSum_σ, ht]
  have e1 : ((q ^ (expSum g + 1 + expSum x) : Rˣ) : R)
      = ((q ^ (expSum g + expSum x) : Rˣ) : R) * q := by
    rw [show expSum g + 1 + expSum x = expSum g + expSum x + 1 by ring, zpow_add_one]; simp
  have e2 : ((q ^ (expSum g + -1 + expSum x) : Rˣ) : R)
      = ((q ^ (expSum g + expSum x) : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) := by
    rw [show expSum g + -1 + expSum x = expSum g + expSum x - 1 by ring, zpow_sub_one]; simp
  rw [e1, e2]
  set u : R := ((q⁻¹ : Rˣ) : R)
  set P : R := ((q ^ (expSum g + expSum x) : Rˣ) : R)
  linear_combination (P * (q : R) ^ 2 * u * (chi (q ^ (-2 : ℤ)) (g * (σ i)⁻¹ * x)
    - chi (q ^ (-2 : ℤ)) (g * x))) * hq

theorem chi_words (t : Rˣ) : chi t 1 = 2 ∧ chi t (σ 0) = 1 - (t : R) ∧ chi t (σ 1) = 1 - (t : R) ∧
    chi t (σ 0 * σ 1) = -(t : R) ∧ chi t (σ 1 * σ 0) = -(t : R) ∧
    chi t (σ 0 * σ 1 * σ 0) = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp only [chi, en_mul, en_one, en_s0, en_s1] <;> ring

/-- The values on the six normal forms: those of the Markov trace, times `(q² + 1)²`. -/
theorem trace_values (q : Rˣ) :
    trace q 1 = ((q : R) ^ 2 + 1) ^ 2 ∧
    trace q (σ 0) = (q : R) ^ 3 * ((q : R) ^ 2 + 1) ∧
    trace q (σ 1) = (q : R) ^ 3 * ((q : R) ^ 2 + 1) ∧
    trace q (σ 0 * σ 1) = (q : R) ^ 6 ∧
    trace q (σ 1 * σ 0) = (q : R) ^ 6 ∧
    trace q (σ 0 * σ 1 * σ 0) = (q : R) ^ 3 * ((q : R) ^ 4 + 1) := by
  have hq : (q : R) ^ 2 * ((q ^ (-2 : ℤ) : Rˣ) : R) = 1 := by
    rw [zpow_neg, ← Units.val_pow_eq_pow_val, ← Units.val_mul]
    norm_cast
    simp
  have z1 : expSum (1 : BraidGroup 2) = 0 := by simp [expSum]
  have p2 : ((q ^ (1 + 1 : ℤ) : Rˣ) : R) = (q : R) ^ 2 := by norm_cast
  have p3 : ((q ^ (1 + 1 + 1 : ℤ) : Rˣ) : R) = (q : R) ^ 3 := by norm_cast
  obtain ⟨c1, c2, c3, c4, c5, c6⟩ := chi_words (q ^ (-2 : ℤ))
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp only [trace, c1, c2, c3, c4, c5, c6, expSum_mul, expSum_σ, z1, p2, p3, zpow_zero, zpow_one,
      Units.val_one]
  · ring
  · linear_combination (-(q : R)) * hq
  · linear_combination (-(q : R)) * hq
  · linear_combination (-(q : R) ^ 2) * hq
  · linear_combination (-(q : R) ^ 2) * hq
  · ring

/-- **A functional with the Hecke relation in every position is determined by its values on the six
normal forms.** -/
theorem skein_zero (q : Rˣ) (g : BraidGroup 2) : ∀ f : BraidGroup 2 → R, Skein q f →
    f 1 = 0 → f (σ 0) = 0 → f (σ 1) = 0 → f (σ 0 * σ 1) = 0 → f (σ 1 * σ 0) = 0 →
    f (σ 0 * σ 1 * σ 0) = 0 → f g = 0 := by
  have br : (σ 0 * σ 1 * σ 0 : BraidGroup 2) = σ 1 * σ 0 * σ 1 := braid_rel
  have pos : ∀ (f : BraidGroup 2 → R) (i : Fin 2), Skein q f →
      f 1 = 0 → f (σ 0) = 0 → f (σ 1) = 0 → f (σ 0 * σ 1) = 0 → f (σ 1 * σ 0) = 0 →
      f (σ 0 * σ 1 * σ 0) = 0 →
      f (σ i) = 0 ∧ f (σ 0 * σ i) = 0 ∧ f (σ 1 * σ i) = 0 ∧ f (σ 0 * σ 1 * σ i) = 0 ∧
        f (σ 1 * σ 0 * σ i) = 0 ∧ f (σ 0 * σ 1 * σ 0 * σ i) = 0 := by
    intro f i hs h1 h2 h3 h4 h5 h6
    have sq : ∀ g i, f (g * σ i * σ i) = ((q : R) - ((q⁻¹ : Rˣ) : R)) * f (g * σ i) + f g := by
      intro g i
      have := hs g (σ i) i
      rwa [inv_mul_cancel_right] at this
    have h6' : f (σ 1 * σ 0 * σ 1) = 0 := by rw [← br]; exact h6
    fin_cases i
    · refine ⟨h2, ?_, h5, h6, ?_, ?_⟩
      · have := sq 1 0; simp only [one_mul] at this; simp [this, h1, h2]
      · simp [sq (σ 1) 0, h5, h3]
      · simp [sq (σ 0 * σ 1) 0, h6, h4]
    · refine ⟨h3, h4, ?_, ?_, h6', ?_⟩
      · have := sq 1 1; simp only [one_mul] at this; simp [this, h1, h3]
      · simp [sq (σ 0) 1, h4, h2]
      · show f (σ 0 * σ 1 * σ 0 * σ 1) = 0
        rw [br]; simp [sq (σ 1 * σ 0) 1, h6', h5]
  have shift : ∀ (f : BraidGroup 2 → R) (y : BraidGroup 2), Skein q f →
      Skein q (fun g => f (g * y)) := by
    intro f y hs g x i
    have := hs g (x * y) i
    simpa only [mul_assoc] using this
  have neg : ∀ (f : BraidGroup 2 → R) (g : BraidGroup 2) (i : Fin 2), Skein q f → f g = 0 →
      f (g * σ i) = 0 → f (g * (σ i)⁻¹) = 0 := by
    intro f g i hs a b
    have := hs g 1 i
    simp only [mul_one, a, b, mul_zero, zero_add] at this
    exact this.symm
  induction g using word_induction with
  | one => intro f _ h1 _ _ _ _ _; exact h1
  | h0 g ih =>
    intro f hs h1 h2 h3 h4 h5 h6
    obtain ⟨a, b, c, d, e, k⟩ := pos f 0 hs h1 h2 h3 h4 h5 h6
    exact ih (fun g => f (g * σ 0)) (shift f _ hs) (by simpa using a) b c d e k
  | h1 g ih =>
    intro f hs h1 h2 h3 h4 h5 h6
    obtain ⟨a, b, c, d, e, k⟩ := pos f 1 hs h1 h2 h3 h4 h5 h6
    exact ih (fun g => f (g * σ 1)) (shift f _ hs) (by simpa using a) b c d e k
  | h0i g ih =>
    intro f hs h1 h2 h3 h4 h5 h6
    obtain ⟨a, b, c, d, e, k⟩ := pos f 0 hs h1 h2 h3 h4 h5 h6
    exact ih (fun g => f (g * (σ 0)⁻¹)) (shift f _ hs) (neg f 1 0 hs h1 (by simpa using a))
      (neg f _ 0 hs h2 b) (neg f _ 0 hs h3 c) (neg f _ 0 hs h4 d) (neg f _ 0 hs h5 e)
      (neg f _ 0 hs h6 k)
  | h1i g ih =>
    intro f hs h1 h2 h3 h4 h5 h6
    obtain ⟨a, b, c, d, e, k⟩ := pos f 1 hs h1 h2 h3 h4 h5 h6
    exact ih (fun g => f (g * (σ 1)⁻¹)) (shift f _ hs) (neg f 1 1 hs h1 (by simpa using a))
      (neg f _ 1 hs h2 b) (neg f _ 1 hs h3 c) (neg f _ 1 hs h4 d) (neg f _ 1 hs h5 e)
      (neg f _ 1 hs h6 k)

/-- **`trace` is the Markov trace**: the only functional with the Hecke relation in every position
and the Markov values on the six normal forms. -/
theorem trace_unique (q : Rˣ) (f : BraidGroup 2 → R) (hs : Skein q f)
    (h1 : f 1 = ((q : R) ^ 2 + 1) ^ 2) (h2 : f (σ 0) = (q : R) ^ 3 * ((q : R) ^ 2 + 1))
    (h3 : f (σ 1) = (q : R) ^ 3 * ((q : R) ^ 2 + 1)) (h4 : f (σ 0 * σ 1) = (q : R) ^ 6)
    (h5 : f (σ 1 * σ 0) = (q : R) ^ 6)
    (h6 : f (σ 0 * σ 1 * σ 0) = (q : R) ^ 3 * ((q : R) ^ 4 + 1)) : f = trace q := by
  obtain ⟨t1, t2, t3, t4, t5, t6⟩ := trace_values q
  funext g
  refine sub_eq_zero.mp (skein_zero q g (fun g => f g - trace q g) ?_ ?_ ?_ ?_ ?_ ?_ ?_)
  · intro g x i
    have a := hs g x i; have b := trace_skein q g x i
    show f _ - trace q _ = _ * (f _ - trace q _) + (f _ - trace q _)
    rw [a, b]; ring
  all_goals simp only [h1, h2, h3, h4, h5, h6, t1, t2, t3, t4, t5, t6, sub_self]

/-! ### The inverters of the photon vertex -/

theorem en_zpow_delta_sq (t : Rˣ) (k : ℤ) :
    en t ((delta ^ 2) ^ k) 0 0 = (((t ^ 3) ^ k : Rˣ) : R) ∧ en t ((delta ^ 2) ^ k) 0 1 = 0 ∧
    en t ((delta ^ 2) ^ k) 1 0 = 0 ∧ en t ((delta ^ 2) ^ k) 1 1 = (((t ^ 3) ^ k : Rˣ) : R) := by
  have h : burau t ((delta ^ 2) ^ k) = scalU ((t ^ 3) ^ k) := by
    rw [map_zpow, burau_delta_sq, map_zpow]
  unfold en
  rw [h, scalU_val]
  simp

/-- A braid that inverts the photon vertex has `χ = 0`. -/
theorem chi_of_inverts (t : Rˣ) {g : BraidGroup 2} (h : Inverts g) : chi t g = 0 := by
  obtain ⟨n, k, rfl⟩ := (inverts_iff g).mp h
  have h1 : chi t (delta * V ^ n) = 0 := by
    rw [← chi_conj t (isConj_delta_V n)]; exact (chi_words t).2.2.2.2.2
  obtain ⟨a, b, c, d⟩ := en_zpow_delta_sq t k
  simp only [chi] at h1 ⊢
  rw [← mul_assoc, en_mul, en_mul t _ ((delta ^ 2) ^ k), a, b, c, d]
  linear_combination (((t ^ 3) ^ k : Rˣ) : R) * h1

/-- **On every braid that inverts the photon vertex the scaled trace is `q^w (q⁴ + 1)`**: its
action is its exponent sum `w`, which is `3` for the electron word `Δ`. -/
theorem trace_of_inverts (q : Rˣ) {g : BraidGroup 2} (h : Inverts g) :
    trace q g = ((q ^ expSum g : Rˣ) : R) * ((q : R) ^ 4 + 1) := by
  rw [trace, chi_of_inverts _ h]; ring

/-- The muon word `σ₀⁴σ₁⁻¹`, also of exponent sum `3`, has scaled trace
`q⁵ + q - q⁻¹ + q⁻³`: its action is `1`, less than that of the electron word. -/
theorem trace_muon (q : Rˣ) : trace q (σ 0 ^ 4 * (σ 1)⁻¹) =
    (q : R) ^ 5 + q - ((q⁻¹ : Rˣ) : R) + ((q⁻¹ : Rˣ) : R) ^ 3 := by
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have ht : ((q ^ (-2 : ℤ) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ 2 := by
    rw [zpow_neg, ← inv_zpow]; norm_cast
  have hti : (((q ^ (-2 : ℤ))⁻¹ : Rˣ) : R) = (q : R) ^ 2 := by
    rw [zpow_neg, inv_inv]; norm_cast
  have hw : expSum (σ 0 ^ 4 * (σ 1)⁻¹) = 3 := by simp [expSum]
  have p3 : ((q ^ (3 : ℤ) : Rˣ) : R) = (q : R) ^ 3 := by norm_cast
  have e : (σ 0 ^ 4 * (σ 1)⁻¹ : BraidGroup 2) = σ 0 * σ 0 * σ 0 * σ 0 * (σ 1)⁻¹ := by
    simp only [pow_succ, pow_zero, one_mul]
  rw [trace, hw, p3, e]
  simp only [chi, en_mul, en_s0, en_s1i, ht, hti]
  set u : R := ((q⁻¹ : Rˣ) : R)
  linear_combination (-(q : R) ^ 3 * ((q : R) * u + 1)
    + (q : R) * (((q : R) * u) ^ 3 + ((q : R) * u) ^ 2 + (q : R) * u + 1)
    + (u ^ 3 - u) * (((q : R) * u) ^ 4 + ((q : R) * u) ^ 3 + ((q : R) * u) ^ 2 + (q : R) * u + 1))
    * hq

end Ring

/-! ### Trace three in `SL(2, ℤ)` -/

theorem φ_s0 : φ (σ 0) 0 0 = 1 ∧ φ (σ 0) 0 1 = 1 ∧ φ (σ 0) 1 0 = 0 ∧ φ (σ 0) 1 1 = 1 := by
  simp [φ, burauNeg_σ, burauGen]

theorem φ_s1 : φ (σ 1) 0 0 = 1 ∧ φ (σ 1) 0 1 = 0 ∧ φ (σ 1) 1 0 = -1 ∧ φ (σ 1) 1 1 = 1 := by
  simp [φ, burauNeg_σ, burauGen]

/-- The entries of an inverse. -/
theorem φ_inv (g : BraidGroup 2) : φ g⁻¹ 0 0 = φ g 1 1 ∧ φ g⁻¹ 0 1 = -φ g 0 1 ∧
    φ g⁻¹ 1 0 = -φ g 1 0 ∧ φ g⁻¹ 1 1 = φ g 0 0 := by
  have e : ∀ i j, φ (g * g⁻¹) i j = φ 1 i j := fun i j => by rw [mul_inv_cancel]
  have a := e 0 0; have b := e 0 1; have c := e 1 0; have d := e 1 1
  rw [φ_entry, φ_one] at a b c d
  simp at a b c d
  have h := φ_det g
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination (-(φ g⁻¹ 0 0)) * h + φ g 1 1 * a - φ g 0 1 * c
  · linear_combination (-(φ g⁻¹ 0 1)) * h + φ g 1 1 * b - φ g 0 1 * d
  · linear_combination (-(φ g⁻¹ 1 0)) * h + φ g 0 0 * c - φ g 1 0 * a
  · linear_combination (-(φ g⁻¹ 1 1)) * h + φ g 0 0 * d - φ g 1 0 * b

/-- Conjugation by a braid, in entries. -/
theorem φ_conj (x g : BraidGroup 2) :
    φ (x * g * x⁻¹) 0 0 = (φ x 0 0 * φ g 0 0 + φ x 0 1 * φ g 1 0) * φ x 1 1
      - (φ x 0 0 * φ g 0 1 + φ x 0 1 * φ g 1 1) * φ x 1 0 ∧
    φ (x * g * x⁻¹) 0 1 = -(φ x 0 0 * φ g 0 0 + φ x 0 1 * φ g 1 0) * φ x 0 1
      + (φ x 0 0 * φ g 0 1 + φ x 0 1 * φ g 1 1) * φ x 0 0 ∧
    φ (x * g * x⁻¹) 1 0 = (φ x 1 0 * φ g 0 0 + φ x 1 1 * φ g 1 0) * φ x 1 1
      - (φ x 1 0 * φ g 0 1 + φ x 1 1 * φ g 1 1) * φ x 1 0 ∧
    φ (x * g * x⁻¹) 1 1 = -(φ x 1 0 * φ g 0 0 + φ x 1 1 * φ g 1 0) * φ x 0 1
      + (φ x 1 0 * φ g 0 1 + φ x 1 1 * φ g 1 1) * φ x 0 0 := by
  obtain ⟨a, b, c, d⟩ := φ_inv x
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [φ_entry, φ_entry, φ_entry] <;> simp only [a, b, c, d] <;> ring

theorem isConj_V_inv : IsConj V⁻¹ V := by
  have h : IsConj V V⁻¹ := isConj_iff.mpr ⟨delta, delta_inverts⟩
  exact h.symm

/-- Equal images and exponent sum zero give equal braids up to conjugacy. -/
theorem isConj_of_entries {g h : BraidGroup 2} (hg : expSum g = 0) (hh : expSum h = 0)
    (e : ∀ i j, φ g i j = φ h i j) : IsConj g h := by
  refine isConj_of_burauNeg_isConj' (by simpa [expSum] using hg) (by simpa [expSum] using hh) ?_
  have : burauNeg g = burauNeg h := Subtype.ext (funext fun i => funext fun j => e i j)
  rw [this]

theorem expSum_conj (x g : BraidGroup 2) : expSum (x * g * x⁻¹) = expSum g := by
  rw [expSum_mul, expSum_mul, expSum_inv]; ring

/-- The integer matrices of trace `3` and determinant `1` that no conjugation by a generator
brings closer to the diagonal. -/
theorem reduced {a b c d : ℤ} (h3 : a + d = 3) (hd : a * d - b * c = 1)
    (hc : ¬ (c ≠ 0 ∧ c.natAbs < (a - d).natAbs)) (hb : ¬ (b ≠ 0 ∧ b.natAbs < (a - d).natAbs)) :
    ((a = 2 ∧ d = 1) ∨ (a = 1 ∧ d = 2)) ∧ ((b = 1 ∧ c = 1) ∨ (b = -1 ∧ c = -1)) := by
  obtain rfl : d = 3 - a := by omega
  have small : ∀ x : ℤ, x * x ≤ 5 → x ≤ 2 ∧ -2 ≤ x := fun x h => ⟨by nlinarith, by nlinarith⟩
  have disc : (a - (3 - a)) * (a - (3 - a)) + 4 * (b * c) = 5 := by linear_combination (-4) * hd
  have nz : b * c ≠ 0 := by
    intro h
    rw [h] at disc
    obtain ⟨h1, h2⟩ := small (a - (3 - a)) (by omega)
    have : a = 1 ∨ a = 2 := by omega
    rcases this with rfl | rfl <;> omega
  have b0 : b ≠ 0 := left_ne_zero_of_mul nz
  have c0 : c ≠ 0 := right_ne_zero_of_mul nz
  have lc : (a - (3 - a)).natAbs ≤ c.natAbs := by by_contra h; exact hc ⟨c0, by omega⟩
  have lb : (a - (3 - a)).natAbs ≤ b.natAbs := by by_contra h; exact hb ⟨b0, by omega⟩
  have hsq : (a - (3 - a)) * (a - (3 - a)) ≤ |b * c| := by
    have := Nat.mul_le_mul lb lc
    rw [Int.abs_eq_natAbs, Int.natAbs_mul, ← Int.natAbs_mul_self]
    exact Int.ofNat_le.mpr this
  have h5 : (a - (3 - a)) * (a - (3 - a)) ≤ 5 := by
    have h0 := mul_self_nonneg (a - (3 - a))
    rcases abs_cases (b * c) with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h] at hsq <;> omega
  obtain ⟨h1, h2⟩ := small _ h5
  have ha : a = 1 ∨ a = 2 := by omega
  have hbc : b * c = 1 := by rcases ha with rfl | rfl <;> omega
  exact ⟨by omega, Int.mul_eq_one_iff_eq_one_or_neg_one.mp hbc⟩

/-- **Trace three.** A braid of exponent sum zero whose image in `SL(2, ℤ)` has trace `3` is
conjugate to the photon vertex. -/
theorem isConj_of_trace_three : ∀ (N : ℕ) (g : BraidGroup 2),
    (φ g 0 0 - φ g 1 1).natAbs ≤ N → expSum g = 0 → φ g 0 0 + φ g 1 1 = 3 → IsConj g V := by
  intro N
  induction N with
  | zero =>
    intro g hN _ h3
    omega
  | succ N ih =>
    intro g hN hw h3
    have hd := φ_det g
    have step : ∀ x : BraidGroup 2,
        (φ (x * g * x⁻¹) 0 0 - φ (x * g * x⁻¹) 1 1).natAbs ≤ N →
        φ (x * g * x⁻¹) 0 0 + φ (x * g * x⁻¹) 1 1 = 3 → IsConj g V := by
      intro x h1 h2
      exact (isConj_iff.mpr ⟨x, rfl⟩ : IsConj g (x * g * x⁻¹)).trans
        (ih _ h1 (by rw [expSum_conj, hw]) h2)
    obtain ⟨p1, p2, p3, p4⟩ := φ_s0
    obtain ⟨m1, m2, m3, m4⟩ := φ_s1
    obtain ⟨p1', p2', p3', p4'⟩ := φ_inv (σ 0)
    obtain ⟨m1', m2', m3', m4'⟩ := φ_inv (σ 1)
    rw [p4] at p1'; rw [p2] at p2'; rw [p3] at p3'; rw [p1] at p4'
    rw [m4] at m1'; rw [m2] at m2'; rw [m3] at m3'; rw [m1] at m4'
    obtain ⟨A0, -, -, A1⟩ := φ_conj (σ 0) g
    obtain ⟨B0, -, -, B1⟩ := φ_conj (σ 0)⁻¹ g
    obtain ⟨C0, -, -, C1⟩ := φ_conj (σ 1) g
    obtain ⟨D0, -, -, D1⟩ := φ_conj (σ 1)⁻¹ g
    replace A0 : φ (σ 0 * g * (σ 0)⁻¹) 0 0 = φ g 0 0 + φ g 1 0 := by
      rw [A0, p1, p2, p3, p4]; ring
    replace A1 : φ (σ 0 * g * (σ 0)⁻¹) 1 1 = φ g 1 1 - φ g 1 0 := by
      rw [A1, p1, p2, p3, p4]; ring
    replace B0 : φ ((σ 0)⁻¹ * g * ((σ 0)⁻¹)⁻¹) 0 0 = φ g 0 0 - φ g 1 0 := by
      rw [B0, p1', p2', p3', p4']; ring
    replace B1 : φ ((σ 0)⁻¹ * g * ((σ 0)⁻¹)⁻¹) 1 1 = φ g 1 1 + φ g 1 0 := by
      rw [B1, p1', p2', p3', p4']; ring
    replace C0 : φ (σ 1 * g * (σ 1)⁻¹) 0 0 = φ g 0 0 + φ g 0 1 := by
      rw [C0, m1, m2, m3, m4]; ring
    replace C1 : φ (σ 1 * g * (σ 1)⁻¹) 1 1 = φ g 1 1 - φ g 0 1 := by
      rw [C1, m1, m2, m3, m4]; ring
    replace D0 : φ ((σ 1)⁻¹ * g * ((σ 1)⁻¹)⁻¹) 0 0 = φ g 0 0 - φ g 0 1 := by
      rw [D0, m1', m2', m3', m4']; ring
    replace D1 : φ ((σ 1)⁻¹ * g * ((σ 1)⁻¹)⁻¹) 1 1 = φ g 1 1 + φ g 0 1 := by
      rw [D1, m1', m2', m3', m4']; ring
    have arith : ∀ a d c : ℤ, a + d = 3 → (a - d).natAbs ≤ N + 1 → c ≠ 0 →
        c.natAbs < (a - d).natAbs →
        (a + c - (d - c)).natAbs ≤ N ∨ (a - c - (d + c)).natAbs ≤ N := by
      intro a d c _ _ _ _; omega
    by_cases hc : φ g 1 0 ≠ 0 ∧ (φ g 1 0).natAbs < (φ g 0 0 - φ g 1 1).natAbs
    · rcases arith _ _ _ h3 hN hc.1 hc.2 with r | r
      · exact step (σ 0) (by rw [A0, A1]; exact r) (by rw [A0, A1]; linear_combination h3)
      · exact step (σ 0)⁻¹ (by rw [B0, B1]; exact r) (by rw [B0, B1]; linear_combination h3)
    by_cases hb : φ g 0 1 ≠ 0 ∧ (φ g 0 1).natAbs < (φ g 0 0 - φ g 1 1).natAbs
    · rcases arith _ _ _ h3 hN hb.1 hb.2 with r | r
      · exact step (σ 1) (by rw [C0, C1]; exact r) (by rw [C0, C1]; linear_combination h3)
      · exact step (σ 1)⁻¹ (by rw [D0, D1]; exact r) (by rw [D0, D1]; linear_combination h3)
    clear A0 A1 B0 B1 C0 C1 D0 D1 arith step
    -- the reduced matrices
    obtain ⟨hD1, hb1⟩ := reduced h3 hd hc hb
    clear hc hb
    obtain ⟨v1, v2, v3, v4⟩ := φ_V
    obtain ⟨w1, w2, w3, w4⟩ := φ_Vinv
    have toV : ∀ h : BraidGroup 2, expSum h = 0 → φ h 0 0 = 2 → φ h 0 1 = 1 → φ h 1 0 = 1 →
        φ h 1 1 = 1 → IsConj h V := by
      intro h e a b c d
      refine isConj_of_entries e exponentSum_V ?_
      intro i j; fin_cases i <;> fin_cases j <;> simp [a, b, c, d, v1, v2, v3, v4]
    have toVi : ∀ h : BraidGroup 2, expSum h = 0 → φ h 0 0 = 1 → φ h 0 1 = -1 → φ h 1 0 = -1 →
        φ h 1 1 = 2 → IsConj h V := by
      intro h e a b c d
      refine (isConj_of_entries e (by rw [expSum_inv, exponentSum_V, neg_zero]) ?_).trans isConj_V_inv
      intro i j; fin_cases i <;> fin_cases j <;> simp [a, b, c, d, w1, w2, w3, w4]
    obtain ⟨E0, E1, E2, E3⟩ := φ_conj (σ 0) g
    have cg : IsConj g (σ 0 * g * (σ 0)⁻¹) := isConj_iff.mpr ⟨σ 0, rfl⟩
    rcases hD1 with ⟨ha, hdd⟩ | ⟨ha, hdd⟩ <;> rcases hb1 with ⟨hB, hC⟩ | ⟨hB, hC⟩ <;>
      simp only [p1, p2, p3, p4, ha, hdd, hB, hC] at E0 E1 E2 E3
    · exact toV g hw ha hB hC hdd
    · exact cg.trans (toVi _ (by rw [expSum_conj, hw]) (by omega) (by omega) (by omega) (by omega))
    · exact cg.trans (toV _ (by rw [expSum_conj, hw]) (by omega) (by omega) (by omega) (by omega))
    · exact toVi g hw ha hB hC hdd

/-! ### The least action -/

section Laurent

open LaurentPolynomial

/-- `χ(g) + t + t⁻¹` over `ℤ[t, t⁻¹]`. -/
noncomputable def shifted (g : BraidGroup 2) : LaurentPolynomial ℤ := chi tL g + T 1 + T (-1)

theorem chi_map {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (t : Rˣ) (g : BraidGroup 2) :
    f (chi t g) = chi (Units.map f.toMonoidHom t) g := by
  have h : ∀ i j, f (en t g i j) = en (Units.map f.toMonoidHom t) g i j := by
    intro i j
    unfold en
    rw [← burau_map]; rfl
  simp only [chi, map_add, h]

/-- **Reciprocity**: for exponent sum zero, `χ` is unchanged under `t ↦ t⁻¹`. -/
theorem reciprocal {g : BraidGroup 2} (h : expSum g = 0) :
    invert (chi tL g) = chi (tL : (LaurentPolynomial ℤ)ˣ) g := by
  have e1 : invert (chi tL g) = chi (tL⁻¹ : (LaurentPolynomial ℤ)ˣ) g := by
    have := chi_map (invert (R := ℤ)).toRingEquiv.toRingHom tL g
    refine this.trans ?_
    congr 1
    apply Units.ext
    show invert (T 1 : LaurentPolynomial ℤ) = T (-1)
    simp
  have e2 := reciprocal_mul (tL : (LaurentPolynomial ℤ)ˣ) g
  rw [chi_inv _ (dt_zero _ h)] at e2
  rw [e1]
  refine mul_left_cancel₀ ?_ e2
  intro h0
  have h1 := congrArg evNeg h0
  have h2 : evNeg (((tL⁻¹ : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ)) = -1 := by
    show evNeg (T (-1)) = -1
    simp [evNeg]
  simp only [map_add, map_one, map_pow, h2, map_zero] at h1
  norm_num at h1

theorem shifted_symm {g : BraidGroup 2} (h : expSum g = 0) (n : ℤ) :
    (shifted g).coeff (-n) = (shifted g).coeff n := by
  have : invert (shifted g) = shifted g := by
    simp only [shifted, map_add, reciprocal h, invert_T, neg_neg]; ring
  rw [← invert_apply, this]

/-- If `χ + t + t⁻¹` is a constant, the constant is `1`. -/
theorem const_eq_one {g : BraidGroup 2} (h : expSum g = 0) {c : ℤ} (hc : shifted g = C c) :
    c = 1 := by
  set N : ℕ := c.natAbs + 1 with hN
  set m : ℕ := N ^ 2 + N + 1 with hm
  have hz : ((N : ZMod m)) ^ 2 + (N : ZMod m) + 1 = 0 := by
    have : ((m : ℕ) : ZMod m) = 0 := ZMod.natCast_self m
    rw [← this, hm]; push_cast; ring
  let t : (ZMod m)ˣ := ⟨(N : ZMod m), -((N : ZMod m) + 1),
    by linear_combination (-1 : ZMod m) * hz, by linear_combination (-1 : ZMod m) * hz⟩
  let f : LaurentPolynomial ℤ →+* ZMod m := eval₂ (Int.castRingHom (ZMod m)) t
  have ft : Units.map f.toMonoidHom tL = t := by
    apply Units.ext
    show f (T 1) = t
    simp [f]
  have h1 := congrArg f hc
  have h2 : f (chi tL g) = 2 := by rw [chi_map, ft]; exact chi_root t hz h
  have h3 : f (T 1) = (N : ZMod m) := by simp [f, t]
  have h4 : f (T (-1)) = -((N : ZMod m) + 1) := by simp [f, t]
  have h5 : f (C c) = (c : ZMod m) := by simp [f]
  simp only [shifted, map_add] at h1
  rw [h2, h3, h4, h5] at h1
  have h6 : ((c - 1 : ℤ) : ZMod m) = 0 := by
    push_cast; linear_combination (-1 : ZMod m) * h1
  have h7 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp h6
  have h8 : (c - 1).natAbs < m := by
    have : (c - 1).natAbs ≤ c.natAbs + 1 := by omega
    have : 0 ≤ N ^ 2 := Nat.zero_le _
    omega
  have := Int.eq_zero_of_abs_lt_dvd h7 (by rw [Int.abs_eq_natAbs]; exact_mod_cast h8)
  omega

/-- For exponent sum zero, `χ + t + t⁻¹ = 1` or some coefficient of positive degree is not zero. -/
theorem dichotomy {g : BraidGroup 2} (h : expSum g = 0) :
    shifted g = 1 ∨ ∃ n : ℤ, 1 ≤ n ∧ (shifted g).coeff n ≠ 0 := by
  by_cases H : ∃ n : ℤ, 1 ≤ n ∧ (shifted g).coeff n ≠ 0
  · exact Or.inr H
  left
  push_neg at H
  have hc : shifted g = C ((shifted g).coeff 0) := by
    ext n
    rw [C_apply]
    split_ifs with hn
    · rw [hn]
    · rcases lt_or_gt_of_ne hn with h1 | h1
      · rw [← shifted_symm h]; exact H (-n) (by omega)
      · exact H n (by omega)
  rw [hc, const_eq_one h hc, map_one]

theorem isConj_of_shifted {g : BraidGroup 2} (h : expSum g = 0) (h1 : shifted g = 1) :
    IsConj g V := by
  refine isConj_of_trace_three _ g le_rfl h ?_
  have e : evNeg (chi tL g) = φ g 0 0 + φ g 1 1 := by
    have h2 := burau_specialise evNeg evNeg_tL g
    have h3 : ∀ i j, evNeg (en tL g i j) = φ g i j := fun i j =>
      congrArg (fun U => (Units.val U) i j) h2
    simp only [chi, map_add, h3]
  have h2 := congrArg evNeg h1
  have h3 : evNeg (T 1) = -1 := evNeg_tL
  have h4 : evNeg (T (-1)) = -1 := by simp [evNeg]
  simp only [shifted, map_add, e, h3, h4, map_one] at h2
  omega

theorem chi_V {R : Type*} [CommRing R] (t : Rˣ) : chi t V = 1 - (t : R) - ((t⁻¹ : Rˣ) : R) := by
  simp only [chi, V, en_mul, en_s0, en_s1i]; ring

/-- `q` as a unit of `ℤ[q, q⁻¹]`. -/
noncomputable abbrev qL : (LaurentPolynomial ℤ)ˣ := tL

theorem trace_shifted {g : BraidGroup 2} (h : expSum g = 0) :
    trace qL g = T 2 * sqInvSub (shifted g) := by
  have e : sqInvSub (chi tL g) = chi (qL ^ (-2 : ℤ)) g := by
    rw [chi_map]; congr 1
    apply Units.ext
    show sqInvSub (T 1) = _
    rw [sqInvSub_T, zpow_neg]
    show T (-2 * 1) = ((tL ^ (2 : ℤ))⁻¹ : (LaurentPolynomial ℤ)ˣ).val
    rw [← inv_zpow, zpow_ofNat, Units.val_pow_eq_pow_val]
    show T (-2 * 1) = (T (-1)) ^ 2
    rw [T_pow]; norm_num
  have hq : ((qL : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = T 1 := rfl
  simp only [trace, h, zpow_zero, Units.val_one, one_mul, shifted, map_add, e, sqInvSub_T, hq,
    T_pow, mul_add, ← T_add]
  norm_num
  ring

theorem sqInvSub_coeff (f : LaurentPolynomial ℤ) (n : ℤ) : (sqInvSub f).coeff (-2 * n) = f.coeff n := by
  have inj : Function.Injective (AddMonoidHom.mulLeft (-2 : ℤ)) :=
    fun a b hab => by simpa using hab
  exact Finsupp.mapDomain_apply_of_injective inj f.coeff n

/-- **Least action.** Let `g` be a three-strand braid of exponent sum zero. Either `g` is conjugate
to the photon vertex `V = σ₀σ₁⁻¹` and its Markov trace, times `(q² + 1)²`, is `q²`; or that product
has degree at least `4`. So the action, the degree of the trace, is `-2` on the conjugates of `V`
and at least `0` on every other braid of exponent sum zero. -/
theorem least_action {g : BraidGroup 2} (h : expSum g = 0) :
    (IsConj g V ∧ trace qL g = T 2) ∨
      (¬ IsConj g V ∧ ∃ n : ℤ, 4 ≤ n ∧ (n : WithBot ℤ) ≤ (trace qL g).degree) := by
  have hV : shifted V = 1 := by
    have h1 : ((tL : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = T 1 := rfl
    have h2 : ((tL⁻¹ : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = T (-1) := rfl
    rw [shifted, chi_V, h1, h2]; ring
  rcases dichotomy h with h1 | ⟨n, hn, hne⟩
  · exact Or.inl ⟨isConj_of_shifted h h1, by rw [trace_shifted h, h1, map_one, mul_one]⟩
  · refine Or.inr ⟨?_, 2 * n + 2, by omega, ?_⟩
    · intro c
      have : shifted g = 1 := by rw [← hV]; simp only [shifted, chi_conj _ c]
      rw [this, ← T_zero, T_apply] at hne
      split_ifs at hne with h0
      · omega
      · exact hne rfl
    · have h2 : (trace qL g).coeff (2 * n + 2) = (shifted g).coeff n := by
        rw [trace_shifted h, ← shifted_symm h, ← sqInvSub_coeff (shifted g)]
        have e : (2 * n + 2 : ℤ) = 2 + -2 * -n := by ring
        rw [e]
        exact (AddMonoidAlgebra.coeff_single_mul_eq_mul_coeff (r := (1 : ℤ)) (-2 * -n)
          fun m _ => add_right_inj 2).trans (one_mul _)
      exact Finset.le_max (Finsupp.mem_support_iff.mpr (by rw [h2]; exact hne))

/-- A braid of exponent sum zero has the least action exactly when it is conjugate to `V`. -/
theorem trace_eq_iff {g : BraidGroup 2} (h : expSum g = 0) : trace qL g = T 2 ↔ IsConj g V := by
  rcases least_action h with ⟨a, b⟩ | ⟨a, n, hn, hd⟩
  · exact ⟨fun _ => a, fun _ => b⟩
  · refine ⟨fun e => ?_, fun c => absurd c a⟩
    rw [e, degree_T] at hd
    have := WithBot.coe_le_coe.mp hd
    omega

/-- The degree is read off from the top coefficient. -/
theorem degree_eq_of_top {f : LaurentPolynomial ℤ} {n : ℤ} (h0 : f.coeff n ≠ 0)
    (h1 : ∀ m, n < m → f.coeff m = 0) : f.degree = n := by
  apply le_antisymm
  · refine Finset.max_le fun m hm => ?_
    by_contra h
    exact (Finsupp.mem_support_iff.mp hm) (h1 m (WithBot.coe_lt_coe.mp (not_le.mp h)))
  · exact Finset.le_max (Finsupp.mem_support_iff.mpr h0)

theorem qL_zpow (n : ℤ) : ((qL ^ n : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = T n := by
  have h : ∀ k : ℕ, ((qL ^ k : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = T k := by
    intro k
    rw [Units.val_pow_eq_pow_val]
    show (T 1) ^ k = _
    rw [T_pow, mul_one]
  obtain ⟨k, rfl | rfl⟩ := n.eq_nat_or_neg
  · rw [zpow_natCast, h]
  · rw [zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]
    show (T (-1)) ^ k = _
    rw [T_pow]; congr 1; ring

/-- The scaled trace of an inverter of `V` has degree `w + 4`: its action is its exponent sum. -/
theorem degree_of_inverts {g : BraidGroup 2} (h : Inverts g) :
    (trace qL g).degree = ((expSum g + 4 : ℤ) : WithBot ℤ) := by
  have e : trace qL g = T (expSum g + 4) + T (expSum g) := by
    have hq : ((qL : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = T 1 := rfl
    rw [trace_of_inverts _ h, qL_zpow, hq, T_pow, mul_add, ← T_add, mul_one]
    norm_num
  rw [e]
  refine degree_eq_of_top ?_ fun m hm => ?_
  · simp [T_apply]
  · rw [AddMonoidAlgebra.coeff_add, Finsupp.add_apply, T_apply, T_apply, if_neg (by omega), if_neg (by omega), add_zero]

/-- The scaled trace of the muon word has degree `5`: its action is `1`. -/
theorem degree_muon : (trace qL (σ 0 ^ 4 * (σ 1)⁻¹)).degree = ((5 : ℤ) : WithBot ℤ) := by
  have e : trace qL (σ 0 ^ 4 * (σ 1)⁻¹) = T 5 + T 1 - T (-1) + T (-3) := by
    have hq : ((qL : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = T 1 := rfl
    have hi : ((qL⁻¹ : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = T (-1) := rfl
    rw [trace_muon, hq, hi, T_pow, T_pow]
    norm_num
  rw [e]
  refine degree_eq_of_top ?_ fun m hm => ?_
  · rw [AddMonoidAlgebra.coeff_add, AddMonoidAlgebra.coeff_sub, AddMonoidAlgebra.coeff_add,
      Finsupp.add_apply, Finsupp.sub_apply, Finsupp.add_apply, T_apply, T_apply, T_apply, T_apply]
    norm_num
  · rw [AddMonoidAlgebra.coeff_add, AddMonoidAlgebra.coeff_sub, AddMonoidAlgebra.coeff_add,
      Finsupp.add_apply, Finsupp.sub_apply, Finsupp.add_apply, T_apply, T_apply, T_apply, T_apply,
      if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]
    norm_num

/-- **The action of the photon vertex, of the electron word and of the muon word.** The action is
the degree of `trace qL g` minus `4`, the degree of `(q² + 1)²`.
1. For exponent sum zero the action is `-2` exactly on the conjugates of `V`, and at least `0` on
   every other braid.
2. A braid that inverts `V` has action equal to its exponent sum; the electron word has action `3`.
3. The muon word, also of exponent sum `3`, does not invert `V` and has action `1`. -/
theorem photon_electron_muon_action :
    (∀ g : BraidGroup 2, expSum g = 0 →
      (IsConj g V ∧ (trace qL g).degree = ((2 : ℤ) : WithBot ℤ)) ∨
      (¬ IsConj g V ∧ ((4 : ℤ) : WithBot ℤ) ≤ (trace qL g).degree)) ∧
    (∀ g : BraidGroup 2, Inverts g → (trace qL g).degree = ((expSum g + 4 : ℤ) : WithBot ℤ)) ∧
    (Inverts delta ∧ (trace qL delta).degree = ((7 : ℤ) : WithBot ℤ)) ∧
    (expSum (σ 0 ^ 4 * (σ 1)⁻¹) = 3 ∧ ¬ Inverts (σ 0 ^ 4 * (σ 1)⁻¹) ∧
      (trace qL (σ 0 ^ 4 * (σ 1)⁻¹)).degree = ((5 : ℤ) : WithBot ℤ)) := by
  refine ⟨fun g h => ?_, fun g h => degree_of_inverts h, ⟨delta_inverts, ?_⟩,
    by simp [expSum], muon_not_inverts, degree_muon⟩
  · rcases least_action h with ⟨a, b⟩ | ⟨a, n, hn, hd⟩
    · exact Or.inl ⟨a, by rw [b, degree_T]⟩
    · exact Or.inr ⟨a, (WithBot.coe_le_coe.mpr hn).trans hd⟩
  · rw [degree_of_inverts delta_inverts, exponentSum_delta]; norm_num

end Laurent

end QOU.PreTranscription.PhotonLeastAction
