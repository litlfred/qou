import Mathlib.GroupTheory.Perm.List
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Algebra.Group.Subgroup.Pointwise
import Mathlib.Tactic.FinCases

/-!
# The subgroups of `S₅` up to conjugacy

`S₅` has exactly 19 conjugacy classes of subgroups. `rep` lists one subgroup of each class by two
generators; `exists_conj_rep` proves that every subgroup is conjugate to one of them, and
`rep_unique` that no two of them are conjugate.

The proof grows a subgroup one element at a time. Let `H ≤ S₅` contain a conjugate of `rep i` as
large as possible. If `H` has a further element `g`, conjugate by the elements that normalise
`rep i` to bring `g` to one of a few representatives `r` (`steps`). For each `r` the table names a
larger `rep j` and an `x` such that both generators of `x (rep j) x⁻¹` are words in the two
generators of `rep i` and `r`. So `H` contains a larger conjugate, a contradiction.

The finite check multiplies permutations written as base-8 numbers (`code`), so that the kernel
does it with natural-number arithmetic. No `native_decide`.
-/

set_option autoImplicit false

namespace SubgroupsS5

open Equiv Equiv.Perm Subgroup

/-! ## Permutations as numbers -/

/-- The permutation `σ` as the base-8 number with digits `σ 0, …, σ 4`. -/
def code (σ : Perm (Fin 5)) : ℕ :=
  σ 0 + 8 * σ 1 + 64 * σ 2 + 512 * σ 3 + 4096 * σ 4

/-- The digit of `a` at place `k`. -/
def dig (a k : ℕ) : ℕ := a / 8 ^ k % 8

/-- The product of two codes. -/
def cmul (a b : ℕ) : ℕ :=
  dig a (dig b 0) + 8 * dig a (dig b 1) + 64 * dig a (dig b 2) + 512 * dig a (dig b 3) +
    4096 * dig a (dig b 4)

theorem dig_code (σ : Perm (Fin 5)) (i : Fin 5) : dig (code σ) i = σ i := by
  have h0 := (σ 0).2
  have h1 := (σ 1).2
  have h2 := (σ 2).2
  have h3 := (σ 3).2
  have h4 := (σ 4).2
  fin_cases i <;> simp [dig, code] <;> omega

theorem code_mul (σ τ : Perm (Fin 5)) : code (σ * τ) = cmul (code σ) (code τ) := by
  have h : ∀ i : Fin 5, dig (code σ) (dig (code τ) i) = (σ * τ) i := fun i => by
    rw [dig_code, dig_code]; rfl
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  have h4 := h 4
  simp only [Fin.isValue, Fin.val_zero, Fin.val_one, Fin.val_two] at h0 h1 h2
  rw [show ((3 : Fin 5) : ℕ) = 3 from rfl] at h3
  rw [show ((4 : Fin 5) : ℕ) = 4 from rfl] at h4
  rw [cmul, h0, h1, h2, h3, h4]; rfl

theorem code_injective : Function.Injective code := fun σ τ h => by
  ext i; rw [← dig_code, h, dig_code]

/-! ## The 19 subgroups -/

/-- The cycle through the listed points. -/
def cyc (l : List (Fin 5)) : Perm (Fin 5) := l.formPerm

/-- Two generators of each representative. -/
def gen : Fin 19 → Perm (Fin 5) × Perm (Fin 5) :=
  ![(1, 1),
    (cyc [0, 1] * cyc [2, 3], 1),
    (cyc [0, 1], 1),
    (cyc [0, 1, 2], 1),
    (cyc [0, 1], cyc [2, 3]),
    (cyc [0, 1] * cyc [2, 3], cyc [0, 2] * cyc [1, 3]),
    (cyc [0, 1, 2, 3], 1),
    (cyc [0, 1, 2, 3, 4], 1),
    (cyc [0, 1, 2], cyc [3, 4]),
    (cyc [0, 1, 2], cyc [0, 1]),
    (cyc [0, 1, 2], cyc [0, 1] * cyc [3, 4]),
    (cyc [0, 1, 2, 3], cyc [0, 2]),
    (cyc [0, 1, 2, 3, 4], cyc [1, 4] * cyc [2, 3]),
    (cyc [0, 1, 2] * cyc [3, 4], cyc [0, 1]),
    (cyc [0, 1, 2], cyc [0, 1] * cyc [2, 3]),
    (cyc [0, 1, 2, 3, 4], cyc [1, 2, 4, 3]),
    (cyc [0, 1, 2, 3], cyc [0, 1]),
    (cyc [0, 1, 2, 3, 4], cyc [0, 1, 2]),
    (cyc [0, 1, 2, 3, 4], cyc [0, 1])]

/-- The representatives, in the order: `1`, `⟨(01)(23)⟩`, `⟨(01)⟩`, `C₃`, `⟨(01), (23)⟩`,
`V₄ ◁ A₄`, `C₄`, `C₅`, `C₆`, `S₃`, `S₃` twisted, `D₄`, `D₅`, `S₃ × S₂`, `A₄`, `F₂₀`, `S₄`, `A₅`,
`S₅`. -/
def rep (i : Fin 19) : Subgroup (Perm (Fin 5)) := closure {(gen i).1, (gen i).2}

/-- The codes of the generators. -/
def cgen : List (ℕ × ℕ) :=
  [(18056, 18056),
   (17601, 18056),
   (18049, 18056),
   (17937, 18056),
   (18049, 17608),
   (17601, 16922),
   (16593, 18056),
   (2257, 18056),
   (17937, 14472),
   (17937, 18049),
   (17937, 14465),
   (16593, 17930),
   (2257, 5344),
   (14353, 18049),
   (17937, 17601),
   (2257, 13072),
   (16593, 18049),
   (2257, 17937),
   (2257, 18049)]

/-- The codes of the elements of each representative. -/
def cels : List (List ℕ) :=
  [[18056],
   [18056, 17601],
   [18056, 18049],
   [18056, 17937, 17986],
   [18056, 18049, 17608, 17601],
   [18056, 17601, 16922, 16467],
   [18056, 16593, 16922, 17475],
   [18056, 2257, 4378, 8739, 13380],
   [18056, 17937, 14472, 17986, 14353, 14402],
   [18056, 17937, 18049, 17986, 17930, 18000],
   [18056, 17937, 14465, 17986, 14346, 14416],
   [18056, 16593, 17930, 16922, 16467, 17601, 17475, 17048],
   [18056, 2257, 5344, 4378, 9985, 668, 8739, 14346, 16467, 13380],
   [18056, 14353, 18049, 17986, 14346, 14416, 14472, 18000, 17930, 14402, 17937, 14465],
   [18056, 17937, 17601, 17986, 16586, 17496, 17104, 16537, 17419, 17027, 16922, 16467],
   [18056, 2257, 13072, 4378, 17433, 1634, 5344, 8739, 6275, 9985, 8396, 14346, 668, 10328,
   13380, 16467, 12449, 17090, 5652, 1291],
   [18056, 16593, 18049, 16922, 16586, 17104, 17475, 16915, 17433, 16474, 17090, 17496, 17986,
   17027, 17419, 16467, 16523, 17608, 18000, 17048, 17930, 17937, 16537, 17601],
   [18056, 2257, 17937, 4378, 2138, 6338, 17986, 8739, 4259, 8459, 2187, 8984, 6296, 10440,
   13380, 8900, 12820, 4308, 13345, 8417, 12561, 1123, 787, 6163, 1305, 10265, 13576, 17496,
   13058, 16922, 5764, 5148, 8284, 5666, 12386, 12428, 1228, 738, 5379, 10307, 1697, 17419, 9824,
   12960, 17027, 17104, 5904, 9740, 16537, 668, 5344, 1620, 14465, 17601, 14416, 9985, 16467,
   16586, 1802, 14346],
   [18056, 2257, 18049, 4378, 2250, 6352, 8739, 4371, 8473, 794, 6338, 13380, 8732, 12834, 5155,
   8459, 8291, 787, 8984, 13408, 17475, 9796, 12820, 12932, 5148, 13345, 13324, 8284, 12386,
   1123, 8963, 1676, 14472, 17496, 17608, 9824, 17986, 18000, 12960, 17027, 5764, 17419, 9740,
   12372, 12428, 1116, 16593, 1697, 1809, 14465, 2187, 2201, 17601, 1228, 10440, 1620, 14416,
   17048, 17104, 5792, 17433, 9761, 17930, 17937, 12449, 16523, 6170, 16586, 4308, 4322, 1802,
   5904, 12561, 6296, 16537, 1249, 1305, 10433, 1634, 14402, 2131, 2138, 17090, 724, 6275, 5316,
   5652, 14353, 6163, 10265, 16922, 8417, 738, 5890, 5666, 12554, 4252, 4259, 1291, 5400, 8396,
   9992, 10328, 16474, 13072, 5344, 14346, 13058, 5379, 10251, 10307, 16915, 8928, 8900, 675,
   9985, 16467, 668, 13569, 13576]]

/-- For each `rep i`, representatives `r` of the elements outside it up to its normaliser, each
with `(r, x, j, w₁, w₂)`: the generators of `x (rep j) x⁻¹` are the words `w₁, w₂` in the
generators of `rep i` (letters `0, 1`) and `r` (letter `2`). -/
def steps : List (List (ℕ × ℕ × ℕ × List ℕ × List ℕ)) :=
  [[(14472, 8739, 2, [2], []), (10440, 4378, 3, [2], []), (14416, 2257, 1, [2], []),
   (6352, 2257, 6, [2], []), (10433, 4322, 8, [2,2], [2,2,2]), (2257, 18056, 7, [2], [])],
   [(14472, 4259, 13, [0,2], [2]), (17608, 18056, 4, [0,2], [2]), (10440, 4378, 10, [2], [0]),
   (18000, 18049, 11, [2,0], [2]), (14416, 10440, 12, [0,2], [2]), (17104, 16474, 14, [2], [0]),
   (6352, 14472, 15, [0,2,2], [2]), (13072, 8291, 18, [2,2,0,2,0,2], [2,0,2,0,2,0]),
   (5904, 12561, 17, [2,0,2,0], [2]), (13408, 13058, 15, [2,0,2], [2,0]),
   (5344, 13576, 10, [0,2], [0]), (10433, 4259, 13, [2], [0,2]),
   (14353, 8739, 18, [2,0,2,2,2,0], [2,2,2]), (16593, 18056, 11, [2], [2,0]),
   (2257, 13072, 17, [2,2], [2,0]), (12561, 8732, 12, [2], [0]), (16922, 18056, 5, [0], [2]),
   (6170, 14402, 18, [0,2,0,2,0], [2,2,2]), (16474, 18000, 6, [2], []),
   (2138, 18000, 17, [2], [2,0,2,2])],
   [(14472, 10440, 4, [0], [2]), (10440, 4378, 8, [2], [0]), (18000, 18056, 9, [0,2], [0]),
   (14416, 18056, 13, [0,2], [0]), (17104, 18056, 16, [0,2], [0]), (6352, 18056, 18, [0,2], [0]),
   (14465, 10440, 4, [0], [0,2]), (10433, 4378, 8, [0,2], [0]), (17937, 18056, 9, [2], [0]),
   (14353, 18056, 13, [2], [0]), (16593, 18056, 16, [2], [0]), (2257, 18056, 18, [2], [0]),
   (16922, 18000, 11, [0,2], [0]), (6170, 13576, 18, [0,2,0,2], [0]),
   (16474, 18000, 11, [2], [0]), (2138, 13576, 18, [2,2], [0])],
   [(14472, 18056, 8, [0], [2]), (17608, 16922, 16, [0,2], [2]), (10440, 18056, 17, [0,2], [0]),
   (18000, 17937, 9, [0], [2]), (14416, 17937, 10, [0], [2]), (17104, 18056, 14, [0], [0,2]),
   (6352, 10328, 18, [2,2,0], [0,2,2,0,2]), (8984, 18056, 17, [2,0,2,0], [0]),
   (5400, 4322, 18, [2,2,2,0,2,0], [0,2,0,2,0,2]), (17601, 18056, 14, [0], [2]),
   (10433, 14472, 18, [0,2,2], [2,2,2]), (14353, 18056, 8, [0], [0,0,2]),
   (16593, 16922, 16, [2], [0,0,2]), (2257, 18056, 17, [2], [0]),
   (8473, 5666, 18, [2,2,2,0,2,0], [2,2,2]), (1305, 17937, 17, [2,2], [0])],
   [(14472, 4378, 13, [0,1,2], [1]), (10440, 4378, 13, [0,2], [1]),
   (18000, 18056, 16, [0,2,1], [0]), (14416, 14472, 18, [0,2,1], [0]),
   (17104, 18056, 16, [0,2], [0]), (6352, 18056, 18, [0,2], [0]), (13072, 14472, 18, [0,2], [0]),
   (5904, 18056, 18, [0,2,1], [0]), (13408, 9992, 18, [0,2], [0]), (5344, 13576, 13, [0,2], [0]),
   (10433, 4378, 13, [2], [1]), (14353, 14472, 18, [2,1], [0]), (16593, 18056, 16, [2], [0]),
   (2257, 18056, 18, [2], [0]), (12561, 14472, 18, [2], [0]), (16922, 18000, 11, [0,2], [0]),
   (6170, 13576, 18, [0,1,2,2], [0]), (16474, 18000, 11, [2], [0]),
   (2138, 13576, 18, [2,2], [0])],
   [(14472, 8739, 18, [0,2,1,2,1], [2]), (17608, 17090, 11, [2,1], [2]),
   (10440, 4378, 17, [2,1,2,1], [2]), (14416, 1305, 17, [0,2], [2,0,2,1]),
   (17104, 16474, 14, [2], [0]), (6352, 14472, 18, [0,2,2], [2,0,2,2,1]),
   (10433, 1634, 18, [1,2,2], [2,0]), (14353, 5155, 18, [2,0,2,1], [2,2,2]),
   (16593, 18056, 11, [2], [2,0]), (2257, 13072, 17, [2,2], [2,0])],
   [(14472, 8739, 18, [0,2], [2]), (17608, 16922, 16, [0], [2]),
   (10440, 10328, 18, [2,0,0], [0,0,2,0,2]), (14416, 18049, 15, [0,0,2], [2,0]),
   (17104, 18056, 16, [0], [0,2,2]), (6352, 10440, 18, [0,2], [2,2,0,2,0]),
   (13072, 9796, 15, [0,2], [0]), (10328, 17608, 15, [0,0,2,0], [2]),
   (17048, 16593, 11, [0], [2]), (6296, 10440, 18, [2,0,2,0,0,0], [0,2,0,2,0,2]),
   (8984, 10328, 18, [0,2,0,2,0,0], [2,0,2,0,2,0]), (17601, 18056, 11, [0], [0,2]),
   (10433, 14465, 18, [0,2,2,2,2,0], [2,2,2]), (14353, 5155, 18, [0,2], [2,2,2]),
   (2257, 8739, 18, [2], [0,0,0,2]), (17433, 16593, 16, [0], [2,0,0]),
   (10265, 9761, 18, [2,2], [0,2,2]), (1305, 9796, 15, [2], [0]),
   (6170, 12386, 18, [2,0], [0,2,0])],
   [(14472, 8739, 18, [0], [2]), (10440, 4378, 17, [0], [2]), (14416, 13072, 17, [0,0], [2,0]),
   (6352, 18056, 18, [0], [0,2,2,2]), (13072, 18056, 15, [0], [2]),
   (10328, 18056, 15, [0], [2,2,2]), (5344, 18056, 12, [0], [2]),
   (10433, 18056, 18, [0], [2,2,2]), (12561, 4378, 17, [0], [2,0,2,2])],
   [(17608, 4378, 18, [0,2,1], [2]), (10440, 8739, 18, [0,2], [1]),
   (18000, 17937, 13, [0,1], [2]), (14416, 17937, 13, [0,1], [1,2]),
   (17104, 8291, 18, [1,2,0,1,2], [1]), (6352, 8284, 18, [2,0,2], [1]),
   (8984, 8739, 18, [2,0,2,0], [1]), (5400, 17608, 18, [0,2,1], [0,1,2,2]),
   (17601, 8739, 18, [0,1,2,1,2], [1]), (10433, 8732, 18, [0,2,2], [1]),
   (16593, 8739, 18, [2,1], [1]), (2257, 8739, 18, [2], [1]), (8473, 12834, 18, [2,1], [2,2,2]),
   (1305, 1123, 18, [2,2], [1])],
   [(14472, 18056, 13, [0,2], [1]), (17608, 18056, 16, [0,2], [1]),
   (10440, 18056, 18, [0,2], [1]), (14416, 18056, 13, [1,2], [1]),
   (17104, 18056, 16, [1,2], [1]), (6352, 18056, 18, [1,2], [1]), (8984, 17608, 18, [0,2], [1]),
   (5400, 17608, 18, [1,2], [1]), (17601, 18056, 16, [0,1,2], [1]),
   (10433, 18056, 18, [0,1,2], [1]), (14353, 18056, 13, [2], [1]), (16593, 18056, 16, [2], [1]),
   (2257, 18056, 18, [2], [1]), (8473, 17608, 18, [0,1,2], [1]), (1305, 17608, 18, [2], [1])],
   [(14472, 18056, 13, [0,2], [1,2]), (17608, 16922, 18, [1,2,1,0,2], [2]),
   (10440, 18056, 17, [0,2], [0]), (18000, 17937, 13, [1,2], [2]),
   (17104, 14472, 17, [1,2], [0]), (6352, 2201, 18, [0,2,2], [2,1,0]),
   (8984, 18056, 17, [2,0,2,0], [0]), (5400, 4378, 18, [2,1,2,0], [1,2,1,2,1,2]),
   (17601, 18056, 17, [0,2,1], [0]), (10433, 12386, 18, [2,0,2], [1,2]),
   (14353, 17937, 13, [2], [1,2]), (16593, 8984, 18, [2,2,1], [2,0,0]),
   (2257, 18056, 17, [2], [0]), (8473, 4322, 18, [1,2,2,0], [2,2,2]),
   (1305, 17937, 17, [2,2], [0])],
   [(14472, 8739, 18, [0,2], [2]), (17608, 16922, 16, [0], [2]),
   (10440, 18000, 18, [0,0,2], [1]), (14416, 18000, 18, [0,2,1], [1]),
   (17104, 18000, 16, [2,0], [1]), (6352, 6352, 18, [1,2], [1]), (13072, 14416, 18, [2,0], [1]),
   (10328, 18000, 18, [1,2], [1]), (6296, 18000, 18, [1,2,0,1,2,0], [1]),
   (8984, 6352, 18, [2,0,2,1], [1]), (10433, 18056, 18, [1,2], [2,2,2]),
   (14353, 18000, 18, [0,2], [1]), (2257, 13072, 18, [2,2], [1]), (17433, 17986, 16, [2], [1]),
   (10265, 17986, 18, [2], [1]), (1305, 6338, 18, [2,2], [1]), (6170, 18000, 18, [2,0,2,0], [1])],
   [(14472, 8739, 18, [0], [2]), (10440, 4378, 17, [0], [2]), (14416, 13072, 17, [0,0], [2,0]),
   (6352, 17433, 18, [0,0], [1,2]), (13072, 18056, 15, [0], [2]), (10328, 18056, 15, [0], [1,2]),
   (10433, 18056, 18, [0], [2,2,2]), (12561, 8739, 17, [0], [1,2,2])],
   [(17608, 14472, 18, [0,2], [1]), (10440, 18049, 18, [0,0,2], [1]),
   (17104, 14465, 18, [0,1,2], [1]), (6352, 18056, 18, [1,2], [1]),
   (8984, 13569, 18, [2,0,0], [1]), (5400, 17608, 18, [1,2], [1]),
   (17601, 14472, 18, [0,1,2], [1]), (10433, 18056, 18, [1,0,0,2], [1]),
   (16593, 14465, 18, [0,2], [1]), (2257, 18056, 18, [2], [1]),
   (8473, 18056, 18, [0,2,2,2], [1]), (1305, 17608, 18, [2], [1])],
   [(14472, 8739, 18, [0,2,1,2,1], [2]), (17608, 16922, 16, [0,2], [2]),
   (10440, 18056, 17, [0,2], [0]), (14416, 17986, 17, [1,2], [0]),
   (6352, 13345, 18, [2,1,2], [2,1,0]), (10433, 12386, 18, [2,0,2], [2,1]),
   (14353, 8739, 18, [2,1,0,0,2,1], [0,0,2]), (16593, 18056, 16, [2], [2,1,0]),
   (2257, 18056, 17, [2], [0])],
   [(14472, 8739, 18, [0], [2]), (10440, 2257, 18, [0], [1,2]), (14416, 4378, 18, [0], [2,1]),
   (6352, 4378, 18, [0], [1,2,2]), (10433, 18056, 18, [0], [2,2,2]),
   (12561, 18056, 18, [0], [1,0,2,0])],
   [(14472, 18056, 18, [0,2], [1]), (10440, 14465, 18, [0,2,0], [1]),
   (14416, 14472, 18, [2,0,1], [1]), (6352, 18056, 18, [1,2], [1]),
   (10433, 14465, 18, [0,1,2,0], [1]), (14353, 14465, 18, [2,0], [1]),
   (2257, 18056, 18, [2], [1])],
   [(14472, 8739, 18, [0], [2]), (6352, 18056, 18, [0], [0,2,2,2]),
   (10433, 18056, 18, [0], [2,2,2])],
   []]

/-- The codes of the generators of `rep i`. -/
def cg (i : ℕ) : ℕ × ℕ := cgen.getD i (0, 0)

/-- The codes of the elements of `rep i`. -/
def ce (i : ℕ) : List ℕ := cels.getD i []

theorem code_gen : ∀ i : Fin 19, (code (gen i).1, code (gen i).2) = cg i := by decide +kernel

theorem code_gen₁ (i : Fin 19) : code (gen i).1 = (cg i).1 := congrArg Prod.fst (code_gen i)

theorem code_gen₂ (i : Fin 19) : code (gen i).2 = (cg i).2 := congrArg Prod.snd (code_gen i)

theorem code_one : code 1 = 18056 := by decide +kernel

/-! ## The elements of each representative -/

/-- Every listed element after the first is an earlier one times a generator. -/
def grown (a b : ℕ) : List ℕ → List ℕ → Bool
  | _, [] => true
  | known, n :: t => (known.any fun k => cmul k a == n || cmul k b == n) && grown a b (n :: known) t

theorem mem_of_grown {K : Subgroup (Perm (Fin 5))} {σ τ : Perm (Fin 5)} (hσ : σ ∈ K) (hτ : τ ∈ K) :
    ∀ (l known : List ℕ), (∀ n ∈ known, ∃ ρ ∈ K, code ρ = n) →
      grown (code σ) (code τ) known l = true → ∀ n ∈ l, ∃ ρ ∈ K, code ρ = n
  | [], _, _, _, n, hn => absurd hn List.not_mem_nil
  | m :: t, known, hk, h, n, hn => by
    rw [grown, Bool.and_eq_true, List.any_eq_true] at h
    obtain ⟨⟨k, hkm, hkk⟩, ht⟩ := h
    have hm : ∃ ρ ∈ K, code ρ = m := by
      obtain ⟨ρ, hρ, rfl⟩ := hk k hkm
      rw [Bool.or_eq_true, beq_iff_eq, beq_iff_eq, ← code_mul, ← code_mul] at hkk
      rcases hkk with h | h
      · exact ⟨_, K.mul_mem hρ hσ, h⟩
      · exact ⟨_, K.mul_mem hρ hτ, h⟩
    rcases List.mem_cons.1 hn with rfl | hn
    · exact hm
    · refine mem_of_grown hσ hτ t (m :: known) (fun a ha => ?_) ht n hn
      rcases List.mem_cons.1 ha with rfl | ha
      · exact hm
      · exact hk a ha

theorem ce_grown : ∀ i : Fin 19, (ce i).head? = some 18056 ∧
    grown (cg i).1 (cg i).2 [18056] (ce i).tail = true := by decide +kernel

theorem ce_closed : ∀ i : Fin 19, ((ce i).all fun n =>
    (ce i).contains (cmul n (cg i).1) && (ce i).contains (cmul n (cg i).2)) = true := by
  decide +kernel

theorem mem_rep_of_mem_ce {i : Fin 19} {n : ℕ} (hn : n ∈ ce i) : ∃ ρ ∈ rep i, code ρ = n := by
  obtain ⟨h0, h1⟩ := ce_grown i
  have h1' : ∀ n ∈ [18056], ∃ ρ ∈ rep i, code ρ = n := fun n hn =>
    ⟨1, one_mem _, by rw [code_one, List.mem_singleton.1 hn]⟩
  rw [← code_gen i] at h1
  have key := mem_of_grown (K := rep i) (subset_closure (by simp)) (subset_closure (by simp))
    _ _ h1' h1
  cases hl : ce i with
  | nil => rw [hl] at hn; exact absurd hn List.not_mem_nil
  | cons a t =>
    rw [hl] at h0 key hn
    rcases List.mem_cons.1 hn with rfl | hn
    · exact h1' _ (by simpa using h0)
    · exact key n hn

/-- The table `cels` lists the elements. -/
theorem mem_rep_iff {i : Fin 19} {σ : Perm (Fin 5)} : σ ∈ rep i ↔ code σ ∈ ce i := by
  constructor
  · intro h
    have hc := List.all_eq_true.1 (ce_closed i)
    simp only [Bool.and_eq_true, List.contains_iff_mem, ← code_gen₁, ← code_gen₂] at hc
    have hfin : ∀ x ∈ ({(gen i).1, (gen i).2} : Set (Perm (Fin 5))), ∀ ρ, code ρ ∈ ce i →
        code (ρ * x) ∈ ce i := by
      rintro x (rfl | rfl) ρ hρ <;> rw [code_mul]
      · exact (hc _ hρ).1
      · exact (hc _ hρ).2
    -- right multiplication by a generator permutes the finite set of listed elements
    have hinv : ∀ x ∈ ({(gen i).1, (gen i).2} : Set (Perm (Fin 5))), ∀ ρ, code ρ ∈ ce i →
        code (ρ * x⁻¹) ∈ ce i := by
      intro x hx ρ hρ
      have hp : ∀ n : ℕ, code (ρ * x ^ n) ∈ ce i := fun n => by
        induction n with
        | zero => simpa using hρ
        | succ n ih => rw [pow_succ, ← mul_assoc]; exact hfin x hx _ ih
      have hx1 : x ^ (orderOf x - 1) = x⁻¹ := by
        rw [eq_inv_iff_mul_eq_one, ← pow_succ, Nat.sub_add_cancel (orderOf_pos x), pow_orderOf_eq_one]
      rw [← hx1]; exact hp _
    refine closure_induction_right (p := fun σ _ => code σ ∈ ce i) ?_ ?_ ?_ h
    · show code 1 ∈ ce i
      rw [code_one]; exact List.mem_of_mem_head? (ce_grown i).1
    · exact fun ρ _ x hx hρ => hfin x hx ρ hρ
    · exact fun ρ _ x hx hρ => hinv x hx ρ hρ
  · intro h
    obtain ⟨ρ, hρ, he⟩ := mem_rep_of_mem_ce h
    exact code_injective he ▸ hρ

theorem ce_last : ∀ σ : Perm (Fin 5), code σ ∈ ce 18 := by decide +kernel

theorem rep_last : rep 18 = ⊤ := (eq_top_iff' _).2 fun σ => mem_rep_iff.2 (ce_last σ)

theorem ce_nodup : ∀ i : Fin 19, (ce i).Nodup := by decide +kernel

theorem card_rep (i : Fin 19) : Nat.card (rep i) = (ce i).length := by
  rw [← List.toFinset_card_of_nodup (ce_nodup i), ← Nat.card_eq_finsetCard]
  refine Nat.card_congr (Equiv.ofBijective
    (fun σ => ⟨code σ.1, List.mem_toFinset.2 (mem_rep_iff.1 σ.2)⟩) ⟨fun σ τ h => ?_, ?_⟩)
  · exact Subtype.ext (code_injective (congrArg Subtype.val h))
  · rintro ⟨n, hn⟩
    obtain ⟨ρ, hρ, rfl⟩ := mem_rep_of_mem_ce (List.mem_toFinset.1 hn)
    exact ⟨⟨ρ, hρ⟩, rfl⟩

/-! ## Growing a subgroup -/

/-- The value of a word in the letters `a, b, r`. -/
def word (a b r : ℕ) (w : List ℕ) : ℕ :=
  w.foldl (fun n k => cmul n (if k = 0 then a else if k = 1 then b else r)) 18056

/-- Does the row `(r, x, j, w₁, w₂)` hold for `rep i`? -/
def rowOk (i : ℕ) (s : ℕ × ℕ × ℕ × List ℕ × List ℕ) : Bool :=
  decide (s.2.2.1 < 19) && decide ((ce i).length < (ce s.2.2.1).length) && (ce 18).contains s.2.1 &&
    cmul s.2.1 (cg s.2.2.1).1 == cmul (word (cg i).1 (cg i).2 s.1 s.2.2.2.1) s.2.1 &&
    cmul s.2.1 (cg s.2.2.1).2 == cmul (word (cg i).1 (cg i).2 s.1 s.2.2.2.2) s.2.1

theorem rows_ok : ∀ i : Fin 19, ((steps.getD i []).all (rowOk i)) = true := by decide +kernel

/-- The code of the inverse: the digit at place `σ k` is `k`. -/
def cinv (a : ℕ) : ℕ :=
  8 ^ dig a 1 + 2 * 8 ^ dig a 2 + 3 * 8 ^ dig a 3 + 4 * 8 ^ dig a 4

theorem cinv_ok : ((ce 18).all fun m => cmul m (cinv m) == 18056) = true := by decide +kernel

theorem code_inv (σ : Perm (Fin 5)) : code σ⁻¹ = cinv (code σ) := by
  have h := List.all_eq_true.1 cinv_ok _ (ce_last σ)
  obtain ⟨τ, hτ⟩ : ∃ τ, code τ = cinv (code σ) := by
    have h2 : ((ce 18).all fun m => (ce 18).contains (cinv m)) = true := by decide +kernel
    have h3 := List.all_eq_true.1 h2 _ (ce_last σ)
    obtain ⟨τ, -, hτ⟩ := mem_rep_of_mem_ce (i := 18) (List.contains_iff_mem.1 h3)
    exact ⟨τ, hτ⟩
  rw [beq_iff_eq, ← hτ, ← code_mul, ← code_one] at h
  rw [← hτ, inv_eq_of_mul_eq_one_right (code_injective h)]

/-- The conjugate `m n m⁻¹`. -/
def cconj (m n : ℕ) : ℕ := cmul (cmul m n) (cinv m)

theorem code_conj (σ τ : Perm (Fin 5)) : code (σ * τ * σ⁻¹) = cconj (code σ) (code τ) := by
  rw [cconj, code_mul, code_mul, code_inv]

/-- The elements that conjugate both generators of `rep i` into `rep i`. -/
def cnorm (i : ℕ) : List ℕ :=
  (ce 18).filter fun m => (ce i).contains (cconj m (cg i).1) && (ce i).contains (cconj m (cg i).2)

/-- The elements outside `rep i` that the table reaches. -/
def reached (i : ℕ) : List ℕ :=
  (cnorm i).flatMap fun m => (steps.getD i []).map fun s => cconj m s.1

/-- A set of numbers as the number with these binary digits. -/
def bits (l : List ℕ) : ℕ := l.foldr (fun n a => 2 ^ n ||| a) 0

theorem testBit_bits (l : List ℕ) (n : ℕ) : (bits l).testBit n = true ↔ n ∈ l := by
  induction l with
  | nil => simp [bits]
  | cons a t ih =>
    rw [bits, List.foldr_cons, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow]
    rw [bits] at ih
    rw [ih, List.mem_cons, decide_eq_true_eq, eq_comm]

theorem all_reached : ∀ i : Fin 19, bits (ce i) ||| bits (reached i) = bits (ce 18) := by
  decide +kernel

theorem mem_or_reached (i : Fin 19) (σ : Perm (Fin 5)) : σ ∈ rep i ∨ code σ ∈ reached i := by
  have h := (testBit_bits (ce 18) (code σ)).2 (ce_last σ)
  rw [← all_reached i, Nat.testBit_or, Bool.or_eq_true, testBit_bits, testBit_bits] at h
  exact h.imp mem_rep_iff.2 id

theorem code_word {H : Subgroup (Perm (Fin 5))} {a b r : Perm (Fin 5)} (ha : a ∈ H) (hb : b ∈ H)
    (hr : r ∈ H) (w : List ℕ) : ∃ σ ∈ H, code σ = word (code a) (code b) (code r) w := by
  have key : ∀ (w : List ℕ) (ρ : Perm (Fin 5)), ρ ∈ H → ∃ σ ∈ H, code σ = w.foldl (fun n k =>
      cmul n (if k = 0 then code a else if k = 1 then code b else code r)) (code ρ) := by
    intro w
    induction w with
    | nil => exact fun ρ hρ => ⟨ρ, hρ, rfl⟩
    | cons k t ih =>
      intro ρ hρ
      rw [List.foldl_cons]
      split_ifs
      · rw [← code_mul]; exact ih _ (H.mul_mem hρ ha)
      · rw [← code_mul]; exact ih _ (H.mul_mem hρ hb)
      · rw [← code_mul]; exact ih _ (H.mul_mem hρ hr)
  rw [word, ← code_one]; exact key w 1 H.one_mem

/-- `H` contains the conjugate `x (rep i) x⁻¹`. -/
def Contains (H : Subgroup (Perm (Fin 5))) (i : Fin 19) (x : Perm (Fin 5)) : Prop :=
  ∀ σ ∈ rep i, x * σ * x⁻¹ ∈ H

theorem contains_of_gen {H : Subgroup (Perm (Fin 5))} {i : Fin 19} {x : Perm (Fin 5)}
    (h1 : x * (gen i).1 * x⁻¹ ∈ H) (h2 : x * (gen i).2 * x⁻¹ ∈ H) : Contains H i x := by
  have h : rep i ≤ H.comap (MulAut.conj x).toMonoidHom := by
    rw [rep, closure_le]
    rintro σ (rfl | rfl)
    · exact h1
    · exact h2
  exact fun σ hσ => h hσ

/-- **One step.** A subgroup that contains `rep i` and one more element contains a conjugate of a
larger representative. -/
theorem step {H : Subgroup (Perm (Fin 5))} {i : Fin 19} (hi : rep i ≤ H) {g : Perm (Fin 5)}
    (hg : g ∈ H) (hgi : g ∉ rep i) :
    ∃ (j : Fin 19) (x : Perm (Fin 5)), (ce i).length < (ce j).length ∧ Contains H j x := by
  have hr := (mem_or_reached i g).resolve_left hgi
  obtain ⟨m, hm, hr⟩ := List.mem_flatMap.1 hr
  obtain ⟨⟨r, x, j, w₁, w₂⟩, hs, he⟩ := List.mem_map.1 hr
  rw [cnorm, List.mem_filter, Bool.and_eq_true, List.contains_iff_mem, List.contains_iff_mem] at hm
  obtain ⟨hm, hm1, hm2⟩ := hm
  obtain ⟨μ, -, rfl⟩ := mem_rep_of_mem_ce (i := 18) hm
  have hrow := List.all_eq_true.1 (rows_ok i) _ hs
  simp only [rowOk, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, List.contains_iff_mem] at hrow
  obtain ⟨⟨⟨⟨hj, hlt⟩, hx⟩, h1⟩, h2⟩ := hrow
  obtain ⟨ξ, -, rfl⟩ := mem_rep_of_mem_ce (i := 18) hx
  -- bring `g` to `r` by conjugating with `μ⁻¹`
  have hρ : code (μ⁻¹ * g * μ) = r := by
    have hrS : ∃ ρ, code ρ = r := by
      have h3 : ∀ i : Fin 19, ((steps.getD i []).all fun s => (ce 18).contains s.1) = true := by
        decide +kernel
      obtain ⟨ρ, -, hρ⟩ := mem_rep_of_mem_ce (i := 18)
        (List.contains_iff_mem.1 (List.all_eq_true.1 (h3 i) _ hs))
      exact ⟨ρ, hρ⟩
    obtain ⟨ρ, rfl⟩ := hrS
    rw [← code_conj] at he
    rw [← code_injective he]; congr 1; group
  let K : Subgroup (Perm (Fin 5)) := H.comap (MulAut.conj μ).toMonoidHom
  have hK : ∀ σ, σ ∈ K ↔ μ * σ * μ⁻¹ ∈ H := fun σ => Iff.rfl
  have ka : (gen i).1 ∈ K := by
    rw [hK]; apply hi; rw [mem_rep_iff, code_conj, code_gen₁]; exact hm1
  have kb : (gen i).2 ∈ K := by
    rw [hK]; apply hi; rw [mem_rep_iff, code_conj, code_gen₂]; exact hm2
  have kr : μ⁻¹ * g * μ ∈ K := by
    rw [hK]; have : μ * (μ⁻¹ * g * μ) * μ⁻¹ = g := by group
    rwa [this]
  obtain ⟨σ₁, k1, c1⟩ := code_word ka kb kr w₁
  obtain ⟨σ₂, k2, c2⟩ := code_word ka kb kr w₂
  rw [hρ, code_gen₁, code_gen₂] at c1 c2
  have g1 : code (gen ⟨j, hj⟩).1 = (cg j).1 := code_gen₁ ⟨j, hj⟩
  have g2 : code (gen ⟨j, hj⟩).2 = (cg j).2 := code_gen₂ ⟨j, hj⟩
  rw [← c1, ← g1, ← code_mul, ← code_mul] at h1
  rw [← c2, ← g2, ← code_mul, ← code_mul] at h2
  refine ⟨⟨j, hj⟩, μ * ξ, hlt, contains_of_gen ?_ ?_⟩
  · have : μ * ξ * (gen ⟨j, hj⟩).1 * (μ * ξ)⁻¹ = μ * σ₁ * μ⁻¹ := by
      rw [mul_assoc μ, code_injective h1]; group
    rw [this]; exact (hK _).1 k1
  · have : μ * ξ * (gen ⟨j, hj⟩).2 * (μ * ξ)⁻¹ = μ * σ₂ * μ⁻¹ := by
      rw [mul_assoc μ, code_injective h2]; group
    rw [this]; exact (hK _).1 k2

/-! ## The classification -/

/-- **Every subgroup of `S₅` is conjugate to one of the 19 representatives.** -/
theorem exists_conj_rep (H : Subgroup (Perm (Fin 5))) :
    ∃ (i : Fin 19) (x : Perm (Fin 5)), ∀ σ, σ ∈ rep i ↔ x * σ * x⁻¹ ∈ H := by
  have key : ∀ (n : ℕ) (i : Fin 19) (x : Perm (Fin 5)), 120 - (ce i).length = n →
      Contains H i x → ∃ (i : Fin 19) (x : Perm (Fin 5)), ∀ σ, σ ∈ rep i ↔ x * σ * x⁻¹ ∈ H := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro i x hn hc
      by_cases hall : ∀ σ, x * σ * x⁻¹ ∈ H → σ ∈ rep i
      · exact ⟨i, x, fun σ => ⟨hc σ, hall σ⟩⟩
      · push_neg at hall
        obtain ⟨g, hg, hgi⟩ := hall
        obtain ⟨j, y, hlt, hj⟩ := step (H := H.comap (MulAut.conj x).toMonoidHom)
          (fun σ hσ => hc σ hσ) hg hgi
        have hb : ∀ j : Fin 19, (ce j).length ≤ 120 := by decide +kernel
        refine ih _ ?_ j (x * y) rfl fun σ hσ => ?_
        · have := hb j; omega
        · have h : x * (y * σ * y⁻¹) * x⁻¹ ∈ H := hj σ hσ
          have e : x * y * σ * (x * y)⁻¹ = x * (y * σ * y⁻¹) * x⁻¹ := by group
          rw [e]; exact h
  exact key _ 0 1 rfl (contains_of_gen (by simp [gen]) (by simp [gen]))

/-- The number of elements of `H` of a given cycle type. -/
noncomputable def count (H : Subgroup (Perm (Fin 5))) (m : Multiset ℕ) : ℕ :=
  Nat.card {h : H // (h : Perm (Fin 5)).cycleType = m}

/-- Conjugate subgroups have the same number of elements of each cycle type. -/
theorem count_eq_of_conj {H K : Subgroup (Perm (Fin 5))} {x : Perm (Fin 5)}
    (h : ∀ σ, σ ∈ K ↔ x * σ * x⁻¹ ∈ H) (m : Multiset ℕ) : count K m = count H m := by
  refine Nat.card_congr
    { toFun := fun σ => ⟨⟨x * σ.1.1 * x⁻¹, (h _).1 σ.1.2⟩, by rw [cycleType_conj]; exact σ.2⟩
      invFun := fun σ => ⟨⟨x⁻¹ * σ.1.1 * x, (h _).2 ?_⟩, ?_⟩
      left_inv := fun σ => ?_
      right_inv := fun σ => ?_ }
  · have : x * (x⁻¹ * σ.1.1 * x) * x⁻¹ = σ.1.1 := by group
    rw [this]; exact σ.1.2
  · have := cycleType_conj (σ := σ.1.1) (τ := x⁻¹)
    rw [inv_inv] at this
    exact this.trans σ.2
  · apply Subtype.ext; apply Subtype.ext
    show x⁻¹ * (x * σ.1.1 * x⁻¹) * x = σ.1.1
    group
  · apply Subtype.ext; apply Subtype.ext
    show x * (x⁻¹ * σ.1.1 * x) * x⁻¹ = σ.1.1
    group

/-- The cycle types of `S₅`: `1⁵, 2·1³, 2²·1, 3·1², 3·2, 4·1, 5`. -/
def types : Fin 7 → Multiset ℕ := ![0, {2}, {2, 2}, {3}, {3, 2}, {4}, {5}]

theorem count_rep (i : Fin 19) (m : Multiset ℕ) : count (rep i) m =
    (Finset.univ.filter fun σ : Perm (Fin 5) => code σ ∈ ce i ∧ σ.cycleType = m).card := by
  rw [← Nat.card_eq_finsetCard, count]
  exact Nat.card_congr
    { toFun := fun σ => ⟨σ.1.1, by simpa using ⟨mem_rep_iff.1 σ.1.2, σ.2⟩⟩
      invFun := fun σ => ⟨⟨σ.1, mem_rep_iff.2 (Finset.mem_filter.1 σ.2).2.1⟩,
        (Finset.mem_filter.1 σ.2).2.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }

/-- How many elements of each cycle type the representatives have. -/
def table : Fin 19 → Fin 7 → ℕ :=
  ![![1, 0, 0, 0, 0, 0, 0], ![1, 0, 1, 0, 0, 0, 0], ![1, 1, 0, 0, 0, 0, 0],
    ![1, 0, 0, 2, 0, 0, 0], ![1, 2, 1, 0, 0, 0, 0], ![1, 0, 3, 0, 0, 0, 0],
    ![1, 0, 1, 0, 0, 2, 0], ![1, 0, 0, 0, 0, 0, 4], ![1, 1, 0, 2, 2, 0, 0],
    ![1, 3, 0, 2, 0, 0, 0], ![1, 0, 3, 2, 0, 0, 0], ![1, 2, 3, 0, 0, 2, 0],
    ![1, 0, 5, 0, 0, 0, 4], ![1, 4, 3, 2, 2, 0, 0], ![1, 0, 3, 8, 0, 0, 0],
    ![1, 0, 5, 0, 0, 10, 4], ![1, 6, 3, 8, 0, 6, 0], ![1, 0, 15, 20, 0, 0, 24],
    ![1, 10, 15, 20, 20, 30, 24]]

/-- The cycle type of each class representative, as a function of the code. -/
theorem table_spec : ∀ (i : Fin 19) (k : Fin 7), (Finset.univ.filter fun σ : Perm (Fin 5) =>
    code σ ∈ ce i ∧ σ.cycleType = types k).card = table i k := by decide +kernel

theorem count_rep_types (i : Fin 19) (k : Fin 7) : count (rep i) (types k) = table i k :=
  (count_rep i _).trans (table_spec i k)

theorem table_injective : Function.Injective table := by decide +kernel

/-- **The classification of the subgroups of `S₅`.** Every subgroup is conjugate to exactly one
of the 19 representatives. -/
theorem existsUnique_conj_rep (H : Subgroup (Perm (Fin 5))) :
    ∃! i : Fin 19, ∃ x : Perm (Fin 5), ∀ σ, σ ∈ rep i ↔ x * σ * x⁻¹ ∈ H := by
  obtain ⟨i, x, h⟩ := exists_conj_rep H
  refine ⟨i, ⟨x, h⟩, ?_⟩
  rintro j ⟨y, hj⟩
  refine table_injective (funext fun k => ?_)
  rw [← count_rep_types, ← count_rep_types, count_eq_of_conj hj, count_eq_of_conj h]

/-- Conjugate subgroups have the same order. -/
theorem card_eq_of_conj {H K : Subgroup (Perm (Fin 5))} {x : Perm (Fin 5)}
    (h : ∀ σ, σ ∈ K ↔ x * σ * x⁻¹ ∈ H) : Nat.card K = Nat.card H := by
  have h' : ∀ σ ∈ H, x⁻¹ * σ * x ∈ K := fun σ hσ => (h _).2 (by
    have : x * (x⁻¹ * σ * x) * x⁻¹ = σ := by group
    rwa [this])
  exact Nat.card_congr
    { toFun := fun σ : K => (⟨x * σ.1 * x⁻¹, (h _).1 σ.2⟩ : H)
      invFun := fun σ => ⟨x⁻¹ * σ.1 * x, h' _ σ.2⟩
      left_inv := fun σ => Subtype.ext (by
        show x⁻¹ * (x * σ.1 * x⁻¹) * x = σ.1
        group)
      right_inv := fun σ => Subtype.ext (by
        show x * (x⁻¹ * σ.1 * x) * x⁻¹ = σ.1
        group) }

end SubgroupsS5
