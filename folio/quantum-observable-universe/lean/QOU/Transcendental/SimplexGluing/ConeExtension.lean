import Mathlib.Analysis.Convex.Gauge
import Mathlib.Analysis.Normed.Module.Basic

/-!
# SimplexGluing: a map of the boundary of a convex body extends to the body

* `exists_cone_extension`: let `K` be a compact convex set in a normed space, with `0` in its interior. A
  homeomorphism of the boundary of `K` extends to a homeomorphism of `K`, by coning from `0`.

Archimedean step: T3 `exists_cone_extension`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **A map of the boundary of a convex body extends to the body.** -/
theorem exists_cone_extension {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {K : Set E} (hc : Convex ℝ K)
    (hK : IsCompact K) (h0 : K ∈ 𝓝 0) (h : {x // x ∈ frontier K} ≃ {x // x ∈ frontier K}) (ch : Continuous h)
    (ch' : Continuous h.symm) :
    ∃ H : E ≃ E, Continuous H ∧ Continuous H.symm ∧ (∀ x, H x ∈ K ↔ x ∈ K) ∧ (∀ x, H x.1 = (h x).1) ∧
      ∀ x, H.symm x.1 = (h.symm x).1 := by
  have hb : Bornology.IsVonNBounded ℝ K := NormedSpace.isVonNBounded_of_isBounded ℝ hK.isBounded
  have ha : Absorbent ℝ K := absorbent_nhds_zero h0
  let N : E → ℝ := gauge K
  have cN : Continuous N := continuous_gauge hc h0
  have N0 : N 0 = 0 := gauge_zero
  have Npos : ∀ {x}, x ≠ 0 → 0 < N x := fun hx => (gauge_pos ha hb).2 hx
  have Nsm : ∀ {r : ℝ} (x : E), 0 ≤ r → N (r • x) = r * N x := fun x hr => gauge_smul_of_nonneg hr x
  have N1 : ∀ {x}, N x = 1 ↔ x ∈ frontier K := gauge_eq_one_iff_mem_frontier hc h0
  have NK : ∀ {x}, N x ≤ 1 ↔ x ∈ K := fun {x} => by
    have := gauge_le_one_iff_mem_closure (x := x) hc h0
    rwa [hK.isClosed.closure_eq] at this
  have unit : ∀ {x : E}, x ≠ 0 → (N x)⁻¹ • x ∈ frontier K := fun hx => N1.1 (by
    rw [Nsm _ (inv_nonneg.2 (Npos hx).le), inv_mul_cancel₀ (Npos hx).ne'])
  -- One direction.
  have key : ∀ h : {x // x ∈ frontier K} → {x // x ∈ frontier K}, Continuous h →
      ∃ H : E → E, Continuous H ∧ (∀ x, N (H x) = N x) ∧ H 0 = 0 ∧
        ∀ x (hx : x ≠ 0), H x = N x • (h ⟨(N x)⁻¹ • x, unit hx⟩).1 := by
    intro h ch
    have : ∀ x, ∃ y, (x = 0 → y = 0) ∧ ∀ hx : x ≠ 0, y = N x • (h ⟨(N x)⁻¹ • x, unit hx⟩).1 := fun x => by
      by_cases hx : x = 0
      · exact ⟨0, fun _ => rfl, fun h => absurd hx h⟩
      · exact ⟨N x • (h ⟨(N x)⁻¹ • x, unit hx⟩).1, fun h => absurd h hx, fun _ => rfl⟩
    choose H H0 H1 using this
    have n : ∀ x, N (H x) = N x := fun x => by
      by_cases hx : x = 0
      · rw [H0 x hx, hx]
      · rw [H1 x hx, Nsm _ (Npos hx).le, N1.2 (h _).2, mul_one]
    refine ⟨H, continuous_iff_continuousAt.2 fun x => ?_, n, H0 0 rfl, H1⟩
    by_cases hx : x = 0
    · subst hx
      have t : Filter.Tendsto (fun x => N (H x)) (𝓝 0) (𝓝 0) := by
        simp_rw [n]
        have := cN.tendsto 0
        rwa [N0] at this
      have t' : Filter.Tendsto H (𝓝 0) (Filter.comap (gauge K) (𝓝 0)) := Filter.tendsto_comap_iff.2 t
      rw [comap_gauge_nhds_zero hb h0] at t'
      rwa [ContinuousAt, H0 0 rfl]
    · have o : IsOpen {x : E | x ≠ 0} := isOpen_ne
      refine (continuousOn_iff_continuous_restrict.2 ?_ : ContinuousOn H {x | x ≠ 0}).continuousAt (o.mem_nhds hx)
      have : Continuous fun x : {x : E // x ≠ 0} => N x.1 • (h ⟨(N x.1)⁻¹ • x.1, unit x.2⟩).1 := by
        refine (cN.comp continuous_subtype_val).smul (continuous_subtype_val.comp (ch.comp ?_))
        refine Continuous.subtype_mk (Continuous.smul ?_ continuous_subtype_val) _
        exact (cN.comp continuous_subtype_val).inv₀ fun x => (Npos x.2).ne'
      exact this.congr fun x => (H1 x.1 x.2).symm
  obtain ⟨H, cH, nH, H0, H1⟩ := key h ch
  obtain ⟨J, cJ, nJ, J0, J1⟩ := key h.symm ch'
  -- A map and its inverse.
  have inv : ∀ {h k : {x // x ∈ frontier K} → {x // x ∈ frontier K}} {H J : E → E}, H 0 = 0 → J 0 = 0 →
      (∀ x, N (H x) = N x) → (∀ x (hx : x ≠ 0), H x = N x • (h ⟨(N x)⁻¹ • x, unit hx⟩).1) →
      (∀ x (hx : x ≠ 0), J x = N x • (k ⟨(N x)⁻¹ • x, unit hx⟩).1) → (∀ x, k (h x) = x) → ∀ x, J (H x) = x := by
    intro h k H J H0 J0 n H1 J1 hk x
    by_cases hx : x = 0
    · rw [hx, H0, J0]
    · have hy : H x ≠ 0 := fun e => (Npos hx).ne' (by rw [← n, e, N0])
      have e : (⟨(N (H x))⁻¹ • H x, unit hy⟩ : {x // x ∈ frontier K}) = h ⟨(N x)⁻¹ • x, unit hx⟩ := by
        refine Subtype.ext ?_
        dsimp only
        rw [n, H1 x hx, smul_smul, inv_mul_cancel₀ (Npos hx).ne', one_smul]
      rw [J1 _ hy, e, hk, n, smul_smul, mul_inv_cancel₀ (Npos hx).ne', one_smul]
  have one : ∀ {h : {x // x ∈ frontier K} → {x // x ∈ frontier K}} {H : E → E},
      (∀ x (hx : x ≠ 0), H x = N x • (h ⟨(N x)⁻¹ • x, unit hx⟩).1) → ∀ x, H x.1 = (h x).1 := by
    intro h H H1 x
    have n1 : N x.1 = 1 := N1.2 x.2
    have hx : x.1 ≠ 0 := fun e => one_ne_zero (n1.symm.trans (by rw [e, N0]))
    have e : (⟨(N x.1)⁻¹ • x.1, unit hx⟩ : {x // x ∈ frontier K}) = x := Subtype.ext (by
      dsimp only; rw [n1, inv_one, one_smul])
    rw [H1 _ hx, e, n1, one_smul]
  exact ⟨⟨H, J, inv H0 J0 nH H1 J1 h.symm_apply_apply, inv J0 H0 nJ J1 H1 h.apply_symm_apply⟩, cH, cJ,
    fun x => by rw [← NK, ← NK]; exact iff_of_eq (congrArg (· ≤ 1) (nH x)), one H1, one J1⟩

end QOU.Core.SimplexGluing
