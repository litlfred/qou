import QOU.Transcendental.MathlibExt.KhesinClosed.EdgePieces
import QOU.Transcendental.MathlibExt.KhesinClosed.GridFilling
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

/-!
# The number of crossings does not depend on the disc

Two discs in a compact simply connected 3-manifold have the same boundary curve. Then every closed
curve that crosses both transversally crosses them equally often, with signs (`mSum_eq`). The curve
is filled by small cells. The boundary of a small cell crosses both discs equally often, because
both numbers are the winding number along the common boundary curve (`cell_eq`).

Archimedean step: T2 linking number as an intersection number
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section cell

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M] [IsManifold I ∞ M]

/-- The boundary of a small cell crosses two discs with the same boundary equally often. -/
theorem cell_eq {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {μ : ThreeForm I M} (hμ : IsVolumeForm μ) {G G' : ℂ → M} (hG : IsDisc I G)
    (hG' : IsDisc I G') (hGG : ∀ s, G (ring 0 1 s) = G' (ring 0 1 s)) {e₁ e₂ e₃ e₄ : ℝ → M}
    (hc : CellEnds e₁ e₂ e₃ e₄)
    (hr : ∀ e ∈ ({e₁, e₂, e₃, e₄} : Set (ℝ → M)), MReg I 1 e ∧
      ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source) {X₁ X₂ X₃ X₄ X₁' X₂' X₃' X₄' : Finset (ℂ × ℝ)}
    (h₁ : MCross μ G e₁ 1 X₁) (h₂ : MCross μ G e₂ 1 X₂) (h₃ : MCross μ G e₃ 1 X₃)
    (h₄ : MCross μ G e₄ 1 X₄) (h₁' : MCross μ G' e₁ 1 X₁') (h₂' : MCross μ G' e₂ 1 X₂')
    (h₃' : MCross μ G' e₃ 1 X₃') (h₄' : MCross μ G' e₄ 1 X₄') :
    (mSum μ G e₁ X₁ - mSum μ G' e₁ X₁') + (mSum μ G e₂ X₂ - mSum μ G' e₂ X₂') =
      (mSum μ G e₃ X₃ - mSum μ G' e₃ X₃') + (mSum μ G e₄ X₄ - mSum μ G' e₄ X₄') := by
  obtain ⟨σ, hσ0, hσ⟩ := exists_chart_sign hk hμ
  have hr' : ∀ e ∈ ({e₁, e₂, e₃, e₄} : Set (ℝ → M)), Reg 1 (fun t => k (e t)) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source := fun e he =>
    ⟨(hr e he).1 k hk (hr e he).2, (hr e he).2⟩
  have a1 := windingNo_cell hk hσ0 hσ hG.cont hG.smooth hc hr' h₁ h₂ h₃ h₄
  have a2 := windingNo_cell hk hσ0 hσ hG'.cont hG'.smooth hc hr' h₁' h₂' h₃' h₄'
  have a3 : (fun s => G (ring 0 1 s)) = fun s => G' (ring 0 1 s) := funext hGG
  rw [a3, a2] at a1
  have a4 := Int.cast_injective (α := ℝ) a1
  have a5 : (σ : ℤ) ≠ 0 := by revert hσ0; cases σ <;> decide
  have a6 := mul_left_cancel₀ a5 a4
  linarith

end cell

/-- Every piece of the curve is regular in every chart that contains it. -/
def PReg {M : Type*} [TopologicalSpace M] [ChartedSpace H M] (I : ModelWithCorners ℝ
    KhesinCorrected.E3 H) (b : ℝ → M) : Prop :=
  ∀ u v : ℝ, 0 ≤ u → u < v → v ≤ 1 → MReg I 1 (piece b u v)

/-- A closed curve in a simply connected space contracts. -/
lemma exists_contraction {M : Type*} [TopologicalSpace M] [SimplyConnectedSpace M] {b : ℝ → M}
    (hb : ContinuousOn b (Icc 0 1)) (hbc : b 1 = b 0) :
    ∃ Φ : ℝ × ℝ → M, Continuous Φ ∧ (∀ t ∈ Icc (0 : ℝ) 1, Φ (0, t) = b t) ∧
      (∀ τ, Φ (τ, 1) = Φ (τ, 0)) ∧ ∀ t, Φ (1, t) = b 0 := by
  let p : Path (b 0) (b 0) :=
    { toFun := fun t => b t
      continuous_toFun := hb.restrict
      source' := by simp
      target' := by simp [hbc] }
  obtain ⟨F⟩ := SimplyConnectedSpace.paths_homotopic p (Path.refl (b 0))
  let π : ℝ → unitInterval := projIcc 0 1 zero_le_one
  have hπ : Continuous π := continuous_projIcc
  have h0 : π 0 = 0 := projIcc_left _
  have h1 : π 1 = 1 := projIcc_right _
  refine ⟨fun q => F (π q.1, π q.2), by fun_prop, fun t ht => ?_, fun τ => ?_, fun t => ?_⟩
  · change F (π 0, π t) = b t
    rw [h0, F.apply_zero]
    have : π t = ⟨t, ht⟩ := projIcc_of_mem _ ht
    rw [this]; rfl
  · change F (π τ, π 1) = F (π τ, π 0)
    rw [h0, h1, F.target, F.source]
  · change F (π 1, π t) = b 0
    rw [h1, F.apply_one]; rfl

section main

variable {M : Type*} [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [SimplyConnectedSpace M]

/-- **The number of crossings does not depend on the disc.** -/
theorem mSum_eq (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {μ : ThreeForm I M}
    (hμ : IsVolumeForm μ) {G G' : ℂ → M} (hG : IsDisc I G) (hG' : IsDisc I G')
    (hGG : ∀ s, G (ring 0 1 s) = G' (ring 0 1 s)) {b : ℝ → M} (hb : ContinuousOn b (Icc 0 1))
    (hbc : b 1 = b 0) (hbr : PReg I b) {X X' : Finset (ℂ × ℝ)} (hX : MCross μ G b 1 X)
    (hX' : MCross μ G' b 1 X') : mSum μ G b X = mSum μ G' b X' := by
  obtain ⟨ε, hε, hch⟩ := exists_chart_radius (I := I) (M := M) hI one_pos
  obtain ⟨δ, hδ, hed⟩ := exists_edges hI hμ hG hG' (show 0 < ε / 4 by linarith)
  have hed' : ∀ P Q : M, ∃ (e : ℝ → M) (X X' : Finset (ℂ × ℝ)), P ∈ offDiscs G G' →
      Q ∈ offDiscs G G' → dist P Q < δ → e 0 = P ∧ e 1 = Q ∧ MReg I 1 e ∧
        (∀ t ∈ Icc (0 : ℝ) 1, dist (e t) P < ε / 4) ∧ MCross μ G e 1 X ∧ MCross μ G' e 1 X' ∧
          (P = Q → e = fun _ => P) := fun P Q => by
    by_cases h : P ∈ offDiscs G G' ∧ Q ∈ offDiscs G G' ∧ dist P Q < δ
    · obtain ⟨e, X, X', h1⟩ := hed P h.1 Q h.2.1 h.2.2
      exact ⟨e, X, X', fun _ _ _ => h1⟩
    · exact ⟨fun _ => P, ∅, ∅, fun h1 h2 h3 => absurd ⟨h1, h2, h3⟩ h⟩
  choose e Y Y' he using hed'
  let n : M → M → ℝ := fun P Q =>
    ((mSum μ G (e P Q) (Y P Q) - mSum μ G' (e P Q) (Y' P Q) : ℤ) : ℝ)
  have hdist : ∀ P ∈ offDiscs G G', ∀ Q ∈ offDiscs G G', dist P Q < δ → dist Q P < ε / 4 :=
    fun P hP Q hQ h => by
      obtain ⟨-, h1, -, h2, -⟩ := he P Q hP hQ h
      rw [← h1]
      exact (h2 1 ⟨zero_le_one, le_rfl⟩)
  have hself : ∀ P ∈ offDiscs G G', n P P = 0 := fun P hP => by
    obtain ⟨-, -, -, -, h1, h2, h3⟩ := he P P hP hP (by rwa [dist_self])
    have h4 : Y P P = ∅ := h1.unique (by rw [h3 rfl]; exact mcross_const μ hP.1)
    have h5 : Y' P P = ∅ := h2.unique (by rw [h3 rfl]; exact mcross_const μ hP.2)
    simp only [n, h4, h5, mSum, Finset.sum_empty, sub_self, Int.cast_zero]
  have hcell : ∀ P ∈ offDiscs G G', ∀ Q ∈ offDiscs G G', ∀ R ∈ offDiscs G G',
      ∀ S ∈ offDiscs G G', dist P Q < δ → dist Q R < δ → dist P S < δ → dist S R < δ →
        n P Q + n Q R = n S R + n P S := fun P hP Q hQ R hR S hS d1 d2 d3 d4 => by
    obtain ⟨a1, b1, r1, c1, x1, y1, -⟩ := he P Q hP hQ d1
    obtain ⟨a2, b2, r2, c2, x2, y2, -⟩ := he Q R hQ hR d2
    obtain ⟨a3, b3, r3, c3, x3, y3, -⟩ := he S R hS hR d4
    obtain ⟨a4, b4, r4, c4, x4, y4, -⟩ := he P S hP hS d3
    obtain ⟨k, hk, hs, -⟩ := hch P
    have d5 := hdist P hP Q hQ d1
    have d6 := hdist P hP S hS d3
    simp only [n, ← Int.cast_add]
    refine congrArg _ (cell_eq hk hμ hG hG' hGG
        ⟨b1.trans a2.symm, b2.trans b3.symm, a3.trans b4.symm,
      a4.trans a1.symm⟩ ?_ x1 x2 x3 x4 y1 y2 y3 y4)
    rintro f (rfl | rfl | rfl | rfl)
    · exact ⟨r1, fun t ht => hs (by rw [Metric.mem_ball]; linarith [c1 t ht])⟩
    · exact ⟨r2, fun t ht => hs (by
        rw [Metric.mem_ball]; linarith [c2 t ht, dist_triangle (e Q R t) Q P])⟩
    · exact ⟨r3, fun t ht => hs (by
        rw [Metric.mem_ball]; linarith [c3 t ht, dist_triangle (e S R t) S P])⟩
    · exact ⟨r4, fun t ht => hs (by rw [Metric.mem_ball]; linarith [c4 t ht])⟩
  obtain ⟨Φ, hΦ, Φb, Φp, Φc⟩ := exists_contraction hb hbc
  obtain ⟨ρ, hρ, hsum⟩ := sum_loop_eq_zero (dense_off_discs hI hG hG') hδ hself hcell
    hΦ.continuousOn (fun τ _ => Φp τ) fun t _ => Φc t
  obtain ⟨ρ', hρ', hunif⟩ := Metric.uniformContinuousOn_iff.1
    (isCompact_Icc.uniformContinuousOn_of_continuous hb) (min (ε / 4) δ) (lt_min (by linarith) hδ)
  -- the subdivision
  let Z : Set ℝ := (X.image Prod.snd ∪ X'.image Prod.snd : Finset ℝ)
  have hZ : ∀ t, t ∈ Z ↔ (∃ p ∈ X, p.2 = t) ∨ ∃ p ∈ X', p.2 = t := fun t => by
    simp only [Z, Finset.mem_coe, Finset.mem_union, Finset.mem_image]
  have hZI : ∀ t ∈ Z, t ∈ Ioo (0 : ℝ) 1 := fun t ht => by
    rcases (hZ t).1 ht with ⟨p, hp, rfl⟩ | ⟨p, hp, rfl⟩
    · exact (hX.inner p hp).2
    · exact (hX'.inner p hp).2
  obtain ⟨K, t, t0, tK, ht, hstep, htZ⟩ := exists_subdivision (Finset.finite_toSet _ : Z.Finite)
    (fun h => lt_irrefl _ (hZI 0 h).1) (fun h => lt_irrefl _ (hZI 1 h).2) (lt_min hρ hρ')
  have hT : ∀ j, b (t j) ∈ offDiscs G G' := fun j => by
    refine ⟨?_, ?_⟩ <;> rintro ⟨w, hw, h⟩ <;> refine htZ j ((hZ _).2 ?_)
    · exact Or.inl ⟨_, (hX.mem w hw _ (ht j)).1 h, rfl⟩
    · exact Or.inr ⟨_, (hX'.mem w hw _ (ht j)).1 h, rfl⟩
  have hs := hsum K t t0 tK ht (fun j hj => (hstep j hj).2.trans_le (min_le_left _ _)) fun j => by
    rw [Φb _ (ht j)]; exact hT j
  simp only [Φb _ (ht _), n, ← Int.cast_sum] at hs
  have hs := Int.cast_eq_zero.1 hs
  have hXt : ∀ p ∈ X, ∀ j, p.2 ≠ t j := fun p hp j h =>
    htZ j ((hZ _).2 (Or.inl ⟨p, hp, h⟩))
  have hXt' : ∀ p ∈ X', ∀ j, p.2 ≠ t j := fun p hp j h =>
    htZ j ((hZ _).2 (Or.inr ⟨p, hp, h⟩))
  rw [← sub_eq_zero, mSum_pieces hX t0 tK (fun j hj => (hstep j hj).1) fun p hp j _ => hXt p hp j,
    mSum_pieces hX' t0 tK (fun j hj => (hstep j hj).1) fun p hp j _ => hXt' p hp j,
        ← Finset.sum_sub_distrib, ← hs]
  refine Finset.sum_congr rfl fun j hj => ?_
  obtain ⟨hlt, hd⟩ := hstep j (Finset.mem_range.1 hj)
  have hd' : t (j + 1) - t j < ρ' := by
    rw [Real.dist_eq, abs_of_pos (sub_pos.2 hlt)] at hd
    exact hd.trans_le (min_le_right _ _)
  obtain ⟨W, hW, sW⟩ := hX.piece (ht j).1 hlt (ht (j + 1)).2 (fun p hp => hXt p hp j)
    fun p hp => hXt p hp (j + 1)
  obtain ⟨W', hW', sW'⟩ := hX'.piece (ht j).1 hlt (ht (j + 1)).2 (fun p hp => hXt' p hp j)
    fun p hp => hXt' p hp (j + 1)
  have hnear : ∀ s ∈ Icc (0 : ℝ) 1, dist (piece b (t j) (t (j + 1)) s) (b (t j)) <
      min (ε / 4) δ := fun s hs => by
    have h1 := piece_mem hlt.le hs
    refine hunif _ ⟨(ht j).1.trans h1.1, h1.2.trans (ht (j + 1)).2⟩ _ (ht j) ?_
    rw [Real.dist_eq, abs_of_nonneg (by linarith [h1.1])]
    linarith [h1.2]
  have hone := hnear 1 ⟨zero_le_one, le_rfl⟩
  rw [piece_one] at hone
  obtain ⟨a3, b3, r3, c3, x3, y3, -⟩ := he _ _ (hT j) (hT (j + 1))
    (by rw [dist_comm]; exact hone.trans_le (min_le_right _ _))
  obtain ⟨k, hk, hks, -⟩ := hch (b (t j))
  have hcs : ∀ P ∈ offDiscs G G', mSum μ G (fun _ => P) ∅ - mSum μ G' (fun _ => P) ∅ = 0 :=
    fun P _ => by simp only [mSum, Finset.sum_empty, sub_self]
  have key := cell_eq hk hμ hG hG' hGG (e₁ := piece b (t j) (t (j + 1)))
    (e₂ := fun _ => b (t (j + 1))) (e₃ := e (b (t j)) (b (t (j + 1)))) (e₄ := fun _ => b (t j))
    ⟨piece_one _ _ _, b3.symm, a3, (piece_zero _ _ _).symm⟩ (by
      have h4 := min_le_left (ε / 4) δ
      rintro f (rfl | rfl | rfl | rfl)
      · exact ⟨hbr _ _ (ht j).1 hlt (ht (j + 1)).2, fun s hs => hks (by
          rw [Metric.mem_ball]; linarith [hnear s hs])⟩
      · exact ⟨mreg_const 1 _, fun s hs => hks (by rw [Metric.mem_ball]; linarith)⟩
      · exact ⟨r3, fun s hs => hks (by rw [Metric.mem_ball]; linarith [c3 s hs])⟩
      · exact ⟨mreg_const 1 _, fun s hs => hks (Metric.mem_ball_self hε)⟩)
    hW (mcross_const μ (hT (j + 1)).1) x3 (mcross_const μ (hT j).1) hW'
    (mcross_const μ (hT (j + 1)).2) y3 (mcross_const μ (hT j).2)
  rw [hcs _ (hT _), hcs _ (hT _), add_zero, add_zero, sW, sW'] at key
  exact key

end main

end MathlibExt.KhesinClosed
