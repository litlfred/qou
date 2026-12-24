import QOU.StandardModel.ComplexVolumeSignPlacement

/-!
# The Chern–Simons sign fixes only the product of the mirror bit and the `√−1` bit

Owner card 2026-12-11 ("Formalize that CS only fixes the combined bit χ·C, not C alone?",
answer "Yes, add the Lean lemma"). Companion to `ComplexVolumeSignPlacement`.

The complex volume `Vol + i·CS` of a knot `K` and of its mirror `K*` are complex conjugate:
`Vol(K*) = Vol(K)` and `CS(K*) = −CS(K)` (orientation reversal; Neumann–Zagier). The choice
of square root of `−1`, the bit `C`, also acts as complex conjugation: it keeps `Vol` and
negates the coefficient of `i`. So on `Vol + i·CS` the two bits act the same way.

Here the complex volume is a pair `(vol, cs)` in `A × A`, `A` an additive group with a linear order,
with no analytic value. `conjIf c` negates the second entry when `c = true`.

* `cs_conjIf_mirror`: the CS entry read with mirror bit `m` and conjugation bit `c` depends only
  on `xor m c`.
* `readout_mirror_conj`: the sign readout is unchanged when both bits flip.
* `no_readout_recovers_conj`: no function of the sign readout recovers `c` for every `m` and `c`;
  `no_readout_recovers_mirror` is the same for `m`.

So `sign(CS)` determines at most the product `χ·C`. It fixes the mirror bit `χ` only once `C`
is fixed by something else, and `C` only once `χ` is.
-/

namespace QOU.StandardModel.ComplexVolumeSign

variable {A : Type*} [AddCommGroup A] [LinearOrder A]

/-- Complex conjugation on `(vol, cs)` when `c = true`: keep `vol`, negate `cs`. -/
def conjIf (c : Bool) (v : A × A) : A × A := if c then (v.1, -v.2) else v

/-- A complex volume for a knot and its mirror: the mirror is the complex conjugate. -/
structure MirrorConj (V : Bool → A × A) : Prop where
  mirror : V true = conjIf true (V false)

omit [LinearOrder A] in
/-- The CS entry read with mirror bit `m` and conjugation bit `c` depends only on `xor m c`. -/
theorem cs_conjIf_mirror (V : Bool → A × A) (h : MirrorConj V) (m c : Bool) :
    (conjIf c (V m)).2 = (conjIf (xor m c) (V false)).2 := by
  cases m <;> cases c <;> simp [conjIf, h.mirror]

/-- The sign readout of `CS` with mirror bit `m` and conjugation bit `c`. -/
def csSign (V : Bool → A × A) (m c : Bool) : ℚ := sgn (conjIf c (V m)).2

/-- **Flipping both bits leaves the sign readout unchanged.** -/
theorem readout_mirror_conj (V : Bool → A × A) (h : MirrorConj V) (m c : Bool) :
    csSign V (!m) (!c) = csSign V m c := by
  unfold csSign
  rw [cs_conjIf_mirror V h (!m) (!c), cs_conjIf_mirror V h m c]
  cases m <;> cases c <;> rfl

/-- **No function of the CS sign recovers the `√−1` bit `C`.** -/
theorem no_readout_recovers_conj (V : Bool → A × A) (h : MirrorConj V) :
    ¬ ∃ F : ℚ → Bool, ∀ m c, F (csSign V m c) = c := by
  rintro ⟨F, hF⟩
  have h1 := hF false false
  have h2 := hF true true
  rw [← readout_mirror_conj V h false false] at h1
  simp only [Bool.not_false] at h1
  rw [h1] at h2
  exact Bool.false_ne_true h2

/-- **No function of the CS sign recovers the mirror bit `χ`** either, without `C`. -/
theorem no_readout_recovers_mirror (V : Bool → A × A) (h : MirrorConj V) :
    ¬ ∃ F : ℚ → Bool, ∀ m c, F (csSign V m c) = m := by
  rintro ⟨F, hF⟩
  have h1 := hF false false
  have h2 := hF true true
  rw [← readout_mirror_conj V h false false] at h1
  simp only [Bool.not_false] at h1
  rw [h1] at h2
  exact Bool.false_ne_true h2

end QOU.StandardModel.ComplexVolumeSign
