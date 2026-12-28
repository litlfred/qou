import QOU.Transcendental.MassTheory.VertexExponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
# The photon vertex on the two-dimensional Hecke block: every item

`prop:photon-vertex-sl2` with the paragraph after its proof.
Archimedean step: T1 photon_vertex_sl2_every_item
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory

open QOU.QBeta.PhotonVertexEigenphase QOU.MassTheory.Backing.PauliFactorWedderburn
open QOU.MassTheory.Backing

universe u

/-- **`prop:photon-vertex-sl2`, every item.** Let `h = q - q⁻¹` and let `V` be the vertex.
(1) Over every commutative ring, on every two-dimensional Hecke block, and one exists: `det V = 1`,
`tr V = -(1 + h²) = 2 - [3]_q`, and both characters send `σ₀σ₁⁻¹` to `1`.
(2) Over an ordered commutative ring `tr V` is above, at or below `-2` when `h²` is below, at or above `1`, and for
`q > 0` `h < 1` means `q² < q + 1`.
(3) Over `ℝ`, if `h² < 1`, then `V = cos θ + sin θ J = exp (θ J)` with `J² = -1`, `tr J = 0`, and
`2 cos θ = tr V`. If `h = 0`, then `θ = 2π/3` and `V³ = 1`.
(4) If `h² = 1`, then `(-V - 1)² = 0`; if `h² > 1`, then `tr (-V) > 2`. In the Specht form with `h² ≥ 1` the vertex is
not `-1` and is not `exp X` for any real `X`.
(5) For `q = exp ħ`: `tr V = 1 - 2 cosh 2ħ = -1 - 4 sinh² ħ`, an even function of `ħ` with derivative `0` at `0`. -/
theorem photon_vertex_sl2_every_item :
    (∀ {K : Type u} [CommRing K] {q q' : K} (hq : q * q' = 1),
      Nonempty (HeckeBlock (q - q')) ∧ (∀ B : HeckeBlock (q - q'), (vertex B).det = 1 ∧
        (vertex B).trace = -(1 + (q - q') ^ 2) ∧ (vertex B).trace = 2 - (q ^ 2 + 1 + q' ^ 2)) ∧
      trivialChar hq (gen (q := q) (q' := q') (0 : Fin 2) * genInv 1) = 1 ∧
      signChar hq (gen (q := q) (q' := q') (0 : Fin 2) * genInv 1) = 1) ∧
    (∀ {K : Type u} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {q q' : K} (_ : q * q' = 1),
      (∀ B : HeckeBlock (q - q'), (-2 < (vertex B).trace ↔ (q - q') ^ 2 < 1) ∧
        ((vertex B).trace = -2 ↔ (q - q') ^ 2 = 1) ∧ ((vertex B).trace < -2 ↔ 1 < (q - q') ^ 2)) ∧
      (0 < q → (q - q' < 1 ↔ q ^ 2 < q + 1))) ∧
    (∀ {h : ℝ} (B : HeckeBlock h),
      (h ^ 2 < 1 → ∃ (θ : ℝ) (J : type_of% (vertex B)), J * J = -1 ∧ J.trace = 0 ∧ (θ • J).trace = 0 ∧
        (vertex B).trace = 2 * Real.cos θ ∧ vertex B = Real.cos θ • 1 + Real.sin θ • J ∧
        vertex B = NormedSpace.exp ℝ (θ • J) ∧ (h = 0 → θ = 2 * Real.pi / 3 ∧ vertex B ^ 3 = 1)) ∧
      (h ^ 2 = 1 → (-vertex B - 1) * (-vertex B - 1) = 0) ∧ (1 < h ^ 2 → 2 < (-vertex B).trace)) ∧
    (∀ {q q' : ℝ} (hq : q * q' = 1), 1 ≤ (q - q') ^ 2 →
      vertex (PhotonVertexSl2.spechtBlock hq) ≠ -1 ∧
      ¬ ∃ X : type_of% (vertex (PhotonVertexSl2.spechtBlock hq)),
        vertex (PhotonVertexSl2.spechtBlock hq) = NormedSpace.exp ℝ X) ∧
    ∃ t : ℝ → ℝ, (∀ (x : ℝ) (B : HeckeBlock (Real.exp x - Real.exp (-x))), (vertex B).trace = t x) ∧
      (∀ x, t x = 1 - 2 * Real.cosh (2 * x) ∧ t x = -1 - 4 * Real.sinh x ^ 2 ∧ t (-x) = t x) ∧
      HasDerivAt t 0 0 := by
  refine ⟨fun hq => ⟨⟨PhotonVertexSl2.spechtBlock hq⟩, fun B => ⟨det_vertex B, trace_vertex B,
      PhotonVertexSl2.trace_vertex_eq_two_sub_qint hq B⟩, PhotonVertexSl2.one_dim_chars_vertex hq⟩,
    fun hq => ⟨fun B => PhotonVertexSl2.vertex_trace_trichotomy B, PhotonVertexSl2.h_lt_one_iff' hq⟩,
    fun {h} B => ⟨fun hh => ?_, fun hh => ?_, fun hh => ?_⟩, fun {q q'} hq hh => ⟨fun h1 => ?_, ?_⟩,
    fun x => -1 - 4 * Real.sinh x ^ 2, fun x B => ?_, fun x => ⟨?_, rfl, ?_⟩, ?_⟩
  · obtain ⟨θ, J, h1, h2, h3, h4, h5, h6, h7, h8⟩ := vertex_eq_exp B hh
    refine ⟨θ, J, h1, h2, h3, h6, h7, h8, fun h0 => ⟨?_, ?_⟩⟩
    · rw [trace_vertex B, h0] at h6
      have e : Real.cos θ = Real.cos (2 * Real.pi / 3) := by
        rw [show 2 * Real.pi / 3 = Real.pi - Real.pi / 3 by ring, Real.cos_pi_sub, Real.cos_pi_div_three]
        linarith
      exact Real.injOn_cos ⟨h4, h5⟩ ⟨by positivity, by linarith [Real.pi_pos]⟩ e
    · have h9 := (PhotonVertexRoots.cayley B).1
      have e : vertex B * vertex B = -vertex B - 1 := by
        rw [h9, show -(1 + h ^ 2) = -1 by rw [h0]; ring]; module
      rw [pow_succ, pow_two, e, sub_mul, neg_mul, e]; noncomm_ring
  · have h1 := (PhotonVertexRoots.cayley B).2
    rw [hh, sub_self, zero_smul] at h1
    rw [← h1]; noncomm_ring
  · rw [Matrix.trace_neg, trace_vertex B]; linarith
  · have h1 := congrFun (congrFun h1 0) 1
    simp [vertex, PhotonVertexSl2.spechtBlock, PhotonVertexSl2.S0, PhotonVertexSl2.S1,
      Matrix.mul_apply, Fin.sum_univ_two] at h1
    rw [h1, mul_zero] at hq
    exact zero_ne_one hq
  · rintro ⟨X, hX⟩
    refine (PhotonVertexRoots.no_square_root (K := ℝ)).2 hq hh ⟨NormedSpace.exp ℝ ((2 : ℝ)⁻¹ • X), ?_⟩
    rw [hX, ← Matrix.exp_add_of_commute ℝ _ _ (Commute.refl _), ← add_smul]
    norm_num
  · show _ = -1 - 4 * Real.sinh x ^ 2
    rw [trace_vertex B, Real.sinh_eq]; ring
  · show -1 - 4 * Real.sinh x ^ 2 = _
    rw [Real.cosh_two_mul, Real.cosh_sq]; ring
  · show -1 - 4 * Real.sinh (-x) ^ 2 = -1 - 4 * Real.sinh x ^ 2
    rw [Real.sinh_neg, neg_sq]
  · have h1 := (((Real.hasDerivAt_sinh 0).pow 2).const_mul 4).const_sub (-1)
    simpa using h1

end QOU.Transcendental.MassTheory
