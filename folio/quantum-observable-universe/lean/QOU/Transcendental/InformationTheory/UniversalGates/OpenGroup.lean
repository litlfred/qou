import QOU.Transcendental.SolovayKitaev.TangentLimit

/-!
# A closed group with every skew direction is open

Y. Shi, Both Toffoli and controlled-NOT need little help to do universal quantum computation,
Quantum Inf. Comput. 3 (2003), 84–92, arXiv:quant-ph/0205115v2.

Archimedean step: T3 `exists_ball_of_tangent`
-/

set_option autoImplicit false

open scoped BigOperators
open Filter Topology

namespace QOU.InformationTheory

section
variable {𝓡 : Type*} [NormedRing 𝓡] [NormedAlgebra ℝ 𝓡] [StarRing 𝓡] [CStarRing 𝓡]
  [StarModule ℝ 𝓡] [Nontrivial 𝓡] [FiniteDimensional ℝ 𝓡]

/-- **A closed group with every skew direction is open.** -/
theorem exists_ball_of_tangent {K : Subgroup (unitary 𝓡)} (hK : IsClosed (K : Set (unitary 𝓡)))
    (h : ∀ X : 𝓡, star X = -X → X ∈ tangentSpace K) :
    ∃ r : ℝ, 0 < r ∧ ∀ u : unitary 𝓡, ‖(u : 𝓡) - 1‖ ≤ r → u ∈ K := by
  by_contra hcon
  push_neg at hcon
  have : CompactSpace (unitary 𝓡) := isCompact_iff_compactSpace.1 isCompact_unitary
  choose u hu huK using fun j : ℕ => hcon (1 / ((j : ℝ) + 1)) (by positivity)
  have hnear : ∀ j, ∃ g ∈ K, ∀ g' ∈ K, ‖(u j : 𝓡) - g‖ ≤ ‖(u j : 𝓡) - g'‖ := by
    intro j
    obtain ⟨g, hg, hmin⟩ := hK.isCompact.exists_isMinOn ⟨1, K.one_mem⟩
      (f := fun g : unitary 𝓡 => ‖(u j : 𝓡) - g‖) (by fun_prop)
    exact ⟨g, hg, fun g' hg' => hmin hg'⟩
  choose g hg hmin using hnear
  have hd : ∀ a b c : unitary 𝓡, ‖((a * b : unitary 𝓡) : 𝓡) - (a * c : unitary 𝓡)‖ =
      ‖(b : 𝓡) - c‖ := fun a b c => by
    rw [Submonoid.coe_mul, Submonoid.coe_mul, ← mul_sub, CStarRing.norm_coe_unitary_mul]
  let y : ℕ → unitary 𝓡 := fun j => (g j)⁻¹ * u j
  have hyn : ∀ j, ∀ k ∈ K, ‖(y j : 𝓡) - 1‖ ≤ ‖(y j : 𝓡) - k‖ := by
    intro j k hk
    have h1 := hmin j (g j * k) (K.mul_mem (hg j) hk)
    have h2 := hd (g j) (y j) 1
    have h3 := hd (g j) (y j) k
    simp only [y, mul_inv_cancel_left, mul_one, OneMemClass.coe_one] at h2 h3 ⊢
    rw [← h2, ← h3]; exact h1
  have hy1 : ∀ j, y j ≠ 1 := fun j hj => huK j (by
    have : g j = u j := by simpa [y, inv_mul_eq_one] using hj
    rw [← this]; exact hg j)
  have hy0 : Tendsto (fun j => ‖(y j : 𝓡) - 1‖) atTop (𝓝 0) := by
    refine squeeze_zero (fun _ => norm_nonneg _) (fun j => ?_)
      tendsto_one_div_add_atTop_nhds_zero_nat
    have h1 := hmin j 1 K.one_mem
    have h2 := hd (g j) (y j) 1
    simp only [y, mul_inv_cancel_left, mul_one, OneMemClass.coe_one] at h1 h2 ⊢
    rw [← h2]; exact h1.trans (hu j)
  obtain ⟨X, φ, hX, -, hφ, hlim⟩ := exists_tangent_of_tendsto_one (K := ⊤) isClosed_univ
    (fun _ => trivial) hy1 hy0
  obtain ⟨c, hc, H⟩ := h X (star_eq_neg_of_mem_tangentSpace hX)
  have hy0' := hy0.comp hφ.tendsto_atTop
  have hl2 : Tendsto (fun j => ‖(‖(y (φ j) : 𝓡) - 1‖)⁻¹ • ((y (φ j) : 𝓡) - 1) - X‖ +
      c * ‖(y (φ j) : 𝓡) - 1‖) atTop (𝓝 0) := by
    have h1 := (tendsto_iff_norm_sub_tendsto_zero.1 hlim).add (hy0'.const_mul c)
    simpa using h1
  obtain ⟨j, hj⟩ := (hl2.eventually (gt_mem_nhds (show (0 : ℝ) < 1 by norm_num))).exists
  set e := ‖(y (φ j) : 𝓡) - 1‖ with he
  have he0 : 0 < e := norm_pos_iff.2 (sub_ne_zero.2 fun h => hy1 _ (Subtype.ext h))
  obtain ⟨k, hk, hkt⟩ := H e
  have h1 := hyn (φ j) k hk
  have h2 : ‖(y (φ j) : 𝓡) - k‖ ≤ e * ‖e⁻¹ • ((y (φ j) : 𝓡) - 1) - X‖ + c * e ^ 2 := by
    have e1 : (y (φ j) : 𝓡) - k = e • (e⁻¹ • ((y (φ j) : 𝓡) - 1) - X) - ((k : 𝓡) - 1 - e • X) := by
      rw [smul_sub, smul_smul, mul_inv_cancel₀ he0.ne', one_smul]; abel
    rw [e1]
    refine (norm_sub_le _ _).trans (add_le_add ?_ hkt)
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos he0]
  have h3 : e * (‖e⁻¹ • ((y (φ j) : 𝓡) - 1) - X‖ + c * e) < e * 1 := by gcongr
  rw [← he] at h1
  nlinarith

omit [StarModule ℝ 𝓡] in

end

end QOU.InformationTheory
