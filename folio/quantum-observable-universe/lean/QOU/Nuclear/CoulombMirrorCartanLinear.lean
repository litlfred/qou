import Mathlib.LinearAlgebra.Matrix.Symmetric
import Mathlib.Tactic.Ring
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.NormNum

/-!
# Mirror split of a quadratic pair energy is linear in the U(1) shift (issue #10973)

For charges `Q = s • 𝟙 + μ` (a constant shift `s`, which for nucleons is `B/2`, plus a
Cartan weight `μ`) and a symmetric pair kernel `W`, the pair energy `E(Q) = Q ⬝ᵥ W *ᵥ Q`
satisfies

  `E(s • 𝟙 + μ) − E(s • 𝟙 − μ) = 4 s · (𝟙 ⬝ᵥ W *ᵥ μ)`.

Mirror nuclei are `μ ↦ −μ`. So:

* the mirror split is linear in the shift `s` and linear in `μ`; the kernel `W` (spatial,
  Hecke/braid) enters only through `𝟙 ⬝ᵥ W *ᵥ μ` (`mirror_split_eq`);
* with no shift (`s = 0`, a pure `sl₂` Cartan weight) the split is zero
  (`mirror_split_zero_shift`);
* a kernel that annihilates constants (`W *ᵥ 𝟙 = 0`, e.g. a graph Laplacian or its
  pseudo-inverse) gives zero split for every charge vector: `E(𝟙 − q) = E(q)`
  (`pairEnergy_one_sub_of_mulVec_one`). This is the finite graph circuit null of the probe
  `computations/probes/coulomb_error_attack/`.

Pure algebra over a commutative ring; no physical identification and no numerical input.
-/

namespace QOU.Nuclear.CoulombMirror

open Matrix

variable {n R : Type*} [Fintype n] [CommRing R]

/-- The constant charge vector `𝟙`. -/
def ones : n → R := fun _ => 1

/-- Quadratic pair energy `E(Q) = Q ⬝ᵥ W *ᵥ Q`. -/
def pairEnergy (W : Matrix n n R) (Q : n → R) : R := Q ⬝ᵥ (W *ᵥ Q)

/-- For a symmetric kernel the bilinear form is symmetric. -/
theorem dot_mulVec_symm (W : Matrix n n R) (hW : W.IsSymm) (x y : n → R) :
    x ⬝ᵥ (W *ᵥ y) = y ⬝ᵥ (W *ᵥ x) := by
  rw [dotProduct_mulVec, ← mulVec_transpose, hW.eq, dotProduct_comm]

/-- The mirror split is `4 s · (𝟙 ⬝ᵥ W *ᵥ μ)`. -/
theorem mirror_split_eq (W : Matrix n n R) (hW : W.IsSymm) (s : R) (μ : n → R) :
    pairEnergy W (s • ones + μ) - pairEnergy W (s • ones - μ)
      = 4 * s * (ones ⬝ᵥ (W *ᵥ μ)) := by
  have h := dot_mulVec_symm W hW μ (ones : n → R)
  simp only [pairEnergy, mulVec_add, mulVec_sub, mulVec_smul, add_dotProduct, sub_dotProduct,
    dotProduct_add, dotProduct_sub, smul_dotProduct, dotProduct_smul, smul_eq_mul] at h ⊢
  rw [h]
  ring

/-- With no U(1) shift (a pure Cartan weight) the mirror split vanishes. -/
theorem mirror_split_zero_shift (W : Matrix n n R) (μ : n → R) :
    pairEnergy W μ = pairEnergy W (-μ) := by
  simp [pairEnergy, mulVec_neg]

/-- A symmetric kernel that annihilates constants gives the same energy to `q` and to its
charge complement `𝟙 − q`, i.e. zero mirror split on every graph. -/
theorem pairEnergy_one_sub_of_mulVec_one (W : Matrix n n R) (hW : W.IsSymm)
    (h1 : W *ᵥ (ones : n → R) = 0) (q : n → R) :
    pairEnergy W (ones - q) = pairEnergy W q := by
  have hs := dot_mulVec_symm W hW (ones : n → R) q
  have h0 : q ⬝ᵥ (W *ᵥ (ones : n → R)) = 0 := by rw [h1, dotProduct_zero]
  have h00 : (ones : n → R) ⬝ᵥ (W *ᵥ (ones : n → R)) = 0 := by rw [h1, dotProduct_zero]
  simp only [pairEnergy, mulVec_sub, sub_dotProduct, dotProduct_sub] at hs ⊢
  rw [hs, h0, h00]
  ring

/-- Non-degeneracy witness: over `ℚ` with two sites and the kernel `W = !![0,1;1,0]`
(one pair, unit weight) the mirror split of `s = 1/2`, `μ = (1/2, 1/2)` (charges `(1,1)` against
`(0,0)`) is `2`: `Q ⬝ᵥ W *ᵥ Q` counts the pair twice. So `mirror_split_eq` is not vacuous. -/
theorem one_pair_split :
    pairEnergy (!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℚ) ((1/2 : ℚ) • ones + ![1/2, 1/2])
      - pairEnergy (!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℚ) ((1/2 : ℚ) • ones - ![1/2, 1/2])
      = 2 := by
  simp [pairEnergy, ones, dotProduct, mulVec, Fin.sum_univ_two]
  norm_num

end QOU.Nuclear.CoulombMirror
