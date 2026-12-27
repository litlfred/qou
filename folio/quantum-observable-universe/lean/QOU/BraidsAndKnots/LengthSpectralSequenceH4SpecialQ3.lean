import QOU.BraidsAndKnots.LengthSpectralSequenceH4SpecialQBase

/-!
# `H₄(q)` at `h² = −3` (`[3]_q = 0`): the class `ε` lifts to a Hochschild cocycle

Witness module for `LengthSpectralSequenceH4SpecialQ` (bean `qou-533j`). The cochain below
has weight-`(−4)` part a multiple of `ε` and coboundary zero modulo `h² + 3`, checked entry by
entry in the kernel, one first argument per theorem. Solved exactly over `ℚ(√−3)` and
re-checked on every equation over `ℚ` before transcription. No `sorry`, no numerics.
-/

namespace QOU.BraidKnot.LengthSpectralSequence.H4

variable {R : Type*} [CommRing R]

/-- Cocycle witness at `h² = -3`, scaled by `2`. -/
def witQ3Rows : List (List (ℕ × IPoly)) := [[],
  [(2, [-3]), (4, [0, 5]), (5, [0, -8]), (7, [0, 2]), (9, [3]), (10, [-4]), (11, [-2]), (12, [-7]), (13, [-2]), (14, [7]), (15, [0, -2]), (16, [0, -2]), (21, [2])],
  [(1, [4]), (3, [16]), (4, [0, 6]), (5, [0, -2]), (6, [0, 3]), (7, [0, 5]), (8, [0, 11]), (9, [-4]), (11, [5]), (12, [-14]), (13, [-16]), (15, [0, 4]), (16, [0, -4]), (17, [0, -3]), (18, [0, -1]), (19, [0, 1])],
  [(2, [-15]), (4, [0, -4]), (5, [0, -2]), (7, [0, -12]), (8, [0, -3]), (10, [8]), (11, [1]), (12, [4]), (13, [15]), (14, [5]), (15, [0, -1]), (16, [0, 4]), (18, [0, 1]), (19, [0, 2])],
  [(0, [1]), (1, [0, 9]), (2, [0, 3]), (3, [0, 3]), (4, [-33]), (5, [-1]), (7, [-2]), (8, [-14]), (9, [0, -11]), (10, [0, 3]), (11, [0, 4]), (12, [0, -10]), (13, [0, -4]), (14, [0, -1]), (15, [-7]), (16, [-2]), (17, [-2]), (18, [10]), (20, [0, -5]), (21, [0, 1]), (23, [2])],
  [(0, [1]), (1, [0, -4]), (2, [0, -5]), (3, [0, 5]), (4, [-1]), (5, [30]), (6, [5]), (7, [-1]), (8, [-2]), (9, [0, 10]), (10, [0, 2]), (11, [0, 8]), (12, [0, -1]), (13, [0, -1]), (14, [0, 11]), (15, [-10]), (17, [-7]), (18, [-11]), (19, [-12]), (20, [0, -2]), (21, [0, -4]), (22, [0, -3]), (23, [2])],
  [(2, [0, -2]), (4, [-7]), (5, [-2]), (7, [-1]), (8, [2]), (9, [0, -4]), (10, [0, -3]), (11, [0, -11]), (12, [0, -1]), (13, [0, 2]), (14, [0, 1]), (15, [13]), (16, [2]), (18, [4]), (19, [7]), (21, [0, 4])],
  [(0, [1]), (1, [0, 1]), (2, [0, -10]), (3, [0, 4]), (5, [11]), (6, [-4]), (7, [21]), (8, [-1]), (10, [0, 5]), (11, [0, 4]), (12, [0, -4]), (13, [0, 7]), (14, [0, 3]), (15, [-5]), (16, [-2]), (17, [4]), (19, [-4]), (20, [0, 1]), (21, [0, -1]), (22, [0, 1])],
  [(0, [1]), (1, [0, -1]), (2, [0, -4]), (3, [0, 13]), (4, [-2]), (6, [-1]), (7, [-1]), (8, [-24]), (9, [0, -3]), (11, [0, 1]), (12, [0, -4]), (13, [0, -8]), (14, [0, -1]), (16, [8]), (17, [1]), (18, [1]), (19, [2]), (20, [0, -1]), (21, [0, 4]), (22, [0, -1])],
  [(0, [0, 1]), (1, [-5]), (2, [2]), (3, [-2]), (4, [0, -11]), (5, [0, 10]), (6, [0, 3]), (7, [0, 2]), (8, [0, -1]), (10, [-7]), (11, [-12]), (12, [8]), (14, [-11]), (15, [0, -4]), (16, [0, -1]), (17, [0, -2]), (19, [0, -4]), (20, [1]), (21, [2]), (23, [0, -1])],
  [(0, [0, 1]), (1, [-9]), (2, [-2]), (3, [-7]), (4, [0, -12]), (6, [0, -2]), (8, [0, -4]), (9, [11]), (10, [-3]), (11, [-2]), (12, [13]), (13, [-2]), (15, [0, -6]), (17, [0, -1]), (18, [0, 3]), (19, [0, -1]), (20, [5]), (21, [6]), (22, [2]), (23, [0, 3])],
  [(0, [0, 1]), (1, [5]), (2, [11]), (3, [-6]), (5, [0, 8]), (7, [0, 2]), (8, [0, 3]), (9, [-7]), (10, [-3]), (11, [9]), (13, [-7]), (14, [-12]), (16, [0, -1]), (17, [0, -1]), (18, [0, -4]), (20, [2]), (21, [1]), (22, [4]), (23, [0, 1])],
  [(0, [0, 1]), (2, [-8]), (3, [-3]), (4, [0, -10]), (5, [0, -5]), (6, [0, 10]), (7, [0, -2]), (8, [0, -6]), (9, [13]), (10, [-2]), (12, [-6]), (13, [5]), (14, [3]), (15, [0, 1]), (17, [0, -11]), (18, [0, 2]), (19, [0, 4]), (20, [13]), (21, [-10]), (22, [7]), (23, [0, 1])],
  [(0, [0, 1]), (2, [14]), (3, [-17]), (5, [0, 3]), (6, [0, -3]), (7, [0, 7]), (8, [0, -8]), (10, [-2]), (11, [-4]), (12, [8]), (14, [2]), (15, [0, -3]), (16, [0, 3]), (19, [0, 1]), (20, [4]), (22, [1]), (23, [0, 3])],
  [(0, [0, 1]), (1, [2]), (2, [-2]), (3, [-10]), (4, [0, -3]), (5, [0, -4]), (6, [0, 2]), (7, [0, -1]), (8, [0, -6]), (9, [7]), (11, [3]), (12, [4]), (13, [2]), (14, [3]), (16, [0, 2]), (17, [0, -1]), (18, [0, 5]), (19, [0, -1]), (20, [2]), (21, [-2]), (22, [-3]), (23, [0, -1])],
  [(0, [-2]), (1, [0, -1]), (3, [0, -2]), (4, [11]), (5, [-9]), (6, [-3]), (9, [0, -1]), (10, [0, -6]), (11, [0, -2]), (12, [0, 3]), (13, [0, -1]), (14, [0, -4]), (15, [15]), (16, [3]), (17, [4]), (18, [2]), (19, [1]), (20, [0, 3]), (21, [0, 3]), (22, [0, 1]), (23, [-1])],
  [(0, [-2]), (1, [0, -1]), (2, [0, -2]), (3, [0, -3]), (4, [13]), (6, [-6]), (7, [-2]), (8, [5]), (9, [0, 3]), (11, [0, -5]), (13, [0, -2]), (15, [9]), (16, [-3]), (17, [13]), (18, [2]), (19, [2]), (20, [0, 3]), (21, [0, 3]), (22, [0, 5]), (23, [-7])],
  [(0, [-3]), (1, [0, -1]), (2, [0, 1]), (3, [0, -1]), (4, [8]), (5, [3]), (8, [-3]), (9, [0, 1]), (11, [0, 10]), (13, [0, -1]), (15, [-5]), (17, [3]), (19, [-9]), (20, [0, 3]), (21, [0, -2]), (22, [0, 1]), (23, [-3])],
  [(0, [-2]), (1, [0, 1]), (2, [0, -5]), (4, [11]), (5, [7]), (6, [-12]), (8, [6]), (9, [0, 3]), (10, [0, -1]), (11, [0, -2]), (13, [0, 2]), (14, [0, 5]), (15, [2]), (16, [-4]), (17, [9]), (18, [-12]), (19, [-5]), (20, [0, 3]), (21, [0, -3]), (22, [0, -4]), (23, [3])],
  [(0, [-2]), (1, [0, 1]), (2, [0, 3]), (3, [0, -5]), (5, [3]), (6, [-1]), (7, [-7]), (8, [2]), (10, [0, -3]), (13, [0, -4]), (14, [0, -1]), (15, [7]), (16, [2]), (17, [4]), (18, [1]), (19, [6]), (20, [0, 3]), (21, [0, 3]), (22, [0, 2]), (23, [-3])],
  [(0, [0, -1]), (2, [1]), (4, [0, 2]), (5, [0, -1]), (6, [0, -1]), (8, [0, -2]), (9, [4]), (10, [7]), (11, [-3]), (13, [3]), (14, [2]), (15, [0, 7]), (16, [0, 1]), (17, [0, 3]), (18, [0, 2]), (19, [0, -2]), (20, [-6]), (21, [-5]), (22, [-3]), (23, [0, -2])],
  [(0, [0, -1]), (1, [-1]), (3, [1]), (4, [0, 3]), (5, [0, -2]), (6, [0, -4]), (7, [0, -5]), (9, [2]), (10, [6]), (11, [13]), (12, [2]), (13, [4]), (14, [-2]), (15, [0, 6]), (17, [0, 5]), (20, [-4]), (21, [-3]), (23, [0, -1])],
  [(0, [0, -1]), (2, [1]), (4, [0, 1]), (5, [0, 4]), (6, [0, -1]), (8, [0, -2]), (9, [3]), (10, [2]), (11, [-9]), (12, [2]), (14, [-1]), (17, [0, 1]), (20, [-3]), (21, [-1])],
  [(1, [0, -1]), (2, [0, -1]), (3, [0, -1]), (4, [2]), (5, [2]), (6, [3]), (7, [4]), (8, [4]), (9, [0, 4]), (10, [0, 4]), (11, [0, 2]), (12, [0, 2]), (15, [-8]), (16, [-2]), (17, [-3]), (18, [-4]), (19, [2]), (20, [0, -2]), (21, [0, -1])]]

theorem witQ3_row0 : checkCocycleRow 3 (ofRows witQ3Rows) 0 = true := by decide +kernel
theorem witQ3_row1 : checkCocycleRow 3 (ofRows witQ3Rows) 1 = true := by decide +kernel
theorem witQ3_row2 : checkCocycleRow 3 (ofRows witQ3Rows) 2 = true := by decide +kernel
theorem witQ3_row3 : checkCocycleRow 3 (ofRows witQ3Rows) 3 = true := by decide +kernel
theorem witQ3_row4 : checkCocycleRow 3 (ofRows witQ3Rows) 4 = true := by decide +kernel
theorem witQ3_row5 : checkCocycleRow 3 (ofRows witQ3Rows) 5 = true := by decide +kernel
theorem witQ3_row6 : checkCocycleRow 3 (ofRows witQ3Rows) 6 = true := by decide +kernel
theorem witQ3_row7 : checkCocycleRow 3 (ofRows witQ3Rows) 7 = true := by decide +kernel
theorem witQ3_row8 : checkCocycleRow 3 (ofRows witQ3Rows) 8 = true := by decide +kernel
theorem witQ3_row9 : checkCocycleRow 3 (ofRows witQ3Rows) 9 = true := by decide +kernel
theorem witQ3_row10 : checkCocycleRow 3 (ofRows witQ3Rows) 10 = true := by decide +kernel
theorem witQ3_row11 : checkCocycleRow 3 (ofRows witQ3Rows) 11 = true := by decide +kernel
theorem witQ3_row12 : checkCocycleRow 3 (ofRows witQ3Rows) 12 = true := by decide +kernel
theorem witQ3_row13 : checkCocycleRow 3 (ofRows witQ3Rows) 13 = true := by decide +kernel
theorem witQ3_row14 : checkCocycleRow 3 (ofRows witQ3Rows) 14 = true := by decide +kernel
theorem witQ3_row15 : checkCocycleRow 3 (ofRows witQ3Rows) 15 = true := by decide +kernel
theorem witQ3_row16 : checkCocycleRow 3 (ofRows witQ3Rows) 16 = true := by decide +kernel
theorem witQ3_row17 : checkCocycleRow 3 (ofRows witQ3Rows) 17 = true := by decide +kernel
theorem witQ3_row18 : checkCocycleRow 3 (ofRows witQ3Rows) 18 = true := by decide +kernel
theorem witQ3_row19 : checkCocycleRow 3 (ofRows witQ3Rows) 19 = true := by decide +kernel
theorem witQ3_row20 : checkCocycleRow 3 (ofRows witQ3Rows) 20 = true := by decide +kernel
theorem witQ3_row21 : checkCocycleRow 3 (ofRows witQ3Rows) 21 = true := by decide +kernel
theorem witQ3_row22 : checkCocycleRow 3 (ofRows witQ3Rows) 22 = true := by decide +kernel
theorem witQ3_row23 : checkCocycleRow 3 (ofRows witQ3Rows) 23 = true := by decide +kernel

theorem witQ3_cocycle : ∀ x, checkCocycleRow 3 (ofRows witQ3Rows) x = true := by
  intro x; fin_cases x
  exacts [witQ3_row0, witQ3_row1, witQ3_row2, witQ3_row3, witQ3_row4, witQ3_row5, witQ3_row6, witQ3_row7, witQ3_row8, witQ3_row9, witQ3_row10, witQ3_row11, witQ3_row12, witQ3_row13, witQ3_row14, witQ3_row15, witQ3_row16, witQ3_row17, witQ3_row18, witQ3_row19, witQ3_row20, witQ3_row21, witQ3_row22, witQ3_row23]

theorem witQ3_lead :
    checkLeadN (ofRows witQ3Rows) (fun w v => polyOfCode (codeE w v)) (-4) 2 = true := by
  decide +kernel

/-- **At `[3]_q = 0` (`h² = −3`), `2ε` survives to every page.** -/
theorem epsClass_cocycle_sq3 (h : R) (hk : h ^ 2 + 3 = 0) (a : R) (r : ℕ) :
    SurvivesTo h (-4) epsDer (2 * a) r := by
  have := epsClass_survives_all_of_check 3 2 h (by exact_mod_cast hk) _ witQ3_cocycle witQ3_lead a r
  exact_mod_cast this

end QOU.BraidKnot.LengthSpectralSequence.H4
