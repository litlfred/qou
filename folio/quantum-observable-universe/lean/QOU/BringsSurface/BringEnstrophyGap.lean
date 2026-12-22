import QOU.BringsSurface.BringDualLaplacianSpectrum
import QOU.FluidDynamics.DECNavierStokes
import Mathlib.LinearAlgebra.BilinearMap

set_option autoImplicit false

/-!
# Enstrophy decay on the Bring map with the exact rate `5 − √5`

`QOU.FluidDynamics.DECNavierStokes` proves that the Stokes part of the discrete
Navier–Stokes system on a closed oriented 2-complex satisfies
`⟨ω, ω̇⟩ ≤ −ν g |ω|²`, given a spectral gap `g` of the face Laplacian `Δ₂ = d₁ d₁ᵀ`
on the mean-zero 2-cochains (`enstrophy_decay_of_spectral_gap`, hypothesis `hgap`).
This file proves that hypothesis for the Bring map `{5,4}` with `g = 5 − √5` and
shows that `5 − √5` is the best possible constant.

## Why it holds

Put `Y = Δ₂ − 5`. The integer matrix `Y` satisfies `(Y² − 1)(Y² − 5)(Y − 5) = −200 J`,
with `J` the all-ones matrix (`shifted_poly`). On a mean-zero cochain `J` vanishes, so
there `Y` can only have the eigenvalues `±1, 5, ±√5`, and `Y + √5` is non-negative on
each of them. To turn this into a proof with no spectral theorem, project `w` to the
four eigenspaces where `Y + √5` is not zero. The projections are, up to scale, the
polynomials `(Y² − 5)(Y ± 1)(Y − 5)`, `(Y² − 5)(Y² − 1)` and `(Y² − 1)(Y − 5)(Y + √5)`.
Then `⟨w, (Y + √5) w⟩` is a combination of their four squared norms, and every
coefficient is non-negative because `√5 ≥ 1` (`gap_form`).

The bound is attained: `gapA + √5·gapB` is a non-zero mean-zero cochain with eigenvalue
`5 − √5` (`gap_attained`).

## Setting

`K` is any linearly ordered commutative ring with an element `s ≥ 0`, `s² = 5`. No
division is used, no real number enters, and no measured value enters. The tables are
those of `QOU.BringsSurface.BringAmpereWire`, built from the dart permutations.
-/

namespace QOU.Brings.EnstrophyGap

open QOU.Brings.AmpereWire QOU.Brings.DualLaplacianSpectrum QOU.FluidDynamics.DEC
open Matrix

/-! ## The certificate -/

section Form
variable {K V : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
  [AddCommGroup V] [Module K V]

lemma one_le_of_sq_eq_five {s : K} (hs : 0 ≤ s) (h5 : s ^ 2 = 5) : 1 ≤ s := by
  by_contra h
  push_neg at h
  nlinarith

/-- **The certificate.** Let `B` be a positive bilinear form, `Y` self-adjoint for `B`,
and `w` a vector killed by `(Y² − 1)(Y² − 5)(Y − 5)`. Then `⟨w, Y w⟩ + √5 ⟨w, w⟩ ≥ 0`. -/
theorem gap_form (B : V →ₗ[K] V →ₗ[K] K) (hpos : ∀ v, 0 ≤ B v v) (Y : V →ₗ[K] V) (hY : ∀ u v, B (Y u) v = B u (Y v))
    {s : K} (hs : 0 ≤ s) (h5 : s ^ 2 = 5) (w : V)
    (hr : Y (Y (Y (Y (Y w)))) = (5 : K) • Y (Y (Y (Y w))) + (6 : K) • Y (Y (Y w))
      - (30 : K) • Y (Y w) - (5 : K) • Y w + (25 : K) • w) :
    0 ≤ B w (Y w) + s * B w w := by
  have h1 : 1 ≤ s := one_le_of_sq_eq_five hs h5
  have sq : ∀ u, ∃ t, B u u = t ∧ 0 ≤ t := fun u => ⟨_, rfl, hpos u⟩
  -- the projections to the eigenspaces `1, −1, 5, √5`, up to scale
  obtain ⟨t1, e1, p1⟩ := sq (Y (Y (Y (Y w))) - (4 : K) • Y (Y (Y w)) - (10 : K) • Y (Y w)
    + (20 : K) • Y w + (25 : K) • w)
  obtain ⟨t2, e2, p2⟩ := sq (Y (Y (Y (Y w))) - (6 : K) • Y (Y (Y w)) + (30 : K) • Y w - (25 : K) • w)
  obtain ⟨t3, e3, p3⟩ := sq (Y (Y (Y (Y w))) - (6 : K) • Y (Y w) + (5 : K) • w)
  obtain ⟨t4, e4, p4⟩ := sq (Y (Y (Y (Y w))) + (s - 5) • Y (Y (Y w)) - (5 * s + 1) • Y (Y w)
    + (5 - s) • Y w + (5 * s) • w)
  -- the relation, paired with `w, Y w, Y² w, Y³ w`
  have r0 := congrArg (B w) hr
  have r1 := congrArg (B (Y w)) hr
  have r2 := congrArg (B (Y (Y w))) hr
  have r3 := congrArg (B (Y (Y (Y w)))) hr
  simp only [map_add, map_sub, map_smul, LinearMap.add_apply, LinearMap.sub_apply,
    LinearMap.smul_apply, smul_eq_mul, hY] at e1 e2 e3 e4 r0 r1 r2 r3
  have key : 230400 * (B w (Y w) + s * B w w)
      = 225 * (1 + s) * t1 + 100 * (s - 1) * t2 + (5 + s) * t3 + 36 * (5 + 3 * s) * t4 := by
    linear_combination 225 * (1 + s) * e1 + 100 * (s - 1) * e2 + (5 + s) * e3
      + 36 * (5 + 3 * s) * e4
      - (-540 * s ^ 3 - 36 * s ^ 2 + 3250 * s - 3850) * r0
      - (108 * s ^ 3 - 900 * s ^ 2 - 3574 * s - 2810) * r1
      - (216 * s ^ 2 - 1550 * s - 850) * r2
      - (434 * s + 310) * r3
      - ((3600 - 10800 * s) * B w w + (4320 * s - 18720) * B w (Y w) + (10368 * s) * B w (Y (Y w))
        + (18720 - 4320 * s) * B w (Y (Y (Y w))) + (432 * s - 3600) * B w (Y (Y (Y (Y w))))) * h5
  have : 0 ≤ 230400 * (B w (Y w) + s * B w w) := by
    rw [key]
    have := sub_nonneg.2 h1
    positivity
  exact nonneg_of_mul_nonneg_right this (by norm_num)
end Form

/-! ## Entries of a product of integer tables -/

lemma zipWith_mul_sum {n : ℕ} {l₁ l₂ : List ℤ} (h₁ : l₁.length = n) (h₂ : l₂.length = n) :
    (List.zipWith (· * ·) l₁ l₂).sum = ∑ k : Fin n, l₁.getD k 0 * l₂.getD k 0 := by
  have h : List.zipWith (· * ·) l₁ l₂
      = List.ofFn fun k : Fin n => l₁.getD k 0 * l₂.getD k 0 := by
    refine List.ext_getElem (by simp [h₁, h₂]) fun i h3 h4 => ?_
    have hi : i < n := by simpa using h4
    have h5 : i < l₁.length := h₁ ▸ hi
    have h6 : i < l₂.length := h₂ ▸ hi
    simp [h5, h6]
  rw [h, List.sum_ofFn]

/-- The entries of `mulMat M N` are the usual sums, when the rows of `M` and the columns
of `N` have the same length `n`. -/
theorem ent_mulMat {n : ℕ} {M N : List (List ℤ)} (hM : ∀ r ∈ M, r.length = n)
    (hN : N.length = n) {i j : ℕ} (hi : i < M.length) (hj : j < (N.headD []).length) :
    ent (mulMat M N) i j = ∑ k : Fin n, ent M i k * ent N k j := by
  have hj' : j < (N.head?.getD []).length := by simpa using hj
  have hcol : ent (mulMat M N) i j
      = (List.zipWith (· * ·) (M.getD i []) (N.map fun row => row.getD j 0)).sum := by
    simp [ent, mulMat, transposeM, hi, hj']
  have hrow : (M.getD i []).length = n := by simpa [hi] using hM _ (List.getElem_mem hi)
  rw [hcol, zipWith_mul_sum hrow (by simp [hN])]
  refine Finset.sum_congr rfl fun k _ => ?_
  have hk : (k : ℕ) < N.length := hN ▸ k.2
  simp [ent, hk]

/-- The table has 24 rows of length 24. -/
def IsSquare24 (M : List (List ℤ)) : Prop := M.length = 24 ∧ ∀ r ∈ M, r.length = 24

lemma ent_mul24 {M N : List (List ℤ)} (hM : IsSquare24 M) (hN : IsSquare24 N)
    (i j : Fin 24) : ent (mulMat M N) i j = ∑ k : Fin 24, ent M i k * ent N k j := by
  refine ent_mulMat hM.2 hN.1 (by rw [hM.1]; exact i.2) ?_
  obtain ⟨h1, h2⟩ := hN
  cases N with
  | nil => simp at h1
  | cons a N => simp [h2 a (by simp)]

/-! ## The integer tables -/

/-- The table of `Y = Δ₂ − 5`. -/
def tabY : List (List ℤ) :=
  [[0, -1, -1, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0],
   [-1, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
   [-1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, -1, 0, 0, 0, 0],
   [0, 0, -1, 0, 0, -1, -1, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0],
   [0, -1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0],
   [0, 0, 0, -1, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, -1],
   [-1, 0, 0, -1, 0, 0, 0, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0],
   [0, -1, 0, 0, 0, -1, -1, 0, 0, 0, -1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, -1, -1, 0, 0, 0, 0, 0, 0, -1, 0, 0],
   [-1, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, -1, -1, 0, 0, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, -1, 0, 0, 0, -1, 0, 0, 0, -1, -1, 0, 0, 0],
   [0, -1, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0],
   [0, -1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, 0, 0, 0, 0, 0, -1, 0],
   [0, 0, 0, -1, -1, 0, 0, 0, -1, 0, 0, 0, -1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, -1],
   [0, 0, -1, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0],
   [0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, -1, 0, 0, 0, -1, -1, 0, 0, 0, -1, 0],
   [0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, 0, -1, 0, 0, -1],
   [-1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, -1, 0, 0, 0],
   [0, 0, -1, 0, 0, -1, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, -1, 0],
   [0, 0, 0, 0, 0, 0, -1, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, -1, 0, 0],
   [0, 0, 0, 0, -1, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1],
   [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, -1],
   [0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, -1, -1, 0]]

/-- The table of `P = Y² − 1`. -/
def tabP : List (List ℤ) :=
  [[4, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 0],
   [0, 4, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 0, 2, 0, 0, 2, 2, 0],
   [0, 2, 4, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 0, 2, 0],
   [2, 0, 0, 4, 2, 0, 0, 2, 2, 0, 0, 0, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2],
   [2, 0, 0, 2, 4, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 0, 2, 0, 0, 2, 2, 0, 0, 2],
   [0, 2, 2, 0, 0, 4, 2, 0, 0, 0, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0],
   [0, 2, 2, 0, 0, 2, 4, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 0, 0],
   [2, 0, 0, 2, 2, 0, 0, 4, 2, 0, 0, 2, 2, 0, 0, 2, 0, 0, 0, 2, 2, 0, 0, 2],
   [2, 0, 0, 2, 2, 0, 0, 2, 4, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 0, 2, 0, 0, 2],
   [0, 2, 2, 0, 0, 0, 2, 0, 0, 4, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0],
   [0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 4, 0, 0, 0, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0],
   [2, 0, 0, 0, 2, 0, 0, 2, 2, 0, 0, 4, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2],
   [2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 4, 0, 0, 2, 2, 0, 0, 2, 0, 0, 0, 2],
   [0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 0, 0, 0, 4, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0],
   [0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 4, 0, 0, 2, 0, 0, 0, 2, 2, 0],
   [2, 0, 0, 2, 0, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 4, 2, 0, 0, 2, 2, 0, 0, 2],
   [2, 0, 0, 2, 2, 0, 0, 0, 2, 0, 0, 2, 2, 0, 0, 2, 4, 0, 0, 2, 2, 0, 0, 2],
   [0, 0, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 4, 2, 0, 0, 2, 2, 0],
   [0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 0, 0, 0, 2, 4, 0, 0, 2, 2, 0],
   [2, 0, 0, 2, 2, 0, 0, 2, 0, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 4, 2, 0, 0, 2],
   [2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 0, 0, 0, 2, 2, 0, 0, 2, 4, 0, 0, 2],
   [0, 2, 0, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 4, 2, 0],
   [0, 2, 2, 0, 0, 2, 0, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 4, 0],
   [0, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 4]]

/-- The table of `Q = (Y² − 1)(Y² − 5)`. -/
def tabQ : List (List ℤ) :=
  [[40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40],
   [0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0],
   [0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0],
   [40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40],
   [40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40],
   [0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0],
   [0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0],
   [40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40],
   [40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40],
   [0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0],
   [0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0],
   [40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40],
   [40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40],
   [0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0],
   [0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0],
   [40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40],
   [40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40],
   [0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0],
   [0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0],
   [40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40],
   [40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40],
   [0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0],
   [0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0],
   [40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40, 40, 0, 0, 40]]

lemma tabY_sq : IsSquare24 tabY := by unfold IsSquare24; decide +kernel
lemma tabP_sq : IsSquare24 tabP := by unfold IsSquare24; decide +kernel
lemma tabQ_sq : IsSquare24 tabQ := by unfold IsSquare24; decide +kernel

/-- `tabY` is `Δ₂ − 5`. -/
theorem tabY_eq : lap2 = addL tabY (scal 5) := by decide +kernel

lemma lap2_ent (i j : Fin 24) : ent lap2 i j = ent tabY i j + if i = j then 5 else 0 := by
  rw [tabY_eq]
  revert i j
  decide +kernel

theorem tabY_symm : ∀ i j : Fin 24, ent tabY i j = ent tabY j i := by decide +kernel

lemma mul_YY : ∀ i j : Fin 24,
    ent (mulMat tabY tabY) i j = ent tabP i j + if i = j then 1 else 0 := by
  decide +kernel

lemma mul_PP : ∀ i j : Fin 24,
    ent (mulMat tabP tabP) i j = ent tabQ i j + 4 * ent tabP i j := by
  decide +kernel

/-- `(Y² − 1)(Y² − 5)(Y − 5) = −200 J`. -/
theorem shifted_poly : ∀ i j : Fin 24,
    ent (mulMat tabQ tabY) i j = 5 * ent tabQ i j - 200 := by
  decide +kernel

/-! ## The action on cochains -/

section Action

variable {K : Type*} [CommRing K]

/-- An integer `24 × 24` table acting on 2-cochains with values in `K`. -/
def act (M : List (List ℤ)) : (Fin 24 → K) →ₗ[K] (Fin 24 → K) where
  toFun w i := ∑ j : Fin 24, (ent M i j : K) * w j
  map_add' u v := by funext i; simp [mul_add, Finset.sum_add_distrib]
  map_smul' c v := by funext i; simp [Finset.mul_sum, mul_left_comm]

lemma act_apply (M : List (List ℤ)) (w : Fin 24 → K) (i : Fin 24) :
    act M w i = ∑ j : Fin 24, (ent M i j : K) * w j := rfl

lemma act_act {M N : List (List ℤ)} (hM : IsSquare24 M) (hN : IsSquare24 N)
    (w : Fin 24 → K) : act M (act N w) = act (mulMat M N) w := by
  funext i
  simp only [act_apply, ent_mul24 hM hN, Int.cast_sum, Int.cast_mul, Finset.mul_sum,
    Finset.sum_mul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => (mul_assoc _ _ _).symm

lemma act_YY (w : Fin 24 → K) : act tabY (act tabY w) = act tabP w + w := by
  rw [act_act tabY_sq tabY_sq]
  funext i
  simp [act_apply, mul_YY, add_mul, Finset.sum_add_distrib]

lemma act_PP (w : Fin 24 → K) : act tabP (act tabP w) = act tabQ w + (4 : K) • act tabP w := by
  rw [act_act tabP_sq tabP_sq]
  funext i
  simp [act_apply, mul_PP, add_mul, Finset.sum_add_distrib,
    Finset.mul_sum, mul_assoc]

lemma act_QY {w : Fin 24 → K} (hw : ∑ j, w j = 0) :
    act tabQ (act tabY w) = (5 : K) • act tabQ w := by
  rw [act_act tabQ_sq tabY_sq]
  funext i
  simp [act_apply, shifted_poly, sub_mul, Finset.sum_sub_distrib,
    Finset.mul_sum, mul_assoc]
  rw [← Finset.mul_sum, hw, mul_zero]

/-- On a mean-zero cochain, `Y⁵ = 5Y⁴ + 6Y³ − 30Y² − 5Y + 25`. -/
lemma act_quintic {w : Fin 24 → K} (hw : ∑ j, w j = 0) :
    act tabY (act tabY (act tabY (act tabY (act tabY w))))
      = (5 : K) • act tabY (act tabY (act tabY (act tabY w)))
        + (6 : K) • act tabY (act tabY (act tabY w)) - (30 : K) • act tabY (act tabY w)
        - (5 : K) • act tabY w + (25 : K) • w := by
  have hP : ∀ v : Fin 24 → K, act tabP v = act tabY (act tabY v) - v := fun v => by
    rw [act_YY, add_sub_cancel_right]
  have hQ : ∀ v : Fin 24 → K, act tabQ v
      = act tabY (act tabY (act tabY (act tabY v))) - (6 : K) • act tabY (act tabY v)
        + (5 : K) • v := fun v => by
    have h := act_PP v
    rw [← sub_eq_iff_eq_add] at h
    rw [← h]
    simp only [hP, map_sub]
    module
  have h := act_QY hw
  rw [hQ, hQ] at h
  rw [sub_add] at h
  rw [sub_eq_iff_eq_add.1 h]
  module

/-- The standard pairing on 2-cochains. -/
def pair : (Fin 24 → K) →ₗ[K] (Fin 24 → K) →ₗ[K] K :=
  LinearMap.mk₂ K (fun u v => u ⬝ᵥ v) (fun _ _ _ => add_dotProduct _ _ _)
    (fun _ _ _ => smul_dotProduct _ _ _) (fun _ _ _ => dotProduct_add _ _ _)
    (fun _ _ _ => dotProduct_smul _ _ _)

lemma pair_apply (u v : Fin 24 → K) : pair u v = u ⬝ᵥ v := rfl

lemma act_selfadjoint (u v : Fin 24 → K) :
    pair (act tabY u) v = pair u (act tabY v) := by
  simp only [pair_apply, dotProduct, act_apply, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  rw [tabY_symm j i]
  ring

end Action

/-! ## The Bring map as a discrete Navier–Stokes complex -/

section Complex

variable (K : Type*) [CommRing K]

lemma d1M_rows : d1M.length = 24 ∧ ∀ r ∈ d1M, r.length = 60 := by decide +kernel
lemma d0M_shape : d0M.length = 60 ∧ (d0M.headD []).length = 30 := by decide +kernel

lemma d1_d0_ent (f : Fin 24) (v : Fin 30) :
    ∑ e : Fin 60, ent d1M f e * ent d0M e v = 0 := by
  rw [← ent_mulMat d1M_rows.2 d0M_shape.1 (by rw [d1M_rows.1]; exact f.2)
    (by rw [d0M_shape.2]; exact v.2), d1_d0_zero]
  revert f v
  decide +kernel

/-- The cellular cochain complex `C⁰ → C¹ → C²` of the Bring map, over `K`: 30 vertices,
60 edges, 24 pentagons. -/
def bringComplex : Complex2 K (Fin 30) (Fin 60) (Fin 24) where
  d0 e v := (ent d0M e v : K)
  d1 f e := (ent d1M f e : K)
  dd := by
    ext f v
    have := congrArg (Int.cast : ℤ → K) (d1_d0_ent f v)
    simpa [mul_apply] using this

/-- The Bring map is closed and oriented: each edge lies on two pentagons with opposite
signs. -/
theorem bring_closed : (bringComplex K).d1ᵀ *ᵥ (fun _ => (1 : K)) = 0 := by
  funext e
  have h : ∑ f : Fin 24, ent d1M f e = 0 := by
    rw [← d1_col_sum_zero e, ← List.sum_ofFn]
    congr 1
  have := congrArg (Int.cast : ℤ → K) h
  simpa [mulVec, dotProduct, bringComplex] using this

lemma lap2_mulVec (w : Fin 24 → K) :
    (bringComplex K).lap2 *ᵥ w = act tabY w + (5 : K) • w := by
  have h : ∀ i j : Fin 24, ∑ e : Fin 60, ent d1M i e * ent d1M j e = ent lap2 i j := by
    intro i j
    have hj : (j : ℕ) < d1M.length := by rw [d1M_rows.1]; exact j.2
    rw [lap2, ent_mulMat (n := 60) d1M_rows.2 (by simp [transposeM])
      (by rw [d1M_rows.1]; exact i.2) (by simp [transposeM, List.range_succ_eq_map, hj])]
    refine Finset.sum_congr rfl fun e _ => ?_
    simp [ent, transposeM, hj]
  funext i
  have h2 : ∀ j : Fin 24, (bringComplex K).lap2 i j
      = (ent tabY i j : K) + if i = j then 5 else 0 := by
    intro j
    have := congrArg (Int.cast : ℤ → K) ((h i j).trans (lap2_ent i j))
    simpa [Complex2.lap2, mul_apply, bringComplex, apply_ite (Int.cast : ℤ → K)] using this
  simp [mulVec, dotProduct, h2, act_apply, add_mul, Finset.sum_add_distrib]

end Complex

/-! ## The gap, its sharpness, and enstrophy decay -/

section Gap

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **The spectral gap of the Bring map is at least `5 − √5`.** For every mean-zero
2-cochain, `(5 − √5)|w|² ≤ ⟨w, Δ₂ w⟩`. -/
theorem bring_gap {s : K} (hs : 0 ≤ s) (h5 : s ^ 2 = 5) (w : Fin 24 → K)
    (hw : (fun _ => (1 : K)) ⬝ᵥ w = 0) :
    (5 - s) * (w ⬝ᵥ w) ≤ w ⬝ᵥ ((bringComplex K).lap2 *ᵥ w) := by
  have hw' : ∑ j, w j = 0 := by simpa [dotProduct] using hw
  have h := gap_form pair (fun v => dotProduct_self_nonneg' v) (act tabY) act_selfadjoint
    hs h5 w (act_quintic hw')
  rw [lap2_mulVec, dotProduct_add, dotProduct_smul, smul_eq_mul]
  simp only [pair_apply] at h
  linarith

/-- The rational part of the extremal cochain. -/
def gapA : Fin 24 → ℤ :=
  ![-5, -5, -5, 0, 0, 5, -5, 0, 0, -5, 0, 0, 0, 0, 5, 0, 0, 5, -5, 0, 0, 5, 5, 5]

/-- The `√5` part of the extremal cochain. -/
def gapB : Fin 24 → ℤ :=
  ![-5, -1, -1, 0, 0, 1, -1, 0, 0, -1, 0, 0, 0, 0, 1, 0, 0, 1, -1, 0, 0, 1, 1, 5]

/-- **The gap is attained.** `gapA + √5·gapB` is non-zero, has mean zero, and is an
eigenvector of `Δ₂` with eigenvalue `5 − √5`. So `5 − √5` is the best constant in
`bring_gap`. -/
theorem gap_attained {s : K} (hs : 0 ≤ s) (h5 : s ^ 2 = 5) :
    ∃ w : Fin 24 → K, w ≠ 0 ∧ (fun _ => (1 : K)) ⬝ᵥ w = 0 ∧
      (bringComplex K).lap2 *ᵥ w = (5 - s) • w := by
  refine ⟨fun i => (gapA i : K) + s * gapB i, fun h => ?_, ?_, ?_⟩
  · have := congrFun h 0
    simp [gapA, gapB] at this
    linarith
  · have hA : ∑ i, gapA i = 0 := by decide
    have hB : ∑ i, gapB i = 0 := by decide
    have hA' := congrArg (Int.cast : ℤ → K) hA
    have hB' := congrArg (Int.cast : ℤ → K) hB
    push_cast at hA' hB'
    simp [dotProduct, Finset.sum_add_distrib, ← Finset.mul_sum, hA', hB']
  · have hA : ∀ i : Fin 24, ∑ j : Fin 24, ent tabY i j * gapA j = -5 * gapB i := by
      decide +kernel
    have hB : ∀ i : Fin 24, ∑ j : Fin 24, ent tabY i j * gapB j = -gapA i := by
      decide +kernel
    rw [lap2_mulVec]
    funext i
    have hA' := congrArg (Int.cast : ℤ → K) (hA i)
    have hB' := congrArg (Int.cast : ℤ → K) (hB i)
    push_cast at hA' hB'
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, act_apply, mul_add,
      Finset.sum_add_distrib, mul_left_comm _ s, ← Finset.mul_sum, hA', hB']
    linear_combination (gapB i : K) * h5

/-- **Enstrophy decay on the Bring map.** Along the Stokes part of the discrete
Navier–Stokes system, `⟨ω, ω̇⟩ ≤ −ν (5 − √5) |ω|²`, so `d|ω|²/dt ≤ −2ν(5 − √5)|ω|²`.
There is no spectral hypothesis. -/
theorem bring_enstrophy_decay {s ν : K} (hs : 0 ≤ s) (h5 : s ^ 2 = 5) (hν : 0 ≤ ν)
    (v vdot : Fin 60 → K) (p : Fin 30 → K)
    (hNS : vdot = -((bringComplex K).d0 *ᵥ p) - ν • ((bringComplex K).lap1 *ᵥ v)) :
    (bringComplex K).vort v ⬝ᵥ (bringComplex K).vort vdot
      ≤ -(ν * (5 - s)) * ((bringComplex K).vort v ⬝ᵥ (bringComplex K).vort v) :=
  (bringComplex K).enstrophy_decay_of_spectral_gap (5 - s) ν hν (bring_closed K)
    (bring_gap hs h5) v vdot p hNS

end Gap

end QOU.Brings.EnstrophyGap
