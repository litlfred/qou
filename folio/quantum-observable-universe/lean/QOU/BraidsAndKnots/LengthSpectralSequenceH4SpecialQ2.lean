import QOU.BraidsAndKnots.LengthSpectralSequenceH4SpecialQBase

/-!
# `H₄(q)` at `h² = −2` (`[4]_q = 0`): the class `ε` lifts to a Hochschild cocycle

Witness module for `LengthSpectralSequenceH4SpecialQ` (bean `qou-533j`). The cochain below
has weight-`(−4)` part a multiple of `ε` and coboundary zero modulo `h² + 2`, checked entry by
entry in the kernel, one first argument per theorem. Solved exactly over `ℚ(√−2)` and
re-checked on every equation over `ℚ` before transcription. No `sorry`, no numerics.
-/

namespace QOU.BraidKnot.LengthSpectralSequence.H4

variable {R : Type*} [CommRing R]

/-- Cocycle witness at `h² = -2`, scaled by `2`. -/
def witQ2Rows : List (List (ℕ × IPoly)) := [[],
  [(2, [-2]), (4, [0, -6]), (5, [0, 4]), (7, [0, 2]), (9, [2]), (10, [4]), (11, [-8]), (12, [2]), (13, [-2]), (14, [-2]), (15, [0, -2]), (19, [0, -2]), (21, [2])],
  [(1, [2]), (3, [10]), (4, [0, 6]), (5, [0, -4]), (6, [0, 3]), (8, [0, 10]), (9, [-2]), (11, [6]), (12, [-12]), (13, [-10]), (15, [0, 4]), (16, [0, -4]), (17, [0, -3]), (18, [0, -1]), (19, [0, 1])],
  [(2, [-10]), (4, [0, -4]), (5, [0, -2]), (8, [0, -10]), (11, [-4]), (12, [8]), (13, [10]), (14, [8]), (15, [0, -2]), (16, [0, 4]), (18, [0, 2]), (19, [0, 2])],
  [(1, [0, -4]), (2, [0, 4]), (3, [0, 3]), (6, [6]), (7, [-2]), (8, [-12]), (11, [0, 4]), (13, [0, -4]), (14, [0, -1]), (15, [-2]), (16, [2]), (17, [-8]), (20, [0, -5]), (21, [0, 1]), (22, [0, -2]), (23, [2])],
  [(1, [0, 6]), (2, [0, -6]), (3, [0, 5]), (6, [-4]), (7, [2]), (8, [-2]), (10, [0, 2]), (11, [0, -2]), (12, [0, -1]), (13, [0, -1]), (14, [0, 8]), (17, [2]), (18, [-10]), (19, [-10]), (21, [0, -4]), (22, [0, -3]), (23, [2])],
  [(2, [0, -2]), (4, [2]), (5, [-8]), (7, [-6]), (8, [6]), (9, [0, -4]), (10, [0, -2]), (11, [0, -6]), (12, [0, -2]), (13, [0, 2]), (15, [6]), (16, [4]), (18, [6]), (19, [2]), (21, [0, 4])],
  [(1, [0, 1]), (2, [0, -10]), (3, [0, 10]), (5, [10]), (6, [-8]), (10, [0, 4]), (11, [0, -2]), (12, [0, -4]), (14, [0, 3]), (15, [-6]), (16, [-4]), (17, [8]), (19, [2]), (20, [0, 1]), (21, [0, -1]), (22, [0, 2])],
  [(1, [0, -1]), (4, [-4]), (6, [4]), (9, [0, -3]), (11, [0, 1]), (12, [0, 2]), (14, [0, -2]), (17, [-4]), (18, [4]), (19, [4]), (20, [0, -2]), (21, [0, 4]), (22, [0, -1])],
  [(1, [-2]), (2, [2]), (3, [-2]), (6, [0, 3]), (7, [0, 2]), (8, [0, -1]), (10, [-2]), (11, [-2]), (12, [-2]), (14, [-10]), (15, [0, -2]), (16, [0, -1]), (17, [0, -2]), (18, [0, -2]), (19, [0, -4]), (20, [4]), (21, [2]), (22, [-2]), (23, [0, -1])],
  [(0, [0, 1]), (2, [-2]), (3, [-10]), (4, [0, -10]), (6, [0, -2]), (8, [0, -4]), (9, [10]), (10, [4]), (11, [-4]), (12, [12]), (13, [-4]), (15, [0, -2]), (16, [0, 2]), (17, [0, -1]), (18, [0, 3]), (19, [0, -1]), (20, [2]), (21, [2]), (22, [2]), (23, [0, 2])],
  [(0, [0, 1]), (1, [-4]), (2, [10]), (3, [-10]), (5, [0, -2]), (7, [0, -4]), (8, [0, 3]), (9, [2]), (10, [-4]), (11, [8]), (14, [-10]), (16, [0, -1]), (17, [0, -2]), (18, [0, -4]), (20, [4]), (21, [-2]), (22, [6]), (23, [0, 1])],
  [(0, [0, 1]), (1, [6]), (2, [-8]), (3, [2]), (5, [0, -5]), (6, [0, 4]), (7, [0, -2]), (9, [2]), (10, [2]), (12, [-4]), (13, [-2]), (14, [6]), (15, [0, 1]), (17, [0, -6]), (18, [0, 2]), (19, [0, 4]), (20, [6]), (21, [-4]), (22, [2]), (23, [0, 1])],
  [(2, [10]), (3, [-10]), (5, [0, 3]), (6, [0, -3]), (10, [-4]), (11, [2]), (14, [4]), (15, [0, -3]), (19, [0, 2]), (22, [4]), (23, [0, 3])],
  [(0, [0, 1]), (1, [-6]), (2, [-2]), (3, [-2]), (4, [0, -3]), (5, [0, -2]), (7, [0, -1]), (8, [0, -6]), (9, [2]), (12, [6]), (13, [4]), (16, [0, 2]), (17, [0, -1]), (18, [0, 2]), (19, [0, -2]), (20, [2])],
  [(0, [-2]), (1, [0, -1]), (3, [0, -4]), (4, [10]), (6, [-4]), (7, [-2]), (10, [0, -2]), (11, [0, -2]), (12, [0, 3]), (13, [0, -1]), (14, [0, -4]), (15, [8]), (17, [6]), (18, [2]), (19, [-2]), (20, [0, 2]), (21, [0, 2]), (22, [0, 1])],
  [(0, [-2]), (2, [0, -2]), (3, [0, -3]), (4, [12]), (7, [-4]), (8, [-2]), (9, [0, 3]), (10, [0, 2]), (11, [0, -5]), (13, [0, -4]), (15, [4]), (17, [6]), (18, [4]), (19, [2]), (20, [0, 2]), (21, [0, 2]), (22, [0, 5]), (23, [-4])],
  [(0, [-2]), (1, [0, -1]), (2, [0, 2]), (3, [0, -1]), (4, [-2]), (5, [8]), (7, [4]), (8, [-8]), (11, [0, 4]), (13, [0, -2]), (16, [-2]), (17, [4]), (18, [-2]), (19, [-2]), (20, [0, 2]), (21, [0, -2]), (22, [0, 2]), (23, [-2])],
  [(0, [-2]), (1, [0, 1]), (2, [0, -5]), (5, [2]), (6, [-4]), (8, [8]), (10, [0, -1]), (11, [0, -2]), (13, [0, 2]), (14, [0, 2]), (15, [2]), (17, [4]), (18, [-4]), (19, [-2]), (20, [0, 3]), (21, [0, -2]), (22, [0, -2]), (23, [2])],
  [(0, [-2]), (1, [0, -2]), (2, [0, 3]), (3, [0, -5]), (6, [-2]), (8, [4]), (10, [0, -3]), (13, [0, -2]), (14, [0, -2]), (15, [2]), (16, [2]), (17, [6]), (18, [2]), (19, [4]), (20, [0, 3]), (21, [0, 2]), (22, [0, 2]), (23, [-2])],
  [(0, [0, -1]), (4, [0, 2]), (6, [0, -1]), (8, [0, -4]), (9, [6]), (10, [2]), (11, [2]), (12, [-2]), (14, [2]), (15, [0, 4]), (17, [0, 2]), (18, [0, 2]), (19, [0, -2]), (21, [-2]), (22, [-2])],
  [(0, [0, -2]), (3, [2]), (4, [0, 3]), (5, [0, -2]), (6, [0, -3]), (7, [0, -5]), (9, [2]), (10, [2]), (11, [6]), (12, [4]), (13, [4]), (15, [0, 4]), (17, [0, 5]), (20, [-2])],
  [(0, [0, -1]), (4, [0, -2]), (5, [0, 4]), (6, [0, -1]), (8, [0, -2]), (10, [2]), (11, [-2]), (13, [4]), (17, [0, 2]), (20, [-2])],
  [(1, [0, -1]), (2, [0, -2]), (3, [0, -1]), (4, [2]), (5, [2]), (6, [2]), (7, [4]), (8, [4]), (9, [0, 4]), (10, [0, 2]), (11, [0, 2]), (12, [0, 2]), (15, [-4]), (17, [-2]), (18, [-2]), (19, [2])]]

theorem witQ2_row0 : checkCocycleRow 2 (ofRows witQ2Rows) 0 = true := by decide +kernel
theorem witQ2_row1 : checkCocycleRow 2 (ofRows witQ2Rows) 1 = true := by decide +kernel
theorem witQ2_row2 : checkCocycleRow 2 (ofRows witQ2Rows) 2 = true := by decide +kernel
theorem witQ2_row3 : checkCocycleRow 2 (ofRows witQ2Rows) 3 = true := by decide +kernel
theorem witQ2_row4 : checkCocycleRow 2 (ofRows witQ2Rows) 4 = true := by decide +kernel
theorem witQ2_row5 : checkCocycleRow 2 (ofRows witQ2Rows) 5 = true := by decide +kernel
theorem witQ2_row6 : checkCocycleRow 2 (ofRows witQ2Rows) 6 = true := by decide +kernel
theorem witQ2_row7 : checkCocycleRow 2 (ofRows witQ2Rows) 7 = true := by decide +kernel
theorem witQ2_row8 : checkCocycleRow 2 (ofRows witQ2Rows) 8 = true := by decide +kernel
theorem witQ2_row9 : checkCocycleRow 2 (ofRows witQ2Rows) 9 = true := by decide +kernel
theorem witQ2_row10 : checkCocycleRow 2 (ofRows witQ2Rows) 10 = true := by decide +kernel
theorem witQ2_row11 : checkCocycleRow 2 (ofRows witQ2Rows) 11 = true := by decide +kernel
theorem witQ2_row12 : checkCocycleRow 2 (ofRows witQ2Rows) 12 = true := by decide +kernel
theorem witQ2_row13 : checkCocycleRow 2 (ofRows witQ2Rows) 13 = true := by decide +kernel
theorem witQ2_row14 : checkCocycleRow 2 (ofRows witQ2Rows) 14 = true := by decide +kernel
theorem witQ2_row15 : checkCocycleRow 2 (ofRows witQ2Rows) 15 = true := by decide +kernel
theorem witQ2_row16 : checkCocycleRow 2 (ofRows witQ2Rows) 16 = true := by decide +kernel
theorem witQ2_row17 : checkCocycleRow 2 (ofRows witQ2Rows) 17 = true := by decide +kernel
theorem witQ2_row18 : checkCocycleRow 2 (ofRows witQ2Rows) 18 = true := by decide +kernel
theorem witQ2_row19 : checkCocycleRow 2 (ofRows witQ2Rows) 19 = true := by decide +kernel
theorem witQ2_row20 : checkCocycleRow 2 (ofRows witQ2Rows) 20 = true := by decide +kernel
theorem witQ2_row21 : checkCocycleRow 2 (ofRows witQ2Rows) 21 = true := by decide +kernel
theorem witQ2_row22 : checkCocycleRow 2 (ofRows witQ2Rows) 22 = true := by decide +kernel
theorem witQ2_row23 : checkCocycleRow 2 (ofRows witQ2Rows) 23 = true := by decide +kernel

theorem witQ2_cocycle : ∀ x, checkCocycleRow 2 (ofRows witQ2Rows) x = true := by
  intro x; fin_cases x
  exacts [witQ2_row0, witQ2_row1, witQ2_row2, witQ2_row3, witQ2_row4, witQ2_row5, witQ2_row6, witQ2_row7, witQ2_row8, witQ2_row9, witQ2_row10, witQ2_row11, witQ2_row12, witQ2_row13, witQ2_row14, witQ2_row15, witQ2_row16, witQ2_row17, witQ2_row18, witQ2_row19, witQ2_row20, witQ2_row21, witQ2_row22, witQ2_row23]

theorem witQ2_lead :
    checkLeadN (ofRows witQ2Rows) (fun w v => polyOfCode (codeE w v)) (-4) 2 = true := by
  decide +kernel

/-- **At `[4]_q = 0` (`h² = −2`), `2ε` lifts to a cocycle: it survives to every page.** -/
theorem epsClass_cocycle_sq2 (h : R) (hk : h ^ 2 + 2 = 0) (a : R) (r : ℕ) :
    SurvivesTo h (-4) epsDer (2 * a) r := by
  have := epsClass_survives_all_of_check 2 2 h (by exact_mod_cast hk) _ witQ2_cocycle witQ2_lead a r
  exact_mod_cast this

end QOU.BraidKnot.LengthSpectralSequence.H4
