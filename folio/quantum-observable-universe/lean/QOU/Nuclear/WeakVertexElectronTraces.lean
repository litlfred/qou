import QOU.MassTheory.PureBraidFlavourFirstOrder
import QOU.Nuclear.NPBoundElectronMarkovRatios
import QOU.Nuclear.WeakVertexCellRange

/-!
# The weak-vertex cell of the clasp and of the Hopf loop

Bean `qou-sbgk`. Four strands: the nucleon on `0, 1, 2` and the electron on `3`. By the ruling of
2026-12-26, `e⁻V³` is the clasp `V³σ₂²` and the `W*` loop is the Hopf loop `V³J`,
`J = σ₂σ₁σ₀σ₀σ₁σ₂`. That is a reading; everything below is a theorem about these two braid words.

The cell `R` of a word is `E₀/m_e` times minus its flavour split (`IsCell`). This file computes the
split from the traces on the weight spaces of `V^{⊗4}` and gives the cell in closed form:

* `v3_cell`, `clasp_cell`, `loop_cell`: `R · den = num` with the polynomials of
  `WeakVertexCellRange`. For `V³` the electron is a spectator and drops out.
* `v3_isPure`, `clasp_isPure`, `loop_isPure`: the three words are pure braids, so
  `PureBraidFlavourFirstOrder.cell_at_one` gives `R(1) = 3/4` for each of them without any
  computation. The `W*` loop is a pure insertion, so it leaves `R(1)` unchanged
  (`wstar_invariance_at_one`).
* `clasp_exceeds`, `loop_exceeds`: at `q = 11/10` both cells exceed `3/4`. So the invariance and the
  bound `R ≤ 3/4` hold at `q = 1` only, not for `q > 1`.

Over any commutative ring with `q · qi = 1`; the last two over a strictly ordered one. No measured
value enters.
-/

set_option autoImplicit false

namespace QOU.Nuclear.WeakVertexElectronTraces

open QOU.MassTheory.FlipSymmetryAtOne QOU.MassTheory.FlipSymmetryFirstOrder
open QOU.MassTheory.TensorPowerCompression QOU.MassTheory.PureBraidFlavourFirstOrder
open QOU.Nuclear.NPBoundElectronMarkovRatios QOU.Nuclear.WeakVertexCellRange

variable {R : Type*} [CommRing R] {q qi : R}

/-! ## 1. The words -/

/-- `V³ = (σ₀σ₁⁻¹)³`. -/
def v3Word : List (Fin (3 + 1 - 1) × Bool) :=
  [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)]
/-- The clasp `σ₂²` of the electron with one quark strand. -/
def claspIns : List (Fin (3 + 1 - 1) × Bool) := [(2, true), (2, true)]
/-- The Hopf loop `J = σ₂σ₁σ₀σ₀σ₁σ₂` of the electron round the nucleon. -/
def loopIns : List (Fin (3 + 1 - 1) × Bool) :=
  [(2, true), (1, true), (0, true), (0, true), (1, true), (2, true)]

theorem v3_isPure : IsPure (n := 3 + 1) v3Word := by unfold IsPure; decide
theorem claspIns_isPure : IsPure (n := 3 + 1) claspIns := by unfold IsPure; decide
theorem loopIns_isPure : IsPure (n := 3 + 1) loopIns := by unfold IsPure; decide
theorem clasp_isPure : IsPure (n := 3 + 1) (v3Word ++ claspIns) := v3_isPure.append claspIns_isPure
theorem loop_isPure : IsPure (n := 3 + 1) (v3Word ++ loopIns) := v3_isPure.append loopIns_isPure

/-- **`W*`-invariance at `q = 1`.** The Hopf loop does not change the flavour split of `V³` to first
order in `q − 1`, so it does not change `R(1)`. -/
theorem wstar_invariance_at_one (hq : q * qi = 1) :
    (q - 1) ^ 2 ∣ flavourSplit q qi 1 (holEnd q (q - qi) (v3Word ++ loopIns))
      - flavourSplit q qi 1 (holEnd q (q - qi) v3Word) :=
  flavourSplit_append hq v3_isPure loopIns_isPure

theorem step (hq : q * qi = 1) : q * (q - qi) = q ^ 2 - 1 := by linear_combination -hq

theorem v3_word (hq : q * qi = 1) :
    (wordV3 q : Module.End R (St 4 → R)) = q ^ 6 • holEnd (n := 3 + 1) q (q - qi) v3Word := by
  simp only [wordV3, sgen_eq_smul_genEnd (step hq), sgenInv_eq_smul (step hq), smul_mul_assoc,
    mul_smul_comm, smul_smul, mul_assoc]
  rw [show q * (q * (q * (q * (q * q)))) = q ^ 6 by ring]
  rfl

theorem clasp_word (hq : q * qi = 1) : (wordV3C q : Module.End R (St 4 → R)) =
    q ^ 8 • holEnd (n := 3 + 1) q (q - qi) (v3Word ++ claspIns) := by
  simp only [wordV3C, wordV3, sgen_eq_smul_genEnd (step hq), sgenInv_eq_smul (step hq),
    smul_mul_assoc, mul_smul_comm, smul_smul, mul_assoc]
  rw [show q * (q * (q * (q * (q * (q * (q * q)))))) = q ^ 8 by ring]
  rfl

theorem loop_word (hq : q * qi = 1) : (wordV3J q : Module.End R (St 4 → R)) =
    q ^ 12 • holEnd (n := 3 + 1) q (q - qi) (v3Word ++ loopIns) := by
  simp only [wordV3J, wordV3, sgen_eq_smul_genEnd (step hq), sgenInv_eq_smul (step hq),
    smul_mul_assoc, mul_smul_comm, smul_smul, mul_assoc]
  rw [show q * (q * (q * (q * (q * (q * (q * (q * (q * (q * (q * q)))))))))) = q ^ 12 by ring]
  congr 1

/-! ## 2. The flavour split from the weight spaces -/

/-- The diagonal entry of `M` at a word is the entry of its compression. -/
theorem diag_eq {ι : Type*} [Fintype ι] [DecidableEq ι] (e : ι → St 4) (M : Module.End R (St 4 → R))
    (i : ι) : M (Pi.single (e i) 1) (e i) = compress e M (Pi.single i 1) i := by
  rw [compress_apply, extend_single]

/-- The neutron states on four strands: one `d` in the nucleon, and the electron `u` or `d`. -/
theorem neutronStates_one : neutronStates 1 =
    {words1 1, words1 2, words1 3, words2 0, words2 1, words2 3} := by decide

/-- `q⁴` times the flavour split on four strands, as diagonal entries on the weight spaces. -/
theorem split_eq (hq : q * qi = 1) (M : Module.End R (St 4 → R)) :
    q ^ 4 * flavourSplit q qi 1 M =
      q ^ 2 * (compress words1 M (Pi.single 1 1) 1 + compress words1 M (Pi.single 2 1) 2
        + compress words1 M (Pi.single 3 1) 3)
      + q ^ 4 * (compress words2 M (Pi.single 0 1) 0 + compress words2 M (Pi.single 1 1) 1
        + compress words2 M (Pi.single 3 1) 3)
      - q ^ 4 * (compress words2 M (Pi.single 2 1) 2 + compress words2 M (Pi.single 4 1) 4
        + compress words2 M (Pi.single 5 1) 5)
      - q ^ 6 * (compress words3 M (Pi.single 0 1) 0 + compress words3 M (Pi.single 1 1) 1
        + compress words3 M (Pi.single 2 1) 2) := by
  have w1 : ∀ i, weight q qi (words1 i) = qi ^ 2 := by
    intro i; fin_cases i <;> simp [weight, words1, Fin.prod_univ_four] <;>
      linear_combination (qi ^ 2) * hq
  have w2 : ∀ i, weight q qi (words2 i) = 1 := by
    intro i; fin_cases i <;> simp [weight, words2, Fin.prod_univ_four] <;>
      linear_combination (q * qi + 1) * hq
  have w3 : ∀ i, weight q qi (words3 i) = q ^ 2 := by
    intro i; fin_cases i <;> simp [weight, words3, Fin.prod_univ_four] <;>
      linear_combination (q ^ 2) * hq
  have f1 : flip (words1 1) = words3 2 := by decide
  have f2 : flip (words1 2) = words3 1 := by decide
  have f3 : flip (words1 3) = words3 0 := by decide
  have f4 : flip (words2 0) = words2 5 := by decide
  have f5 : flip (words2 1) = words2 4 := by decide
  have f6 : flip (words2 3) = words2 2 := by decide
  have h : flavourSplit q qi 1 M = ∑ s ∈ ({words1 1, words1 2, words1 3, words2 0, words2 1,
      words2 3} : Finset (St 4)), (weight q qi s * M (Pi.single s 1) s
        - weight q qi (flip s) * M (Pi.single (flip s) 1) (flip s)) := by
    rw [← neutronStates_one]; rfl
  rw [h, Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_insert (by decide),
    Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_singleton,
    f1, f2, f3, f4, f5, f6]
  simp only [w1, w2, w3, diag_eq]
  linear_combination (q ^ 2 * (q * qi + 1) * (compress words1 M (Pi.single 1 1) 1
    + compress words1 M (Pi.single 2 1) 2 + compress words1 M (Pi.single 3 1) 3)) * hq

theorem split_smul (c : R) (M : Module.End R (St (3 + 1) → R)) :
    flavourSplit q qi 1 (c • M) = c * flavourSplit q qi 1 M := by
  simp only [flavourSplit, flipSplit, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul,
    Finset.mul_sum]
  exact Finset.sum_congr rfl fun s _ => by ring

set_option maxHeartbeats 4000000 in
/-- The flavour split of `V³`, with a spectator electron. -/
theorem v3_split (hq : q * qi = 1) :
    q ^ 10 * flavourSplit q qi 1 (holEnd q (q - qi) v3Word) =
      q ^ 2 * ((q - 1) * ((q ^ 2 + 1) * ((q + 1) * (q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6
          + 3 * q ^ 4 - 3 * q ^ 2 + 1)))) := by
  have h := split_eq hq (wordV3 q)
  rw [v3_word hq, split_smul, ← v3_word hq, compress_wordV3_1, compress_wordV3_2, compress_wordV3_3] at h
  rw [show ∀ S : R, q ^ 10 * S = q ^ 4 * (q ^ 6 * S) from fun S => by ring, h]
  simp [P1_01i01i01i, P2_01i01i01i, P3_01i01i01i]
  ring

set_option maxHeartbeats 4000000 in
/-- The flavour split of the clasp. -/
theorem clasp_split (hq : q * qi = 1) :
    q ^ 12 * flavourSplit q qi 1 (holEnd q (q - qi) (v3Word ++ claspIns)) =
      q ^ 4 * ((q - 1) * ((q + 1) * (q ^ 16 - 3 * q ^ 14 + 2 * q ^ 12 + q ^ 10 - 13 * q ^ 8
          + 13 * q ^ 6 - 11 * q ^ 4 + 5 * q ^ 2 - 1))) := by
  have h := split_eq hq (wordV3C q)
  rw [clasp_word hq, split_smul, ← clasp_word hq, compress_wordV3C_1, compress_wordV3C_2, compress_wordV3C_3] at h
  rw [show ∀ S : R, q ^ 12 * S = q ^ 4 * (q ^ 8 * S) from fun S => by ring, h]
  simp [P1_01i01i01i22, P2_01i01i01i22, P3_01i01i01i22]
  ring

set_option maxHeartbeats 4000000 in
/-- The flavour split of the Hopf loop. -/
theorem loop_split (hq : q * qi = 1) :
    q ^ 16 * flavourSplit q qi 1 (holEnd q (q - qi) (v3Word ++ loopIns)) =
      q ^ 10 * ((q - 1) * ((q + 1) * (q ^ 16 - q ^ 14 - 4 * q ^ 12 + 3 * q ^ 10 - 9 * q ^ 8
          + 8 * q ^ 6 - 7 * q ^ 4 + 4 * q ^ 2 - 1))) := by
  have h := split_eq hq (wordV3J q)
  rw [loop_word hq, split_smul, ← loop_word hq, compress_wordV3J_1, compress_wordV3J_2, compress_wordV3J_3] at h
  rw [show ∀ S : R, q ^ 16 * S = q ^ 4 * (q ^ 12 * S) from fun S => by ring, h]
  simp [P1_01i01i01i210012, P2_01i01i01i210012, P3_01i01i01i210012]
  ring

/-! ## 3. The cells in closed form -/

theorem two_pow (hq : q * qi = 1) : q ^ 4 * (q + qi) ^ 4 = (q ^ 2 + 1) ^ 4 := by
  rw [← mul_pow]; congr 1; linear_combination hq

/-- From the split `q^k S = q^m (q − 1) B` to the cell. -/
theorem cell_of_split (hq : q * qi = 1) (h1 : IsLeftRegular (q - 1)) {S B x : R} {k m : ℕ}
    (hS : q ^ k * S = q ^ m * ((q - 1) * B)) (hx : IsCell q qi (3 + 1) S x) :
    q ^ k * (x * ((2 * q - 1) * (q ^ 2 + 1) ^ 4)) = -(q ^ (m + 5) * B) := by
  refine h1 ?_
  change (q - 1) * _ = (q - 1) * _
  rw [IsCell, show 3 + 1 = 4 from rfl] at hx
  rw [← two_pow hq]
  linear_combination q ^ (k + 4) * hx - q ^ 5 * hS

theorem cancel_pow (hq : q * qi = 1) (k : ℕ) {a b : R} (h : q ^ k * a = q ^ k * b) : a = b := by
  have e : qi ^ k * q ^ k = 1 := by rw [← mul_pow, mul_comm qi, hq, one_pow]
  linear_combination qi ^ k * h - (a - b) * e

/-- **The cell of `V³`**, computed on four strands. The factor `q²
    + 1` is the spectator electron. -/
theorem v3_cell (hq : q * qi = 1) (h1 : IsLeftRegular (q - 1)) {x : R}
    (hx : IsCell q qi (3 + 1) (flavourSplit q qi 1 (holEnd q (q - qi) v3Word)) x) :
    (q ^ 2 + 1) * (x * v3Den q) = (q ^ 2 + 1) * v3Num q := by
  have h := cell_of_split hq h1 (v3_split hq) hx
  refine cancel_pow hq 7 ?_
  unfold v3Den v3Num
  linear_combination h

/-- **The cell of the clasp `e⁻V³`.** -/
theorem clasp_cell (hq : q * qi = 1) (h1 : IsLeftRegular (q - 1)) {x : R}
    (hx : IsCell q qi (3 + 1) (flavourSplit q qi 1 (holEnd q (q - qi) (v3Word ++ claspIns))) x) :
    x * claspDen q = claspNum q := by
  have h := cell_of_split hq h1 (clasp_split hq) hx
  refine cancel_pow hq 9 ?_
  unfold claspDen claspNum
  linear_combination h

/-- **The cell of the Hopf loop, the `W*` loop.** -/
theorem loop_cell (hq : q * qi = 1) (h1 : IsLeftRegular (q - 1)) {x : R}
    (hx : IsCell q qi (3 + 1) (flavourSplit q qi 1 (holEnd q (q - qi) (v3Word ++ loopIns))) x) :
    x * loopDen q = loopNum q := by
  have h := cell_of_split hq h1 (loop_split hq) hx
  refine cancel_pow hq 15 ?_
  unfold loopDen loopNum
  linear_combination h

section Ordered
variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {q qi x : K}

theorem regular_of_eq (hq' : 10 * q = 11) : IsLeftRegular (q - 1) :=
  fun _ _ h => mul_left_cancel₀ (by intro h; linarith : q - 1 ≠ 0) h

/-- **At `q = 11/10` the clasp `e⁻V³` has `R > 3/4`.** -/
theorem clasp_exceeds (hq : q * qi = 1) (hq' : 10 * q = 11)
    (hx : IsCell q qi (3 + 1) (flavourSplit q qi 1 (holEnd q (q - qi) (v3Word ++ claspIns))) x) :
    3 < 4 * x :=
  clasp_gt_at hq' (clasp_cell hq (regular_of_eq hq') hx)

/-- **At `q = 11/10` the Hopf loop has `R > 3/4`.** -/
theorem loop_exceeds (hq : q * qi = 1) (hq' : 10 * q = 11)
    (hx : IsCell q qi (3 + 1) (flavourSplit q qi 1 (holEnd q (q - qi) (v3Word ++ loopIns))) x) :
    3 < 4 * x :=
  loop_gt_at hq' (loop_cell hq (regular_of_eq hq') hx)

end Ordered

end QOU.Nuclear.WeakVertexElectronTraces
