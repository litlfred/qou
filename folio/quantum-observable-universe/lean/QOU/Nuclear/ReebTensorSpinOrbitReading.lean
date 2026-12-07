import QOU.MassTheory.FramingSpinOrbitDiracScale

/-!
# QOU.Nuclear.ReebTensorSpinOrbitReading — the Dirac tensor mapping of the spin-orbit strength

Bean `qou-frso`, issue #12947 (owner card 2026-12-07, "Do all": map `C` to a Dirac tensor
coupling). The corpus premise `RadialSpinOrbitReductionHypothesis.h_so_dirac` sets the `l·s`
coefficient (in units of `ħω`) to `C = −(q − 1)`, the weight of the spatial–Reeb cross term of the
kinetic-normalised categorical Dirac square. That premise never says which Dirac coupling the
cross term is. This module states the natural one as a class and proves what it gives.

* `TensorSpinOrbitReduction` records the reduction of a Dirac Hamiltonian with a tensor
  (Moshinsky) coupling of strength `f` to its upper component: at leading order in `1/m` the
  `σ·L` coefficient is `−f` (exact sympy reduction,
  `computations/probes/thomas_half_dirac/`, audit `docs/audits/2026-12-05-thomas-half-test.md`).
  It is a class because that reduction is a computation outside Lean.
* `ReebTensorCouplingReading` is the mapping: the Reeb cross term is a tensor coupling at the
  well's own frequency, `f = (q − 1) ω`.

Proved here, under the two classes:

* `lsCoefficient_eq` : the `l·s` coefficient is `C = −2 (q − 1)` (since `σ·L = 2 l·s`);
* `not_radialSpinOrbit` : this is not the corpus `C = −(q − 1)` for any `q ≠ 1`;
* `corpus_C_iff_half_frequency` : the corpus `C = −(q − 1)` holds exactly when the tensor runs
  at half the well frequency, `f = (q − 1) ω / 2`.

So the single-frequency tensor reading does not derive the corpus value; it doubles it, and the
corpus value needs a factor `1/2` in the tensor frequency that nothing here supplies. No
measured value enters; `q`, `ω` are elements of an arbitrary field.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ReebTensorSpinOrbitReading

variable {F : Type*} [Field F]

/-- Leading-order reduction of a Dirac tensor coupling of strength `f` to the upper component:
the coefficient `c` of `σ·L` is `−f`. -/
class TensorSpinOrbitReduction (f c : F) : Prop where
  sigmaL_coeff : c = -f

/-- The mapping: the spatial–Reeb cross term of weight `q − 1` is a tensor coupling at the
well's own frequency `ω`. -/
class ReebTensorCouplingReading (q ω f : F) : Prop where
  tensor_eq : f = (q - 1) * ω

/-- The `l·s` coefficient `C` (in units of `ω`) of a `σ·L` coefficient `c`: since
`σ·L = 2 l·s`, `C ω = 2 c`. -/
def lsCoeff (ω c : F) : F := 2 * c / ω

theorem lsCoefficient_eq (q ω f c : F) (hω : ω ≠ 0)
    [TensorSpinOrbitReduction f c] [ReebTensorCouplingReading q ω f] :
    lsCoeff ω c = -2 * (q - 1) := by
  unfold lsCoeff
  rw [TensorSpinOrbitReduction.sigmaL_coeff (f := f) (c := c), ReebTensorCouplingReading.tensor_eq (q := q) (ω := ω) (f := f)]
  field_simp

theorem not_radialSpinOrbit (q ω f c : F) (hω : ω ≠ 0) (hq : q ≠ 1)
    [TensorSpinOrbitReduction f c] [ReebTensorCouplingReading q ω f] :
    lsCoeff ω c ≠ -(q - 1) := by
  rw [lsCoefficient_eq q ω f c hω]
  intro h
  have hq1 : q - 1 ≠ 0 := sub_ne_zero.mpr hq
  have : (q - 1) = 0 := by linear_combination (-1 : F) * h
  exact hq1 this

theorem corpus_C_iff_half_frequency (q ω f c : F) (hω : ω ≠ 0) (h2 : (2 : F) ≠ 0)
    [TensorSpinOrbitReduction f c] :
    lsCoeff ω c = -(q - 1) ↔ f = (q - 1) * ω / 2 := by
  unfold lsCoeff
  rw [TensorSpinOrbitReduction.sigmaL_coeff (f := f) (c := c)]
  constructor
  · intro h
    field_simp at h ⊢
    linear_combination (-1 : F) * h
  · intro h
    rw [h]
    field_simp

end QOU.Nuclear.ReebTensorSpinOrbitReading
