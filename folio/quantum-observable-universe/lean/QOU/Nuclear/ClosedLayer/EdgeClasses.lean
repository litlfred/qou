import QOU.Nuclear.ClosedLayer.DirectionsA
import QOU.Nuclear.ClosedLayer.DirectionsB
import QOU.PreTranscription.T2N44CellGluingLayers

set_option autoImplicit false

/-!
# Edge classes of every closed layer

`edge_sum`: for every `n = N + 1`, the edges of `L_n` with `t` tetrahedra and `o` octahedra of `L_n`
around them number `6` for `(t, o) = (1, 0)`, `12 (n-1)` for `(0, 1)`, `12 n (n-1)` for `(1, 1)`,
`2 (n-1) (2n-3) (n+1)` for `(2, 2)`, and no other class occurs. The sum runs over ordered pairs of
adjacent points, so each edge counts twice.
-/

namespace QOU.Nuclear.ClosedLayer

open Finset

variable {M : Type*} [AddCommMonoid M]

/-- Sum of `f t o` over the ordered pairs of adjacent points of `L_n`. -/
def edgeSum (n : ℕ) (f : ℕ → ℕ → M) : M := (dirs.map (dirSum n f)).sum

theorem edge_sum (N : ℕ) (f : ℕ → ℕ → M) : edgeSum (N+1) f =
    12 • f 1 0 + (24*N) • f 0 1 + (24*(N*(N+1))) • f 1 1 +
      (12 * ∑ i ∈ range N, ∑ j ∈ range N, cN N (i+1) (j+1)) • f 2 2 := by
  let S := ∑ x ∈ idx N, f (tV N x.1 x.2.1) (oV N x.1 x.2.1)
  have h01 : dirSum (N+1) f (0,-1,-1) = S := by
    obtain ⟨h, rfl | rfl⟩ := Nat.even_or_odd' N
    exacts [dir_01_0 h f, dir_01_1 h f]
  have h02 : dirSum (N+1) f (-1,0,-1) = S := by
    obtain ⟨h, rfl | rfl⟩ := Nat.even_or_odd' N
    exacts [dir_02_0 h f, dir_02_1 h f]
  have h03 : dirSum (N+1) f (-1,-1,0) = S := by
    obtain ⟨h, rfl | rfl⟩ := Nat.even_or_odd' N
    exacts [dir_03_0 h f, dir_03_1 h f]
  have h10 : dirSum (N+1) f (0,1,1) = S := by
    obtain ⟨h, rfl | rfl⟩ := Nat.even_or_odd' N
    exacts [dir_10_0 h f, dir_10_1 h f]
  have h12 : dirSum (N+1) f (-1,1,0) = S := by
    obtain ⟨h, rfl | rfl⟩ := Nat.even_or_odd' N
    exacts [dir_12_0 h f, dir_12_1 h f]
  have h13 : dirSum (N+1) f (-1,0,1) = S := by
    obtain ⟨h, rfl | rfl⟩ := Nat.even_or_odd' N
    exacts [dir_13_0 h f, dir_13_1 h f]
  have h20 : dirSum (N+1) f (1,0,1) = S := by
    obtain ⟨h, rfl | rfl⟩ := Nat.even_or_odd' N
    exacts [dir_20_0 h f, dir_20_1 h f]
  have h21 : dirSum (N+1) f (1,-1,0) = S := by
    obtain ⟨h, rfl | rfl⟩ := Nat.even_or_odd' N
    exacts [dir_21_0 h f, dir_21_1 h f]
  have h23 : dirSum (N+1) f (0,-1,1) = S := by
    obtain ⟨h, rfl | rfl⟩ := Nat.even_or_odd' N
    exacts [dir_23_0 h f, dir_23_1 h f]
  have h30 : dirSum (N+1) f (1,1,0) = S := by
    obtain ⟨h, rfl | rfl⟩ := Nat.even_or_odd' N
    exacts [dir_30_0 h f, dir_30_1 h f]
  have h31 : dirSum (N+1) f (1,0,-1) = S := by
    obtain ⟨h, rfl | rfl⟩ := Nat.even_or_odd' N
    exacts [dir_31_0 h f, dir_31_1 h f]
  have h32 : dirSum (N+1) f (0,1,-1) = S := by
    obtain ⟨h, rfl | rfl⟩ := Nat.even_or_odd' N
    exacts [dir_32_0 h f, dir_32_1 h f]
  have h : edgeSum (N+1) f = 12 • S := by
    simp only [edgeSum, dirs, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, h01, h02, h03, h10, h12, h13, h20, h21, h23, h30, h31, h32]
    abel
  rw [h, show S = _ from canon N f]
  rw [show 24*N = 12*(2*N) by ring, show 24*(N*(N+1)) = 12*(2*(N*(N+1))) by ring]
  simp only [smul_add, smul_smul]

/-- **Energy of every closed layer.** For shares `s t o` in a commutative ring, the sum over the
edges of `L_n` is the corpus polynomial `layerEdgeEnergy` at `n`. -/
theorem edge_sum_eq_layerEdgeEnergy {R : Type*} [CommRing R] (N : ℕ) (s : ℕ → ℕ → R) :
    edgeSum (N+1) s = 2 * PreTranscription.T2N44CellGluingLayers.layerEdgeEnergy
      (s 1 0) (s 0 1) (s 1 1) (s 2 2) ((N : R) + 1) := by
  have b := congrArg (Nat.cast : ℕ → R) (bulk N)
  rw [edge_sum]
  generalize ∑ i ∈ range N, ∑ j ∈ range N, cN N (i+1) (j+1) = S at *
  simp only [nsmul_eq_mul, PreTranscription.T2N44CellGluingLayers.layerEdgeEnergy]
  push_cast at b ⊢
  linear_combination 4 * s 2 2 * b

end QOU.Nuclear.ClosedLayer
