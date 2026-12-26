/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Closed

set_option autoImplicit false

/-!
# Subdividing the first link of a skein triple

Let `K` be a refinement of the first link `P` of a skein triple, which has both crossing points as
vertices. Insert its other vertices one after another in all three links: a vertex on an edge of the rest
splits this edge, and a vertex on a strand of the crossing makes the crossing shorter
(`SkeinAt.insert_one`). At the end the rest `S` consists of edges of `K`, and `K` has besides `S` only the
four edges at the crossing points (`SkeinAt.carry`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {a b c d m x₁ x₂ : Fin 3 → ℝ} {μ κ ν τ : ℝ}
  {P N O K : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- The position of a crossing does not change when it gets shorter. -/
lemma Stand.shorter (h : Stand a b c d m μ) {a' b' c' d' : Fin 3 → ℝ} {μ' r r' : ℝ}
    (hx : pt a' b' μ' = pt a b μ) (h1 : 0 < turn a' b') (h2 : 0 < turn c' d') (hr : 0 < r)
    (hr' : 0 < r') (e : b' - a' = r • (b - a)) (e' : d' - c' = r' • (d - c)) :
    Stand a' b' c' d' m μ' := by
  refine ⟨by rw [hx]; exact h.hor0, by rw [hx]; exact h.hor1, by rw [hx]; exact h.up, h1, h2, ?_⟩
  have : turn (d' - c') (b' - a') = r * r' * turn (d - c) (b - a) := by
    rw [e, e']; simp only [turn, Pi.smul_apply, smul_eq_mul]; ring
  rw [this]; exact mul_pos (mul_pos hr hr') h.cr

variable (x₁ x₂ m) in
/-- What is kept when vertices are inserted: a skein triple in position, whose first link is a closed
braid, with crossing points `x₁`, `x₂` and turning point `m`. -/
structure Held (S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (a b c d : Fin 3 → ℝ) (μ κ ν : ℝ)
    (P N O : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop where
  tri : SkeinAt S a b c d m μ κ ν P N O
  stand : Stand a b c d m μ
  braided : P.IsBraided
  h₁ : pt a b μ = x₁
  h₂ : pt c d κ = x₂

/-- **One vertex is inserted.** -/
theorem Held.insert_one (h : Held m x₁ x₂ S a b c d μ κ ν P N O) (hK : SubdividedBy P K)
    {y : Fin 3 → ℝ} (hy : y ∈ vset K) (hy' : y ∉ vset P) (y₁ : y ≠ x₁) (y₂ : y ≠ x₂) :
    ∃ S' a' b' c' d' μ' κ' P' N' O', Held m x₁ x₂ S' a' b' c' d' μ' κ' ν P' N' O' ∧
      SubdividedBy P' K ∧ vset P' = Set.insert y (vset P) ∧
      DeltaEquiv P P' ∧ DeltaEquiv N N' ∧ DeltaEquiv O O' := by
  obtain ⟨u, v, τ, he, t0, t1, rfl⟩ := hK.exists_edge hy hy'
  have hb := isBraided_iff.1 h.braided
  have br : ∀ {P' : PolygonalLink ℝ (Fin 3 → ℝ)}, IsDelta P P' u v (pt u v τ) → P'.IsBraided := by
    intro P' hd
    have t2 : 0 < turn u v := hb _ he
    refine braided_of_step h.braided hd ?_ ?_
    · have := turn_pt u v 0 τ
      rw [pt_zero] at this; rw [this]; nlinarith
    · have := turn_pt u v τ 1
      rw [pt_one] at this; rw [this]; nlinarith
  have q1 : 0 < 1 - τ := by linarith
  have he' := he
  rw [h.tri.pass] at he'
  rcases he' with he' | he' | he'
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he'
    have hne : τ ≠ μ := fun e => y₁ (by rw [e]; exact h.h₁)
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · obtain ⟨P', N', O', h', dP, dN, dO⟩ := h.tri.shrink_a t0 hlt
      obtain ⟨s1, s2⟩ := hK.step h.braided he t0 t1 hy dP
      have b' := br dP
      have hx : pt (pt u v τ) v ((μ - τ) / (1 - τ)) = pt u v μ := (pt_right (by linarith)).symm
      have p' := isBraided_iff.1 b'
      exact ⟨_, _, _, _, _, _, _, P', N', O', ⟨h', h.stand.shorter hx
        (p' (_, _) (by rw [h'.pass]; exact mem_insert _ _)) h.stand.cd q1 one_pos
        (by unfold pt; module) (by module), b', hx.trans h.h₁, h.h₂⟩, s1, s2, dP.deltaEquiv, dN, dO⟩
    · obtain ⟨P', N', O', h', dP, dN, dO⟩ := h.tri.shrink_b hlt t1
      obtain ⟨s1, s2⟩ := hK.step h.braided he t0 t1 hy dP
      have b' := br dP
      have hx : pt u (pt u v τ) (μ / τ) = pt u v μ := (pt_left t0).symm
      have p' := isBraided_iff.1 b'
      exact ⟨_, _, _, _, _, _, _, P', N', O', ⟨h', h.stand.shorter hx
        (p' (_, _) (by rw [h'.pass]; exact mem_insert _ _)) h.stand.cd t0 one_pos
        (by unfold pt; module) (by module), b', hx.trans h.h₁, h.h₂⟩, s1, s2, dP.deltaEquiv, dN, dO⟩
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he'
    have hne : τ ≠ κ := fun e => y₂ (by rw [e]; exact h.h₂)
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · obtain ⟨P', N', O', h', dP, dN, dO⟩ := h.tri.shrink_c t0 hlt
      obtain ⟨s1, s2⟩ := hK.step h.braided he t0 t1 hy dP
      have b' := br dP
      have p' := isBraided_iff.1 b'
      exact ⟨_, _, _, _, _, _, _, P', N', O', ⟨h', h.stand.shorter rfl h.stand.ab
        (p' (_, _) (by rw [h'.pass]; exact mem_insert_of_mem _ (mem_insert _ _))) one_pos q1
        (by module) (by unfold pt; module), b', h.h₁, (pt_right (by linarith)).symm.trans h.h₂⟩, s1, s2,
        dP.deltaEquiv, dN, dO⟩
    · obtain ⟨P', N', O', h', dP, dN, dO⟩ := h.tri.shrink_d hlt t1
      obtain ⟨s1, s2⟩ := hK.step h.braided he t0 t1 hy dP
      have b' := br dP
      have p' := isBraided_iff.1 b'
      exact ⟨_, _, _, _, _, _, _, P', N', O', ⟨h', h.stand.shorter rfl h.stand.ab
        (p' (_, _) (by rw [h'.pass]; exact mem_insert_of_mem _ (mem_insert _ _))) one_pos t0
        (by module) (by unfold pt; module), b', h.h₁, (pt_left t0).symm.trans h.h₂⟩, s1, s2,
        dP.deltaEquiv, dN, dO⟩
  · obtain ⟨P', N', O', h', dP, dN, dO⟩ := h.tri.split he' t0 t1
    obtain ⟨s1, s2⟩ := hK.step h.braided he t0 t1 hy dP
    exact ⟨_, _, _, _, _, _, _, P', N', O', ⟨h', h.stand, br dP, h.h₁, h.h₂⟩, s1, s2, dP.deltaEquiv, dN,
      dO⟩

/-- **All vertices but the crossing points are inserted.** -/
theorem Held.insert_all (h : Held m x₁ x₂ S a b c d μ κ ν P N O) (hK : SubdividedBy P K) :
    ∃ S' a' b' c' d' μ' κ' P' N' O', Held m x₁ x₂ S' a' b' c' d' μ' κ' ν P' N' O' ∧
      SubdividedBy P' K ∧ vset K ⊆ insert x₁ (insert x₂ (vset P')) ∧
      DeltaEquiv P P' ∧ DeltaEquiv N N' ∧ DeltaEquiv O O' := by
  induction hn : (vset K \ vset P).ncard using Nat.strong_induction_on
    generalizing S a b c d μ κ P N O with
  | _ n ih =>
    by_cases hy : ∃ y ∈ vset K, y ∉ vset P ∧ y ≠ x₁ ∧ y ≠ x₂
    · obtain ⟨y, hy, hy', y₁, y₂⟩ := hy
      obtain ⟨S₁, a₁, b₁, c₁, d₁, μ₁, κ₁, P₁, N₁, O₁, h₁, s₁, v₁, eP, eN, eO⟩ :=
        h.insert_one hK hy hy' y₁ y₂
      have hlt : (vset K \ vset P₁).ncard < n := by
        rw [← hn]
        refine ncard_lt_ncard ⟨fun z hz => ⟨hz.1, fun h => hz.2 (by rw [v₁]; exact Or.inr h)⟩, fun hs => ?_⟩
          ((vset_finite K).diff)
        exact (hs ⟨hy, hy'⟩).2 (by rw [v₁]; exact Or.inl rfl)
      obtain ⟨S', a', b', c', d', μ', κ', P', N', O', h', s', v', eP', eN', eO'⟩ := ih _ hlt h₁ s₁ rfl
      exact ⟨S', a', b', c', d', μ', κ', P', N', O', h', s', v', .trans _ _ _ eP eP', .trans _ _ _ eN eN',
        .trans _ _ _ eO eO'⟩
    · push_neg at hy
      refine ⟨S, a, b, c, d, μ, κ, P, N, O, h, hK, fun y hy1 => ?_, .refl _, .refl _, .refl _⟩
      by_cases h1 : y ∈ vset P
      · exact Or.inr (Or.inr h1)
      · by_cases h2 : y = x₁
        · exact Or.inl h2
        · exact Or.inr (Or.inl (hy y hy1 h1 h2))

/-- **A refinement of the first link carries the skein triple along.** -/
theorem Held.carry (h : Held m x₁ x₂ S a b c d μ κ ν P N O) (hK : SubdividedBy P K)
    (k₁ : x₁ ∈ vset K) (k₂ : x₂ ∈ vset K) :
    ∃ S' a' b' c' d' μ' κ' P' N' O', Held m x₁ x₂ S' a' b' c' d' μ' κ' ν P' N' O' ∧
      K.dedges = insert (a', x₁) (insert (x₁, b') (insert (c', x₂) (insert (x₂, d') S'))) ∧
      DeltaEquiv P P' ∧ DeltaEquiv N N' ∧ DeltaEquiv O O' := by
  obtain ⟨S', a', b', c', d', μ', κ', P', N', O', h', s', v', eP, eN, eO⟩ := h.insert_all hK
  refine ⟨S', a', b', c', d', μ', κ', P', N', O', h', ?_, eP, eN, eO⟩
  obtain ⟨hpos, μ0, μ1, κ0, κ1, ν0, ν1, heq⟩ := h'.tri.cross
  have m₁ : (a', b') ∈ P'.dedges := by rw [h'.tri.pass]; exact mem_insert _ _
  obtain ⟨P₁, d₁, g₁⟩ := exists_isDelta_pt h'.braided m₁ μ0 μ1
  obtain ⟨-, b₁, -⟩ := id g₁
  obtain ⟨s₁, w₁⟩ := s'.step h'.braided m₁ μ0 μ1 (by rw [h'.h₁]; exact k₁) d₁
  have hne : (c', d') ≠ (a', b') := fun e => by
    obtain ⟨e1, e2⟩ := Prod.mk.inj e
    rw [e1, e2] at hpos; simp only [det₃, Pi.sub_apply] at hpos; ring_nf at hpos; exact lt_irrefl _ hpos
  have m₂ : (c', d') ∈ P₁.dedges := by
    rw [d₁.eq, h'.tri.pass]; exact Or.inl ⟨mem_insert_of_mem _ (mem_insert _ _), hne⟩
  obtain ⟨P₂, d₂, g₂⟩ := exists_isDelta_pt b₁ m₂ κ0 κ1
  obtain ⟨-, b₂, -⟩ := id g₂
  obtain ⟨s₂, w₂⟩ := s₁.step b₁ m₂ κ0 κ1 (by rw [h'.h₂]; exact k₂) d₂
  have e := s₂.eq_of_vset b₂ (fun y hy => by
    rw [w₂, w₁, h'.h₁, h'.h₂]
    rcases v' hy with h1 | h1 | h1
    · exact Or.inr (Or.inl h1)
    · exact Or.inl h1
    · exact Or.inr (Or.inr h1))
  have nS₁ : (a', b') ∉ S' := fun he => h'.tri.not_both he c5a c5b
  have nS₂ : (c', d') ∉ S' := fun he => h'.tri.not_both he c5c c5d
  have hx₁ : (a', x₁) ≠ (c', d') := fun e => by
    obtain ⟨fX, fY, fZ, C, -⟩ := h'.tri.cross.exists_chart
    have := C.Yc; rw [← (Prod.mk.inj e).1, C.Ya] at this; linarith
  have hx₂ : (x₁, b') ≠ (c', d') := fun e => by
    obtain ⟨fX, fY, fZ, C, -⟩ := h'.tri.cross.exists_chart
    have := C.Yd; rw [← (Prod.mk.inj e).2, C.Yb] at this; linarith
  first
    | rw [e]
    | rw [← e]
  rw [d₂.eq, d₁.eq, h'.tri.pass, h'.h₁, h'.h₂]
  ext e
  simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
  constructor
  · tauto
  · rintro (rfl | rfl | rfl | rfl | he)
    · exact Or.inl ⟨Or.inr (Or.inl rfl), hx₁⟩
    · exact Or.inl ⟨Or.inr (Or.inr rfl), hx₂⟩
    · exact Or.inr (Or.inl rfl)
    · exact Or.inr (Or.inr rfl)
    · exact Or.inl ⟨Or.inl ⟨Or.inr (Or.inr he), fun h => nS₁ (h ▸ he)⟩, fun h => nS₂ (h ▸ he)⟩

end QOU.MathlibExt.PL
