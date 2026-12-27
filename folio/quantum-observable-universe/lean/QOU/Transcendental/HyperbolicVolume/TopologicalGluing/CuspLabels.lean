import QOU.Transcendental.HyperbolicVolume.Cusped.CuspSystem
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsPairing
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.SbdMemGlue
import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.Tile

/-!
# Labels of a triangulated cusped manifold by cusps

Let `M = Γ\H³` with cusps be glued from ideal tetrahedra, with lifts `s i` to `H³` whose ends lie in the horoballs of the
cusps `c i v`. Let `k` take the points of `H³` to cusps, compatibly with `Γ` and with the horoballs. Label the point `x` of the
tetrahedron `i` by `k (s i x)`, and the vertex `v` by `c i v`. Then all points near `v` have the label `c i v`, and the labels
of glued points differ by an element of `Γ`, the same for each face.

**Why.** Two lifts of a face differ by one element of `Γ`. It takes the horoball at an end of the face to the horoball at
the glued end.

Archimedean step: T3 exists_cuspLabels
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume.TopologicalGluing

open Set QOU.FluidDynamics QOU.Core.IdealGluingCombinatorics MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.LabelledSubdivision

/-- The point at distance `ε` from the vertex `v` on the edge from `v` to `w`. -/
def edgePt {v w : Fin 4} (hvw : v ≠ w) {ε : ℝ} (h0 : 0 < ε) (h1 : ε < 1) : IdealSimplex :=
  ⟨fun m => (if m = v then 1 - ε else 0) + if m = w then ε else 0, ⟨fun m => by
      dsimp only; split_ifs <;> linarith, by
      rw [Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ v, Finset.sum_ite_eq' Finset.univ w,
        if_pos (Finset.mem_univ _), if_pos (Finset.mem_univ _)]; ring⟩, fun m => by
      dsimp only
      split_ifs with h2 h3 h3
      · exact absurd (h2.symm.trans h3) hvw
      · linarith
      · linarith
      · norm_num⟩

/-- **The labels by cusps.** -/
theorem exists_cuspLabels {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3] {φ : Γ → SL2}
    {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ) {n : ℕ} {G : Gluing n} (hG : G.WellFormed)
    {p : C(H3, GluedSimplices G)} (hc : IsCoveringMap p) (hs : Function.Surjective p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') {s : Fin n → IdealSimplex → H3} (hsc : ∀ i, Continuous (s i))
    (hps : ∀ i x, p (s i x) = Quot.mk _ (i, x)) {c : Fin n → Fin 4 → S}
    (hend : ∀ i v, ∃ e > 0, ∀ x : IdealSimplex, 1 - e < x.1 v → horo (cuspVec pt κ (c i v)) (s i x) < 0)
    {k : H3 → S} (hk : ∀ (γ : Γ) y, k (γ • y) = γ • k y) (hkB : ∀ c y, horo (cuspVec pt κ c) y < 0 → k y = c) :
    ∃ (L : Fin n → (lab S).S 3) (e : ℝ), 0 < e ∧
      (∀ (i) (t : Δ 3) (ht : ∀ j, (t.1 j : ℝ) ≠ 1), (show Δ 3 → S from L i) t = k (s i (toIdeal t ht))) ∧
      (∀ (i) (v : Fin 4) (t : Δ 3), 1 - e < (t.1 v : ℝ) → (show Δ 3 → S from L i) t = c i v) ∧
      ∀ i j, ∃ g : Γ, ∀ x y : Δ 3, x.1 j = 0 → (∀ m, y.1 (G.perm i j m) = x.1 m) →
        (show Δ 3 → S from L i) x = g • (show Δ 3 → S from L (G.partner i j).1) y := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  have hH := h.toHoro.1
  -- one distance for all ends
  obtain ⟨e, he, he1, hE⟩ : ∃ e : ℝ, 0 < e ∧ e ≤ 1 / 2 ∧ ∀ i v (x : IdealSimplex), 1 - e < x.1 v →
      horo (cuspVec pt κ (c i v)) (s i x) < 0 := by
    choose E hE0 hE using hend
    rcases isEmpty_or_nonempty (Fin n) with hn | hn
    · exact ⟨1 / 2, by norm_num, le_rfl, fun i => (hn.false i).elim⟩
    obtain ⟨a, ha⟩ := Finite.exists_min fun a : Fin n × Fin 4 => E a.1 a.2
    refine ⟨min (E a.1 a.2) (1 / 2), lt_min (hE0 _ _) (by norm_num), min_le_right _ _, fun i v x hx => hE i v x ?_⟩
    have := ha (i, v)
    have := min_le_left (E a.1 a.2) (1 / 2)
    simp only at *
    linarith
  -- at most one coordinate is large
  have huniq : ∀ (t : Δ 3) (v w : Fin 4), 1 / 2 < (t.1 v : ℝ) → (t.1 w : ℝ) = 1 → v = w := fun t v w hv hw => by
    by_contra hne
    have h1 : ∑ j : Fin 4, (t.1 j : ℝ) = 1 := by
      have := congrArg NNReal.toReal (sum_coord t)
      rwa [NNReal.coe_sum, NNReal.coe_one] at this
    have h2 := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ {v, w}) fun m _ _ => (t.1 m).2
    rw [Finset.sum_pair hne] at h2
    change (t.1 v : ℝ) + (t.1 w : ℝ) ≤ ∑ j : Fin 4, (t.1 j : ℝ) at h2
    linarith
  have hex : ∀ (i : Fin n) (t : Δ 3), ∃ a : S, (∀ ht : ∀ j, (t.1 j : ℝ) ≠ 1, a = k (s i (toIdeal t ht))) ∧
      ∀ v : Fin 4, (t.1 v : ℝ) = 1 → a = c i v := fun i t => by
    by_cases ht : ∀ j, (t.1 j : ℝ) ≠ 1
    · exact ⟨k (s i (toIdeal t ht)), fun _ => rfl, fun v hv => absurd hv (ht v)⟩
    · obtain ⟨w, hw⟩ := not_forall.1 ht
      rw [not_not] at hw
      exact ⟨c i w, fun ht' => absurd ht' ht, fun v hv => by rw [huniq t v w (by rw [hv]; norm_num) hw]⟩
  choose L hL1 hL2 using hex
  have hnear : ∀ i (v : Fin 4) (t : Δ 3), 1 - e < (t.1 v : ℝ) → L i t = c i v := fun i v t htv => by
    by_cases ht : ∀ j, (t.1 j : ℝ) ≠ 1
    · rw [hL1 i t ht]
      exact hkB _ _ (hE i v (toIdeal t ht) htv)
    · obtain ⟨w, hw⟩ := not_forall.1 ht
      rw [not_not] at hw
      rw [huniq t v w (by linarith) hw]
      exact hL2 i t w hw
  refine ⟨L, e, he, hL1, hnear, fun i j => ?_⟩
  -- the element of `Γ` of the face
  have hq : IsHyperbolicCover p :=
    { cov := hc, surj := hs
      deck := fun y y' hyy => by
        obtain ⟨γ, hγ⟩ := (hp y y').1 hyy
        exact ⟨fun z => γ • z, isometry_smul H3 γ, fun z => ((hp z _).2 ⟨γ, rfl⟩).symm, hγ⟩ }
  have hsc' : Continuous fun a : Fin n × IdealSimplex => s a.1 a.2 :=
    continuous_prod_of_discrete_left.2 hsc
  obtain ⟨f, hf, hfs⟩ := exists_pairing hG hq hsc' (fun a => hps a.1 a.2) i j
  obtain ⟨γ, hγ⟩ := (hp basePt (f basePt)).1 (hf basePt).symm
  have hγf : ∀ z, γ • z = f z := congrFun (hc.eq_of_comp_eq (isometry_smul H3 γ).continuous f.continuous
    (funext fun z => ((hp z _).2 ⟨γ, rfl⟩).symm.trans (hf z).symm) basePt hγ)
  have hface : ∀ x y : IdealSimplex, FaceGlue G j (i, x) ((G.partner i j).1, y) → s i x = γ⁻¹ • s (G.partner i j).1 y :=
    fun x y hxy => by
      rw [eq_inv_smul_iff, hγf]
      exact hfs (i, x) (_, y) rfl hxy
  have hinv : ∀ m, G.perm i j (G.perm (G.partner i j).1 (G.partner i j).2 m) = m := fun m => by
    have h := hG.2.2.2.1 (G.partner i j).1 (G.partner i j).2 m
    rwa [hG.2.1 i j] at h
  have hinj : Function.Injective (G.perm i j) :=
    Function.LeftInverse.injective (g := G.perm (G.partner i j).1 (G.partner i j).2) (hG.2.2.2.1 i j)
  refine ⟨γ⁻¹, fun x y hx hxy => ?_⟩
  show L i x = γ⁻¹ • L (G.partner i j).1 y
  by_cases ht : ∀ m, (x.1 m : ℝ) ≠ 1
  · have ht' : ∀ m, (y.1 m : ℝ) ≠ 1 := fun m => by rw [← hinv m, hxy]; exact ht _
    rw [hL1 i x ht, hL1 _ y ht', ← hk]
    exact congrArg k (hface _ _ ⟨NNReal.coe_eq_zero.2 hx, rfl, fun m => congrArg NNReal.toReal (hxy m)⟩)
  · obtain ⟨v, hv⟩ := not_forall.1 ht
    rw [not_not] at hv
    have hvj : v ≠ j := fun hvj => by rw [hvj, hx] at hv; norm_num at hv
    have hv' : (y.1 (G.perm i j v) : ℝ) = 1 := by rw [hxy]; exact hv
    rw [hL2 i x v hv, hL2 _ y _ hv']
    -- a point near `v` on an edge of the face
    obtain ⟨w, hw⟩ : ∃ w : Fin 4, w ≠ v ∧ w ≠ j := by
      have : ∀ v j : Fin 4, ∃ w, w ≠ v ∧ w ≠ j := by decide
      exact this v j
    have he2 : e / 2 < 1 := by linarith
    have hπ : G.perm i j v ≠ G.perm i j w := fun h => hw.1 (hinj h).symm
    let z := edgePt hw.1.symm (half_pos he) he2
    let z' := edgePt hπ (half_pos he) he2
    have hz : FaceGlue G j (i, z) ((G.partner i j).1, z') :=
      ⟨by simp [z, edgePt, hvj.symm, hw.2.symm], rfl, fun m => by simp [z, z', edgePt, hinj.eq_iff]⟩
    have h1 : horo (cuspVec pt κ (c i v)) (s i z) < 0 := hE i v z (by simp [z, edgePt, hw.1.symm]; linarith)
    have h2 : horo (cuspVec pt κ (c (G.partner i j).1 (G.perm i j v))) (s (G.partner i j).1 z') < 0 :=
      hE _ _ z' (by simp [z', edgePt, hπ]; linarith)
    refine h.disj _ _ (s i z) h1 ?_
    rw [hface z z' hz]
    exact (hH.inv γ⁻¹ _ _).trans_lt h2

end QOU.HyperbolicVolume.TopologicalGluing

end
