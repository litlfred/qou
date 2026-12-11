import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.Nuclear.ReebTensorSpinOrbitReading — the Dirac tensor mapping of the spin-orbit strength

Bean `qou-frso`, issue #12947 (owner card 2026-12-07, "Do all": map `C` to a Dirac tensor
coupling). The corpus premise `RadialSpinOrbitReductionHypothesis.h_so_dirac` sets the `l·s`
coefficient (in units of `ħω`) to `C = −(q − 1)`, the weight of the spatial–Reeb cross term of the
kinetic-normalised categorical Dirac square. That premise never says which Dirac coupling the
cross term is. This module states the natural one as a class and proves what it gives.

Stated ring-first, over an arbitrary commutative ring, with no division: the `l·s` coefficient
`C` of a `σ·L` coefficient `c` is recorded by the relation `C · ω = 2 c` (since `σ·L = 2 l·s`).

* `TensorSpinOrbitReduction` records the reduction of a Dirac Hamiltonian with a tensor
  (Moshinsky) coupling of strength `f` to its upper component: at leading order in `1/m` the
  `σ·L` coefficient is `−f` (exact sympy reduction, `computations/probes/thomas_half_dirac/`,
  audit `docs/audits/2026-12-05-thomas-half-test.md`). It is a class because that reduction is a
  computation outside Lean.
* `ReebTensorCouplingReading` is the mapping: the Reeb cross term is a tensor coupling at the
  well's own frequency, `f = (q − 1) ω`.

Proved here, under the two classes:

* `ls_relation` : `2 c = −2 (q − 1) ω`, i.e. `C = −2 (q − 1)`;
* `corpus_value_forces_zero` : if also `2 c = −(q − 1) ω` (the corpus `C = −(q − 1)`), then
  `(q − 1) ω = 0`, so the reading and the corpus value agree only in the degenerate case;
* `corpus_value_iff_half_frequency` (no reading assumed) : `2 c = −(q − 1) ω` holds exactly
  when `2 f = (q − 1) ω`, the tensor at half the well frequency.

So the single-frequency tensor reading does not derive the corpus value; it doubles it. No
measured value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ReebTensorSpinOrbitReading

variable {R : Type*} [CommRing R]

/-- Leading-order reduction of a Dirac tensor coupling of strength `f` to the upper component:
the coefficient `c` of `σ·L` is `−f`. -/
class TensorSpinOrbitReduction (f c : R) : Prop where
  sigmaL_coeff : c = -f

/-- The mapping: the spatial–Reeb cross term of weight `q − 1` is a tensor coupling at the
well's own frequency `ω`. -/
class ReebTensorCouplingReading (q ω f : R) : Prop where
  tensor_eq : f = (q - 1) * ω

theorem ls_relation (q ω f c : R)
    [h₁ : TensorSpinOrbitReduction f c] [h₂ : ReebTensorCouplingReading q ω f] :
    2 * c = -2 * (q - 1) * ω := by
  linear_combination (2 : R) * h₁.sigmaL_coeff - (2 : R) * h₂.tensor_eq

theorem corpus_value_forces_zero (q ω f c : R)
    [TensorSpinOrbitReduction f c] [ReebTensorCouplingReading q ω f]
    (hcorpus : 2 * c = -(q - 1) * ω) :
    (q - 1) * ω = 0 := by
  linear_combination ls_relation q ω f c - hcorpus

theorem corpus_value_iff_half_frequency (q ω f c : R) [h : TensorSpinOrbitReduction f c] :
    2 * c = -(q - 1) * ω ↔ 2 * f = (q - 1) * ω := by
  constructor
  · intro hc
    linear_combination (-1 : R) * hc + (2 : R) * h.sigmaL_coeff
  · intro hf
    linear_combination (-1 : R) * hf + (2 : R) * h.sigmaL_coeff

end QOU.Nuclear.ReebTensorSpinOrbitReading
