import QOU.Transcendental.SimplexGluing.ClosedPieces
import QOU.Transcendental.SimplexGluing.MergeModel
import Mathlib.Topology.Maps.Proper.Basic

/-!
# SimplexGluing: two strands that join at a point

`Y` contains a closed square `χ u v`, `|u|, |v| ≤ 1`.

* `exists_merge`: take `Y × [0, 1]` without the two vertical strands over `χ (± 1/2) 0`, and also without the
  segment between them on the bottom `s = 0`. This is `Y × [0, 1]` without the two strands `χ (± s / 2) 0`, which
  join at the point `χ 0 0` of the bottom. The homeomorphism keeps the level `s`, and moves nothing on the top and
  outside of the square.

Archimedean step: T3 `exists_merge`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **Two strands that join at a point.** -/
theorem exists_merge {Y : Type*} [TopologicalSpace Y] {χ : ℝ → ℝ → Y}
    (hχ : IsClosedEmbedding fun x : Icc (-1 : ℝ) 1 × Icc (-1 : ℝ) 1 => χ x.1 x.2) {C : Set Y} (hC : IsClosed C)
    (hcov : ∀ y, y ∈ C ∨ ∃ u ∈ Icc (-1 : ℝ) 1, ∃ v ∈ Icc (-1 : ℝ) 1, χ u v = y)
    (hCχ : ∀ u ∈ Icc (-1 : ℝ) 1, ∀ v ∈ Icc (-1 : ℝ) 1, χ u v ∈ C → |u| = 1 ∨ |v| = 1) :
    ∃ e : {x : Y × ℝ // (0 ≤ x.2 ∧ x.2 ≤ 1) ∧ (x.1 ≠ χ (1 / 2) 0 ∧ x.1 ≠ χ (-(1 / 2)) 0) ∧
        (x.2 = 0 → ∀ u, |u| ≤ 1 / 2 → x.1 ≠ χ u 0)} ≃
      {x : Y × ℝ // (0 ≤ x.2 ∧ x.2 ≤ 1) ∧ x.1 ≠ χ (x.2 / 2) 0 ∧ x.1 ≠ χ (-(x.2 / 2)) 0},
      Continuous e ∧ Continuous e.symm ∧ (∀ x, (e x).1.2 = x.1.2) ∧
        (∀ x, x.1.2 = 1 ∨ x.1.1 ∈ C → (e x).1 = x.1) ∧
        (∀ u v s h, |u| ≤ 1 / 2 → |v| ≤ 1 → (e ⟨(χ u v, s), h⟩).1.1 = χ (min 1 (|v| + s) * u) v) ∧
        ∀ u v s h, 1 / 2 ≤ u → u ≤ 1 → |v| ≤ 1 →
          (e ⟨(χ u v, s), h⟩).1.1 = χ (min 1 (|v| + s) / 2 + (u - 1 / 2) * (2 - min 1 (|v| + s))) v ∧
          ∀ h, (e ⟨(χ (-u) v, s), h⟩).1.1 = χ (-(min 1 (|v| + s) / 2 + (u - 1 / 2) * (2 - min 1 (|v| + s)))) v := by
  obtain ⟨F, G, cF, cG, FG⟩ := exists_merge_model
  let r : ℝ → ℝ → ℝ := fun v s => min 1 (|v| + s)
  have r0 : ∀ v s, 0 ≤ s → 0 ≤ r v s ∧ r v s ≤ 1 := fun v s hs =>
    ⟨le_min zero_le_one (add_nonneg (abs_nonneg v) hs), min_le_left _ _⟩
  have r1 : ∀ v s, 0 ≤ s → (|v| = 1 ∨ s = 1) → r v s = 1 := fun v s hs h => by
    refine min_eq_left ?_
    rcases h with h | h <;> rw [h]
    · linarith
    · linarith [abs_nonneg v]
  have rz : ∀ v s, 0 ≤ s → r v s = 0 → v = 0 ∧ s = 0 := fun v s hs h => by
    have a := abs_nonneg v
    have : |v| + s = 0 := by
      rcases min_choice 1 (|v| + s) with e | e
      · exact absurd (e.symm.trans h) one_ne_zero
      · exact e.symm.trans h
    exact ⟨abs_eq_zero.1 (by linarith), by linarith⟩
  have cr : Continuous fun y : ℝ × ℝ => r y.1 y.2 := by fun_prop
  have inj : ∀ {u v u' v' : ℝ}, |u| ≤ 1 → |v| ≤ 1 → |u'| ≤ 1 → |v'| ≤ 1 → χ u v = χ u' v' → u = u' ∧ v = v' := by
    intro u v u' v' h1 h2 h3 h4 e
    have := @hχ.injective (⟨u, abs_le.1 h1⟩, ⟨v, abs_le.1 h2⟩) (⟨u', abs_le.1 h3⟩, ⟨v', abs_le.1 h4⟩) e
    exact ⟨congrArg (fun x => x.1.1) this, congrArg (fun x => x.2.1) this⟩
  have cov : ∀ y, y ∈ C ∨ ∃ u v, |u| ≤ 1 ∧ |v| ≤ 1 ∧ χ u v = y := fun y => (hcov y).imp_right <| by
    rintro ⟨u, hu, v, hv, e⟩; exact ⟨u, v, abs_le.2 hu, abs_le.2 hv, e⟩
  -- A map that moves the points of the square along the lines `v = const`.
  have desc : ∀ (m : ℝ → ℝ → ℝ → ℝ) (S : Set (Y × ℝ)),
      ContinuousOn (fun y : ℝ × ℝ × ℝ => m y.1 y.2.1 y.2.2) {y | |y.1| ≤ 1 ∧ |y.2.1| ≤ 1 ∧ (χ y.1 y.2.1, y.2.2) ∈ S} →
      (∀ u v s, |u| ≤ 1 → |v| ≤ 1 → (χ u v, s) ∈ S → |m u v s| ≤ 1 ∧ (|u| = 1 ∨ |v| = 1 → m u v s = u)) →
      ∃ Φ : S → Y × ℝ, Continuous Φ ∧ (∀ x : S, x.1.1 ∈ C → Φ x = x.1) ∧
        ∀ u v s, |u| ≤ 1 → |v| ≤ 1 → ∀ h : (χ u v, s) ∈ S, Φ ⟨_, h⟩ = (χ (m u v s) v, s) := by
    intro m S cm hm
    have ex : ∀ x : S, ∃ y : Y × ℝ, (x.1.1 ∈ C → y = x.1) ∧
        ∀ u v, |u| ≤ 1 → |v| ≤ 1 → χ u v = x.1.1 → y = (χ (m u v x.1.2) v, x.1.2) := by
      rintro ⟨⟨z, s⟩, hz⟩
      have onC : ∀ u v, |u| ≤ 1 → |v| ≤ 1 → χ u v = z → z ∈ C → (z, s) = (χ (m u v s) v, s) := by
        rintro u v h1 h2 rfl hc
        rw [(hm u v s h1 h2 hz).2 (hCχ u (abs_le.1 h1) v (abs_le.1 h2) hc)]
      rcases cov z with hc | ⟨u, v, h1, h2, rfl⟩
      · exact ⟨(z, s), fun _ => rfl, fun u v h1 h2 e => onC u v h1 h2 e hc⟩
      · refine ⟨(χ (m u v s) v, s), fun hc => (onC u v h1 h2 rfl hc).symm, fun u' v' h1' h2' e => ?_⟩
        obtain ⟨rfl, rfl⟩ := inj h1' h2' h1 h2 e
        rfl
    choose Φ hΦ using ex
    refine ⟨Φ, ?_, fun x => (hΦ x).1, fun u v s h1 h2 h => (hΦ ⟨_, h⟩).2 u v h1 h2 rfl⟩
    refine continuous_of_pieces (p₁ := fun x : C × ℝ => ((x.1.1, x.2) : Y × ℝ))
      (p₂ := fun x : (Icc (-1 : ℝ) 1 × Icc (-1 : ℝ) 1) × ℝ => (χ x.1.1 x.1.2, x.2))
      (hC.isClosedEmbedding_subtypeVal.isProperMap.prodMap isProperMap_id).isClosedMap
      (hχ.isProperMap.prodMap isProperMap_id).isClosedMap ?_ ?_ ?_
    · rintro ⟨z, s⟩
      rcases hcov z with h | ⟨u, hu, v, hv, rfl⟩
      · exact .inl ⟨(⟨z, h⟩, s), rfl⟩
      · exact .inr ⟨((⟨u, hu⟩, ⟨v, hv⟩), s), rfl⟩
    · refine Continuous.congr (f := fun w => (w.1.1.1, w.1.2)) ?_ fun w => ((hΦ ⟨_, w.2⟩).1 w.1.1.2).symm
      exact ((continuous_subtype_val.comp continuous_fst).prodMk continuous_snd).comp continuous_subtype_val
    · let W := {w : (Icc (-1 : ℝ) 1 × Icc (-1 : ℝ) 1) × ℝ // ((χ w.1.1 w.1.2, w.2) : Y × ℝ) ∈ S}
      have cu : Continuous fun w : W => (w.1.1.1 : ℝ) := by fun_prop
      have cv : Continuous fun w : W => w.1.1.2 := by fun_prop
      have cs : Continuous fun w : W => w.1.2 := by fun_prop
      have hw : ∀ w : W, |(w.1.1.1 : ℝ)| ≤ 1 ∧ |(w.1.1.2 : ℝ)| ≤ 1 := fun w =>
        ⟨abs_le.2 w.1.1.1.2, abs_le.2 w.1.1.2.2⟩
      have c : Continuous fun w : W => m w.1.1.1 w.1.1.2 w.1.2 :=
        cm.comp_continuous (cu.prodMk ((continuous_subtype_val.comp cv).prodMk cs)) fun w =>
          ⟨(hw w).1, (hw w).2, w.2⟩
      refine Continuous.congr (f := fun w : W => (χ (m w.1.1.1 w.1.1.2 w.1.2) w.1.1.2, w.1.2)) ?_ fun w =>
        ((hΦ ⟨_, w.2⟩).2 _ _ (hw w).1 (hw w).2 rfl).symm
      refine (hχ.continuous.comp ((c.subtype_mk fun w => ?_).prodMk cv)).prodMk cs
      exact abs_le.1 (hm _ _ _ (hw w).1 (hw w).2 w.2).1
  let S : Set (Y × ℝ) := {x | (0 ≤ x.2 ∧ x.2 ≤ 1) ∧ (x.1 ≠ χ (1 / 2) 0 ∧ x.1 ≠ χ (-(1 / 2)) 0) ∧
    (x.2 = 0 → ∀ u, |u| ≤ 1 / 2 → x.1 ≠ χ u 0)}
  let T : Set (Y × ℝ) := {x | (0 ≤ x.2 ∧ x.2 ≤ 1) ∧ x.1 ≠ χ (x.2 / 2) 0 ∧ x.1 ≠ χ (-(x.2 / 2)) 0}
  have h2 : |(1 / 2 : ℝ)| ≤ 1 := by rw [abs_of_pos] <;> norm_num
  have h2' : |(-(1 / 2) : ℝ)| ≤ 1 := by rw [abs_neg]; exact h2
  have h0 : |(0 : ℝ)| ≤ 1 := by rw [abs_zero]; exact zero_le_one
  -- What the conditions say in the square.
  have hS : ∀ {u v s}, |u| ≤ 1 → |v| ≤ 1 → (χ u v, s) ∈ S →
      (0 ≤ s ∧ s ≤ 1) ∧ (r v s = 0 → 1 / 2 < |u|) ∧ ¬(v = 0 ∧ (u = 1 / 2 ∨ u = -(1 / 2))) := by
    rintro u v s hu hv ⟨hs, ⟨a, b⟩, c⟩
    refine ⟨hs, fun e => ?_, ?_⟩
    · obtain ⟨rfl, e'⟩ := rz v s hs.1 e
      by_contra h'
      exact c e' u (not_lt.1 h') rfl
    · rintro ⟨rfl, rfl | rfl⟩
      · exact a rfl
      · exact b rfl
  have hS' : ∀ {u v s}, |u| ≤ 1 → |v| ≤ 1 → 0 ≤ s ∧ s ≤ 1 → (r v s = 0 → 1 / 2 < |u|) →
      ¬(v = 0 ∧ (u = 1 / 2 ∨ u = -(1 / 2))) → (χ u v, s) ∈ S := by
    intro u v s hu hv hs c d
    refine ⟨hs, ⟨fun e => ?_, fun e => ?_⟩, fun e u' hu' e' => ?_⟩
    · obtain ⟨rfl, rfl⟩ := inj hu hv h2 h0 e; exact d ⟨rfl, .inl rfl⟩
    · obtain ⟨rfl, rfl⟩ := inj hu hv h2' h0 e; exact d ⟨rfl, .inr rfl⟩
    · obtain ⟨rfl, rfl⟩ := inj hu hv (hu'.trans (by norm_num)) h0 e'
      dsimp only at e
      subst e
      refine absurd (c ?_) (not_lt.2 hu')
      change min 1 (|(0 : ℝ)| + 0) = 0
      rw [abs_zero, add_zero]; exact min_eq_right zero_le_one
  have hs2 : ∀ {s : ℝ}, 0 ≤ s ∧ s ≤ 1 → |s / 2| ≤ 1 ∧ |-(s / 2)| ≤ 1 ∧ r 0 s = s := by
    rintro s ⟨h, h'⟩
    have : |s / 2| ≤ 1 := by rw [abs_of_nonneg (by linarith)]; linarith
    refine ⟨this, by rwa [abs_neg], ?_⟩
    change min 1 (|(0 : ℝ)| + s) = s
    rw [abs_zero, zero_add]; exact min_eq_right h'
  have hT : ∀ {u v s}, |u| ≤ 1 → |v| ≤ 1 → ((χ u v, s) ∈ T ↔ (0 ≤ s ∧ s ≤ 1) ∧
      ¬(v = 0 ∧ (u = r v s / 2 ∨ u = -(r v s / 2)))) := by
    intro u v s hu hv
    refine and_congr_right fun hs => ?_
    dsimp only at hs
    obtain ⟨a, b, c⟩ := hs2 hs
    constructor
    · rintro ⟨h1, h2⟩ ⟨rfl, h | h⟩
      · rw [c] at h; exact h1 (by rw [h])
      · rw [c] at h; exact h2 (by rw [h])
    · intro h
      refine ⟨fun e => h ?_, fun e => h ?_⟩
      · obtain ⟨rfl, rfl⟩ := inj hu hv a h0 e; exact ⟨rfl, .inl (by rw [c])⟩
      · obtain ⟨rfl, rfl⟩ := inj hu hv b h0 e; exact ⟨rfl, .inr (by rw [c])⟩
  have hT0 : ∀ {u v s}, |u| ≤ 1 → |v| ≤ 1 → (χ u v, s) ∈ T → r v s = 0 → u ≠ 0 := by
    intro u v s hu hv h e hu0
    obtain ⟨hs, h'⟩ := (hT hu hv).1 h
    exact h' ⟨(rz v s hs.1 e).1, .inl (by rw [e, hu0, zero_div])⟩
  obtain ⟨Φ, cΦ, ΦC, Φχ⟩ := desc (fun u v s => F (r v s, u)) S
    ((cF.comp ((cr.comp continuous_snd).prodMk continuous_fst)).continuousOn) fun u v s hu hv h => by
      obtain ⟨hs, c, -⟩ := hS hu hv h
      obtain ⟨a, b⟩ := r0 v s hs.1
      refine ⟨((FG _ a b).1 u hu c).1, ?_⟩
      rintro (e | e)
      · exact ((FG _ a b).2.2.2.2.2.1 u e).1
      · try dsimp only
        rw [r1 v s hs.1 (.inl e)]; exact (FG 1 zero_le_one le_rfl).2.2.2.2.2.2 u
  have G1 : ∀ u, |u| ≤ 1 → G (1, u) = u := fun u hu => by
    have := ((FG 1 zero_le_one le_rfl).1 u hu fun e => absurd e one_ne_zero).2.1
    rwa [(FG 1 zero_le_one le_rfl).2.2.2.2.2.2 u] at this
  obtain ⟨Ψ, cΨ, ΨC, Ψχ⟩ := desc (fun u v s => G (r v s, u)) T
    (cG.comp ((cr.comp continuous_snd).prodMk continuous_fst).continuousOn (by
      rintro ⟨u, v, s⟩ ⟨hu, hv, h⟩
      obtain ⟨a, b⟩ := r0 v s h.1.1
      exact ⟨a, b, hT0 hu hv h⟩)) fun u v s hu hv h => by
      have hs := h.1
      dsimp only at hs
      obtain ⟨a, b⟩ := r0 v s hs.1
      refine ⟨((FG _ a b).2.1 u hu (hT0 hu hv h)).1, ?_⟩
      rintro (e | e)
      · exact ((FG _ a b).2.2.2.2.2.1 u e).2
      · try dsimp only
        rw [r1 v s hs.1 (.inl e)]; exact G1 u hu
  -- Outside of the square both conditions are empty.
  have outS : ∀ {z s}, z ∈ C → 0 ≤ s ∧ s ≤ 1 → (z, s) ∈ S ∧ (z, s) ∈ T := by
    intro z s hz hs
    have key : ∀ u, |u| ≤ 1 / 2 → z ≠ χ u 0 := by
      rintro u hu rfl
      rcases hCχ u (abs_le.1 (hu.trans (by norm_num))) 0 (abs_le.1 h0) hz with e | e
      · rw [e] at hu; norm_num at hu
      · rw [abs_zero] at e; exact zero_ne_one e
    have a : |(1 / 2 : ℝ)| = 1 / 2 := abs_of_pos (by norm_num)
    have b : |s / 2| ≤ 1 / 2 := by rw [abs_of_nonneg (by linarith [hs.1])]; linarith [hs.2]
    exact ⟨⟨hs, ⟨key _ a.le, key _ (by rw [abs_neg]; exact a.le)⟩, fun _ => key⟩, hs, key _ b,
      key _ (by rwa [abs_neg])⟩
  have ΦT : ∀ x, Φ x ∈ T := by
    rintro ⟨⟨z, s⟩, hx⟩
    rcases cov z with hz | ⟨u, v, hu, hv, rfl⟩
    · rw [ΦC _ hz]; exact (outS hz hx.1).2
    · obtain ⟨hs, c, d⟩ := hS hu hv hx
      obtain ⟨a, b⟩ := r0 v s hs.1
      obtain ⟨e1, -, -, e2, e3⟩ := (FG _ a b).1 u hu c
      rw [Φχ u v s hu hv]
      exact (hT e1 hv).2 ⟨hs, fun e => d ⟨e.1, e.2.imp e2.1 e3.1⟩⟩
  have ΨS : ∀ x, Ψ x ∈ S := by
    rintro ⟨⟨z, s⟩, hx⟩
    rcases cov z with hz | ⟨u, v, hu, hv, rfl⟩
    · rw [ΨC _ hz]; exact (outS hz hx.1).1
    · obtain ⟨hs, d⟩ := (hT hu hv).1 hx
      obtain ⟨a, b⟩ := r0 v s hs.1
      obtain ⟨e1, e2, e3⟩ := (FG _ a b).2.1 u hu (hT0 hu hv hx)
      obtain ⟨-, -, -, e4, e5⟩ := (FG _ a b).1 _ e1 e3
      rw [e2] at e4 e5
      rw [Ψχ u v s hu hv]
      exact hS' e1 hv hs e3 fun e => d ⟨e.1, e.2.imp e4.2 e5.2⟩
  refine ⟨⟨fun x => ⟨Φ x, ΦT x⟩, fun x => ⟨Ψ x, ΨS x⟩, ?_, ?_⟩, cΦ.subtype_mk _, cΨ.subtype_mk _, ?_, ?_, ?_, ?_⟩
  · rintro ⟨⟨z, s⟩, hx⟩
    refine Subtype.ext ?_
    try dsimp only
    rcases cov z with hz | ⟨u, v, hu, hv, rfl⟩
    · have e : (⟨Φ ⟨(z, s), hx⟩, ΦT _⟩ : T) = ⟨(z, s), (outS hz hx.1).2⟩ := Subtype.ext (ΦC _ hz)
      rw [e]; exact ΨC _ hz
    · obtain ⟨hs, c, d⟩ := hS hu hv hx
      obtain ⟨a, b⟩ := r0 v s hs.1
      obtain ⟨e1, e2, -⟩ := (FG _ a b).1 u hu c
      have h := ΦT ⟨(χ u v, s), hx⟩
      rw [Φχ u v s hu hv] at h
      have e : (⟨Φ ⟨(χ u v, s), hx⟩, ΦT _⟩ : T) = ⟨_, h⟩ := Subtype.ext (Φχ u v s hu hv hx)
      rw [e, Ψχ _ v s e1 hv, e2]
  · rintro ⟨⟨z, s⟩, hx⟩
    refine Subtype.ext ?_
    try dsimp only
    rcases cov z with hz | ⟨u, v, hu, hv, rfl⟩
    · have e : (⟨Ψ ⟨(z, s), hx⟩, ΨS _⟩ : S) = ⟨(z, s), (outS hz hx.1).1⟩ := Subtype.ext (ΨC _ hz)
      rw [e]; exact ΦC _ hz
    · obtain ⟨hs, d⟩ := (hT hu hv).1 hx
      obtain ⟨a, b⟩ := r0 v s hs.1
      obtain ⟨e1, e2, -⟩ := (FG _ a b).2.1 u hu (hT0 hu hv hx)
      have h := ΨS ⟨(χ u v, s), hx⟩
      rw [Ψχ u v s hu hv] at h
      have e : (⟨Ψ ⟨(χ u v, s), hx⟩, ΨS _⟩ : S) = ⟨_, h⟩ := Subtype.ext (Ψχ u v s hu hv hx)
      rw [e, Φχ _ v s e1 hv, e2]
  · rintro ⟨⟨z, s⟩, hx⟩
    rcases cov z with hz | ⟨u, v, hu, hv, rfl⟩
    · exact congrArg Prod.snd (ΦC _ hz)
    · exact (congrArg Prod.snd (Φχ u v s hu hv hx) :)
  · rintro ⟨⟨z, s⟩, hx⟩ h
    rcases cov z with hz | ⟨u, v, hu, hv, rfl⟩
    · exact ΦC _ hz
    · rcases h with h | h
      · refine (Φχ u v s hu hv hx).trans ?_
        dsimp only at h ⊢
        rw [r1 v s hx.1.1 (.inr h), (FG 1 zero_le_one le_rfl).2.2.2.2.2.2 u]
      · exact ΦC _ h
  · intro u v s hx hu hv
    obtain ⟨a, b⟩ := r0 v s hx.1.1
    refine (congrArg Prod.fst (Φχ u v s (hu.trans (by norm_num)) hv hx)).trans ?_
    exact congrArg (χ · v) ((FG _ a b).2.2.1 u hu)
  · intro u v s hx hu hu1 hv
    obtain ⟨a, b⟩ := r0 v s hx.1.1
    have hu' : |u| ≤ 1 := by rwa [abs_of_nonneg (by linarith)]
    refine ⟨(congrArg Prod.fst (Φχ u v s hu' hv hx)).trans (congrArg (χ · v) ((FG _ a b).2.2.2.1 u hu)),
      fun hx' => (congrArg Prod.fst (Φχ (-u) v s (by rwa [abs_neg]) hv hx')).trans (congrArg (χ · v) ?_)⟩
    try dsimp only
    rw [(FG _ a b).2.2.2.2.1 u, (FG _ a b).2.2.2.1 u hu]

end QOU.Core.SimplexGluing
