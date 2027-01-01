/-
# g_A: the Markov premise is the bare closure of the struck strand

Thread "Derive generations, chirality and mixing". Preregistration:
`computations/probes/vud_ga_cabibbo_cayley/PREREGISTRATION-struck-strand.md`.

`conj:weak-axial-cabibbo-cayley` reads `g_A^(0) = (5/3)·τ̂(f₂)`. Main already shows that the
normalised traces on `TL₃` form a one-parameter family (`WeakAxialCabibboCayleyStructure`
§6), that the Markov condition picks the Jones trace, and that the nucleon `(2,1)` block state is
not Markov. This file says where the Markov condition lives.

Let `Ê : TL₃ → TL₂` close the third (struck) strand with the normalised categorical partial
trace: `Ê(1) = 1`, `Ê(U₁) = U₁`, `Ê(U₂) = δ⁻¹`, `Ê(U₁U₂) = Ê(U₂U₁) = δ⁻¹ U₁`. Given a
normalised functional on `TL₂` with value `u` on `U₁`, the state `t₂ ∘ Ê` is `closeStruck δi u`.

* `closeStruck_isTrace_iff`: `t₂ ∘ Ê` is a trace iff `u = δ⁻¹`. Cyclicity carries the `δ⁻¹`
  of the closed struck strand onto the spectator pair.
* `closeStruck_eq_jones`: then it is the Jones (Markov) trace, so `[2]² τ̂(f₂) = [3]`.
* `markov_eq_closeStruck`: every normalised Markov trace on `TL₃` has this form (converse).
* `nucleonBlock_ne_closeStruck`: the nucleon block character is not `2·(t₂ ∘ Ê)` for any `t₂`
  unless `δ² = 2`.

So the premise "read in the Markov state" is exactly "the struck quark's strand is closed by the
bare categorical trace, with nothing inserted". That is a statement about one strand. It is not
forced: the nucleon block reading violates it. Positive extremal traces on `TL_∞` form a
one-parameter family (Wassermann 1981; Moore 2024, Cor. 3.10), so stability across strand counts
does not force it either. No measured value enters. Self-contained (the word table is the one in
`WeakAxialCabibboCayleyStructure`).
-/
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

namespace QOU.StandardModel.GaStruckStrandClosure

/-- The five basis words of `TL₃`: `1, U₁, U₂, U₁U₂, U₂U₁`. -/
inductive TL3Word
  | one | u1 | u2 | u12 | u21
  deriving DecidableEq

open TL3Word

/-- Product of basis words, `w w' = δ^k w''`, as `(k, w'')`. -/
def tl3Mul : TL3Word → TL3Word → ℕ × TL3Word
  | one, w => (0, w)
  | w, one => (0, w)
  | u1, u1 => (1, u1)   | u1, u2 => (0, u12)  | u1, u12 => (1, u12) | u1, u21 => (0, u1)
  | u2, u1 => (0, u21)  | u2, u2 => (1, u2)   | u2, u12 => (0, u2)  | u2, u21 => (1, u21)
  | u12, u1 => (0, u1)  | u12, u2 => (1, u12) | u12, u12 => (0, u12) | u12, u21 => (1, u1)
  | u21, u1 => (1, u21) | u21, u2 => (0, u2)  | u21, u12 => (1, u2) | u21, u21 => (0, u21)

variable {R : Type*} [CommRing R]

/-- A functional on the basis words is a trace iff `t(w w') = t(w' w)` on basis words. -/
def IsTL3Trace (δ : R) (t : TL3Word → R) : Prop :=
  ∀ a b : TL3Word, δ ^ (tl3Mul a b).1 * t (tl3Mul a b).2 = δ ^ (tl3Mul b a).1 * t (tl3Mul b a).2

/-- The Jones (Markov) trace: `t(U_i) = δ⁻¹`, `t(U₁U₂) = t(U₂U₁) = δ⁻²`. -/
def jonesTL3 (δi : R) : TL3Word → R
  | one => 1 | u1 => δi | u2 => δi | u12 => δi ^ 2 | u21 => δi ^ 2

/-- `t₂ ∘ Ê`: close the struck (third) strand with the normalised categorical partial trace,
then evaluate on the spectator pair with `t₂(1) = 1`, `t₂(U₁) = u`. -/
def closeStruck (δi u : R) : TL3Word → R
  | one => 1 | u1 => u | u2 => δi | u12 => δi * u | u21 => δi * u

/-- The nucleon `(2,1)` block character `(2, δ, δ, 1, 1)`. -/
def chi21 (δ : R) : TL3Word → R
  | one => 2 | u1 => δ | u2 => δ | u12 => 1 | u21 => 1

theorem closeStruck_jones (δi : R) : closeStruck δi δi = jonesTL3 δi := by
  funext w; cases w <;> simp [closeStruck, jonesTL3, sq]

theorem jonesTL3_isTrace (δ δi : R) (hδ : δ * δi = 1) : IsTL3Trace δ (jonesTL3 δi) := by
  intro a b; cases a <;> cases b <;> simp [tl3Mul, jonesTL3] <;>
    first
    | ring1
    | linear_combination δi * hδ
    | linear_combination -δi * hδ

/-- **Closing the struck strand gives a trace iff the spectator weight is `δ⁻¹`.** -/
theorem closeStruck_isTrace_iff (δ δi u : R) (hδ : δ * δi = 1) :
    IsTL3Trace δ (closeStruck δi u) ↔ u = δi := by
  constructor
  · intro ht
    have h := ht u12 u21
    simp only [tl3Mul, pow_one, closeStruck] at h
    -- `δ u = δ δ⁻¹`
    linear_combination δi * h - (u - δi) * hδ
  · intro hu; rw [hu, closeStruck_jones]; exact jonesTL3_isTrace δ δi hδ

/-- **Then it is the Jones trace.** -/
theorem closeStruck_eq_jones (δ δi u : R) (hδ : δ * δi = 1)
    (ht : IsTL3Trace δ (closeStruck δi u)) : closeStruck δi u = jonesTL3 δi := by
  rw [(closeStruck_isTrace_iff δ δi u hδ).1 ht, closeStruck_jones]

/-- The depletion under the closed-struck-strand state: `δ² (δ t(1) − t(U₁)) = δ (δ² − 1)`,
i.e. `[2]² τ̂(f₂) = [3]` with `δ = [2]`. -/
theorem closeStruck_jw2 (δ δi u : R) (hδ : δ * δi = 1)
    (ht : IsTL3Trace δ (closeStruck δi u)) :
    δ ^ 2 * (δ * closeStruck δi u one - closeStruck δi u u1) = δ * (δ ^ 2 - 1) := by
  rw [closeStruck_eq_jones δ δi u hδ ht]; simp [jonesTL3]; linear_combination -δ * hδ

/-- **Converse.** A normalised trace with the Markov property `δ t(U₂) = t(1)` closes the struck
strand: it equals `closeStruck δ⁻¹ (t U₁)`. -/
theorem markov_eq_closeStruck (δ δi : R) (hδ : δ * δi = 1) (t : TL3Word → R)
    (ht : IsTL3Trace δ t) (hn : t one = 1) (hM : δ * t u2 = t one) :
    t = closeStruck δi (t u1) := by
  have h1 := ht u12 u21   -- δ t(U₁) = δ t(U₂)
  have h2 := ht u1 u2     -- t(U₁U₂) = t(U₂U₁)
  have h3 := ht u1 u12    -- δ t(U₁U₂) = t(U₁)
  simp only [tl3Mul, pow_one, pow_zero, one_mul] at h1 h2 h3
  have e2 : t u2 = δi := by linear_combination δi * hM + δi * hn - t u2 * hδ
  have e12 : t u12 = δi * t u1 := by linear_combination δi * h3 - t u12 * hδ
  funext w
  cases w <;> simp only [closeStruck]
  · exact hn
  · exact e2
  · exact e12
  · rw [← h2]; exact e12

/-- **The nucleon block is not a closed-struck-strand state** unless `δ² = 2`: if
`χ₍₂,₁₎ = 2·closeStruck δ⁻¹ u` then `δ² = 2`. -/
theorem nucleonBlock_ne_closeStruck (δ δi u : R) (hδ : δ * δi = 1)
    (h : chi21 δ = fun w => 2 * closeStruck δi u w) : δ ^ 2 = 2 := by
  have h2 := congrFun h u2
  simp only [chi21, closeStruck] at h2
  linear_combination δ * h2 + 2 * hδ

/-! ### The two readout layers

`def:quantum-observable-universe` gives two canonical scalar readouts: a closed diagram through
`End(𝟙) ≅ R` (the categorical trace, which is the Jones trace above), and the module trace on a
free fibre. On `TL₃` acting on `V^{⊗3}`, `V` of rank 2, the module trace is `(8, 2δ, 2δ, 2, 2)`
(checked on the R-matrix representation: each `U` is rank one with eigenvalue `δ`). It is a trace,
and it has the Markov property only when `δ² = 4`. So the premise is a choice of readout layer. -/

/-- The module trace of `TL₃` on `V^{⊗3}`, `V` of rank 2 (unnormalised, `tr 1 = 8`). -/
def fibreTrace (δ : R) : TL3Word → R
  | one => 8 | u1 => 2 * δ | u2 => 2 * δ | u12 => 2 | u21 => 2

theorem fibreTrace_isTrace (δ : R) : IsTL3Trace δ (fibreTrace δ) := by
  intro a b; cases a <;> cases b <;> simp [tl3Mul, fibreTrace] <;> ring

/-- **The fibre readout is Markov only when `δ² = 4`.** -/
theorem fibreTrace_markov_iff (δ : R) :
    δ * fibreTrace δ u2 = fibreTrace δ one ↔ 2 * (δ ^ 2 - 4) = 0 := by
  simp only [fibreTrace]; constructor <;> intro h <;> linear_combination h

end QOU.StandardModel.GaStruckStrandClosure
