import QOU.Nuclear.OctahedralWeightRules

/-!
# The shelling route to the octahedral weight `b·ρ⁴` (Conditional, no instance)

Thread "Derive the octahedral binding term"; owner card 2026-12-07 07:49Z ("PR, then try shelling
route"); preregistration `computations/probes/octahedral_weight_derivation/PREREGISTRATION-shelling.md`
(committed before this file); exact check `shelling_check.py`.

**Hypothesis** (`ShellingProductWeight`, no instance): a cell's weight is built vertex by vertex,
`W = C · Π_i f(d_i)`, where `d_i` is the number of earlier vertices adjacent to vertex `i`, and `W` does
not depend on the order.

* `octBackDeg_*`: the octahedron `K_{2,2,2}` (vertex `v` opposite `v + 3 mod 6`) has orders with
  back-degrees `(0,1,2,2,3,4)`, `(0,1,1,3,3,4)`, `(0,1,1,2,4,4)`, `(0,0,2,3,3,4)`, `(0,0,2,2,4,4)`
  (checked by `decide`; `shelling_check.py` enumerates all 720 orders: these are all the multisets).
  On a simplex every order gives `0, 1, …, n−1`, so simplices impose nothing.
* `oct_forces_geometric`: order independence on the octahedron forces `f` geometric on `0 … 4`:
  `f₁² = f₀f₂`, `f₂² = f₁f₃`, `f₃² = f₂f₄`.
* **`shelling_oct_weight`**: with edge `b`, face `b·ρ`, tetrahedron `b·ρ²` (production) and three
  octahedral orders agreeing on a nonzero weight `W`, `W = b·ρ⁴`. So under the shelling hypothesis
  the per-vertex rule is forced and the per-dimension rule (`b·ρ²`) is excluded
  (`shelling_excludes_perDimension`).

Neither the shelling hypothesis nor the tetrahedron's `ρ²` is derived here, so this is a
conditional derivation, not an instance of `OctahedralCellTerm`. Commutative ring with no zero
divisors; no division; no measured value.
-/

namespace QOU.Nuclear.OctahedralShelling

/-! ## The octahedron's back-degree sequences -/

/-- Adjacency of the octahedron on `Fin 6`: distinct and not opposite (`v` opposite `v + 3`). -/
def octAdj (u v : Fin 6) : Bool := u ≠ v && v.val ≠ (u.val + 3) % 6

/-- Back-degrees of a vertex order: for each vertex, the number of earlier adjacent vertices. -/
def backDeg (o : List (Fin 6)) : List ℕ :=
  (List.range o.length).map fun i =>
    ((o.take i).filter fun u => octAdj (o.getD i 0) u).length

theorem octBackDeg_1 : backDeg [0, 1, 2, 3, 4, 5] = [0, 1, 2, 2, 3, 4] := by decide
theorem octBackDeg_2 : backDeg [0, 1, 3, 2, 4, 5] = [0, 1, 1, 3, 3, 4] := by decide
theorem octBackDeg_3 : backDeg [0, 1, 3, 4, 2, 5] = [0, 1, 1, 2, 4, 4] := by decide
theorem octBackDeg_4 : backDeg [0, 3, 1, 2, 4, 5] = [0, 0, 2, 3, 3, 4] := by decide
theorem octBackDeg_5 : backDeg [0, 3, 1, 4, 2, 5] = [0, 0, 2, 2, 4, 4] := by decide

/-! ## Order independence forces a geometric factor -/

variable {K : Type*} [CommRing K] [NoZeroDivisors K]

/-- Primary conjecture (no instance): the octahedral weight is the vertex-order product
`C · Π f(back-degree)`, the same `W` for every order (the five back-degree multisets above). -/
class ShellingProductWeight (C W : K) (f : ℕ → K) : Prop where
  o1 : C * f 0 * f 1 * f 2 * f 2 * f 3 * f 4 = W
  o2 : C * f 0 * f 1 * f 1 * f 3 * f 3 * f 4 = W
  o3 : C * f 0 * f 1 * f 1 * f 2 * f 4 * f 4 = W
  o4 : C * f 0 * f 0 * f 2 * f 3 * f 3 * f 4 = W
  o5 : C * f 0 * f 0 * f 2 * f 2 * f 4 * f 4 = W

variable {C W : K} {f : ℕ → K}

/-- Order independence on the octahedron, with a nonzero weight, forces `f` geometric on `0 … 4`. -/
theorem oct_forces_geometric [h : ShellingProductWeight C W f] (hW : W ≠ 0) :
    f 1 ^ 2 = f 0 * f 2 ∧ f 2 ^ 2 = f 1 * f 3 ∧ f 3 ^ 2 = f 2 * f 4 := by
  have nz := h.o1 ▸ hW
  have hC : C ≠ 0 := by intro e; apply nz; simp [e]
  have h0 : f 0 ≠ 0 := by intro e; apply nz; simp [e]
  have h1 : f 1 ≠ 0 := by intro e; apply nz; simp [e]
  have h2 : f 2 ≠ 0 := by intro e; apply nz; simp [e]
  have h3 : f 3 ≠ 0 := by intro e; apply nz; simp [e]
  have h4 : f 4 ≠ 0 := by intro e; apply nz; simp [e]
  -- o1 = o2: f₂² = f₁f₃
  have e12 : f 2 ^ 2 = f 1 * f 3 := by
    have := h.o1.trans h.o2.symm
    have hk : C * f 0 * f 1 * f 3 * f 4 ≠ 0 := by simp [hC, h0, h1, h3, h4]
    apply mul_left_cancel₀ hk; linear_combination this
  -- o1 = o3: f₂f₃ = f₁f₄
  have e13 : f 2 * f 3 = f 1 * f 4 := by
    have := h.o1.trans h.o3.symm
    have hk : C * f 0 * f 1 * f 2 * f 4 ≠ 0 := by simp [hC, h0, h1, h2, h4]
    apply mul_left_cancel₀ hk; linear_combination this
  -- o1 = o4: f₁f₂ = f₀f₃
  have e14 : f 1 * f 2 = f 0 * f 3 := by
    have := h.o1.trans h.o4.symm
    have hk : C * f 0 * f 2 * f 3 * f 4 ≠ 0 := by simp [hC, h0, h2, h3, h4]
    apply mul_left_cancel₀ hk; linear_combination this
  refine ⟨?_, e12, ?_⟩
  · apply mul_left_cancel₀ h3
    linear_combination f 2 * e14 - f 1 * e12
  · apply mul_left_cancel₀ h2
    linear_combination f 3 * e13 - f 4 * e12

/-- **The shelling route.** With edge `b`, face `b·ρ`, tetrahedron `b·ρ²` built by the same product,
and a nonzero octahedral weight `W`, order independence forces `W = b·ρ⁴`. -/
theorem shelling_oct_weight [h : ShellingProductWeight C W f] {b ρ : K} (hb : b ≠ 0)
    (hρ : ρ ≠ 0) (hW : W ≠ 0) (hedge : C * f 0 * f 1 = b) (hface : C * f 0 * f 1 * f 2 = b * ρ)
    (htet : C * f 0 * f 1 * f 2 * f 3 = b * ρ ^ 2) : W = b * ρ ^ 4 := by
  obtain ⟨-, e12, e34⟩ := oct_forces_geometric (C := C) (W := W) (f := f) hW
  have hf2 : f 2 = ρ := by
    apply mul_left_cancel₀ hb
    linear_combination hface - f 2 * hedge
  have hf3 : f 3 = ρ := by
    apply mul_left_cancel₀ (mul_ne_zero hb hρ)
    linear_combination htet - f 2 * f 3 * hedge - b * f 3 * hf2
  have hf1 : f 1 = ρ := by
    apply mul_left_cancel₀ hρ
    linear_combination -e12 + (f 2 + ρ) * hf2 - f 1 * hf3
  have hf4 : f 4 = ρ := by
    apply mul_left_cancel₀ hρ
    linear_combination -e34 + (f 3 + ρ) * hf3 - f 4 * hf2
  rw [← h.o1, hf2, hf3, hf4, ← hedge]
  ring

/-- Under the shelling hypothesis the per-dimension octahedron `b·ρ²` is excluded when `ρ² ≠ 1`. -/
theorem shelling_excludes_perDimension [ShellingProductWeight C W f] {b ρ : K} (hb : b ≠ 0)
    (hρ : ρ ≠ 0) (hρ2 : ρ ^ 2 ≠ 1) (hW : W ≠ 0) (hedge : C * f 0 * f 1 = b)
    (hface : C * f 0 * f 1 * f 2 = b * ρ) (htet : C * f 0 * f 1 * f 2 * f 3 = b * ρ ^ 2) :
    W ≠ b * ρ ^ 2 := by
  rw [shelling_oct_weight (C := C) (f := f) hb hρ hW hedge hface htet]
  intro e
  apply hρ2
  have : b * ρ ^ 2 * (ρ ^ 2 - 1) = 0 := by linear_combination e
  rcases mul_eq_zero.mp this with h | h
  · exact absurd h (mul_ne_zero hb (pow_ne_zero 2 hρ))
  · linear_combination h

end QOU.Nuclear.OctahedralShelling
