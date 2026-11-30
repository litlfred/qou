import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Zify

/-!
# F8 / S5: FCC (A₃ root lattice) site and bond counts in a simplex and a cuboctahedron

Claim register `docs/external/2026-11-30-su2-lattice-network-paste-triage.md`, row S5 (F8).
FCC = `{x ∈ ℤ³ : x₁+x₂+x₃ even}`, bonds = nearest-neighbour pairs (difference a permutation of
`(±1, ±1, 0)`, the 12 roots of A₃).

* P³ simplex `conv{0, R(1,1,0), R(1,0,1), R(0,1,1)}`: `A = C(R+3,3)`, `E = R(R+1)(R+2)`.
* Cuboctahedron `{|xᵢ| ≤ R, |x₁|+|x₂|+|x₃| ≤ 2R}`: `3A = 10R³ + 15R² + 11R + 3` (Mackay
  1, 13, 55, 147), `E = 20R³ + 12R² + 4R`.
* Coordination deficit `12A − 2E`: simplex `6(R+1)(R+2)`, cuboctahedron `12(3R²+3R+1)`.

The closed forms were checked by direct enumeration for `R = 0..6` in
`f8_tower_network_probe.py` (section S5); here the enumeration is re-done by the kernel for
small `R` and the deficit algebra is proved for all `R`.
-/

namespace QOU.MTower.F8.FCC

/-- Sites are encoded in `ℕ³` (cuboctahedron: coordinates shifted by `R`, so `xᵢ = aᵢ − R`), which
keeps every check kernel-reducible. `ad a b = |a − b|`. -/
def ad (a b : ℕ) : ℕ := (a - b) + (b - a)

/-- Is `p − r` one of the 12 FCC nearest-neighbour vectors (a permutation of `(±1, ±1, 0)`)? -/
def isNN (p r : ℕ × ℕ × ℕ) : Bool :=
  let a := ad p.1 r.1; let b := ad p.2.1 r.2.1; let c := ad p.2.2 r.2.2
  a ≤ 1 && b ≤ 1 && c ≤ 1 && a + b + c == 2

/-- Cuboctahedron sites `{x ∈ ℤ³ : Σxᵢ even, |xᵢ| ≤ R, Σ|xᵢ| ≤ 2R}`, as `aᵢ = xᵢ + R ∈ [0, 2R]`
(`Σxᵢ` even iff `Σaᵢ + R` even). -/
def cub (R : ℕ) : List (ℕ × ℕ × ℕ) :=
  ((List.range (2 * R + 1)).flatMap fun a => (List.range (2 * R + 1)).flatMap fun b =>
    (List.range (2 * R + 1)).map fun c => (a, b, c)).filter
    fun p => (p.1 + p.2.1 + p.2.2 + R) % 2 == 0 && ad p.1 R + ad p.2.1 R + ad p.2.2 R ≤ 2 * R

/-- Simplex sites `a(1,1,0) + b(1,0,1) + c(0,1,1)`, `a + b + c ≤ R`. -/
def tet (R : ℕ) : List (ℕ × ℕ × ℕ) :=
  (List.range (R + 1)).flatMap fun a => (List.range (R + 1 - a)).flatMap fun b =>
    (List.range (R + 1 - a - b)).map fun c => (a + b, a + c, b + c)

/-- Ordered nearest-neighbour pairs (twice the bond count). -/
def ordBonds (S : List (ℕ × ℕ × ℕ)) : ℕ :=
  S.foldl (fun acc p => acc + S.countP fun r => isNN p r) 0

set_option maxRecDepth 8000 in
theorem cub_sites_small :
    (cub 0).length = 1 ∧ (cub 1).length = 13 ∧ (cub 2).length = 55 ∧ (cub 3).length = 147 := by
  decide

theorem cub_bonds_small : ordBonds (cub 0) = 0 ∧ ordBonds (cub 1) = 2 * 36 ∧ ordBonds (cub 2) = 2 * 216 := by
  decide

theorem tet_sites_small :
    (tet 0).length = 1 ∧ (tet 1).length = 4 ∧ (tet 2).length = 10 ∧ (tet 3).length = 20 := by
  decide

theorem tet_bonds_small :
    ordBonds (tet 1) = 2 * 6 ∧ ordBonds (tet 2) = 2 * 24 ∧ ordBonds (tet 3) = 2 * 60 ∧
      ordBonds (tet 4) = 2 * 120 := by decide

/-- Closed forms at the enumerated radii agree with the formulas. -/
theorem closed_forms_small :
    (List.range 4).all (fun R => (Nat.choose (R + 3) 3 == [1, 4, 10, 20].getD R 0) &&
      (R * (R + 1) * (R + 2) == [0, 6, 24, 60].getD R 0) &&
      (10 * R ^ 3 + 15 * R ^ 2 + 11 * R + 3 == 3 * [1, 13, 55, 147].getD R 0) &&
      (20 * R ^ 3 + 12 * R ^ 2 + 4 * R == [0, 36, 216, 660].getD R 0)) = true := by decide

/-- Cross-check with the cited FCC crystal-ball polynomial: `3·G(n) = (2n+1)(5n²+5n+3)`
(Cited result: conway-sloane1997#display:p2374-fcc, F12 ingest). It is the cuboctahedron count
above: the FCC graph-distance ball is the cuboctahedron. -/
theorem crystal_ball_eq (n : ℤ) :
    (2 * n + 1) * (5 * n ^ 2 + 5 * n + 3) = 10 * n ^ 3 + 15 * n ^ 2 + 11 * n + 3 := by ring

/-- Cuboctahedron coordination deficit, for all `R`: `12A − 2E = 12(3R²+3R+1)`, written with
`3A = 10R³+15R²+11R+3`. -/
theorem cub_deficit (R : ℤ) :
    4 * (10 * R ^ 3 + 15 * R ^ 2 + 11 * R + 3) - 2 * (20 * R ^ 3 + 12 * R ^ 2 + 4 * R) =
      12 * (3 * R ^ 2 + 3 * R + 1) := by ring

/-- Simplex coordination deficit, for all `R`: `12·C(R+3,3) − 2R(R+1)(R+2) = 6(R+1)(R+2)`. -/
theorem tet_deficit (R : ℤ) :
    2 * ((R + 1) * (R + 2) * (R + 3)) - 2 * (R * (R + 1) * (R + 2)) = 6 * ((R + 1) * (R + 2)) := by
  ring

/-- `12 · C(R+3,3) = 2(R+1)(R+2)(R+3)` (so the simplex deficit above is `12A − 2E`). -/
theorem twelve_choose (R : ℕ) : 12 * Nat.choose (R + 3) 3 = 2 * ((R + 1) * (R + 2) * (R + 3)) := by
  have h1 := Nat.succ_mul_choose_eq (R + 2) 2
  have h2 := Nat.succ_mul_choose_eq (R + 1) 1
  rw [Nat.choose_one_right] at h2
  simp only [Nat.succ_eq_add_one, show (2 : ℕ) + 1 = 3 from rfl, show (1 : ℕ) + 1 = 2 from rfl,
    show R + 1 + 1 = R + 2 from rfl, show R + 2 + 1 = R + 3 from rfl] at h1 h2
  zify at h1 h2 ⊢
  linear_combination (-4 : ℤ) * h1 - 2 * ((R : ℤ) + 3) * h2

end QOU.MTower.F8.FCC
