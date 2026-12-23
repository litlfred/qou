/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.LinkDiagram.PlaneIndex
import BraidKnotOctonion.Topology.PL.Seifert.OneSided

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The potential of a colouring on one triangle

Let `T` be a triangle of a surface over the plane. Its level is constant off the strands above it (`Strands.lev`). A path in `T`
collects, at each strand above it, the colour of the strand at the level of `T` (`Strands.omega`). A closed path collects nothing
(`Strands.omega_closed`): at a vertex the colours before and after agree, and at a crossing this is the colouring relation.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set MathlibExt.LinkDiagram Sheets

namespace Strands

variable {τ V X F : Type*} {S : Sheets τ (V × Bool)} {σ : Equiv.Perm V} {a c : X → V} {ε : X → Bool}

/-- The strands above the triangle `T`. -/
def Above (S : Sheets τ (V × Bool)) (T : τ) : Set (V × Bool) := {f | S.abv f T = true}

variable (H : Strands S σ a c ε) [Finite V] [Fintype τ] [DecidableEq τ]

include H

/-- The region under a triangle contains no point of its own boundary strands. -/
lemma ne_of_mem {x : ℝ × ℝ} {T T₀ : τ} {f : V × Bool} (hB : S.Boundary x T₀ f) (hx : x ∈ S.R T) : T ≠ T₀ := by
  rintro rfl
  obtain ⟨p, hp, q, hq, hpW, hqW, h1, h2⟩ := H.exists_beside hB.mem (Filter.inter_mem hB.near ((S.isOpen T).mem_nhds hx))
  have k1 := (hp.1 hpW).1 hp.2
  have k2 := (hq.1 hqW).1 hq.2
  have k3 := h1.2.1
  have k4 := h2.2.1
  rcases S.sign T with h | h <;> rw [h] at k1 k2 <;> push_cast at k1 k2 <;> linarith

lemma exists_lev (T : τ) : ∃ L : ℝ × ℝ → ℤ, (∀ p ∈ S.R T, p ∈ S.W → L p = S.lvl T p) ∧
    ∀ p ∈ S.R T, ∀ q ∈ S.R T, Free S.t S.h (Above S T) p q → L p = L q := by
  obtain ⟨L, h1, -, h3⟩ := exists_extension (t := S.t) (h := S.h) (Ab := Above S T) (Q := S.lvl T) S.hW S.hZ S.hZW (S.convex T) (S.isOpen T)
    fun x hx hxZ hs => by
      have key : (∃ m, S.Ev x fun y => y ∈ S.R T → S.lvl T y = m) → ∃ m, Near (S.lvl T) S.W x m := by
        rintro ⟨m, hm⟩
        refine ⟨m, ?_⟩
        filter_upwards [hm, (S.isOpen T).mem_nhds hx] with y h1 h2 h3 using h1 h3 h2
      obtain ⟨ho, h⟩ := H.pic x hxZ
      rcases h with h | h | ⟨T₀, f, h⟩
      · exact key (lvl_const ho (Or.inl h) T)
      · exact key (lvl_const ho (Or.inr h) T)
      · refine key (lvl_boundary' ho h (Or.inr ?_))
        by_contra hf
        exact hs f (by simpa [Above] using hf) (openSegment_subset_segment ℝ _ _ h.mem)
  exact ⟨L, fun p hp hpW => h1 p hp hpW fun f _ => off_W hpW f, h3⟩

/-- **The level of the triangle `T`** at all points off the strands above it. -/
noncomputable def lev (T : τ) : ℝ × ℝ → ℤ := (H.exists_lev T).choose

lemma lev_eq {T : τ} {p : ℝ × ℝ} (hp : p ∈ S.R T) (hpW : p ∈ S.W) : H.lev T p = S.lvl T p := (H.exists_lev T).choose_spec.1 p hp hpW

lemma lev_free {T : τ} {p q : ℝ × ℝ} (hp : p ∈ S.R T) (hq : q ∈ S.R T) (h : Free S.t S.h (Above S T) p q) : H.lev T p = H.lev T q :=
  (H.exists_lev T).choose_spec.2 p hp q hq h

lemma exists_lvlAt (T : τ) : ∃ n : V × Bool → ℤ, ∀ f p, Beside S.t S.h (Above S T) (S.R T) 1 f p → H.lev T p = n f := by
  have key : ∀ f, ∃ n, ∀ p, Beside S.t S.h (Above S T) (S.R T) 1 f p → H.lev T p = n := fun f => by
    by_cases h : ∃ p, Beside S.t S.h (Above S T) (S.R T) 1 f p
    · obtain ⟨p, hp⟩ := h
      exact ⟨H.lev T p, fun q hq => eq_of_beside (H.lev T) (S.convex T) (fun p hp q hq h => H.lev_free hp hq h)
        (fun g _ hg => H.disj f g hg.symm) hq hp⟩
    · exact ⟨0, fun p hp => absurd ⟨p, hp⟩ h⟩
  choose n hn using key
  exact ⟨n, hn⟩

/-- **The level of the triangle `T` on the left of the strand `f`**. -/
noncomputable def lvlAt (T : τ) : V × Bool → ℤ := (H.exists_lvlAt T).choose

lemma lvlAt_eq {T : τ} {f : V × Bool} {p : ℝ × ℝ} (h : Beside S.t S.h (Above S T) (S.R T) 1 f p) : H.lev T p = H.lvlAt T f :=
  (H.exists_lvlAt T).choose_spec f p h

/-- The level on the right is smaller by one. -/
lemma lev_right {T : τ} {f : V × Bool} (hf : S.abv f T = true) {q : ℝ × ℝ}
    (hq : Beside S.t S.h (Above S T) (S.R T) (-1) f q) : H.lev T q + 1 = H.lvlAt T f := by
  obtain ⟨-, -, z, hz, hzR, -⟩ := id hq
  obtain ⟨x, hxR, hx, hxZ⟩ := H.exists_inner_near hz ((S.isOpen T).mem_nhds hzR)
  obtain ⟨T₀, hB⟩ := H.boundary hxZ hx
  obtain ⟨m, hm⟩ := lvl_boundary (H.pic x hxZ).1 hB (H.ne_of_mem hB hxR) hf
  obtain ⟨p, hp, q', hq', hpW, hqW, h1, h2⟩ := H.exists_beside' hx (Filter.inter_mem hm ((S.isOpen T).mem_nhds hxR))
  have h1 := h1.mono (Ab' := Above S T) inter_subset_right (subset_univ _)
  have h2 := h2.mono (Ab' := Above S T) inter_subset_right (subset_univ _)
  have e : H.lev T q = H.lev T q' := eq_of_beside (H.lev T) (S.convex T) (fun p hp q hq h => H.lev_free hp hq h)
    (fun g _ hg => H.disj f g hg.symm) hq h2
  have k1 := hp.1 hpW hp.2
  have k2 := hq'.1 hqW hq'.2
  rw [if_pos (by simpa using h1.2.1)] at k1
  rw [if_neg (not_lt.2 (by have := h2.2.1; linarith))] at k2
  rw [e, ← H.lvlAt_eq h1, H.lev_eq hq'.2 hqW, H.lev_eq hp.2 hpW, k1, k2, add_zero]

variable [AddCommGroup F] {y : V → ℤ → F}

/-- The colour of the strand `f` at the level of the triangle `T`. -/
noncomputable def val (T : τ) (y : V → ℤ → F) (f : V × Bool) : F := if S.abv f T = true then half σ y f (-H.lvlAt T f) else 0

/-- The colour does not change at a vertex. -/
lemma val_r (v : V) {T : τ} (hv : H.r (σ v) ∈ S.R T) : H.val T y (v, true) = H.val T y (σ v, false) := by
  unfold val
  rw [H.abv_r v T hv]
  by_cases h : S.abv (σ v, false) T = true
  · obtain ⟨p, -, h1, h2, -⟩ := H.corner_r v ((S.isOpen T).mem_nhds hv)
    rw [if_pos h, if_pos h, ← H.lvlAt_eq (h1.mono subset_rfl (subset_univ _)), ← H.lvlAt_eq (h2.mono subset_rfl (subset_univ _))]; rfl
  · rw [if_neg h, if_neg h]

/-- The colour does not change at a middle point which is not under a strand above `T`. -/
lemma val_m (v : V) {T : τ} (hv : H.m v ∈ S.R T) (ho : ∀ k ∈ Above S T, H.m v ∈ segment ℝ (S.t k) (S.h k) → k.1 = v)
    (hy : S.abv (v, false) T = true → y (σ v) = y v) : H.val T y (v, true) = H.val T y (v, false) := by
  unfold val
  rw [H.abv_m v T hv]
  by_cases h : S.abv (v, true) T = true
  · obtain ⟨p, -, h1, h2, -⟩ := H.corner_m v ho ((S.isOpen T).mem_nhds hv)
    rw [if_pos h, if_pos h, ← H.lvlAt_eq h1, ← H.lvlAt_eq h2]
    simp only [half, if_true, Bool.false_eq_true, if_false]
    rw [hy ((H.abv_m v T hv).trans h)]
  · rw [if_neg h, if_neg h]

/-- **The colouring relation at a crossing**, with both strands above the triangle. -/
lemma val_cross (hy : IsCol σ a c ε y) (x : X) {T : τ} (hx : H.m (ovr a c ε x) ∈ S.R T) (h : S.abv (und a c ε x, false) T = true) :
    (H.val T y (ovr a c ε x, true) - H.val T y (ovr a c ε x, false)) +
      (H.val T y (und a c ε x, true) - H.val T y (und a c ε x, false)) = 0 := by
  obtain ⟨δ, p₁, p₂, p₃, p₄, hδ, hδ0, a1, b1, a2, b2, a3, b3, a4, b4⟩ := H.corners x ((S.isOpen T).mem_nhds hx)
  have o0 := H.abv_x x T hx h
  have o1 := (H.abv_m _ T hx).symm.trans o0
  have w1 := (H.abv_m _ T (by rw [H.m_und]; exact hx)).symm.trans h
  have hor := H.eq_or x
  have htop := hy.top x
  have pos : ∀ {δ : ℝ} {f : V × Bool} {p : ℝ × ℝ}, 0 < δ → Beside S.t S.h univ (S.R T) δ f p → Beside S.t S.h (Above S T) (S.R T) 1 f p :=
    fun hδ h => Beside.mono (Ab := univ) (U := S.R T) ⟨h.1, by rw [one_mul]; exact (mul_pos_iff_of_pos_left hδ).1 h.2.1, h.2.2⟩
      subset_rfl (subset_univ _)
  have neg : ∀ {δ : ℝ} {f : V × Bool} {p : ℝ × ℝ}, δ < 0 → Beside S.t S.h univ (S.R T) δ f p → Beside S.t S.h (Above S T) (S.R T) (-1) f p :=
    fun {δ f p} hδ h => Beside.mono (Ab := univ) (U := S.R T) ⟨h.1, by
      have := h.2.1
      rw [show δ * side (S.t f) (S.h f) p = (-δ) * (-1 * side (S.t f) (S.h f) p) by ring] at this
      exact (mul_pos_iff_of_pos_left (by linarith)).1 this, h.2.2⟩ subset_rfl (subset_univ _)
  unfold val
  rw [if_pos o0, if_pos o1, if_pos h, if_pos w1]
  simp only [half, if_true, Bool.false_eq_true, if_false]
  rw [htop]
  by_cases he : ε x = true
  · have hp := hδ.2 he
    have hn : -δ < 0 := by linarith
    -- the levels
    have l0 := H.lvlAt_eq (pos hp a2)
    have l1 := H.lvlAt_eq (pos hp a3)
    have l2 := H.lvlAt_eq (pos hp b2)
    have l3 := H.lvlAt_eq (pos hp b1)
    have r0 := H.lev_right o0 (neg hn a1)
    have r1 := H.lev_right w1 (neg hn b3)
    rcases hor with ⟨h1, h2, -⟩ | ⟨-, -, h⟩
    · have := hy.pos x he (-H.lev T p₂)
      rw [← l1, ← l0, ← l2, ← l3, show -H.lev T p₃ = -H.lev T p₂ + 1 by omega, show -H.lev T p₁ = -H.lev T p₂ + 1 by omega, h1, h2]
      rw [sub_eq_iff_eq_add] at this
      rw [this]; abel
    · rw [he] at h; exact absurd h (by decide)
  · have he : ε x = false := by simpa using he
    have hp : δ < 0 := lt_of_le_of_ne (not_lt.1 fun h => by rw [hδ.1 h] at he; exact absurd he (by decide)) hδ0
    have hn : 0 < -δ := by linarith
    have l0 := H.lvlAt_eq (pos hn a1)
    have l1 := H.lvlAt_eq (pos hn a4)
    have l2 := H.lvlAt_eq (pos hn b4)
    have l3 := H.lvlAt_eq (pos hn b3)
    have r0 := H.lev_right o1 (neg hp a3)
    have r1 := H.lev_right h (neg hp b1)
    rcases hor with ⟨-, -, h⟩ | ⟨h1, h2, -⟩
    · rw [he] at h; exact absurd h (by decide)
    · have := hy.neg x he (-H.lev T p₄)
      rw [← l1, ← l0, ← l2, ← l3, show -H.lev T p₁ = -H.lev T p₄ + 1 by omega, show -H.lev T p₃ = -H.lev T p₄ + 1 by omega, h1, h2]
      rw [sub_eq_iff_eq_add] at this
      rw [this]; abel

/-! ## Paths in a triangle -/

/-- **What a path from `p` to `q` in the triangle `T` collects.** -/
noncomputable def omega [Fintype V] (T : τ) (y : V → ℤ → F) (p q : ℝ × ℝ) : F := -∑ f, cr p q (S.t f) (S.h f) • H.val T y f

lemma exists_partner : ∃ g : V → V, (∀ x, g (a x) = c x ∧ g (c x) = a x) ∧ (∀ v, g (g v) = v) ∧ ∀ v, (∀ x, v ≠ a x ∧ v ≠ c x) → g v = v := by
  have key : ∀ v, ∃ w, (∀ x, v = a x → w = c x) ∧ (∀ x, v = c x → w = a x) ∧ ((∀ x, v ≠ a x ∧ v ≠ c x) → w = v) := fun v => by
    by_cases h : ∃ x, v = a x
    · obtain ⟨x, rfl⟩ := h
      exact ⟨c x, fun x' h => by rw [(H.inj _ _).1 h], fun x' h => absurd h (H.inj _ _).2.2, fun h => absurd rfl (h x).1⟩
    by_cases h' : ∃ x, v = c x
    · obtain ⟨x, rfl⟩ := h'
      exact ⟨a x, fun x' h => absurd h.symm (H.inj _ _).2.2, fun x' h => by rw [(H.inj _ _).2.1 h], fun h => absurd rfl (h x).2⟩
    · exact ⟨v, fun x e => absurd ⟨x, e⟩ h, fun x e => absurd ⟨x, e⟩ h', fun _ => rfl⟩
  choose g h1 h2 h3 using key
  refine ⟨g, fun x => ⟨h1 _ x rfl, h2 _ x rfl⟩, fun v => ?_, fun v hv => h3 v hv⟩
  by_cases h : ∃ x, v = a x
  · obtain ⟨x, rfl⟩ := h; rw [h1 _ x rfl, h2 _ x rfl]
  by_cases h' : ∃ x, v = c x
  · obtain ⟨x, rfl⟩ := h'; rw [h2 _ x rfl, h1 _ x rfl]
  have hv : ∀ x, v ≠ a x ∧ v ≠ c x := fun x => ⟨fun e => h ⟨x, e⟩, fun e => h' ⟨x, e⟩⟩
  rw [h3 v hv, h3 v hv]

lemma mem_of_inTriangle {K : Set (ℝ × ℝ)} (hK : Convex ℝ K) {p q r z : ℝ × ℝ} (hp : p ∈ K) (hq : q ∈ K) (hr : r ∈ K)
    (h : InTriangle p q r z) : z ∈ K := by
  obtain ⟨x, y, w, hx, hy, hw, h0, e⟩ := h
  have hz : z = (x / (x + y + w)) • p + (y / (x + y + w)) • q + (w / (x + y + w)) • r := by
    rw [← inv_smul_smul₀ h0.ne' z, e]
    simp only [smul_add, smul_smul, div_eq_inv_mul]
  rw [hz]
  have := hK.sum_mem (t := Finset.univ) (w := ![x / (x + y + w), y / (x + y + w), w / (x + y + w)]) (z := ![p, q, r])
    (fun i _ => by fin_cases i <;> simp <;> positivity) (by simp [Fin.sum_univ_three, ← add_div, div_self h0.ne'])
    (fun i _ => by fin_cases i <;> simpa)
  simpa [Fin.sum_univ_three] using this

/-- **A closed path collects nothing.** -/
theorem omega_closed [Fintype V] (hy : IsCol σ a c ε y) {T : τ} {p q r : ℝ × ℝ} (hp : p ∈ S.R T) (hq : q ∈ S.R T) (hr : r ∈ S.R T) :
    H.omega T y p q + H.omega T y q r + H.omega T y r p = 0 := by
  set d : ℝ × ℝ → ℤ := fun z => dn p q z + dn q r z + dn r p z with hd
  have hd0 : ∀ z, z ∉ S.R T → d z = 0 := fun z hz => dn_triangle fun h => hz (H.mem_of_inTriangle (S.convex T) hp hq hr h)
  have e1 : H.omega T y p q + H.omega T y q r + H.omega T y r p = -∑ f, (d (S.t f) - d (S.h f)) • H.val T y f := by
    simp only [omega, ← neg_add, ← Finset.sum_add_distrib, ← add_smul]
    congr 1
    refine Finset.sum_congr rfl fun f _ => ?_
    congr 1
    simp only [cr, hd]; ring
  rw [e1, neg_eq_zero, Fintype.sum_prod_type]
  simp only [Fintype.sum_bool, H.t0, H.h0, H.t1, H.h1]
  have e2 : ∑ v, d (H.r (σ v)) • H.val T y (v, true) = ∑ v, d (H.r v) • H.val T y (v, false) := by
    rw [← Equiv.sum_comp σ fun v => d (H.r v) • H.val T y (v, false)]
    refine Finset.sum_congr rfl fun v _ => ?_
    by_cases hv : H.r (σ v) ∈ S.R T
    · rw [H.val_r v hv]
    · rw [hd0 _ hv, zero_smul, zero_smul]
  have e3 : ∑ v, d (H.m v) • (H.val T y (v, true) - H.val T y (v, false)) = 0 := by
    obtain ⟨g, g1, g2, g3⟩ := H.exists_partner
    -- the sum over a crossing
    have key : ∀ v, d (H.m v) • (H.val T y (v, true) - H.val T y (v, false)) +
        d (H.m (g v)) • (H.val T y (g v, true) - H.val T y (g v, false)) = 0 := by
      have both : ∀ x, d (H.m (ovr a c ε x)) • (H.val T y (ovr a c ε x, true) - H.val T y (ovr a c ε x, false)) +
          d (H.m (und a c ε x)) • (H.val T y (und a c ε x, true) - H.val T y (und a c ε x, false)) = 0 := fun x => by
        rw [H.m_und]
        by_cases hx : H.m (ovr a c ε x) ∈ S.R T
        · by_cases hu : S.abv (und a c ε x, false) T = true
          · rw [← smul_add, H.val_cross hy x hx hu, smul_zero]
          · have hx' : H.m (und a c ε x) ∈ S.R T := by rwa [H.m_und]
            have w0 : H.val T y (und a c ε x, false) = 0 := if_neg hu
            have w1 : H.val T y (und a c ε x, true) = 0 := if_neg (by rwa [← H.abv_m _ T hx'])
            rw [w0, w1, H.val_m _ hx (fun k hk hmk => ?_) fun _ => hy.top x]
            · simp
            · refine (H.at_cross x k hmk).resolve_right fun e => ?_
              obtain ⟨v, i⟩ := k
              obtain rfl : v = und a c ε x := e
              cases i
              · exact hu hk
              · exact hu ((H.abv_m _ T hx').trans hk)
        · rw [hd0 _ hx]; simp
      intro v
      by_cases h : ∃ x, v = a x ∨ v = c x
      · obtain ⟨x, h⟩ := h
        rcases H.eq_or x with ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩ <;> have hb := both x <;> rw [h1, h2] at hb <;> rcases h with rfl | rfl
        · rwa [(g1 x).1]
        · rwa [(g1 x).2, add_comm]
        · rwa [(g1 x).1, add_comm]
        · rwa [(g1 x).2]
      · have hv : ∀ x, v ≠ a x ∧ v ≠ c x := fun x => ⟨fun e => h ⟨x, Or.inl e⟩, fun e => h ⟨x, Or.inr e⟩⟩
        rw [g3 v hv]
        by_cases hx : H.m v ∈ S.R T
        · rw [H.val_m v hx (fun k _ hk => ?_) fun _ => hy.off v hv]
          · simp
          · rcases H.at_m v k hk with h | ⟨x, ⟨h, -⟩ | ⟨h, -⟩⟩
            exacts [h, ((hv x).1 h).elim, ((hv x).2 h).elim]
        · rw [hd0 _ hx]; simp
    refine Finset.sum_involution (fun v _ => g v) (fun v _ => key v) (fun v _ hv hg => hv ?_) (fun v _ => Finset.mem_univ _) fun v _ => g2 v
    by_cases h : ∃ x, v = a x ∨ v = c x
    · obtain ⟨x, h⟩ := h
      rcases h with rfl | rfl
      · exact absurd ((g1 x).1.symm.trans hg).symm (H.inj _ _).2.2
      · exact absurd ((g1 x).2.symm.trans hg) (H.inj _ _).2.2
    · have hv' : ∀ x, v ≠ a x ∧ v ≠ c x := fun x => ⟨fun e => h ⟨x, Or.inl e⟩, fun e => h ⟨x, Or.inr e⟩⟩
      by_cases hx : H.m v ∈ S.R T
      · rw [H.val_m v hx (fun k _ hk => ?_) fun _ => hy.off v hv', sub_self, smul_zero]
        rcases H.at_m v k hk with h | ⟨x, ⟨h, -⟩ | ⟨h, -⟩⟩
        exacts [h, ((hv' x).1 h).elim, ((hv' x).2 h).elim]
      · rw [hd0 _ hx, zero_smul]
  calc ∑ v, ((d (H.m v) - d (H.r (σ v))) • H.val T y (v, true) + (d (H.r v) - d (H.m v)) • H.val T y (v, false))
      = ∑ v, d (H.m v) • (H.val T y (v, true) - H.val T y (v, false)) + (∑ v, d (H.r v) • H.val T y (v, false) -
          ∑ v, d (H.r (σ v)) • H.val T y (v, true)) := by
        rw [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun v _ => ?_
        simp only [sub_smul, smul_sub]; abel
    _ = 0 := by rw [e2, e3, sub_self, add_zero]

lemma omega_swap [Fintype V] (T : τ) (p q : ℝ × ℝ) : H.omega T y q p = -H.omega T y p q := by
  unfold omega
  rw [neg_neg, ← Finset.sum_neg_distrib]
  exact Finset.sum_congr rfl fun f _ => by rw [cr_swap₁, neg_smul, neg_neg]

lemma omega_add [Fintype V] (hy : IsCol σ a c ε y) {T : τ} {p q r : ℝ × ℝ} (hp : p ∈ S.R T) (hq : q ∈ S.R T) (hr : r ∈ S.R T) :
    H.omega T y p r = H.omega T y p q + H.omega T y q r := by
  have := H.omega_closed hy hp hq hr
  rw [H.omega_swap T p r, ← sub_eq_add_neg, sub_eq_zero] at this
  exact this.symm

/-- A path that meets no strand above `T` collects nothing. -/
lemma omega_free [Fintype V] {T : τ} {p q : ℝ × ℝ} (h : Free S.t S.h (Above S T) p q) : H.omega T y p q = 0 := by
  unfold omega
  rw [neg_eq_zero]
  refine Finset.sum_eq_zero fun f _ => ?_
  by_cases hf : S.abv f T = true
  · rw [cr_of_not_meet, zero_smul]
    intro hm
    obtain ⟨z, h1, h2⟩ := Shadow.meet_imp hm
    exact Set.disjoint_left.1 (h f hf) h1 h2
  · rw [val, if_neg hf, smul_zero]

omit H [Finite V] [Fintype τ] [DecidableEq τ] [AddCommGroup F] in
/-- A point on a line, in terms of its two points. -/
lemma on_line {a b w : ℝ × ℝ} (hab : a ≠ b) (hw : side a b w = 0) : ∃ μ : ℝ, w = a + μ • (b - a) := by
  have hα : 0 < (b.1 - a.1) ^ 2 + (b.2 - a.2) ^ 2 := by
    by_contra hc
    exact hab (Prod.ext (by nlinarith [sq_nonneg (b.1 - a.1), sq_nonneg (b.2 - a.2)]) (by nlinarith [sq_nonneg (b.1 - a.1), sq_nonneg (b.2 - a.2)]))
  unfold side at hw
  refine ⟨((w.1 - a.1) * (b.1 - a.1) + (w.2 - a.2) * (b.2 - a.2)) / ((b.1 - a.1) ^ 2 + (b.2 - a.2) ^ 2), Prod.ext ?_ ?_⟩ <;>
    simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, Prod.fst_sub, Prod.snd_sub, smul_eq_mul] <;>
    rw [← sub_eq_iff_eq_add', div_mul_eq_mul_div, eq_div_iff hα.ne']
  · linear_combination (-(b.2 - a.2)) * hw
  · linear_combination (b.1 - a.1) * hw

/-- A ball around an inner point of the strand `f` which meets no other strand and contains no end of `f`. -/
lemma exists_ball {f : V × Bool} {z : ℝ × ℝ} (hz : z ∈ openSegment ℝ (S.t f) (S.h f)) {O : Set (ℝ × ℝ)} (hO : O ∈ nhds z) :
    ∃ r > 0, Metric.ball z r ⊆ O ∧ S.t f ∉ Metric.ball z r ∧ S.h f ∉ Metric.ball z r ∧
      ∀ g, g ≠ f → ∀ w ∈ Metric.ball z r, w ∉ segment ℝ (S.t g) (S.h g) := by
  obtain ⟨δ, hδ, hm⟩ := exists_margin (t := S.t) (h := S.h) {g | g ≠ f} (isCompact_singleton (x := z))
    fun g hg => Set.disjoint_singleton_left.2 (Set.disjoint_left.1 (H.disj f g (Ne.symm hg)) hz)
  have ht : S.t f ≠ z := fun e => by rw [← e] at hz; exact H.nondeg f (left_mem_openSegment_iff.1 hz)
  have hh : S.h f ≠ z := fun e => by rw [← e] at hz; exact H.nondeg f (right_mem_openSegment_iff.1 hz)
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.1 (Filter.inter_mem (Filter.inter_mem hO (Metric.ball_mem_nhds z hδ))
    (Filter.inter_mem (isOpen_compl_singleton.mem_nhds ht.symm) (isOpen_compl_singleton.mem_nhds hh.symm)))
  exact ⟨r, hr, fun w hw => (hb hw).1.1, fun h => (hb h).2.1 rfl, fun h => (hb h).2.2 rfl, fun g hg w hw => hm z rfl w (hb hw).1.2 g hg⟩

/-- **A short path across the strand `f`, from left to right, collects its colour.** -/
lemma omega_ball [Fintype V] {f : V × Bool} {z : ℝ × ℝ} (hz : z ∈ openSegment ℝ (S.t f) (S.h f)) {r : ℝ} (ht : S.t f ∉ Metric.ball z r)
    (hh : S.h f ∉ Metric.ball z r) (hg : ∀ g, g ≠ f → ∀ w ∈ Metric.ball z r, w ∉ segment ℝ (S.t g) (S.h g)) (T : τ) {p q : ℝ × ℝ}
    (hp : p ∈ Metric.ball z r) (hq : q ∈ Metric.ball z r) (hps : 0 < side (S.t f) (S.h f) p) (hqs : side (S.t f) (S.h f) q < 0) :
    H.omega T y p q = H.val T y f := by
  have hzb : z ∈ Metric.ball z r := Metric.mem_ball_self ((dist_nonneg).trans_lt (Metric.mem_ball.1 hp))
  have hcv := convex_ball z r
  have hcr : cr p q (S.t f) (S.h f) = -1 := by
    set A := side (S.t f) (S.h f) p with hA
    set B := side (S.t f) (S.h f) q with hB
    have hAB : 0 < A - B := by linarith
    set w := (-B / (A - B)) • p + (A / (A - B)) • q with hw
    have hsum : -B / (A - B) + A / (A - B) = 1 := by rw [← add_div, div_eq_one_iff_eq hAB.ne']; ring
    have hwb : w ∈ Metric.ball z r := hcv hp hq (div_nonneg (by linarith) hAB.le) (div_nonneg hps.le hAB.le) hsum
    have hw0 : side (S.t f) (S.h f) w = 0 := by
      rw [hw, side_add_smul _ _ _ _ hsum, ← hA, ← hB]; ring
    obtain ⟨μ, hμ⟩ := on_line (H.nondeg f) hw0
    obtain ⟨l, k, hl, hk, hlk, hz'⟩ := hz
    have hzl : z = S.t f + k • (S.h f - S.t f) := by rw [← hz', show l = 1 - k by linarith]; module
    have hk1 : k < 1 := by linarith
    have hμ0 : 0 < μ := by
      by_contra hc
      have hc := not_lt.1 hc
      refine ht (hcv hwb hzb (div_nonneg hk.le (by linarith : 0 ≤ k - μ)) (div_nonneg (by linarith : 0 ≤ -μ) (by linarith : 0 ≤ k - μ))
        (by rw [← add_div, div_eq_one_iff_eq (by linarith)]; ring) |> fun h => ?_)
      rw [hμ, hzl] at h
      have e : (k / (k - μ)) • (S.t f + μ • (S.h f - S.t f)) + (-μ / (k - μ)) • (S.t f + k • (S.h f - S.t f)) = S.t f := by
        have h1 : k / (k - μ) + -μ / (k - μ) = 1 := by rw [← add_div, div_eq_one_iff_eq (by linarith)]; ring
        have h2 : k / (k - μ) * μ + -μ / (k - μ) * k = 0 := by ring
        calc _ = (k / (k - μ) + -μ / (k - μ)) • S.t f + (k / (k - μ) * μ + -μ / (k - μ) * k) • (S.h f - S.t f) := by module
          _ = S.t f := by rw [h1, h2]; simp
      rw [← hzl] at h
      rw [← hzl] at e
      rwa [e] at h
    have hμ1 : μ < 1 := by
      by_contra hc
      have hc := not_lt.1 hc
      have hd : 0 < μ - k := by linarith
      have h1 : (1 - k) / (μ - k) + (μ - 1) / (μ - k) = 1 := by rw [← add_div, div_eq_one_iff_eq hd.ne']; ring
      have h := hcv hwb hzb (div_nonneg (by linarith : 0 ≤ 1 - k) hd.le) (div_nonneg (by linarith : 0 ≤ μ - 1) hd.le) h1
      have h2 : (1 - k) / (μ - k) * μ + (μ - 1) / (μ - k) * k = 1 := by
        rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_one_iff_eq hd.ne']; ring
      have e : ((1 - k) / (μ - k)) • w + ((μ - 1) / (μ - k)) • z = S.h f := by
        rw [hμ, hzl]
        calc _ = ((1 - k) / (μ - k) + (μ - 1) / (μ - k)) • S.t f +
              ((1 - k) / (μ - k) * μ + (μ - 1) / (μ - k) * k) • (S.h f - S.t f) := by module
          _ = S.h f := by rw [h1, h2]; module
      rw [e] at h; exact hh h
    -- the ends of the strand lie on both sides of the path
    have k0 : side p q w = 0 := by
      rw [hw, side_add_smul _ _ _ _ hsum, side_self_left, side_self_right]; ring
    have k1 : side p q (S.h f) - side p q (S.t f) = A - B := by
      rw [hA, hB]; unfold side; ring
    have k2 : side p q w = side p q (S.t f) + μ * (side p q (S.h f) - side p q (S.t f)) := by
      rw [hμ, side_smul_add]; congr 2; simp
    rw [k0, k1] at k2
    refine cr_of_cross hqs hps ?_ ?_ <;> nlinarith
  unfold omega
  rw [Finset.sum_eq_single f, hcr, neg_smul, one_smul, neg_neg]
  · intro g _ hgf
    rw [cr_of_not_meet, zero_smul]
    intro hm
    obtain ⟨w, h1, h2⟩ := Shadow.meet_imp hm
    exact hg g hgf w (hcv.segment_subset hp hq h1) h2
  · exact fun h => absurd (Finset.mem_univ _) h

/-- A short path on one side of the strand `f` meets no strand. -/
lemma free_ball {f : V × Bool} {z : ℝ × ℝ} {r : ℝ} (hg : ∀ g, g ≠ f → ∀ w ∈ Metric.ball z r, w ∉ segment ℝ (S.t g) (S.h g)) {s : ℝ}
    {p q : ℝ × ℝ} (hp : p ∈ Metric.ball z r) (hq : q ∈ Metric.ball z r) (hps : 0 < s * side (S.t f) (S.h f) p)
    (hqs : 0 < s * side (S.t f) (S.h f) q) (Ab : Set (V × Bool)) : Free S.t S.h Ab p q := by
  refine fun g _ => Set.disjoint_left.2 fun w hw hw' => ?_
  by_cases hgf : g = f
  · subst hgf
    have := side_pos_of_segment hps hqs hw
    rw [side_of_mem hw', mul_zero] at this; exact lt_irrefl _ this
  · exact hg g hgf w ((convex_ball z r).segment_subset hp hq hw) hw'

/-- Near a point under no strand above `T`, the paths meet no strand above `T`. -/
lemma exists_free {T : τ} {x : ℝ × ℝ} (hx : ∀ f ∈ Above S T, x ∉ segment ℝ (S.t f) (S.h f)) {O : Set (ℝ × ℝ)} (hO : O ∈ nhds x) :
    ∃ r > 0, Metric.ball x r ⊆ O ∧ ∀ p ∈ Metric.ball x r, ∀ q ∈ Metric.ball x r, Free S.t S.h (Above S T) p q := by
  obtain ⟨δ, hδ, hm⟩ := exists_margin (t := S.t) (h := S.h) (Above S T) (isCompact_singleton (x := x))
    fun g hg => Set.disjoint_singleton_left.2 (hx g hg)
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.1 (Filter.inter_mem hO (Metric.ball_mem_nhds x hδ))
  refine ⟨r, hr, fun w hw => (hb hw).1, fun p hp q hq g hg => Set.disjoint_left.2 fun w hw hw' => ?_⟩
  exact hm x rfl w (hb ((convex_ball x r).segment_subset hp hq hw)).2 g hg hw'

end Strands

end QOU.MathlibExt.PL
