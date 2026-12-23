import QOU.MassTheory.FiveTwoTriangulationDifference
import QOU.MassTheory.PretzelBlochClass

/-!
# The `(−2,3,7)` pretzel class against the `5₂` class

`PretzelBlochClass` proves `C + 3[y] = −σ(ε)`, with `C = 2[−ε] + [ε²]` the pretzel class, `3[y]` the
`5₂` class and `σ(ε) = [ε] + [1 − ε]`. Here `σ(ε)` is decided:

* if `x² − x + 1` and `x² + 1` have roots in `F`, then `σ(ε) = 0` and `C = −3[y]`
  (`pretzelClass_eq_neg`). This covers `ℂ`.
* if `F` has a place with values in `ℤ/5`, then `2σ(ε) ≠ 0` and `C ≠ −3[y]`
  (`pretzelClass_ne_neg`). The trace field `ℚ[y]/(y³ − 2y² + 3y − 1)` has one.

-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Trudy Mat. Inst. Steklova 183 (1991) 217-239.
-- Ref: [dupont-sah1982] Dupont, Sah, Scissors congruences II, J. Pure Appl. Algebra 25 (1982) 159-195.
-/

namespace QOU.Archimedean.PretzelFiveTwoComparison

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass
  QOU.Archimedean.FiveTwoShapeBloch QOU.Archimedean.PreBlochSymmetry
  QOU.Archimedean.PreBlochPlace QOU.Archimedean.PretzelBloch
  QOU.Archimedean.FiveTwoTriangulationDifference

section

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F] {y : F}
  (hy : y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0)
include hy

/-- `σ(ε) = σ(y)`. -/
theorem reflSum_eps : reflSum (y ^ 2 - y + 1) = reflSum y := by
  obtain ⟨h0, h1, he⟩ := isUnit_shape hy
  refine reflSum_eq ⟨he, ?_, h0, h1, ?_⟩
  · rw [show 1 - (y ^ 2 - y + 1) = y * (1 - y) by ring]
    exact h0.mul h1
  · rw [show y ^ 2 - y + 1 - y = (1 - y) * (1 - y) by ring]
    exact h1.mul h1

/-- `C + 3[y] + σ(y) = 0`. -/
theorem pretzelClass_add : pretzelClass (y ^ 2 - y + 1) + fiveTwoClass y + reflSum y = 0 := by
  rw [← reflSum_eps hy]
  exact pretzelClass_add_fiveTwo_eq_neg_refl hy

/-- The pretzel class is minus the `5₂` class exactly when `σ(y) = 0`. -/
theorem pretzelClass_eq_neg_iff :
    pretzelClass (y ^ 2 - y + 1) = -fiveTwoClass y ↔ reflSum y = 0 := by
  have h := pretzelClass_add hy
  rw [eq_neg_iff_add_eq_zero]
  constructor
  · intro e; rwa [e, zero_add] at h
  · intro e; rwa [e, add_zero] at h

/-- **The pretzel class is minus the `5₂` class** when `x² − x + 1` and `x² + 1` have roots. -/
theorem pretzelClass_eq_neg {ζ i : F} (hζ : ζ ^ 2 - ζ + 1 = 0) (hi : i ^ 2 = -1) :
    pretzelClass (y ^ 2 - y + 1) = -fiveTwoClass y := by
  rw [pretzelClass_eq_neg_iff hy, reflSum_eq (admissible_phi6 hy hζ)]
  exact reflSum_of_phi6 hζ hi

/-- **The pretzel class is not minus the `5₂` class** when `F` has a place in `ℤ/5`. -/
theorem pretzelClass_ne_neg (P : Place F (ZMod 5)) :
    pretzelClass (y ^ 2 - y + 1) ≠ -fiveTwoClass y := by
  have : Fact (1 < 5) := ⟨by decide⟩
  obtain ⟨h0, h1, -⟩ := isUnit_shape hy
  rw [Ne, pretzelClass_eq_neg_iff hy]
  intro h
  exact two_smul_reflSum_ne P modFive (by decide) h0 h1 (by rw [h, smul_zero])

end

/-- **Bundled statement of `prop:pre-archimedean-pretzel-237-bloch-class`.** Items 1 to 4 are
`pretzel_bloch_class_statement`, with the second sentences of items 3 and 4. Item 5: the pretzel
class is minus the `5₂` class if `x² − x + 1` and `x² + 1` have roots in `F`, and it is not over the
trace field. -/
theorem pretzel_five_two_statement {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]
    [DecidableEq TraceField] :
    (∀ ε : F, ε ^ 3 + ε ^ 2 - 1 = 0 →
      (∀ w : F, w = (1 + w) ^ 2 * (1 - w) → w ^ 3 + w ^ 2 - 1 = 0) ∧
      (∀ w : F, w = -((1 + w) ^ 2 * (1 - w)) → w ^ 3 + w ^ 2 - 2 * w - 1 = 0) ∧
      pretzelClass ε ∈ BlochGroup F ∧
      (6 : ℕ) • (pretzelClass ε + (6 : ℕ) • cls ε) = 0 ∧
      pretzelClass ε + (6 : ℕ) • cls ε + (cls ε + cls (1 - ε)) = 0) ∧
    (∀ y : F, y ^ 3 - 2 * y ^ 2 + 3 * y - 1 = 0 →
      (6 : ℕ) • (pretzelClass (y ^ 2 - y + 1) + fiveTwoClass y) = 0 ∧
      pretzelClass (y ^ 2 - y + 1) + fiveTwoClass y +
        (cls (y ^ 2 - y + 1) + cls (1 - (y ^ 2 - y + 1))) = 0 ∧
      ∀ ζ i : F, ζ ^ 2 - ζ + 1 = 0 → i ^ 2 = -1 →
        pretzelClass (y ^ 2 - y + 1) = -fiveTwoClass y) ∧
    pretzelClass ((AdjoinRoot.root _ : TraceField) ^ 2 - AdjoinRoot.root _ + 1) ≠
      -fiveTwoClass (AdjoinRoot.root _ : TraceField) :=
  ⟨fun _ h => pretzel_bloch_class_statement h,
    fun _ hy => ⟨six_smul_pretzelClass_add_fiveTwo hy, pretzelClass_add_fiveTwo_eq_neg_refl hy,
      fun _ _ hζ hi => pretzelClass_eq_neg hy hζ hi⟩,
    pretzelClass_ne_neg traceField_root exists_traceField_place.some⟩

end QOU.Archimedean.PretzelFiveTwoComparison
