/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.StrandEquiv

set_option autoImplicit false

/-!
# The closing arcs of a braid in its side closure

The closure of a generic braid is Δ-equivalent to its side closure
(`GenBraid.deltaEquiv_side₃`). Here the arcs are followed on the way: the closing arc of the braid
at level `r` corresponds to every one of the three edges of the arc of `r` in the side closure
(`GenBraid.hostEquiv_side₃`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl one_le_lvl)

/-- A translation takes each edge to an edge that carries the same arcs. -/
theorem EdgeSystem.hostEquiv_translate {E I : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] [Finite I] {s t : I → E} (h : EdgeSystem ℝ s t) (e : E)
    {L L' : PolygonalLink ℝ E} (hL : L.dedges = edgeSet s t)
    (hL' : L'.dedges = edgeSet (fun i => s i + e) (fun i => t i + e)) (i : I) :
    HostEquiv L (s i) (t i) L' (s i + e) (t i + e) := by
  have := hostEquiv_of_straight (fun x i => s i + x.1 • e) (fun x i => t i + x.1 • e)
    (fun i => ⟨_, _, fun _ => rfl⟩) (fun i => ⟨_, _, fun _ => rfl⟩) (fun x => h.translate _)
    (L := L) (L' := L') (by rw [hL]; simp) (by rw [hL']; simp) i
  simpa using this

namespace GenBraid

variable {n K : ℕ} {B : GenBraid n K}

/-- The points of the side closure with corners on the vertical sides move on straight lines. -/
lemma straight_arcPt {f g : unitInterval → ℝ} {a a' b b' : ℝ} (y : ℝ)
    (hf : ∀ θ, f θ = (1 - θ.1) * a + θ.1 * a') (hg : ∀ θ, g θ = (1 - θ.1) * b + θ.1 * b') :
    Straight fun θ => arcPt y (f θ, g θ) :=
  straight_vec (b := y) (b' := y) hf (fun θ => by ring) hg

lemma straight_rotV (m H a : ℝ) (j : ℕ) : Straight fun t : unitInterval => rotV m H t.1 a j := by
  refine ⟨rotV m H 0 a j, rotV m H 1 a j - rotV m H 0 a j, fun θ => ?_⟩
  rcases j with _ | _ | _ | _ | _ | j <;> ext k <;> fin_cases k <;> simp [rotV] <;> ring

/-- The arcs stay simple and above the strands while their corners are pushed in and their tops
are lowered. -/
lemma arcOK_push {m H l t : ℝ} (hm : 0 < m) (hH0 : 0 < H) (hq : 1 ≤ l)
    (ht : t ∈ Icc (0 : ℝ) 1) :
    ArcOK 0 m ((1 - t) * (2 * l * H) + t * H) ((1 - t) * l) (t * (H / 2)) ((1 - t) * l)
      (t * (H / 2)) ∧ H ≤ (1 - t) * (2 * l * H) + t * H := by
  obtain ⟨ht0, ht1⟩ := ht
  have h2 : 2 * H ≤ 2 * l * H := by nlinarith
  have hT : H ≤ (1 - t) * (2 * l * H) + t * H := by
    nlinarith [mul_le_mul_of_nonneg_left h2 (sub_nonneg.2 ht1)]
  have hαT : t * (H / 2) < (1 - t) * (2 * l * H) + t * H := lt_of_lt_of_le (by nlinarith) hT
  have hpos : 0 < (1 - t) * l ∨ 0 < t * (H / 2) := by
    rcases ht1.lt_or_eq with h | rfl
    · exact Or.inl (mul_pos (by linarith) (by linarith))
    · right; positivity
  have h3 : 0 ≤ (1 - t) * l := mul_nonneg (by linarith) (by linarith)
  have h4 : 0 ≤ t * (H / 2) := by positivity
  exact ⟨⟨hm, h3, h4, hαT, hpos, h3, h4, hαT, hpos⟩, hT⟩

/-- **The closing arcs in the side closure with corners on the vertical sides.** -/
theorem hostEquiv_side₅ (hK : 0 < K) (hB : B.Distinct) {H : ℝ} (hH0 : 0 < H)
    (hH : ∀ p j, (B.pos p j).2 < H) {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : L.dedges = edgeSet
      (B.sideS 5 fun _ => arc₅ 0 (B.x (Fin.last K)) H 0 (H / 2) 0 (H / 2))
      (B.sideT 5 fun _ => arc₅ 0 (B.x (Fin.last K)) H 0 (H / 2) 0 (H / 2))) (r : Fin n) :
    HostEquiv (B.genClosure hB) (B.closeS r) (B.closeT r) L
      (arcPt (-lvl r) (B.x (Fin.last K), H / 2)) (arcPt (-lvl r) (B.x (Fin.last K), H)) := by
  set m := B.x (Fin.last K) with hmdef
  have hm : 0 < m := x_last_pos hK
  -- the turn
  obtain ⟨L₁, h1⟩ := (edgeSystem_rot hK hB hH0 hH 1).exists_link
  have d1 := EdgeSystem.hostEquiv_of_straight
      (fun t : unitInterval =>
        Sum.elim B.stripS fun i : Fin n × Fin 5 => rotV m H t.1 (lvl i.1) i.2)
      (fun t : unitInterval =>
        Sum.elim B.stripT fun i : Fin n × Fin 5 => rotV m H t.1 (lvl i.1) (i.2 + 1))
      (by rintro (i | i); exacts [straight_const _, straight_rotV _ _ _ _])
      (by rintro (i | i); exacts [straight_const _, straight_rotV _ _ _ _])
      (fun t => edgeSystem_rot hK hB hH0 hH t.1) (genClosure_dedges hB H) h1 (.inr (r, 1))
  -- in each plane: push the corners in and the top down to `H`
  set T : unitInterval → Fin n → ℝ := fun t q => (1 - t.1) * (2 * lvl q * H) + t.1 * H
  have ok : ∀ t q, ArcOK 0 m (T t q) ((1 - t.1) * lvl q) (t.1 * (H / 2)) ((1 - t.1) * lvl q)
      (t.1 * (H / 2)) ∧ H ≤ T t q := fun t q => arcOK_push hm hH0 (one_le_lvl q) t.2
  have st : ∀ (q : Fin n) (j : ℕ), Straight fun t : unitInterval => arcPt (-lvl q)
      (arc₅ 0 m (T t q) ((1 - t.1) * lvl q) (t.1 * (H / 2)) ((1 - t.1) * lvl q)
        (t.1 * (H / 2)) j) := by
    intro q j
    rcases j with _ | _ | _ | _ | _ | j
    · exact straight_const (arcPt (-lvl q) (m, 0))
    · exact straight_arcPt (a := m + lvl q) (a' := m) (b := 0) (b' := H / 2) _
        (fun θ => by ring) (fun θ => by ring)
    · exact straight_arcPt (a := m + lvl q) (a' := m) _ (fun θ => by ring) (fun θ => rfl)
    · exact straight_arcPt (a := -lvl q) (a' := 0) _ (fun θ => by ring) (fun θ => rfl)
    · exact straight_arcPt (a := -lvl q) (a' := 0) (b := 0) (b' := H / 2) _
        (fun θ => by ring) (fun θ => by ring)
    · exact straight_const (arcPt (-lvl q) (0, 0))
  have d2 := EdgeSystem.hostEquiv_of_straight
    (fun t : unitInterval => B.sideS 5 fun q => arc₅ 0 m (T t q) ((1 - t.1) * lvl q)
      (t.1 * (H / 2)) ((1 - t.1) * lvl q) (t.1 * (H / 2)))
    (fun t : unitInterval => B.sideT 5 fun q => arc₅ 0 m (T t q) ((1 - t.1) * lvl q)
      (t.1 * (H / 2)) ((1 - t.1) * lvl q) (t.1 * (H / 2)))
    (by rintro (i | i); exacts [straight_const _, st _ _])
    (by rintro (i | i); exacts [straight_const _, st _ _])
    (fun t => edgeSystem_side₅ hK hB hH (fun q => (ok t q).2) fun q => (ok t q).1)
    (L := L₁) (L' := L)
    (by
      rw [h1]
      congr 1 <;> funext i <;> rcases i with i | ⟨q, j⟩
      · rfl
      · simp only [Sum.elim_inr, sideS, arcS, rotV_one]; congr 2 <;> simp [T]
      · rfl
      · simp only [Sum.elim_inr, sideT, arcT, rotV_one]; congr 2 <;> simp [T])
    (by rw [hL]; simp [T]) (.inr (r, 1))
  have d1' : HostEquiv (B.genClosure hB) (B.closeS r) (B.closeT r) L₁
      (arcPt (-lvl r) (m + lvl r, 0)) (arcPt (-lvl r) (m + lvl r, 2 * lvl r * H)) := by
    convert d1 using 1 <;> ext k <;> fin_cases k <;>
      simp [closeS, closeT, rotV, arcPt, hmdef] <;> ring
  refine d1'.trans ?_
  convert d2 using 1 <;> ext k <;> fin_cases k <;>
    simp [sideS, sideT, arcS, arcT, arcPt, arc₅, T, hmdef]

/-- The arc at level `r` corresponds to the top edge of
the arc of `r`. -/
theorem hostEquiv_side₃_top (hK : 0 < K) (hB : B.Distinct) {H : ℝ} (hH0 : 0 < H)
    (hH : ∀ p j, (B.pos p j).2 < H) {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : L.dedges = edgeSet (B.sideS 3 fun _ => arc₃ 0 (B.x (Fin.last K)) H)
      (B.sideT 3 fun _ => arc₃ 0 (B.x (Fin.last K)) H)) (r : Fin n) :
    HostEquiv (B.genClosure hB) (B.closeS r) (B.closeT r) L
      (arcPt (-lvl r) (B.x (Fin.last K), H)) (arcPt (-lvl r) (0, H)) := by
  set m := B.x (Fin.last K) with hmdef
  have hm : 0 < m := x_last_pos hK
  have eS := edgeSystem_side₃ hK hB hH0 hH
  let a : Fin n → ℕ → ℝ × ℝ := fun _ => arc₃ 0 m H
  -- insert the midpoints of the vertical sides
  let mid : (Fin 3 → ℝ) × (Fin 3 → ℝ) → Fin 3 → ℝ := fun e => (1 / 2 : ℝ) • e.1 + (1 / 2 : ℝ) • e.2
  let F : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ)) := (Finset.univ.filter fun i : Fin n × Fin 3 =>
    i.2 ≠ 1).image fun i => (B.sideS 3 a (.inr i), B.sideT 3 a (.inr i))
  have hF : ∀ e, e ∈ F ↔ ∃ i : Fin n × Fin 3, i.2 ≠ 1 ∧
      (B.sideS 3 a (.inr i), B.sideT 3 a (.inr i)) = e := fun e => by
    simp only [F, Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
  obtain ⟨L', -, h2, h3⟩ := L.exists_split mid F (by
    intro e he
    obtain ⟨i, -, rfl⟩ := (hF e).1 he
    exact ⟨by rw [hL]; exact ⟨.inr i, rfl⟩,
      ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, rfl⟩⟩)
  have inj : ∀ i i', (B.sideS 3 a i, B.sideT 3 a i) = (B.sideS 3 a i', B.sideT 3 a i') → i = i' :=
    fun i i' h => eS.start_injective (congrArg Prod.fst h)
  have nF : ∀ i, (∀ q j, i = .inr (q, j) → j = 1) → (B.sideS 3 a i, B.sideT 3 a i) ∉ F := by
    intro i hi h
    obtain ⟨i', h1, h2⟩ := (hF _).1 h
    exact h1 (hi _ _ (inj _ _ h2).symm)
  have m0 : ∀ q, mid (B.sideS 3 a (.inr (q, 0)), B.sideT 3 a (.inr (q, 0))) =
      arcPt (-lvl q) (m, H / 2) := fun q => by
    ext k; fin_cases k <;> simp [mid, a, sideS, sideT, arcS, arcT, arcPt, arc₃] <;> ring
  have m2 : ∀ q, mid (B.sideS 3 a (.inr (q, 2)), B.sideT 3 a (.inr (q, 2))) =
      arcPt (-lvl q) (0, H / 2) := fun q => by
    ext k; fin_cases k <;> simp [mid, a, sideS, sideT, arcS, arcT, arcPt, arc₃] <;> ring
  have hd : L'.dedges = edgeSet
      (B.sideS 5 fun _ => arc₅ 0 m H 0 (H / 2) 0 (H / 2))
      (B.sideT 5 fun _ => arc₅ 0 m H 0 (H / 2) 0 (H / 2)) := by
    ext e
    rw [h2, hL]
    constructor
    · rintro (⟨⟨i | ⟨q, j⟩, rfl⟩, hx⟩ | ⟨e, he, hx⟩)
      · exact ⟨.inl i, rfl⟩
      · obtain rfl : j = 1 := by
          by_contra hj; exact hx ((hF _).2 ⟨(q, j), hj, rfl⟩)
        exact ⟨.inr (q, 2), by simp [sideS, sideT, arcS, arcT, arc₅, arc₃]⟩
      · obtain ⟨⟨q, j⟩, hj, rfl⟩ := (hF e).1 he
        fin_cases j
        · rcases hx with rfl | rfl
          · exact ⟨.inr (q, 0), Prod.ext rfl (by
              refine Eq.trans ?_ (m0 q).symm; simp [sideT, arcT, arc₅])⟩
          · exact ⟨.inr (q, 1), Prod.ext (by
              refine Eq.trans ?_ (m0 q).symm; simp [sideS, arcS, arc₅])
                (by simp [sideT, arcT, arc₅, a, arc₃])⟩
        · exact absurd rfl hj
        · rcases hx with rfl | rfl
          · exact ⟨.inr (q, 3), Prod.ext (by simp [sideS, arcS, arc₅, a, arc₃]) (by
              refine Eq.trans ?_ (m2 q).symm; simp [sideT, arcT, arc₅])⟩
          · exact ⟨.inr (q, 4), Prod.ext (by
              refine Eq.trans ?_ (m2 q).symm; simp [sideS, arcS, arc₅]) rfl⟩
    · rintro ⟨i | ⟨q, j⟩, rfl⟩
      · exact Or.inl ⟨⟨.inl i, rfl⟩, nF (.inl i) (fun _ _ h => by cases h)⟩
      · have f0 := (hF _).2 ⟨(q, 0), by simp, rfl⟩
        have f2 := (hF _).2 ⟨(q, 2), by simp, rfl⟩
        fin_cases j
        · exact Or.inr ⟨_, f0, Or.inl (Prod.ext rfl (by
            refine Eq.trans ?_ (m0 q).symm; simp [sideT, arcT, arc₅]))⟩
        · exact Or.inr ⟨_, f0, Or.inr (Prod.ext (by
            refine Eq.trans ?_ (m0 q).symm; simp [sideS, arcS, arc₅])
              (by simp [sideT, arcT, arc₅, a, arc₃]))⟩
        · have e : (B.sideS 3 a (.inr (q, 1)), B.sideT 3 a (.inr (q, 1))) =
              (B.sideS 5 (fun _ => arc₅ 0 m H 0 (H / 2) 0 (H / 2)) (.inr (q, 2)),
                B.sideT 5 (fun _ => arc₅ 0 m H 0 (H / 2) 0 (H / 2)) (.inr (q, 2))) := by
            simp [sideS, sideT, arcS, arcT, arc₅, a, arc₃]
          have := nF (.inr (q, 1)) (fun _ _ h => by cases h; rfl)
          refine Or.inl ⟨⟨.inr (q, 1), e⟩, fun h => this ?_⟩
          rw [e]; exact h
        · exact Or.inr ⟨_, f2, Or.inl (Prod.ext (by simp [sideS, arcS, arc₅, a, arc₃]) (by
            refine Eq.trans ?_ (m2 q).symm; simp [sideT, arcT, arc₅]))⟩
        · exact Or.inr ⟨_, f2, Or.inr (Prod.ext (by
            refine Eq.trans ?_ (m2 q).symm; simp [sideS, arcS, arc₅]) rfl)⟩
  have k1 := hostEquiv_side₅ hK hB hH0 hH hd r
  have e1 : (arcPt (-lvl r) (m, H / 2), arcPt (-lvl r) (m, H)) ∈ L'.dedges := by
    rw [hd]; exact ⟨.inr (r, 1), by simp [sideS, sideT, arcS, arcT, arc₅]⟩
  have e2 : (arcPt (-lvl r) (m, H), arcPt (-lvl r) (0, H)) ∈ L'.dedges := by
    rw [hd]; exact ⟨.inr (r, 2), by simp [sideS, sideT, arcS, arcT, arc₅]⟩
  exact (k1.trans (.next e1 e2)).trans (h3 _ _ (by rw [hL]; exact ⟨.inr (r, 1), rfl⟩)
    (nF (.inr (r, 1)) (fun _ _ h => by cases h; rfl))).symm

/-- **The closing arcs in the side closure**: the arc at level `r` corresponds to every edge of
the arc of `r`. -/
theorem hostEquiv_side₃ (hK : 0 < K) (hB : B.Distinct) {H : ℝ} (hH0 : 0 < H)
    (hH : ∀ p j, (B.pos p j).2 < H) {L : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : L.dedges = edgeSet (B.sideS 3 fun _ => arc₃ 0 (B.x (Fin.last K)) H)
      (B.sideT 3 fun _ => arc₃ 0 (B.x (Fin.last K)) H)) (r : Fin n) (j : Fin 3) :
    HostEquiv (B.genClosure hB) (B.closeS r) (B.closeT r) L
      (B.sideS 3 (fun _ => arc₃ 0 (B.x (Fin.last K)) H) (.inr (r, j)))
      (B.sideT 3 (fun _ => arc₃ 0 (B.x (Fin.last K)) H) (.inr (r, j))) := by
  have h := hostEquiv_side₃_top hK hB hH0 hH hL r
  have m : ∀ j : Fin 3, (B.sideS 3 (fun _ => arc₃ 0 (B.x (Fin.last K)) H) (.inr (r, j)),
      B.sideT 3 (fun _ => arc₃ 0 (B.x (Fin.last K)) H) (.inr (r, j))) ∈ L.dedges := fun j => by
    rw [hL]; exact ⟨.inr (r, j), rfl⟩
  fin_cases j
  · exact h.trans (HostEquiv.next (m 0) (m 1)).symm
  · exact h
  · exact h.trans (HostEquiv.next (m 1) (m 2))

end GenBraid

end QOU.MathlibExt.PL
