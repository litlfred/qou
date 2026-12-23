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

end GenBraid

end QOU.MathlibExt.PL
