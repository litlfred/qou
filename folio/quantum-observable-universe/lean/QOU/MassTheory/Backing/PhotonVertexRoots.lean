import QOU.MassTheory.Backing.PhotonVertexSl2
import MathlibExt.SL2ChebyshevTrace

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
  have hCH : vertex B * vertex B = -(1 + h ^ 2) • vertex B - 1 := by
    rw [← pow_two, SL2ChebyshevTrace.sq_eq_trace_smul_sub_det_smul, trace_vertex B, det_vertex B, one_smul]
  refine ⟨hCH, ?_⟩
  have e : (vertex B + 1) * (vertex B + 1) = vertex B * vertex B + (2 : K) • vertex B + 1 := by
    simp only [add_mul, mul_add, one_mul, mul_one]; module
  rw [e, hCH]; module

/-- In the Specht form the vertex is not `-1`: from `V = -1` one gets `S₀ = -S₁`, but `S₀` has the entry `1`
where `S₁` has the entry `0`. -/
theorem specht_vertex_ne {K : Type u} [CommRing K] [Nontrivial K] {q q' : K} (hq : q * q' = 1) :
    vertex (PhotonVertexSl2.spechtBlock hq) ≠ -1 := by
  intro h
  have h1 : PhotonVertexSl2.S0 q q' = -PhotonVertexSl2.S1 q q' := by
    have h3 : ((PhotonVertexSl2.spechtBlock hq).S1 - (q - q') • 1) * (PhotonVertexSl2.spechtBlock hq).S1 = 1 := by
      rw [sub_mul, (PhotonVertexSl2.spechtBlock hq).hecke1, smul_mul_assoc, one_mul, add_sub_cancel_left]
    have h4 := congrArg (· * (PhotonVertexSl2.spechtBlock hq).S1) h
    simp only [vertex, mul_assoc, h3, mul_one, neg_mul, one_mul] at h4
    exact h4
  have h5 := congrFun (congrFun h1 0) 1
  simp [PhotonVertexSl2.S0, PhotonVertexSl2.S1] at h5

/-- **No square root at or beyond the boundary.** Over an ordered commutative ring let `V` be the vertex of
a block with `h² ≥ 1`, and `W` with `W² = V`. Then `V = -1` and `h² = 1`. In the Specht form
`V` is never `-1`, so no such `W` exists there. -/
theorem no_square_root {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] :
    (∀ {h : K} (B : HeckeBlock h), 1 ≤ h ^ 2 → ∀ W : type_of% (vertex B), W * W = vertex B →
      h ^ 2 = 1 ∧ vertex B = -1) ∧
    ∀ {q q' : K} (hq : q * q' = 1), 1 ≤ (q - q') ^ 2 →
      ¬ ∃ W : type_of% (vertex (PhotonVertexSl2.spechtBlock hq)),
        W * W = vertex (PhotonVertexSl2.spechtBlock hq) := by
  have key : ∀ {h : K} (B : HeckeBlock h), 1 ≤ h ^ 2 → ∀ W : type_of% (vertex B),
      W * W = vertex B → h ^ 2 = 1 ∧ vertex B = -1 := by
    intro h B hh W hWV
    have hsq := SL2ChebyshevTrace.trace_sq_fin2 W
    have hCH := SL2ChebyshevTrace.sq_eq_trace_smul_sub_det_smul W
    rw [pow_two, hWV] at hsq hCH
    rw [trace_vertex B] at hsq
    have h0 := sq_nonneg W.trace
    have hW : W.det = 1 := by
      have hd : W.det * W.det = 1 := by rw [← W.det_mul, hWV, det_vertex B]
      rcases mul_self_eq_one_iff.1 hd with h | h
      · exact h
      · rw [h] at hsq; linarith
    rw [hW] at hsq
    have h1 : h ^ 2 = 1 := by linarith
    have h2 : W.trace = 0 := pow_eq_zero_iff two_ne_zero |>.1 (by linarith)
    exact ⟨h1, by rw [hCH, h2, hW, zero_smul, one_smul, zero_sub]⟩
  exact ⟨key, fun hq hh ⟨W, hWV⟩ => specht_vertex_ne hq (key _ hh W hWV).2⟩

end QOU.MassTheory.Backing.PhotonVertexRoots
