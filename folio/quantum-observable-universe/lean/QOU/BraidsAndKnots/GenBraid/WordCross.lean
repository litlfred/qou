/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.WordStep

set_option autoImplicit false

/-!
# Reading a piece with one crossing

The part of a configuration list already read is a skewed word picture ending at the standard
configuration `S(C)` of the next configuration `C`. Suppose that from `C` through `M` to `N`
exactly two strands `a` and `b` exchange their order in the projection `φ`: `a` above `b` at
`C`, tied with `b` at `M` (at distinct heights), below `b` at `N`, and every other pair in the
same order throughout. Then `a` and `b` are neighbours, with ranks `r` and `r + 1` in `C`, and
`C, M, N` can be replaced by the skewed middle of the crossing `c` on the positions `r, r + 1`,
followed by `S(N)` (`leq_cross`). The crossing is positive when `a` is the higher strand at the
tie, and the ranks of `N` are those of `C` exchanged by `c`.

## Why the strands never meet

The move is a straight-line isotopy of the window `S(C), C, M, N, N` onto
`S(C), S(C), mid, S(N), N`, followed by dropping the repeat. A pair in the same order
throughout is kept apart by the projection `φ` on every piece, since the standard
configurations and the skewed middle keep its order. The crossing pair is kept apart on the
piece `C → M` by `φ + λ τ z` and on the piece `M → N` by `-φ + λ τ z`, where `τ = ±1` is the
sign of the crossing and `λ > 0` is small: at the tie `M` the projection vanishes and `λ τ z`
is positive, at `C` and `N` the projection wins, at the standard configurations the difference
of the two strands is `(±1, 0)`, and at the skewed middle it is `2 τ (-ε, 1)`, which gives `2 λ`.

## What is a THEOREM here

* `GenBraid.leq_cross` — **reading a piece with one crossing.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl mid)
open QOU.BraidKnot QOU.Knot.BraidClosure

namespace GenBraid

variable {n : ℕ}

lemma abs_sg (c : BraidCrossing n) : |GeomBraid.sg c| = 1 := by
  rcases sg_cases c with h | h <;> rw [h] <;> norm_num

lemma mul_sg_ge {t : ℝ} (ht : 0 < t) (c : BraidCrossing n) (z : ℝ) :
    -(t * |z|) ≤ t * (GeomBraid.sg c * z) := by
  have h1 := neg_abs_le (GeomBraid.sg c * z)
  rw [abs_mul, abs_sg, one_mul] at h1
  have h2 := mul_le_mul_of_nonneg_left h1 ht.le
  rw [mul_neg] at h2
  exact h2

/-- **Reading a piece with one crossing.** -/
theorem leq_cross {ε : ℝ} (hε : |ε| ≤ 1 / 2) {σ : Equiv.Perm (Fin n)}
    {pre tail : List (Cfg n)} {C M N : Cfg n} {a b : Fin n} (hC : Level ε C) (hN : Level ε N)
    (hCab : phi ε (C b) < phi ε (C a)) (hMab : phi ε (M a) = phi ε (M b)) (hMne : M a ≠ M b)
    (hNab : phi ε (N a) < phi ε (N b))
    (hMo : ∀ p q, ¬ (p = a ∧ q = b) → ¬ (p = b ∧ q = a) →
      phi ε (C q) < phi ε (C p) → phi ε (M q) < phi ε (M p))
    (hNo : ∀ p q, ¬ (p = a ∧ q = b) → ¬ (p = b ∧ q = a) →
      (phi ε (C p) < phi ε (C q) ↔ phi ε (N p) < phi ε (N q)))
    (h : Adm σ (pre ++ sCfg ε C :: C :: M :: N :: N :: tail)) :
    ∃ c : BraidCrossing n, rkF ε N = crossingSwap c ∘ rkF ε C ∧
      LEq σ (pre ++ sCfg ε C :: C :: M :: N :: N :: tail)
        (pre ++ sCfg ε C :: (fun p => skw ε (mid c (rkF ε C p))) :: sCfg ε N :: N :: tail) := by
  obtain ⟨hb1, ha1, hb2, hr⟩ := rk_swap hC hN hCab hNab hNo
  have hlt : rk ε C a < n - 1 := by have := rk_lt ε C b; omega
  -- the letter: its generator is the rank of `a`, its sign the sign of the tie
  obtain ⟨c, hcg, hcs⟩ : ∃ c : BraidCrossing n, c.gen.val = rk ε C a ∧
      0 < GeomBraid.sg c * ((M a).2 - (M b).2) := by
    have hz : (M a).2 ≠ (M b).2 := by
      intro hz; apply hMne; refine Prod.ext ?_ hz
      simp only [phi] at hMab; rw [hz] at hMab; linarith
    by_cases hp : (M b).2 < (M a).2
    · refine ⟨⟨⟨rk ε C a, hlt⟩, true⟩, rfl, ?_⟩
      unfold GeomBraid.sg
      split_ifs <;> first | linarith | (exfalso; assumption) | simp_all
    · refine ⟨⟨⟨rk ε C a, hlt⟩, false⟩, rfl, ?_⟩
      have : (M a).2 < (M b).2 := lt_of_le_of_ne (not_lt.1 hp) hz
      unfold GeomBraid.sg
      split_ifs <;> first | linarith | (exfalso; assumption) | simp_all
  have hlo : loIdx c.gen = rkF ε C a := Fin.ext hcg
  have hhi : hiIdx c.gen = rkF ε C b := Fin.ext (by show c.gen.val + 1 = rk ε C b; omega)
  -- the ranks of `N`
  have hrk : rkF ε N = crossingSwap c ∘ rkF ε C := by
    funext p
    simp only [Function.comp]
    by_cases hpa : p = a
    · rw [hpa, ← hlo, GeomBraid.swap_lo]
      exact Fin.ext (by show rk ε N a = c.gen.val + 1; omega)
    · by_cases hpb : p = b
      · rw [hpb, ← hhi, GeomBraid.swap_hi]
        exact Fin.ext (by show rk ε N b = c.gen.val; omega)
      · rw [GeomBraid.swap_other c (fun e => hpa (rkF_injective hC (e.trans hlo)))
          (fun e => hpb (rkF_injective hC (e.trans hhi)))]
        exact Fin.ext (hr p hpa hpb)
  -- the skewed middle keeps every order but that of the crossing pair
  have hMst : ∀ p q, phi ε (C q) < phi ε (C p) → ¬ (p = a ∧ q = b) →
      phi ε (skw ε (mid c (rkF ε C q))) < phi ε (skw ε (mid c (rkF ε C p))) := by
    intro p q hpq hab
    rw [phi_skw, phi_skw]
    exact mid_fst_lt c (Fin.lt_def.2 (rk_lt_rk hpq)) fun ⟨h1, h2⟩ =>
      hab ⟨rkF_injective hC (h1.trans hlo), rkF_injective hC (h2.trans hhi)⟩
  -- the differences of the crossing pair
  have hDst : ∀ α β : ℝ,
      lin α β (skw ε (mid c (rkF ε C a)) - skw ε (mid c (rkF ε C b))) =
        α * (-2 * ε * GeomBraid.sg c) + β * (2 * GeomBraid.sg c) := by
    intro α β
    rw [← hlo, ← hhi, GeomBraid.mid_lo, GeomBraid.mid_hi]
    simp only [lin, skw, Prod.fst_sub, Prod.snd_sub]; ring
  have hDS : ∀ α β : ℝ, lin α β (sCfg ε C a - sCfg ε C b) = α := by
    intro α β
    simp only [lin, Prod.snd_sub, sCfg_snd, sub_zero, mul_zero, add_zero]
    rw [sCfg_sub_fst, hb1]; push_cast; ring
  have hDSN : ∀ α β : ℝ, lin α β (sCfg ε N a - sCfg ε N b) = -α := by
    intro α β
    simp only [lin, Prod.snd_sub, sCfg_snd, sub_zero, mul_zero, add_zero]
    rw [sCfg_sub_fst, ha1, hb2]; push_cast; ring
  obtain ⟨t, ht0, htC, htN⟩ := exists_small (phi ε (C a) - phi ε (C b))
    (phi ε (N b) - phi ε (N a)) ((C a).2 - (C b).2) ((N a).2 - (N b).2)
    (by linarith) (by linarith)
  have bC := mul_sg_ge ht0 c ((C a).2 - (C b).2)
  have bN := mul_sg_ge ht0 c ((N a).2 - (N b).2)
  have bM := mul_pos ht0 hcs
  have hsq := GeomBraid.sg_sq c
  -- the crossing pair on the two middle pieces
  have sep2 : Sep4C C M (sCfg ε C) (fun p => skw ε (mid c (rkF ε C p))) a b := by
    refine ⟨1, ε + t * GeomBraid.sg c, ?_, ?_, ?_, ?_⟩
    · have e : lin 1 (ε + t * GeomBraid.sg c) (C a - C b) =
          (phi ε (C a) - phi ε (C b)) + t * (GeomBraid.sg c * ((C a).2 - (C b).2)) := by
        simp only [lin, phi, Prod.fst_sub, Prod.snd_sub]; ring
      rw [e]; linarith
    · have e : lin 1 (ε + t * GeomBraid.sg c) (M a - M b) =
          (phi ε (M a) - phi ε (M b)) + t * (GeomBraid.sg c * ((M a).2 - (M b).2)) := by
        simp only [lin, phi, Prod.fst_sub, Prod.snd_sub]; ring
      rw [e, hMab, sub_self, zero_add]; exact bM
    · rw [hDS]; exact one_pos
    · show 0 < lin 1 (ε + t * GeomBraid.sg c)
        (skw ε (mid c (rkF ε C a)) - skw ε (mid c (rkF ε C b)))
      rw [hDst]
      have e : 1 * (-2 * ε * GeomBraid.sg c) + (ε + t * GeomBraid.sg c) * (2 * GeomBraid.sg c) =
          2 * t * (GeomBraid.sg c * GeomBraid.sg c) := by ring
      rw [e, hsq]; linarith
  have sep3 : Sep4C M N (fun p => skw ε (mid c (rkF ε C p))) (sCfg ε N) a b := by
    refine ⟨-1, -ε + t * GeomBraid.sg c, ?_, ?_, ?_, ?_⟩
    · have e : lin (-1) (-ε + t * GeomBraid.sg c) (M a - M b) =
          -(phi ε (M a) - phi ε (M b)) + t * (GeomBraid.sg c * ((M a).2 - (M b).2)) := by
        simp only [lin, phi, Prod.fst_sub, Prod.snd_sub]; ring
      rw [e, hMab, sub_self, neg_zero, zero_add]; exact bM
    · have e : lin (-1) (-ε + t * GeomBraid.sg c) (N a - N b) =
          (phi ε (N b) - phi ε (N a)) + t * (GeomBraid.sg c * ((N a).2 - (N b).2)) := by
        simp only [lin, phi, Prod.fst_sub, Prod.snd_sub]; ring
      rw [e]; linarith
    · show 0 < lin (-1) (-ε + t * GeomBraid.sg c)
        (skw ε (mid c (rkF ε C a)) - skw ε (mid c (rkF ε C b)))
      rw [hDst]
      have e : -1 * (-2 * ε * GeomBraid.sg c) +
          (-ε + t * GeomBraid.sg c) * (2 * GeomBraid.sg c) =
          2 * t * (GeomBraid.sg c * GeomBraid.sg c) := by ring
      rw [e, hsq]; linarith
    · rw [hDSN]; norm_num
  -- every pair on the two middle pieces
  have gen2 : ∀ p q, p ≠ q →
      Sep4C C M (sCfg ε C) (fun p => skw ε (mid c (rkF ε C p))) p q :=
    sep4C_of_level hC fun p q hpq => by
      by_cases hab : p = a ∧ q = b
      · rw [hab.1, hab.2]; exact sep2
      · have hba : ¬ (p = b ∧ q = a) := fun ⟨h1, h2⟩ => by rw [h1, h2] at hpq; linarith
        exact sep4C_phi hpq (hMo p q hab hba hpq) (sCfg_phi_lt hC hpq) (hMst p q hpq hab)
  have gen3 : ∀ p q, p ≠ q →
      Sep4C M N (fun p => skw ε (mid c (rkF ε C p))) (sCfg ε N) p q :=
    sep4C_of_level hC fun p q hpq => by
      by_cases hab : p = a ∧ q = b
      · rw [hab.1, hab.2]; exact sep3
      · have hba : ¬ (p = b ∧ q = a) := fun ⟨h1, h2⟩ => by rw [h1, h2] at hpq; linarith
        have hNq : phi ε (N q) < phi ε (N p) :=
          (hNo q p (fun ⟨h1, h2⟩ => hba ⟨h2, h1⟩) (fun ⟨h1, h2⟩ => hab ⟨h2, h1⟩)).1 hpq
        exact sep4C_phi (hMo p q hab hba hpq) hNq (hMst p q hpq hab) (sCfg_phi_lt hN hNq)
  have hlow : ∀ X ∈ [sCfg ε C, fun p => skw ε (mid c (rkF ε C p)), sCfg ε N], ∀ p,
      (X p).1 ≤ -1 := by
    simp only [List.mem_cons, List.mem_nil_iff, or_false]
    rintro X (rfl | rfl | rfl) p
    · exact sCfg_low ε C p
    · exact skw_mid_low hε c _
    · exact sCfg_low ε N p
  have e1 := leq_window (pre := pre) (A := sCfg ε C) (m := [C, M, N])
    (m' := [sCfg ε C, fun p => skw ε (mid c (rkF ε C p)), sCfg ε N]) (Z := N) (suf := tail)
    rfl h hlow (fun s hs => by
      simp only [lerpL, List.zipWith_cons_cons, List.zipWith_nil_right, List.cons_append,
        List.nil_append]
      simp only [List.isChain_cons_cons, List.isChain_singleton, and_true]
      refine ⟨?_, pieceOK_lerp gen2 hs, pieceOK_lerp gen3 hs, ?_⟩
      · have := pieceOK_lerp (X := sCfg ε C) (Y := C) (X' := sCfg ε C) (Y' := sCfg ε C)
          (sep4C_of_level hC fun p q hpq => sep4C_phi (sCfg_phi_lt hC hpq) hpq
            (sCfg_phi_lt hC hpq) (sCfg_phi_lt hC hpq)) hs
        rwa [lerp_fix] at this
      · have := pieceOK_lerp (X := N) (Y := N) (X' := sCfg ε N) (Y' := N)
          (sep4C_of_level hN fun p q hpq => sep4C_phi hpq hpq (sCfg_phi_lt hN hpq) hpq) hs
        rwa [lerp_fix] at this)
  exact ⟨c, hrk, e1.trans (leq_unstut e1.right)⟩

end GenBraid

end QOU.MathlibExt.PL
