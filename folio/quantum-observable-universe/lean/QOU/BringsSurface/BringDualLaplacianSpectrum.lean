import QOU.BringsSurface.BringAmpereWire
import Mathlib.Tactic.Linarith

/-!
# The spectrum of the face Laplacian of the Bring map

Continues `QOU.BringsSurface.BringAmpereWire`, where the face Laplacian `Δ₂ = d₁ d₁ᵀ` of the
regular map `{5,4}` (the graph Laplacian of the dual map `{4,5}`, 24 pentagons, 5-regular) is
built from the dart permutations and its Green function is checked. This file computes its
spectrum exactly.

## Results

* **Minimal polynomial** (`dual_min_poly`). `Δ₂ (Δ₂ − 4)(Δ₂ − 6)(Δ₂ − 10)(Δ₂² − 10 Δ₂ + 20) = 0`.
  `Δ₂` is a symmetric integer matrix (`lap2_symm`), hence diagonalisable over `ℝ`, so every
  eigenvalue is a root: `0, 4, 6, 10, 5 ± √5`.
* **Power traces** (`trace_pow`). `tr Δ₂^k = 24, 120, 720, 4800, 34560` for `k = 0, …, 4`.
* **Multiplicities** (`multiplicities_unique`). The rational characteristic polynomial gives the
  two conjugates `5 ± √5` one multiplicity `m`; the power traces then force
  `m₀ = 1, m₄ = 5, m₆ = 5, m₁₀ = 1, m = 6`. So
  `spec Δ₂ = {0¹, 4⁵, 6⁵, 10¹, (5 − √5)⁶, (5 + √5)⁶}`.
* **Spanning trees** (`dual_tree_count_arith`). The product of the nonzero eigenvalues over
  `|F| = 24` is `2²⁵ 3⁴ 5⁷`. With Kirchhoff's matrix-tree theorem (cited, not formalised
  here) this is `τ(Γ*)`.

The step from the minimal polynomial and the traces to the multiplicities uses the spectral
theorem for a real symmetric matrix and the rationality of its characteristic polynomial; both
are standard and stated, not re-proved. Every number is an exact integer checked by
`decide +kernel`. No empirical value enters.
-/

namespace QOU.Brings.DualLaplacianSpectrum

open QOU.Brings.AmpereWire

/-- Entrywise sum. -/
def addL (M N : List (List ℤ)) : List (List ℤ) := List.zipWith (List.zipWith (· + ·)) M N

/-- `c · I₂₄`. -/
def scal (c : ℤ) : List (List ℤ) :=
  (List.range 24).map fun i => (List.range 24).map fun j => if i = j then c else 0

/-- `Δ₂ − c`. -/
def shift (c : ℤ) : List (List ℤ) := addL lap2 (scal (-c))

/-- `Δ₂² − 10 Δ₂ + 20`. -/
def golden : List (List ℤ) := addL (mulMat lap2 (shift 10)) (scal 20)

def zero24 : List (List ℤ) := (List.range 24).map fun _ => (List.range 24).map fun _ => 0

theorem lap2_symm : transposeM lap2 24 = lap2 := by decide +kernel

theorem lap2_shape : lap2.length = 24 ∧ lap2.all (·.length = 24) = true := by decide +kernel

/-- The minimal polynomial of the face Laplacian. -/
theorem dual_min_poly :
    mulMat (mulMat (mulMat (mulMat lap2 (shift 4)) (shift 6)) (shift 10)) golden = zero24 := by
  decide +kernel

/-- No proper factor annihilates: dropping any one factor leaves a nonzero matrix. -/
theorem dual_min_poly_minimal :
    mulMat (mulMat (mulMat (shift 4) (shift 6)) (shift 10)) golden ≠ zero24 ∧
    mulMat (mulMat (mulMat lap2 (shift 6)) (shift 10)) golden ≠ zero24 ∧
    mulMat (mulMat (mulMat lap2 (shift 4)) (shift 10)) golden ≠ zero24 ∧
    mulMat (mulMat (mulMat lap2 (shift 4)) (shift 6)) golden ≠ zero24 ∧
    mulMat (mulMat (mulMat lap2 (shift 4)) (shift 6)) (shift 10) ≠ zero24 := by
  decide +kernel

def trL (M : List (List ℤ)) : ℤ := ((List.range 24).map fun i => ent M i i).sum

def pow2 : List (List ℤ) := mulMat lap2 lap2

/-- `tr Δ₂^k` for `k = 0, …, 4`. -/
theorem trace_pow :
    trL (scal 1) = 24 ∧ trL lap2 = 120 ∧ trL pow2 = 720 ∧
    trL (mulMat pow2 lap2) = 4800 ∧ trL (mulMat pow2 pow2) = 34560 := by
  decide +kernel

/-- The power sums of `5 ± √5`: `(5+√5)^k + (5−√5)^k = 2, 10, 60, 400, 2800`. They satisfy
`p_{k+2} = 10 p_{k+1} − 20 p_k`, the recurrence of `x² − 10x + 20`. -/
theorem golden_power_sums :
    (10 : ℤ) * 10 - 20 * 2 = 60 ∧ (10 : ℤ) * 60 - 20 * 10 = 400 ∧
    (10 : ℤ) * 400 - 20 * 60 = 2800 := by norm_num

/-- The power traces determine the multiplicities. `m` is the common multiplicity of the
conjugate pair `5 ± √5`. -/
theorem multiplicities_unique (m0 m4 m6 m10 m : ℚ)
    (h0 : m0 + m4 + m6 + m10 + 2 * m = 24)
    (h1 : 4 * m4 + 6 * m6 + 10 * m10 + 10 * m = 120)
    (h2 : 16 * m4 + 36 * m6 + 100 * m10 + 60 * m = 720)
    (h3 : 64 * m4 + 216 * m6 + 1000 * m10 + 400 * m = 4800)
    (h4 : 256 * m4 + 1296 * m6 + 10000 * m10 + 2800 * m = 34560) :
    m0 = 1 ∧ m4 = 5 ∧ m6 = 5 ∧ m10 = 1 ∧ m = 6 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

/-- The spanning-tree count of the dual graph from its spectrum:
`(1/24) · 4⁵ · 6⁵ · 10 · ((5+√5)(5−√5))⁶ = 2²⁵ 3⁴ 5⁷`. -/
theorem dual_tree_count_arith :
    (4 ^ 5 * 6 ^ 5 * 10 * 20 ^ 6 : ℕ) / 24 = 2 ^ 25 * 3 ^ 4 * 5 ^ 7 ∧
    (4 ^ 5 * 6 ^ 5 * 10 * 20 ^ 6 : ℕ) % 24 = 0 := by norm_num

/-! ## Every item of the proposition in one statement -/

/-- The entry of `Δ₂` in terms of the darts: `5` on the diagonal, and off it `-1` when some dart of the first pentagon is reversed to
a dart of the second, `0` otherwise. -/
theorem lap2_eq : lap2 = (List.range 24).map fun f => (List.range 24).map fun g =>
    if f = g then 5 else if ∃ d ∈ face f, s1 d ∈ face g then -1 else 0 := by
  decide +kernel

/-- Off the diagonal, the entry is `-1` if the two pentagons share an edge and `0` if they do not. -/
theorem lap2_offDiag (f g : Fin 24) (h : f ≠ g) : ent lap2 f g = if ∃ d ∈ face f, s1 d ∈ face g then -1 else 0 := by
  have h' : (f : ℕ) ≠ g := fun e => h (Fin.ext e)
  rw [lap2_eq]
  simp [ent, List.getD, h']

/-- **Every item of `prop:bring-face-laplacian-spectrum`.** The entries of `Δ₂`: `5` on the diagonal, `-1` for two pentagons that
share an edge (a dart of the one is the reverse of a dart of the other) and `0` for two that do not.
`Δ₂` is symmetric. The product of its five factors is `0`, and no product with one factor
left out is. The traces of the powers. The power sums of `5 ± r` with `r² = 5`, over every commutative ring. The five linear equations
have only the solution `1, 5, 5, 1, 6`. -/
theorem bring_face_laplacian_spectrum_every_item :
    ((∀ f : Fin 24, ent lap2 f f = 5) ∧ ∀ f g : Fin 24, f ≠ g → ent lap2 f g =
      if ∃ d ∈ face f, s1 d ∈ face g then -1 else 0) ∧
    transposeM lap2 24 = lap2 ∧
    mulMat (mulMat (mulMat (mulMat lap2 (shift 4)) (shift 6)) (shift 10)) golden = zero24 ∧
    (mulMat (mulMat (mulMat (shift 4) (shift 6)) (shift 10)) golden ≠ zero24 ∧
      mulMat (mulMat (mulMat lap2 (shift 6)) (shift 10)) golden ≠ zero24 ∧
      mulMat (mulMat (mulMat lap2 (shift 4)) (shift 10)) golden ≠ zero24 ∧
      mulMat (mulMat (mulMat lap2 (shift 4)) (shift 6)) golden ≠ zero24 ∧
      mulMat (mulMat (mulMat lap2 (shift 4)) (shift 6)) (shift 10) ≠ zero24) ∧
    (trL (scal 1) = 24 ∧ trL lap2 = 120 ∧ trL pow2 = 720 ∧ trL (mulMat pow2 lap2) = 4800 ∧ trL (mulMat pow2 pow2) = 34560) ∧
    (∀ {R : Type*} [CommRing R] (r : R), r ^ 2 = 5 → (5 + r) + (5 - r) = 10 ∧ (5 + r) ^ 2 + (5 - r) ^ 2 = 60 ∧
      (5 + r) ^ 3 + (5 - r) ^ 3 = 400 ∧ (5 + r) ^ 4 + (5 - r) ^ 4 = 2800) ∧
    ∀ m0 m4 m6 m10 m : ℚ, m0 + m4 + m6 + m10 + 2 * m = 24 → 4 * m4 + 6 * m6 + 10 * m10 + 10 * m = 120 →
      4 ^ 2 * m4 + 6 ^ 2 * m6 + 10 ^ 2 * m10 + 60 * m = 720 → 4 ^ 3 * m4 + 6 ^ 3 * m6 + 10 ^ 3 * m10 + 400 * m = 4800 →
      4 ^ 4 * m4 + 6 ^ 4 * m6 + 10 ^ 4 * m10 + 2800 * m = 34560 → m0 = 1 ∧ m4 = 5 ∧ m6 = 5 ∧ m10 = 1 ∧ m = 6 := by
  refine ⟨⟨face_laplacian_diag, lap2_offDiag⟩, lap2_symm, dual_min_poly, dual_min_poly_minimal, trace_pow, fun r h => ⟨by ring, ?_, ?_, ?_⟩,
    fun m0 m4 m6 m10 m h0 h1 h2 h3 h4 => multiplicities_unique m0 m4 m6 m10 m h0 h1 (by linarith) (by linarith) (by linarith)⟩
  · linear_combination 2 * h
  · linear_combination 30 * h
  · linear_combination (2 * r ^ 2 + 310) * h

end QOU.Brings.DualLaplacianSpectrum
