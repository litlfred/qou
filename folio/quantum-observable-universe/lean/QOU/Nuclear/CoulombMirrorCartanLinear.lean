import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic

/-!
# Mirror split of a quadratic pair energy is linear in the U(1) shift (issue #10973)

For charges `Q = s • 𝟙 + μ` (a constant shift `s`, which for nucleons is `B/2`, plus a
Cartan weight `μ`) and a self-adjoint pair operator `W`, the pair energy
`E(Q) = ⟨Q, W Q⟩` satisfies

  `E(s • 𝟙 + μ) − E(s • 𝟙 − μ) = 4 s · ⟨𝟙, W μ⟩`.

Mirror nuclei are `μ ↦ −μ`. So:

* the mirror split is linear in the shift `s` and linear in `μ`; the operator `W` (spatial,
  Hecke/braid) enters only through `⟨𝟙, W μ⟩` (`mirror_split_eq`);
* with no shift (`s = 0`, a pure `sl₂` Cartan weight) the split is zero
  (`mirror_split_zero_shift`);
* an operator that annihilates constants (`W 𝟙 = 0`, e.g. a graph Laplacian or its
  pseudo-inverse) gives zero split for every charge vector: `E(𝟙 − q) = E(q)`
  (`pairEnergy_one_sub_of_mulVec_one`). This is the finite graph circuit null of the probe
  `computations/probes/coulomb_error_attack/`.

Pure algebra over a commutative ring; no physical identification and no numerical input.
-/

namespace QOU.Nuclear.CoulombMirror

variable {n R : Type*} [Fintype n] [CommRing R]

/-- The constant charge vector `𝟙`. -/
def ones : n → R := fun _ => 1

/-- Standard coordinate bilinear pairing `⟨x, y⟩ = ∑ i, x i * y i`. -/
def pairDot (x y : n → R) : R := ∑ i : n, x i * y i

/-- Self-adjointness of a linear endomorphism `W` with respect to `pairDot`. -/
def IsSelfAdjointDot (W : Module.End R (n → R)) : Prop :=
  ∀ x y : n → R, pairDot x (W y) = pairDot y (W x)

/-- Quadratic pair energy `E(Q) = ⟨Q, W Q⟩`. -/
def pairEnergy (W : Module.End R (n → R)) (Q : n → R) : R := pairDot Q (W Q)

/-- For a self-adjoint operator the bilinear form is symmetric. -/
theorem dot_mulVec_symm (W : Module.End R (n → R)) (hW : IsSelfAdjointDot W) (x y : n → R) :
    pairDot x (W y) = pairDot y (W x) :=
  hW x y

/-- The mirror split is `4 s · ⟨𝟙, W μ⟩`. -/
theorem mirror_split_eq (W : Module.End R (n → R)) (hW : IsSelfAdjointDot W) (s : R) (μ : n → R) :
    pairEnergy W (s • ones + μ) - pairEnergy W (s • ones - μ)
      = 4 * s * pairDot ones (W μ) := by
  have hsym := dot_mulVec_symm W hW μ (ones : n → R)
  have hsplit :
      pairEnergy W (s • ones + μ) - pairEnergy W (s • ones - μ) =
        2 * s * pairDot ones (W μ) + 2 * s * pairDot μ (W ones) := by
    simp only [pairEnergy, pairDot, map_add, map_sub, map_smul, Pi.add_apply, Pi.sub_apply,
      Pi.smul_apply, smul_eq_mul, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib,
      Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    ring
  rw [hsplit, hsym]
  ring

/-- With no U(1) shift (a pure Cartan weight) the mirror split vanishes. -/
theorem mirror_split_zero_shift (W : Module.End R (n → R)) (μ : n → R) :
    pairEnergy W μ = pairEnergy W (-μ) := by
  simp [pairEnergy, pairDot, map_neg]

/-- A self-adjoint operator that annihilates constants gives the same energy to `q` and to its
charge complement `𝟙 − q`, i.e. zero mirror split on every graph. -/
theorem pairEnergy_one_sub_of_mulVec_one (W : Module.End R (n → R)) (hW : IsSelfAdjointDot W)
    (h1 : W (ones : n → R) = 0) (q : n → R) :
    pairEnergy W (ones - q) = pairEnergy W q := by
  have hs := dot_mulVec_symm W hW (ones : n → R) q
  have h0 : pairDot q (W (ones : n → R)) = 0 := by simp [pairDot, h1]
  have h00 : pairDot (ones : n → R) (W (ones : n → R)) = 0 := by simp [pairDot, h1]
  have hsub :
      pairEnergy W (ones - q) =
        pairDot (ones : n → R) (W (ones : n → R)) -
          pairDot (ones : n → R) (W q) -
          pairDot q (W (ones : n → R)) +
          pairEnergy W q := by
    simp only [pairEnergy, pairDot, map_sub, Pi.sub_apply, ← Finset.sum_sub_distrib,
      ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    ring
  rw [hsub, hs, h0, h00]
  ring

/-- Swap endomorphism on two sites over `ℚ` (one pair, unit weight). -/
def swapEnd2 : Module.End ℚ (Fin 2 → ℚ) where
  toFun v
    | 0 => v 1
    | 1 => v 0
  map_add' u v := by ext i; fin_cases i <;> rfl
  map_smul' c v := by ext i; fin_cases i <;> rfl

/-- Constant half-weight vector `(1/2, 1/2)` on two sites over `ℚ`. -/
def halfVec2 : Fin 2 → ℚ
  | 0 => 1 / 2
  | 1 => 1 / 2

/-- Non-degeneracy witness: over `ℚ` with two sites and the swap operator `swapEnd2`
(one pair, unit weight) the mirror split of `s = 1/2`, `μ = (1/2, 1/2)` (charges `(1,1)` against
`(0,0)`) is `2`: `⟨Q, W Q⟩` counts the pair twice. So `mirror_split_eq` is not vacuous. -/
theorem one_pair_split :
    pairEnergy swapEnd2 ((1 / 2 : ℚ) • ones + halfVec2)
      - pairEnergy swapEnd2 ((1 / 2 : ℚ) • ones - halfVec2)
      = 2 := by
  simp [pairEnergy, pairDot, ones, swapEnd2, halfVec2, Fin.sum_univ_two]
  norm_num

end QOU.Nuclear.CoulombMirror
