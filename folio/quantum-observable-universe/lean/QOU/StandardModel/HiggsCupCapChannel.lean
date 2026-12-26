import Mathlib.Tactic

/-!
# The cup–cap channel is mirror-even (candidate Higgs channel)

Candidate reading (not a ruling): in `V ⊗ V*` the Higgs is the singlet cup–cap channel and
the three Goldstone modes are its complement. This file proves the two algebraic facts the
reading needs.

* `cupcap_mirror_fixed`: the cup–cap `e = q - σ` is fixed by the mirror, which sends
  `σ ↦ σ⁻¹` and `q ↦ q⁻¹`. Using the Hecke relation in the form `σ⁻¹ = σ - (q - q⁻¹)`,
  `q⁻¹ - σ⁻¹ = q - σ`. So the singlet channel lies in the mirror-even sector, as a CP-even
  scalar should.
* `cupcap_sq`: `e² = [2]_q e`, so the loop value of `e` is `+[2]_q = q + q⁻¹` (the ev
  closure). The value `d = -(q + q⁻¹)` is the loop of `U = -e`, the straight-snake ε cup–cap
  (`VevDoubletLoopClosure.hecke_cupcap_eq_neg`), for which `U² = d U`; it is not the loop of `e`.
* `complement_qdim`: the complement of the singlet in `V ⊗ V*` has quantum dimension
  `[2]_q² - 1 = q² + 1 + q⁻²` (written below with `d = -[2]_q`, which has the same square),
  which is mirror-invariant and equals `3` at `q = 1`
  (`complement_qdim_one`): three Goldstone modes.

Ring-first, no division, no `sorry`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.HiggsCupCapChannel

variable {A : Type*} [Ring A]

/-- The mirror fixes the cup–cap: with `σ σi = 1`, `q qi = 1` central and the Hecke relation
    `σi = σ - (q - qi)`, `qi - σi = q - σ`. -/
theorem cupcap_mirror_fixed (σ σi q qi : A) (hinv : σi = σ - (q - qi)) :
    qi - σi = q - σ := by
  rw [hinv]; abel

/-- With the Hecke relation `σ² = (q - qi) σ + 1`, central `q`, `qi` and `q qi = 1`,
    the cup–cap satisfies `e² = (q + qi) e`. -/
theorem cupcap_sq (σ q qi : A) (hq : q * qi = 1) (hqc : ∀ x : A, q * x = x * q)
    (hqic : ∀ x : A, qi * x = x * qi)
    (hecke : σ * σ = (q - qi) * σ + 1) :
    (q - σ) * (q - σ) = (q + qi) * (q - σ) := by
  have h1 : (q - σ) * (q - σ) = q * q - q * σ - σ * q + σ * σ := by noncomm_ring
  have h2 : (q + qi) * (q - σ) = q * q + qi * q - q * σ - qi * σ := by noncomm_ring
  have hqiq : qi * q = 1 := by rw [hqic q]; exact hq
  rw [h1, h2, hecke, ← hqc σ, hqiq, sub_mul]
  abel

/-- The complement of the singlet has quantum dimension `d² - 1 = q² + 1 + qi²`. -/
theorem complement_qdim {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    (-(q + qi)) ^ 2 - 1 = q ^ 2 + 1 + qi ^ 2 := by
  linear_combination 2 * hq

/-- At `q = 1` the complement has dimension `3`: three Goldstone modes. -/
theorem complement_qdim_one {R : Type*} [CommRing R] : (-((1 : R) + 1)) ^ 2 - 1 = 3 := by
  norm_num

end QOU.StandardModel.HiggsCupCapChannel
