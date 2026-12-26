import QOU.BringsSurface.BringDiscreteSunset
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

/-!
# The Bring vertex graph is Ramanujan, and its Ihara factors satisfy the graph Riemann hypothesis

Let `Γ` be the vertex graph of the Bring map `{5,4}` (30 vertices, degree 4, 60 edges), with
adjacency `A = 4 I − Δ`, where `Δ = lapM` is the Laplacian of `BringDiscreteSunset.lean`.

## Results

* **Annihilator** (`adj_annihilator`). With `Q(t) = (t − 2) t (t + 1)(t + 2)(t + 3)`,
  `Q(A) = 56 J`, where `J` is the all-ones matrix. Since `Q(4) = 1680 = 56 · 30`, this says that
  `Q(A)` is `Q(4)` times the projector `J / 30` onto constants. It is checked by `decide +kernel`.
* **Spectrum off the constants** (`eigen_mean_zero`). Every real eigenvector `v` of `A` with
  `Σ v = 0` has eigenvalue `μ ∈ {2, 0, −1, −2, −3}`.
* **Simple top eigenvalue** (`eigen_four_const`). Every eigenvector for `μ = 4` is constant.
  This means `Γ` is connected.
* **Ramanujan** (`ramanujan`). Every nontrivial eigenvalue satisfies `μ² ≤ 9 < 12 = (2r)²`,
  where `r > 0` and `r² = q`. So `Γ` is a Ramanujan graph in the sense of Lubotzky–Phillips–Sarnak
  (Combinatorica 8 (1988) 261–277), with `q + 1 = 4`.
* **Riemann hypothesis for each Ihara factor** (`ihara_factor_rh`, `ihara_rh`). For real `μ`
  with `μ² < 12`, every complex root of `1 − μ u + 3 u²` has `|u|² = 1/3`. Combining this with
  `ramanujan`, every factor that a nontrivial eigenvalue contributes has its zeros on the circle
  `|u| = r⁻¹`.
* **Closed non-backtracking walks** (`walk_one` … `walk_five`, `ihara_predicted_values`). The
  counts `N_1, …, N_5 = 0, 0, 0, 0, 240` (girth 5, `π(5) = 48`) agree with the Ihara–Bass
  expansion computed from the spectrum, which also gives `N_6 = 1080` (`π(6) = 180`).

## What is cited

The link from these factors to the Ihara zeta function is the Ihara–Bass determinant formula,
`ζ_Γ(u)⁻¹ = (1 − u²)^{|E| − |V|} det(I − A u + 3 u² I)` for a 4-regular graph (Ihara,
J. Math. Soc. Japan 18 (1966) 219–235; Bass, Int. J. Math. 3 (1992) 717–797). It is cited, not
proved here. By that formula and the spectrum `{4¹, 2¹¹, 0⁵, (−1)⁴, (−2)⁵, (−3)⁴}`,
`ζ_Γ(u)⁻¹ = (1 − u²)³⁰ (1 − 4u + 3u²)(1 − 2u + 3u²)¹¹(1 + 3u²)⁵(1 + u + 3u²)⁴(1 + 2u + 3u²)⁵
(1 + 3u + 3u²)⁴`. The statements proved here are the eigenvalue statements and the root-location
lemma. No empirical value enters.
-/

namespace QOU.Brings.GraphRamanujan

open QOU.Brings.DiscreteSunset Matrix

set_option maxRecDepth 100000

/-- The adjacency matrix `A = 4 I − Δ` of the Bring vertex graph, as a list matrix. -/
def adjL : List (List ℤ) := addM (eyeM 4) (smulM (-1) lapM)

/-- `A + c I`. -/
def shiftL (c : ℤ) : List (List ℤ) := addM adjL (eyeM c)

/-- `Q(A) = (A − 2) A (A + 1)(A + 2)(A + 3)`. -/
def qAL : List (List ℤ) :=
  mulM (shiftL (-2)) (mulM adjL (mulM (shiftL 1) (mulM (shiftL 2) (shiftL 3))))

/-- **The annihilator.** `Q(A) = 56 J`, that is, `Q(4)` times the projector `J/30` onto
constants. -/
theorem adj_annihilator : qAL = ofFn (fun _ _ => 56) := by decide +kernel

/-! ## The matrix form

The same identity for `Matrix (Fin 30) (Fin 30) ℤ`, one product at a time. The intermediate
products are stored as integer tables, so that each `decide` evaluates a single product. -/

/-- A list matrix as a `Matrix (Fin 30) (Fin 30) ℤ`. -/
def listMat (L : List (List ℤ)) : Matrix (Fin 30) (Fin 30) ℤ := Matrix.of fun i j => entry L i j

/-- The adjacency matrix of the Bring vertex graph. -/
def A : Matrix (Fin 30) (Fin 30) ℤ := listMat adjL

/-- `(A + 2)(A + 3)`. -/
def m1L : List (List ℤ) :=
  [[10, 0, 0, 0, 0, 0, 5, 0, 0, 1, 1, 1, 1, 1, 0, 5, 1, 0, 1, 0, 1, 1, 5, 0, 5, 0, 0, 1, 1, 1],
   [0, 10, 0, 0, 0, 0, 0, 5, 1, 1, 0, 1, 1, 1, 1, 0, 0, 5, 5, 0, 0, 1, 1, 1, 1, 0, 1, 1, 5, 0],
   [0, 0, 10, 0, 0, 0, 0, 1, 5, 0, 1, 1, 1, 0, 1, 1, 5, 0, 1, 1, 0, 5, 1, 0, 0, 5, 1, 1, 0, 1],
   [0, 0, 0, 10, 0, 0, 1, 1, 0, 5, 1, 0, 5, 0, 0, 1, 1, 1, 1, 1, 1, 0, 0, 5, 0, 1, 5, 0, 1, 1],
   [0, 0, 0, 0, 10, 0, 1, 0, 1, 1, 5, 0, 0, 1, 5, 0, 1, 1, 0, 5, 1, 1, 0, 1, 1, 1, 0, 5, 1, 0],
   [0, 0, 0, 0, 0, 10, 1, 1, 1, 0, 0, 5, 0, 5, 1, 1, 0, 1, 0, 1, 5, 0, 1, 1, 1, 1, 1, 0, 0, 5],
   [5, 0, 0, 1, 1, 1, 10, 0, 0, 0, 0, 0, 5, 0, 1, 1, 0, 1, 1, 0, 5, 1, 1, 0, 1, 1, 1, 5, 0, 0],
   [0, 5, 1, 1, 0, 1, 0, 10, 0, 0, 0, 0, 0, 5, 0, 1, 1, 1, 1, 1, 1, 5, 0, 0, 1, 0, 5, 1, 1, 0],
   [0, 1, 5, 0, 1, 1, 0, 0, 10, 0, 0, 0, 1, 0, 5, 1, 1, 0, 5, 0, 1, 1, 0, 1, 1, 1, 0, 0, 1, 5],
   [1, 1, 0, 5, 1, 0, 0, 0, 0, 10, 0, 0, 1, 1, 1, 5, 0, 0, 0, 5, 0, 1, 1, 1, 0, 1, 1, 0, 5, 1],
   [1, 0, 1, 1, 5, 0, 0, 0, 0, 0, 10, 0, 0, 1, 1, 0, 5, 1, 1, 1, 0, 0, 1, 5, 5, 0, 1, 1, 0, 1],
   [1, 1, 1, 0, 0, 5, 0, 0, 0, 0, 0, 10, 1, 1, 0, 0, 1, 5, 0, 1, 1, 0, 5, 1, 0, 5, 0, 1, 1, 1],
   [1, 1, 1, 5, 0, 0, 5, 0, 1, 1, 0, 1, 10, 0, 0, 0, 0, 0, 5, 1, 1, 0, 0, 1, 1, 5, 1, 1, 0, 0],
   [1, 1, 0, 0, 1, 5, 0, 5, 0, 1, 1, 1, 0, 10, 0, 0, 0, 0, 1, 5, 1, 1, 0, 0, 5, 1, 1, 0, 0, 1],
   [0, 1, 1, 0, 5, 1, 1, 0, 5, 1, 1, 0, 0, 0, 10, 0, 0, 0, 1, 1, 5, 0, 1, 0, 0, 0, 1, 1, 5, 1],
   [5, 0, 1, 1, 0, 1, 1, 1, 1, 5, 0, 0, 0, 0, 0, 10, 0, 0, 0, 1, 0, 5, 1, 1, 1, 0, 0, 1, 1, 5],
   [1, 0, 5, 1, 1, 0, 0, 1, 1, 0, 5, 1, 0, 0, 0, 0, 10, 0, 0, 0, 1, 1, 5, 1, 1, 1, 5, 0, 1, 0],
   [0, 5, 0, 1, 1, 1, 1, 1, 0, 0, 1, 5, 0, 0, 0, 0, 0, 10, 1, 0, 0, 1, 1, 5, 0, 1, 0, 5, 1, 1],
   [1, 5, 1, 1, 0, 0, 1, 1, 5, 0, 1, 0, 5, 1, 1, 0, 0, 1, 10, 0, 0, 0, 0, 0, 5, 1, 0, 0, 1, 1],
   [0, 0, 1, 1, 5, 1, 0, 1, 0, 5, 1, 1, 1, 5, 1, 1, 0, 0, 0, 10, 0, 0, 0, 0, 1, 5, 0, 1, 1, 0],
   [1, 0, 0, 1, 1, 5, 5, 1, 1, 0, 0, 1, 1, 1, 5, 0, 1, 0, 0, 0, 10, 0, 0, 0, 0, 0, 5, 1, 1, 1],
   [1, 1, 5, 0, 1, 0, 1, 5, 1, 1, 0, 0, 0, 1, 0, 5, 1, 1, 0, 0, 0, 10, 0, 0, 0, 1, 1, 5, 0, 1],
   [5, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 5, 0, 0, 1, 1, 5, 1, 0, 0, 0, 0, 10, 0, 1, 1, 1, 0, 5, 0],
   [0, 1, 0, 5, 1, 1, 0, 0, 1, 1, 5, 1, 1, 0, 0, 1, 1, 5, 0, 0, 0, 0, 0, 10, 1, 0, 1, 1, 0, 5],
   [5, 1, 0, 0, 1, 1, 1, 1, 1, 0, 5, 0, 1, 5, 0, 1, 1, 0, 5, 1, 0, 0, 1, 1, 10, 0, 0, 0, 0, 0],
   [0, 0, 5, 1, 1, 1, 1, 0, 1, 1, 0, 5, 5, 1, 0, 0, 1, 1, 1, 5, 0, 1, 1, 0, 0, 10, 0, 0, 0, 0],
   [0, 1, 1, 5, 0, 1, 1, 5, 0, 1, 1, 0, 1, 1, 1, 0, 5, 0, 0, 0, 5, 1, 1, 1, 0, 0, 10, 0, 0, 0],
   [1, 1, 1, 0, 5, 0, 5, 1, 0, 0, 1, 1, 1, 0, 1, 1, 0, 5, 0, 1, 1, 5, 0, 1, 0, 0, 0, 10, 0, 0],
   [1, 5, 0, 1, 1, 0, 0, 1, 1, 5, 0, 1, 0, 0, 5, 1, 1, 1, 1, 1, 1, 0, 5, 0, 0, 0, 0, 0, 10, 0],
   [1, 0, 1, 1, 0, 5, 0, 0, 5, 1, 1, 1, 0, 1, 1, 5, 0, 1, 1, 0, 1, 1, 0, 5, 0, 0, 0, 0, 0, 10]]

/-- `(A + 1)(A + 2)(A + 3)`. -/
def m2L : List (List ℤ) :=
  [[30, 2, 2, 2, 2, 4, 18, 2, 2, 7, 7, 6, 7, 6, 2, 18, 7, 2, 7, 2, 6, 7, 18, 2, 18, 2, 2, 7, 7, 6],
   [2, 30, 2, 4, 2, 2, 2, 18, 7, 6, 2, 7, 6, 7, 7, 2, 2, 18, 18, 2, 2, 7, 7, 6, 7, 2, 6, 7, 18, 2],
   [2, 2, 30, 2, 4, 2, 2, 7, 18, 2, 6, 7, 7, 2, 6, 7, 18, 2, 7, 6, 2, 18, 7, 2, 2, 18, 7, 6, 2, 7],
   [2, 4, 2, 30, 2, 2, 7, 6, 2, 18, 7, 2, 18, 2, 2, 7, 7, 6, 6, 7, 7, 2, 2, 18, 2, 7, 18, 2, 6, 7],
   [2, 2, 4, 2, 30, 2, 7, 2, 6, 7, 18, 2, 2, 7, 18, 2, 6, 7, 2, 18, 7, 6, 2, 7, 7, 6, 2, 18, 7, 2],
   [4, 2, 2, 2, 2, 30, 6, 7, 7, 2, 2, 18, 2, 18, 7, 6, 2, 7, 2, 7, 18, 2, 6, 7, 6, 7, 7, 2, 2, 18],
   [18, 2, 2, 7, 7, 6, 30, 2, 2, 2, 2, 4, 18, 2, 7, 7, 2, 6, 7, 2, 18, 7, 6, 2, 7, 6, 7, 18, 2, 2],
   [2, 18, 7, 6, 2, 7, 2, 30, 2, 4, 2, 2, 2, 18, 2, 6, 7, 7, 7, 6, 7, 18, 2, 2, 7, 2, 18, 7, 6, 2],
   [2, 7, 18, 2, 6, 7, 2, 2, 30, 2, 4, 2, 7, 2, 18, 7, 6, 2, 18, 2, 7, 7, 2, 6, 6, 7, 2, 2, 7, 18],
   [7, 6, 2, 18, 7, 2, 2, 4, 2, 30, 2, 2, 7, 6, 7, 18, 2, 2, 2, 18, 2, 6, 7, 7, 2, 7, 6, 2, 18, 7],
   [7, 2, 6, 7, 18, 2, 2, 2, 4, 2, 30, 2, 2, 7, 6, 2, 18, 7, 6, 7, 2, 2, 7, 18, 18, 2, 7, 7, 2, 6],
   [6, 7, 7, 2, 2, 18, 4, 2, 2, 2, 2, 30, 6, 7, 2, 2, 7, 18, 2, 7, 6, 2, 18, 7, 2, 18, 2, 6, 7, 7],
   [7, 6, 7, 18, 2, 2, 18, 2, 7, 7, 2, 6, 30, 2, 2, 2, 2, 4, 18, 7, 7, 2, 2, 6, 7, 18, 7, 6, 2, 2],
   [6, 7, 2, 2, 7, 18, 2, 18, 2, 6, 7, 7, 2, 30, 2, 4, 2, 2, 7, 18, 7, 6, 2, 2, 18, 7, 7, 2, 2, 6],
   [2, 7, 6, 2, 18, 7, 7, 2, 18, 7, 6, 2, 2, 2, 30, 2, 4, 2, 7, 7, 18, 2, 6, 2, 2, 2, 6, 7, 18, 7],
   [18, 2, 7, 7, 2, 6, 7, 6, 7, 18, 2, 2, 2, 4, 2, 30, 2, 2, 2, 6, 2, 18, 7, 7, 6, 2, 2, 7, 7, 18],
   [7, 2, 18, 7, 6, 2, 2, 7, 6, 2, 18, 7, 2, 2, 4, 2, 30, 2, 2, 2, 6, 7, 18, 7, 7, 7, 18, 2, 6, 2],
   [2, 18, 2, 6, 7, 7, 6, 7, 2, 2, 7, 18, 4, 2, 2, 2, 2, 30, 6, 2, 2, 7, 7, 18, 2, 6, 2, 18, 7, 7],
   [7, 18, 7, 6, 2, 2, 7, 7, 18, 2, 6, 2, 18, 7, 7, 2, 2, 6, 30, 2, 2, 2, 2, 4, 18, 7, 2, 2, 7, 6],
   [2, 2, 6, 7, 18, 7, 2, 6, 2, 18, 7, 7, 7, 18, 7, 6, 2, 2, 2, 30, 2, 4, 2, 2, 7, 18, 2, 6, 7, 2],
   [6, 2, 2, 7, 7, 18, 18, 7, 7, 2, 2, 6, 7, 7, 18, 2, 6, 2, 2, 2, 30, 2, 4, 2, 2, 2, 18, 7, 6, 7],
   [7, 7, 18, 2, 6, 2, 7, 18, 7, 6, 2, 2, 2, 6, 2, 18, 7, 7, 2, 4, 2, 30, 2, 2, 2, 6, 7, 18, 2, 7],
   [18, 7, 7, 2, 2, 6, 6, 2, 2, 7, 7, 18, 2, 2, 6, 7, 18, 7, 2, 2, 4, 2, 30, 2, 7, 7, 6, 2, 18, 2],
   [2, 6, 2, 18, 7, 7, 2, 2, 6, 7, 18, 7, 6, 2, 2, 7, 7, 18, 4, 2, 2, 2, 2, 30, 6, 2, 7, 7, 2, 18],
   [18, 7, 2, 2, 7, 6, 7, 7, 6, 2, 18, 2, 7, 18, 2, 6, 7, 2, 18, 7, 2, 2, 7, 6, 30, 2, 2, 2, 2, 4],
   [2, 2, 18, 7, 6, 7, 6, 2, 7, 7, 2, 18, 18, 7, 2, 2, 7, 6, 7, 18, 2, 6, 7, 2, 2, 30, 2, 4, 2, 2],
   [2, 6, 7, 18, 2, 7, 7, 18, 2, 6, 7, 2, 7, 7, 6, 2, 18, 2, 2, 2, 18, 7, 6, 7, 2, 2, 30, 2, 4, 2],
   [7, 7, 6, 2, 18, 2, 18, 7, 2, 2, 7, 6, 6, 2, 7, 7, 2, 18, 2, 6, 7, 18, 2, 7, 2, 4, 2, 30, 2, 2],
   [7, 18, 2, 6, 7, 2, 2, 6, 7, 18, 2, 7, 2, 2, 18, 7, 6, 7, 7, 7, 6, 2, 18, 2, 2, 2, 4, 2, 30, 2],
   [6, 2, 7, 7, 2, 18, 2, 2, 18, 7, 6, 7, 2, 6, 7, 18, 2, 7, 6, 2, 7, 7, 2, 18, 4, 2, 2, 2, 2, 30]]

/-- `A (A + 1)(A + 2)(A + 3)`. -/
def m3L : List (List ℤ) :=
  [[72, 18, 18, 18, 18, 24, 50, 17, 17, 29, 29, 26, 29, 26, 17, 50, 29, 17, 29, 17, 26, 29, 50, 17, 50, 17, 17, 29, 29, 26],
   [18, 72, 18, 24, 18, 18, 17, 50, 29, 26, 17, 29, 26, 29, 29, 17, 17, 50, 50, 17, 17, 29, 29, 26, 29, 17, 26, 29, 50, 17],
   [18, 18, 72, 18, 24, 18, 17, 29, 50, 17, 26, 29, 29, 17, 26, 29, 50, 17, 29, 26, 17, 50, 29, 17, 17, 50, 29, 26, 17, 29],
   [18, 24, 18, 72, 18, 18, 29, 26, 17, 50, 29, 17, 50, 17, 17, 29, 29, 26, 26, 29, 29, 17, 17, 50, 17, 29, 50, 17, 26, 29],
   [18, 18, 24, 18, 72, 18, 29, 17, 26, 29, 50, 17, 17, 29, 50, 17, 26, 29, 17, 50, 29, 26, 17, 29, 29, 26, 17, 50, 29, 17],
   [24, 18, 18, 18, 18, 72, 26, 29, 29, 17, 17, 50, 17, 50, 29, 26, 17, 29, 17, 29, 50, 17, 26, 29, 26, 29, 29, 17, 17, 50],
   [50, 17, 17, 29, 29, 26, 72, 18, 18, 18, 18, 24, 50, 17, 29, 29, 17, 26, 29, 17, 50, 29, 26, 17, 29, 26, 29, 50, 17, 17],
   [17, 50, 29, 26, 17, 29, 18, 72, 18, 24, 18, 18, 17, 50, 17, 26, 29, 29, 29, 26, 29, 50, 17, 17, 29, 17, 50, 29, 26, 17],
   [17, 29, 50, 17, 26, 29, 18, 18, 72, 18, 24, 18, 29, 17, 50, 29, 26, 17, 50, 17, 29, 29, 17, 26, 26, 29, 17, 17, 29, 50],
   [29, 26, 17, 50, 29, 17, 18, 24, 18, 72, 18, 18, 29, 26, 29, 50, 17, 17, 17, 50, 17, 26, 29, 29, 17, 29, 26, 17, 50, 29],
   [29, 17, 26, 29, 50, 17, 18, 18, 24, 18, 72, 18, 17, 29, 26, 17, 50, 29, 26, 29, 17, 17, 29, 50, 50, 17, 29, 29, 17, 26],
   [26, 29, 29, 17, 17, 50, 24, 18, 18, 18, 18, 72, 26, 29, 17, 17, 29, 50, 17, 29, 26, 17, 50, 29, 17, 50, 17, 26, 29, 29],
   [29, 26, 29, 50, 17, 17, 50, 17, 29, 29, 17, 26, 72, 18, 18, 18, 18, 24, 50, 29, 29, 17, 17, 26, 29, 50, 29, 26, 17, 17],
   [26, 29, 17, 17, 29, 50, 17, 50, 17, 26, 29, 29, 18, 72, 18, 24, 18, 18, 29, 50, 29, 26, 17, 17, 50, 29, 29, 17, 17, 26],
   [17, 29, 26, 17, 50, 29, 29, 17, 50, 29, 26, 17, 18, 18, 72, 18, 24, 18, 29, 29, 50, 17, 26, 17, 17, 17, 26, 29, 50, 29],
   [50, 17, 29, 29, 17, 26, 29, 26, 29, 50, 17, 17, 18, 24, 18, 72, 18, 18, 17, 26, 17, 50, 29, 29, 26, 17, 17, 29, 29, 50],
   [29, 17, 50, 29, 26, 17, 17, 29, 26, 17, 50, 29, 18, 18, 24, 18, 72, 18, 17, 17, 26, 29, 50, 29, 29, 29, 50, 17, 26, 17],
   [17, 50, 17, 26, 29, 29, 26, 29, 17, 17, 29, 50, 24, 18, 18, 18, 18, 72, 26, 17, 17, 29, 29, 50, 17, 26, 17, 50, 29, 29],
   [29, 50, 29, 26, 17, 17, 29, 29, 50, 17, 26, 17, 50, 29, 29, 17, 17, 26, 72, 18, 18, 18, 18, 24, 50, 29, 17, 17, 29, 26],
   [17, 17, 26, 29, 50, 29, 17, 26, 17, 50, 29, 29, 29, 50, 29, 26, 17, 17, 18, 72, 18, 24, 18, 18, 29, 50, 17, 26, 29, 17],
   [26, 17, 17, 29, 29, 50, 50, 29, 29, 17, 17, 26, 29, 29, 50, 17, 26, 17, 18, 18, 72, 18, 24, 18, 17, 17, 50, 29, 26, 29],
   [29, 29, 50, 17, 26, 17, 29, 50, 29, 26, 17, 17, 17, 26, 17, 50, 29, 29, 18, 24, 18, 72, 18, 18, 17, 26, 29, 50, 17, 29],
   [50, 29, 29, 17, 17, 26, 26, 17, 17, 29, 29, 50, 17, 17, 26, 29, 50, 29, 18, 18, 24, 18, 72, 18, 29, 29, 26, 17, 50, 17],
   [17, 26, 17, 50, 29, 29, 17, 17, 26, 29, 50, 29, 26, 17, 17, 29, 29, 50, 24, 18, 18, 18, 18, 72, 26, 17, 29, 29, 17, 50],
   [50, 29, 17, 17, 29, 26, 29, 29, 26, 17, 50, 17, 29, 50, 17, 26, 29, 17, 50, 29, 17, 17, 29, 26, 72, 18, 18, 18, 18, 24],
   [17, 17, 50, 29, 26, 29, 26, 17, 29, 29, 17, 50, 50, 29, 17, 17, 29, 26, 29, 50, 17, 26, 29, 17, 18, 72, 18, 24, 18, 18],
   [17, 26, 29, 50, 17, 29, 29, 50, 17, 26, 29, 17, 29, 29, 26, 17, 50, 17, 17, 17, 50, 29, 26, 29, 18, 18, 72, 18, 24, 18],
   [29, 29, 26, 17, 50, 17, 50, 29, 17, 17, 29, 26, 26, 17, 29, 29, 17, 50, 17, 26, 29, 50, 17, 29, 18, 24, 18, 72, 18, 18],
   [29, 50, 17, 26, 29, 17, 17, 26, 29, 50, 17, 29, 17, 17, 50, 29, 26, 29, 29, 29, 26, 17, 50, 17, 18, 18, 24, 18, 72, 18],
   [26, 17, 29, 29, 17, 50, 17, 17, 50, 29, 26, 29, 17, 26, 29, 50, 17, 29, 26, 17, 29, 29, 17, 50, 24, 18, 18, 18, 18, 72]]

theorem A_symm : A.transpose = A := by decide +kernel

theorem shift_eq (c : ℤ) (hc : c = -2 ∨ c = 1 ∨ c = 2 ∨ c = 3) :
    listMat (shiftL c) = A + c • (1 : Matrix (Fin 30) (Fin 30) ℤ) := by
  rcases hc with rfl | rfl | rfl | rfl <;> decide +kernel

theorem prod1 : listMat (shiftL 2) * listMat (shiftL 3) = listMat m1L := by decide +kernel
theorem prod2 : listMat (shiftL 1) * listMat m1L = listMat m2L := by decide +kernel
theorem prod3 : A * listMat m2L = listMat m3L := by decide +kernel
theorem prod4 : listMat (shiftL (-2)) * listMat m3L = Matrix.of fun _ _ => 56 := by
  decide +kernel

variable {v : Fin 30 → ℝ} {μ : ℝ}

/-- Cast an integer matrix to `ℝ`. -/
def toR (M : Matrix (Fin 30) (Fin 30) ℤ) : Matrix (Fin 30) (Fin 30) ℝ :=
  (Int.castRingHom ℝ).mapMatrix M

theorem toR_mul (M N : Matrix (Fin 30) (Fin 30) ℤ) : toR (M * N) = toR M * toR N :=
  map_mul _ M N

theorem toR_add (M N : Matrix (Fin 30) (Fin 30) ℤ) : toR (M + N) = toR M + toR N :=
  map_add _ M N

theorem toR_smul_one (c : ℤ) :
    toR (c • (1 : Matrix (Fin 30) (Fin 30) ℤ)) = (c : ℝ) • (1 : Matrix (Fin 30) (Fin 30) ℝ) := by
  ext i j
  simp only [toR, RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.smul_apply, Matrix.one_apply,
    smul_eq_mul]
  split_ifs <;> simp

theorem shift_mulVec (h : toR A *ᵥ v = μ • v) (c : ℤ) (hc : c = -2 ∨ c = 1 ∨ c = 2 ∨ c = 3) :
    toR (listMat (shiftL c)) *ᵥ v = (μ + c) • v := by
  rw [shift_eq c hc, toR_add, Matrix.add_mulVec, h, toR_smul_one, Matrix.smul_mulVec,
    Matrix.one_mulVec, add_smul]

/-- The key identity: `Q(μ) v = 56 (Σ v) 𝟙` for an eigenvector `v`. -/
theorem key (h : toR A *ᵥ v = μ • v) (i : Fin 30) :
    ((μ - 2) * (μ * ((μ + 1) * ((μ + 2) * (μ + 3))))) * v i = 56 * ∑ j, v j := by
  have e1 : toR (listMat m1L) *ᵥ v = ((μ + 2) * (μ + 3)) • v := by
    rw [← prod1, toR_mul, ← Matrix.mulVec_mulVec, shift_mulVec h 3 (by norm_num),
      Matrix.mulVec_smul, shift_mulVec h 2 (by norm_num), smul_smul]
    push_cast; ring_nf
  have e2 : toR (listMat m2L) *ᵥ v = ((μ + 1) * ((μ + 2) * (μ + 3))) • v := by
    rw [← prod2, toR_mul, ← Matrix.mulVec_mulVec, e1, Matrix.mulVec_smul,
      shift_mulVec h 1 (by norm_num), smul_smul]
    push_cast; ring_nf
  have e3 : toR (listMat m3L) *ᵥ v = (μ * ((μ + 1) * ((μ + 2) * (μ + 3)))) • v := by
    rw [← prod3, toR_mul, ← Matrix.mulVec_mulVec, e2, Matrix.mulVec_smul, h, smul_smul]
    ring_nf
  have e4 := congrFun (show toR (Matrix.of fun _ _ => (56 : ℤ)) *ᵥ v =
      ((μ - 2) * (μ * ((μ + 1) * ((μ + 2) * (μ + 3))))) • v by
    rw [← prod4, toR_mul, ← Matrix.mulVec_mulVec, e3, Matrix.mulVec_smul,
      shift_mulVec h (-2) (by norm_num), smul_smul]
    push_cast; ring_nf) i
  simp only [toR, Matrix.mulVec, dotProduct, RingHom.mapMatrix_apply, Matrix.map_apply,
    Matrix.of_apply, Pi.smul_apply, smul_eq_mul] at e4
  rw [← e4]
  simp [Finset.mul_sum]

/-- **Spectrum off the constants.** A real eigenvector of `A` with zero sum has eigenvalue
in `{2, 0, −1, −2, −3}`. -/
theorem eigen_mean_zero (h : toR A *ᵥ v = μ • v) (hv : v ≠ 0)
    (hsum : ∑ j, v j = 0) :
    μ = 2 ∨ μ = 0 ∨ μ = -1 ∨ μ = -2 ∨ μ = -3 := by
  obtain ⟨i, hi⟩ : ∃ i, v i ≠ 0 := by
    by_contra hc; push_neg at hc; exact hv (funext hc)
  have hk := key h i
  rw [hsum, mul_zero] at hk
  have hq : (μ - 2) * (μ * ((μ + 1) * ((μ + 2) * (μ + 3)))) = 0 :=
    (mul_eq_zero.mp hk).resolve_right hi
  rcases mul_eq_zero.mp hq with h2 | hq
  · left; linarith
  rcases mul_eq_zero.mp hq with h0 | hq
  · right; left; exact h0
  rcases mul_eq_zero.mp hq with h1 | hq
  · right; right; left; linarith
  rcases mul_eq_zero.mp hq with h2 | h3
  · right; right; right; left; linarith
  · right; right; right; right; linarith

/-- **The top eigenvalue is simple.** Every eigenvector of `A` for `μ = 4` is constant, so the
graph is connected. -/
theorem eigen_four_const (h : toR A *ᵥ v = (4 : ℝ) • v) (i j : Fin 30) :
    v i = v j := by
  have hi := key h i
  have hj := key h j
  norm_num at hi hj
  linarith

/-- **Ramanujan.** Every eigenvalue of `A` on a zero-sum eigenvector satisfies `μ² ≤ 9`, and
`9 < 12 = (2r)²`, where `r > 0` and `r² = q = 4 − 1`. -/
theorem ramanujan (h : toR A *ᵥ v = μ • v) (hv : v ≠ 0)
    (hsum : ∑ j, v j = 0) : μ ^ 2 ≤ 9 ∧ (9 : ℝ) < 12 := by
  refine ⟨?_, by norm_num⟩
  rcases eigen_mean_zero h hv hsum with rfl | rfl | rfl | rfl | rfl <;> norm_num

/-- **The Riemann hypothesis for one Ihara factor.** If `μ` is real with `μ² < 12`, every
complex root of `1 − μ u + 3 u²` has `|u|² = 1/3`. -/
theorem ihara_factor_rh (μ : ℝ) (hμ : μ ^ 2 < 12) (u : ℂ)
    (hu : 1 - (μ : ℂ) * u + 3 * u ^ 2 = 0) : Complex.normSq u = 1 / 3 := by
  have hre := congrArg Complex.re hu
  have him := congrArg Complex.im hu
  simp [pow_two, Complex.mul_re, Complex.mul_im] at hre him
  -- `him : -(μ * u.im) + 3 * (u.re * u.im + u.im * u.re) = 0`, so `u.im (6 u.re − μ) = 0`.
  have hb : u.im ≠ 0 := by
    intro hb0
    rw [hb0] at hre
    nlinarith [sq_nonneg (6 * u.re - μ)]
  have ha : 6 * u.re = μ := by
    have : u.im * (6 * u.re - μ) = 0 := by linarith
    have := (mul_eq_zero.mp this).resolve_left hb
    linarith
  rw [Complex.normSq_apply]
  have hre' : 1 - μ * u.re + 3 * (u.re * u.re - u.im * u.im) = 0 := by linarith
  linear_combination (-1 / 3 : ℝ) * hre' + (u.re / 3) * ha

/-- **The graph Riemann hypothesis for the Bring vertex graph**, eigenvalue form. For every
zero-sum eigenvector of `A` with eigenvalue `μ`, every root of the Ihara factor
`1 − μ u + 3 u²` lies on `|u|² = 1/3`. -/
theorem ihara_rh (h : toR A *ᵥ v = μ • v) (hv : v ≠ 0)
    (hsum : ∑ j, v j = 0) (u : ℂ) (hu : 1 - (μ : ℂ) * u + 3 * u ^ 2 = 0) :
    Complex.normSq u = 1 / 3 :=
  ihara_factor_rh μ (by nlinarith [(ramanujan h hv hsum).1]) u hu

/-! ## Closed non-backtracking walks, checked against the Ihara–Bass expansion

A dart is a pair `(i, k)` with `i < 30`, `k < 4`: the edge from `i` to `nbr i k`. Dart `(j, l)`
follows `(i, k)` when `j = nbr i k` and `nbr j l ≠ i` (no backtracking). `N_m` counts closed
cycles of `m` darts, each following the previous one and the first following the last. That is
the trace of the `m`-th power of the Hashimoto edge operator.

Taking `u d/du log` of the Ihara–Bass formula gives
`N_m = Σ_μ s_m(μ) + 60·[m even]`, where `s_m(μ) = α^m + β^m` for the reciprocal roots of
`1 − μ u + 3 u²`, so `s_0 = 2`, `s_1 = μ`, `s_{m+2} = μ s_{m+1} − 3 s_m`. Both sides are
computed below, the left side from the graph and the right side from the spectrum, and they
agree for `m ≤ 5`. -/

/-- The darts following `(i, k)`. -/
def nextDarts (d : ℕ × ℕ) : List (ℕ × ℕ) :=
  let j := nbr d.1 d.2
  ((List.range 4).filter fun l => nbr j l ≠ d.1).map fun l => (j, l)

/-- Walks of `m` more darts from `cur` that close up at `start`. -/
def closingWalks (start : ℕ × ℕ) : ℕ → ℕ × ℕ → ℕ
  | 0, cur => if cur = start then 1 else 0
  | m + 1, cur => ((nextDarts cur).map (closingWalks start m)).sum

/-- `N_m`, the number of closed non-backtracking dart cycles of length `m`. -/
def walkCount (m : ℕ) : ℕ :=
  ((idx.flatMap fun i => (List.range 4).map fun k => (i, k)).map fun d =>
    if m = 0 then 1 else ((nextDarts d).map (closingWalks d (m - 1))).sum).sum

/-- The power sums `s_m(μ)` of the reciprocal roots of `1 − μ u + 3 u²`. -/
def sPow (μ : ℤ) : ℕ → ℤ
  | 0 => 2
  | 1 => μ
  | m + 2 => μ * sPow μ (m + 1) - 3 * sPow μ m

/-- The spectrum of `A` with multiplicities: `4¹, 2¹¹, 0⁵, (−1)⁴, (−2)⁵, (−3)⁴`. -/
def adjSpec : List (ℤ × ℕ) := [(4, 1), (2, 11), (0, 5), (-1, 4), (-2, 5), (-3, 4)]

/-- `N_m` as the Ihara–Bass expansion predicts it from the spectrum. -/
def iharaPredicted (m : ℕ) : ℤ :=
  (adjSpec.map fun p => (p.2 : ℤ) * sPow p.1 m).sum + if m % 2 = 0 then 60 else 0

/-- **The walk counts** `N_1, …, N_5 = 0, 0, 0, 0, 240`. So the girth is `5`, and
`π(5) = 240/5 = 48` primitive cycle classes: the 24 pentagons, each with both orientations. -/
theorem walk_one : walkCount 1 = 0 := by decide +kernel
theorem walk_two : walkCount 2 = 0 := by decide +kernel
theorem walk_three : walkCount 3 = 0 := by decide +kernel
theorem walk_four : walkCount 4 = 0 := by decide +kernel
theorem walk_five : walkCount 5 = 240 := by decide +kernel

/-- **The Ihara–Bass expansion from the spectrum**, `m = 1, …, 6`: `0, 0, 0, 0, 240, 1080`. For
`m ≤ 5` it agrees with the walk counts above. `N_6 = 1080` (so `π(6) = 180`) is checked by
enumeration in `computations/probes/bring_graph_spectra/`, not here: a kernel enumeration of the
`120 · 3⁵` closed six-dart walks is too heavy for `decide`. -/
theorem ihara_predicted_values :
    (List.range 6).map (fun m => iharaPredicted (m + 1)) = [0, 0, 0, 0, 240, 1080] := by
  decide +kernel

end QOU.Brings.GraphRamanujan
