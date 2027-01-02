/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.UnrollCones
import BraidKnotOctonion.Topology.PL.GenBraid.Refine

set_option autoImplicit false

/-!
# Inserting a half-plane into an angular closed braid

Cut an angular closed braid by one more half-plane, between the first two: the direction
`(1 - s) d 0 + s d 1` and, for each strand, the data `(1 - s) D p 0 + s D p 1`. The new vertex of
strand `p` is

  `((1 - s) Y₀ + s Y₁)⁻¹ ((1 - s) Y₀ · Y₀⁻¹ (d 0, Z₀) + s Y₁ · Y₁⁻¹ (d 1, Z₁))`,

a point of the open edge from its vertex on `d 0` to its vertex on `d 1` (`angVert_insCol_mem`).
So the new closure refines the old one, and it is Δ-equivalent to it
(`deltaEquiv_passClosure_insert`). Nothing else changes: the two new sectors are the two halves of
the old first sector, the two new slabs the two halves of the old first slab, at parameters
`t s` and `s + t (1 - s)` that do not depend on the strand. So the new braid is again good.

## What is a DEFINITION here

* `Bridge.insCol s f` — the sequence `f` with `(1 - s) f 0 + s f 1` inserted after `f 0`.
* `Bridge.AngGood M σ d D` — positive data, positive turns, disjoint sectors, slab-distinct
  strands: the hypotheses of `angVert_passInjective`.

## What is a THEOREM here

* `Bridge.deltaEquiv_passClosure_insert` — **inserting one vertex on the first edge of every
  pass gives a Δ-equivalent closure.**
* `Bridge.AngGood.insCol` — inserting a half-plane keeps an angular closed braid good.
* `Bridge.deltaEquiv_angVert_insCol` — and gives a Δ-equivalent closure.
* `Bridge.deltaEquiv_angVert_iter` — the same for `m` insertions.

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GenBraid (period period_pos reps repOf)

variable {n : ℕ}

namespace Bridge

/-! ## 1. Refinement of a pass closure -/

section passes
variable {E : Type*} [AddCommGroup E] [Module ℝ E] {M : ℕ} {σ : Equiv.Perm (Fin n)}

/-- **Inserting one vertex on the first edge of every pass gives a Δ-equivalent closure.** -/
theorem deltaEquiv_passClosure_insert (hM : 3 ≤ M) (V W : Fin n → ℕ → E)
    (h : PassInjective M σ V) (h' : PassInjective (M + 1) σ W)
    (hW0 : ∀ p, W p 0 = V p 0) (hW1 : ∀ p, W p 1 ∈ openSegment ℝ (V p 0) (V p 1))
    (hW2 : ∀ p k, 2 ≤ k → k ≤ M → W p k = V p (k - 1)) :
    DeltaEquiv (passClosure M σ V hM h) (passClosure (M + 1) σ W (by omega) h') := by
  refine PolygonalLink.deltaEquiv_of_refines _ _ rfl
    (fun i => List.ofFn (passComp M σ V (repOf σ i)).v)
    (fun i => List.ofFn (passComp (M + 1) σ W (repOf σ i)).v)
    (fun i => by simp only [List.length_ofFn]; have := (passComp M σ V (repOf σ i)).two_le; omega)
    (fun i => by
      simp only [List.length_ofFn]; have := (passComp (M + 1) σ W (repOf σ i)).two_le; omega)
    (fun i => (Polygon.ofList_ofFn _).symm) (fun i => (Polygon.ofList_ofFn _).symm)
    (fun i => ?_)
  set r := repOf σ i
  set d := period σ r
  have hM0 : 0 < M := by omega
  refine refines_insertEach (N := (passComp M σ V r).n + 1)
    (N' := (passComp (M + 1) σ W r).n + 1) d M 0 (by omega)
    (fun i => V ((σ ^ (i / M)) r) (i % M)) (fun i => W ((σ ^ (i / (M + 1))) r) (i % (M + 1)))
    (fun t => W ((σ ^ t) r) 1) (fun t _ => ?_) (fun t _ k hk => ?_) (fun t _ => ?_)
    (fun t _ k hk hk' => ?_) (by rw [passComp_N M σ V hM]) (by rw [passComp_N (M + 1) σ W (by omega)])
  · obtain ⟨e3, e4⟩ := divmod_mk (t := t) (show 1 < M by omega)
    (try dsimp only)
    rw [e3, e4, Nat.add_zero, Nat.mul_div_cancel t hM0,
      Nat.mul_mod_left]
    exact hW1 _
  · obtain rfl : k = 0 := by omega
    (try dsimp only)
    simp only [Nat.add_zero, Nat.mul_div_cancel t hM0, Nat.mul_mod_left,
      Nat.mul_div_cancel t (show 0 < M + 1 by omega)]
    exact hW0 _
  · obtain ⟨e1, e2⟩ := divmod_mk (t := t) (show 0 + 1 < M + 1 by omega)
    simp only [e1, e2]
  · obtain ⟨e1, e2⟩ := divmod_mk (t := t) (show k < M + 1 by omega)
    obtain ⟨e3, e4⟩ := divmod_mk (t := t) (show k - 1 < M by omega)
    (try dsimp only)
    rw [e1, e2, e3, e4]
    exact hW2 _ k hk hk'

end passes

/-! ## 2. Inserting a half-plane -/

/-- The sequence `f` with `(1 - s) f 0 + s f 1` inserted after `f 0`. -/
noncomputable def insCol {α : Type*} [AddCommGroup α] [Module ℝ α] (s : ℝ) (f : ℕ → α) : ℕ → α
  | 0 => f 0
  | 1 => (1 - s) • f 0 + s • f 1
  | k + 2 => f (k + 1)

/-- Positive data, positive turns, disjoint sectors, slab-distinct strands. -/
structure AngGood (M : ℕ) (σ : Equiv.Perm (Fin n)) (d : ℕ → ℝ × ℝ) (D : Fin n → ℕ → ℝ × ℝ) :
    Prop where
  Y : ∀ p k, k < M → 0 < (D p k).1
  det : ∀ k, k < M → 0 < det2 (d k) (angDirNext M d k)
  sec : SectorsDisjoint M d
  slab : SlabDistinct M σ D

lemma AngGood.passInjective {M : ℕ} {σ : Equiv.Perm (Fin n)} {d : ℕ → ℝ × ℝ}
    {D : Fin n → ℕ → ℝ × ℝ} (h : AngGood M σ d D) : PassInjective M σ (angVert d D) :=
  angVert_passInjective M σ d D h.Y h.det h.sec h.slab

section ins
variable {M : ℕ} {σ : Equiv.Perm (Fin n)} {d : ℕ → ℝ × ℝ} {D : Fin n → ℕ → ℝ × ℝ} {s : ℝ}

/-- The data with a half-plane inserted. -/
noncomputable def insDat (s : ℝ) (D : Fin n → ℕ → ℝ × ℝ) (p : Fin n) : ℕ → ℝ × ℝ := insCol s (D p)

lemma angDirNext_insCol_ge (hM : 2 ≤ M) {k : ℕ} (hk : 2 ≤ k) :
    angDirNext (M + 1) (insCol s d) k = angDirNext M d (k - 1) := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
  unfold angDirNext
  rw [show j + 2 - 1 = j + 1 by omega]
  by_cases h : j + 2 + 1 < M + 1
  · rw [if_pos h, if_pos (by omega)]; rfl
  · rw [if_neg h, if_neg (by omega)]; rfl

lemma angDataNext_insCol_ge (hM : 2 ≤ M) (p : Fin n) {k : ℕ} (hk : 2 ≤ k) :
    angDataNext (M + 1) σ (insDat s D) p k = angDataNext M σ D p (k - 1) := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
  unfold angDataNext
  rw [show j + 2 - 1 = j + 1 by omega]
  by_cases h : j + 2 + 1 < M + 1
  · rw [if_pos h, if_pos (by omega)]; rfl
  · rw [if_neg h, if_neg (by omega)]; rfl

lemma angDirNext_insCol_zero (hM : 2 ≤ M) :
    angDirNext (M + 1) (insCol s d) 0 = (1 - s) • d 0 + s • d 1 := by
  unfold angDirNext; rw [if_pos (by omega)]; rfl

lemma angDirNext_insCol_one (hM : 2 ≤ M) : angDirNext (M + 1) (insCol s d) 1 = d 1 := by
  unfold angDirNext; rw [if_pos (by omega)]; rfl

lemma angDirNext_zero (hM : 2 ≤ M) : angDirNext M d 0 = d 1 := by
  unfold angDirNext; rw [if_pos (by omega)]

lemma angDataNext_insCol_zero (hM : 2 ≤ M) (p : Fin n) :
    angDataNext (M + 1) σ (insDat s D) p 0 = (1 - s) • D p 0 + s • D p 1 := by
  unfold angDataNext; rw [if_pos (by omega)]; rfl

lemma angDataNext_insCol_one (hM : 2 ≤ M) (p : Fin n) :
    angDataNext (M + 1) σ (insDat s D) p 1 = D p 1 := by
  unfold angDataNext; rw [if_pos (by omega)]; rfl

lemma angDataNext_zero (hM : 2 ≤ M) (p : Fin n) : angDataNext M σ D p 0 = D p 1 := by
  unfold angDataNext; rw [if_pos (by omega)]

/-- A point of a new sector is a point of the old sector it lies in. -/
lemma insCol_sector (hM : 2 ≤ M) (hs : s ∈ Ioo (0 : ℝ) 1) {k : ℕ} {α β : ℝ} (hα : 0 < α)
    (hβ : 0 ≤ β) :
    ∃ α' β' : ℝ, 0 < α' ∧ 0 ≤ β' ∧
      α • insCol s d k + β • angDirNext (M + 1) (insCol s d) k =
        α' • d (if k ≤ 1 then 0 else k - 1) + β' • angDirNext M d (if k ≤ 1 then 0 else k - 1) := by
  obtain ⟨hs0, hs1⟩ := hs
  rcases Nat.lt_or_ge k 2 with hk | hk
  · rw [if_pos (by omega), angDirNext_zero hM]
    interval_cases k
    · rw [angDirNext_insCol_zero hM]
      refine ⟨α + β * (1 - s), β * s, by nlinarith, by positivity, ?_⟩
      show α • d 0 + β • ((1 - s) • d 0 + s • d 1) = _
      ext <;> simp <;> ring
    · rw [angDirNext_insCol_one hM]
      refine ⟨α * (1 - s), α * s + β, by nlinarith, by positivity, ?_⟩
      show α • ((1 - s) • d 0 + s • d 1) + β • d 1 = _
      ext <;> simp <;> ring
  · rw [if_neg (by omega), angDirNext_insCol_ge hM hk]
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩
    exact ⟨α, β, hα, hβ, by rw [show j + 2 - 1 = j + 1 by omega]; rfl⟩

/-- **Inserting a half-plane keeps an angular closed braid good.** -/
theorem AngGood.insCol (hM : 2 ≤ M) (hs : s ∈ Ioo (0 : ℝ) 1) (h : AngGood M σ d D) :
    AngGood (M + 1) σ (Bridge.insCol s d) (insDat s D) := by
  obtain ⟨hs0, hs1⟩ := hs
  have hd0 := h.det 0 (by omega)
  rw [angDirNext_zero hM] at hd0
  refine ⟨fun p k hk => ?_, fun k hk => ?_, ?_, ?_⟩
  · -- positive data
    match k, hk with
    | 0, _ => exact h.Y p 0 (by omega)
    | 1, _ =>
      show 0 < ((1 - s) • D p 0 + s • D p 1).1
      simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]
      have := h.Y p 0 (by omega); have := h.Y p 1 (by omega)
      nlinarith
    | j + 2, hj => exact h.Y p (j + 1) (by omega)
  · -- positive turns
    match k, hk with
    | 0, _ =>
      rw [angDirNext_insCol_zero hM]
      show 0 < det2 (d 0) ((1 - s) • d 0 + s • d 1)
      rw [det2_add_right, det2_smul_right, det2_smul_right, det2_self]
      nlinarith
    | 1, _ =>
      rw [angDirNext_insCol_one hM]
      show 0 < det2 ((1 - s) • d 0 + s • d 1) (d 1)
      rw [det2_add_left, det2_smul_left, det2_smul_left, det2_self]
      nlinarith
    | j + 2, hj =>
      rw [angDirNext_insCol_ge hM (by omega), show j + 2 - 1 = j + 1 by omega]
      exact h.det (j + 1) (by omega)
  · -- disjoint sectors
    intro k k' hk hk' α β α' β' hα hβ hα' hβ' heq
    obtain ⟨a, b, ha, hb, e⟩ := insCol_sector (d := d) hM ⟨hs0, hs1⟩ (k := k) hα hβ
    obtain ⟨a', b', ha', hb', e'⟩ := insCol_sector (d := d) hM ⟨hs0, hs1⟩ (k := k') hα' hβ'
    rw [heq, e'] at e
    have hold := h.sec _ _ (by split_ifs <;> omega) (by split_ifs <;> omega) a' b' a b ha' hb' ha hb e
    by_cases c1 : k ≤ 1 <;> by_cases c2 : k' ≤ 1 <;> simp only [c1, c2, if_true, if_false] at hold
    · -- both in the first old sector
      interval_cases k <;> interval_cases k'
      · rfl
      · -- the two halves of the first sector are disjoint
        exfalso
        rw [angDirNext_insCol_zero hM, angDirNext_insCol_one hM] at heq
        change α • d 0 + β • ((1 - s) • d 0 + s • d 1) =
          α' • ((1 - s) • d 0 + s • d 1) + β' • d 1 at heq
        obtain ⟨e1, e2⟩ := eq_zero_of_det2 hd0.ne' (s := α + β * (1 - s) - α' * (1 - s))
          (t := β * s - α' * s - β') (by
            have := congrArg Prod.fst heq; simp at this; linear_combination this)
          (by have := congrArg Prod.snd heq; simp at this; linear_combination this)
        nlinarith
      · exfalso
        rw [angDirNext_insCol_zero hM, angDirNext_insCol_one hM] at heq
        change α • ((1 - s) • d 0 + s • d 1) + β • d 1 =
          α' • d 0 + β' • ((1 - s) • d 0 + s • d 1) at heq
        obtain ⟨e1, e2⟩ := eq_zero_of_det2 hd0.ne' (s := α' + β' * (1 - s) - α * (1 - s))
          (t := β' * s - α * s - β) (by
            have := congrArg Prod.fst heq; simp at this; linear_combination -this)
          (by have := congrArg Prod.snd heq; simp at this; linear_combination -this)
        nlinarith
      · rfl
    · omega
    · omega
    · omega
  · -- slab-distinct strands
    intro k hk t ht p p' he
    obtain ⟨ht0, ht1⟩ := ht
    match k, hk with
    | 0, _ =>
      rw [angDataNext_insCol_zero hM, angDataNext_insCol_zero hM] at he
      change (1 - t) • D p 0 + t • ((1 - s) • D p 0 + s • D p 1) =
        (1 - t) • D p' 0 + t • ((1 - s) • D p' 0 + s • D p' 1) at he
      refine h.slab 0 (by omega) (t * s) ⟨by positivity, by nlinarith⟩ p p' ?_
      rw [angDataNext_zero hM, angDataNext_zero hM]
      ext
      · have := congrArg Prod.fst he; simp at this ⊢; linear_combination this
      · have := congrArg Prod.snd he; simp at this ⊢; linear_combination this
    | 1, _ =>
      rw [angDataNext_insCol_one hM, angDataNext_insCol_one hM] at he
      change (1 - t) • ((1 - s) • D p 0 + s • D p 1) + t • D p 1 =
        (1 - t) • ((1 - s) • D p' 0 + s • D p' 1) + t • D p' 1 at he
      refine h.slab 0 (by omega) (s + t * (1 - s)) ⟨by nlinarith, by nlinarith⟩ p p' ?_
      rw [angDataNext_zero hM, angDataNext_zero hM]
      ext
      · have := congrArg Prod.fst he; simp at this ⊢; linear_combination this
      · have := congrArg Prod.snd he; simp at this ⊢; linear_combination this
    | j + 2, hj =>
      rw [angDataNext_insCol_ge hM p (by omega), angDataNext_insCol_ge hM p' (by omega),
        show j + 2 - 1 = j + 1 by omega] at he
      exact h.slab (j + 1) (by omega) t ⟨ht0, ht1⟩ p p' he

/-- The new vertex lies on the open first edge. -/
lemma angVert_insCol_mem (hM : 2 ≤ M) (hs : s ∈ Ioo (0 : ℝ) 1) (h : AngGood M σ d D) (p : Fin n) :
    angVert (insCol s d) (insDat s D) p 1 ∈ openSegment ℝ (angVert d D p 0) (angVert d D p 1) := by
  obtain ⟨hs0, hs1⟩ := hs
  have hY0 := h.Y p 0 (by omega)
  have hY1 := h.Y p 1 (by omega)
  set Y0 := (D p 0).1
  set Y1 := (D p 1).1
  set Ei := ((1 - s) * Y0 + s * Y1)⁻¹
  have hE : 0 < (1 - s) * Y0 + s * Y1 := by nlinarith
  have hEi : ((1 - s) * Y0 + s * Y1) * Ei = 1 := mul_inv_cancel₀ hE.ne'
  have h0 : Y0 * Y0⁻¹ = 1 := mul_inv_cancel₀ hY0.ne'
  have h1 : Y1 * Y1⁻¹ = 1 := mul_inv_cancel₀ hY1.ne'
  refine ⟨(1 - s) * Y0 * Ei, s * Y1 * Ei, mul_pos (mul_pos (by linarith) hY0) (inv_pos.2 hE),
    mul_pos (mul_pos hs0 hY1) (inv_pos.2 hE), by linear_combination hEi, ?_⟩
  have e1 : (insDat s D p 1).1 = (1 - s) * Y0 + s * Y1 := by
    show ((1 - s) • D p 0 + s • D p 1).1 = _; simp [Y0, Y1]
  ext i; fin_cases i
  · show (1 - s) * Y0 * Ei * (Y0⁻¹ * (d 0).1) + s * Y1 * Ei * (Y1⁻¹ * (d 1).1) =
      (insDat s D p 1).1⁻¹ * (insCol s d 1).1
    rw [e1]
    show _ = Ei * ((1 - s) • d 0 + s • d 1).1
    simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul]
    linear_combination ((1 - s) * Ei * (d 0).1) * h0 + (s * Ei * (d 1).1) * h1
  · show (1 - s) * Y0 * Ei * (Y0⁻¹ * (d 0).2) + s * Y1 * Ei * (Y1⁻¹ * (d 1).2) =
      (insDat s D p 1).1⁻¹ * (insCol s d 1).2
    rw [e1]
    show _ = Ei * ((1 - s) • d 0 + s • d 1).2
    simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]
    linear_combination ((1 - s) * Ei * (d 0).2) * h0 + (s * Ei * (d 1).2) * h1
  · show (1 - s) * Y0 * Ei * (Y0⁻¹ * (D p 0).2) + s * Y1 * Ei * (Y1⁻¹ * (D p 1).2) =
      (insDat s D p 1).1⁻¹ * (insDat s D p 1).2
    rw [e1]
    show _ = Ei * ((1 - s) • D p 0 + s • D p 1).2
    simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]
    linear_combination ((1 - s) * Ei * (D p 0).2) * h0 + (s * Ei * (D p 1).2) * h1

/-- **Inserting a half-plane gives a Δ-equivalent closure.** -/
theorem deltaEquiv_angVert_insCol (hM : 3 ≤ M) (hs : s ∈ Ioo (0 : ℝ) 1) (h : AngGood M σ d D) :
    DeltaEquiv (passClosure M σ (angVert d D) hM h.passInjective)
      (passClosure (M + 1) σ (angVert (insCol s d) (insDat s D)) (by omega)
        (h.insCol (by omega) hs).passInjective) :=
  deltaEquiv_passClosure_insert hM _ _ _ _ (fun p => rfl)
    (fun p => angVert_insCol_mem (by omega) hs h p)
    (fun p k hk _ => by obtain ⟨j, rfl⟩ : ∃ j, k = j + 2 := ⟨k - 2, by omega⟩; rfl)

end ins

/-! ## 3. Several half-planes -/

/-- `m` half-planes inserted after the first. -/
noncomputable def insIter (s : ℝ) (m : ℕ) (d : ℕ → ℝ × ℝ) : ℕ → ℝ × ℝ := (insCol s)^[m] d

/-- The data with `m` half-planes inserted. -/
noncomputable def insIterDat (s : ℝ) (m : ℕ) (D : Fin n → ℕ → ℝ × ℝ) (p : Fin n) : ℕ → ℝ × ℝ :=
  (insCol s)^[m] (D p)

lemma insIter_succ (s : ℝ) (m : ℕ) (d : ℕ → ℝ × ℝ) :
    insIter s (m + 1) d = insCol s (insIter s m d) := by
  unfold insIter; rw [Function.iterate_succ_apply']

lemma insIterDat_succ (s : ℝ) (m : ℕ) (D : Fin n → ℕ → ℝ × ℝ) :
    insIterDat s (m + 1) D = insDat s (insIterDat s m D) := by
  funext p; unfold insIterDat insDat; rw [Function.iterate_succ_apply']

/-- Closures of equal families of passes are Δ-equivalent. -/
lemma deltaEquiv_of_eq {E : Type*} [AddCommGroup E] [Module ℝ E] {M : ℕ}
    {σ : Equiv.Perm (Fin n)} {V W : Fin n → ℕ → E} (hM : 3 ≤ M) (e : V = W)
    (h : PassInjective M σ V) (h' : PassInjective M σ W) :
    DeltaEquiv (passClosure M σ V hM h) (passClosure M σ W hM h') := by
  subst e; exact Relation.EqvGen.refl _

section iter
variable {M : ℕ} {σ : Equiv.Perm (Fin n)} {d : ℕ → ℝ × ℝ} {D : Fin n → ℕ → ℝ × ℝ} {s : ℝ}

theorem AngGood.insIter (hM : 2 ≤ M) (hs : s ∈ Ioo (0 : ℝ) 1) (h : AngGood M σ d D) :
    ∀ m, AngGood (M + m) σ (Bridge.insIter s m d) (insIterDat s m D)
  | 0 => h
  | m + 1 => by
    rw [insIter_succ, insIterDat_succ, ← Nat.add_assoc]
    exact (AngGood.insIter hM hs h m).insCol (by omega) hs

/-- **Inserting `m` half-planes gives a Δ-equivalent closure.** -/
theorem deltaEquiv_angVert_iter (hM : 3 ≤ M) (hs : s ∈ Ioo (0 : ℝ) 1) (h : AngGood M σ d D) :
    ∀ m, DeltaEquiv (passClosure M σ (angVert d D) hM h.passInjective)
      (passClosure (M + m) σ (angVert (insIter s m d) (insIterDat s m D)) (by omega)
        (h.insIter (by omega) hs m).passInjective)
  | 0 => Relation.EqvGen.refl _
  | m + 1 => by
    have h1 := deltaEquiv_angVert_iter hM hs h m
    have h2 := deltaEquiv_angVert_insCol (M := M + m) (by omega) hs (h.insIter (by omega) hs m)
    exact h1.trans _ _ _ (h2.trans _ _ _ (deltaEquiv_of_eq _ (by
      rw [insIter_succ, insIterDat_succ]) _ _))

/-- The inserted data, in closed form: the `k`-th inserted point is at parameter
`s ^ (m + 1 - k)` on the first slab. -/
lemma insIter_apply {α : Type*} [AddCommGroup α] [Module ℝ α] (s : ℝ) (f : ℕ → α) :
    ∀ (m k : ℕ), (insCol s)^[m] f k =
      if k = 0 then f 0 else if k ≤ m then (1 - s ^ (m + 1 - k)) • f 0 + s ^ (m + 1 - k) • f 1
      else f (k - m)
  | 0, k => by
    by_cases hk : k = 0
    · subst hk; simp
    · simp [hk]
  | m + 1, k => by
    rw [Function.iterate_succ_apply']
    match k with
    | 0 => simp [insCol, insIter_apply s f m 0]
    | 1 =>
      simp only [insCol, insIter_apply s f m 0, insIter_apply s f m 1, if_true, one_ne_zero,
        if_false]
      rcases Nat.eq_zero_or_pos m with hm | hm
      · subst hm; simp
      · rw [if_pos (by omega), if_pos (by omega), show m + 1 - 1 = m by omega,
          show m + 1 + 1 - 1 = m + 1 by omega, pow_succ]
        module
    | j + 2 =>
      simp only [insCol, insIter_apply s f m (j + 1)]
      by_cases hj : j + 1 ≤ m
      · simp only [show j + 1 ≠ 0 by omega, show j + 2 ≠ 0 by omega, hj,
          show j + 2 ≤ m + 1 by omega, if_true, if_false]
        rw [show m + 1 - (j + 1) = m + 1 + 1 - (j + 2) by omega]
      · simp only [show j + 1 ≠ 0 by omega, show j + 2 ≠ 0 by omega, hj,
          show ¬ j + 2 ≤ m + 1 by omega, if_false]
        rw [show j + 1 - m = j + 2 - (m + 1) by omega]

end iter

end Bridge

end QOU.MathlibExt.PL
