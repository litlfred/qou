import QOU.PreTranscription.T2QuantumSl3ColourModel

set_option autoImplicit false

/-!
# A colour strand crossing the determinant: the volume form fixes the braiding scale

Beans `qou-omyv`, `qou-ni4b`. The clauses on the colour braiding (Hecke, braid relation, chirality)
are unchanged when the Jimbo braiding `Ř` on `W = R³` is multiplied by a unit `κ`. The volume form is
not: a morphism `𝟙 ⟶ W ⊗ W ⊗ W` must pass through a `W` strand without a scalar, because the braiding
is natural and is the identity on `𝟙`.

* `strand_past_vol`: carrying a `W` strand across the `q`-volume tensor `w` by three crossings gives
  `w ⊗ x ↦ q · x ⊗ w`, and `vol_past_strand` gives the same scalar for the opposite crossing.
* `scaled_strand_past_vol`: with `κŘ` the scalar is `κ³ q`.
* `natural_iff`: so `w` is natural for `κŘ` exactly when `κ³ q = 1`.
* `monodromy_vol`: the double crossing of the determinant with `W` is `(κ³ q)²`.
* `scale_exists_iff`: a scale with a natural volume form exists exactly when `q` is the cube of a
  unit of `R`.

So the Hecke, braid and chirality clauses leave `κ` free, and the volume form is what fixes `κ³`. The
remaining choice of `κ` is a cube root of unity. Ring-first; no measured value enters.

Literature: Jimbo (1986); Reshetikhin–Turaev (1990) for the `q^{-1/3}` normalisation of `SU(3)`;
Kazhdan–Wenzl (1993) for the remaining cube root of unity.
-/

namespace QOU.StandardModel.ColourDeterminantCrossing

open QOU.PreTranscription.T2QuantumSl3ColourModel

variable {R : Type*} [CommRing R]

/-- Four-fold tensors on `R³`. -/
abbrev T4 (R : Type*) := Fin 3 → Fin 3 → Fin 3 → Fin 3 → R

/-- `Ř` on factors `1, 2`. -/
def c1 (q qi : R) (t : T4 R) : T4 R := fun a b c d => br q qi (fun x y => t x y c d) a b
/-- `Ř` on factors `2, 3`. -/
def c2 (q qi : R) (t : T4 R) : T4 R := fun a b c d => br q qi (fun x y => t a x y d) b c
/-- `Ř` on factors `3, 4`. -/
def c3 (q qi : R) (t : T4 R) : T4 R := fun a b c d => br q qi (fun x y => t a b x y) c d

/-- `w ⊗ x`. -/
def volTensor (qi : R) (x : Fin 3 → R) : T4 R := fun a b c d => vol qi a b c * x d
/-- `x ⊗ w`. -/
def tensorVol (qi : R) (x : Fin 3 → R) : T4 R := fun a b c d => x a * vol qi b c d

/-- **A `W` strand crosses the determinant with the scalar `q`.** -/
theorem strand_past_vol (q qi : R) (hq : q * qi = 1) (x : Fin 3 → R) :
    c1 q qi (c2 q qi (c3 q qi (volTensor qi x))) = fun a b c d => q * tensorVol qi x a b c d := by
  funext a b c d
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [c1, c2, c3, br, volTensor, tensorVol, vol] <;> grind

/-- The opposite crossing has the same scalar. -/
theorem vol_past_strand (q qi : R) (hq : q * qi = 1) (x : Fin 3 → R) :
    c3 q qi (c2 q qi (c1 q qi (tensorVol qi x))) = fun a b c d => q * volTensor qi x a b c d := by
  funext a b c d
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;>
    simp [c1, c2, c3, br, volTensor, tensorVol, vol] <;> grind

lemma br_smul (q qi k : R) (t : T2 R) :
    br q qi (fun a b => k * t a b) = fun a b => k * br q qi t a b := by
  funext a b; simp only [br]; split_ifs <;> ring

/-- With the scaled braiding `κŘ` the strand crosses the determinant with the scalar `κ³ q`. -/
theorem scaled_strand_past_vol (q qi κ : R) (hq : q * qi = 1) (x : Fin 3 → R) :
    (fun a b c d => κ * c1 q qi (fun a b c d => κ * c2 q qi (fun a b c d =>
      κ * c3 q qi (volTensor qi x) a b c d) a b c d) a b c d) =
      fun a b c d => κ ^ 3 * q * tensorVol qi x a b c d := by
  funext a b c d
  have h := congrFun (congrFun (congrFun (congrFun (strand_past_vol q qi hq x) a) b) c) d
  simp only [c1, c2, br_smul] at h ⊢
  linear_combination κ ^ 3 * h

/-- **The volume form fixes the scale.** `w` passes every `W` strand without a scalar, as a morphism
from `𝟙` must, exactly when `κ³ q = 1`. -/
theorem natural_iff (q qi κ : R) (hq : q * qi = 1) :
    (∀ x : Fin 3 → R, (fun a b c d => κ * c1 q qi (fun a b c d => κ * c2 q qi (fun a b c d =>
      κ * c3 q qi (volTensor qi x) a b c d) a b c d) a b c d) = tensorVol qi x) ↔
      κ ^ 3 * q = 1 := by
  constructor
  · intro h
    have h1 := h fun _ => 1
    rw [scaled_strand_past_vol q qi κ hq] at h1
    simpa [tensorVol, vol] using congrFun (congrFun (congrFun (congrFun h1 0) 0) 1) 2
  · intro h x
    rw [scaled_strand_past_vol q qi κ hq]
    funext a b c d
    rw [h, one_mul]

/-- **Monodromy of the determinant with `W`**: the double crossing is `q²` for `Ř`, hence
`(κ³ q)² = κ⁶ q²` for `κŘ` (six crossings). -/
theorem monodromy_vol (q qi : R) (hq : q * qi = 1) (x : Fin 3 → R) :
    c3 q qi (c2 q qi (c1 q qi (c1 q qi (c2 q qi (c3 q qi (volTensor qi x)))))) =
      fun a b c d => q ^ 2 * volTensor qi x a b c d := by
  rw [strand_past_vol q qi hq]
  have h := vol_past_strand q qi hq (fun i => q * x i)
  have e : (fun a b c d => q * tensorVol qi x a b c d) = tensorVol qi fun i => q * x i := by
    funext a b c d; simp only [tensorVol]; ring
  rw [e, h]
  funext a b c d; simp only [volTensor]; ring

/-- **A transparent boson has `κ³ q = 1`.** Trivial monodromy `(κ³ q)² = 1` and trivial
self-braiding `(κ³ q)³ = 1` give the naturality equation; monodromy alone leaves a sign. -/
theorem scale_of_transparent_boson (m : R) (h2 : m ^ 2 = 1) (h3 : m ^ 3 = 1) : m = 1 := by
  linear_combination h3 - m * h2

/-- A scale making the volume form natural exists exactly when `q` is the cube of a unit. -/
theorem scale_exists_iff (q : R) :
    (∃ κ : R, κ ^ 3 * q = 1) ↔ ∃ s : Rˣ, (s : R) ^ 3 = q := by
  constructor
  · rintro ⟨κ, h⟩
    have hκ : κ * (κ ^ 2 * q) = 1 := by linear_combination h
    refine ⟨⟨κ ^ 2 * q, κ, by linear_combination h, hκ⟩, ?_⟩
    change (κ ^ 2 * q) ^ 3 = q
    linear_combination (κ ^ 3 * q ^ 2 + q) * h
  · rintro ⟨s, rfl⟩
    refine ⟨((s⁻¹ : Rˣ) : R), ?_⟩
    rw [← mul_pow, Units.inv_mul, one_pow]

end QOU.StandardModel.ColourDeterminantCrossing
