import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Image
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic

/-!
# Kashiwara Crystal Saturation, `Q(A₃) ≅ D₃` FCC Root-Lattice Isometry & Watson–Cserti Harmonic Identity

This module establishes the discrete algebraic and combinatorial backbone for
Wigner spin-isospin `SU(4)` nuclear saturation on the face-centered cubic (`FCC`)
root lattice `D₃` and the exact 12-neighbour FCC discrete Green's function
harmonic identity, strictly over `ℤ`, `ℚ`, and arbitrary commutative rings
`[CommRing R]` (`0 ℝ`, `0` transcendental imports, `0 sorry`).

## Main Results

1. **Constructive `ℤ`-Linear Root-Lattice Isometry `Q(A₃) ≅ₗ[ℤ] D₃`
   (`Conway–Sloane`, `Cook–Dallacasa 1987`):**
   - `A3RootLattice : Submodule ℤ (Fin 4 → ℤ)` is the zero-sum root hyperplane
     `{v ∈ ℤ⁴ | v₀ + v₁ + v₂ + v₃ = 0}` of Wigner's spin-isospin `𝔰𝔩₄`.
   - `D3FccLattice : Submodule ℤ (Fin 3 → ℤ)` is the even-coordinate-sum
     face-centered cubic (`FCC`) lattice `{(x, y, z) ∈ ℤ³ | 2 ∣ x + y + z}`.
   - `a3ToD3LinearEquiv : A3RootLattice ≃ₗ[ℤ] D3FccLattice` maps
     `(v₀, v₁, v₂, v₃) ↦ (v₀ + v₁, v₀ + v₂, v₀ + v₃)` with explicit inverse
     `(x, y, z) ↦ (s, x - s, y - s, z - s)` where `x + y + z = 2s`.
   - `a3ToD3_preserves_inner` proves exact bilinear inner-product preservation
     `∑ j : Fin 3, (Φ u)_j (Φ w)_j = ∑ i : Fin 4, u_i w_i` over `ℤ`, and
     `a3Roots_image_eq_fccNearestNeighbors` proves that `Φ` maps the `12` roots
     `e_i - e_j` (`i ≠ j`) of `𝔰𝔩₄` bijectively onto the `12` nearest-neighbour
     FCC vectors `(±1, ±1, 0)`.
   - **Root vs. Weight Lattice Distinction:** `Q(A₃) ≅ D₃` is the **FCC root lattice**,
     whereas the dual weight lattice `P(A₃) ≅ D₃*` is the **body-centered cubic (BCC)
     lattice** (witnessed constructively by the scaled fundamental weight `(3, -1, -1, -1)`
     mapping to `(2, 2, 2)` vs. the quarter-lattice odd-parity vector `(1, 1, 1) ∉ D₃`).
     Zero `Θ_{D₃}` magic-number claims are made.

2. **Categorified Kashiwara Crystal Finite-Automaton Saturation (`Kashiwara 1990`):**
   - `FinCrystal I B` defines finite crystal graphs with raising/lowering operators
     `e, f : I → B → Option B`, finite string-depth functionals `εDepth, φDepth`,
     reversible arrow law `IsReversibleCrystal`, and Kashiwara's tensor-product
     signature rule `crystalTensor` on `B₁ × B₂`.
   - For the `𝔰𝔩₃` colour crystal `sl3Crystal` (`Fin 3`, simple roots `Fin 2`):
     1-quark (`Fin 3`) and 2-quark (`Fin 3 × Fin 3`) tensor powers have **zero**
     crystal singlets (`∀ i, e i b = none ∧ f i b = none`), whereas the 3-quark
     tensor crystal `(Fin 3 × Fin 3) × Fin 3` has **a unique colour singlet**
     `((0, 1), 2)` (`sl3_smallest_colour_singlet_at_three_quarks`).
   - For Wigner's `𝔰𝔩₄` spin-isospin quartet crystal `sl4Crystal` (`Fin 4`,
     simple roots `Fin 3`): strictly antisymmetric `A`-fermion words have **zero**
     spin-isospin singlets at `A = 1, 2, 3`, **a unique singlet** `(((0, 1), 2), 3)`
     at `A = 4` (`⁴He` `α`-cluster closure), and **zero** antisymmetric single-shell
     states for all `A ≥ 5` (`sl4_antisymmetric_quartet_closes_at_four`).

3. **Watson–Cserti 12-Fold Harmonic Nearest-Neighbour Identity over `[CommRing R]`
   (`Watson 1939`, `Cserti 2000`):**
   - `watson_cserti_harmonic_nn_identity`: for any `[CommRing R]` and any function
     `G : (Fin 3 → ℤ) → R` constant across the 12 FCC nearest neighbours `fccNearestNeighbors`
     (implied by octahedral signed-permutation symmetry `IsOctahedralSymmetric`) solving the
     12-neighbour FCC discrete Poisson equation `12 * G 0 - ∑ e ∈ fccNearestNeighbors, G e = 1`,
     we have `12 * (G 0 - G ![1, 1, 0]) = 1` and `6 * (2 * (G 0 - G ![1, 1, 0])) = 1`
     (resistor-network nearest-neighbour resistance `R_nn = 2(G(0) - G(1,1,0)) = 1/6`),
     while under Watson's normalization `I = 4 G` (`4 G_comb(0) = I_FCC(0)`),
     `3 * (I 0 - I ![1, 1, 0]) = 1`.

4. **`§3b-cond` Hypothesis Class `WatsonFccThomsonBlobCoulombClass` (`0` global instances):**
   - Formalizes the conditional bridge for zero-parameter Thomson electrostatic
     ground-state placement with annular holonomy blob factor `q₀⁻²` on `Λ_FCC`,
     accompanied by a strictly positive non-degenerate consistency witness
     `watsonFccThomsonBlobCoulomb_trivialModel` over `ℚ`.

References:
- [kashiwara1990] M. Kashiwara, Comm. Math. Phys. 133, 249–260 (1990).
- [cook-dallacasa1987] N. D. Cook, V. Dallacasa, Phys. Rev. C 35(5), 1883–1890 (1987).
- [watson1939-triple] G. N. Watson, Quart. J. Math. os-10(1), 266–276 (1939).
- [cserti2000] J. Cserti, Am. J. Phys. 68(10), 896–906 (2000).
-/

namespace QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice

open scoped BigOperators

/-! ## §1. `Q(A₃) ≅ₗ[ℤ] D₃` Root-Lattice Isometry & 12-Root Bijection -/

section RootLatticeIsometry

/-- The `A₃` root lattice `Q(A₃) = {v ∈ ℤ⁴ | ∑ i, v i = 0}` of `𝔰𝔩₄` as a `ℤ`-submodule
of `Fin 4 → ℤ`. -/
def A3RootLattice : Submodule ℤ (Fin 4 → ℤ) where
  carrier := {v | v 0 + v 1 + v 2 + v 3 = 0}
  add_mem' {u w} hu hw := by
    have hu' : u 0 + u 1 + u 2 + u 3 = 0 := hu
    have hw' : w 0 + w 1 + w 2 + w 3 = 0 := hw
    change (u + w) 0 + (u + w) 1 + (u + w) 2 + (u + w) 3 = 0
    simp only [Pi.add_apply]
    linarith
  zero_mem' := by simp
  smul_mem' c {v} hv := by
    have hv' : v 0 + v 1 + v 2 + v 3 = 0 := hv
    change (c • v) 0 + (c • v) 1 + (c • v) 2 + (c • v) 3 = 0
    simp only [Pi.smul_apply, smul_eq_mul]
    linear_combination c * hv'

/-- The `D₃` face-centered cubic (`FCC`) root lattice `{(x, y, z) ∈ ℤ³ | 2 ∣ x + y + z}`
as a `ℤ`-submodule of `Fin 3 → ℤ`. -/
def D3FccLattice : Submodule ℤ (Fin 3 → ℤ) where
  carrier := {x | 2 ∣ x 0 + x 1 + x 2}
  add_mem' {x y} hx hy := by
    rcases hx with ⟨sx, hsx⟩
    rcases hy with ⟨sy, hsy⟩
    refine ⟨sx + sy, ?_⟩
    simp only [Pi.add_apply]
    linarith
  zero_mem' := ⟨0, by simp⟩
  smul_mem' c {x} hx := by
    rcases hx with ⟨s, hs⟩
    refine ⟨c * s, ?_⟩
    simp only [Pi.smul_apply, smul_eq_mul]
    linear_combination c * hs

/-- Ambient `ℤ`-linear projection `ℤ⁴ → ℤ³`, `(v₀, v₁, v₂, v₃) ↦ (v₀ + v₁, v₀ + v₂, v₀ + v₃)`. -/
def a3ToD3Vec (v : Fin 4 → ℤ) : Fin 3 → ℤ :=
  ![v 0 + v 1, v 0 + v 2, v 0 + v 3]

@[simp] theorem a3ToD3Vec_zero_idx (v : Fin 4 → ℤ) : a3ToD3Vec v 0 = v 0 + v 1 := rfl
@[simp] theorem a3ToD3Vec_one_idx (v : Fin 4 → ℤ) : a3ToD3Vec v 1 = v 0 + v 2 := rfl
@[simp] theorem a3ToD3Vec_two_idx (v : Fin 4 → ℤ) : a3ToD3Vec v 2 = v 0 + v 3 := rfl

theorem a3ToD3Vec_mem_d3 {v : Fin 4 → ℤ} (hv : v ∈ A3RootLattice) :
    a3ToD3Vec v ∈ D3FccLattice := by
  change 2 ∣ a3ToD3Vec v 0 + a3ToD3Vec v 1 + a3ToD3Vec v 2
  refine ⟨v 0, ?_⟩
  have hv0 : v 0 + v 1 + v 2 + v 3 = 0 := hv
  simp only [a3ToD3Vec_zero_idx, a3ToD3Vec_one_idx, a3ToD3Vec_two_idx]
  linarith

/-- Inverse map on `D₃`: for `x₀ + x₁ + x₂ = 2s`, sends `x` to `(s, x₀ - s, x₁ - s, x₂ - s)`. -/
def d3ToA3Vec (x : Fin 3 → ℤ) : Fin 4 → ℤ :=
  let s := (x 0 + x 1 + x 2) / 2
  ![s, x 0 - s, x 1 - s, x 2 - s]

theorem d3ToA3Vec_mem_a3 {x : Fin 3 → ℤ} (hx : x ∈ D3FccLattice) :
    d3ToA3Vec x ∈ A3RootLattice := by
  rcases hx with ⟨s, hs⟩
  change d3ToA3Vec x 0 + d3ToA3Vec x 1 + d3ToA3Vec x 2 + d3ToA3Vec x 3 = 0
  have hdiv : (x 0 + x 1 + x 2) / 2 = s := by omega
  simp only [d3ToA3Vec, hdiv, Matrix.cons_val_zero, Matrix.cons_val_one]
  change s + (x 0 - s) + (x 1 - s) + (x 2 - s) = 0
  linarith

/-- **Constructive `ℤ`-Linear Isomorphism `Q(A₃) ≃ₗ[ℤ] D₃` (`Conway–Sloane`, `Cook–Dallacasa 1987`).** -/
def a3ToD3LinearEquiv : A3RootLattice ≃ₗ[ℤ] D3FccLattice where
  toFun u := ⟨a3ToD3Vec u.1, a3ToD3Vec_mem_d3 u.2⟩
  map_add' u w := by
    ext j
    fin_cases j <;> simp [a3ToD3Vec] <;> ring
  map_smul' c u := by
    ext j
    fin_cases j <;> simp [a3ToD3Vec] <;> ring
  invFun x := ⟨d3ToA3Vec x.1, d3ToA3Vec_mem_a3 x.2⟩
  left_inv u := by
    have hu : u.1 0 + u.1 1 + u.1 2 + u.1 3 = 0 := u.2
    have hsum : a3ToD3Vec u.1 0 + a3ToD3Vec u.1 1 + a3ToD3Vec u.1 2 = 2 * u.1 0 := by
      simp only [a3ToD3Vec_zero_idx, a3ToD3Vec_one_idx, a3ToD3Vec_two_idx]; linarith
    have hdiv : (a3ToD3Vec u.1 0 + a3ToD3Vec u.1 1 + a3ToD3Vec u.1 2) / 2 = u.1 0 := by omega
    ext i
    fin_cases i
    · change (a3ToD3Vec u.1 0 + a3ToD3Vec u.1 1 + a3ToD3Vec u.1 2) / 2 = u.1 0
      exact hdiv
    · change a3ToD3Vec u.1 0 - (a3ToD3Vec u.1 0 + a3ToD3Vec u.1 1 + a3ToD3Vec u.1 2) / 2 = u.1 1
      rw [hdiv, a3ToD3Vec_zero_idx]; ring
    · change a3ToD3Vec u.1 1 - (a3ToD3Vec u.1 0 + a3ToD3Vec u.1 1 + a3ToD3Vec u.1 2) / 2 = u.1 2
      rw [hdiv, a3ToD3Vec_one_idx]; ring
    · change a3ToD3Vec u.1 2 - (a3ToD3Vec u.1 0 + a3ToD3Vec u.1 1 + a3ToD3Vec u.1 2) / 2 = u.1 3
      rw [hdiv, a3ToD3Vec_two_idx]; ring
  right_inv x := by
    rcases x.2 with ⟨s, hs⟩
    have hdiv : (x.1 0 + x.1 1 + x.1 2) / 2 = s := by omega
    ext j
    fin_cases j
    · change d3ToA3Vec x.1 0 + d3ToA3Vec x.1 1 = x.1 0
      simp [d3ToA3Vec, hdiv]
    · change d3ToA3Vec x.1 0 + d3ToA3Vec x.1 2 = x.1 1
      change (x.1 0 + x.1 1 + x.1 2) / 2 + (x.1 1 - (x.1 0 + x.1 1 + x.1 2) / 2) = x.1 1
      ring
    · change d3ToA3Vec x.1 0 + d3ToA3Vec x.1 3 = x.1 2
      change (x.1 0 + x.1 1 + x.1 2) / 2 + (x.1 2 - (x.1 0 + x.1 1 + x.1 2) / 2) = x.1 2
      ring

/-- **Exact Root-Inner-Product Preservation (`Isometry over ℤ`):**
For all `u, w ∈ Q(A₃)`, the Euclidean inner product on `D₃ ⊂ ℤ³` equals the standard
ambient inner product on `Q(A₃) ⊂ ℤ⁴` identically over `ℤ`. -/
theorem a3ToD3_preserves_inner (u w : A3RootLattice) :
    (∑ j : Fin 3, (a3ToD3LinearEquiv u).1 j * (a3ToD3LinearEquiv w).1 j) =
      ∑ i : Fin 4, u.1 i * w.1 i := by
  have hu : u.1 0 + u.1 1 + u.1 2 + u.1 3 = 0 := u.2
  have hw : w.1 0 + w.1 1 + w.1 2 + w.1 3 = 0 := w.2
  have hu3 : u.1 3 = -(u.1 0 + u.1 1 + u.1 2) := by linarith
  have hw3 : w.1 3 = -(w.1 0 + w.1 1 + w.1 2) := by linarith
  rw [Fin.sum_univ_three, Fin.sum_univ_four]
  change (u.1 0 + u.1 1) * (w.1 0 + w.1 1) +
      (u.1 0 + u.1 2) * (w.1 0 + w.1 2) +
      (u.1 0 + u.1 3) * (w.1 0 + w.1 3) =
    u.1 0 * w.1 0 + u.1 1 * w.1 1 + u.1 2 * w.1 2 + u.1 3 * w.1 3
  rw [hu3, hw3]
  ring

/-- Standard root `e_i - e_j` of `𝔰𝔩₄` for `i, j : Fin 4`. -/
def a3RootVec (i j : Fin 4) : Fin 4 → ℤ :=
  fun k => (if k = i then 1 else 0) - (if k = j then 1 else 0)

/-- The `12` roots `{e_i - e_j | i ≠ j}` of `A₃` (`𝔰𝔩₄`). -/
def a3Roots : Finset (Fin 4 → ℤ) :=
  ((Finset.univ ×ˢ Finset.univ).filter (fun p : Fin 4 × Fin 4 => p.1 ≠ p.2)).image
    (fun p => a3RootVec p.1 p.2)

/-- The `12` nearest-neighbour vectors `(±1, ±1, 0)` of the FCC root lattice `D₃`. -/
def fccNearestNeighbors : Finset (Fin 3 → ℤ) :=
  { ![1, 1, 0], ![1, -1, 0], ![-1, 1, 0], ![-1, -1, 0],
    ![1, 0, 1], ![1, 0, -1], ![-1, 0, 1], ![-1, 0, -1],
    ![0, 1, 1], ![0, 1, -1], ![0, -1, 1], ![0, -1, -1] }

theorem a3Roots_card : a3Roots.card = 12 := by decide

theorem fccNearestNeighbors_card : fccNearestNeighbors.card = 12 := by decide

/-- **Explicit 12-Root Bijection (`Q(A₃)` Roots `↔` `12` FCC Nearest Neighbours):**
`a3ToD3Vec` maps the `12` `𝔰𝔩₄` roots `e_i - e_j` (`i ≠ j`) bijectively onto the `12`
nearest-neighbour FCC vectors `(±1, ±1, 0)`, each of squared norm `2`. -/
theorem a3Roots_image_eq_fccNearestNeighbors :
    a3Roots.image a3ToD3Vec = fccNearestNeighbors := by decide

theorem fccNearestNeighbors_norm_sq_eq_two :
    ∀ e ∈ fccNearestNeighbors, e 0 ^ 2 + e 1 ^ 2 + e 2 ^ 2 = 2 := by decide

theorem fccNearestNeighbors_subset_d3 :
    ∀ e ∈ fccNearestNeighbors, e ∈ D3FccLattice := by
  intro e he
  change 2 ∣ e 0 + e 1 + e 2
  revert e he
  decide

/-- **Root vs. Weight Lattice Distinction (`Q(A₃) ≅ D₃` FCC vs. `P(A₃) ≅ D₃*` BCC):**
While `4 ω₁ = (3, -1, -1, -1)` maps to `2 · (1, 1, 1) ∈ 2 ℤ³ ⊂ D₃`, the unscaled odd-half
body-center vector `(1, 1, 1)` of `2 D₃*` has odd coordinate sum `3` and does NOT lie in
`D₃`, witnessing that `D₃` is the FCC root lattice while the weight lattice `P(A₃) ≅ D₃*`
is body-centered cubic (`BCC`). -/
theorem bcc_odd_vector_not_mem_d3FccLattice :
    (![1, 1, 1] : Fin 3 → ℤ) ∉ D3FccLattice ∧
      a3ToD3Vec ![3, -1, -1, -1] = ![2, 2, 2] := by
  constructor
  · intro h
    rcases h with ⟨s, hs⟩
    change (1 : ℤ) + 1 + 1 = 2 * s at hs
    omega
  · ext j
    fin_cases j <;> rfl

end RootLatticeIsometry

/-! ## §2. Categorified Kashiwara Crystal Finite-Automaton Saturation (`Kashiwara 1990`) -/

section KashiwaraCrystalSaturation

/-- Finite crystal graph over index type `I` and finite vertex type `B`. -/
structure FinCrystal (I : Type) (B : Type) where
  e : I → B → Option B
  f : I → B → Option B

/-- Bounded string-iteration depth `max {k ≤ fuel | step^[k] b = some _}`. -/
def iterDepth {B : Type} (step : B → Option B) : ℕ → B → ℕ
  | 0, _ => 0
  | n + 1, b =>
      match step b with
      | none => 0
      | some b' => 1 + iterDepth step n b'

/-- Kashiwara `ε_i(b)` and `φ_i(b)` string depths bounded by `fuel`. -/
def epsDepth {I B : Type} (C : FinCrystal I B) (fuel : ℕ) (i : I) (b : B) : ℕ :=
  iterDepth (C.e i) fuel b

def phiDepth {I B : Type} (C : FinCrystal I B) (fuel : ℕ) (i : I) (b : B) : ℕ :=
  iterDepth (C.f i) fuel b

/-- Reversible partial-bijection crystal axiom: `f_i x = some y ↔ e_i y = some x`. -/
def IsReversibleCrystal {I B : Type} (C : FinCrystal I B) : Prop :=
  ∀ (i : I) (x y : B), C.f i x = some y ↔ C.e i y = some x

/-- Crystal singlet predicate: annihilated by all raising and lowering operators `e_i, f_i`. -/
def IsCrystalSinglet {I B : Type} (C : FinCrystal I B) (b : B) : Prop :=
  ∀ i : I, C.e i b = none ∧ C.f i b = none

instance instDecidableIsCrystalSinglet {I B : Type} [Fintype I] [DecidableEq B]
    (C : FinCrystal I B) (b : B) : Decidable (IsCrystalSinglet C b) :=
  Fintype.decidableForallFintype

/-- **Kashiwara Tensor-Product Signature Rule (`Kashiwara 1990`, §2):**
On `B₁ ⊗ B₂`, `f_i` acts on `b₁` iff `φ_i(b₁) > ε_i(b₂)` (else on `b₂`), and `e_i` acts
on `b₁` iff `φ_i(b₁) ≥ ε_i(b₂)` (else on `b₂`). -/
def crystalTensor {I B₁ B₂ : Type} (fuel : ℕ)
    (C₁ : FinCrystal I B₁) (C₂ : FinCrystal I B₂) : FinCrystal I (B₁ × B₂) where
  f i p :=
    if phiDepth C₁ fuel i p.1 > epsDepth C₂ fuel i p.2 then
      (C₁.f i p.1).map (fun b₁' => (b₁', p.2))
    else
      (C₂.f i p.2).map (fun b₂' => (p.1, b₂'))
  e i p :=
    if phiDepth C₁ fuel i p.1 ≥ epsDepth C₂ fuel i p.2 then
      (C₁.e i p.1).map (fun b₁' => (b₁', p.2))
    else
      (C₂.e i p.2).map (fun b₂' => (p.1, b₂'))

/-- Standard fundamental crystal `B(ω₁)` of `𝔰𝔩_{n+1}` on `Fin (n + 1)` over simple roots `Fin n`:
`f_i(k) = some (k + 1)` iff `k = i`, and `e_i(k) = some (k - 1)` iff `k = i + 1`. -/
def slFundamentalCrystal (n : ℕ) : FinCrystal (Fin n) (Fin (n + 1)) where
  f i k :=
    if k.1 = i.1 then some ⟨i.1 + 1, Nat.succ_lt_succ i.2⟩ else none
  e i k :=
    if k.1 = i.1 + 1 then some ⟨i.1, Nat.lt_succ_of_lt i.2⟩ else none

/-- Fundamental `𝔰𝔩₃` colour crystal (`3` colours `Fin 3`, simple roots `Fin 2`). -/
abbrev sl3Crystal : FinCrystal (Fin 2) (Fin 3) := slFundamentalCrystal 2

/-- Two-quark `3 ⊗ 3` `𝔰𝔩₃` colour crystal. -/
def sl3TwoQuarkCrystal : FinCrystal (Fin 2) (Fin 3 × Fin 3) :=
  crystalTensor 4 sl3Crystal sl3Crystal

/-- Three-quark `(3 ⊗ 3) ⊗ 3` `𝔰𝔩₃` colour crystal (`27 = 10 + 8 + 8 + 1` vertices). -/
def sl3ThreeQuarkCrystal : FinCrystal (Fin 2) ((Fin 3 × Fin 3) × Fin 3) :=
  crystalTensor 4 sl3TwoQuarkCrystal sl3Crystal

theorem sl3Crystal_reversible : IsReversibleCrystal sl3Crystal := by
  unfold IsReversibleCrystal
  decide

theorem sl3TwoQuarkCrystal_reversible : IsReversibleCrystal sl3TwoQuarkCrystal := by
  unfold IsReversibleCrystal
  decide

theorem sl3ThreeQuarkCrystal_reversible : IsReversibleCrystal sl3ThreeQuarkCrystal := by
  unfold IsReversibleCrystal
  decide

/-- **Categorified `𝔰𝔩₃` Colour Confinement (`N = 3` Minimal Fermion Singlet):**
Under Kashiwara's tensor rule on `sl3Crystal`:
1. 1-quark (`Fin 3`) has `0` colour singlets;
2. 2-quark (`Fin 3 × Fin 3`) has `0` colour singlets;
3. 3-quark (`(Fin 3 × Fin 3) × Fin 3`) has **uniquely `1` colour singlet**, namely
   the antisymmetric baryon word `((0, 1), 2)`. -/
theorem sl3_smallest_colour_singlet_at_three_quarks :
    (∀ b : Fin 3, ¬ IsCrystalSinglet sl3Crystal b) ∧
      (∀ b : Fin 3 × Fin 3, ¬ IsCrystalSinglet sl3TwoQuarkCrystal b) ∧
      (∀ b : (Fin 3 × Fin 3) × Fin 3, IsCrystalSinglet sl3ThreeQuarkCrystal b ↔ b = ((0, 1), 2)) := by
  decide

/-- Fundamental `𝔰𝔩₄` Wigner spin-isospin quartet crystal (`4` states `p↑, p↓, n↑, n↓` in `Fin 4`,
simple roots `Fin 3`). -/
abbrev sl4Crystal : FinCrystal (Fin 3) (Fin 4) := slFundamentalCrystal 3

def sl4Tensor2 : FinCrystal (Fin 3) (Fin 4 × Fin 4) :=
  crystalTensor 5 sl4Crystal sl4Crystal

def sl4Tensor3 : FinCrystal (Fin 3) ((Fin 4 × Fin 4) × Fin 4) :=
  crystalTensor 5 sl4Tensor2 sl4Crystal

def sl4Tensor4 : FinCrystal (Fin 3) (((Fin 4 × Fin 4) × Fin 4) × Fin 4) :=
  crystalTensor 5 sl4Tensor3 sl4Crystal

theorem sl4Crystal_reversible : IsReversibleCrystal sl4Crystal := by
  unfold IsReversibleCrystal
  decide

/-- **Categorified Wigner `𝔰𝔩₄` Spin-Isospin Quartet Saturation (`A = 4` Closure):**
1. Strict antisymmetric single-column crystal words (`a < b`, `a < b < c`, `a < b < c < d`)
   in `sl4Crystal` have `0` singlets at `A = 1`, `0` singlets at `A = 2`, `0` singlets at
   `A = 3`, and **uniquely `1` singlet** `(((0, 1), 2), 3)` at `A = 4` (`⁴He` `α`-cluster);
2. For every `A ≥ 5`, the antisymmetric `A`-fermion single-shell state space
   `{s : Finset (Fin 4) | s.card = A}` is **identically empty** (`card = 0`). -/
theorem sl4_antisymmetric_quartet_closes_at_four :
    (∀ a : Fin 4, ¬ IsCrystalSinglet sl4Crystal a) ∧
      (∀ p : Fin 4 × Fin 4, p.1 < p.2 → ¬ IsCrystalSinglet sl4Tensor2 p) ∧
      (∀ p : (Fin 4 × Fin 4) × Fin 4, p.1.1 < p.1.2 ∧ p.1.2 < p.2 →
        ¬ IsCrystalSinglet sl4Tensor3 p) ∧
      (∀ a b c d : Fin 4, a < b → b < c → c < d →
        (IsCrystalSinglet sl4Tensor4 (((a, b), c), d) ↔
          a = 0 ∧ b = 1 ∧ c = 2 ∧ d = 3)) ∧
      ∀ A : ℕ, 5 ≤ A →
        (Finset.univ.filter (fun s : Finset (Fin 4) => s.card = A)).card = 0 := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro A hA
  rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro s _ hcard
  have hle : s.card ≤ Fintype.card (Fin 4) := s.card_le_univ
  simp only [Fintype.card_fin] at hle
  omega

end KashiwaraCrystalSaturation

/-! ## §3. Watson–Cserti 12-Fold Harmonic Nearest-Neighbour Identity over `[CommRing R]` -/

section WatsonCsertiHarmonic

/-- Full octahedral signed-permutation invariance (`O_h` of order `48`) on `ℤ³`. -/
def IsOctahedralSymmetric {R : Type*} (G : (Fin 3 → ℤ) → R) : Prop :=
  ∀ (σ : Equiv.Perm (Fin 3)) (ε : Fin 3 → ℤ),
    (∀ i, ε i = 1 ∨ ε i = -1) →
    ∀ v : Fin 3 → ℤ, G (fun i => ε i * v (σ i)) = G v

/-- Any `O_h`-symmetric lattice function takes one common value `G ![1, 1, 0]` across all
`12` FCC nearest neighbours `fccNearestNeighbors`. -/
theorem octahedralSymmetric_constant_on_fccNearestNeighbors
    {R : Type*} {G : (Fin 3 → ℤ) → R} (hOh : IsOctahedralSymmetric G) :
    ∀ e ∈ fccNearestNeighbors, G e = G ![1, 1, 0] := by
  have hcase : ∀ e ∈ fccNearestNeighbors,
      ∃ (σ : Equiv.Perm (Fin 3)) (ε : Fin 3 → Bool),
        e = fun i => (if ε i then (1 : ℤ) else -1) * (![1, 1, 0] : Fin 3 → ℤ) (σ i) := by
    decide
  intro e he
  rcases hcase e he with ⟨σ, ε, rfl⟩
  exact hOh σ (fun i => if ε i then 1 else -1) (fun i => by cases ε i <;> simp) ![1, 1, 0]

/-- **Watson–Cserti 12-Fold Harmonic Nearest-Neighbour Identity over `[CommRing R]`:**
For any commutative ring `R` and any discrete Green's function `G : (Fin 3 → ℤ) → R`
constant on `fccNearestNeighbors` (in particular any `O_h`-symmetric `G`) satisfying the
12-neighbour FCC Poisson equation at the origin `12 * G 0 - ∑ e ∈ fccNearestNeighbors, G e = 1`:
1. `12 * (G 0 - G ![1, 1, 0]) = 1` (`G(0) - G(1,1,0) = 1/12`);
2. `6 * (2 * (G 0 - G ![1, 1, 0])) = 1` (Cserti nearest-neighbour resistor-network return
   resistance `R_nn = 2(G(0) - G(1,1,0)) = 1/6`);
3. Under Watson's triple-integral normalization `I v = 4 * G v` (`4 G_comb(0) = I_FCC(0)`),
   `3 * (I 0 - I ![1, 1, 0]) = 1` (`I_FCC(0) - I_FCC(1,1,0) = 1/3`). -/
theorem watson_cserti_harmonic_nn_identity
    {R : Type*} [CommRing R] (G I : (Fin 3 → ℤ) → R)
    (h_symm : ∀ e ∈ fccNearestNeighbors, G e = G ![1, 1, 0])
    (h_poisson : 12 * G 0 - ∑ e ∈ fccNearestNeighbors, G e = 1)
    (h_watson : ∀ v, I v = 4 * G v) :
    12 * (G 0 - G ![1, 1, 0]) = 1 ∧
      6 * (2 * (G 0 - G ![1, 1, 0])) = 1 ∧
      3 * (I 0 - I ![1, 1, 0]) = 1 := by
  have hsum : ∑ e ∈ fccNearestNeighbors, G e = 12 * G ![1, 1, 0] := by
    rw [Finset.sum_congr rfl h_symm, Finset.sum_const, fccNearestNeighbors_card]
    simp [nsmul_eq_mul]
  have h12 : 12 * (G 0 - G ![1, 1, 0]) = 1 := by
    calc
      12 * (G 0 - G ![1, 1, 0]) = 12 * G 0 - 12 * G ![1, 1, 0] := by ring
      _ = 12 * G 0 - ∑ e ∈ fccNearestNeighbors, G e := by rw [hsum]
      _ = 1 := h_poisson
  refine ⟨h12, ?_, ?_⟩
  · linear_combination h12
  · rw [h_watson 0, h_watson ![1, 1, 0]]
    linear_combination h12

/-- Octahedral-symmetry specialization of `watson_cserti_harmonic_nn_identity`. -/
theorem watson_cserti_harmonic_of_octahedral
    {R : Type*} [CommRing R] (G I : (Fin 3 → ℤ) → R)
    (hOh : IsOctahedralSymmetric G)
    (h_poisson : 12 * G 0 - ∑ e ∈ fccNearestNeighbors, G e = 1)
    (h_watson : ∀ v, I v = 4 * G v) :
    12 * (G 0 - G ![1, 1, 0]) = 1 ∧
      6 * (2 * (G 0 - G ![1, 1, 0])) = 1 ∧
      3 * (I 0 - I ![1, 1, 0]) = 1 :=
  watson_cserti_harmonic_nn_identity G I
    (octahedralSymmetric_constant_on_fccNearestNeighbors hOh) h_poisson h_watson

end WatsonCsertiHarmonic

/-! ## §3a. Package: the three items of `prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb` -/

section Package

/-- **Package for `prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb`.** Bundles the three
items over a commutative ring `R`:
1. `a3ToD3LinearEquiv : Q(A₃) ≃ₗ[ℤ] D₃` acts as `a3ToD3Vec` with inverse `d3ToA3Vec`, which on
   `x ∈ D₃` with `x₀ + x₁ + x₂ = 2s` is `(s, x₀ - s, x₁ - s, x₂ - s)`; it preserves the root
   inner product (`a3ToD3_preserves_inner`); it maps the `12` roots bijectively onto the `12`
   FCC nearest neighbours (`a3Roots_card`, `fccNearestNeighbors_card`,
   `a3Roots_image_eq_fccNearestNeighbors`); and `(1,1,1) ∉ D₃` while `4ω₁ ↦ (2,2,2)`
   (`bcc_odd_vector_not_mem_d3FccLattice`);
2. the `𝔰𝔩₃` and `𝔰𝔩₄` crystal singlet counts (`sl3_smallest_colour_singlet_at_three_quarks`,
   `sl4_antisymmetric_quartet_closes_at_four`);
3. the Watson–Cserti identities, under constancy on the nearest neighbours
   (`watson_cserti_harmonic_nn_identity`) and in particular under `O_h` symmetry
   (`watson_cserti_harmonic_of_octahedral`). -/
theorem kashiwara_crystal_a3_d3_and_watson_fcc_coulomb_package
    (R : Type*) [CommRing R] :
    -- Item 1: the root-lattice isometry and root–weight separation
    ((∀ u : A3RootLattice, (a3ToD3LinearEquiv u).1 = a3ToD3Vec u.1) ∧
      (∀ x : D3FccLattice, (a3ToD3LinearEquiv.symm x).1 = d3ToA3Vec x.1) ∧
      (∀ x : Fin 3 → ℤ, ∀ s : ℤ, x 0 + x 1 + x 2 = 2 * s →
        d3ToA3Vec x = ![s, x 0 - s, x 1 - s, x 2 - s]) ∧
      (∀ u w : A3RootLattice,
        (∑ j : Fin 3, (a3ToD3LinearEquiv u).1 j * (a3ToD3LinearEquiv w).1 j) =
          ∑ i : Fin 4, u.1 i * w.1 i) ∧
      a3Roots.card = 12 ∧ fccNearestNeighbors.card = 12 ∧
      a3Roots.image a3ToD3Vec = fccNearestNeighbors ∧
      ((![1, 1, 1] : Fin 3 → ℤ) ∉ D3FccLattice ∧
        a3ToD3Vec ![3, -1, -1, -1] = ![2, 2, 2])) ∧
    -- Item 2: crystal confinement and quartet closure
    (((∀ b : Fin 3, ¬ IsCrystalSinglet sl3Crystal b) ∧
        (∀ b : Fin 3 × Fin 3, ¬ IsCrystalSinglet sl3TwoQuarkCrystal b) ∧
        (∀ b : (Fin 3 × Fin 3) × Fin 3,
          IsCrystalSinglet sl3ThreeQuarkCrystal b ↔ b = ((0, 1), 2))) ∧
      ((∀ a : Fin 4, ¬ IsCrystalSinglet sl4Crystal a) ∧
        (∀ p : Fin 4 × Fin 4, p.1 < p.2 → ¬ IsCrystalSinglet sl4Tensor2 p) ∧
        (∀ p : (Fin 4 × Fin 4) × Fin 4, p.1.1 < p.1.2 ∧ p.1.2 < p.2 →
          ¬ IsCrystalSinglet sl4Tensor3 p) ∧
        (∀ a b c d : Fin 4, a < b → b < c → c < d →
          (IsCrystalSinglet sl4Tensor4 (((a, b), c), d) ↔
            a = 0 ∧ b = 1 ∧ c = 2 ∧ d = 3)) ∧
        ∀ A : ℕ, 5 ≤ A →
          (Finset.univ.filter (fun s : Finset (Fin 4) => s.card = A)).card = 0)) ∧
    -- Item 3: the Watson–Cserti identities
    (∀ G I : (Fin 3 → ℤ) → R,
      (∀ e ∈ fccNearestNeighbors, G e = G ![1, 1, 0]) →
      12 * G 0 - ∑ e ∈ fccNearestNeighbors, G e = 1 →
      (∀ v, I v = 4 * G v) →
      12 * (G 0 - G ![1, 1, 0]) = 1 ∧
        6 * (2 * (G 0 - G ![1, 1, 0])) = 1 ∧
        3 * (I 0 - I ![1, 1, 0]) = 1) ∧
    (∀ G I : (Fin 3 → ℤ) → R,
      IsOctahedralSymmetric G →
      12 * G 0 - ∑ e ∈ fccNearestNeighbors, G e = 1 →
      (∀ v, I v = 4 * G v) →
      12 * (G 0 - G ![1, 1, 0]) = 1 ∧
        6 * (2 * (G 0 - G ![1, 1, 0])) = 1 ∧
        3 * (I 0 - I ![1, 1, 0]) = 1) := by
  refine ⟨⟨fun _ => rfl, fun _ => rfl, ?_, a3ToD3_preserves_inner, a3Roots_card,
      fccNearestNeighbors_card, a3Roots_image_eq_fccNearestNeighbors,
      bcc_odd_vector_not_mem_d3FccLattice⟩,
    ⟨sl3_smallest_colour_singlet_at_three_quarks, sl4_antisymmetric_quartet_closes_at_four⟩,
    fun G I h₁ h₂ h₃ => watson_cserti_harmonic_nn_identity G I h₁ h₂ h₃,
    fun G I h₁ h₂ h₃ => watson_cserti_harmonic_of_octahedral G I h₁ h₂ h₃⟩
  intro x s hs
  have hdiv : (x 0 + x 1 + x 2) / 2 = s := by omega
  simp only [d3ToA3Vec, hdiv]

end Package

/-! ## §4. `§3b-cond` Hypothesis Class `WatsonFccThomsonBlobCoulombClass` (`0` Global Instances) -/

section ConditionalCoulombBridge

/-- **Lattice facts, not conjectures** (owner card 2026-12-04, "Split the class"). The FCC lattice
Green function satisfies the Watson normalisation `I = 4G`, is constant on the twelve nearest
neighbours (octahedral symmetry), and satisfies the twelve-neighbour discrete Poisson equation at the
origin (Watson 1939; Joyce, "On the exact evaluation of the face-centred cubic lattice Green
function"). They are classical theorems about the actual Green function; they are carried as a class
only because the Green function as a convergent lattice sum is not yet formalised here. -/
class FccLatticeGreen {R : Type*} [CommRing R] (G_comb I_fcc : (Fin 3 → ℤ) → R) : Prop where
  watson_comb_four_norm : ∀ v, I_fcc v = 4 * G_comb v
  fcc_oh_nn_symm : ∀ e ∈ fccNearestNeighbors, G_comb e = G_comb ![1, 1, 0]
  fcc_origin_poisson : 12 * G_comb 0 - ∑ e ∈ fccNearestNeighbors, G_comb e = 1

/-- **`§3b-cond` Hypothesis Class (`0` Global Instances): Zero-Parameter Watson–FCC
Thomson Electrostatic Ground-State & Annular `q₀⁻²` Blob Coulomb Bridge.**

Formalizes over `[CommRing R]` the conditional nuclear Coulomb bridge in which:
1. `I_fcc` and `G_comb` satisfy the exact `4`-to-`1` normalization `I_fcc v = 4 * G_comb v`
   together with the `12`-neighbour `O_h`-symmetric FCC discrete Poisson equation at `0`;
2. Deterministic Thomson ground-state proton placement on `Λ_FCC` at `A = 3, Z = 2` (`³He`)
   assigns the single nearest-neighbour pair `(1, 1, 0)` weighted by the annular holonomy
   blob factor `q_inv_sq` (`q₀⁻²`) and continuum-matched scale `scale_mev`
   (`α_EM ħc · 2√2 π / d_Bor`);
3. The `d + d` mirror branch split `Q(d + d → t + p) - Q(d + d → ³He + n)` equals the
   single internal `pp` pair energy `e_3he` (`1` vs. `0` internal `pp` pairs).

Item 1 is not conjectural: it is `FccLatticeGreen` (lattice facts). Only items 2 and 3 are
the conjecture `conj:watson-fcc-thomson-blob-coulomb` (owner card 2026-12-04, "Split the class"). -/
class WatsonFccThomsonBlobCoulombClass
    {R : Type*} [CommRing R]
    (G_comb I_fcc : (Fin 3 → ℤ) → R)
    (q_inv_sq scale_mev e_3he e_dd : R) : Prop extends FccLatticeGreen G_comb I_fcc where
  thomson_3he_nn_pair : e_3he = scale_mev * q_inv_sq * I_fcc ![1, 1, 0]
  dd_mirror_branch_eq_3he : e_dd = e_3he

/-- **Conditional Consequence Theorem (`[CommRing R]`):**
Under `WatsonFccThomsonBlobCoulombClass`, `3 * e_3he` and `3 * e_dd` are fixed algebraically
in terms of the origin constant `I_fcc 0` via `3 * I_fcc(1,1,0) = 3 * I_fcc(0) - 1`, eliminating
any free nearest-neighbour parameter. -/
theorem watsonFccThomsonBlob_three_times_split_eq
    {R : Type*} [CommRing R]
    (G_comb I_fcc : (Fin 3 → ℤ) → R)
    (q_inv_sq scale_mev e_3he e_dd : R)
    [H : WatsonFccThomsonBlobCoulombClass G_comb I_fcc q_inv_sq scale_mev e_3he e_dd] :
    12 * (G_comb 0 - G_comb ![1, 1, 0]) = 1 ∧
      3 * (I_fcc 0 - I_fcc ![1, 1, 0]) = 1 ∧
      3 * e_3he = scale_mev * q_inv_sq * (3 * I_fcc 0 - 1) ∧
      e_dd = e_3he := by
  have hwc := watson_cserti_harmonic_nn_identity G_comb I_fcc
    H.fcc_oh_nn_symm H.fcc_origin_poisson H.watson_comb_four_norm
  refine ⟨hwc.1, hwc.2.2, ?_, H.dd_mirror_branch_eq_3he⟩
  rw [H.thomson_3he_nn_pair]
  have hI : 3 * I_fcc ![1, 1, 0] = 3 * I_fcc 0 - 1 := by linear_combination -hwc.2.2
  calc
    3 * (scale_mev * q_inv_sq * I_fcc ![1, 1, 0]) =
        scale_mev * q_inv_sq * (3 * I_fcc ![1, 1, 0]) := by ring
    _ = scale_mev * q_inv_sq * (3 * I_fcc 0 - 1) := by rw [hI]

/-- **Constructive Non-Degenerate Consistency Witness (`trivialModel` over `ℚ`, `lean-generation` §5):**
Exhibits strictly positive rational values (`G_comb 0 = 5/12`, `G_comb e = 1/3`, `I_fcc 0 = 5/3`,
`I_fcc (1,1,0) = 4/3`, `e_3he = e_dd = 4/3 ≠ 0`) satisfying `WatsonFccThomsonBlobCoulombClass`
with zero global instances. -/
theorem watsonFccThomsonBlobCoulomb_trivialModel :
    ∃ (G_comb I_fcc : (Fin 3 → ℤ) → ℚ) (q_inv_sq scale_mev e_3he e_dd : ℚ),
      e_3he ≠ 0 ∧
        WatsonFccThomsonBlobCoulombClass G_comb I_fcc q_inv_sq scale_mev e_3he e_dd := by
  let G_comb : (Fin 3 → ℤ) → ℚ := fun v => if v = 0 then 5 / 12 else 1 / 3
  let I_fcc : (Fin 3 → ℤ) → ℚ := fun v => 4 * G_comb v
  refine ⟨G_comb, I_fcc, 1, 1, 4 / 3, 4 / 3, by norm_num, ?_⟩
  have h110_ne : (![1, 1, 0] : Fin 3 → ℤ) ≠ 0 := by
    intro h
    have h0 : (![1, 1, 0] : Fin 3 → ℤ) 0 = 0 := by rw [h]; rfl
    norm_num at h0
  refine
    { watson_comb_four_norm := fun _ => rfl
      fcc_oh_nn_symm := ?_
      fcc_origin_poisson := ?_
      thomson_3he_nn_pair := ?_
      dd_mirror_branch_eq_3he := rfl }
  · intro e he
    have he0 : e ≠ 0 := by
      intro h0
      subst h0
      have hnorm := fccNearestNeighbors_norm_sq_eq_two 0 he
      norm_num at hnorm
    simp [G_comb, he0, h110_ne]
  · have hsum : ∑ e ∈ fccNearestNeighbors, G_comb e = 12 * (1 / 3 : ℚ) := by
      have hcongr : ∀ e ∈ fccNearestNeighbors, G_comb e = (1 / 3 : ℚ) := by
        intro e he
        have he0 : e ≠ 0 := by
          intro h0
          subst h0
          have hnorm := fccNearestNeighbors_norm_sq_eq_two 0 he
          norm_num at hnorm
        simp [G_comb, he0]
      rw [Finset.sum_congr rfl hcongr, Finset.sum_const, fccNearestNeighbors_card]
      norm_num
    rw [hsum]
    simp [G_comb]
    norm_num
  · simp [I_fcc, G_comb, h110_ne]
    norm_num

end ConditionalCoulombBridge

end QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice
