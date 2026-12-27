import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.StandardModel.WeakTripletVertex

/-!
# The weak mixing angle on the bidoublet, for every `q`

`prop:weak-mixing-bidoublet`. A triplet field is `A = a₊·uu + a₀·(ud + q·du) + a₋·dd`. The Higgs
doublet is the first strand of the bidoublet, and its vacuum is the singlet `cup q = q·ud - du`.

* `leftLetter`, `rightLetter`: the triplet absorbed by the first strand (weak isospin) and by the
  second strand (its neutral member is hypercharge on the Higgs). `leftLetter_eq_vertex` says that
  the left letter is the vertex of `WeakTripletVertex`, up to the factor `-(q² + 1)`.
* `left_eq_right_on_cup`: the two letters agree on the vacuum, for every `q`.
* `massForm_eq_triplet`: the mass form on the vacuum is `-q` times the invariant form of the
  triplet.
* `mass_split`: with hypercharge the mass form has the weights `g²`, `g² + g'²` and `0` on the
  charged pair, the `Z` and the photon. `mass_relation` deduces `M_W² (g² + g'²) = M_Z² g²` when
  `g² + g'²` is a unit and `q² + 1` is not a zero divisor.
* `invForm_invariant`: the form is invariant under raising and lowering.
* `weight_defect`: another weighting of the two strand states breaks the triplet symmetry. The
  weights of the singlet are the only ones that keep it, up to scale, when `q² - 1` is regular.
* `double_crossing_exponents`, `volume_form_exponent`: the double crossing of two strands of scale
  `l` is `w·q` on the triplet and `w·q⁻³` on the singlet, `w = l² q`, and `l⁵ q = 1` gives
  `w⁵ = q³`.

`mass_split` leaves `g'/g` free: that the exponent of `w` is `g'²/g²` is a reading, stated in the
proposition as a premise. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.WeakMixingBidoublet

open QOU.StandardModel.WeakTripletVertex

variable {R : Type*} [CommRing R]

/-- A triplet field with charged parts `ap`, `am` and neutral part `a0`. -/
structure Triplet (R : Type*) where
  ap : R
  a0 : R
  am : R

/-- The triplet field as a state of two strands. -/
def Triplet.state (q : R) (A : Triplet R) : V2 R := fun i j =>
  A.ap * b2 0 0 i j + A.a0 * (b2 0 1 i j + q * b2 1 0 i j) + A.am * b2 1 1 i j

/-- A triplet absorbed by one strand from the left. -/
def leftStrand (q : R) (A : Triplet R) (v : V1 R) : V1 R :=
  ![-A.a0 * v 0 + q * A.ap * v 1, q ^ 2 * A.a0 * v 1 - A.am * v 0]

/-- A triplet absorbed by one strand from the right. -/
def rightStrand (q : R) (A : Triplet R) (v : V1 R) : V1 R :=
  ![q ^ 2 * A.a0 * v 0 - A.ap * v 1, -A.a0 * v 1 + q * A.am * v 0]

/-- The letters on the bidoublet: on its first strand, and on its second. -/
def leftLetter (q : R) (A : Triplet R) (X : V2 R) : V2 R := fun i j =>
  leftStrand q A (fun a => X a j) i
def rightLetter (q : R) (A : Triplet R) (X : V2 R) : V2 R := fun i j =>
  rightStrand q A (fun b => X i b) j

/-- The left letter is the vertex of the weak triplet, up to the factor `-(q² + 1)`. -/
theorem leftLetter_eq_vertex (q : R) (A : Triplet R) (v : V1 R) :
    vertex q (fun i j k => A.state q i j * v k) = -(q ^ 2 + 1) • leftStrand q A v := by
  ext i
  fin_cases i <;> simp [vertex, Triplet.state, leftStrand, b2] <;> ring

/-- **The two letters agree on the vacuum.** -/
theorem left_eq_right_on_cup (q : R) (A : Triplet R) :
    leftLetter q A (cup q) = rightLetter q A (cup q) := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [leftLetter, rightLetter, leftStrand, rightStrand, cup, b2]
  all_goals ring

/-- The gauge word: the triplet with coupling `g` on the first strand, and the neutral letter `b`
with coupling `g'` on the second. -/
def gaugeWord (q g g' : R) (A : Triplet R) (b : R) (X : V2 R) : V2 R :=
  leftLetter q ⟨g * A.ap, g * A.a0, g * A.am⟩ X - rightLetter q ⟨0, g' * b, 0⟩ X

/-- On the vacuum the gauge word is one triplet letter, with neutral part `g a₀ - g' b`. -/
theorem gaugeWord_on_cup (q g g' : R) (A : Triplet R) (b : R) :
    gaugeWord q g g' A b (cup q)
      = leftLetter q ⟨g * A.ap, g * A.a0 - g' * b, g * A.am⟩ (cup q) := by
  rw [gaugeWord, ← left_eq_right_on_cup]
  funext i j
  fin_cases i <;> fin_cases j <;> simp [leftLetter, leftStrand, cup, b2]
  all_goals ring

/-- Two letters in succession on the first strand, closed with weights `wu`, `wd` on its states. -/
def closed (q wu wd : R) (A B : Triplet R) : R :=
  wu * leftStrand q A (leftStrand q B (b1 0)) 0 + wd * leftStrand q A (leftStrand q B (b1 1)) 1

/-- The mass form: the closure by the singlet, whose weights are `q²` and `1`. -/
def massForm (q : R) (A : Triplet R) : R := closed q (q ^ 2) 1 A A

/-- The invariant form of the triplet: two triplets paired by two nested singlets. -/
def invForm (q : R) (A B : Triplet R) : R :=
  q ^ 2 * A.ap * B.am + A.am * B.ap - q * (q ^ 2 + 1) * A.a0 * B.a0

/-- **The mass form is a multiple of the invariant form,** so without hypercharge the three
members of the triplet have one mass, for every `q`. -/
theorem massForm_eq_triplet (q : R) (A B : Triplet R) :
    closed q (q ^ 2) 1 A B = -q * invForm q A B := by
  simp [closed, leftStrand, b1, invForm]
  ring

/-- Raising a triplet, and lowering it. -/
def Triplet.up (q qi : R) (A : Triplet R) : Triplet R := ⟨(q + qi) * A.a0, A.am, 0⟩
def Triplet.down (q qi : R) (A : Triplet R) : Triplet R := ⟨0, A.ap, (q + qi) * A.a0⟩

theorem state_up (q qi : R) (A : Triplet R) :
    raise2 q qi (A.state q) = (A.up q qi).state q := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [raise2, raise, ki, Triplet.state, Triplet.up, b2]
  all_goals ring

theorem state_down (q qi : R) (A : Triplet R) :
    lower2 q qi (A.state q) = (A.down q qi).state q := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [lower2, lower, kk, Triplet.state, Triplet.down, b2]
  all_goals ring

/-- **`invForm` is invariant** under raising and lowering, with the coproducts of
`WeakTripletVertex`. -/
theorem invForm_invariant (q qi : R) (hq : q * qi = 1) (A B : Triplet R) :
    invForm q (A.up q qi) B + invForm q ⟨qi ^ 2 * A.ap, A.a0, q ^ 2 * A.am⟩ (B.up q qi) = 0 ∧
      invForm q (A.down q qi) ⟨q ^ 2 * B.ap, B.a0, qi ^ 2 * B.am⟩
        + invForm q A (B.down q qi) = 0 := by
  constructor
  · simp [invForm, Triplet.up]
    linear_combination (q * A.a0 * B.am + q * A.am * B.a0) * hq
  · simp [invForm, Triplet.down]
    linear_combination (q * A.a0 * B.ap + q * A.ap * B.a0) * hq

/-- The kinetic form of the triplet and the hypercharge field, with the neutral members
normalised alike. -/
def kinetic (q : R) (A : Triplet R) (b : R) : R :=
  invForm q A A - q * (q ^ 2 + 1) * b ^ 2

/-- **Masses.** Put `a₀ = g Z + g' P` and `b = g P - g' Z`, with `N = g² + g'²`. The kinetic form
is the sum of a charged part, a `Z` part and a photon part, and the mass form is `-q` times the
same sum with the weights `g²`, `N` and `0`. -/
theorem mass_split (q g g' ap am Z P : R) :
    kinetic q ⟨ap, g * Z + g' * P, am⟩ (g * P - g' * Z)
        = (q ^ 2 + 1) * (ap * am) - q * (q ^ 2 + 1) * (g ^ 2 + g' ^ 2) * Z ^ 2
          - q * (q ^ 2 + 1) * (g ^ 2 + g' ^ 2) * P ^ 2 ∧
      massForm q ⟨g * ap, g * (g * Z + g' * P) - g' * (g * P - g' * Z), g * am⟩
        = -q * (g ^ 2 * ((q ^ 2 + 1) * (ap * am))
          + (g ^ 2 + g' ^ 2) * (-q * (q ^ 2 + 1) * (g ^ 2 + g' ^ 2) * Z ^ 2)
          + 0 * (-q * (q ^ 2 + 1) * (g ^ 2 + g' ^ 2) * P ^ 2)) := by
  constructor
  · simp [kinetic, invForm]
    ring
  · rw [massForm, massForm_eq_triplet]
    simp [invForm]
    ring

/-- **The weights are determined,** when `g² + g'²` is a unit and `q² + 1` is not a zero divisor. If
the mass form is `-q` times the charged, `Z` and photon parts of the kinetic form with weights
`mW`, `mZ`, `mP`, then these are `g²`, `g² + g'²` and `0`. So `mW (g² + g'²) = mZ g²`. -/
theorem mass_relation (q qi g g' mW mZ mP : R) (hq : q * qi = 1) (hr : IsRegular (q ^ 2 + 1))
    (hN : IsUnit (g ^ 2 + g' ^ 2))
    (h : ∀ ap am Z P : R,
      massForm q ⟨g * ap, g * (g * Z + g' * P) - g' * (g * P - g' * Z), g * am⟩
        = -q * (mW * ((q ^ 2 + 1) * (ap * am))
          + mZ * (-q * (q ^ 2 + 1) * (g ^ 2 + g' ^ 2) * Z ^ 2)
          + mP * (-q * (q ^ 2 + 1) * (g ^ 2 + g' ^ 2) * P ^ 2))) :
    (mW = g ^ 2 ∧ mZ = g ^ 2 + g' ^ 2 ∧ mP = 0) ∧
      mW * (g ^ 2 + g' ^ 2) = mZ * g ^ 2 := by
  obtain ⟨n, hn⟩ := hN.exists_right_inv
  have a := (h 1 1 0 0).symm.trans (mass_split q g g' 1 1 0 0).2
  have b := (h 0 0 1 0).symm.trans (mass_split q g g' 0 0 1 0).2
  have c := (h 0 0 0 1).symm.trans (mass_split q g g' 0 0 0 1).2
  have hW : mW = g ^ 2 := hr.left (by
    simp only
    linear_combination -qi * a - (q ^ 2 + 1) * (mW - g ^ 2) * hq)
  have hZ : mZ = g ^ 2 + g' ^ 2 := hr.left (by
    simp only
    linear_combination qi ^ 2 * n * b
      - (q ^ 2 + 1) * (mZ - (g ^ 2 + g' ^ 2)) * ((q * qi + 1) * hq + q ^ 2 * qi ^ 2 * hn))
  have hP : mP = 0 := hr.left (by
    simp only
    linear_combination qi ^ 2 * n * c
      - (q ^ 2 + 1) * mP * ((q * qi + 1) * hq + q ^ 2 * qi ^ 2 * hn))
  exact ⟨⟨hW, hZ, hP⟩, by rw [hW, hZ]; ring⟩

/-- **The photon is massless:** the gauge word kills the vacuum when `g a₀ = g' b` and there is no
charged part. -/
theorem photon_kills_vacuum (q g g' P : R) :
    gaugeWord q g g' ⟨0, g' * P, 0⟩ (g * P) (cup q) = 0 := by
  rw [gaugeWord_on_cup]
  funext i j
  fin_cases i <;> fin_cases j <;> simp [leftLetter, leftStrand, cup, b2] <;> ring

/-- With weights `wu`, `wd` the neutral and charged members have masses in the ratio of the
invariant form exactly when this defect vanishes. -/
theorem weight_defect (q wu wd : R) :
    closed q wu wd ⟨0, 1, 0⟩ ⟨0, 1, 0⟩
        + q * closed q wu wd ⟨1, 0, 1⟩ ⟨1, 0, 1⟩
      = (q ^ 2 - 1) * (q ^ 2 * wd - wu) := by
  simp [closed, leftStrand, b1]
  ring

/-- So the weights of the singlet are the only ones that keep the triplet symmetry. -/
theorem weights_forced (q wu wd : R) (hr : IsRegular (q ^ 2 - 1)) :
    closed q wu wd ⟨0, 1, 0⟩ ⟨0, 1, 0⟩
        = -(q * closed q wu wd ⟨1, 0, 1⟩ ⟨1, 0, 1⟩) ↔ wu = q ^ 2 * wd := by
  have h := weight_defect q wu wd
  constructor
  · intro h0
    have : (q ^ 2 - 1) * (q ^ 2 * wd - wu) = (q ^ 2 - 1) * 0 := by linear_combination h0 - h
    linear_combination -(hr.left this)
  · intro h0
    linear_combination h - (q ^ 2 - 1) * h0

/-- The square of the crossing `l σ` has the eigenvalues `(l q)²` and `(l q⁻¹)²`. With `w = l² q`
they are `w q` and `w q⁻³`, the powers `4 T·T'` of `q` times `w`. -/
theorem double_crossing_exponents (q qi l : R) (hq : q * qi = 1) :
    (l * q) ^ 2 = l ^ 2 * q * q ∧ (-(l * qi)) ^ 2 = l ^ 2 * q * qi ^ 3 := by
  refine ⟨by ring, ?_⟩
  linear_combination -(l ^ 2 * qi ^ 2) * hq

/-- The normalisation `l⁵ q = 1` of the joint volume form gives `w⁵ = q³`. -/
theorem volume_form_exponent (q l : R) (h : l ^ 5 * q = 1) : (l ^ 2 * q) ^ 5 = q ^ 3 := by
  linear_combination q ^ 3 * (l ^ 5 * q + 1) * h

/-- `prop:weak-mixing-bidoublet`: the items of the proposition together. -/
theorem weak_mixing_bidoublet (q qi g g' : R) (hq : q * qi = 1) :
    (∀ A : Triplet R, leftLetter q A (cup q) = rightLetter q A (cup q)) ∧
    (∀ A B : Triplet R, closed q (q ^ 2) 1 A B = -q * invForm q A B) ∧
    (IsRegular (q ^ 2 - 1) → ∀ wu wd : R,
      (closed q wu wd ⟨0, 1, 0⟩ ⟨0, 1, 0⟩
        = -(q * closed q wu wd ⟨1, 0, 1⟩ ⟨1, 0, 1⟩) ↔ wu = q ^ 2 * wd)) ∧
    ((∀ P, gaugeWord q g g' ⟨0, g' * P, 0⟩ (g * P) (cup q) = 0) ∧
      ∀ (A : Triplet R) (b : R), gaugeWord q g g' A b (cup q)
        = leftLetter q ⟨g * A.ap, g * A.a0 - g' * b, g * A.am⟩ (cup q)) ∧
    (∀ ap am Z P : R,
      kinetic q ⟨ap, g * Z + g' * P, am⟩ (g * P - g' * Z)
        = (q ^ 2 + 1) * (ap * am) - q * (q ^ 2 + 1) * (g ^ 2 + g' ^ 2) * Z ^ 2
          - q * (q ^ 2 + 1) * (g ^ 2 + g' ^ 2) * P ^ 2 ∧
      massForm q ⟨g * ap, g * (g * Z + g' * P) - g' * (g * P - g' * Z), g * am⟩
        = -q * (g ^ 2 * ((q ^ 2 + 1) * (ap * am))
          + (g ^ 2 + g' ^ 2) * (-q * (q ^ 2 + 1) * (g ^ 2 + g' ^ 2) * Z ^ 2)
          + 0 * (-q * (q ^ 2 + 1) * (g ^ 2 + g' ^ 2) * P ^ 2))) ∧
    (IsRegular (q ^ 2 + 1) → IsUnit (g ^ 2 + g' ^ 2) → ∀ mW mZ mP : R, (∀ ap am Z P : R,
      massForm q ⟨g * ap, g * (g * Z + g' * P) - g' * (g * P - g' * Z), g * am⟩
        = -q * (mW * ((q ^ 2 + 1) * (ap * am))
          + mZ * (-q * (q ^ 2 + 1) * (g ^ 2 + g' ^ 2) * Z ^ 2)
          + mP * (-q * (q ^ 2 + 1) * (g ^ 2 + g' ^ 2) * P ^ 2))) →
      (mW = g ^ 2 ∧ mZ = g ^ 2 + g' ^ 2 ∧ mP = 0) ∧
      mW * (g ^ 2 + g' ^ 2) = mZ * g ^ 2) ∧
    (∀ A B : Triplet R,
      invForm q (A.up q qi) B + invForm q ⟨qi ^ 2 * A.ap, A.a0, q ^ 2 * A.am⟩ (B.up q qi) = 0 ∧
      invForm q (A.down q qi) ⟨q ^ 2 * B.ap, B.a0, qi ^ 2 * B.am⟩
        + invForm q A (B.down q qi) = 0) ∧
    (∀ l : R, ((l * q) ^ 2 = l ^ 2 * q * q ∧ (-(l * qi)) ^ 2 = l ^ 2 * q * qi ^ 3) ∧
      (l ^ 5 * q = 1 → (l ^ 2 * q) ^ 5 = q ^ 3)) :=
  ⟨left_eq_right_on_cup q, massForm_eq_triplet q, fun hr wu wd => weights_forced q wu wd hr,
    ⟨photon_kills_vacuum q g g', gaugeWord_on_cup q g g'⟩, mass_split q g g',
    fun hr hN mW mZ mP => mass_relation q qi g g' mW mZ mP hq hr hN, invForm_invariant q qi hq,
    fun l => ⟨double_crossing_exponents q qi l hq, volume_form_exponent q l⟩⟩

end QOU.StandardModel.WeakMixingBidoublet
