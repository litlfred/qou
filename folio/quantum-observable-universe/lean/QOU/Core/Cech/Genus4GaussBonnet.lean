import MathlibExt.CechGenus4Degree

/-!
# Discrete Gauss–Bonnet on the 19-vertex genus-4 triangulation

Finite data on the genus-4 surface triangulation `face4` (19 vertices, 75 edges, 50
oriented faces): vertex link degrees `vertDeg u ∈ {6, 10, 18}`, cyclic link ranks,
opposite vertices, adjacency, the scaled-by-90 edge holonomy `edgeBase90` and vertex
cone defect `coneDefect90 u = 90 (1/d_u − 1/6)`, and the face values `faceChernInt`.

* `face_gauss_bonnet_90`: on every face, the edge-holonomy coboundary plus the three
  cone defects is `90 · faceChernInt f`.
* `sum_faceChernInt`: `Σ_f faceChernInt f = −6`.
* `sum_coneDefect90_eq_euler`: the cone defects sum to `90 (V − E + F) = 90 · (−6)`.

All statements are about integers and finite index sets, proved by kernel
`decide`. They are the combinatorial half of `deg c₁(T_S) = χ(S) = −6`.

Extracted from `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf` by the
per-theorem transcendental strangler (owner 2026-12-04, bean `qou-tnz4`). Names and
namespace (`QOU.CentralExtension.Cech.Genus4`) are unchanged.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.CentralExtension.Cech.Genus4

/-! ## §1. Combinatorial Link Ranks, Opposite Vertices, and Scaled-by-90 Gauss–Bonnet Data -/

/-- Vertex link degrees `d_u ∈ {6, 10, 18}` of the 19 vertices of `face4` (`∑ d_u = 150 = 2 E`). -/
def vertDeg : Fin 19 → ℕ :=
  ![10, 18, 6, 10, 6, 6, 6, 10, 6, 6, 10, 10, 6, 6, 10, 6, 6, 6, 6]

/-- Cyclic rank `r(u, v) ∈ {0, ..., d_u - 1}` of neighbor `v` in the oriented vertex link of `u`. -/
def linkRank : Fin 19 → Fin 19 → ℕ :=
  ![![0, 0, 6, 5, 8, 9, 7, 4, 1, 3, 2, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 0, 3, 5, 4, 1, 2, 16, 17, 6, 7, 14, 15, 8, 9, 12, 13, 10, 11],
    ![0, 4, 0, 1, 3, 2, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 5, 9, 0, 6, 8, 7, 1, 3, 4, 2, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 3, 4, 2, 0, 5, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 5, 2, 3, 1, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 2, 1, 4, 5, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 3, 0, 9, 0, 0, 0, 0, 2, 1, 8, 7, 4, 6, 5, 0, 0, 0, 0],
    ![0, 1, 0, 4, 0, 0, 0, 2, 0, 3, 5, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 2, 0, 3, 0, 0, 0, 5, 4, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0],
    ![0, 8, 0, 2, 0, 0, 0, 3, 1, 9, 0, 4, 6, 7, 5, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0, 0, 7, 0, 0, 6, 0, 9, 8, 5, 4, 1, 3, 2],
    ![0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 3, 1, 0, 2, 4, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 1, 3, 2, 0, 5, 0, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 4, 5, 3, 1, 0, 6, 8, 9, 7],
    ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 2, 0, 5, 4, 1],
    ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 3, 1, 0, 2, 4],
    ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 1, 3, 2, 0, 5],
    ![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 4, 5, 3, 1, 0]]

/-- Third vertex `w_+` of the unique positively oriented triangle `(u, v, w_+)` for a directed edge `(u, v)`. -/
def oppPos : Fin 19 → Fin 19 → Fin 19 :=
  ![![0, 8, 6, 2, 5, 1, 4, 3, 10, 7, 9, 0, 0, 0, 0, 0, 0, 0, 0],
    ![5, 0, 4, 9, 3, 6, 2, 8, 0, 10, 13, 12, 7, 14, 17, 16, 11, 18, 15],
    ![3, 6, 0, 5, 1, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![7, 4, 0, 0, 6, 2, 5, 10, 9, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0],
    ![6, 2, 5, 1, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![4, 0, 3, 6, 2, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![2, 5, 1, 4, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![9, 12, 0, 0, 0, 0, 0, 0, 1, 8, 3, 10, 14, 11, 13, 0, 0, 0, 0],
    ![1, 7, 0, 10, 0, 0, 0, 9, 0, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    ![10, 3, 0, 8, 0, 0, 0, 0, 7, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0],
    ![8, 9, 0, 7, 0, 0, 0, 11, 3, 0, 0, 14, 13, 1, 12, 0, 0, 0, 0],
    ![0, 16, 0, 0, 0, 0, 0, 13, 0, 0, 7, 0, 1, 12, 10, 14, 18, 15, 17],
    ![0, 11, 0, 0, 0, 0, 0, 1, 0, 0, 14, 13, 0, 10, 7, 0, 0, 0, 0],
    ![0, 10, 0, 0, 0, 0, 0, 14, 0, 0, 12, 7, 11, 0, 1, 0, 0, 0, 0],
    ![0, 13, 0, 0, 0, 0, 0, 12, 0, 0, 11, 15, 10, 7, 0, 18, 17, 1, 16],
    ![0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 17, 0, 0, 11, 0, 1, 16, 14],
    ![0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 18, 17, 0, 14, 11],
    ![0, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 18, 0, 0, 16, 11, 15, 0, 1],
    ![0, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 16, 0, 0, 15, 1, 14, 11, 0]]

/-- Boolean adjacency matrix of the 75 edges of `face4`. -/
def isAdj : Fin 19 → Fin 19 → Bool :=
  ![![false, true, true, true, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false],
    ![true, false, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true, true],
    ![true, true, false, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false],
    ![true, true, true, false, true, true, true, true, true, true, true, false, false, false, false, false, false, false, false],
    ![true, true, true, true, false, true, true, false, false, false, false, false, false, false, false, false, false, false, false],
    ![true, true, true, true, true, false, true, false, false, false, false, false, false, false, false, false, false, false, false],
    ![true, true, true, true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false],
    ![true, true, false, true, false, false, false, false, true, true, true, true, true, true, true, false, false, false, false],
    ![true, true, false, true, false, false, false, true, false, true, true, false, false, false, false, false, false, false, false],
    ![true, true, false, true, false, false, false, true, true, false, true, false, false, false, false, false, false, false, false],
    ![true, true, false, true, false, false, false, true, true, true, false, true, true, true, true, false, false, false, false],
    ![false, true, false, false, false, false, false, true, false, false, true, false, true, true, true, true, true, true, true],
    ![false, true, false, false, false, false, false, true, false, false, true, true, false, true, true, false, false, false, false],
    ![false, true, false, false, false, false, false, true, false, false, true, true, true, false, true, false, false, false, false],
    ![false, true, false, false, false, false, false, true, false, false, true, true, true, true, false, true, true, true, true],
    ![false, true, false, false, false, false, false, false, false, false, false, true, false, false, true, false, true, true, true],
    ![false, true, false, false, false, false, false, false, false, false, false, true, false, false, true, true, false, true, true],
    ![false, true, false, false, false, false, false, false, false, false, false, true, false, false, true, true, true, false, true],
    ![false, true, false, false, false, false, false, false, false, false, false, true, false, false, true, true, true, true, false]]

/-- Integer Chern value on each of the 50 oriented faces of `face4` (`∑ faceChernInt = -6`). -/
def faceChernInt : Fin 50 → ℤ :=
  ![0, 0, 0, 1, 0, 1, 0, -1, -1, -1, 0, 1, -1, 0, 0, 1, 0, 0, 0, 0, 1, -1, 0, -1, 0,
    1, -1, 0, 0, 1, 0, -1, 0, -1, -1, -1, 0, 1, -1, 0, 0, 1, 0, -1, 0, -1, -1, -1, 1, 0]

/-- Scaled-by-90 (`lcm(6, 10, 18, 2) = 90`) antisymmetric edge-holonomy base
`90 * (r(u,v)/d_u - r(v,u)/d_v ± 1/2)`. -/
def edgeBase90 (u v : Fin 19) : ℤ :=
  if isAdj u v then
    (90 / (vertDeg u : ℤ)) * (linkRank u v : ℤ) -
      (90 / (vertDeg v : ℤ)) * (linkRank v u : ℤ) +
      (if u < v then 45 else -45)
  else 0

/-- Scaled-by-90 vertex cone-curvature defect `90 * (1 / d_u - 1 / 6)`. -/
def coneDefect90 (u : Fin 19) : ℤ :=
  90 / (vertDeg u : ℤ) - 15

theorem isAdj_ne : ∀ u v : Fin 19, isAdj u v = true → u ≠ v := by
  decide +kernel

theorem isAdj_symm : ∀ u v : Fin 19, isAdj v u = isAdj u v := by
  decide +kernel

theorem edgeBase90_self : ∀ u : Fin 19, edgeBase90 u u = 0 := by
  decide +kernel

theorem edgeBase90_antisymm : ∀ u v : Fin 19, edgeBase90 v u = - edgeBase90 u v := by
  decide +kernel

theorem face_opp_props : ∀ f : Fin 50,
    isAdj (fA f) (fB f) = true ∧
    isAdj (fB f) (fC f) = true ∧
    isAdj (fA f) (fC f) = true ∧
    oppPos (fA f) (fB f) = fC f ∧
    oppPos (fB f) (fA f) ∉ face4 f ∧
    oppPos (fB f) (fC f) = fA f ∧
    oppPos (fC f) (fB f) ∉ face4 f ∧
    oppPos (fC f) (fA f) = fB f ∧
    oppPos (fA f) (fC f) ∉ face4 f := by
  decide +kernel

theorem face_unique_of_subset : ∀ f g : Fin 50, face4 f ⊆ face4 g → f = g := by
  decide +kernel

/-- **Local Discrete Gauss–Bonnet Certificate (scaled by 90):** on each of the 50 oriented faces,
the edge-holonomy coboundary plus the three vertex cone-curvature defects equals `90 * faceChernInt f`. -/
theorem face_gauss_bonnet_90 : ∀ f : Fin 50,
    (edgeBase90 (fA f) (fB f) + edgeBase90 (fB f) (fC f) - edgeBase90 (fA f) (fC f)) +
      coneDefect90 (fA f) + coneDefect90 (fB f) + coneDefect90 (fC f) =
      90 * faceChernInt f := by
  decide +kernel

/-- **Global Discrete Gauss–Bonnet / Euler Characteristic Sum:**
summing `faceChernInt` over all 50 faces gives `-6 = 19 - 75 + 50 = χ(Surf)`. -/
theorem sum_faceChernInt : (∑ f : Fin 50, faceChernInt f) = -6 := by
  decide +kernel

theorem sum_coneDefect90_eq_euler :
    (∑ f : Fin 50, (coneDefect90 (fA f) + coneDefect90 (fB f) + coneDefect90 (fC f))) =
      90 * ((19 : ℤ) - 75 + 50) := by
  decide +kernel

end QOU.CentralExtension.Cech.Genus4
