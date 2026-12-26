/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.IndepClass
import BraidKnotOctonion.Topology.PL.Braiding.AngularInsert

set_option autoImplicit false

/-!
# Adding a half-plane does not change the class

Cut sector `k₀` of an angular closed braid by a half-plane at the parameter `t ∈ (0, 1)`. The directions
become `insdir M k₀ t d` and the data `insD M k₀ t σ D`. The result is an angular closed braid
(`AngData.insert`), its edges subdivide the old ones (`AngData.insert_sub`), and it has the same class
(`locClass_insert`): close to the data there are data in general position, for which the word does not
change by `AngRead.word_insD_cut`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set AngRead QOU.LinkCarrier Bridge MvPolynomial

variable {m M k₀ : ℕ} {t : ℝ} {σ : Equiv.Perm (Fin (m + 1))} {d : ℕ → ℝ × ℝ}
  {D : Fin (m + 1) → ℕ → ℝ × ℝ} {β β' : BraidClosure}

/-- **The directions with a half-plane inserted** in sector `k₀` at the parameter `t`. -/
def insdir (M k₀ : ℕ) (t : ℝ) (d : ℕ → ℝ × ℝ) (k : ℕ) : ℝ × ℝ :=
  insD M k₀ t (1 : Equiv.Perm (Fin (0 + 1))) (fun _ => d) 0 k

/-- The old sector of a new sector. -/
def oldS (k₀ k : ℕ) : ℕ := if k ≤ k₀ then k else k - 1

/-- The parameters of the ends of a new sector in the old one. -/
noncomputable def loS (k₀ : ℕ) (t : ℝ) (k : ℕ) : ℝ := if k = k₀ + 1 then t else 0

/-- The parameters of the ends of a new sector in the old one. -/
noncomputable def hiS (k₀ : ℕ) (t : ℝ) (k : ℕ) : ℝ := if k = k₀ then t else 1

lemma oldS_lt (hk₀ : k₀ < M) {k : ℕ} (hk : k < M + 1) : oldS k₀ k < M := by
  unfold oldS; split_ifs <;> omega

section
variable (hk₀ : k₀ < M)
include hk₀

/-- The data at the ends of a new sector, in the old one. -/
lemma ins_ends (p : Fin (m + 1)) {k : ℕ} (hk : k < M + 1) :
    insD M k₀ t σ D p k = (1 - loS k₀ t k) • D p (oldS k₀ k) + loS k₀ t k • angDataNext M σ D p (oldS k₀ k) ∧
    angDataNext (M + 1) σ (insD M k₀ t σ D) p k =
      (1 - hiS k₀ t k) • D p (oldS k₀ k) + hiS k₀ t k • angDataNext M σ D p (oldS k₀ k) := by
  rcases lt_trichotomy k k₀ with h | rfl | h
  · rw [ins_le p h.le, next_ins_lt hk₀ p h, show loS k₀ t k = 0 from if_neg (by omega),
      show hiS k₀ t k = 1 from if_neg (by omega), show oldS k₀ k = k from if_pos h.le]
    constructor <;> module
  · rw [ins_le p le_rfl, next_ins_k₀ hk₀, show loS k t k = 0 from if_neg (by omega),
      show hiS k t k = t from if_pos rfl, show oldS k k = k from if_pos le_rfl]
    exact ⟨by module, rfl⟩
  · rcases Nat.lt_or_ge (k₀ + 1) k with h' | h'
    · rw [ins_gt p h', next_ins_gt p h' hk, show loS k₀ t k = 0 from if_neg (by omega),
        show hiS k₀ t k = 1 from if_neg (by omega), show oldS k₀ k = k - 1 from if_neg (by omega)]
      constructor <;> module
    · obtain rfl : k = k₀ + 1 := by omega
      rw [ins_mid, next_ins_mid hk₀, show loS k₀ t (k₀ + 1) = t from if_pos rfl,
        show hiS k₀ t (k₀ + 1) = 1 from if_neg (by omega),
        show oldS k₀ (k₀ + 1) = k₀ from if_neg (by omega)]
      exact ⟨rfl, by module⟩

lemma insdir_ends {k : ℕ} (hk : k < M + 1) :
    insdir M k₀ t d k = (1 - loS k₀ t k) • d (oldS k₀ k) + loS k₀ t k • angDirNext M d (oldS k₀ k) ∧
    angDirNext (M + 1) (insdir M k₀ t d) k =
      (1 - hiS k₀ t k) • d (oldS k₀ k) + hiS k₀ t k • angDirNext M d (oldS k₀ k) :=
  ins_ends (t := t) (σ := (1 : Equiv.Perm (Fin (0 + 1)))) (D := fun _ => d) hk₀ 0 hk

end

lemma loS_hiS (ht0 : 0 < t) (ht1 : t < 1) (k : ℕ) : 0 ≤ loS k₀ t k ∧ loS k₀ t k < hiS k₀ t k ∧ hiS k₀ t k ≤ 1 := by
  unfold loS hiS
  split_ifs with h1 h2 h2
  · omega
  · exact ⟨ht0.le, ht1, le_rfl⟩
  · exact ⟨le_rfl, ht0, ht1.le⟩
  · exact ⟨le_rfl, one_pos, le_rfl⟩

lemma det2_mix (a b : ℝ × ℝ) (u v : ℝ) :
    det2 ((1 - u) • a + u • b) ((1 - v) • a + v • b) = (v - u) * det2 a b := by
  simp only [det2, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

/-- **A closed braid with a half-plane inserted is a closed braid.** -/
theorem AngData.insert (h : AngData M σ d D) (hk₀ : k₀ < M) (ht0 : 0 < t) (ht1 : t < 1) :
    AngData (M + 1) σ (insdir M k₀ t d) (insD M k₀ t σ D) where
  three := by have := h.three; omega
  pos p k hk := by
    obtain ⟨l0, l1, l2⟩ := loS_hiS (k₀ := k₀) ht0 ht1 k
    rw [(ins_ends hk₀ p hk).1]
    have a := h.pos p _ (oldS_lt hk₀ hk)
    have b := next_pos (σ := σ) h.pos p (oldS_lt hk₀ hk)
    have := mul_pos (sub_pos.2 (l1.trans_le l2)) a
    have := mul_nonneg l0 b.le
    simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]; linarith
  det k hk := by
    obtain ⟨l0, l1, l2⟩ := loS_hiS (k₀ := k₀) ht0 ht1 k
    rw [(insdir_ends hk₀ hk).1, (insdir_ends hk₀ hk).2, det2_mix]
    exact mul_pos (sub_pos.2 l1) (h.det _ (oldS_lt hk₀ hk))
  sec k k' hk hk' α β α' β' h1 h2 h3 h4 e := by
    obtain ⟨l0, l1, l2⟩ := loS_hiS (k₀ := k₀) ht0 ht1 k
    obtain ⟨l0', l1', l2'⟩ := loS_hiS (k₀ := k₀) ht0 ht1 k'
    have key : ∀ (α β u v : ℝ) (a b : ℝ × ℝ), α • ((1 - u) • a + u • b) + β • ((1 - v) • a + v • b) =
        (α * (1 - u) + β * (1 - v)) • a + (α * u + β * v) • b := fun α β u v a b => by module
    rw [(insdir_ends hk₀ hk).1, (insdir_ends hk₀ hk).2, (insdir_ends hk₀ hk').1,
      (insdir_ends hk₀ hk').2, key, key] at e
    have p1 := mul_pos h1 (sub_pos.2 (l1.trans_le l2))
    have p1' := mul_pos h3 (sub_pos.2 (l1'.trans_le l2'))
    have p2 := mul_nonneg h2 (sub_nonneg.2 l2)
    have p2' := mul_nonneg h4 (sub_nonneg.2 l2')
    have p3 := mul_nonneg h1.le l0
    have p3' := mul_nonneg h3.le l0'
    have p4 := mul_nonneg h2 (l0.trans l1.le)
    have p4' := mul_nonneg h4 (l0'.trans l1'.le)
    have eo := h.sec _ _ (oldS_lt hk₀ hk) (oldS_lt hk₀ hk') _ _ _ _ (by linarith) (by linarith)
      (by linarith) (by linarith) e
    rw [← eo] at e
    have hd := h.det _ (oldS_lt hk₀ hk)
    set a := d (oldS k₀ k)
    set b := angDirNext M d (oldS k₀ k)
    have e1 := congrArg Prod.fst e
    have e2 := congrArg Prod.snd e
    simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at e1 e2
    obtain ⟨z1, z2⟩ := eq_zero_of_det2 hd.ne'
      (s := α * (1 - loS k₀ t k) + β * (1 - hiS k₀ t k) -
        (α' * (1 - loS k₀ t k') + β' * (1 - hiS k₀ t k')))
      (t := α * loS k₀ t k + β * hiS k₀ t k - (α' * loS k₀ t k' + β' * hiS k₀ t k'))
      (by linarith) (by linarith)
    -- two different new sectors of one old sector are the two parts of sector `k₀`
    have part : ∀ {α β α' β' : ℝ}, 0 < α → 0 ≤ β' →
        α * (1 - 0) + β * (1 - t) - (α' * (1 - t) + β' * (1 - 1)) = 0 →
        α * 0 + β * t - (α' * t + β' * 1) = 0 → False := by
      intro α β α' β' h1 h4 z1 z2
      have : (β - α') * t = β' := by linarith
      have h5 : 0 ≤ β - α' := by
        by_contra hc; push_neg at hc
        have := mul_neg_of_neg_of_pos hc ht0; linarith
      have := mul_nonneg h5 (sub_pos.2 ht1).le
      linarith
    by_contra hne
    have hor : (k = k₀ ∧ k' = k₀ + 1) ∨ (k = k₀ + 1 ∧ k' = k₀) := by
      unfold oldS at eo; split_ifs at eo <;> omega
    have e1 : loS k₀ t k₀ = 0 := by simp [loS]
    have e2 : hiS k₀ t k₀ = t := by simp [hiS]
    have e3 : loS k₀ t (k₀ + 1) = t := by simp [loS]
    have e4 : hiS k₀ t (k₀ + 1) = 1 := by simp [hiS]
    rcases hor with ⟨hk1, hk2⟩ | ⟨hk1, hk2⟩ <;> rw [hk1, hk2, e1, e2, e3, e4] at z1 z2
    · exact part h1 h4 z1 z2
    · exact part (α := α') (β := β') (α' := α) (β' := β) h3 h2 (by linarith) (by linarith)
  slab k hk s hs p p' e := by
    obtain ⟨l0, l1, l2⟩ := loS_hiS (k₀ := k₀) ht0 ht1 k
    have key : ∀ (u v : ℝ) (a b : ℝ × ℝ), (1 - s) • ((1 - u) • a + u • b) + s • ((1 - v) • a + v • b) =
        (1 - ((1 - s) * u + s * v)) • a + ((1 - s) * u + s * v) • b := fun u v a b => by module
    rw [(ins_ends hk₀ p hk).1, (ins_ends hk₀ p hk).2, (ins_ends hk₀ p' hk).1, (ins_ends hk₀ p' hk).2,
      key, key] at e
    have a1 := mul_nonneg (sub_nonneg.2 hs.2) l0
    have a2 := mul_nonneg hs.1 (l0.trans l1.le)
    have a3 := mul_nonneg (sub_nonneg.2 hs.2) (sub_nonneg.2 (l1.le.trans l2))
    have a4 := mul_nonneg hs.1 (sub_nonneg.2 l2)
    exact h.slab _ (oldS_lt hk₀ hk) _ ⟨by linarith, by linarith⟩ p p' e

/-! ## The edges -/

/-- The point of a segment between two half-planes, on a half-plane between them. -/
lemma vert_mix {a b x y : ℝ × ℝ} (hx : 0 < x.1) (hy : 0 < y.1) {u : ℝ} (hu : 0 ≤ u) (hu' : u ≤ 1) :
    ∃ τ : ℝ, τ = u * y.1 / ((1 - u) * x.1 + u * y.1) ∧ 0 < (1 - u) * x.1 + u * y.1 ∧
      (![((1 - u) • x + u • y).1⁻¹ * ((1 - u) • a + u • b).1,
        ((1 - u) • x + u • y).1⁻¹ * ((1 - u) • a + u • b).2,
        ((1 - u) • x + u • y).1⁻¹ * ((1 - u) • x + u • y).2] : Fin 3 → ℝ) =
      pt ![x.1⁻¹ * a.1, x.1⁻¹ * a.2, x.1⁻¹ * x.2] ![y.1⁻¹ * b.1, y.1⁻¹ * b.2, y.1⁻¹ * y.2] τ := by
  have w : 0 < (1 - u) * x.1 + u * y.1 := by
    rcases hu.eq_or_lt with rfl | h
    · simpa using hx
    · have := mul_pos h hy; have := mul_nonneg (sub_nonneg.2 hu') hx.le; linarith
  refine ⟨_, rfl, w, ?_⟩
  set W := (1 - u) * x.1 + u * y.1 with hW
  have key : ∀ p q : ℝ, W⁻¹ * ((1 - u) * p + u * q) =
      x.1⁻¹ * p + u * y.1 / W * (y.1⁻¹ * q - x.1⁻¹ * p) := fun p q => by
    have h1 := mul_inv_cancel₀ hx.ne'
    have h2 := mul_inv_cancel₀ hy.ne'
    have h3 := mul_inv_cancel₀ w.ne'
    rw [div_eq_mul_inv]
    linear_combination (-(W⁻¹ * (1 - u) * p)) * h1 - W⁻¹ * u * q * h2 + x.1⁻¹ * p * h3 +
      x.1⁻¹ * p * W⁻¹ * hW
  have hf : ((1 - u) • x + u • y).1 = W := by simp [hW]
  rw [hf]
  funext i
  fin_cases i <;> simp only [pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, Prod.fst_add,
    Prod.snd_add, Prod.smul_fst, Prod.smul_snd] <;> exact key _ _

/-- **The edges of the closed braid with a half-plane inserted subdivide the old ones.** -/
theorem AngData.insert_sub (h : AngData M σ d D) (hk₀ : k₀ < M) (ht0 : 0 < t) (ht1 : t < 1) :
    SubdividedBy h.link (h.insert hk₀ ht0 ht1).link where
  vtx e he := by
    rw [h.link_dedges] at he
    obtain ⟨p, k, hk, rfl⟩ := he
    rw [link_dedges]
    have hv : ∀ k', k' < M + 1 → oldS k₀ k' = k → k' ≠ k₀ + 1 →
        ∃ q, (angVert d D p k, q) ∈ angEdges (M + 1) σ (insdir M k₀ t d) (insD M k₀ t σ D) := by
      intro k' hk' e1 e2
      refine ⟨_, p, k', hk', Prod.ext ?_ rfl⟩
      have l : loS k₀ t k' = 0 := by simp [loS, e2]
      unfold angVert
      rw [(ins_ends hk₀ p hk').1, (insdir_ends hk₀ hk').1, l, e1]
      simp
    rcases Nat.lt_or_ge k₀ k with h1 | h1
    · exact hv (k + 1) (by omega) (by unfold oldS; rw [if_neg (by omega)]; omega) (by omega)
    · exact hv k (by omega) (by unfold oldS; rw [if_pos h1]) (by omega)
  edge e he := by
    rw [link_dedges] at he
    obtain ⟨p, k, hk, rfl⟩ := he
    rw [h.link_dedges]
    have ho := oldS_lt hk₀ hk
    obtain ⟨l0, l1, l2⟩ := loS_hiS (k₀ := k₀) ht0 ht1 k
    have x0 := h.pos p _ ho
    have y0 := next_pos (σ := σ) h.pos p ho
    obtain ⟨τ, eτ, w, e1⟩ := vert_mix (a := d (oldS k₀ k)) (b := angDirNext M d (oldS k₀ k)) x0 y0 l0
      (l1.le.trans l2)
    obtain ⟨τ', eτ', w', e2⟩ := vert_mix (a := d (oldS k₀ k)) (b := angDirNext M d (oldS k₀ k)) x0 y0
      (l0.trans l1.le) l2
    refine ⟨_, _, ⟨p, _, ho, rfl⟩, τ, τ', ?_, ?_, ?_, ?_, ?_⟩
    · rw [eτ]; exact div_nonneg (mul_nonneg l0 y0.le) w.le
    · rw [eτ, eτ', div_lt_div_iff₀ w w']
      have := mul_pos (sub_pos.2 l1) (mul_pos x0 y0); nlinarith
    · rw [eτ', div_le_one w']; have := mul_nonneg (sub_nonneg.2 l2) x0.le; linarith
    · rw [angVert_passNext (d := d)]; refine Eq.trans ?_ e1; simp only [angVert]
      rw [(ins_ends hk₀ p hk).1, (insdir_ends hk₀ hk).1]
    · rw [angVert_passNext, angVert_passNext, (ins_ends hk₀ p hk).2, (insdir_ends hk₀ hk).2]; exact e2

/-! ## The class -/

lemma InGeneral.insD (h : InGeneral M σ D) (hk₀ : k₀ < M) (ht0 : 0 < t) (ht1 : t < 1)
    (hmid : ∀ p q, p ≠ q → (midD M k₀ t σ D p).1 - (midD M k₀ t σ D q).1 ≠ 0) :
    InGeneral (M + 1) σ (insD M k₀ t σ D) where
  start k hk p q hpq := by
    rcases eq_or_ne k (k₀ + 1) with rfl | hne
    · rw [ins_mid, ins_mid]; exact hmid p q hpq
    · have l : loS k₀ t k = 0 := by simp [loS, hne]
      have := h.start _ (oldS_lt hk₀ hk) p q hpq
      rw [(ins_ends hk₀ p hk).1, (ins_ends hk₀ q hk).1, l]
      simpa using this
  height k hk p q hpq := by
    obtain ⟨l0, l1, l2⟩ := loS_hiS (k₀ := k₀) ht0 ht1 k
    have := h.height _ (oldS_lt hk₀ hk) p q hpq
    rw [(ins_ends hk₀ p hk).1, (ins_ends hk₀ q hk).1, (ins_ends hk₀ p hk).2, (ins_ends hk₀ q hk).2]
    have e : ∀ (u : ℝ) (a b a' b' : ℝ × ℝ), (1 - u) • a + u • b - ((1 - u) • a' + u • b') =
        (1 - u) • (a - a') + u • (b - b') := fun u a b a' b' => by module
    rw [e, e, det2_mix]
    exact mul_ne_zero (sub_pos.2 l1).ne' this
  pairs k hk p q p' q' h1 h2 h3 h4 := by
    obtain ⟨l0, l1, l2⟩ := loS_hiS (k₀ := k₀) ht0 ht1 k
    have := h.pairs _ (oldS_lt hk₀ hk) p q p' q' h1 h2 h3 h4
    rw [(ins_ends hk₀ p hk).1, (ins_ends hk₀ q hk).1, (ins_ends hk₀ p hk).2, (ins_ends hk₀ q hk).2,
      (ins_ends hk₀ p' hk).1, (ins_ends hk₀ q' hk).1, (ins_ends hk₀ p' hk).2, (ins_ends hk₀ q' hk).2]
    intro e
    refine mul_ne_zero (sub_pos.2 l1).ne' this ?_
    simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul] at e
    linear_combination e

/-- Close to any data there are data in general position whose points on the new half-plane have
distinct first coordinates. -/
lemma exists_general_mid (hM : 3 ≤ M) (hk₀ : k₀ < M) (ht1 : t < 1) (x₀ : Coord m M → ℝ) {ε : ℝ}
    (hε : 0 < ε) : ∃ x : Coord m M → ℝ, (∀ i, |x i - x₀ i| < ε) ∧ InGeneral M σ (dataOf x) ∧
      ∀ p q, p ≠ q → (midD M k₀ t σ (dataOf x) p).1 - (midD M k₀ t σ (dataOf x) q).1 ≠ 0 := by
  have hM0 : 0 < M := by omega
  let P : Fin (m + 1) × Fin (m + 1) → MvPolynomial (Coord m M) ℝ := fun i =>
    C (1 - t) * (X ((i.1, ⟨k₀, hk₀⟩), true) - X ((i.2, ⟨k₀, hk₀⟩), true)) +
      C t * (X (nextPos M σ hM0 i.1 ⟨k₀, hk₀⟩, true) - X (nextPos M σ hM0 i.2 ⟨k₀, hk₀⟩, true))
  have hP : ∀ (x : Coord m M → ℝ) i, eval x (P i) =
      (midD M k₀ t σ (dataOf x) i.1).1 - (midD M k₀ t σ (dataOf x) i.2).1 := fun x i => by
    have hn := fun p => dataOf_next (σ := σ) hM0 x p ⟨k₀, hk₀⟩
    simp only at hn
    rw [mid_fst, mid_fst, hn, hn]
    simp only [P, dataOf, hk₀, dif_pos, map_add, map_mul, map_sub, eval_C, eval_X]
    ring
  have hP0 : ∀ i, i.1 ≠ i.2 → P i ≠ 0 := by
    rintro ⟨p, q⟩ hpq e
    simp only at hpq
    have a1 : ∀ r, nextPos M σ hM0 r ⟨k₀, hk₀⟩ ≠ (p, ⟨k₀, hk₀⟩) := fun r h =>
      nextPos_ne (σ := σ) hM r ⟨k₀, hk₀⟩ (congrArg Prod.snd h)
    have := congrArg (eval fun v : Coord m M => if v = ((p, ⟨k₀, hk₀⟩), true) then (1 : ℝ) else 0) e
    simp [P, hpq.symm, a1] at this
    linarith
  obtain ⟨y, -, hy⟩ := exists_general (σ := σ) hM x₀ hε
  have hg0 : genPoly σ hM ≠ 0 := fun e =>
    (eval_genPoly_ne_zero_iff hM y).2 hy (by rw [e, map_zero])
  obtain ⟨x, hx, hne⟩ := exists_eval_ne_zero_near_field
    (mul_ne_zero hg0 (Finset.prod_ne_zero_iff.2 fun i (hi : i ∈ Finset.univ.filter
      fun i : Fin (m + 1) × Fin (m + 1) => i.1 ≠ i.2) => hP0 i (Finset.mem_filter.1 hi).2)) x₀ hε
  rw [map_mul, map_prod] at hne
  refine ⟨x, hx, (eval_genPoly_ne_zero_iff hM x).1 (left_ne_zero_of_mul hne), fun p q hpq => ?_⟩
  rw [← hP x (p, q)]
  exact Finset.prod_ne_zero_iff.1 (right_ne_zero_of_mul hne) (p, q)
    (Finset.mem_filter.2 ⟨Finset.mem_univ _, hpq⟩)

lemma abs_mix_lt {a b a' b' u ε : ℝ} (h : |a - a'| < ε) (h' : |b - b'| < ε) (h0 : 0 ≤ u) (h1 : u ≤ 1) :
    |((1 - u) * a + u * b) - ((1 - u) * a' + u * b')| < ε := by
  rw [abs_lt] at h h' ⊢
  have := convex_lt h.1 h'.1 h0 h1
  have := convex_lt h.2 h'.2 h0 h1
  constructor <;> linarith

/-- **Adding a half-plane does not change the class.** -/
theorem locClass_insert (hM : 3 ≤ M) (hk₀ : k₀ < M) (ht0 : 0 < t) (ht1 : t < 1) (h₀ : LocClass M σ D β)
    (h₁ : LocClass (M + 1) σ (AngRead.insD M k₀ t σ D) β') : β = β' := by
  have hM0 : 0 < M := by omega
  obtain ⟨ε, hε, H⟩ := h₀
  obtain ⟨ε', hε', H'⟩ := h₁
  obtain ⟨x, hx, hg, hmid⟩ := exists_general_mid (σ := σ) (t := t) hM hk₀ ht1 (AngData.coords M D)
    (lt_min hε hε')
  have h1 := H x (fun c => (hx c).trans_le (min_le_left _ _)) hg
  have hg' := hg.insD hk₀ ht0 ht1 hmid
  have e : ∀ p k, k < M + 1 → dataOf (AngData.coords (M + 1) (AngRead.insD M k₀ t σ (dataOf x))) p k =
      AngRead.insD M k₀ t σ (dataOf x) p k := fun p k hk => AngData.dataOf_coords _ p hk
  have hd : ∀ p k, k < M → |(dataOf x p k).1 - (D p k).1| < ε' ∧ |(dataOf x p k).2 - (D p k).2| < ε' :=
    fun p k hk => by
      have h1 := (hx ((p, ⟨k, hk⟩), true)).trans_le (min_le_right _ _)
      have h2 := (hx ((p, ⟨k, hk⟩), false)).trans_le (min_le_right _ _)
      simp only [AngData.coords, dataOf, hk, dif_pos] at h1 h2 ⊢
      exact ⟨h1, h2⟩
  have hdn : ∀ p k, k < M → |(angDataNext M σ (dataOf x) p k).1 - (angDataNext M σ D p k).1| < ε' ∧
      |(angDataNext M σ (dataOf x) p k).2 - (angDataNext M σ D p k).2| < ε' := fun p k hk => by
    unfold angDataNext; split_ifs with h1
    · exact hd _ _ h1
    · exact hd _ _ hM0
  have hbox : AngData.coords (M + 1) (AngRead.insD M k₀ t σ (dataOf x)) ∈
      Path.Box (AngData.coords (M + 1) (AngRead.insD M k₀ t σ D)) ε' := by
    rintro ⟨⟨p, k, hk⟩, b⟩
    obtain ⟨l0, l1, l2⟩ := loS_hiS (k₀ := k₀) ht0 ht1 k
    have a := hd p _ (oldS_lt hk₀ hk)
    have b' := hdn p _ (oldS_lt hk₀ hk)
    unfold AngData.coords
    simp only
    rw [(ins_ends hk₀ p hk).1, (ins_ends hk₀ p hk).1]
    simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    rcases b with _ | _
    · exact abs_mix_lt a.2 b'.2 l0 (l1.le.trans l2)
    · exact abs_mix_lt a.1 b'.1 l0 (l1.le.trans l2)
  obtain ⟨N', c', hc', hG', rfl⟩ := (H' _ hbox (hg'.congr e)).congr fun p k hk => (e p k hk).symm
  obtain ⟨N, c, hc, hG, rfl⟩ := h1
  rw [word_insD_cut hk₀ ht0 ht1 hg' hc.one hc.zero hc.last hc.mono hG hc'.one hc'.zero hc'.last hc'.mono hG']

end QOU.MathlibExt.PL
