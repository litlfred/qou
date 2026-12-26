/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.Conjugation

set_option autoImplicit false

/-!
# Conjugation: the three moves

The values of the four pictures of `QOU/BraidsAndKnots/GenBraid/Conjugation.lean` at their
breakpoints, the proof that the strands never meet along each of the three straight-line
families, and the chain of Δ-equivalences.

## What is a THEOREM here

* `GenBraid.distinct_lift`, `GenBraid.distinct_swap`, `GenBraid.distinct_lower` — along each
  family the strands never meet.
* `GenBraid.conj_genClosure` — conjugation, with the correspondence of the closing arcs: the arc at
  a level goes to the arc at the level that the crossing exchanges it with.
* `GenBraid.deltaEquiv_closureLink_conj` — **the closure of `c :: w` is Δ-equivalent to the
  closure of `w ++ [c]`.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace GenBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GeomBraid LevelClosure

variable {n : ℕ} (c : BraidCrossing n) (w : BraidWord n)

local notation "τ" => crossingSwap c
local notation "e₁" => endPerm (c :: w)

/-- Reads off the value of a breakpoint index. -/
macro "vv" : tactic => `(tactic| ((try simp only [Fin.val_succ, Fin.coe_castSucc, Fin.val_mk]) <;> omega))

/-! ## Values at the breakpoints -/

section values

variable (p : Fin n) (i : Fin (2 * w.length + 4 + 1))

lemma A_v0 (h : i.val = 0) : (braidA c w).pos p i = (-lvl p, 0) := by
  show wordPos _ _ _ = _
  rw [h, min_eq_left (by omega), wordPos_cons_small c w p (by norm_num), wordPos_single_zero]

lemma A_v1 (h : i.val = 1) : (braidA c w).pos p i = mid c p := by
  show wordPos _ _ _ = _
  rw [h, min_eq_left (by omega), wordPos_cons_small c w p (by norm_num), wordPos_single_one]

lemma A_vm (h1 : 2 ≤ i.val) (h2 : i.val ≤ 2 * w.length + 2) :
    (braidA c w).pos p i = wordPos (c :: w) p i.val := by
  show wordPos _ _ _ = _
  rw [min_eq_left h2]

lemma A_ve (h : 2 * w.length + 2 ≤ i.val) : (braidA c w).pos p i = (-lvl (e₁ p), 0) := by
  show wordPos _ _ _ = _
  rw [min_eq_right h, wordPos_cons_last]

lemma C_v0 (h : i.val = 0) : posC c w p i = (-lvl p, zc c p) := by simp [posC, h]

lemma C_v1 (h : i.val = 1) : posC c w p i = (-lvl (τ p), zc c p) := by simp [posC, h]

lemma C_vm (h1 : 2 ≤ i.val) (h2 : i.val ≤ 2 * w.length + 2) :
    posC c w p i = wordPos (c :: w) p i.val := by
  unfold posC; rw [if_neg (by omega), if_neg (by omega), if_pos h2]

lemma C_ve (h : 2 * w.length + 3 ≤ i.val) : posC c w p i = (-lvl (e₁ p), zc c (e₁ p)) := by
  unfold posC; rw [if_neg (by omega), if_neg (by omega), if_neg (by omega)]

lemma D_v0 (h : i.val = 0) : posD c w p i = (-lvl (τ p), zc c p) := by simp [posD, h]

lemma D_v (h1 : i.val ≠ 0) (h2 : i.val ≤ 2 * w.length + 3) : posD c w p i = posC c w p i := by
  unfold posD; rw [if_neg h1, if_pos h2]

lemma D_ve (h : i.val = 2 * w.length + 4) :
    posD c w p i = (-lvl (τ (e₁ p)), zc c (e₁ p)) := by
  unfold posD; rw [if_neg (by omega), if_neg (by omega)]

lemma B_vs (h : i.val ≤ 2) : (braidB c w).pos (τ p) i = (-lvl (τ p), 0) := by
  show wordPos _ _ _ = _
  rw [show i.val - 2 = 0 by omega, wordPos_snoc_le c w _ (Nat.zero_le _)]
  have := wordPos_two_mul w (τ p) 0
  simpa [prefixPerm] using this

lemma B_vm (h1 : 2 ≤ i.val) (h2 : i.val ≤ 2 * w.length + 2) :
    (braidB c w).pos (τ p) i = wordPos (c :: w) p i.val := by
  show wordPos _ _ _ = _
  rw [wordPos_snoc_le c w _ (by omega)]
  obtain ⟨m, hm⟩ : ∃ m, i.val = 2 + m := ⟨i.val - 2, by omega⟩
  rw [hm, wordPos_cons_add c w p (by omega), show 2 + m - 2 = m by omega]

lemma B_v3 (h : i.val = 2 * w.length + 3) : (braidB c w).pos (τ p) i = mid c (e₁ p) := by
  show wordPos _ _ _ = _
  rw [h, show 2 * w.length + 3 - 2 = 2 * w.length + 1 by omega,
    wordPos_snoc_add c w _ (by norm_num), wordPos_single_one, endPerm_cons]

lemma B_v4 (h : i.val = 2 * w.length + 4) :
    (braidB c w).pos (τ p) i = (-lvl (τ (e₁ p)), 0) := by
  show wordPos _ _ _ = _
  rw [h, show 2 * w.length + 4 - 2 = 2 * w.length + 2 by omega,
    wordPos_snoc_add c w _ (by norm_num), wordPos_single_two, endPerm_cons]

lemma cons_e (h : i.val = 2 * w.length + 2) : wordPos (c :: w) p i.val = (-lvl (e₁ p), 0) := by
  rw [h, wordPos_cons_last]

lemma cons_2 (h : i.val = 2) : wordPos (c :: w) p i.val = (-lvl (τ p), 0) := by
  rw [h, wordPos_cons_small c w p le_rfl, wordPos_single_two]

end values

/-! ## The strands never meet -/

section distinct

variable {K : ℕ}

lemma lerp_mix {P₀ P₁ : Fin n → Fin (K + 1) → ℝ × ℝ} (p : Fin n) (j : Fin K) (u t : ℝ)
    {a₀ a₁ b₀ b₁ : ℝ × ℝ} (ha₀ : P₀ p j.castSucc = a₀) (ha₁ : P₀ p j.succ = a₁)
    (hb₀ : P₁ p j.castSucc = b₀) (hb₁ : P₁ p j.succ = b₁) :
    LevelClosure.lerpYZ (mixP t P₀ P₁) p j u =
      ((1 - u) * ((1 - t) * a₀.1 + t * b₀.1) + u * ((1 - t) * a₁.1 + t * b₁.1),
        (1 - u) * ((1 - t) * a₀.2 + t * b₀.2) + u * ((1 - t) * a₁.2 + t * b₁.2)) := by
  subst ha₀ ha₁ hb₀ hb₁; rfl

end distinct

/-- On a piece inside `w`, the strands are those of `c :: w`. -/
lemma lerp_middle {P₀ P₁ : Fin n → Fin (2 * w.length + 4 + 1) → ℝ × ℝ} (k : ℕ)
    (hk : k < 2 * w.length + 4) (h2 : 2 ≤ k) (h3 : k ≤ 2 * w.length + 1)
    (h₀ : ∀ q (i : Fin (2 * w.length + 4 + 1)), 2 ≤ i.val → i.val ≤ 2 * w.length + 2 →
      P₀ q i = wordPos (c :: w) q i.val)
    (h₁ : ∀ q (i : Fin (2 * w.length + 4 + 1)), 2 ≤ i.val → i.val ≤ 2 * w.length + 2 →
      P₁ q i = wordPos (c :: w) q i.val) (u t : ℝ) (q : Fin n) :
    LevelClosure.lerpYZ (mixP t P₀ P₁) q ⟨k, hk⟩ u =
      (geomBraid (c :: w)).lerpYZ q ⟨k, by simp; omega⟩ u := by
  rw [lerp_mix q _ u t (h₀ q _ (by simp; omega) (by simp; omega)) (h₀ q _ (by simp; omega)
    (by simp; omega)) (h₁ q _ (by simp; omega) (by simp; omega))
    (h₁ q _ (by simp; omega) (by simp; omega))]
  simp only [GenBraid.lerpYZ, geomBraid_pos, Fin.coe_castSucc, Fin.val_succ]
  ext <;> simp <;> ring

/-- **Lifting the arcs and pulling the crossing flat: the strands never meet.** -/
theorem distinct_lift {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    LevelClosure.Distinct (mixP t (braidA c w).pos (posC c w)) := by
  obtain ⟨t0, t1⟩ := ht
  rintro ⟨k, hk⟩ u ⟨u0, u1⟩ p p' h
  rcases (by omega : k = 0 ∨ k = 1 ∨ (2 ≤ k ∧ k ≤ 2 * w.length + 1) ∨
    k = 2 * w.length + 2 ∨ k = 2 * w.length + 3) with rfl | rfl | ⟨k2, k3⟩ | rfl | rfl
  · have e : ∀ q, LevelClosure.lerpYZ (mixP t (braidA c w).pos (posC c w)) q ⟨0, hk⟩ u =
        ((1 - u) * -lvl q + (u * t) * -lvl (τ q) + (u * (1 - t)) * (mid c q).1,
          (mid c q).2 * ((1 - u) * t + u)) := fun q => by
      rw [lerp_mix q _ u t (A_v0 c w q _ rfl) (A_v1 c w q _ rfl) (C_v0 c w q _ rfl)
        (C_v1 c w q _ rfl)]
      simp only [zc]; ext <;> simp <;> ring
    rw [e, e] at h
    exact mixed_injective c (by linarith) (by nlinarith) (by nlinarith) (by ring)
      (fun hφ hab => by nlinarith) h
  · have e : ∀ q, LevelClosure.lerpYZ (mixP t (braidA c w).pos (posC c w)) q ⟨1, hk⟩ u =
        (0 * -lvl q + ((1 - u) * t + u) * -lvl (τ q) + ((1 - u) * (1 - t)) * (mid c q).1,
          (mid c q).2 * (1 - u)) := fun q => by
      rw [lerp_mix q _ u t (A_v1 c w q _ rfl) (A_vm c w q _ (by vv) (by vv))
        (C_v1 c w q _ rfl) (C_vm c w q _ (by vv) (by vv))]
      rw [show ((⟨1, hk⟩ : Fin _).succ : Fin (2 * w.length + 4 + 1)).val = 2 from rfl,
        wordPos_cons_small c w q le_rfl, wordPos_single_two]
      simp only [zc]; ext <;> simp <;> ring
    rw [e, e] at h
    exact mixed_injective c le_rfl (by nlinarith) (by nlinarith) (by ring)
      (fun hφ hab => by nlinarith) h
  · rw [lerp_middle c w k hk k2 k3 (fun q i h1 h2 => A_vm c w q i h1 h2)
      (fun q i h1 h2 => C_vm c w q i h1 h2), lerp_middle c w k hk k2 k3
      (fun q i h1 h2 => A_vm c w q i h1 h2) (fun q i h1 h2 => C_vm c w q i h1 h2)] at h
    exact geomBraid_distinct (c :: w) _ u ⟨u0, u1⟩ p p' h
  · have e : ∀ q, LevelClosure.lerpYZ (mixP t (braidA c w).pos (posC c w)) q
        ⟨2 * w.length + 2, hk⟩ u =
        (1 * -lvl (e₁ q) + 0 * -lvl (τ (e₁ q)) + 0 * (mid c (e₁ q)).1,
          (mid c (e₁ q)).2 * (u * t)) := fun q => by
      rw [lerp_mix q _ u t (A_ve c w q _ (by vv)) (A_ve c w q _ (by vv))
        (C_vm c w q _ (by vv) (by vv)) (C_ve c w q _ (by vv))]
      rw [cons_e c w q _ (by vv)]
      simp only [zc]; ext <;> simp <;> ring
    rw [e, e] at h
    exact (endPerm (c :: w)).injective (mixed_injective c zero_le_one le_rfl le_rfl (by ring)
      (fun _ => one_ne_zero) h)
  · have e : ∀ q, LevelClosure.lerpYZ (mixP t (braidA c w).pos (posC c w)) q
        ⟨2 * w.length + 3, hk⟩ u =
        (1 * -lvl (e₁ q) + 0 * -lvl (τ (e₁ q)) + 0 * (mid c (e₁ q)).1,
          (mid c (e₁ q)).2 * t) := fun q => by
      rw [lerp_mix q _ u t (A_ve c w q _ (by vv)) (A_ve c w q _ (by vv))
        (C_ve c w q _ (by vv)) (C_ve c w q _ (by vv))]
      simp only [zc]; ext <;> simp <;> ring
    rw [e, e] at h
    exact (endPerm (c :: w)).injective (mixed_injective c zero_le_one le_rfl le_rfl (by ring)
      (fun _ => one_ne_zero) h)

/-- On `posD`, inside `w`. -/
lemma D_vm (p : Fin n) (i : Fin (2 * w.length + 4 + 1)) (h1 : 2 ≤ i.val)
    (h2 : i.val ≤ 2 * w.length + 2) : posD c w p i = wordPos (c :: w) p i.val := by
  rw [D_v c w p i (by omega) (by omega), C_vm c w p i h1 h2]

/-- **Moving the arcs to each other's levels: the strands never meet.** -/
theorem distinct_swap {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    LevelClosure.Distinct (mixP t (posC c w) (posD c w)) := by
  obtain ⟨t0, t1⟩ := ht
  rintro ⟨k, hk⟩ u ⟨u0, u1⟩ p p' h
  rcases (by omega : k = 0 ∨ k = 1 ∨ (2 ≤ k ∧ k ≤ 2 * w.length + 1) ∨
    k = 2 * w.length + 2 ∨ k = 2 * w.length + 3) with rfl | rfl | ⟨k2, k3⟩ | rfl | rfl
  · have e : ∀ q, LevelClosure.lerpYZ (mixP t (posC c w) (posD c w)) q ⟨0, hk⟩ u =
        (((1 - u) * (1 - t)) * -lvl q + ((1 - u) * t + u) * -lvl (τ q) + 0 * (mid c q).1,
          (mid c q).2 * 1) := fun q => by
      rw [lerp_mix q _ u t (C_v0 c w q _ rfl) (C_v1 c w q _ rfl) (D_v0 c w q _ rfl)
        ((D_v c w q _ (by vv) (by vv)).trans (C_v1 c w q _ rfl))]
      simp only [zc]; ext <;> simp <;> ring
    rw [e, e] at h
    exact mixed_injective c (by nlinarith) (by nlinarith) le_rfl (by ring)
      (fun hφ => absurd hφ one_ne_zero) h
  · have e : ∀ q, LevelClosure.lerpYZ (mixP t (posC c w) (posD c w)) q ⟨1, hk⟩ u =
        (0 * -lvl q + 1 * -lvl (τ q) + 0 * (mid c q).1, (mid c q).2 * (1 - u)) := fun q => by
      rw [lerp_mix q _ u t (C_v1 c w q _ rfl) (C_vm c w q _ (by vv) (by vv))
        ((D_v c w q _ (by vv) (by vv)).trans (C_v1 c w q _ rfl)) (D_vm c w q _ (by vv) (by vv))]
      rw [show ((⟨1, hk⟩ : Fin _).succ : Fin (2 * w.length + 4 + 1)).val = 2 from rfl,
        wordPos_cons_small c w q le_rfl, wordPos_single_two]
      simp only [zc]; ext <;> simp <;> ring
    rw [e, e] at h
    exact mixed_injective c le_rfl zero_le_one le_rfl (by ring)
      (fun _ => zero_ne_one) h
  · rw [lerp_middle c w k hk k2 k3 (fun q i h1 h2 => C_vm c w q i h1 h2)
      (fun q i h1 h2 => D_vm c w q i h1 h2), lerp_middle c w k hk k2 k3
      (fun q i h1 h2 => C_vm c w q i h1 h2) (fun q i h1 h2 => D_vm c w q i h1 h2)] at h
    exact geomBraid_distinct (c :: w) _ u ⟨u0, u1⟩ p p' h
  · have e : ∀ q, LevelClosure.lerpYZ (mixP t (posC c w) (posD c w)) q
        ⟨2 * w.length + 2, hk⟩ u =
        (1 * -lvl (e₁ q) + 0 * -lvl (τ (e₁ q)) + 0 * (mid c (e₁ q)).1,
          (mid c (e₁ q)).2 * u) := fun q => by
      rw [lerp_mix q _ u t (C_vm c w q _ (by vv) (by vv)) (C_ve c w q _ (by vv))
        (D_vm c w q _ (by vv) (by vv)) ((D_v c w q _ (by vv) (by vv)).trans
          (C_ve c w q _ (by vv)))]
      rw [cons_e c w q _ (by vv)]
      simp only [zc]; ext <;> simp <;> ring
    rw [e, e] at h
    exact (endPerm (c :: w)).injective (mixed_injective c zero_le_one le_rfl le_rfl (by ring)
      (fun _ => one_ne_zero) h)
  · have e : ∀ q, LevelClosure.lerpYZ (mixP t (posC c w) (posD c w)) q
        ⟨2 * w.length + 3, hk⟩ u =
        ((1 - u * t) * -lvl (e₁ q) + (u * t) * -lvl (τ (e₁ q)) + 0 * (mid c (e₁ q)).1,
          (mid c (e₁ q)).2 * 1) := fun q => by
      rw [lerp_mix q _ u t (C_ve c w q _ (by vv)) (C_ve c w q _ (by vv))
        ((D_v c w q _ (by vv) (by vv)).trans (C_ve c w q _ (by vv))) (D_ve c w q _ (by vv))]
      simp only [zc]; ext <;> simp <;> ring
    rw [e, e] at h
    exact (endPerm (c :: w)).injective (mixed_injective c (by nlinarith) (by nlinarith) le_rfl
      (by ring) (fun hφ => absurd hφ one_ne_zero) h)

/-- **Lowering the arcs and putting the crossing back in shape: the strands never meet.** -/
theorem distinct_lower {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    LevelClosure.Distinct (mixP t (posD c w) fun p => (braidB c w).pos (τ p)) := by
  obtain ⟨t0, t1⟩ := ht
  rintro ⟨k, hk⟩ u ⟨u0, u1⟩ p p' h
  rcases (by omega : k = 0 ∨ k = 1 ∨ (2 ≤ k ∧ k ≤ 2 * w.length + 1) ∨
    k = 2 * w.length + 2 ∨ k = 2 * w.length + 3) with rfl | rfl | ⟨k2, k3⟩ | rfl | rfl
  · have e : ∀ q, LevelClosure.lerpYZ (mixP t (posD c w) fun p => (braidB c w).pos (τ p)) q
        ⟨0, hk⟩ u = (0 * -lvl q + 1 * -lvl (τ q) + 0 * (mid c q).1, (mid c q).2 * (1 - t)) :=
      fun q => by
      rw [lerp_mix q _ u t (D_v0 c w q _ rfl) ((D_v c w q _ (by vv) (by vv)).trans
        (C_v1 c w q _ rfl)) (B_vs c w q _ (by vv)) (B_vs c w q _ (by vv))]
      simp only [zc]; ext <;> simp <;> ring
    rw [e, e] at h
    exact mixed_injective c le_rfl zero_le_one le_rfl (by ring) (fun _ => zero_ne_one) h
  · have e : ∀ q, LevelClosure.lerpYZ (mixP t (posD c w) fun p => (braidB c w).pos (τ p)) q
        ⟨1, hk⟩ u = (0 * -lvl q + 1 * -lvl (τ q) + 0 * (mid c q).1,
          (mid c q).2 * ((1 - u) * (1 - t))) := fun q => by
      rw [lerp_mix q _ u t ((D_v c w q _ (by vv) (by vv)).trans (C_v1 c w q _ rfl))
        (D_vm c w q _ (by vv) (by vv)) (B_vs c w q _ (by vv)) (B_vs c w q _ (by vv))]
      rw [show ((⟨1, hk⟩ : Fin _).succ : Fin (2 * w.length + 4 + 1)).val = 2 from rfl,
        wordPos_cons_small c w q le_rfl, wordPos_single_two]
      simp only [zc]; ext <;> simp <;> ring
    rw [e, e] at h
    exact mixed_injective c le_rfl zero_le_one le_rfl (by ring) (fun _ => zero_ne_one) h
  · rw [lerp_middle c w k hk k2 k3 (fun q i h1 h2 => D_vm c w q i h1 h2)
      (fun q i h1 h2 => B_vm c w q i h1 h2), lerp_middle c w k hk k2 k3
      (fun q i h1 h2 => D_vm c w q i h1 h2) (fun q i h1 h2 => B_vm c w q i h1 h2)] at h
    exact geomBraid_distinct (c :: w) _ u ⟨u0, u1⟩ p p' h
  · have e : ∀ q, LevelClosure.lerpYZ (mixP t (posD c w) fun p => (braidB c w).pos (τ p)) q
        ⟨2 * w.length + 2, hk⟩ u =
        ((1 - u * t) * -lvl (e₁ q) + 0 * -lvl (τ (e₁ q)) + (u * t) * (mid c (e₁ q)).1,
          (mid c (e₁ q)).2 * u) := fun q => by
      rw [lerp_mix q _ u t (D_vm c w q _ (by vv) (by vv)) ((D_v c w q _ (by vv) (by vv)).trans
        (C_ve c w q _ (by vv))) (B_vm c w q _ (by vv) (by vv)) (B_v3 c w q _ (by vv))]
      rw [cons_e c w q _ (by vv)]
      simp only [zc]; ext <;> simp <;> ring
    rw [e, e] at h
    exact (endPerm (c :: w)).injective (mixed_injective c (by nlinarith) le_rfl (by nlinarith)
      (by ring) (fun hφ hab => by nlinarith) h)
  · have e : ∀ q, LevelClosure.lerpYZ (mixP t (posD c w) fun p => (braidB c w).pos (τ p)) q
        ⟨2 * w.length + 3, hk⟩ u =
        (((1 - u) * (1 - t)) * -lvl (e₁ q) + u * -lvl (τ (e₁ q)) + ((1 - u) * t) * (mid c (e₁ q)).1,
          (mid c (e₁ q)).2 * (1 - u * t)) := fun q => by
      rw [lerp_mix q _ u t ((D_v c w q _ (by vv) (by vv)).trans (C_ve c w q _ (by vv)))
        (D_ve c w q _ (by vv)) (B_v3 c w q _ (by vv)) (B_v4 c w q _ (by vv))]
      simp only [zc]; ext <;> simp <;> ring
    rw [e, e] at h
    refine (endPerm (c :: w)).injective (mixed_injective c (by nlinarith) u0 (by nlinarith)
      (by ring) (fun hφ hab => ?_) h)
    have hu : u = 1 := by nlinarith
    subst hu
    linarith

/-! ## The chain -/

lemma arcSep_swap (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) :
    ArcSep (mixF t lvl fun r => lvl (τ r)) (mixF t (zc c) (zc c)) := by
  obtain ⟨t0, t1⟩ := ht
  intro r r' hl hz
  refine mixed_injective c (α := 1 - t) (β := t) (γ := 0) (φ := 1) (by linarith) t0 le_rfl
    (by ring) (fun hφ => absurd hφ one_ne_zero) ?_
  simp only [mixF, zc] at hl hz
  simp only [Prod.mk.injEq]
  constructor
  · linarith
  · linarith

lemma arcSep_const {lam : Fin n → ℝ} (hlam : Function.Injective lam) (ζ₀ ζ₁ : Fin n → ℝ) (t : ℝ) :
    ArcSep (mixF t lam lam) (mixF t ζ₀ ζ₁) := fun r r' h _ =>
  hlam (by simp only [mixF] at h; linarith)

lemma posC_fst (p : Fin n) (i : Fin (2 * w.length + 4 + 1)) : (posC c w p i).1 ≤ -1 := by
  unfold posC
  split_ifs
  · simp only; linarith [one_le_lvl p]
  · simp only; linarith [one_le_lvl (τ p)]
  · exact wordPos_fst_le _ _ _
  · simp only; linarith [one_le_lvl (e₁ p)]

lemma posD_fst (p : Fin n) (i : Fin (2 * w.length + 4 + 1)) : (posD c w p i).1 ≤ -1 := by
  unfold posD
  split_ifs
  · simp only; linarith [one_le_lvl (τ p)]
  · exact posC_fst c w p i
  · simp only; linarith [one_le_lvl (τ (e₁ p))]

lemma distinct_of_relabel {K : ℕ} {P : Fin n → Fin (K + 1) → ℝ × ℝ} (σ : Equiv.Perm (Fin n))
    (h : LevelClosure.Distinct fun p => P (σ p)) : LevelClosure.Distinct P := by
  intro j u hu p p' e
  have := h j u hu (σ.symm p) (σ.symm p') (by simpa [LevelClosure.lerpYZ] using e)
  simpa using congrArg σ this

/-- **Conjugation**, for the closures of the words as generic braids: the closing arc at level `r`
of `c :: w` corresponds to the one at level `τ r` of `w ++ [c]`, for `τ` the transposition of
`c`. -/
theorem conj_genClosure :
    DeltaEquiv ((geomBraid (c :: w)).genClosure (geomBraid_distinct _))
        ((geomBraid (w ++ [c])).genClosure (geomBraid_distinct _)) ∧
      ∀ r, HostEquiv ((geomBraid (c :: w)).genClosure (geomBraid_distinct _))
        ((geomBraid (c :: w)).closeS r) ((geomBraid (c :: w)).closeT r)
        ((geomBraid (w ++ [c])).genClosure (geomBraid_distinct _))
        ((geomBraid (w ++ [c])).closeS (τ r)) ((geomBraid (w ++ [c])).closeT (τ r)) := by
  have hK : 0 < 2 * w.length + 4 := by omega
  have hA : (braidA c w).Distinct := by
    have := distinct_lift c w (t := 0) ⟨le_rfl, zero_le_one⟩
    rw [mixP_zero] at this; exact this
  have hB : (braidB c w).Distinct := by
    have := distinct_lower c w (t := 1) ⟨zero_le_one, le_rfl⟩
    rw [mixP_one] at this; exact distinct_of_relabel τ this
  -- the padded braids
  have d1 : StrandEquiv (geomBraid_distinct (c :: w)) hA := by
    refine strandEquiv_stutter' (geomBraid (c :: w)) (geomBraid_distinct _) (by simp)
      (2 * (c :: w).length) le_rfl 2 (by simp; ring) _ hA (fun p i => ?_) rfl
    show wordPos _ _ _ = wordPos _ _ _
    congr 1
    rw [stutIdx_val]
    simp only [Fin.coe_cast, List.length_cons]
    have := i.isLt
    split_ifs <;> omega
  have d5 : StrandEquiv hB (geomBraid_distinct (w ++ [c])) := by
    refine StrandEquiv.symm (strandEquiv_stutter' (geomBraid (w ++ [c]))
      (geomBraid_distinct _) (by simp) 0 (Nat.zero_le _) 2 (by simp; ring) _ hB (fun p i => ?_) rfl)
    show wordPos _ _ _ = wordPos _ _ _
    congr 1
    rw [stutIdx_val]
    simp only [Fin.coe_cast]
    split_ifs <;> omega
  -- the three families
  have hy0 : ∀ p (j : Fin (2 * w.length + 4 + 1)), ((braidA c w).pos p j).1 ≤ -1 :=
    (braidA c w).pos_fst_le
  have hyB : ∀ p (j : Fin (2 * w.length + 4 + 1)), ((braidB c w).pos (τ p) j).1 ≤ -1 :=
    fun p => (braidB c w).pos_fst_le (τ p)
  have hlv : ∀ r : Fin n, 0 < lvl r := fun r => by linarith [one_le_lvl r]
  have hlvτ : ∀ r : Fin n, 0 < lvl (τ r) := fun r => hlv _
  have h0C : ∀ p, posC c w p 0 = (-lvl p, zc c p) := fun p => C_v0 c w p 0 rfl
  have hlC : ∀ p, posC c w p (Fin.last _) = (-lvl (e₁ p), zc c (e₁ p)) :=
    fun p => C_ve c w p _ (by simp)
  have h0D : ∀ p, posD c w p 0 = (-lvl (τ p), zc c p) := fun p => D_v0 c w p 0 rfl
  have hlD : ∀ p, posD c w p (Fin.last _) = (-lvl (τ (e₁ p)), zc c (e₁ p)) :=
    fun p => D_ve c w p _ (by simp)
  obtain ⟨LC, hLC⟩ := (LevelClosure.edgeSystem hK (xs_strictMono w) (xs_zero w) e₁ h0C hlC
    (posC_fst c w) hlv (by simpa using arcSep_const lvl_injective (zc c) (zc c) 0)
    (by simpa using distinct_lift c w (t := 1) ⟨zero_le_one, le_rfl⟩)).exists_link
  obtain ⟨LD, hLD⟩ := (LevelClosure.edgeSystem hK (xs_strictMono w) (xs_zero w) e₁ h0D hlD
    (posD_fst c w) hlvτ (by simpa using arcSep_swap c 1 ⟨zero_le_one, le_rfl⟩)
    (by simpa using distinct_swap c w (t := 1) ⟨zero_le_one, le_rfl⟩)).exists_link
  have hlB : ∀ p, (braidB c w).pos (τ p) (Fin.last _) = (-lvl (τ (e₁ p)), 0) :=
    fun p => B_v4 c w p _ (by simp)
  have hLB : ((braidB c w).genClosure hB).dedges =
      edgeSet (lS (xs w) (fun p => (braidB c w).pos (τ p)) (fun r => lvl (τ r)) fun _ => 0)
        (lT (xs w) (fun p => (braidB c w).pos (τ p)) (fun r => lvl (τ r)) fun _ => 0) := by
    rw [genClosure_dedges_level _ hB]
    exact (edgeSet_relabel (x := xs w) (P := (braidB c w).pos) (lam := lvl)
      (ζ := fun _ => 0) τ).symm
  have m2 := LevelClosure.mix hK (xs_strictMono w) (xs_zero w) e₁ (braidA c w).pos_zero h0C
    (braidA c w).pos_last hlC hy0 (posC_fst c w) hlv hlv
    (fun t _ => arcSep_const lvl_injective _ _ t) (fun t ht => distinct_lift c w ht)
    (genClosure_dedges_level _ hA) hLC
  have m3 := LevelClosure.mix hK (xs_strictMono w) (xs_zero w) e₁ h0C h0D hlC hlD
    (posC_fst c w) (posD_fst c w) hlv hlvτ (fun t ht => arcSep_swap c t ht)
    (fun t ht => distinct_swap c w ht) hLC hLD
  have m4 := LevelClosure.mix (lam₁ := fun r => lvl (τ r)) (ζ₁ := fun _ => 0) hK
    (xs_strictMono w) (xs_zero w) e₁ h0D (fun p => B_vs c w p 0 (by simp)) hlD hlB
    (posD_fst c w) hyB hlvτ hlvτ
    (fun t _ => arcSep_const (fun r r' h => (crossingSwap c).injective (lvl_injective h)) _ _ t)
    (fun t ht => distinct_lower c w ht) hLD hLB
  refine ⟨(((d1.1.trans _ _ _ m2.1).trans _ _ _ m3.1).trans _ _ _ m4.1).trans _ _ _ d5.1,
    fun r => (d1.2 r).trans (.trans ?_ (d5.2 (τ r)))⟩
  have h := (m2.2 r).trans ((m3.2 r).trans (m4.2 r))
  convert h using 1
  · exact closeS_level _ r
  · exact closeT_level _ r
  · exact closeS_level _ (τ r)
  · exact closeT_level _ (τ r)

/-- **Conjugation: the closure of `c :: w` is Δ-equivalent to the closure of `w ++ [c]`.** -/
theorem deltaEquiv_closureLink_conj :
    DeltaEquiv (closureLink (c :: w)) (closureLink (w ++ [c])) := by
  rw [closureLink_eq_genClosure, closureLink_eq_genClosure]
  exact (conj_genClosure c w).1

end GenBraid

end QOU.MathlibExt.PL
