import QOU.BraidsAndKnots.LengthSpectralSequenceH4SpecialQBase

/-!
# `H₄(q)` at `h² = −4` (`[2]_q = 0`): the class `ε` lifts to a Hochschild cocycle

Witness module for `LengthSpectralSequenceH4SpecialQ` (bean `qou-533j`). The cochain below
has weight-`(−4)` part a multiple of `ε` and coboundary zero modulo `h² + 4`, checked entry by
entry in the kernel, one first argument per theorem. Solved exactly over `ℚ(√−4)` and
re-checked on every equation over `ℚ` before transcription. No `sorry`, no numerics.
-/

namespace QOU.BraidKnot.LengthSpectralSequence.H4

variable {R : Type*} [CommRing R]

/-- Cocycle witness at `h² = -4`, scaled by `4`. -/
def witQ4Rows : List (List (ℕ × IPoly)) := [[],
  [(0, [0, -1]), (1, [2]), (2, [-6]), (4, [0, 31]), (5, [0, -37]), (7, [0, 4]), (9, [6]), (10, [-22]), (11, [6]), (12, [-33]), (13, [-4]), (14, [33]), (15, [0, -4]), (16, [0, -6]), (19, [0, 2]), (21, [4])],
  [(0, [0, -1]), (1, [10]), (2, [2]), (3, [47]), (4, [0, 14]), (5, [0, -4]), (6, [0, 6]), (7, [0, 19]), (8, [0, 28]), (9, [-10]), (11, [12]), (12, [-36]), (13, [-47]), (15, [0, 8]), (16, [0, -8]), (17, [0, -6]), (18, [0, -2]), (19, [0, 2])],
  [(0, [0, -1]), (2, [-43]), (3, [2]), (4, [0, -8]), (5, [0, -4]), (7, [0, -46]), (8, [0, 3]), (10, [30]), (11, [12]), (12, [2]), (13, [43]), (14, [4]), (15, [0, -1]), (16, [0, 8]), (18, [0, 1]), (19, [0, 4])],
  [(0, [4]), (1, [0, 40]), (2, [0, 7]), (3, [0, 6]), (4, [-176]), (5, [-4]), (6, [-10]), (7, [-4]), (8, [-36]), (9, [0, -45]), (10, [0, 13]), (11, [0, 8]), (12, [0, -41]), (13, [0, -8]), (14, [0, -2]), (15, [-20]), (16, [-13]), (17, [6]), (18, [41]), (20, [0, -10]), (21, [0, 2]), (22, [0, 2]), (23, [4])],
  [(0, [4]), (1, [0, -28]), (2, [0, -11]), (3, [0, 10]), (4, [-4]), (5, [168]), (6, [29]), (7, [-4]), (8, [-4]), (9, [0, 41]), (10, [0, 4]), (11, [0, 37]), (12, [0, -2]), (13, [0, -2]), (14, [0, 30]), (15, [-38]), (17, [-33]), (18, [-28]), (19, [-30]), (20, [0, -6]), (21, [0, -8]), (22, [0, -6]), (23, [4])],
  [(1, [0, -1]), (2, [0, -4]), (3, [0, -1]), (4, [-33]), (5, [6]), (6, [4]), (7, [8]), (8, [-2]), (9, [0, -8]), (10, [0, -7]), (11, [0, -32]), (12, [0, -1]), (13, [0, 4]), (14, [0, 3]), (15, [38]), (16, [2]), (18, [4]), (19, [25]), (21, [0, 8])],
  [(0, [4]), (1, [0, 2]), (2, [0, -25]), (5, [28]), (6, [-2]), (7, [112]), (8, [-4]), (10, [0, 13]), (11, [0, 20]), (12, [0, -8]), (13, [0, 27]), (14, [0, 6]), (15, [-8]), (16, [-4]), (17, [2]), (19, [-20]), (20, [0, 2]), (21, [0, -2]), (22, [0, 1])],
  [(0, [4]), (1, [0, -2]), (2, [0, -16]), (3, [0, 49]), (4, [-4]), (6, [-12]), (7, [-4]), (8, [-120]), (9, [0, -6]), (11, [0, 2]), (12, [0, -20]), (13, [0, -31]), (14, [0, -3]), (16, [30]), (17, [12]), (18, [-2]), (19, [4]), (20, [0, -1]), (21, [0, 8]), (22, [0, -2])],
  [(0, [0, 3]), (1, [-14]), (2, [2]), (3, [-4]), (4, [0, -46]), (5, [0, 40]), (6, [0, 6]), (7, [0, 4]), (8, [0, -2]), (9, [6]), (10, [-20]), (11, [-42]), (12, [37]), (14, [-28]), (15, [0, -7]), (16, [0, -2]), (17, [0, -4]), (18, [0, 2]), (19, [0, -8]), (20, [-5]), (21, [4]), (22, [2]), (23, [0, -2])],
  [(0, [0, 2]), (1, [-37]), (2, [-4]), (3, [-8]), (4, [0, -31]), (6, [0, -4]), (7, [0, 2]), (8, [0, -8]), (9, [28]), (10, [-38]), (11, [-2]), (12, [30]), (13, [-4]), (15, [0, -19]), (16, [0, -8]), (17, [0, -2]), (18, [0, 6]), (19, [0, -2]), (20, [16]), (21, [21]), (22, [4]), (23, [0, 7])],
  [(0, [0, 2]), (1, [29]), (2, [28]), (3, [-6]), (5, [0, 36]), (7, [0, 15]), (8, [0, 6]), (9, [-33]), (10, [-4]), (11, [26]), (13, [-26]), (14, [-30]), (15, [0, 3]), (16, [0, -2]), (17, [0, -1]), (18, [0, -8]), (19, [0, 1]), (20, [2]), (21, [4]), (22, [4]), (23, [0, 2])],
  [(0, [0, 2]), (1, [-10]), (2, [-20]), (3, [-16]), (4, [0, -42]), (5, [0, -10]), (6, [0, 31]), (7, [0, -4]), (8, [0, -25]), (9, [46]), (10, [-13]), (12, [-14]), (13, [24]), (14, [2]), (15, [0, 2]), (16, [0, -1]), (17, [0, -32]), (18, [0, 1]), (19, [0, 8]), (20, [38]), (21, [-28]), (22, [25]), (23, [0, 2])],
  [(0, [0, 3]), (2, [39]), (3, [-51]), (5, [0, 6]), (6, [0, -6]), (7, [0, 26]), (8, [0, -32]), (10, [-4]), (11, [-20]), (12, [30]), (13, [6]), (14, [4]), (15, [0, -6]), (16, [0, 9]), (19, [0, 1]), (20, [16]), (22, [-2]), (23, [0, 6])],
  [(0, [0, 2]), (1, [18]), (2, [-4]), (3, [-34]), (4, [0, -6]), (5, [0, -14]), (6, [0, 6]), (7, [0, -2]), (8, [0, -14]), (9, [20]), (11, [13]), (12, [4]), (13, [4]), (14, [34]), (16, [0, 4]), (17, [0, -2]), (18, [0, 15]), (19, [0, 4]), (20, [4]), (21, [-8]), (22, [-13]), (23, [0, -3])],
  [(0, [-4]), (1, [0, -2]), (3, [0, -2]), (4, [28]), (5, [-37]), (6, [-4]), (7, [2]), (9, [0, -3]), (10, [0, -20]), (11, [0, -2]), (12, [0, 6]), (13, [0, -2]), (14, [0, -8]), (15, [40]), (16, [15]), (17, [6]), (18, [4]), (19, [4]), (20, [0, 7]), (21, [0, 7]), (22, [0, 2]), (23, [-6])],
  [(0, [-4]), (1, [0, -3]), (2, [0, -4]), (3, [0, -6]), (4, [30]), (6, [-25]), (7, [-4]), (8, [24]), (9, [0, 6]), (10, [0, -9]), (11, [0, -10]), (12, [0, -2]), (13, [0, -2]), (15, [26]), (16, [-4]), (17, [38]), (18, [4]), (19, [4]), (20, [0, 7]), (21, [0, 7]), (22, [0, 10]), (23, [-17])],
  [(0, [-8]), (1, [0, -2]), (3, [0, -2]), (4, [37]), (5, [-2]), (7, [-8]), (8, [2]), (9, [0, 3]), (11, [0, 31]), (13, [0, -1]), (15, [-21]), (16, [4]), (17, [8]), (18, [2]), (19, [-30]), (20, [0, 9]), (21, [0, -4]), (22, [0, -1]), (23, [-8])],
  [(0, [-4]), (1, [0, 2]), (2, [0, -10]), (4, [42]), (5, [20]), (6, [-38]), (8, [8]), (9, [0, 6]), (10, [0, -2]), (11, [0, -4]), (12, [0, -4]), (13, [0, 4]), (14, [0, 14]), (15, [4]), (16, [-12]), (17, [29]), (18, [-24]), (19, [-14]), (20, [0, 6]), (21, [0, -4]), (22, [0, -9]), (23, [5])],
  [(0, [-4]), (1, [0, 5]), (2, [0, 6]), (3, [0, -10]), (5, [13]), (6, [-2]), (7, [-26]), (8, [4]), (10, [0, -6]), (13, [0, -10]), (14, [0, 3]), (15, [20]), (16, [4]), (17, [4]), (18, [-3]), (19, [20]), (20, [0, 6]), (21, [0, 7]), (22, [0, 2]), (23, [-6])],
  [(0, [0, -2]), (2, [4]), (4, [0, 4]), (5, [0, -3]), (6, [0, -2]), (8, [0, -2]), (9, [6]), (10, [25]), (11, [-17]), (12, [4]), (13, [10]), (14, [4]), (15, [0, 16]), (16, [0, 5]), (17, [0, 8]), (18, [0, 4]), (19, [0, -4]), (20, [-26]), (21, [-16]), (22, [-8]), (23, [0, -9])],
  [(0, [0, -1]), (1, [-4]), (4, [0, 6]), (5, [0, -4]), (6, [0, -10]), (7, [0, -10]), (9, [4]), (10, [20]), (11, [36]), (12, [4]), (13, [8]), (14, [-9]), (15, [0, 11]), (17, [0, 10]), (20, [-11]), (21, [-6]), (23, [0, -4])],
  [(0, [0, -2]), (2, [4]), (4, [0, 5]), (5, [0, 8]), (6, [0, -2]), (8, [0, -4]), (9, [13]), (10, [4]), (11, [-30]), (12, [6]), (13, [-8]), (14, [-4]), (17, [0, -2]), (20, [-8]), (21, [-5]), (22, [14]), (23, [0, 1])],
  [(1, [0, -2]), (2, [0, -1]), (3, [0, -2]), (4, [4]), (5, [4]), (6, [8]), (7, [8]), (8, [8]), (9, [0, 8]), (10, [0, 10]), (11, [0, 4]), (12, [0, 4]), (15, [-21]), (16, [-10]), (17, [-8]), (18, [-10]), (19, [1]), (20, [0, -10]), (21, [0, -5]), (23, [12])]]

theorem witQ4_row0 : checkCocycleRow 4 (ofRows witQ4Rows) 0 = true := by decide +kernel
theorem witQ4_row1 : checkCocycleRow 4 (ofRows witQ4Rows) 1 = true := by decide +kernel
theorem witQ4_row2 : checkCocycleRow 4 (ofRows witQ4Rows) 2 = true := by decide +kernel
theorem witQ4_row3 : checkCocycleRow 4 (ofRows witQ4Rows) 3 = true := by decide +kernel
theorem witQ4_row4 : checkCocycleRow 4 (ofRows witQ4Rows) 4 = true := by decide +kernel
theorem witQ4_row5 : checkCocycleRow 4 (ofRows witQ4Rows) 5 = true := by decide +kernel
theorem witQ4_row6 : checkCocycleRow 4 (ofRows witQ4Rows) 6 = true := by decide +kernel
theorem witQ4_row7 : checkCocycleRow 4 (ofRows witQ4Rows) 7 = true := by decide +kernel
theorem witQ4_row8 : checkCocycleRow 4 (ofRows witQ4Rows) 8 = true := by decide +kernel
theorem witQ4_row9 : checkCocycleRow 4 (ofRows witQ4Rows) 9 = true := by decide +kernel
theorem witQ4_row10 : checkCocycleRow 4 (ofRows witQ4Rows) 10 = true := by decide +kernel
theorem witQ4_row11 : checkCocycleRow 4 (ofRows witQ4Rows) 11 = true := by decide +kernel
theorem witQ4_row12 : checkCocycleRow 4 (ofRows witQ4Rows) 12 = true := by decide +kernel
theorem witQ4_row13 : checkCocycleRow 4 (ofRows witQ4Rows) 13 = true := by decide +kernel
theorem witQ4_row14 : checkCocycleRow 4 (ofRows witQ4Rows) 14 = true := by decide +kernel
theorem witQ4_row15 : checkCocycleRow 4 (ofRows witQ4Rows) 15 = true := by decide +kernel
theorem witQ4_row16 : checkCocycleRow 4 (ofRows witQ4Rows) 16 = true := by decide +kernel
theorem witQ4_row17 : checkCocycleRow 4 (ofRows witQ4Rows) 17 = true := by decide +kernel
theorem witQ4_row18 : checkCocycleRow 4 (ofRows witQ4Rows) 18 = true := by decide +kernel
theorem witQ4_row19 : checkCocycleRow 4 (ofRows witQ4Rows) 19 = true := by decide +kernel
theorem witQ4_row20 : checkCocycleRow 4 (ofRows witQ4Rows) 20 = true := by decide +kernel
theorem witQ4_row21 : checkCocycleRow 4 (ofRows witQ4Rows) 21 = true := by decide +kernel
theorem witQ4_row22 : checkCocycleRow 4 (ofRows witQ4Rows) 22 = true := by decide +kernel
theorem witQ4_row23 : checkCocycleRow 4 (ofRows witQ4Rows) 23 = true := by decide +kernel

theorem witQ4_cocycle : ∀ x, checkCocycleRow 4 (ofRows witQ4Rows) x = true := by
  intro x; fin_cases x
  exacts [witQ4_row0, witQ4_row1, witQ4_row2, witQ4_row3, witQ4_row4, witQ4_row5, witQ4_row6, witQ4_row7, witQ4_row8, witQ4_row9, witQ4_row10, witQ4_row11, witQ4_row12, witQ4_row13, witQ4_row14, witQ4_row15, witQ4_row16, witQ4_row17, witQ4_row18, witQ4_row19, witQ4_row20, witQ4_row21, witQ4_row22, witQ4_row23]

theorem witQ4_lead :
    checkLeadN (ofRows witQ4Rows) (fun w v => polyOfCode (codeE w v)) (-4) 4 = true := by
  decide +kernel

/-- **At `[2]_q = 0` (`h² = −4`), `4ε` survives to every page.** -/
theorem epsClass_cocycle_sq4 (h : R) (hk : h ^ 2 + 4 = 0) (a : R) (r : ℕ) :
    SurvivesTo h (-4) epsDer (4 * a) r := by
  have := epsClass_survives_all_of_check 4 4 h (by exact_mod_cast hk) _ witQ4_cocycle witQ4_lead a r
  exact_mod_cast this

end QOU.BraidKnot.LengthSpectralSequence.H4
