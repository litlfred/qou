/-
# Which word creates the β⁻ lepton pair: what the γγ grammar admits

Bean `qou-99qc` (task W, owner 2026-11-21: a proposal, for ruling, of the word that creates the
e⁻ν̄ pair). Companion probe `computations/probes/beta_pair_creation_word/` (pre-registered).

## Part A — word-level exclusions (scope (b), invariant: writhe)

`GammaGammaWord` (`QOU.Mass.GammaGammaWordSelection`, the `qou-ales` grammar) has writhe `0`
(`writhe_eq_zero`). So none of the corpus's odd-writhe lepton / weak objects is a γγ word:

* `passage_not_gammaGamma` : the derived charged-current passage `σ₀σ₁σ₂` (#8638), writhe 3;
* `trefoil_not_gammaGamma` : the electron knot `σ₀³` (`def:electron-knot`), writhe 3;
* `weakKnot_not_gammaGamma` : the weak knot `T(3,5) = (σ₁σ₂)⁵` on strands 1–3, writhe 10;
* `singleCrossing_not_gammaGamma` : the single lepton crossing `σ₂` (the bare W vertex of #8638
  Part A), writhe 1.

The word that IS admitted, and that the probe finds cost-minimal among γγ words with a non-zero
charged-current block and reading-3 feasibility: `borromeanLepton := V₁³ = (σ₁σ₂⁻¹)³`, the Borromean
core moved to strands 1–3 (two nucleon strands and the lepton strand). `borromeanLepton_isGammaGamma`.

## Part B — its charged-current block (exact, generic commutative ring)

On the two-`u` sector of `V^{⊗4}` (basis `uudd, udud, uddu, duud, dudu, dduu`, the operators
`S1, S2, S3` of `ChargedCurrentW.lean`, #8638, restated so this part needs Mathlib only), the process
`W = V₁³ · β_Bor` acts by `ρ(W) = (S2·S3⁻¹)³ (S1·S2⁻¹)³` (nucleon braid first). Both factors are pure
braids, so position labels are strand labels. `cc_column_udd` computes `ρ(W)` on the input
`n ⊗ ν = udd ⊗ u` exactly; its `p ⊗ e⁻` components (indices 3, 1, 0 = `duu·d, udu·d, uud·d`) are the
column of the β block:

  `(q²−1)⁴(q⁴−q²+2) q⁻⁴`, `(q²−1)²(q³−q−1)(q³−q+1)(q⁶−2q⁴+3q²−1) q⁻⁹`,
  `(q²−1)²(q⁴−q²+1)(q⁶−2q⁴+3q²−1) q⁻⁸`.

Every entry carries `(q²−1)² = (hq)²`, so the block is `O(h²)` and vanishes at `q = 1`
(`cc_column_at_one`). Non-zero at `q = 2` (`cc_column_ne_zero_at_two`), so the block is not
identically zero.

## What is NOT claimed

* That `V₁³` is THE pair-creation word. The cost-minimality behind it is measured over a stated
  finite family in the probe (γγ words of length ≤ 8 on four strands), and reading 3 is evaluated
  numerically at `q₀`; neither is proved here. With mirror vertices allowed, eight words tie.
* The lepton labels `ν = u, e⁻ = d` on the fourth strand (premise L, #8673) are an assumption.
* No energy, no `Q_β`. Nothing here reads CODATA.

Base ring (§7c): Part A is combinatorics; Part B is generic `[CommRing K]` with `(q : Kˣ)`. No `ℝ`, no `sorry`.

-- Ref: [jimbo1986] https://doi.org/10.1007/BF00400222
-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/
import QOU.MassTheory.GammaGammaWordSelection
import Mathlib.Tactic

namespace QOU.QBeta.PairCreationWordGammaGamma

open QOU.Mass.GammaGammaWordSelection

/-! ## Part A — words -/

/-- `σᵢ` and `σᵢ⁻¹` as crossings. -/
def pos (i : ℕ) : Crossing := ⟨i, true⟩
def neg (i : ℕ) : Crossing := ⟨i, false⟩

/-- The derived charged-current passage `σ₀σ₁σ₂` (#8638, leftward positive). -/
def passage : Word := [pos 0, pos 1, pos 2]
/-- The electron trefoil `σ₀³`. -/
def trefoil : Word := [pos 0, pos 0, pos 0]
/-- The weak knot `T(3,5) = (σ₁σ₂)⁵`, on strands 1–3. -/
def weakKnot : Word := List.flatten (List.replicate 5 [pos 1, pos 2])
/-- The single lepton crossing `σ₂`. -/
def singleCrossing : Word := [pos 2]
/-- `V₁³ = (σ₁σ₂⁻¹)³`: the Borromean core on strands 1–3. -/
def borromeanLepton : Word := vertex 1 ++ vertex 1 ++ vertex 1

theorem not_gammaGamma_of_writhe_ne {w : Word} (h : writhe w ≠ 0) : ¬ GammaGammaWord w :=
  fun hg => h (writhe_eq_zero hg)

theorem passage_not_gammaGamma : ¬ GammaGammaWord passage :=
  not_gammaGamma_of_writhe_ne (by decide)

theorem trefoil_not_gammaGamma : ¬ GammaGammaWord trefoil :=
  not_gammaGamma_of_writhe_ne (by decide)

theorem weakKnot_not_gammaGamma : ¬ GammaGammaWord weakKnot :=
  not_gammaGamma_of_writhe_ne (by decide)

theorem singleCrossing_not_gammaGamma : ¬ GammaGammaWord singleCrossing :=
  not_gammaGamma_of_writhe_ne (by decide)

theorem borromeanLepton_isGammaGamma : GammaGammaWord borromeanLepton := by
  unfold borromeanLepton
  rw [List.append_assoc]
  exact .cons 1 (.cons 1 (by simpa using GammaGammaWord.cons 1 GammaGammaWord.nil))

/-- The writhe of the passage is `3`, of `T(3,5)` is `10`. -/
theorem writhe_passage : writhe passage = 3 := by decide
theorem writhe_weakKnot : writhe weakKnot = 10 := by decide

/-! ## Part B — the charged-current block of `V₁³ · β_Bor` -/

section Sector

variable {K : Type*} [CommRing K]

/-- Composition `(A * B)_{i,j} = ∑ k, A i k * B k j` of `6 × 6` kernels. -/
def opMul (A B : Fin 6 → Fin 6 → K) : Fin 6 → Fin 6 → K :=
  fun i j => ∑ k, A i k * B k j

/-- Action `(A v)_i = ∑ j, A i j * v j` of a `6 × 6` kernel on a 6-vector. -/
def opVec (A : Fin 6 → Fin 6 → K) (v : Fin 6 → K) : Fin 6 → K :=
  fun i => ∑ j, A i j * v j

/-- Identity `6 × 6` kernel. -/
def opOne : Fin 6 → Fin 6 → K
  | 0, 0 => 1
  | 1, 1 => 1
  | 2, 2 => 1
  | 3, 3 => 1
  | 4, 4 => 1
  | 5, 5 => 1
  | _, _ => 0

/-- Difference of two `6 × 6` kernels. -/
def opSub (A B : Fin 6 → Fin 6 → K) : Fin 6 → Fin 6 → K :=
  fun i j => A i j - B i j

/-- Scalar multiple of a `6 × 6` kernel. -/
def opSmul (c : K) (A : Fin 6 → Fin 6 → K) : Fin 6 → Fin 6 → K :=
  fun i j => c * A i j

/-- Explicit 6-vector constructor without `Matrix` notation. -/
def mkVec6 (a0 a1 a2 a3 a4 a5 : K) : Fin 6 → K
  | 0 => a0
  | 1 => a1
  | 2 => a2
  | 3 => a3
  | 4 => a4
  | 5 => a5

theorem opMul_assoc (A B C : Fin 6 → Fin 6 → K) :
    opMul (opMul A B) C = opMul A (opMul B C) := by
  funext i j
  simp only [opMul, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => ?_
  ring

theorem opVec_opMul (A B : Fin 6 → Fin 6 → K) (v : Fin 6 → K) :
    opVec (opMul A B) v = opVec A (opVec B v) := by
  funext i
  simp only [opVec, opMul, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => ?_
  ring

/-- `σ₁` (1-based; `σ₀` 0-based) on the two-`u` sector. -/
def S1 (q : Kˣ) : Fin 6 → Fin 6 → K
  | 0, 0 => (q : K)
  | 1, 3 => 1
  | 2, 4 => 1
  | 3, 1 => 1
  | 3, 3 => (q : K) - ((q⁻¹ : Kˣ) : K)
  | 4, 2 => 1
  | 4, 4 => (q : K) - ((q⁻¹ : Kˣ) : K)
  | 5, 5 => (q : K)
  | _, _ => 0

/-- `σ₂` on the sector. -/
def S2 (q : Kˣ) : Fin 6 → Fin 6 → K
  | 0, 1 => 1
  | 1, 0 => 1
  | 1, 1 => (q : K) - ((q⁻¹ : Kˣ) : K)
  | 2, 2 => (q : K)
  | 3, 3 => (q : K)
  | 4, 5 => 1
  | 5, 4 => 1
  | 5, 5 => (q : K) - ((q⁻¹ : Kˣ) : K)
  | _, _ => 0

/-- `σ₃` on the sector. -/
def S3 (q : Kˣ) : Fin 6 → Fin 6 → K
  | 0, 0 => (q : K)
  | 1, 2 => 1
  | 2, 1 => 1
  | 2, 2 => (q : K) - ((q⁻¹ : Kˣ) : K)
  | 3, 4 => 1
  | 4, 3 => 1
  | 4, 4 => (q : K) - ((q⁻¹ : Kˣ) : K)
  | 5, 5 => (q : K)
  | _, _ => 0

/-- `σ₂⁻¹ = σ₂ − h`. -/
def S2i (q : Kˣ) : Fin 6 → Fin 6 → K :=
  opSub (S2 q) (opSmul ((q : K) - ((q⁻¹ : Kˣ) : K)) opOne)

/-- `σ₃⁻¹ = σ₃ − h`. -/
def S3i (q : Kˣ) : Fin 6 → Fin 6 → K :=
  opSub (S3 q) (opSmul ((q : K) - ((q⁻¹ : Kˣ) : K)) opOne)

/-- `ρ(V₁³ · β_Bor) = (S2·S3⁻¹)³ (S1·S2⁻¹)³`. -/
def rhoW (q : Kˣ) : Fin 6 → Fin 6 → K :=
  opMul
    (opMul (opMul (opMul (S2 q) (S3i q)) (opMul (S2 q) (S3i q))) (opMul (S2 q) (S3i q)))
    (opMul (opMul (opMul (S1 q) (S2i q)) (opMul (S1 q) (S2i q))) (opMul (S1 q) (S2i q)))

private lemma eq_of_q10_mul (q : Kˣ) {x y : K}
    (h : (q : K) ^ 10 * x = (q : K) * ((q : K) ^ 9 * y)) : x = y := by
  have h10 : (q : K) * ((q : K) ^ 9 * y) = (q : K) ^ 10 * y := by ring
  rw [h10] at h
  have hinv : ((q⁻¹ : Kˣ) : K) ^ 10 * (q : K) ^ 10 = 1 := by
    rw [← mul_pow, q.inv_mul, one_pow]
  calc x = 1 * x := (one_mul x).symm
    _ = (((q⁻¹ : Kˣ) : K) ^ 10 * (q : K) ^ 10) * x := by rw [hinv]
    _ = ((q⁻¹ : Kˣ) : K) ^ 10 * ((q : K) ^ 10 * x) := by ring
    _ = ((q⁻¹ : Kˣ) : K) ^ 10 * ((q : K) ^ 10 * y) := by rw [h]
    _ = (((q⁻¹ : Kˣ) : K) ^ 10 * (q : K) ^ 10) * y := by ring
    _ = 1 * y := by rw [hinv]
    _ = y := one_mul y

private lemma q10_opVec (q : Kˣ) (M : Fin 6 → Fin 6 → K) (u : Fin 6 → K) (i : Fin 6) :
    (q : K) ^ 10 * opVec M u i =
      ((q : K) * M i 0) * ((q : K) ^ 9 * u 0) +
      ((q : K) * M i 1) * ((q : K) ^ 9 * u 1) +
      ((q : K) * M i 2) * ((q : K) ^ 9 * u 2) +
      ((q : K) * M i 3) * ((q : K) ^ 9 * u 3) +
      ((q : K) * M i 4) * ((q : K) ^ 9 * u 4) +
      ((q : K) * M i 5) * ((q : K) ^ 9 * u 5) := by
  dsimp only [opVec]
  rw [Fin.sum_univ_six]
  ring

private lemma q_mul_h (q : Kˣ) :
    (q : K) * ((q : K) - ((q⁻¹ : Kˣ) : K)) = (q : K) ^ 2 - 1 := by
  calc (q : K) * ((q : K) - ((q⁻¹ : Kˣ) : K))
      = (q : K) ^ 2 - (q : K) * ((q⁻¹ : Kˣ) : K) := by ring
    _ = (q : K) ^ 2 - 1 := by rw [q.mul_inv]

private lemma q9_inv1 (q : Kˣ) :
    (q : K) ^ 9 * ((q⁻¹ : Kˣ) : K) = (q : K) ^ 8 := by
  calc (q : K) ^ 9 * ((q⁻¹ : Kˣ) : K)
      = (q : K) ^ 8 * ((q : K) * ((q⁻¹ : Kˣ) : K)) := by ring
    _ = (q : K) ^ 8 := by rw [q.mul_inv, mul_one]

private lemma q9_inv_pow (q : Kˣ) (x : K) (k : ℕ) :
    (q : K) ^ 9 * (x * ((q⁻¹ : Kˣ) : K) ^ k) =
      if k ≤ 9 then x * (q : K) ^ (9 - k) else x * ((q⁻¹ : Kˣ) : K) ^ (k - 9) := by
  split_ifs with h
  · have hm : 9 = (9 - k) + k := (Nat.sub_add_cancel h).symm
    calc (q : K) ^ 9 * (x * ((q⁻¹ : Kˣ) : K) ^ k)
        = x * ((q : K) ^ 9 * ((q⁻¹ : Kˣ) : K) ^ k) := by ring
      _ = x * ((q : K) ^ ((9 - k) + k) * ((q⁻¹ : Kˣ) : K) ^ k) := by
          conv_lhs => enter [2, 1, 2]; rw [hm]
      _ = x * ((q : K) ^ (9 - k) * ((q : K) ^ k * ((q⁻¹ : Kˣ) : K) ^ k)) := by
          rw [pow_add, mul_assoc]
      _ = x * (q : K) ^ (9 - k) := by rw [← mul_pow, q.mul_inv, one_pow, mul_one]
  · have hk : k = 9 + (k - 9) := (Nat.add_sub_of_le (Nat.le_of_not_le h)).symm
    calc (q : K) ^ 9 * (x * ((q⁻¹ : Kˣ) : K) ^ k)
        = x * ((q : K) ^ 9 * ((q⁻¹ : Kˣ) : K) ^ k) := by ring
      _ = x * ((q : K) ^ 9 * ((q⁻¹ : Kˣ) : K) ^ (9 + (k - 9))) := by
          conv_lhs => enter [2, 2, 2]; rw [hk]
      _ = x * (((q : K) ^ 9 * ((q⁻¹ : Kˣ) : K) ^ 9) * ((q⁻¹ : Kˣ) : K) ^ (k - 9)) := by
          rw [pow_add]; ring
      _ = x * ((q⁻¹ : Kˣ) : K) ^ (k - 9) := by rw [← mul_pow, q.mul_inv, one_pow, one_mul]

/-- State after 0 letters. -/
def w0 (_q : Kˣ) : Fin 6 → K := mkVec6 0 0 1 0 0 0

/-- State after 1 letters. -/
def w1 (q : Kˣ) : Fin 6 → K := mkVec6 0 0 ((q⁻¹ : Kˣ) : K) 0 0 0

/-- State after 2 letters. -/
def w2 (q : Kˣ) : Fin 6 → K := mkVec6 0 0 0 0 ((q⁻¹ : Kˣ) : K) 0

/-- State after 3 letters. -/
def w3 (q : Kˣ) : Fin 6 → K :=
  mkVec6 0 0 0 0 (-((q : K) - 1) * ((q : K) + 1) * ((q⁻¹ : Kˣ) : K) ^ 2) ((q⁻¹ : Kˣ) : K)

/-- State after 4 letters. -/
def w4 (q : Kˣ) : Fin 6 → K :=
  mkVec6 0 0
    (-((q : K) - 1) * ((q : K) + 1) * ((q⁻¹ : Kˣ) : K) ^ 2)
    0
    (-((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 * ((q⁻¹ : Kˣ) : K) ^ 3)
    1

/-- State after 5 letters. -/
def w5 (q : Kˣ) : Fin 6 → K :=
  mkVec6 0 0
    (-((q : K) - 1) * ((q : K) + 1) * ((q⁻¹ : Kˣ) : K) ^ 3)
    0
    (((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 4)
    (-((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 * ((q⁻¹ : Kˣ) : K) ^ 3)

/-- State after 6 letters. -/
def w6 (q : Kˣ) : Fin 6 → K :=
  mkVec6 0 0
    (((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 4)
    0
    (((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 * ((q : K) ^ 4 - (q : K) ^ 2 + 1) *
      ((q⁻¹ : Kˣ) : K) ^ 5)
    (-((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 * ((q⁻¹ : Kˣ) : K) ^ 2)

/-- State after 7 letters. -/
def w7 (q : Kˣ) : Fin 6 → K :=
  mkVec6 0
    (((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 4)
    0
    (((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 * ((q : K) ^ 4 - (q : K) ^ 2 + 1) *
      ((q⁻¹ : Kˣ) : K) ^ 5)
    0
    (-((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 * ((q⁻¹ : Kˣ) : K) ^ 3)

/-- State after 8 letters. -/
def w8 (q : Kˣ) : Fin 6 → K :=
  mkVec6
    (((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 4)
    (((q : K) - 1) * ((q : K) + 1) * ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) *
      ((q⁻¹ : Kˣ) : K) ^ 5)
    0
    (((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 * ((q : K) ^ 4 - (q : K) ^ 2 + 1) *
      ((q⁻¹ : Kˣ) : K) ^ 4)
    (-((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 * ((q⁻¹ : Kˣ) : K) ^ 3)
    (-((q : K) - 1) ^ 3 * ((q : K) + 1) ^ 3 * ((q⁻¹ : Kˣ) : K) ^ 4)

/-- State after 9 letters. -/
def w9 (q : Kˣ) : Fin 6 → K :=
  mkVec6
    (((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 5)
    (-((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 *
      ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 6)
    (((q : K) - 1) * ((q : K) + 1) * ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) *
      ((q⁻¹ : Kˣ) : K) ^ 5)
    (-((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 *
      ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 5)
    (((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 * ((q : K) ^ 4 - (q : K) ^ 2 + 1) *
      ((q⁻¹ : Kˣ) : K) ^ 4)
    (-((q : K) - 1) ^ 3 * ((q : K) + 1) ^ 3 * ((q⁻¹ : Kˣ) : K) ^ 5)

/-- State after 10 letters. -/
def w10 (q : Kˣ) : Fin 6 → K :=
  mkVec6
    (-((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 *
      ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 6)
    (-((q : K) ^ 6 - 3 * (q : K) ^ 4 + 2 * (q : K) ^ 2 - 1) *
      ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 7)
    (((q : K) - 1) * ((q : K) + 1) * ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) *
      ((q⁻¹ : Kˣ) : K) ^ 4)
    (-((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 *
      ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 4)
    (-((q : K) - 1) ^ 3 * ((q : K) + 1) ^ 3 * ((q⁻¹ : Kˣ) : K) ^ 5)
    (((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 *
      ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 6)

/-- State after 11 letters. -/
def w11 (q : Kˣ) : Fin 6 → K :=
  mkVec6
    (-((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 *
      ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 7)
    (((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 * ((q : K) ^ 4 - (q : K) ^ 2 + 1) *
      ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 8)
    (-((q : K) ^ 6 - 3 * (q : K) ^ 4 + 2 * (q : K) ^ 2 - 1) *
      ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 7)
    (((q : K) - 1) ^ 4 * ((q : K) + 1) ^ 4 * ((q : K) ^ 4 - (q : K) ^ 2 + 2) *
      ((q⁻¹ : Kˣ) : K) ^ 5)
    (-((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 *
      ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 4)
    (((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 *
      ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 7)

/-- State after 12 letters. -/
def w12 (q : Kˣ) : Fin 6 → K :=
  mkVec6
    (((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 * ((q : K) ^ 4 - (q : K) ^ 2 + 1) *
      ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 8)
    (((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 * ((q : K) ^ 3 - (q : K) - 1) *
      ((q : K) ^ 3 - (q : K) + 1) * ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) *
      ((q⁻¹ : Kˣ) : K) ^ 9)
    (-((q : K) ^ 6 - 3 * (q : K) ^ 4 + 2 * (q : K) ^ 2 - 1) *
      ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 6)
    (((q : K) - 1) ^ 4 * ((q : K) + 1) ^ 4 * ((q : K) ^ 4 - (q : K) ^ 2 + 2) *
      ((q⁻¹ : Kˣ) : K) ^ 4)
    (((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 *
      ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 7)
    (-((q : K) - 1) ^ 2 * ((q : K) + 1) ^ 2 * ((q : K) ^ 4 - (q : K) ^ 2 + 1) *
      ((q : K) ^ 6 - 2 * (q : K) ^ 4 + 3 * (q : K) ^ 2 - 1) * ((q⁻¹ : Kˣ) : K) ^ 8)

private lemma step_entry (q : Kˣ) (M : Fin 6 → Fin 6 → K) (u v : Fin 6 → K)
    (h : ∀ i : Fin 6,
      ((q : K) * M i 0) * ((q : K) ^ 9 * u 0) +
      ((q : K) * M i 1) * ((q : K) ^ 9 * u 1) +
      ((q : K) * M i 2) * ((q : K) ^ 9 * u 2) +
      ((q : K) * M i 3) * ((q : K) ^ 9 * u 3) +
      ((q : K) * M i 4) * ((q : K) ^ 9 * u 4) +
      ((q : K) * M i 5) * ((q : K) ^ 9 * u 5) =
        (q : K) * ((q : K) ^ 9 * v i)) :
    opVec M u = v := by
  funext i
  apply eq_of_q10_mul q
  rw [q10_opVec]
  exact h i

local macro "vec6_entry" : tactic =>
  `(tactic| focus
      dsimp only [w0, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12,
        mkVec6, S2i, S3i, S1, S2, S3, opSub, opSmul, opOne]
      simp only [mul_zero, zero_mul, mul_one, one_mul, add_zero, zero_add,
        sub_self, zero_sub, sub_zero, mul_neg, q_mul_h, q9_inv1, q9_inv_pow]
      try norm_num
      try ring)

local macro "vec6" q:ident : tactic =>
  `(tactic| focus
      apply step_entry $q:ident
      intro i
      match i with
      | 0 => vec6_entry
      | 1 => vec6_entry
      | 2 => vec6_entry
      | 3 => vec6_entry
      | 4 => vec6_entry
      | 5 => vec6_entry)

theorem step1 (q : Kˣ) : opVec (S2i q) (w0 q) = w1 q := by vec6 q

theorem step2 (q : Kˣ) : opVec (S1 q) (w1 q) = w2 q := by vec6 q

theorem step3 (q : Kˣ) : opVec (S2i q) (w2 q) = w3 q := by vec6 q

theorem step4 (q : Kˣ) : opVec (S1 q) (w3 q) = w4 q := by vec6 q

theorem step5 (q : Kˣ) : opVec (S2i q) (w4 q) = w5 q := by vec6 q

theorem step6 (q : Kˣ) : opVec (S1 q) (w5 q) = w6 q := by vec6 q

theorem step7 (q : Kˣ) : opVec (S3i q) (w6 q) = w7 q := by vec6 q

theorem step8 (q : Kˣ) : opVec (S2 q) (w7 q) = w8 q := by vec6 q

theorem step9 (q : Kˣ) : opVec (S3i q) (w8 q) = w9 q := by vec6 q

theorem step10 (q : Kˣ) : opVec (S2 q) (w9 q) = w10 q := by vec6 q

theorem step11 (q : Kˣ) : opVec (S3i q) (w10 q) = w11 q := by vec6 q

theorem step12 (q : Kˣ) : opVec (S2 q) (w11 q) = w12 q := by vec6 q

/-- **`ρ(V₁³·β_Bor)` on the input `n ⊗ ν = udd ⊗ u`.** -/
theorem cc_column_udd (q : Kˣ) : opVec (rhoW q) (w0 q) = w12 q := by
  dsimp only [rhoW]
  simp only [opVec_opMul]
  rw [step1, step2, step3, step4, step5, step6, step7, step8, step9, step10, step11, step12]

/-- **The β-block column vanishes at `q = 1`** (each entry carries `(q² − 1)²`). -/
theorem cc_column_at_one :
    w12 (1 : Kˣ) 3 = 0 ∧ w12 (1 : Kˣ) 1 = 0 ∧ w12 (1 : Kˣ) 0 = 0 := by
  simp [w12, mkVec6]

end Sector

/-- **The block is not identically zero:** the `duu·d` entry at `q = 2` is `81·14/16`. -/
theorem cc_column_ne_zero_at_two : w12 (Units.mk0 (2 : ℚ) (by norm_num)) 3 ≠ 0 := by
  simp [w12, mkVec6, Units.val_inv_eq_inv_val]
  norm_num

end QOU.QBeta.PairCreationWordGammaGamma
