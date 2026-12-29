/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Data.Matrix.Mul
import Mathlib.Order.ConditionallyCompleteLattice.Finset
import Mathlib.Data.Fintype.Lattice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

/-!
# Lagrangian Collision Flow Over Ordered Rings

Core, over a linearly ordered commutative ring, of the Lagrangian dual function `g(μ) = min_i (c i − μ ⬝ x i)` for a
finite candidate set `ι`:

* `dual_concave` — `g` is concave (a minimum of affine functions).
* `isSupergradient` — if word `i` attains the minimum at `μ` ("is active"), then `−x i`, its
  incidence vector, is a supergradient of `g` at `μ`.
* `incidence_points_to_optimum` — for any `μ★`, `(μ★ − μ) ⬝ (−x i) ≥ g μ★ − g μ`.
* `step_shrinks_distance` — Polyak's step `μ ↦ μ + s • (−x i)` strictly decreases the squared
  Euclidean distance `(μ − μ★) ⬝ (μ − μ★)` whenever `0 < s` and `s · (x i ⬝ x i) < 2(g μ★ − g μ)`.
* `cell` and `active_of_mem_cell` — strict dominance cell where `i` is active.

The archimedean topological openness companion (`continuous_lagr`, `isOpen_cell`,
`selected_locally_constant`) lives in
`QOU.Transcendental.ToricConicOpt.LagrangianCollisionFlowReal` (`epic qou-dk7p`).
-/

set_option autoImplicit false

namespace QOU.Optimization.LagrangianCollisionFlow

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
variable {ι : Type*} [Fintype ι] [Nonempty ι] {m : ℕ}

/-- The Lagrangian dual function `g(μ) = min_i (c i − μ ⬝ x i)`. -/
def dual (c : ι → K) (x : ι → Fin m → K) (μ : Fin m → K) : K :=
  Finset.univ.inf' Finset.univ_nonempty (fun i => c i - μ ⬝ᵥ x i)

/-- Word `i` is active at `μ`: it attains the minimum. -/
def Active (c : ι → K) (x : ι → Fin m → K) (μ : Fin m → K) (i : ι) : Prop :=
  dual c x μ = c i - μ ⬝ᵥ x i

omit [IsStrictOrderedRing K] in
theorem dual_le (c : ι → K) (x : ι → Fin m → K) (μ : Fin m → K) (i : ι) :
    dual c x μ ≤ c i - μ ⬝ᵥ x i :=
  Finset.inf'_le _ (Finset.mem_univ i)

omit [IsStrictOrderedRing K] in
/-- Some word is always active. -/
theorem exists_active (c : ι → K) (x : ι → Fin m → K) (μ : Fin m → K) :
    ∃ i, Active c x μ i := by
  obtain ⟨i, -, hi⟩ :=
    Finset.exists_mem_eq_inf' Finset.univ_nonempty (fun i => c i - μ ⬝ᵥ x i)
  exact ⟨i, hi⟩

/-- **`g` is concave.** -/
theorem dual_concave (c : ι → K) (x : ι → Fin m → K) (μ ν : Fin m → K)
    {a b : K} (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b = 1) :
    a * dual c x μ + b * dual c x ν ≤ dual c x (a • μ + b • ν) := by
  unfold dual
  refine Finset.le_inf' _ _ (fun i _ => ?_)
  have h1 := dual_le c x μ i
  have h2 := dual_le c x ν i
  unfold dual at h1 h2
  have e : c i - (a • μ + b • ν) ⬝ᵥ x i
      = a * (c i - μ ⬝ᵥ x i) + b * (c i - ν ⬝ᵥ x i) := by
    rw [add_dotProduct, smul_dotProduct, smul_dotProduct, smul_eq_mul, smul_eq_mul]
    have : c i = a * c i + b * c i := by rw [← add_mul, hab, one_mul]
    linarith [this]
  rw [e]
  nlinarith [mul_le_mul_of_nonneg_left h1 ha, mul_le_mul_of_nonneg_left h2 hb]

/-- **The incidence vector is a supergradient.** If `i` is active at `μ`, then
for every `ν`, `g ν ≤ g μ + (ν − μ) ⬝ (−x i)`. -/
theorem isSupergradient {c : ι → K} {x : ι → Fin m → K} {μ : Fin m → K} {i : ι}
    (hi : Active c x μ i) (ν : Fin m → K) :
    dual c x ν ≤ dual c x μ + (ν - μ) ⬝ᵥ (-x i) := by
  have h := dual_le c x ν i
  rw [hi, dotProduct_neg, sub_dotProduct]
  linarith

/-- **Attraction.** The incidence vector of every active word points towards
any better multiplier: `(μ★ − μ) ⬝ (−x i) ≥ g μ★ − g μ`. -/
theorem incidence_points_to_optimum {c : ι → K} {x : ι → Fin m → K}
    {μ : Fin m → K} {i : ι} (hi : Active c x μ i) (μs : Fin m → K) :
    dual c x μs - dual c x μ ≤ (μs - μ) ⬝ᵥ (-x i) := by
  have := isSupergradient hi μs
  linarith

/-- Strictly, when `μ★` is strictly better than `μ`. -/
theorem incidence_points_strictly {c : ι → K} {x : ι → Fin m → K}
    {μ : Fin m → K} {i : ι} (hi : Active c x μ i) {μs : Fin m → K}
    (hbetter : dual c x μ < dual c x μs) :
    0 < (μs - μ) ⬝ᵥ (-x i) := by
  have := incidence_points_to_optimum hi μs
  linarith

/-- **One step shrinks the distance to a better point** (Polyak). With
`d = −x i` for an active `i`, `μ' = μ + s • d`, `0 < s` and
`s · (d ⬝ d) < 2 (g μ★ − g μ)`, we get `‖μ' − μ★‖² < ‖μ − μ★‖²`. -/
theorem step_shrinks_distance {c : ι → K} {x : ι → Fin m → K}
    {μ : Fin m → K} {i : ι} (hi : Active c x μ i) (μs : Fin m → K) {s : K}
    (hs : 0 < s)
    (hstep : s * ((-x i) ⬝ᵥ (-x i)) < 2 * (dual c x μs - dual c x μ)) :
    (μ + s • (-x i) - μs) ⬝ᵥ (μ + s • (-x i) - μs) < (μ - μs) ⬝ᵥ (μ - μs) := by
  set d := -x i
  set e := μ - μs
  have hrw : μ + s • d - μs = e + s • d := by
    simp only [e]; abel
  have hatt : dual c x μs - dual c x μ ≤ (μs - μ) ⬝ᵥ d :=
    incidence_points_to_optimum hi μs
  have hneg : (μs - μ) ⬝ᵥ d = -(e ⬝ᵥ d) := by
    simp only [e]
    rw [← neg_sub, neg_dotProduct]
  have hexp : (e + s • d) ⬝ᵥ (e + s • d)
      = e ⬝ᵥ e + 2 * s * (e ⬝ᵥ d) + s * s * (d ⬝ᵥ d) := by
    rw [add_dotProduct, dotProduct_add, dotProduct_add, smul_dotProduct, smul_dotProduct,
      dotProduct_smul, dotProduct_smul, smul_eq_mul, smul_eq_mul, smul_eq_mul, smul_eq_mul,
      dotProduct_comm d e]
    ring
  rw [hrw, hexp]
  have h1 : s * (2 * (e ⬝ᵥ d) + s * (d ⬝ᵥ d)) < 0 := by
    apply mul_neg_of_pos_of_neg hs
    linarith
  nlinarith

/-- The cell where word `i` is the unique active word. -/
def cell (c : ι → K) (x : ι → Fin m → K) (i : ι) : Set (Fin m → K) :=
  {ν | ∀ j, j ≠ i → c i - ν ⬝ᵥ x i < c j - ν ⬝ᵥ x j}

omit [IsStrictOrderedRing K] in
/-- In its cell, word `i` is active. -/
theorem active_of_mem_cell {c : ι → K} {x : ι → Fin m → K} {i : ι} {ν : Fin m → K}
    (h : ν ∈ cell c x i) : Active c x ν i := by
  unfold Active dual
  apply le_antisymm (Finset.inf'_le _ (Finset.mem_univ i))
  refine Finset.le_inf' _ _ (fun j _ => ?_)
  by_cases hji : j = i
  · rw [hji]
  · exact (h j hji).le

/-- **The Lagrangian dual function**, every item of `prop:lagrangian-dual-function`: (1) lower bound and an active index,
(2) concavity, (3) the supergradient and its two consequences, (4) the Polyak-type step, (5) an index is active on its
cell, and no other index is. -/
theorem lagrangian_dual_function (c : ι → K) (x : ι → Fin m → K) :
    (∀ μ, (∀ i, dual c x μ ≤ c i - μ ⬝ᵥ x i) ∧ ∃ i, dual c x μ = c i - μ ⬝ᵥ x i) ∧
    (∀ (μ ν : Fin m → K) (a b : K), 0 ≤ a → 0 ≤ b → a + b = 1 →
      a * dual c x μ + b * dual c x ν ≤ dual c x (a • μ + b • ν)) ∧
    (∀ (μ : Fin m → K) (i : ι), Active c x μ i →
      (∀ ν, dual c x ν ≤ dual c x μ + (ν - μ) ⬝ᵥ (-x i)) ∧
      ∀ μs, dual c x μs - dual c x μ ≤ (μs - μ) ⬝ᵥ (-x i) ∧
        (dual c x μ < dual c x μs → 0 < (μs - μ) ⬝ᵥ (-x i))) ∧
    (∀ (μ : Fin m → K) (i : ι), Active c x μ i → ∀ (μs : Fin m → K) (s : K), 0 < s →
      s * ((-x i) ⬝ᵥ (-x i)) < 2 * (dual c x μs - dual c x μ) →
      (μ + s • (-x i) - μs) ⬝ᵥ (μ + s • (-x i) - μs) < (μ - μs) ⬝ᵥ (μ - μs)) ∧
    ∀ (i : ι) (ν : Fin m → K), ν ∈ cell c x i → ∀ j, Active c x ν j ↔ j = i := by
  refine ⟨fun μ => ⟨dual_le c x μ, exists_active c x μ⟩, fun μ ν a b => dual_concave c x μ ν,
    fun μ i hi => ⟨isSupergradient hi, fun μs => ⟨incidence_points_to_optimum hi μs, incidence_points_strictly hi⟩⟩,
    fun μ i hi μs s => step_shrinks_distance hi μs, fun i ν h j => ⟨fun hj => ?_, ?_⟩⟩
  · by_contra hne
    have h1 : dual c x ν = c j - ν ⬝ᵥ x j := hj
    exact absurd (dual_le c x ν i) (not_le.2 (h1 ▸ h j hne))
  · rintro rfl
    exact active_of_mem_cell h

end QOU.Optimization.LagrangianCollisionFlow
