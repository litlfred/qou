import QOU.PreTranscription.T2PhotonVertexInversion

/-!
# The photon vertex and the electron word as a minimal pair

`V = σ₀σ₁⁻¹` is the photon vertex and `Δ = σ₀σ₁σ₀` the electron word in `B₃`, with
`ΔVΔ⁻¹ = V⁻¹`. The relation "`g` inverts `x`" pairs them, and each is shortest for the other.
Length is the number of letters `σ₀^{±1}`, `σ₁^{±1}` of a word.

* `three_le_length`: a word that inverts `V` has at least three letters;
  `length_three`: one with three letters is conjugate to `Δ` or to `Δ⁻¹`.
* `two_le_length`: a non-trivial braid that `Δ` inverts has at least two letters in every word;
  `length_two`: with two letters it is conjugate to `V` or to `V⁻¹`.
* `classFunction_const`: every class function, in particular every trace of a representation, has
  one value on all `ΔVⁿ`. So no trace measures the pairing.

No ring and no measured value enters.
-/

namespace QOU.PreTranscription.PhotonElectronPairing

open QOU.MathlibExt.Braid QOU.Mass.BorromeanWordForcing
open QOU.PreTranscription.PhotonVertexInversion

/-- A letter: `(false, true)` is `σ₀`, `(true, true)` is `σ₁`, and `false` in the second place is
the inverse. -/
abbrev Letter := Bool × Bool

/-- The braid of a letter. -/
def ev : Letter → BraidGroup 2
  | (false, true) => σ 0
  | (false, false) => (σ 0)⁻¹
  | (true, true) => σ 1
  | (true, false) => (σ 1)⁻¹

/-- The braid of a word. -/
def eval (w : List Letter) : BraidGroup 2 := (w.map ev).prod

/-- `Δ` inverts `g`. -/
def InvertedByDelta (g : BraidGroup 2) : Prop := delta * g * delta⁻¹ = g⁻¹

theorem expSum_mul (g h : BraidGroup 2) : expSum (g * h) = expSum g + expSum h := by
  simp [expSum]

theorem expSum_ev (l : Letter) : (expSum (ev l)).natAbs = 1 := by
  rcases l with ⟨_ | _, _ | _⟩ <;> simp [ev, expSum]

/-- The exponent sum is at most the length. -/
theorem natAbs_expSum_le (w : List Letter) : (expSum (eval w)).natAbs ≤ w.length := by
  induction w with
  | nil => simp [eval, expSum]
  | cons l w ih =>
    have h : eval (l :: w) = ev l * eval w := by simp [eval]
    have := expSum_ev l
    rw [h, expSum_mul, List.length_cons]
    omega

/-- **A word that inverts the photon vertex has at least three crossings.** -/
theorem three_le_length {w : List Letter} (h : Inverts (eval w)) : 3 ≤ w.length :=
  (three_le_natAbs h).trans (natAbs_expSum_le w)

/-- **With three crossings it is the electron or the positron**, up to conjugacy. -/
theorem length_three {w : List Letter} (h : Inverts (eval w)) (hw : w.length = 3) :
    IsConj delta (eval w) ∨ IsConj delta⁻¹ (eval w) := by
  have h1 := three_le_natAbs h
  have h2 := natAbs_expSum_le w
  rcases (show expSum (eval w) = 3 ∨ expSum (eval w) = -3 by omega) with h3 | h3
  · exact Or.inl (isConj_delta_of_three h h3)
  · exact Or.inr (isConj_delta_inv_of_neg_three h h3)

/-- A braid that `Δ` inverts has exponent sum zero. -/
theorem expSum_eq_zero {g : BraidGroup 2} (h : InvertedByDelta g) : expSum g = 0 := by
  have h1 := congrArg expSum h
  rw [expSum_mul, expSum_mul, expSum_inv, expSum_inv] at h1
  omega

/-- `Δ` inverts the photon vertex. -/
theorem invertedByDelta_V : InvertedByDelta V := delta_inverts

/-- **A non-trivial braid that the electron word inverts has at least two crossings.** -/
theorem two_le_length {w : List Letter} (h : InvertedByDelta (eval w)) (h1 : eval w ≠ 1) :
    2 ≤ w.length := by
  have h0 := expSum_eq_zero h
  match w, h1, h0 with
  | [], h1, _ => exact absurd rfl h1
  | [l], _, h0 =>
    have := expSum_ev l
    have e : eval [l] = ev l := by simp [eval]
    rw [e] at h0
    omega
  | _ :: _ :: _, _, _ => simp

/-- **With two crossings it is the photon vertex or its inverse**, up to conjugacy. -/
theorem length_two {w : List Letter} (h : InvertedByDelta (eval w)) (h1 : eval w ≠ 1)
    (hw : w.length = 2) : IsConj V (eval w) ∨ IsConj V⁻¹ (eval w) := by
  have h0 := expSum_eq_zero h
  obtain ⟨l, m, rfl⟩ := List.length_eq_two.mp hw
  have e : eval [l, m] = ev l * ev m := by simp [eval]
  rw [e] at h0 h1 ⊢
  rcases l with ⟨_ | _, _ | _⟩ <;> rcases m with ⟨_ | _, _ | _⟩ <;>
    first
    | (exfalso; apply h1; simp [ev]; done)
    | (exfalso; simp [ev, expSum] at h0; done)
    | exact Or.inl (IsConj.refl V)
    | (refine Or.inr (isConj_iff.mpr ⟨1, ?_⟩); simp only [ev, V]; group; done)
    | (refine Or.inl (isConj_iff.mpr ⟨(σ 1)⁻¹, ?_⟩); simp only [ev, V]; group; done)
    | (refine Or.inr (isConj_iff.mpr ⟨(σ 0)⁻¹, ?_⟩); simp only [ev, V]; group)

/-- **No class function, in particular no trace, distinguishes the braids `ΔVⁿ`.** -/
theorem classFunction_const {X : Type*} (f : BraidGroup 2 → X)
    (hf : ∀ g h, f (g * h * g⁻¹) = f h) (n : ℤ) : f (delta * V ^ n) = f delta := by
  obtain ⟨c, hc⟩ := isConj_iff.mp (isConj_delta_V n)
  rw [← hc, hf]

/-- **The minimal pair.** `Δ` inverts `V`, and `Δ`, `V` are the words `σ₀σ₁σ₀`, `σ₀σ₁⁻¹`. A word that
inverts `V` has at least three letters, and with three it is conjugate to `Δ` or `Δ⁻¹`. A word for a
non-trivial braid that `Δ` inverts has at least two letters, and with two it is conjugate to `V` or
`V⁻¹`. Every class function has one value on all `ΔVⁿ`. -/
theorem minimal_pair :
    Inverts delta ∧
    eval [(false, true), (true, true), (false, true)] = delta ∧
    eval [(false, true), (true, false)] = V ∧
    (∀ w, Inverts (eval w) → 3 ≤ w.length ∧
      (w.length = 3 → IsConj delta (eval w) ∨ IsConj delta⁻¹ (eval w))) ∧
    (∀ w, InvertedByDelta (eval w) → eval w ≠ 1 → 2 ≤ w.length ∧
      (w.length = 2 → IsConj V (eval w) ∨ IsConj V⁻¹ (eval w))) ∧
    (∀ (X : Type) (f : BraidGroup 2 → X), (∀ g h, f (g * h * g⁻¹) = f h) →
      ∀ n : ℤ, f (delta * V ^ n) = f delta) :=
  ⟨delta_inverts, by simp [eval, ev, delta, mul_assoc], by simp [eval, ev, V],
    fun _ h => ⟨three_le_length h, length_three h⟩,
    fun _ h h1 => ⟨two_le_length h h1, length_two h h1⟩, fun _ f hf n => classFunction_const f hf n⟩

end QOU.PreTranscription.PhotonElectronPairing
