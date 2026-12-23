/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.NewColour

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# A one-sided colouring from a potential on the surface: the proof

`Strands.exists_oneSided`: a colouring with a potential on the sheets agrees far to the right with a colouring that vanishes far to the left.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MathlibExt.LinkDiagram

namespace Sheets

variable {τ Φ F : Type*} [AddCommGroup F] {S : Sheets τ Φ} [Fintype τ] [DecidableEq τ]

/-- The signed number of all sheets is larger by one on the left of a strand. -/
lemma num_boundary {x : ℝ × ℝ} {T₀ : τ} {f : Φ} (hB : S.Boundary x T₀ f) :
    ∃ m, S.Ev x fun y => S.num Finset.univ y = m + if 0 < side (S.t f) (S.h f) y then 1 else 0 := by
  obtain ⟨m, hm⟩ := hB.ite
  obtain ⟨n, hn⟩ : ∃ n, S.Ev x fun y => True → ∑ T ∈ Finset.univ.erase T₀, (if y ∈ S.R T then S.s T else 0) = n :=
    sum_ev _ fun T hT => by
      obtain ⟨m, hm⟩ := (hB.stable T (Finset.ne_of_mem_erase hT)).ite (S.s T) 0
      exact ⟨m, hm.mono fun y hy _ => hy⟩
  exact ⟨m + n, (hm.and hn).mono fun y hy => by rw [num, sum_one T₀, hy.1, hy.2 trivial]; ring⟩

lemma abs_sum_le (A : τ → Prop) [DecidablePred A] : |∑ T, if A T then S.s T else 0| ≤ Fintype.card τ := by
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  calc ∑ T, |if A T then S.s T else 0| ≤ ∑ _T : τ, (1 : ℤ) := Finset.sum_le_sum fun T _ => by
        split_ifs
        · rcases S.sign T with h | h <;> rw [h] <;> norm_num
        · norm_num
    _ = Fintype.card τ := by simp

lemma sweep_zero (g : τ → ℝ × ℝ → F) (p : ℝ × ℝ) {k : ℤ} (hk : (Fintype.card τ : ℤ) + 1 < |k|) : S.sweep g Finset.univ p k = 0 := by
  refine Finset.sum_eq_zero fun T _ => ?_
  have h1 : |S.up T p| ≤ Fintype.card τ := abs_sum_le (S := S) fun T' => p ∈ S.R T' ∧ S.z T p < S.z T' p
  have h2 : k + S.lvl T p ≠ 0 := fun h => by
    unfold lvl at h
    rw [abs_le] at h1
    rcases S.sign T with h' | h' <;> rw [h'] at h <;> rcases lt_abs.1 hk with h3 | h3 <;> omega
  rw [cell, if_neg h2]; simp

end Sheets

open Sheets

namespace Strands

variable {τ V X F : Type*} {S : Sheets τ (V × Bool)} {σ : Equiv.Perm V} {a c : X → V} {ε : X → Bool}
variable (H : Strands S σ a c ε) [Finite V] [Fintype τ] [DecidableEq τ] [AddCommGroup F]

omit [Finite V] [Fintype τ] [DecidableEq τ] [AddCommGroup F] in
lemma off_W {p : ℝ × ℝ} (hp : p ∈ S.W) (f : V × Bool) : p ∉ segment ℝ (S.t f) (S.h f) := fun h => S.side_ne p hp f (side_of_mem h)

/-- The colour of a strand from the values `Q` of the number and the signed sum of the sheets at two points. -/
def J (Q : ℝ × ℝ → ℤ × (ℤ → F)) (v : ℤ → F) (p q : ℝ × ℝ) (k : ℤ) : F :=
  (Q p).2 k - (Q q).2 (k + 1) + if 0 < k + (Q p).1 then v k else 0

/-- The relation at a crossing passes to the new colours. -/
lemma J_cross (Q : ℝ × ℝ → ℤ × (ℤ → F)) {A B D E : ℝ × ℝ} (h1 : (Q A).1 = (Q B).1 + 1) (h2 : (Q D).1 = (Q E).1 + 1)
    (h3 : (Q D).1 = (Q A).1 + 1) {o l r : ℤ → F} (ho : J Q o A B = J Q o D E) (h : ∀ k, l k - o k = r (k + 1) - o (k + 1)) (k : ℤ) :
    J Q l D A k - J Q o D E k = J Q r E B (k + 1) - J Q o D E (k + 1) := by
  rw [← congrFun ho (k + 1)]
  simp only [J]
  have e1 : (0 < k + 1 + (Q E).1) ↔ 0 < k + (Q D).1 := by omega
  have e2 : (0 < k + 1 + (Q A).1) ↔ 0 < k + (Q D).1 := by omega
  simp only [e1, e2]
  split_ifs
  · have := h k
    rw [sub_eq_iff_eq_add] at this
    rw [this]; abel
  · abel

include H

omit [Finite V] in
/-- Near points off the exceptional set and off the strands, the signed sum of all sheets is constant. -/
lemma quiet_univ {x : ℝ × ℝ} (hx : x ∉ S.Z) (hs : ∀ f, x ∉ segment ℝ (S.t f) (S.h f)) : S.Quiet Finset.univ x := by
  rcases (H.pic x hx).2 with h | ⟨T₀, T₁, h⟩ | ⟨T₀, f, h⟩
  · exact Or.inl h
  · exact Or.inr (Or.inl ⟨T₀, T₁, h, by simp⟩)
  · exact absurd (openSegment_subset_segment ℝ _ _ h.mem) (hs f)

omit [Fintype τ] [DecidableEq τ] [AddCommGroup F] in
lemma eq_of_beside' {M : Type*} {Q : ℝ × ℝ → M} (hQ : ∀ p q, Free S.t S.h univ p q → Q p = Q q) {f : V × Bool} {s : ℝ} {p p' : ℝ × ℝ}
    (hp : Beside S.t S.h univ univ s f p) (hp' : Beside S.t S.h univ univ s f p') : Q p = Q p' :=
  eq_of_beside Q convex_univ (fun p _ q _ h => hQ p q h) (fun g _ hg => H.disj f g hg.symm) hp hp'

omit [Finite V] [Fintype τ] [DecidableEq τ] [AddCommGroup F] in
/-- The two halves of an edge have the same sides. -/
lemma side_half (v : V) : ∃ ρ > (0 : ℝ), ∀ p, side (S.t (v, true)) (S.h (v, true)) p = ρ * side (S.t (v, false)) (S.h (v, false)) p := by
  obtain ⟨ρ, h, e⟩ := H.straight v
  refine ⟨ρ, h, fun p => ?_⟩
  rw [H.t0, H.h0, H.t1, H.h1, e]
  simp only [side, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Prod.fst_neg, Prod.snd_neg, Prod.fst_sub, Prod.snd_sub]
  ring

variable {y : V → ℤ → F} {g : τ → ℝ × ℝ → F}

/-- **Along the upper strand of a crossing** the new colour does not change. -/
lemma shift_top (hy : ∀ x, y (σ (ovr a c ε x)) = y (ovr a c ε x)) (hP : S.Potential (half σ y) g S.Zᶜ) (x : X) :
    ∃ p q p' q', p ∈ S.W ∧ q ∈ S.W ∧ p' ∈ S.W ∧ q' ∈ S.W ∧
      Beside S.t S.h univ univ 1 (ovr a c ε x, false) p ∧ Beside S.t S.h univ univ (-1) (ovr a c ε x, false) q ∧
      Beside S.t S.h univ univ 1 (ovr a c ε x, true) p' ∧ Beside S.t S.h univ univ (-1) (ovr a c ε x, true) q' ∧
      S.shift g (y (ovr a c ε x)) Finset.univ p q = S.shift g (y (ovr a c ε x)) Finset.univ p' q' := by
  obtain ⟨C, O, hO, hC⟩ := H.cut x
  set o := ovr a c ε x with ho
  set c₀ := H.m o with hc₀
  have hZ : (S.Z \ {c₀})ᶜ ∈ nhds c₀ := (S.hZ.subset diff_subset).isClosed.isOpen_compl.mem_nhds fun h => h.2 rfl
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.1 (Filter.inter_mem hO hZ)
  have hne : H.r o - H.m o ≠ 0 := sub_ne_zero.2 (H.ne o)
  obtain ⟨ρ, hρ, hside⟩ := H.side_half o
  -- on each side of the strand the sheets above are constant
  have const : ∀ s : ℝ, ∀ p ∈ Metric.ball c₀ r, ∀ q ∈ Metric.ball c₀ r, p ∈ S.W → q ∈ S.W →
      0 < s * side (S.t (o, false)) (S.h (o, false)) p → 0 < s * side (S.t (o, false)) (S.h (o, false)) q →
      (S.num C p, S.sweep g C p) = (S.num C q, S.sweep g C q) := by
    intro s p hp q hq hpW hqW hps hqs
    have hopen : IsOpen {p | 0 < s * side (S.t (o, false)) (S.h (o, false)) p} := by
      unfold side; exact isOpen_lt (by fun_prop) (by fun_prop)
    have hconv : Convex ℝ {p | 0 < s * side (S.t (o, false)) (S.h (o, false)) p} :=
      convex_iff_segment_subset.2 fun u hu v hv w hw => side_pos_of_segment hu hv hw
    refine near_const (Q := fun p => (S.num C p, S.sweep g C p)) S.hW S.hZ S.hZW ((convex_ball c₀ r).inter hconv) (fun z hz hzZ => ?_)
      (Metric.isOpen_ball.inter hopen) ⟨hp, hps⟩ ⟨hq, hqs⟩ hpW hqW
    have h0 : side (S.t (o, false)) (S.h (o, false)) z ≠ 0 := fun h => by have := hz.2; simp only [mem_setOf_eq, h, mul_zero, lt_irrefl] at this
    have hzc : z ≠ c₀ := fun h => h0 (by rw [h, hc₀, ← H.h0]; exact side_self_right _ _)
    refine sweep_const hP (H.pic z hzZ).1 ((hC z (hb hz.1).1 hzc).2 fun i hi => ?_) hzZ
    cases i
    · exact h0 (side_of_mem hi)
    · have := side_of_mem hi
      rw [hside] at this
      exact h0 ((mul_eq_zero.1 this).resolve_left hρ.ne')
  -- the points near one of the halves
  have pts : ∀ i, (∃ α ≠ 0, ∃ s, Ray S.t S.h (o, i) c₀ α s) → ∃ p ∈ Metric.ball c₀ r, ∃ q ∈ Metric.ball c₀ r, p ∈ S.W ∧ q ∈ S.W ∧
      Beside S.t S.h univ univ 1 (o, i) p ∧ Beside S.t S.h univ univ (-1) (o, i) q ∧
      S.shift g (y o) Finset.univ p q = S.shift g (y o) C p q := by
    rintro i ⟨α, hα, s, hR⟩
    obtain ⟨z, hz, hzf, hzZ, hzc⟩ := exists_inner hR hα (Metric.ball_mem_nhds c₀ hr)
    obtain ⟨T₀, h0, hB, hT⟩ := (hC z (hb hz).1 hzc).1 i hzf
    obtain ⟨O', hO', h⟩ := shift_eq hP (H.pic z hzZ).1 hzZ hB h0 hT
    obtain ⟨p, hp, q, hq, hpW, hqW, h1, h2⟩ := H.exists_beside hzf (Filter.inter_mem hO' (Metric.isOpen_ball.mem_nhds hz))
    refine ⟨p, hp.2, q, hq.2, hpW, hqW, h1, h2, ?_⟩
    have hu : half σ y (o, i) = y o := by cases i <;> simp [half, ho, hy]
    rw [← hu]
    exact h p hp.1 q hq.1 hpW hqW (by simpa using h1.2.1) (by simpa using h2.2.1)
  obtain ⟨p, hp, q, hq, hpW, hqW, h1, h2, h3⟩ := pts false ⟨_, hne, _, H.ray0 o⟩
  obtain ⟨p', hp', q', hq', hpW', hqW', h1', h2', h3'⟩ := pts true ⟨_, neg_ne_zero.2 hne, _, H.ray1 o⟩
  refine ⟨p, q, p', q', hpW, hqW, hpW', hqW', h1, h2, h1', h2', ?_⟩
  have k1 := h1'.2.1
  have k2 := h2'.2.1
  rw [hside] at k1 k2
  have e1 := const 1 p hp p' hp' hpW hpW' h1.2.1 (by
    rw [mul_left_comm] at k1; exact (mul_pos_iff_of_pos_left hρ).1 k1)
  have e2 := const (-1) q hq q' hq' hqW hqW' h2.2.1 (by
    rw [mul_left_comm] at k2; exact (mul_pos_iff_of_pos_left hρ).1 k2)
  rw [h3, h3']
  funext k
  simp only [shift]
  rw [congrFun (Prod.mk.inj e1).2 k, congrFun (Prod.mk.inj e2).2 (k + 1), (Prod.mk.inj e1).1]

/-- **The one-sided colouring.** A colouring with a potential on the sheets agrees far to the right with a colouring that vanishes far to
the left. -/
theorem exists_oneSided (hy : IsCol σ a c ε y) (hP : S.Potential (half σ y) g S.Zᶜ) :
    ∃ y' : V → ℤ → F, IsCol σ a c ε y' ∧ ∃ M : ℤ, ∀ v k, (k < -M → y' v k = 0) ∧ (M < k → y' v k = y v k) := by
  -- the number and the signed sum of the sheets, extended to all points off the strands
  obtain ⟨Q, hQ1, -, hQ⟩ := exists_extension (t := S.t) (h := S.h) (Ab := univ) (U := univ)
    (Q := fun p => (S.num Finset.univ p, S.sweep g Finset.univ p)) S.hW S.hZ S.hZW convex_univ isOpen_univ fun x _ hx hs =>
      sweep_const hP (H.pic x hx).1 (H.quiet_univ hx fun f => hs f (mem_univ _)) hx
  replace hQ : ∀ p q, Free S.t S.h univ p q → Q p = Q q := fun p q h => hQ p (mem_univ _) q (mem_univ _) h
  have hQW : ∀ p ∈ S.W, Q p = (S.num Finset.univ p, S.sweep g Finset.univ p) := fun p hp =>
    hQ1 p (mem_univ _) hp fun f _ => off_W hp f
  have hJ : ∀ v p q, p ∈ S.W → q ∈ S.W → J Q v p q = S.shift g v Finset.univ p q := fun v p q hp hq => by
    funext k; rw [J, hQW p hp, hQW q hq]; rfl
  -- one value on each side
  have uniq : ∀ {f : V × Bool} {s : ℝ} {p p' : ℝ × ℝ}, Beside S.t S.h univ univ s f p → Beside S.t S.h univ univ s f p' → Q p = Q p' :=
    fun h h' => H.eq_of_beside' hQ h h'
  have uniqJ : ∀ {f : V × Bool} {p q p' q' : ℝ × ℝ} (v : ℤ → F), Beside S.t S.h univ univ 1 f p → Beside S.t S.h univ univ (-1) f q →
      Beside S.t S.h univ univ 1 f p' → Beside S.t S.h univ univ (-1) f q' → J Q v p q = J Q v p' q' := fun v h1 h2 h3 h4 => by
    funext k; rw [J, J, uniq h1 h3, uniq h2 h4]
  have ex : ∀ f : V × Bool, ∃ p q, p ∈ S.W ∧ q ∈ S.W ∧ Beside S.t S.h univ univ 1 f p ∧ Beside S.t S.h univ univ (-1) f q ∧
      (Q p).1 = (Q q).1 + 1 := by
    intro f
    obtain ⟨x, hx, hxZ⟩ := H.exists_inner' f
    obtain ⟨T₀, hB⟩ := H.boundary hxZ hx
    obtain ⟨m, hm⟩ := num_boundary hB
    obtain ⟨p, hp, q, hq, hpW, hqW, h1, h2⟩ := H.exists_beside hx hm
    refine ⟨p, q, hpW, hqW, h1, h2, ?_⟩
    have e1 : S.num Finset.univ p = _ := hp hpW
    have e2 : S.num Finset.univ q = _ := hq hqW
    have s1 : 0 < side (S.t f) (S.h f) p := by simpa using h1.2.1
    have s2 : ¬ 0 < side (S.t f) (S.h f) q := not_lt.2 (by have := h2.2.1; linarith)
    rw [hQW p hpW, hQW q hqW]
    simp only [e1, e2, if_pos s1, if_neg s2]; ring
  choose P P' hP1 hP2 hP3 hP4 hP5 using ex
  have num1 : ∀ {f : V × Bool} {p q : ℝ × ℝ}, Beside S.t S.h univ univ 1 f p → Beside S.t S.h univ univ (-1) f q → (Q p).1 = (Q q).1 + 1 :=
    fun {f p q} h1 h2 => by rw [uniq h1 (hP3 f), uniq h2 (hP4 f), hP5]
  have pos : ∀ {δ : ℝ} {f : V × Bool} {p : ℝ × ℝ}, 0 < δ → Beside S.t S.h univ univ δ f p → Beside S.t S.h univ univ 1 f p :=
    fun hδ h => ⟨h.1, by rw [one_mul]; exact (mul_pos_iff_of_pos_left hδ).1 h.2.1, h.2.2⟩
  have neg : ∀ {δ : ℝ} {f : V × Bool} {p : ℝ × ℝ}, δ < 0 → Beside S.t S.h univ univ δ f p → Beside S.t S.h univ univ (-1) f p :=
    fun {δ f p} hδ h => ⟨h.1, by
      have := h.2.1
      rw [show δ * side (S.t f) (S.h f) p = (-δ) * (-1 * side (S.t f) (S.h f) p) by ring] at this
      exact (mul_pos_iff_of_pos_left (by linarith)).1 this, h.2.2⟩
  -- the colours of the halves
  let Y : V × Bool → ℤ → F := fun f => J Q (half σ y f) (P f) (P' f)
  have hY : ∀ f p q, Beside S.t S.h univ univ 1 f p → Beside S.t S.h univ univ (-1) f q → Y f = J Q (half σ y f) p q :=
    fun f p q h1 h2 => uniqJ _ (hP3 f) (hP4 f) h1 h2
  have half0 : ∀ v, half σ y (v, false) = y v := fun v => rfl
  have half1 : ∀ v, half σ y (v, true) = y (σ v) := fun v => rfl
  have next : ∀ v, Y (v, true) = Y (σ v, false) := fun v => by
    obtain ⟨p, q, h1, h2, h3, h4⟩ := H.corner_r v Filter.univ_mem
    rw [hY _ p q h1 h3, hY _ p q h2 h4, half0, half1]
  have top : ∀ x, Y (ovr a c ε x, true) = Y (ovr a c ε x, false) := fun x => by
    obtain ⟨p, q, p', q', w1, w2, w3, w4, h1, h2, h3, h4, e⟩ := H.shift_top hy.top hP x
    rw [hY _ p q h1 h2, hY _ p' q' h3 h4, half0, half1, hy.top, hJ _ _ _ w1 w2, hJ _ _ _ w3 w4, e]
  -- the relation at a crossing
  have rel : ∀ x, (ε x = true → ∀ k, Y (und a c ε x, true) k - Y (ovr a c ε x, false) k =
      Y (und a c ε x, false) (k + 1) - Y (ovr a c ε x, false) (k + 1)) ∧
      (ε x = false → ∀ k, Y (und a c ε x, false) k - Y (ovr a c ε x, false) k =
      Y (und a c ε x, true) (k + 1) - Y (ovr a c ε x, false) (k + 1)) := by
    intro x
    obtain ⟨δ, p₁, p₂, p₃, p₄, hδ, hδ0, a1, b1, a2, b2, a3, b3, a4, b4⟩ := H.corners x Filter.univ_mem
    have hor := H.eq_or x
    set o := ovr a c ε x with ho
    set w := und a c ε x with hw
    have htop := top x
    rw [← ho] at htop
    have hyo : half σ y (o, true) = y o := by rw [half1, ho, hy.top]
    constructor
    · intro he k
      have hp := hδ.2 he
      have hn : -δ < 0 := by linarith
      have e1 := hY _ _ _ (pos hp a2) (neg hn a1)
      have e2 := hY _ _ _ (pos hp a3) (neg hn a4)
      have e3 := hY _ _ _ (pos hp b2) (neg hn b3)
      have e4 := hY _ _ _ (pos hp b1) (neg hn b4)
      rw [e3, e4, e1]
      refine J_cross Q (num1 (pos hp a3) (neg hn a4)) (num1 (pos hp a2) (neg hn a1)) (num1 (pos hp b2) (neg hn b3)) ?_ (fun k => ?_) k
      · rw [half0, ← hyo, ← e2, htop, e1, hyo, half0]
      · rcases hor with ⟨h1, h2, -⟩ | ⟨-, -, h⟩
        · rw [half0, half0, half1, h1, h2]; exact hy.pos x he k
        · rw [he] at h; exact absurd h (by decide)
    · intro he k
      have hp : δ < 0 := lt_of_le_of_ne (not_lt.1 fun h => by rw [hδ.1 h] at he; exact absurd he (by decide)) hδ0
      have hn : 0 < -δ := by linarith
      have e1 := hY _ _ _ (pos hn a1) (neg hp a2)
      have e2 := hY _ _ _ (pos hn a4) (neg hp a3)
      have e3 := hY _ _ _ (pos hn b4) (neg hp b1)
      have e4 := hY _ _ _ (pos hn b3) (neg hp b2)
      rw [← htop, e3, e4, e2]
      refine J_cross Q (num1 (pos hn a1) (neg hp a2)) (num1 (pos hn a4) (neg hp a3)) (num1 (pos hn b4) (neg hp b1)) ?_ (fun k => ?_) k
      · rw [hyo, ← half0, ← e1, ← htop, e2, hyo, half0]
      · rcases hor with ⟨-, -, h⟩ | ⟨h1, h2, -⟩
        · rw [he] at h; exact absurd h (by decide)
        · rw [hyo, half0, half1, h1, h2]; exact hy.neg x he k
  refine ⟨fun v => Y (v, false), ⟨fun v hv => ?_, fun x => ?_, fun x he k => ?_, fun x he k => ?_⟩, Fintype.card τ + 2, fun v k => ?_⟩
  · obtain ⟨p, q, h1, h2, h3, h4⟩ := H.corner_m v (Ab := univ) (U := univ) (fun k _ hk => by
      rcases H.at_m v k hk with h | ⟨x, ⟨h, -⟩ | ⟨h, -⟩⟩
      exacts [h, ((hv x).1 h).elim, ((hv x).2 h).elim]) Filter.univ_mem
    rw [← next, hY _ p q h1 h3, hY _ p q h2 h4, half0, half1, hy.off v hv]
  · change Y (σ _, false) = Y (_, false); rw [← next, top]
  · have := (rel x).1 he k
    simp only [ovr, und, he, if_true, next] at this; exact this
  · have := (rel x).2 he k
    simp only [ovr, und, he, Bool.false_eq_true, if_false, next] at this; exact this
  · have hn : |S.num Finset.univ (P (v, false))| ≤ Fintype.card τ := abs_sum_le (S := S) fun T => P (v, false) ∈ S.R T
    rw [abs_le] at hn
    have hv : Y (v, false) k = S.shift g (y v) Finset.univ (P (v, false)) (P' (v, false)) k :=
      congrFun (hJ (y v) _ _ (hP1 (v, false)) (hP2 (v, false))) k
    constructor <;> intro hk <;> change Y (v, false) k = _ <;> rw [hv, shift]
    · rw [sweep_zero g _ (lt_abs.2 (Or.inr (by omega))), sweep_zero g _ (lt_abs.2 (Or.inr (by omega))), if_neg (by omega)]; simp
    · rw [sweep_zero g _ (lt_abs.2 (Or.inl (by omega))), sweep_zero g _ (lt_abs.2 (Or.inl (by omega))), if_pos (by omega)]; simp

end Strands

end QOU.MathlibExt.PL
