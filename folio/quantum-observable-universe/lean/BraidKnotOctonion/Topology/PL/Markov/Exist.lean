/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Fan
import Mathlib.Topology.MetricSpace.Thickening

set_option autoImplicit false

/-!
# Fans exist

Let `[a, b]` be an edge that turns negatively, and `O` an obstacle. Suppose that from every point
`p` of the edge some point of the axis is **clear** : short throws near `p` through axis points
near it meet `O` only in `[a, b]`. Then the whole edge has a fan that meets `O` only in `[a, b]`
(`exists_fan`). It can be chosen with prescribed breakpoints, and generic with respect to finitely
many given points and finitely many given heights.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology Filter

variable {a b c m p q s t z : Fin 3 → ℝ} {d d₁ η κ κ' ν : ℝ}
  {l l' : List ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {O O' : Set (Fin 3 → ℝ)}

/-- Short throws near `p` through axis points near height `d₁` meet `O` only in `[a, b]`. -/
def Clear (O : Set (Fin 3 → ℝ)) (a b : Fin 3 → ℝ) (d₁ : ℝ) (p : Fin 3 → ℝ) : Prop :=
  ∃ ε > 0, ∀ d s t m η, |d - d₁| < ε → s ∈ segment ℝ a b → t ∈ segment ℝ a b →
    m ∈ segment ℝ a b → dist s p < ε → dist t p < ε → dist m p < ε → 0 < η → η < ε →
      convexHull ℝ {s, t, beyond d m η} ∩ O ⊆ segment ℝ a b

lemma Clear.union (h : Clear O a b d₁ p) (h' : Clear O' a b d₁ p) : Clear (O ∪ O') a b d₁ p := by
  obtain ⟨ε, h0, h⟩ := h
  obtain ⟨ε', h0', h'⟩ := h'
  refine ⟨min ε ε', lt_min h0 h0', fun d s t m η hd hs ht hm h1 h2 h3 h4 h5 => ?_⟩
  rw [lt_min_iff] at hd h1 h2 h3 h5
  rintro z ⟨hz, hz' | hz'⟩
  · exact h d s t m η hd.1 hs ht hm h1.1 h2.1 h3.1 h4 h5.1 ⟨hz, hz'⟩
  · exact h' d s t m η hd.2 hs ht hm h1.2 h2.2 h3.2 h4 h5.2 ⟨hz, hz'⟩

/-- **A closed obstacle that misses the segment from `p` to the axis point.** -/
theorem clear_of_disjoint (hO : IsClosed O) (h : Disjoint (segment ℝ p (axisPt d₁)) O) :
    Clear O a b d₁ p := by
  have h1 : Disjoint (convexHull ℝ {p, p, axisPt d₁}) O := by
    rw [show ({p, p, axisPt d₁} : Set (Fin 3 → ℝ)) = {p, axisPt d₁} by simp, convexHull_pair]
    exact h
  have h2 := eventually_disjoint_tri hO h1
  have cax : Continuous axisPt := by
    unfold axisPt; exact continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop
  have hc : Continuous fun q : ℝ × (Fin 3 → ℝ) × (Fin 3 → ℝ) × (Fin 3 → ℝ) × ℝ =>
      (q.2.1, q.2.2.1, beyond q.1 q.2.2.2.1 q.2.2.2.2) := by
    have := cax.comp (continuous_fst (X := ℝ) (Y := (Fin 3 → ℝ) × (Fin 3 → ℝ) × (Fin 3 → ℝ) × ℝ))
    simp only [Function.comp_def] at this
    unfold beyond; fun_prop
  have h3 : Tendsto (fun q : ℝ × (Fin 3 → ℝ) × (Fin 3 → ℝ) × (Fin 3 → ℝ) × ℝ =>
      (q.2.1, q.2.2.1, beyond q.1 q.2.2.2.1 q.2.2.2.2)) (𝓝 (d₁, p, p, p, 0))
      (𝓝 (p, p, axisPt d₁)) := by
    have := hc.tendsto (d₁, p, p, p, 0)
    simpa [beyond] using this
  obtain ⟨ε, hε, h4⟩ := Metric.eventually_nhds_iff.1 (h3.eventually h2)
  refine ⟨ε, hε, fun d s t m η hd _ _ _ hs ht hm h5 h6 => ?_⟩
  have := h4 (y := (d, s, t, m, η)) (by
    simp only [Prod.dist_eq, max_lt_iff, Real.dist_eq, sub_zero]
    exact ⟨hd, hs, ht, hm, by rwa [abs_of_pos h5]⟩)
  rintro z ⟨hz, hz'⟩
  exact absurd hz' (Set.disjoint_left.1 this hz)

/-- The points where the fan is cut, together with its end. -/
def cuts (l : List ((Fin 3 → ℝ) × (Fin 3 → ℝ))) : Set (Fin 3 → ℝ) := {q | ∃ c, (c, q) ∈ l}

/-- The point of the line `a b` with parameter `κ`. -/
def pt (a b : Fin 3 → ℝ) (κ : ℝ) : Fin 3 → ℝ := a + κ • (b - a)

lemma pt_mem (h0 : 0 ≤ κ) (h1 : κ ≤ 1) : pt a b κ ∈ segment ℝ a b :=
  ⟨1 - κ, κ, by linarith, h0, by ring, by unfold pt; module⟩

@[simp] lemma pt_zero : pt a b 0 = a := by unfold pt; module
@[simp] lemma pt_one : pt a b 1 = b := by unfold pt; module

lemma turn_pt (a b : Fin 3 → ℝ) (κ κ' : ℝ) : turn (pt a b κ) (pt a b κ') = (κ' - κ) * turn a b :=
  turn_line a b κ κ'

lemma pt_inj (hab : turn a b ≠ 0) (h : pt a b κ = pt a b κ') : κ = κ' := by
  have := turn_pt a b κ κ'
  rw [h] at this
  have h2 : turn (pt a b κ') (pt a b κ') = 0 := by unfold turn; ring
  rw [h2] at this
  linarith [(mul_eq_zero.1 this.symm).resolve_right hab]

lemma pt_seg (hab : turn a b ≠ 0) (h : κ ≤ κ') : pt a b ν ∈ segment ℝ (pt a b κ) (pt a b κ') ↔
    κ ≤ ν ∧ ν ≤ κ' := by
  constructor
  · rintro ⟨α, β, h1, h2, h3, h4⟩
    have : ν = α * κ + β * κ' := pt_inj hab (by
      rw [← h4]; obtain rfl : α = 1 - β := by linarith
      unfold pt; module)
    obtain rfl : α = 1 - β := by linarith
    constructor <;> nlinarith
  · rintro ⟨h1, h2⟩
    rcases eq_or_lt_of_le (h1.trans h2) with h3 | h3
    · obtain rfl : ν = κ := by linarith
      exact left_mem_segment ℝ _ _
    · have h4 : κ' - κ ≠ 0 := by linarith
      refine ⟨1 - (ν - κ) / (κ' - κ), (ν - κ) / (κ' - κ), ?_, div_nonneg (by linarith)
        (by linarith), by ring, ?_⟩
      · rw [sub_nonneg, div_le_one (by linarith)]; linarith
      · have h5 : (ν - κ) / (κ' - κ) * (κ' - κ) = ν - κ := div_mul_cancel₀ _ h4
        generalize (ν - κ) / (κ' - κ) = x at h5
        unfold pt; ext i
        simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
        linear_combination (b i - a i) * h5

/-- A fan on the part of `[a, b]` with parameters from `κ` to `κ'`. It meets the obstacle `O` only
in `[a, b]`; it meets the planes through `a, b` and the axis points of heights in `X` only in the
line `a b`; it is cut in all points of `W` and in no point of `Y`; and no apex of it lies opposite a
point of `Z`. -/
structure GoodFan (a b : Fin 3 → ℝ) (O W Y Z : Set (Fin 3 → ℝ)) (X : Set ℝ) (κ κ' : ℝ)
    (l : List ((Fin 3 → ℝ) × (Fin 3 → ℝ))) : Prop where
  ok : FanOK (pt a b κ') (pt a b κ) l
  ne : l ≠ []
  off : fanSet (pt a b κ) l ∩ O ⊆ segment ℝ a b
  line : ∀ x, pt a b x ∈ fanSet (pt a b κ) l → κ ≤ x ∧ x ≤ κ'
  planes : ∀ z ∈ fanSet (pt a b κ) l, ∀ d ∈ X, det₃ (b - a) (axisPt d - a) (z - a) = 0 →
    ∃ x, z = pt a b x
  heights : ∃ H : Set ℝ, H.Finite ∧ ∀ z ∈ fanSet (pt a b κ) l, ∃ d ∈ H,
    det₃ (b - a) (axisPt d - a) (z - a) = 0
  cut : ∀ x, κ < x → x < κ' → pt a b x ∈ W → pt a b x ∈ cuts l
  uncut : ∀ e ∈ l, e.2 ∈ Y → e.2 = pt a b κ'
  opp : ∀ e ∈ l, ∀ z ∈ Z, z ∈ segment ℝ a b → turn e.1 z ≠ 0

variable {W Y Z : Set (Fin 3 → ℝ)} {X : Set ℝ}

lemma FanOK.end_cut : ∀ {p l}, FanOK q p l → l ≠ [] → q ∈ cuts l
  | _, [], _, h => absurd rfl h
  | p, (c, r) :: l, h, _ => by
    cases l with
    | nil => obtain rfl : r = q := h.2.2.2.2.2; exact ⟨c, by simp⟩
    | cons x l =>
      obtain ⟨c', h'⟩ := h.2.2.2.2.2.end_cut (by simp)
      exact ⟨c', by simp [h']⟩

/-- **Joining good fans.** -/
theorem GoodFan.join (hab : turn a b ≠ 0) (h1 : κ < ν) (h2 : ν < κ') (hY : pt a b ν ∉ Y)
    (hl : GoodFan a b O W Y Z X κ ν l)
    (hl' : ∀ H : Set ℝ, H.Finite → ∃ l', GoodFan a b O W Y Z (X ∪ H) ν κ' l') :
    ∃ l'', GoodFan a b O W Y Z X κ κ' l'' := by
  obtain ⟨H, hH, hH'⟩ := hl.heights
  obtain ⟨l', hl'⟩ := hl' H hH
  obtain ⟨H', hH₁, hH₁'⟩ := hl'.heights
  have e := fanSet_append (l' := l') hl.ok
  refine ⟨l ++ l', ⟨hl.ok.append hl'.ok ((pt_seg hab (h1.trans h2).le).2 ⟨h1.le, h2.le⟩) ?_,
    by simp [hl.ne], ?_, ?_, ?_, ⟨H ∪ H', hH.union hH₁, ?_⟩, ?_, ?_, ?_⟩⟩
  · rintro z ⟨hz, hz'⟩
    obtain ⟨d, hd, hd'⟩ := hH' z hz
    obtain ⟨x, rfl⟩ := hl'.planes z hz' d (Or.inr hd) hd'
    have : x = ν := le_antisymm (hl.line x hz).2 (hl'.line x hz').1
    rw [this]; rfl
  · rw [e, union_inter_distrib_right]
    exact union_subset hl.off hl'.off
  · intro x hx
    rw [e] at hx
    rcases hx with hx | hx
    · have := hl.line x hx; exact ⟨this.1, by linarith⟩
    · have := hl'.line x hx; exact ⟨by linarith, this.2⟩
  · intro z hz d hd hd'
    rw [e] at hz
    exact hz.elim (fun hz => hl.planes z hz d hd hd') fun hz => hl'.planes z hz d (Or.inl hd) hd'
  · intro z hz
    rw [e] at hz
    rcases hz with hz | hz
    · obtain ⟨d, hd, hd'⟩ := hH' z hz; exact ⟨d, Or.inl hd, hd'⟩
    · obtain ⟨d, hd, hd'⟩ := hH₁' z hz; exact ⟨d, Or.inr hd, hd'⟩
  · intro x hx hx' hxW
    rcases lt_trichotomy x ν with h | rfl | h
    · obtain ⟨c, hc⟩ := hl.cut x hx h hxW; exact ⟨c, by simp [hc]⟩
    · obtain ⟨c, hc⟩ := hl.ok.end_cut hl.ne; exact ⟨c, by simp [hc]⟩
    · obtain ⟨c, hc⟩ := hl'.cut x h hx' hxW; exact ⟨c, by simp [hc]⟩
  · intro x hx hxY
    rcases List.mem_append.1 hx with hx | hx
    · exact absurd (hl.uncut x hx hxY ▸ hxY) hY
    · exact hl'.uncut x hx hxY
  · intro x hx
    rcases List.mem_append.1 hx with hx | hx
    · exact hl.opp x hx
    · exact hl'.opp x hx

/-- **One throw is a good fan.** -/
theorem GoodFan.single (hab : turn a b < 0) (h0 : 0 ≤ κ) (h1 : κ < κ') (h2 : κ' ≤ 1)
    (hκ : κ < ν) (hκ' : ν < κ') (hη : 0 < η) (hZ : pt a b ν ∉ Z) (hd : d ∉ X)
    (hW : ∀ x, κ < x → x < κ' → pt a b x ∉ W)
    (hO : convexHull ℝ {pt a b κ, pt a b κ', beyond d (pt a b ν) η} ∩ O ⊆ segment ℝ a b) :
    GoodFan a b O W Y Z X κ κ' [(beyond d (pt a b ν) η, pt a b κ')] := by
  have ms := pt_mem (a := a) (b := b) h0 (h1.le.trans h2)
  have mt := pt_mem (a := a) (b := b) (h0.trans h1.le) h2
  have mm := pt_mem (a := a) (b := b) (h0.trans hκ.le) (hκ'.le.trans h2)
  have e : fanSet (pt a b κ) [(beyond d (pt a b ν) η, pt a b κ')] =
      convexHull ℝ {pt a b κ, pt a b κ', beyond d (pt a b ν) η} := by simp [fanSet]
  refine ⟨⟨?_, ?_, ?_, right_mem_segment ℝ _ _, by simp [fanSet], rfl⟩, by simp, by rwa [e], ?_, ?_,
    ⟨{d}, finite_singleton d, ?_⟩, fun x h3 h4 h5 => absurd h5 (hW x h3 h4), by simp, ?_⟩
  · rw [turn_pt]; nlinarith
  · rw [turn_beyond, turn_pt]; nlinarith [mul_pos hη (sub_pos.2 hκ)]
  · rw [beyond_turn, turn_pt]; nlinarith [mul_pos hη (sub_pos.2 hκ')]
  · intro x hx
    rw [e] at hx
    exact (pt_seg hab.ne h1.le).1 (tri_line hab.ne ms mt mm hη hx)
  · intro z hz d' hd' h3
    rw [e] at hz
    have h4 := det_beyond ms mt mm hz
    rcases exists_height hab.ne z with ⟨x, hx⟩ | ⟨d₀, h5⟩
    · exact ⟨x, hx⟩
    · have e1 : d = d₀ := by_contra fun h => h5 d h h4
      have e2 : d' = d₀ := by_contra fun h => h5 d' h h3
      exact absurd (by rw [e1, ← e2]; exact hd') hd
  · intro z hz
    rw [e] at hz
    exact ⟨d, rfl, det_beyond ms mt mm hz⟩
  · intro x hx z hz hz'
    obtain rfl := List.mem_singleton.1 hx
    obtain ⟨x, -, -, h3⟩ := eq_line hz'
    have h3 : z = pt a b x := h3
    rw [beyond_turn, h3, turn_pt]
    refine mul_ne_zero (by linarith) (mul_ne_zero (fun h => hZ ?_) hab.ne)
    rw [show ν = x by linarith, ← h3]; exact hz

/-- **All sufficiently short parts of the edge can be thrown.** -/
theorem exists_short (hO : ∀ p ∈ segment ℝ a b, ∃ d₁, Clear O a b d₁ p) :
    ∃ δ > 0, ∀ κ κ', 0 ≤ κ → κ < κ' → κ' ≤ 1 → κ' - κ < δ → ∃ d₁, ∃ ε > 0, ∀ d ν η,
      |d - d₁| < ε → κ < ν → ν < κ' → 0 < η → η < ε →
        convexHull ℝ {pt a b κ, pt a b κ', beyond d (pt a b ν) η} ∩ O ⊆ segment ℝ a b := by
  have hcomp : IsCompact (segment ℝ a b) := by
    rw [segment_eq_image]
    exact isCompact_Icc.image (by fun_prop)
  choose! d₁ hd using hO
  choose! ε hε hc using hd
  obtain ⟨δ, hδ, h⟩ := lebesgue_number_lemma_of_metric (ι := segment ℝ a b)
    (c := fun p => Metric.ball (p : Fin 3 → ℝ) (ε p)) hcomp (fun _ => Metric.isOpen_ball)
    (fun p hp => mem_iUnion.2 ⟨⟨p, hp⟩, Metric.mem_ball_self (hε p hp)⟩)
  refine ⟨δ / (dist a b + 1), by positivity, fun κ κ' h0 h1 h2 h3 => ?_⟩
  obtain ⟨⟨p, hp⟩, hsub⟩ := h (pt a b κ) (pt_mem h0 (h1.le.trans h2))
  refine ⟨d₁ p, ε p, hε p hp, fun d ν η hd hν hν' hη hη' => ?_⟩
  have near : ∀ x, κ ≤ x → x ≤ κ' → dist (pt a b x) p < ε p := by
    intro x hx hx'
    refine hsub ?_
    rw [Metric.mem_ball, dist_eq_norm, show pt a b x - pt a b κ = (x - κ) • (b - a) by
      unfold pt; module, norm_smul, Real.norm_eq_abs, abs_of_nonneg (by linarith), ← dist_eq_norm,
      dist_comm b a]
    have h4 : (κ' - κ) * (dist a b + 1) < δ := by rwa [lt_div_iff₀ (by positivity)] at h3
    nlinarith [dist_nonneg (x := a) (y := b)]
  exact hc p hp d _ _ _ η hd (pt_mem h0 (h1.le.trans h2)) (pt_mem (h0.trans h1.le) h2)
    (pt_mem (h0.trans hν.le) (hν'.le.trans h2)) (near _ le_rfl h1.le) (near _ h1.le le_rfl)
    (near _ hν.le hν'.le) hη hη'

lemma finite_pt (hab : turn a b ≠ 0) (hY : Y.Finite) : {x | pt a b x ∈ Y}.Finite :=
  hY.preimage fun _ _ _ _ h => pt_inj hab h

/-- **Fans exist.** -/
theorem exists_goodFan (hab : turn a b < 0) (hO : ∀ p ∈ segment ℝ a b, ∃ d₁, Clear O a b d₁ p)
    (hW : W.Finite) (hY : Y.Finite) (hZ : Z.Finite) (hWY : Disjoint W Y) (hX : X.Finite) :
    ∃ l, GoodFan a b O W Y Z X 0 1 l := by
  obtain ⟨δ, hδ, hs⟩ := exists_short hO
  suffices H : ∀ κ κ', 0 ≤ κ → κ < κ' → κ' ≤ 1 → ∀ X : Set ℝ, X.Finite →
      ∃ l, GoodFan a b O W Y Z X κ κ' l from H 0 1 le_rfl one_pos le_rfl X hX
  induction W, hW using Set.Finite.induction_on with
  | empty =>
    have key : ∀ n : ℕ, ∀ κ κ', 0 ≤ κ → κ < κ' → κ' ≤ 1 → κ' - κ < δ + n * (δ / 2) →
        ∀ X : Set ℝ, X.Finite → ∃ l, GoodFan a b O ∅ Y Z X κ κ' l := by
      intro n
      have short : ∀ κ κ', 0 ≤ κ → κ < κ' → κ' ≤ 1 → κ' - κ < δ →
          ∀ X : Set ℝ, X.Finite → ∃ l, GoodFan a b O ∅ Y Z X κ κ' l := by
        intro κ κ' h0 h1 h2 h3 X hX
        obtain ⟨d₁, ε, hε, h⟩ := hs κ κ' h0 h1 h2 h3
        obtain ⟨d, hd, hdX⟩ := ((Ioo_infinite (show d₁ - ε < d₁ + ε by linarith)).diff hX).nonempty
        obtain ⟨ν, hν, hνZ⟩ := ((Ioo_infinite h1).diff (finite_pt hab.ne hZ)).nonempty
        exact ⟨_, GoodFan.single hab h0 h1 h2 hν.1 hν.2 (half_pos hε) hνZ hdX (by simp)
          (h d ν (ε / 2) (by rw [abs_lt]; constructor <;> linarith [hd.1, hd.2]) hν.1 hν.2
            (half_pos hε) (half_lt_self hε))⟩
      induction n with
      | zero => intro κ κ' h0 h1 h2 h3; exact short κ κ' h0 h1 h2 (by simpa using h3)
      | succ n ih =>
        intro κ κ' h0 h1 h2 h3 X hX
        by_cases h4 : κ' - κ < δ
        · exact short κ κ' h0 h1 h2 h4 X hX
        · push_neg at h4
          obtain ⟨ν, hν, hνY⟩ := ((Ioo_infinite (show κ' - δ < κ' - δ / 2 by linarith)).diff
            (finite_pt hab.ne hY)).nonempty
          push_cast at h3
          obtain ⟨l, hl⟩ := ih κ ν h0 (by linarith [hν.1]) (by linarith [hν.2])
            (by linarith [hν.2]) X hX
          exact hl.join hab.ne (by linarith [hν.1]) (by linarith [hν.2]) hνY fun H hH =>
            short ν κ' (by linarith [hν.1]) (by linarith [hν.2]) h2 (by linarith [hν.1]) _
              (hX.union hH)
    intro κ κ' h0 h1 h2
    obtain ⟨n, hn⟩ := exists_nat_gt ((κ' - κ) / (δ / 2))
    refine key n κ κ' h0 h1 h2 ?_
    rw [div_lt_iff₀ (by positivity)] at hn
    linarith
  | @insert w W _ _ ih =>
    have ih := ih (hWY.mono_left (subset_insert _ _))
    have hw : w ∉ Y := Set.disjoint_left.1 hWY (mem_insert _ _)
    -- a good fan for `W` that also cuts in `w` when `w` lies strictly inside
    have up : ∀ {κ κ' : ℝ} {X l}, GoodFan a b O W Y Z X κ κ' l →
        (∀ x, κ < x → x < κ' → pt a b x = w → pt a b x ∈ cuts l) →
        GoodFan a b O (insert w W) Y Z X κ κ' l := fun h h' =>
      ⟨h.ok, h.ne, h.off, h.line, h.planes, h.heights, fun x h1 h2 h3 =>
        h3.elim (h' x h1 h2) (h.cut x h1 h2), h.uncut, h.opp⟩
    intro κ κ' h0 h1 h2 X hX
    by_cases hx : ∃ x, κ < x ∧ x < κ' ∧ pt a b x = w
    · obtain ⟨x, hx1, hx2, rfl⟩ := hx
      obtain ⟨l, hl⟩ := ih κ x h0 hx1 (hx2.le.trans h2) X hX
      refine (up hl fun y _ h4 h5 => absurd (pt_inj hab.ne h5) h4.ne).join hab.ne hx1 hx2 hw
        fun H hH => ?_
      obtain ⟨l', hl'⟩ := ih x κ' (h0.trans hx1.le) hx2 h2 _ (hX.union hH)
      exact ⟨l', up hl' fun y h4 _ h5 => absurd (pt_inj hab.ne h5) h4.ne'⟩
    · obtain ⟨l, hl⟩ := ih κ κ' h0 h1 h2 X hX
      exact ⟨l, up hl fun x h3 h4 h5 => absurd ⟨x, h3, h4, h5⟩ hx⟩

end QOU.MathlibExt.PL
