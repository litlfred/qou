import QOU.MassTheory.NahmBlochBridge
import Mathlib.Algebra.CharP.Invertible

/-!
# Nahm data of the lepton bundles: the state sum beyond `4₁`

`NahmBlochBridge` proves that a symmetric Nahm datum `N` defines a Bloch class: every
solution of `1 − z_i = ∏_j z_j ^ N_ij` gives `∑_i [z_i] ∈ B(F)`. It reads the datum
off a state sum only for `4₁`. `TwistKnotNahm` does it for `5₂` from Masbaum's
sum. This file does it for the mapping tori of the lepton words (bean `qou-35a8`,
PR #9835): under `B₃ → SL(2, ℤ)`, `σ₀ ↦ R`, `σ₁⁻¹ ↦ L`, so

* `e  = Δ` is periodic (trace `0`): no hyperbolic bundle, no datum;
* `4₁ = RL`  (trace 3, two tetrahedra) is the neutral control;
* `σ₀²σ₁⁻¹ ↦ R²L` (trace 4, three tetrahedra): a control, not a lepton under the
  2026-11-29 ruling;
* `μ  = σ₀⁴σ₁⁻¹ ↦ R⁴L` (trace 6, five tetrahedra);
* `τ  = σ₀⁶σ₁⁻¹ ↦ R⁶L` (trace 8, seven tetrahedra) — in `LeptonBundleNahmTauR6L`.

Labels follow the owner's ruling (2026-11-29, `QOU.StandardModel.Particles.Words`;
relabelled 2026-12-04 by the owner's card). Before that, this file called `R²L` "μ" and
`R⁴L` "τ" (the least-trace ladder, now a backup).

## Where the datum comes from

The Floyd–Hatcher layered triangulation of the once-punctured-torus bundle of a word
in `R, L` (one tetrahedron per letter) gives Neumann–Zagier rows
`∏_j z_j ^ a_j (1 − z_j) ^ b_j = ±1`; these rows are produced from the word by
`computations/probes/nz_gluing_from_braid_monodromy_probe.py`, with no SnapPy input.
Keep all edge rows but one, add one cusp row, and call the square blocks `A` and `B`.
The `Φ_b` state integral of that triangulation (the `sinh`-lattice sum) has
quadratic form `−B⁻¹A` in its exponent, and its saddle-point equations are the Nahm
equations of `N = −B⁻¹A`. That `N` is symmetric is the Neumann–Zagier symplectic
property (`A Bᵀ` symmetric). So the datum is computed from the word and is not
chosen to match anything.

For each word this file records:

* the rows `A`, `B` and the identity `A + B N = 0` (`*_rect_identity`), which says
  that `N` is `−B⁻¹A`: on a Nahm solution every chosen gluing row holds;
* `N` is symmetric (`*_isSymm`);
* an exact solution in a number field, with all signs `+1` (`*Solution`);
* its Nahm class lies in `B(F)` (`*Class_mem_blochGroup`).

## The exact shapes

* `4₁ = RL`: `N = [[0, −1], [−1, 0]]`, shapes `(ω, ω)` with `ω² − ω + 1 = 0`. Its class
  is `fig8Class ω`: the same class as the datum `−I`, in a different polarization.
* `R²L` (control): `N = [[−1, −1, −1], [−1, 0, −1], [−1, −1, 0]]`, shapes
  `(y + 1/2, y, y)` with `2y² − 3y + 2 = 0`, i.e. `y = (3 + √−7)/4`. The field is
  `ℚ(√−7)`. These are the shapes `(5 + √−7)/4, (3 + √−7)/4, (3 + √−7)/4` that the
  probe found for the complete structure.
* `μ = R⁴L`: a symmetric `5 × 5` datum, shapes in the cubic field `ℚ(s)`,
  `s³ − 6s² + 8s − 4 = 0` (polynomial discriminant `−176 = −2⁴·11`):
  `(1/2 + s − s²/4, 2s − s², 1/2 + s − s²/4, s, s)`.

Each equation is checked by exact polynomial division by the minimal polynomial; no
number is measured or fitted.

## Scope

Pre-Archimedean only: no `ℝ`, `ℂ`, limit or regulator. Which root is the geometric
(complete-structure) one is proved elsewhere: for `R⁴L` in `BlochWignerPositive`
(`Im s > 0` gives every shape `Im > 0`), for `R⁶L` in `LeptonBundleNahmTauSelector`. The
volumes and the regulator belong under `QOU/Transcendental/`. The datum depends on the polarization (which edge row is
dropped and which cusp curve is added); the class `∑ [z_i]` does not. That the
`Φ_b` state integral has the saddle equations `1 − z = z^{−B⁻¹A}` is cited, not proved.

-- Ref: [dimofte-garoufalidis-2013] Dimofte, Garoufalidis, The quantum content of the gluing equations, Geom. Topol. 17 (2013) 1253-1315, Defn. 1.1 & §§2.2–2.3.
-- Ref: [andersen-kashaev2014] Andersen, Kashaev, A TQFT from quantum Teichmüller theory, Comm. Math. Phys. 330 (2014) 887-934.
-- Ref: [gueritaud2006] Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements, Geom. Topol. 10 (2006) 1239-1284.
-- Ref: [nahm2007] Nahm, Conformal field theory and torsion elements of the Bloch group, in Frontiers in Number Theory, Physics and Geometry II (2007) 67-132.
-/

namespace QOU.Archimedean.LeptonBundleNahm

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmBlochBridge

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

noncomputable section

variable {F : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]

/-- A unit given with an explicit inverse. -/
def mkU (z zi : F) (h : z * zi = 1) : Fˣ := ⟨z, zi, h, by rw [mul_comm]; exact h⟩

@[simp] theorem mkU_val (z zi : F) (h : z * zi = 1) : ((mkU z zi h : Fˣ) : F) = z := rfl

@[simp] theorem mkU_inv_val (z zi : F) (h : z * zi = 1) :
    (((mkU z zi h)⁻¹ : Fˣ) : F) = zi := rfl

/-- Negative integer power of `mkU z zi h` has value `zi ^ n`. -/
theorem mkU_zpow_neg (z zi : F) (h : z * zi = 1) (n : ℕ) :
    (((mkU z zi h) ^ (-(n : ℤ)) : Fˣ) : F) = zi ^ n := by
  rw [zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val, mkU_inv_val]

/-- `(z ^ n)⁻¹ = zi ^ n` once `z⁻¹ = zi` (kept for downstream callers over fields/groups). -/
theorem pow_inv_of {G : Type*} [DivisionMonoid G] {z zi : G} (h : z⁻¹ = zi) (n : ℕ) :
    (z ^ n)⁻¹ = zi ^ n := by
  rw [← inv_pow, h]

/-! ## `4₁ = RL`: the neutral control -/

/-- The Nahm datum of the `RL` bundle (the figure-eight complement). -/
def rlNahm : Matrix (Fin 2) (Fin 2) ℤ := !![0, -1; -1, 0]

/-- Gluing rows of the `RL` layering: one edge row and one cusp row. -/
def rlRectA : Matrix (Fin 2) (Fin 2) ℤ := !![-1, -1; 1, 0]
def rlRectB : Matrix (Fin 2) (Fin 2) ℤ := !![-1, -1; 0, 1]

theorem rl_rect_identity : rlRectA + rlRectB * rlNahm = 0 := by decide

theorem rlNahm_isSymm : rlNahm.IsSymm := by decide

/-- The `RL` solution `(ω, ω)`, `ω² − ω + 1 = 0`. -/
def rlSolution {ω : F} (h : ω ^ 2 - ω + 1 = 0) : NahmSolution F (Fin 2) rlNahm where
  w _ := mkU ω (1 - ω) (by linear_combination -h)
  nahm i := by
    fin_cases i <;> simp [Fin.prod_univ_two, rlNahm, mkU]

/-- **The `RL` class is the figure-eight class.** -/
theorem rlClass_eq_fig8Class {ω : F} (h : ω ^ 2 - ω + 1 = 0) :
    nahmClass (rlSolution h) = fig8Class ω := by
  simp only [fig8Class, nahmClass, nahmSum, rlSolution, mkU, Finset.sum_const,
    Finset.card_univ, Fintype.card_fin, QuotientAddGroup.mk_nsmul]

/-! ## `σ₀²σ₁⁻¹ ↦ R²L` (control) -/

/-- The Nahm datum of the `R²L` bundle. -/
def r2lNahm : Matrix (Fin 3) (Fin 3) ℤ := !![-1, -1, -1; -1, 0, -1; -1, -1, 0]

/-- Gluing rows of the `R²L` layering: two edge rows and one cusp row. -/
def r2lRectA : Matrix (Fin 3) (Fin 3) ℤ := !![-2, 0, 0; 0, -1, -1; 1, -1, 0]
def r2lRectB : Matrix (Fin 3) (Fin 3) ℤ := !![2, -2, -2; -2, 1, 1; -2, 2, 1]

/-- `N = −B⁻¹A`: on a Nahm solution the chosen gluing rows hold. -/
theorem r2l_rect_identity : r2lRectA + r2lRectB * r2lNahm = 0 := by decide

theorem r2lNahm_isSymm : r2lNahm.IsSymm := by decide

variable [Invertible (2 : F)]

private theorem two_mul_invOf2 : (2 : F) * ⅟(2 : F) = 1 := mul_invOf_self 2
private theorem four_mul_invOf2_sq : (4 : F) * (⅟(2 : F)) ^ 2 = 1 := by
  rw [show (4 : F) * (⅟(2 : F)) ^ 2 = ((2 : F) * ⅟(2 : F)) ^ 2 by ring, two_mul_invOf2, one_pow]

/-- The `R²L` solution `(y + 1/2, y, y)`, `2y² − 3y + 2 = 0`, over any commutative ring with `2`
invertible. -/
def r2lSolution {y : F} (hy : 2 * y ^ 2 - 3 * y + 2 = 0) : NahmSolution F (Fin 3) r2lNahm where
  w := ![mkU (⅟(2 : F) + y) (1 - ⅟(2 : F) * y) (by
           apply ((isUnit_of_invertible (2 : F)).pow 2).mul_left_cancel
           have e2 := two_mul_invOf2 (F := F)
           have h1 : (2 : F) * (⅟(2 : F) + y) = 1 + 2 * y := by linear_combination e2
           have h2 : (2 : F) * (1 - ⅟(2 : F) * y) = 2 - y := by linear_combination -y * e2
           calc (2 : F) ^ 2 * ((⅟(2 : F) + y) * (1 - ⅟(2 : F) * y))
               = ((2 : F) * (⅟(2 : F) + y)) * ((2 : F) * (1 - ⅟(2 : F) * y)) := by ring
             _ = (1 + 2 * y) * (2 - y) := by rw [h1, h2]
             _ = 4 := by linear_combination -hy
             _ = (2 : F) ^ 2 * 1 := by ring),
         mkU y (3 * ⅟(2 : F) - y) (by
           apply (isUnit_of_invertible (2 : F)).mul_left_cancel
           have e2 := two_mul_invOf2 (F := F)
           have h2 : (2 : F) * (3 * ⅟(2 : F) - y) = 3 - 2 * y := by linear_combination 3 * e2
           calc (2 : F) * (y * (3 * ⅟(2 : F) - y)) = y * ((2 : F) * (3 * ⅟(2 : F) - y)) := by ring
             _ = y * (3 - 2 * y) := by rw [h2]
             _ = 2 := by linear_combination -hy
             _ = (2 : F) * 1 := by ring),
         mkU y (3 * ⅟(2 : F) - y) (by
           apply (isUnit_of_invertible (2 : F)).mul_left_cancel
           have e2 := two_mul_invOf2 (F := F)
           have h2 : (2 : F) * (3 * ⅟(2 : F) - y) = 3 - 2 * y := by linear_combination 3 * e2
           calc (2 : F) * (y * (3 * ⅟(2 : F) - y)) = y * ((2 : F) * (3 * ⅟(2 : F) - y)) := by ring
             _ = y * (3 - 2 * y) := by rw [h2]
             _ = 2 := by linear_combination -hy
             _ = (2 : F) * 1 := by ring)]
  nahm i := by
    have e2 := two_mul_invOf2 (F := F)
    have h1 : (2 : F) * (1 - ⅟(2 : F) * y) = 2 - y := by linear_combination -y * e2
    have h2 : (2 : F) * (3 * ⅟(2 : F) - y) = 3 - 2 * y := by linear_combination 3 * e2
    have h3 : (2 : F) * (1 - (⅟(2 : F) + y)) = 1 - 2 * y := by linear_combination -e2
    fin_cases i
    · simp [Fin.prod_univ_three, r2lNahm, mkU_val, mkU_inv_val]
      apply ((isUnit_of_invertible (2 : F)).pow 3).mul_left_cancel
      calc (2 : F) ^ 3 * (1 - (⅟(2 : F) + y)) = 4 * ((2 : F) * (1 - (⅟(2 : F) + y))) := by ring
        _ = 4 * (1 - 2 * y) := by rw [h3]
        _ = (2 - y) * (3 - 2 * y) * (3 - 2 * y) := by linear_combination (-7 + 2 * y) * hy
        _ = ((2 : F) * (1 - ⅟(2 : F) * y)) * ((2 : F) * (3 * ⅟(2 : F) - y)) *
              ((2 : F) * (3 * ⅟(2 : F) - y)) := by rw [h1, h2]
        _ = _ := by ring
    · simp [Fin.prod_univ_three, r2lNahm, mkU_val, mkU_inv_val]
      apply ((isUnit_of_invertible (2 : F)).pow 2).mul_left_cancel
      calc (2 : F) ^ 2 * (1 - y) = (2 - y) * (3 - 2 * y) := by linear_combination -hy
        _ = ((2 : F) * (1 - ⅟(2 : F) * y)) * ((2 : F) * (3 * ⅟(2 : F) - y)) := by rw [h1, h2]
        _ = _ := by ring
    · simp [Fin.prod_univ_three, r2lNahm, mkU_val, mkU_inv_val]
      apply ((isUnit_of_invertible (2 : F)).pow 2).mul_left_cancel
      calc (2 : F) ^ 2 * (1 - y) = (2 - y) * (3 - 2 * y) := by linear_combination -hy
        _ = ((2 : F) * (1 - ⅟(2 : F) * y)) * ((2 : F) * (3 * ⅟(2 : F) - y)) := by rw [h1, h2]
        _ = _ := by ring

/-- **The `R²L` class is a Bloch class.** -/
theorem r2lClass_mem_blochGroup {y : F} (hy : 2 * y ^ 2 - 3 * y + 2 = 0) :
    nahmClass (r2lSolution hy) ∈ BlochGroup F :=
  nahmClass_mem_blochGroup r2lNahm_isSymm _

/-- The generator is `(3 + r) · ⅟4` with `r² = −7`. -/
theorem r2l_generator_of_sqrt {r : F} (hr : r ^ 2 = -7) :
    2 * ((3 + r) * (⅟(2 : F)) ^ 2) ^ 2 - 3 * ((3 + r) * (⅟(2 : F)) ^ 2) + 2 = 0 := by
  apply ((isUnit_of_invertible (2 : F)).pow 3).mul_left_cancel
  have e4 := four_mul_invOf2_sq (F := F)
  have h1 : (4 : F) * ((3 + r) * (⅟(2 : F)) ^ 2) = 3 + r := by linear_combination (3 + r) * e4
  calc (2 : F) ^ 3 * (2 * ((3 + r) * (⅟(2 : F)) ^ 2) ^ 2 - 3 * ((3 + r) * (⅟(2 : F)) ^ 2) + 2)
      = (4 * ((3 + r) * (⅟(2 : F)) ^ 2)) ^ 2 - 6 * (4 * ((3 + r) * (⅟(2 : F)) ^ 2)) + 16 := by ring
    _ = (3 + r) ^ 2 - 6 * (3 + r) + 16 := by rw [h1]
    _ = 0 := by linear_combination hr
    _ = (2 : F) ^ 3 * 0 := by ring

/-! ## `μ = σ₀⁴σ₁⁻¹ ↦ R⁴L` -/

/-- The Nahm datum of the `R⁴L` bundle. -/
def muNahm : Matrix (Fin 5) (Fin 5) ℤ :=
  !![-1, -2, -2, -2, 0;
     -2, -2, -2, -1, -1;
     -2, -2, -1, 0, -2;
     -2, -1, 0, 2, -3;
     0, -1, -2, -3, 2]

/-- Gluing rows of the `R⁴L` layering: four edge rows and one cusp row. -/
def muRectA : Matrix (Fin 5) (Fin 5) ℤ :=
  !![-1, 0, -1, 0, 0;
     0, -1, 0, 0, -1;
     -1, 0, -1, 0, 0;
     0, -1, 0, -1, 0;
     -2, 0, 0, 2, -2]
def muRectB : Matrix (Fin 5) (Fin 5) ℤ :=
  !![1, 0, 1, -2, -2;
     -2, 1, 0, 0, 1;
     1, -2, 1, 0, 0;
     0, 1, -2, 1, 0;
     2, 0, 0, -2, -2]

theorem mu_rect_identity : muRectA + muRectB * muNahm = 0 := by decide

theorem muNahm_isSymm : muNahm.IsSymm := by decide

/-- The two shapes of `R⁴L` that are not `s` itself. -/
def muA (s : F) : F := ⅟(2 : F) + s - (⅟(2 : F)) ^ 2 * s ^ 2
def muB (s : F) : F := 2 * s - s ^ 2

theorem muA_mul_inv {s : F} (hs : s ^ 3 - 6 * s ^ 2 + 8 * s - 4 = 0) :
    muA s * (2 - 2 * s + s ^ 2) = 1 := by
  apply ((isUnit_of_invertible (2 : F)).pow 2).mul_left_cancel
  have e2 := two_mul_invOf2 (F := F)
  have e4 := four_mul_invOf2_sq (F := F)
  have hA : (4 : F) * muA s = 2 + 4 * s - s ^ 2 := by
    unfold muA; linear_combination 2 * e2 - s ^ 2 * e4
  calc (2 : F) ^ 2 * (muA s * (2 - 2 * s + s ^ 2)) = (4 * muA s) * (2 - 2 * s + s ^ 2) := by ring
    _ = (2 + 4 * s - s ^ 2) * (2 - 2 * s + s ^ 2) := by rw [hA]
    _ = 4 := by linear_combination -s * hs
    _ = (2 : F) ^ 2 * 1 := by ring

theorem muB_mul_inv {s : F} (hs : s ^ 3 - 6 * s ^ 2 + 8 * s - 4 = 0) :
    muB s * (1 - (⅟(2 : F)) ^ 2 * s) = 1 := by
  apply ((isUnit_of_invertible (2 : F)).pow 2).mul_left_cancel
  have e4 := four_mul_invOf2_sq (F := F)
  have hBi : (4 : F) * (1 - (⅟(2 : F)) ^ 2 * s) = 4 - s := by linear_combination -s * e4
  calc (2 : F) ^ 2 * (muB s * (1 - (⅟(2 : F)) ^ 2 * s))
      = muB s * (4 * (1 - (⅟(2 : F)) ^ 2 * s)) := by ring
    _ = (2 * s - s ^ 2) * (4 - s) := by rw [hBi]; rfl
    _ = 4 := by linear_combination hs
    _ = (2 : F) ^ 2 * 1 := by ring

theorem muS_mul_inv {s : F} (hs : s ^ 3 - 6 * s ^ 2 + 8 * s - 4 = 0) :
    s * (2 - 3 * ⅟(2 : F) * s + (⅟(2 : F)) ^ 2 * s ^ 2) = 1 := by
  apply ((isUnit_of_invertible (2 : F)).pow 2).mul_left_cancel
  have e2 := two_mul_invOf2 (F := F)
  have e4 := four_mul_invOf2_sq (F := F)
  have hSi : (4 : F) * (2 - 3 * ⅟(2 : F) * s + (⅟(2 : F)) ^ 2 * s ^ 2) = 8 - 6 * s + s ^ 2 := by
    linear_combination -6 * s * e2 + s ^ 2 * e4
  calc (2 : F) ^ 2 * (s * (2 - 3 * ⅟(2 : F) * s + (⅟(2 : F)) ^ 2 * s ^ 2))
      = s * (4 * (2 - 3 * ⅟(2 : F) * s + (⅟(2 : F)) ^ 2 * s ^ 2)) := by ring
    _ = s * (8 - 6 * s + s ^ 2) := by rw [hSi]
    _ = 4 := by linear_combination hs
    _ = (2 : F) ^ 2 * 1 := by ring

/-- The `R⁴L` solution over any commutative ring with `2` invertible containing a root of
`s³ − 6s² + 8s − 4 = 0`. -/
def muSolution {s : F} (hs : s ^ 3 - 6 * s ^ 2 + 8 * s - 4 = 0) :
    NahmSolution F (Fin 5) muNahm where
  w := ![mkU (muA s) (2 - 2 * s + s ^ 2) (muA_mul_inv hs),
         mkU (muB s) (1 - (⅟(2 : F)) ^ 2 * s) (muB_mul_inv hs),
         mkU (muA s) (2 - 2 * s + s ^ 2) (muA_mul_inv hs),
         mkU s (2 - 3 * ⅟(2 : F) * s + (⅟(2 : F)) ^ 2 * s ^ 2) (muS_mul_inv hs),
         mkU s (2 - 3 * ⅟(2 : F) * s + (⅟(2 : F)) ^ 2 * s ^ 2) (muS_mul_inv hs)]
  nahm i := by
    have e2 := two_mul_invOf2 (F := F)
    have e4 := four_mul_invOf2_sq (F := F)
    have hA : (4 : F) * muA s = 2 + 4 * s - s ^ 2 := by
      unfold muA; linear_combination 2 * e2 - s ^ 2 * e4
    have hBi : (4 : F) * (1 - (⅟(2 : F)) ^ 2 * s) = 4 - s := by linear_combination -s * e4
    have hSi : (4 : F) * (2 - 3 * ⅟(2 : F) * s + (⅟(2 : F)) ^ 2 * s ^ 2) = 8 - 6 * s + s ^ 2 := by
      linear_combination -6 * s * e2 + s ^ 2 * e4
    have hAi_neg : ∀ n : ℕ, (((mkU (muA s) (2 - 2 * s + s ^ 2) (muA_mul_inv hs)) ^ (-(n : ℤ)) : Fˣ) : F) =
        (2 - 2 * s + s ^ 2) ^ n := fun n => mkU_zpow_neg _ _ _ n
    have hBi_neg : ∀ n : ℕ, (((mkU (muB s) (1 - (⅟(2 : F)) ^ 2 * s) (muB_mul_inv hs)) ^ (-(n : ℤ)) : Fˣ) : F) =
        (1 - (⅟(2 : F)) ^ 2 * s) ^ n := fun n => mkU_zpow_neg _ _ _ n
    have hSi_neg : ∀ n : ℕ, (((mkU s (2 - 3 * ⅟(2 : F) * s + (⅟(2 : F)) ^ 2 * s ^ 2) (muS_mul_inv hs)) ^ (-(n : ℤ)) : Fˣ) : F) =
        (2 - 3 * ⅟(2 : F) * s + (⅟(2 : F)) ^ 2 * s ^ 2) ^ n := fun n => mkU_zpow_neg _ _ _ n
    fin_cases i
    · simp [Fin.prod_univ_five, muNahm, mkU_val, mkU_inv_val,
        show (-2 : ℤ) = -(2 : ℕ) from rfl, hAi_neg, hBi_neg, hSi_neg]
      apply ((isUnit_of_invertible (2 : F)).pow 8).mul_left_cancel
      calc (2 : F) ^ 8 * (1 - muA s) = 64 * (4 - 4 * muA s) := by ring
        _ = 64 * (4 - (2 + 4 * s - s ^ 2)) := by rw [hA]
        _ = (2 - 2 * s + s ^ 2) * (4 - s) ^ 2 * (2 - 2 * s + s ^ 2) ^ 2 * (8 - 6 * s + s ^ 2) ^ 2 := by
            linear_combination ((-1 : F) * s ^ 9 + 20 * s ^ 8 - 174 * s ^ 7 + 872 * s ^ 6
              - 2812 * s ^ 5 + 6152 * s ^ 4 - 9288 * s ^ 3 + 9504 * s ^ 2 - 6144 * s + 2016) * hs
        _ = (2 - 2 * s + s ^ 2) * (4 * (1 - (⅟(2 : F)) ^ 2 * s)) ^ 2 * (2 - 2 * s + s ^ 2) ^ 2 *
              (4 * (2 - 3 * ⅟(2 : F) * s + (⅟(2 : F)) ^ 2 * s ^ 2)) ^ 2 := by rw [hBi, hSi]
        _ = _ := by ring
    · simp [Fin.prod_univ_five, muNahm, mkU_val, mkU_inv_val,
        show (-2 : ℤ) = -(2 : ℕ) from rfl, hAi_neg, hBi_neg, hSi_neg]
      apply ((isUnit_of_invertible (2 : F)).pow 8).mul_left_cancel
      calc (2 : F) ^ 8 * (1 - muB s) = 256 * (1 - (2 * s - s ^ 2)) := by unfold muB; ring
        _ = (2 - 2 * s + s ^ 2) ^ 2 * (4 - s) ^ 2 * (2 - 2 * s + s ^ 2) ^ 2 *
              (8 - 6 * s + s ^ 2) * (8 - 6 * s + s ^ 2) := by
            linear_combination ((-1 : F) * s ^ 11 + 22 * s ^ 10 - 216 * s ^ 9 + 1260 * s ^ 8
              - 4904 * s ^ 7 + 13520 * s ^ 6 - 27216 * s ^ 5 + 40384 * s ^ 4 - 43728 * s ^ 3
              + 33312 * s ^ 2 - 16384 * s + 4032) * hs
        _ = (2 - 2 * s + s ^ 2) ^ 2 * (4 * (1 - (⅟(2 : F)) ^ 2 * s)) ^ 2 * (2 - 2 * s + s ^ 2) ^ 2 *
              (4 * (2 - 3 * ⅟(2 : F) * s + (⅟(2 : F)) ^ 2 * s ^ 2)) *
              (4 * (2 - 3 * ⅟(2 : F) * s + (⅟(2 : F)) ^ 2 * s ^ 2)) := by rw [hBi, hSi]
        _ = _ := by ring
    · simp [Fin.prod_univ_five, muNahm, mkU_val, mkU_inv_val,
        show (-2 : ℤ) = -(2 : ℕ) from rfl, hAi_neg, hBi_neg, hSi_neg]
      apply ((isUnit_of_invertible (2 : F)).pow 8).mul_left_cancel
      calc (2 : F) ^ 8 * (1 - muA s) = 64 * (4 - 4 * muA s) := by ring
        _ = 64 * (4 - (2 + 4 * s - s ^ 2)) := by rw [hA]
        _ = (2 - 2 * s + s ^ 2) ^ 2 * (4 - s) ^ 2 * (2 - 2 * s + s ^ 2) * (8 - 6 * s + s ^ 2) ^ 2 := by
            linear_combination ((-1 : F) * s ^ 9 + 20 * s ^ 8 - 174 * s ^ 7 + 872 * s ^ 6
              - 2812 * s ^ 5 + 6152 * s ^ 4 - 9288 * s ^ 3 + 9504 * s ^ 2 - 6144 * s + 2016) * hs
        _ = (2 - 2 * s + s ^ 2) ^ 2 * (4 * (1 - (⅟(2 : F)) ^ 2 * s)) ^ 2 * (2 - 2 * s + s ^ 2) *
              (4 * (2 - 3 * ⅟(2 : F) * s + (⅟(2 : F)) ^ 2 * s ^ 2)) ^ 2 := by rw [hBi, hSi]
        _ = _ := by ring
    · simp [Fin.prod_univ_five, muNahm, mkU_val, mkU_inv_val,
        show (-2 : ℤ) = -(2 : ℕ) from rfl, show (-3 : ℤ) = -(3 : ℕ) from rfl,
        hAi_neg, hBi_neg, hSi_neg]
      apply ((isUnit_of_invertible (2 : F)).pow 8).mul_left_cancel
      calc (2 : F) ^ 8 * (1 - s) = (2 - 2 * s + s ^ 2) ^ 2 * (4 - s) * s ^ 2 * (8 - 6 * s + s ^ 2) ^ 3 := by
            linear_combination ((1 : F) * s ^ 10 - 20 * s ^ 9 + 172 * s ^ 8 - 836 * s ^ 7
              + 2540 * s ^ 6 - 5024 * s ^ 5 + 6464 * s ^ 4 - 5104 * s ^ 3 + 2016 * s ^ 2
              - 64 * s - 64) * hs
        _ = (2 - 2 * s + s ^ 2) ^ 2 * (4 * (1 - (⅟(2 : F)) ^ 2 * s)) * s ^ 2 *
              (4 * (2 - 3 * ⅟(2 : F) * s + (⅟(2 : F)) ^ 2 * s ^ 2)) ^ 3 := by rw [hBi, hSi]
        _ = _ := by ring
    · simp [Fin.prod_univ_five, muNahm, mkU_val, mkU_inv_val,
        show (-2 : ℤ) = -(2 : ℕ) from rfl, show (-3 : ℤ) = -(3 : ℕ) from rfl,
        hAi_neg, hBi_neg, hSi_neg]
      apply ((isUnit_of_invertible (2 : F)).pow 8).mul_left_cancel
      calc (2 : F) ^ 8 * (1 - s) = (4 - s) * (2 - 2 * s + s ^ 2) ^ 2 * (8 - 6 * s + s ^ 2) ^ 3 * s ^ 2 := by
            linear_combination ((1 : F) * s ^ 10 - 20 * s ^ 9 + 172 * s ^ 8 - 836 * s ^ 7
              + 2540 * s ^ 6 - 5024 * s ^ 5 + 6464 * s ^ 4 - 5104 * s ^ 3 + 2016 * s ^ 2
              - 64 * s - 64) * hs
        _ = (4 * (1 - (⅟(2 : F)) ^ 2 * s)) * (2 - 2 * s + s ^ 2) ^ 2 *
              (4 * (2 - 3 * ⅟(2 : F) * s + (⅟(2 : F)) ^ 2 * s ^ 2)) ^ 3 * s ^ 2 := by rw [hBi, hSi]
        _ = _ := by ring

/-- **The `μ` class is a Bloch class.** -/
theorem muClass_mem_blochGroup {s : F} (hs : s ^ 3 - 6 * s ^ 2 + 8 * s - 4 = 0) :
    nahmClass (muSolution hs) ∈ BlochGroup F :=
  nahmClass_mem_blochGroup muNahm_isSymm _

/-- The `μ` cubic has polynomial discriminant `−176 = −2⁴ · 11`
(`b²c² − 4c³ − 4b³d − 27d² + 18bcd` at `(b, c, d) = (−6, 8, −4)`). -/
theorem mu_cubic_discriminant :
    (-6 : ℤ) ^ 2 * 8 ^ 2 - 4 * 8 ^ 3 - 4 * (-6) ^ 3 * (-4) - 27 * (-4) ^ 2
      + 18 * (-6) * 8 * (-4) = -176 := by norm_num

end

end QOU.Archimedean.LeptonBundleNahm
