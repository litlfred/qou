import QOU.MassTheory.Backing.PhotonVertexSl2

/-!
# The vertex on the two-dimensional block: roots, unipotent and hyperbolic cases

For `prop:photon-vertex-sl2`, the paragraph after the proof. In `SL₂` of an ordered ring a square has trace
at least `-2`, and a square with trace `-2` is `-1`. An exponential `exp X` is the square of
`exp (X/2)`, so a vertex with `h² ≥ 1` is not an exponential.
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.PhotonVertexRoots

open QOU.QBeta.PhotonVertexEigenphase

universe u

/-- `V² = tr(V) V - 1` and `(V + 1)² = (tr V + 2) V` in `SL₂` of a commutative ring. -/
theorem cayley {K : Type u} [CommRing K] {h : K} (B : HeckeBlock h) :
    vertex B * vertex B = -(1 + h ^ 2) • vertex B - 1 ∧
      (vertex B + 1) * (vertex B + 1) = (1 - h ^ 2) • vertex B := by
  have ht := trace_vertex B
  have hd := det_vertex B
  set V := vertex B
  have hCH : V * V = -(1 + h ^ 2) • V - 1 := by
    rw [Matrix.trace_fin_two] at ht
    rw [Matrix.det_fin_two] at hd
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> grind
  refine ⟨hCH, ?_⟩
  have e : (V + 1) * (V + 1) = V * V + (2 : K) • V + 1 := by
    simp only [add_mul, mul_add, one_mul, mul_one]; module
  rw [e, hCH]; module

/-- **No square root at or beyond the boundary.** Over an ordered commutative ring let `V` be the vertex of
a block with `h² ≥ 1`, and `W` with `W² = V`. Then `V = -1` and `h² = 1`. In the Specht form
`V` is never `-1`, so there no such `W` exists. -/
theorem no_square_root {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] :
    (∀ {h : K} (B : HeckeBlock h), 1 ≤ h ^ 2 → ∀ W : type_of% (vertex B), W * W = vertex B →
      h ^ 2 = 1 ∧ vertex B = -1) ∧
    ∀ {q q' : K} (hq : q * q' = 1), 1 ≤ (q - q') ^ 2 →
      ¬ ∃ W : type_of% (vertex (PhotonVertexSl2.spechtBlock hq)),
        W * W = vertex (PhotonVertexSl2.spechtBlock hq) := by
  have key : ∀ {h : K} (B : HeckeBlock h), 1 ≤ h ^ 2 → ∀ W : type_of% (vertex B),
      W * W = vertex B → h ^ 2 = 1 ∧ vertex B = -1 := by
    intro h B hh W hWV
    have ht := trace_vertex B
    have hsq : (W * W).trace = W.trace ^ 2 - 2 * W.det := by
      rw [Matrix.det_fin_two]
      simp only [Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two]
      ring
    have h0 := sq_nonneg W.trace
    have hW : W.det = 1 := by
      have hd : W.det * W.det = 1 := by rw [← Matrix.det_mul, hWV, det_vertex B]
      rcases mul_self_eq_one_iff.1 hd with h | h
      · exact h
      · rw [hWV, ht, h] at hsq; linarith
    rw [hWV, ht, hW] at hsq
    have h1 : h ^ 2 = 1 := by linarith
    have h2 : W.trace = 0 := by
      have : W.trace ^ 2 = 0 := by linarith
      exact pow_eq_zero_iff (two_ne_zero) |>.1 this
    refine ⟨h1, ?_⟩
    rw [← hWV]
    rw [Matrix.trace_fin_two] at h2
    rw [Matrix.det_fin_two] at hW
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
    · linear_combination W 0 0 * h2 - hW
    · linear_combination W 0 1 * h2
    · linear_combination W 1 0 * h2
    · linear_combination W 1 1 * h2 - hW
  refine ⟨key, fun {q q'} hq hh ⟨W, hWV⟩ => ?_⟩
  have h1 := congrFun (congrFun (key _ hh W hWV).2 0) 1
  have h2 : q' = 0 := by
    simp [vertex, PhotonVertexSl2.spechtBlock, PhotonVertexSl2.S0, PhotonVertexSl2.S1,
      Matrix.mul_apply, Fin.sum_univ_two] at h1
    exact h1
  rw [h2, mul_zero] at hq
  exact zero_ne_one hq

end QOU.MassTheory.Backing.PhotonVertexRoots
