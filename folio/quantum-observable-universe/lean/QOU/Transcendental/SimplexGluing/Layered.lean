import QOU.Core.SurfaceGluing
import QOU.Transcendental.SimplexGluing.Stack
import QOU.Transcendental.SimplexGluing.SurfaceFlip
import QOU.Transcendental.SimplexGluing.Hausdorff
import QOU.Transcendental.SimplexGluing.Proper

/-!
# SimplexGluing: a sequence of flips of a closed surface fills a pinched product

`E 0` is a closed surface of finitely many triangles without their vertices, and `E (i + 1)` is made from `E i`
by renaming vertices and flipping one edge. The flip `i` is a tetrahedron, mapped to a space `X` by `u i`, and
`W i` maps the triangles of the `i`-th surface to `X`, so that `W i`, `W (i + 1)` are the bottom and the top of
`u i`. It is enough that the last surface is respected by `W N`.

* `exists_layered`: let `Z` be the surface `E 0`. The tetrahedra lie over `Z` by maps `J i`, whose bottoms and
  tops are the `L i`, and they fill the part `0 ≤ s ≤ h z` of `Z × ℝ`. This part has a continuous map `Φ` to
  `X` with `Φ ∘ J i = u i` and `Φ ∘ L i = W i` for the first and the last surface. Over a tetrahedron, `h` is
  at least its thickness.

Archimedean step: T3 `exists_layered`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing

open Point

/-- **A sequence of flips fills a pinched product.** -/
theorem exists_layered {X S : Type*} [TopologicalSpace X] [Finite S] [DecidableEq S] (N : ℕ)
    {E : ℕ → Glue S (Fin 3)} (hE₀ : (E 0).IsSurf) {ρ : ℕ → S → Equiv.Perm (Fin 3)} {f g : ℕ → S}
    (hfg : ∀ i < N, f i ≠ g i) (hd : ∀ i < N, (E i).relab (ρ i) (f i) 2 (g i) 1)
    (hEs : ∀ i < N, E (i + 1) = ((E i).relab (ρ i)).flip (f i) (g i))
    {u : ℕ → Point (Fin 4) ℝ 2 → X} (hu : ∀ i < N, Continuous (u i))
    {W : ℕ → S → Point (Fin 3) ℝ 2 → X}
    (hW : ∀ i < N, FlipMaps (f i) (g i) (u i) (fun s a => W i s (a.map (ρ i s))) (W (i + 1)))
    (hWN : Respects ℝ (E N) (W N)) (hused : ∀ s, ∃ i < N, s = f i ∨ s = g i) :
    ∃ (h : Glue.Space (E 0) ℝ 2 → ℝ) (J : ℕ → Point (Fin 4) ℝ 2 → Glue.Space (E 0) ℝ 2 × ℝ)
      (L : ℕ → S → Point (Fin 3) ℝ 2 → Glue.Space (E 0) ℝ 2 × ℝ)
      (Φ : Glue.Space (E 0) ℝ 2 × ℝ → X),
      Continuous h ∧ (∀ z, 0 ≤ h z) ∧ (∀ i < N, Continuous (J i)) ∧ ContinuousOn Φ {x | 0 ≤ x.2 ∧ x.2 ≤ h x.1} ∧
      (∀ x, (0 ≤ x.2 ∧ x.2 ≤ h x.1) ↔ ∃ i < N, ∃ p, J i p = x) ∧
      (∀ i < N, FlipMaps (f i) (g i) (J i) (fun s a => L i s (a.map (ρ i s))) (L (i + 1))) ∧
      (∀ s a, L 0 s a = (Glue.pt (E 0) s a, 0)) ∧ (∀ s a, (L N s a).2 = h (L N s a).1) ∧
      IsMarked (fun s a => (L N s a).1) ∧ Respects ℝ (E N) (fun s a => (L N s a).1) ∧
      (∀ s, IsProperMap fun a => (L N s a).1) ∧
      (∀ i < N, ∀ p, Φ (J i p) = u i p) ∧ (∀ s a, Φ (L 0 s a) = W 0 s a) ∧
      (∀ s a, Φ (L N s a) = W N s a) ∧ ∀ i < N, ∀ p, thick p ≤ h (J i p).1 ∧
        ∀ p', foot p = foot p' → (J i p).1 = (J i p').1 := by
  -- Every surface is closed.
  have hE : ∀ i ≤ N, (E i).IsSurf := by
    intro i
    induction i with
    | zero => exact fun _ => hE₀
    | succ i ih =>
      intro hi
      rw [hEs i hi]
      exact ((ih (Nat.le_of_succ_le hi)).relab _).flip (hfg i hi) (hd i hi)
  -- `W i` respects the `i`-th surface: go down from the last one.
  have hWi : ∀ i ≤ N, Respects ℝ (E i) (W i) := by
    have : ∀ k ≤ N, Respects ℝ (E (N - k)) (W (N - k)) := by
      intro k
      induction k with
      | zero => exact fun _ => hWN
      | succ k ih =>
        intro hk
        have h1 : N - (k + 1) < N := by omega
        have h2 : N - (k + 1) + 1 = N - k := by omega
        have h3 := ih (Nat.le_of_succ_le hk)
        rw [← h2, hEs _ h1] at h3
        exact (respects_relab _).1 ((hW _ h1).below (hfg _ h1) ((hE _ h1.le).relab _) (hd _ h1) h3)
    intro i hi
    have := this (N - i) (Nat.sub_le _ _)
    rwa [Nat.sub_sub_self hi] at this
  have ind3 : IsInducing (coord : Point (Fin 3) ℝ 2 → Fin 3 → ℝ) := ⟨rfl⟩
  have hmap : ∀ σ : Equiv.Perm (Fin 3), Continuous fun p : Point (Fin 3) ℝ 2 => p.map σ := fun σ =>
    ind3.continuous_iff.2 (continuous_pi fun i => (continuous_apply (σ.symm i)).comp ind3.continuous)
  have pmap : ∀ σ : Equiv.Perm (Fin 3), IsProperMap fun p : Point (Fin 3) ℝ 2 => p.map σ := fun σ => by
    let e : Point (Fin 3) ℝ 2 ≃ₜ Point (Fin 3) ℝ 2 := ⟨⟨fun p => p.map σ, fun p => p.map σ⁻¹,
      fun p => Point.ext (funext fun i => congrArg p.coord (σ.symm_apply_apply i)),
      fun p => Point.ext (funext fun i => congrArg p.coord (σ.apply_symm_apply i))⟩, hmap _, hmap _⟩
    exact e.isProperMap
  have hpt : ∀ s, IsProperMap (Glue.pt (E 0) s : Point (Fin 3) ℝ 2 → _) := fun s => by
    obtain ⟨h1, h2, h3⟩ := Glue.isClosedMap_pt (c := 2) (E 0) s
    exact isProperMap_iff_isClosedMap_and_compact_fibers.2 ⟨h1, h2, fun y => (h3 y).isCompact⟩
  haveI := (Glue.t2Space (G := E 0) (R := ℝ) (c := 2)).1
  -- The triangulations of `Z`, one after the other.
  let P : ℕ → (S → Point (Fin 3) ℝ 2 → Glue.Space (E 0) ℝ 2) → Prop := fun i μ =>
    IsMarked μ ∧ (∀ s, IsProperMap (μ s)) ∧ Respects ℝ (E i) μ
  let Q : ℕ → (S → Point (Fin 3) ℝ 2 → Glue.Space (E 0) ℝ 2) →
      (S → Point (Fin 3) ℝ 2 → Glue.Space (E 0) ℝ 2) → (Point (Fin 4) ℝ 2 → Glue.Space (E 0) ℝ 2) →
      (Glue.Space (E 0) ℝ 2 → ℝ) → Prop := fun i μ μ' q H =>
    IsProperMap q ∧ Continuous H ∧ (∀ p, H (q p) = thick p) ∧ (∀ z, (∀ p, q p ≠ z) → H z = 0) ∧
      (∀ p p', q p = q p' → foot p = foot p' ∨ (thick p = 0 ∧ thick p' = 0)) ∧
      (∀ p p', foot p = foot p' → q p = q p') ∧
      FlipMaps (f i) (g i) q (fun s a => μ s (a.map (ρ i s))) μ' ∧
      ∀ s (a : Point (Fin 3) ℝ 2), s ≠ f i → s ≠ g i → H (μ s (a.map (ρ i s))) = 0
  have hP0 : P 0 (Glue.pt (E 0)) := by
    have heq := (Glue.isOpen_nbhdSet (G := E 0) (R := ℝ) (c := 2)).1
    refine ⟨hE₀.isMarked (fun s a s' a' => heq s s' a a') (fun z => ?_), hpt, fun s k s' σ e a ha => ?_⟩
    · obtain ⟨⟨s, a⟩, rfl⟩ := Quot.exists_rep z
      exact ⟨s, a, rfl⟩
    · exact (heq _ _ _ _).2 (Relation.EqvGen.rel _ _ (.mk e ha))
  have hstep : ∀ i, ∀ μ, ∃ μ' q H, i < N → P i μ → P (i + 1) μ' ∧ Q i μ μ' q H := by
    intro i μ
    by_cases h : i < N ∧ P i μ
    · obtain ⟨hi, m1, m2, m3⟩ := h
      have hν : Respects ℝ ((E i).relab (ρ i)) fun s a => μ s (a.map (ρ i s)) :=
        (respects_relab _).2 m3
      obtain ⟨q, H, μ', ⟨-, a1, a2, -, a3⟩, q1, q2, b1, b2, b4, b3, c1, c2, c3, c4⟩ :=
        (m1.relab (ρ i)).exists_layer (fun s => ((m2 s).comp (pmap _)).continuous)
          (fun s => (m2 s).comp (pmap _)) (hfg i hi) (fun a ha => hν _ _ _ _ (hd i hi) a ha)
      have hF : FlipMaps (f i) (g i) q (fun s a => μ s (a.map (ρ i s))) μ' :=
        ⟨fun a => (q1 (face a) a (foot_of_bottom (min_eq_right (a.nonneg 2))).symm).symm,
          fun a => (q2 _ a (foot_of_bottom (min_eq_left (a.nonneg 2))).symm).symm, c1, c2, c3⟩
      refine ⟨μ', q, H, fun _ _ => ⟨⟨c4, a3, ?_⟩, a1, a2, b1, b2, b3, fun p p' hp => ?_, hF, b4⟩⟩
      · rw [hEs i hi]; exact hF.up (hfg i hi) hν
      · rcases min_choice ((foot p).coord 2) ((foot p).coord 3) with h | h
        · obtain ⟨a, ha⟩ := exists_face ((foot p).map permB₂) (h.symm.trans (foot_bottom p))
          have : (face a).map permB₂ = foot p := by
            rw [ha]; exact Point.ext (funext fun i => congrArg (foot p).coord (by revert i; decide))
          exact (q2 p a this).trans (q2 p' a (this.trans hp)).symm
        · obtain ⟨a, ha⟩ := exists_face _ (h.symm.trans (foot_bottom p))
          exact (q1 p a ha).trans (q1 p' a (ha.trans hp)).symm
    · exact ⟨μ, fun _ => Glue.pt (E 0) (f 0) ⟨fun _ => 1 / 3, fun _ => by norm_num, by
        rw [Fin.sum_univ_three]; norm_num, by
          rw [Finset.filter_true_of_mem fun i _ => by norm_num]; decide⟩, fun _ => 0,
        fun h1 h2 => absurd ⟨h1, h2⟩ h⟩
  choose F q' H' hF using hstep
  let μ : ℕ → S → Point (Fin 3) ℝ 2 → Glue.Space (E 0) ℝ 2 := fun i =>
    Nat.rec (Glue.pt (E 0)) (fun i μ => F i μ) i
  have hP : ∀ i ≤ N, P i (μ i) := by
    intro i
    induction i with
    | zero => exact fun _ => hP0
    | succ i ih => exact fun hi => (hF i (μ i) hi (ih (Nat.le_of_succ_le hi))).1
  let q := fun i => q' i (μ i)
  let H := fun i => H' i (μ i)
  have hQ : ∀ i < N, Q i (μ i) (μ (i + 1)) (q i) (H i) := fun i hi => (hF i (μ i) hi (hP i hi.le)).2
  -- The map of every surface to `X`.
  have hV : ∀ i z, ∃ x, i ≤ N → ∀ s a, μ i s a = z → x = W i s a := fun i z => by
    by_cases hi : i ≤ N
    · obtain ⟨m1, -, m3⟩ := hP i hi
      obtain ⟨s, a, rfl⟩ := m1.surj z
      exact ⟨W i s a, fun _ s' a' h' => ((hWi i hi).of_rel
        ((hE i hi).rel_of_eq m1 m3 h')).symm⟩
    · obtain ⟨s, a, -⟩ := hP0.1.surj z
      exact ⟨W 0 s a, fun h => absurd h hi⟩
  choose V hV using hV
  have hb : ∀ i < N, ∀ p, min (p.coord 2) (p.coord 3) = 0 → V i (q i p) = u i p := by
    intro i hi p hp
    obtain ⟨-, -, -, -, -, -, hFl, -⟩ := hQ i hi
    have h0 : p.coord 2 = 0 ∨ p.coord 3 = 0 := (min_choice (p.coord 2) (p.coord 3)).imp
      (fun h => h.symm.trans hp) fun h => h.symm.trans hp
    rcases h0 with h | h
    · obtain ⟨a, ha⟩ := exists_face (p.map permB₂) h
      have : (face a).map permB₂ = p := by
        rw [ha]; exact Point.ext (funext fun i => congrArg p.coord (by revert i; decide))
      rw [← this, ← hFl.bot_g, ← (hW i hi).bot_g]
      exact hV i _ hi.le _ _ rfl
    · obtain ⟨a, rfl⟩ := exists_face p h
      rw [← hFl.bot_f, ← (hW i hi).bot_f]
      exact hV i _ hi.le _ _ rfl
  have ht : ∀ i < N, ∀ p, min (p.coord 0) (p.coord 1) = 0 → V (i + 1) (q i p) = u i p := by
    intro i hi p hp
    obtain ⟨-, -, -, -, -, -, hFl, -⟩ := hQ i hi
    have hl : lid p = p := by
      refine Point.ext (funext fun i => ?_)
      rw [lid_coord, hp]
      fin_cases i
      · exact sub_zero _
      · exact sub_zero _
      · exact add_zero _
      · exact add_zero _
    rcases exists_lid p with ⟨a, ha⟩ | ⟨a, ha⟩
    · rw [← ha.trans hl, ← hFl.top_f, ← (hW i hi).top_f]
      exact hV (i + 1) _ hi _ _ rfl
    · rw [← ha.trans hl, ← hFl.top_g, ← (hW i hi).top_g]
      exact hV (i + 1) _ hi _ _ rfl
  have hVs : ∀ i < N, ∀ z, H i z = 0 → V (i + 1) z = V i z := by
    intro i hi z hz
    obtain ⟨-, -, h1, -, -, -, hFl, -⟩ := hQ i hi
    by_cases hr : ∃ p, q i p = z
    · obtain ⟨p, rfl⟩ := hr
      rw [h1, thick] at hz
      have a := le_min (p.nonneg 0) (p.nonneg 1)
      have b := le_min (p.nonneg 2) (p.nonneg 3)
      rw [ht i hi p (by linarith), hb i hi p (by linarith)]
    · obtain ⟨s, a, rfl⟩ := ((hP i hi.le).1.relab (ρ i)).surj z
      have hf : s ≠ f i := fun h => hr ⟨_, by rw [h]; exact (hFl.bot_f a).symm⟩
      have hg : s ≠ g i := fun h => hr ⟨_, by rw [h]; exact (hFl.bot_g a).symm⟩
      rw [hV (i + 1) _ hi s a (hFl.other s a hf hg), (hW i hi).other s a hf hg]
      exact (hV i _ hi.le _ _ rfl).symm
  have hcov : ∀ z, ∃ i < N, ∃ p, q i p = z := by
    intro z
    obtain ⟨s, a, rfl⟩ := hP0.1.surj z
    by_contra hno
    have : ∀ i ≤ N, ∃ a', μ i s a' = Glue.pt (E 0) s a := by
      intro i
      induction i with
      | zero => exact fun _ => ⟨a, rfl⟩
      | succ i ih =>
        intro hi
        obtain ⟨a', ha'⟩ := ih (Nat.le_of_succ_le hi)
        obtain ⟨-, -, -, -, -, -, hFl, -⟩ := hQ i hi
        have hr : (a'.map (ρ i s)⁻¹).map (ρ i s) = a' :=
          Point.ext (funext fun j => congrArg a'.coord ((ρ i s).apply_symm_apply j))
        refine ⟨a'.map (ρ i s)⁻¹, ?_⟩
        by_cases hf : s = f i
        · refine absurd ⟨i, hi, face (a'.map (ρ i s)⁻¹), ?_⟩ hno
          rw [← ha', ← hFl.bot_f, ← hf, hr]
        · by_cases hg : s = g i
          · refine absurd ⟨i, hi, (face (a'.map (ρ i s)⁻¹)).map permB₂, ?_⟩ hno
            rw [← ha', ← hFl.bot_g, ← hg, hr]
          · rw [hFl.other _ _ hf hg, hr, ha']
    obtain ⟨i, hi, hs⟩ := hused s
    obtain ⟨a', ha'⟩ := this i hi.le
    obtain ⟨-, -, -, -, -, -, hFl, -⟩ := hQ i hi
    have hr : (a'.map (ρ i s)⁻¹).map (ρ i s) = a' :=
      Point.ext (funext fun j => congrArg a'.coord ((ρ i s).apply_symm_apply j))
    rcases hs with hs | hs
    · exact hno ⟨i, hi, face (a'.map (ρ i s)⁻¹), by rw [← ha', ← hFl.bot_f, ← hs, hr]⟩
    · exact hno ⟨i, hi, (face (a'.map (ρ i s)⁻¹)).map permB₂, by rw [← ha', ← hFl.bot_g, ← hs, hr]⟩
  obtain ⟨Φ, p1, p2, p3, p4, p5⟩ := exists_stack N (fun i hi => (hQ i hi).1)
    (fun i hi => (hQ i hi).2.1) hu (fun i hi => (hQ i hi).2.2.2.2.2.1)
    (fun i hi => (hQ i hi).2.2.2.2.1) (fun i hi => (hQ i hi).2.2.1) (fun i hi => (hQ i hi).2.2.2.1)
    hb ht hVs hcov
  have cH : ∀ i ≤ N, Continuous fun z => ∑ j ∈ Finset.range i, H j z := fun i hi =>
    continuous_finset_sum _ fun j hj => (hQ j ((Finset.mem_range.1 hj).trans_le hi)).2.1
  have ind : IsInducing (coord : Point (Fin 4) ℝ 2 → Fin 4 → ℝ) := ⟨rfl⟩
  have hco : ∀ k, Continuous fun p : Point (Fin 4) ℝ 2 => p.coord k := fun k =>
    (continuous_apply k).comp ind.continuous
  have H0 : ∀ i < N, ∀ z, 0 ≤ H i z := fun i hi z => by
    obtain ⟨-, -, h1, h2, -⟩ := hQ i hi
    by_cases hz : ∃ p, q i p = z
    · obtain ⟨p, rfl⟩ := hz
      rw [h1]; exact add_nonneg (le_min (p.nonneg 0) (p.nonneg 1)) (le_min (p.nonneg 2) (p.nonneg 3))
    · exact (h2 z fun p hp => hz ⟨p, hp⟩).ge
  refine ⟨fun z => ∑ j ∈ Finset.range N, H j z,
    fun i p => (q i p, ∑ j ∈ Finset.range i, H j (q i p) + min (p.coord 2) (p.coord 3)),
    fun i s a => (μ i s a, ∑ j ∈ Finset.range i, H j (μ i s a)), Φ, cH N le_rfl,
    fun z => Finset.sum_nonneg fun j hj => H0 j (Finset.mem_range.1 hj) z, fun i hi => ?_, p1,
    fun x => ⟨fun h => p5 x h.1 h.2, ?_⟩, fun i hi => ?_, fun s a => rfl, fun s a => rfl,
    (hP N le_rfl).1, (hP N le_rfl).2.2, (hP N le_rfl).2.1, p2, fun s a => ?_, fun s a => ?_, fun i hi p => ?_⟩
  · have hc := (hQ i hi).1.continuous
    exact hc.prodMk (((cH i hi.le).comp hc).add ((hco 2).min (hco 3)))
  · rintro ⟨i, hi, p, rfl⟩
    have h1 : 0 ≤ ∑ j ∈ Finset.range i, H j (q i p) := Finset.sum_nonneg fun j hj =>
      H0 j ((Finset.mem_range.1 hj).trans hi) _
    have h2 : ∑ j ∈ Finset.range (i + 1), H j (q i p) ≤ ∑ j ∈ Finset.range N, H j (q i p) :=
      Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono hi) fun k hk _ =>
        H0 k (Finset.mem_range.1 hk) _
    rw [Finset.sum_range_succ, (hQ i hi).2.2.1, thick] at h2
    have a := le_min (p.nonneg 0) (p.nonneg 1)
    have b := le_min (p.nonneg 2) (p.nonneg 3)
    exact ⟨add_nonneg h1 b, by dsimp only; linarith⟩
  · obtain ⟨-, -, h1, -, -, -, hFl, h3⟩ := hQ i hi
    have hbot : ∀ p : Point (Fin 4) ℝ 2, min (p.coord 2) (p.coord 3) = 0 → ∀ z, z = q i p →
        (z, ∑ j ∈ Finset.range i, H j z) =
          (q i p, ∑ j ∈ Finset.range i, H j (q i p) + min (p.coord 2) (p.coord 3)) := by
      rintro p hp _ rfl; rw [hp, add_zero]
    have htop : ∀ p : Point (Fin 4) ℝ 2, min (p.coord 0) (p.coord 1) = 0 → ∀ z, z = q i p →
        (z, ∑ j ∈ Finset.range (i + 1), H j z) =
          (q i p, ∑ j ∈ Finset.range i, H j (q i p) + min (p.coord 2) (p.coord 3)) := by
      rintro p hp _ rfl; rw [Finset.sum_range_succ, h1, thick, hp, zero_add]
    refine ⟨fun a => hbot _ (min_eq_right (a.nonneg 2)) _ (hFl.bot_f a),
      fun a => hbot _ (min_eq_left (a.nonneg 2)) _ (hFl.bot_g a),
      fun a => htop _ (min_eq_right (a.nonneg 2)) _ (hFl.top_f a),
      fun a => htop _ (min_eq_left (a.nonneg 2)) _ (hFl.top_g a), fun s a hf hg => ?_⟩
    have e : μ (i + 1) s a = μ i s (a.map (ρ i s)) := hFl.other s a hf hg
    refine Prod.ext e ?_
    change ∑ j ∈ Finset.range (i + 1), H j (μ (i + 1) s a) = _
    rw [e, Finset.sum_range_succ]
    rw [show H i (μ i s (a.map (ρ i s))) = 0 from h3 s a hf hg, add_zero]
  · change Φ (Glue.pt (E 0) s a, _) = _
    rw [show (∑ j ∈ Finset.range 0, H j (μ 0 s a)) = 0 from Finset.sum_range_zero _, p3]
    exact hV 0 _ N.zero_le s a rfl
  · exact (p4 _).trans (hV N _ le_rfl s a rfl)
  · refine ⟨?_, (hQ i hi).2.2.2.2.2.1 p⟩
    rw [← (hQ i hi).2.2.1 p]
    exact Finset.single_le_sum (f := fun j => H j (q i p)) (fun j hj => H0 j (Finset.mem_range.1 hj) _)
      (Finset.mem_range.2 hi)

end QOU.Core.SimplexGluing
