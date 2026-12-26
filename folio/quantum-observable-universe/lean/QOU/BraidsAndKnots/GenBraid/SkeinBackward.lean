/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.SkeinForward
import BraidKnotOctonion.Topology.PL.Skein.MeetWord

set_option autoImplicit false

/-!
# Every skein triple of braids comes from a skein triple in space

For a braid word `w` and a generator `σ_i` the closures of `w σ_i`, `w σ_i⁻¹` and `w` are a skein triple of
links in space (`SkeinTriple.of_word`). With `SkeinTriple.exists_word`: the skein triples of links in space
are, up to Δ-equivalence, exactly these.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology AngRead Sec QOU.LinkCarrier QOU.BraidKnot GeomBraid

variable {n M : ℕ} {σ : Equiv.Perm (Fin (n + 1))} {d : ℕ → ℝ × ℝ} {D : Fin (n + 1) → ℕ → ℝ × ℝ}

/-- **The start can be moved such that a given letter is read in the last sector.** -/
lemma exists_last (A : AngData M σ d D) (hG : AngRead.Generic M σ D) {w : List (Fin n × Bool)}
    {y : Fin n × Bool} (hw : AngRead.word M σ D = w ++ [y]) :
    ∃ (d' : ℕ → ℝ × ℝ) (R : Fin (n + 1) → ℕ → ℝ × ℝ), AngData M σ d' R ∧ AngRead.Generic M σ R ∧
      (List.range (M - 1)).filterMap (letter (M := M) (σ := σ) (D := R)) = w ∧
      letter (M := M) (σ := σ) (D := R) (M - 1) = some y := by
  have hM := A.three
  -- it is enough that the last sector has a letter
  have key : ∀ R : Fin (n + 1) → ℕ → ℝ × ℝ, AngRead.word M σ R = w ++ [y] →
      (letter (M := M) (σ := σ) (D := R) (M - 1)).isSome →
      (List.range (M - 1)).filterMap (letter (M := M) (σ := σ) (D := R)) = w ∧
        letter (M := M) (σ := σ) (D := R) (M - 1) = some y := by
    intro R hR hs
    obtain ⟨z, hz⟩ := Option.isSome_iff_exists.1 hs
    unfold AngRead.word at hR
    obtain ⟨N, rfl⟩ : ∃ N, M = N + 1 := ⟨M - 1, by omega⟩
    rw [Nat.add_sub_cancel] at hz ⊢
    rw [List.range_succ, List.filterMap_append, List.filterMap_cons, hz] at hR
    obtain ⟨h1, h2⟩ := List.append_inj' hR rfl
    exact ⟨h1, by rw [hz]; exact congrArg some (List.cons.inj h2).1⟩
  have hw' := hw
  unfold AngRead.word at hw'
  obtain ⟨l₁, l₂, e1, -, e2⟩ := List.filterMap_eq_append_iff.1 hw'
  obtain ⟨l₃, j, l₄, rfl, -, hj, h4⟩ := List.filterMap_eq_cons_iff.1 e2
  -- the sector of the letter
  have hlen : j = (l₁ ++ l₃).length := by
    have h5 : (List.range M)[(l₁ ++ l₃).length]? = some j := by
      rw [e1, ← List.append_assoc, List.getElem?_append_right le_rfl]; simp
    obtain ⟨h6, h7⟩ := List.getElem?_eq_some_iff.1 h5
    simpa using h7.symm
  have hjM : j < M := List.mem_range.1 (by rw [e1]; simp)
  by_cases hl : j + 1 = M
  · refine ⟨d, D, A, hG, key D hw ?_⟩
    rw [show M - 1 = j by omega, hj]; rfl
  · have hj1 : j + 1 < M := by omega
    refine ⟨_, _, A.rot hj1, generic_rotV hj1 hG, key _ ?_ ?_⟩
    · have h5 : l₄ = List.range' (j + 1) (M - (j + 1)) := by
        rw [show l₁ ++ (l₃ ++ j :: l₄) = (l₁ ++ l₃ ++ [j]) ++ l₄ by simp] at e1
        have h6 := congrArg (List.drop (j + 1)) e1
        rw [List.drop_left' (by rw [List.length_append, ← hlen]; rfl), List.range_eq_range',
          List.drop_range'] at h6
        simpa using h6.symm
      rw [word_rotV hj1 hG, ← h5, h4, List.nil_append, ← hw, word_split (j := j + 1) (by omega), ← h5, h4,
        List.append_nil]
    · rw [letter_rot hj1 hG (by omega), show AngRead.sh M (j + 1) (M - 1) = j by
        unfold AngRead.sh; rw [if_neg (by omega)]; omega, hj]; rfl

/-- **Every skein triple of braids comes from a skein triple of links in space.** -/
theorem SkeinTriple.of_word (w : List (Fin n × Bool)) (i : Fin n) :
    ∃ P N O : PolygonalLink ℝ (Fin 3 → ℝ), SkeinTriple P N O ∧
      (⟦P⟧ : LinkClass) = closureClass (close (wordBraid (w ++ [(i, true)]))) ∧
      (⟦N⟧ : LinkClass) = closureClass (close (wordBraid (w ++ [(i, false)]))) ∧
      (⟦O⟧ : LinkClass) = closureClass (close (wordBraid w)) := by
  obtain ⟨L, -, -, r⟩ := exists_reads_closureLink (toBraidWord (w ++ [(i, true)]))
  rw [toLetter_toBraidWord] at r
  obtain ⟨M, hM, σ, d, D, hinj, hpos, hdet, hsec, hG, -, hw⟩ := r
  have A₀ : AngData M σ d D := ⟨hM, hpos, hdet, hsec, slabDistinct_of_passInjective M σ d D hpos hinj⟩
  obtain ⟨d, R, A, hG, hw, hy⟩ := exists_last A₀ hG hw
  -- the swap of the last sector
  obtain ⟨t, s, hS⟩ : ∃ t s, Swaps M σ R (M - 1) t s := by
    by_contra h
    unfold AngRead.letter at hy; rw [dif_neg h] at hy; exact Option.some_ne_none _ hy.symm
  have hy' := hy
  rw [letter_of_swaps hG (by omega) hS] at hy'
  obtain ⟨hr, hO⟩ := Prod.mk.inj (Option.some.inj hy')
  obtain ⟨m0, m1⟩ := meet_mem hS
  obtain ⟨τ, hτ⟩ : ∃ τ, τ = mt (hp R (M - 1)) (hpN M σ R (M - 1)) (t, s) := ⟨_, rfl⟩
  rw [← hτ] at m0 m1
  -- the data at the crossing
  have A₁ := A.meet m0 m1
  have hT₁ := thin_meetD hM hG hS hτ
  have hX₁ := meets_meetD hM hS hτ hO
  obtain ⟨μ₀, μ0, μ1, h₁⟩ := straight_meetD A m0 m1 s
  obtain ⟨κ₀, κ0, κ1, h₂⟩ := straight_meetD A m0 m1 t
  obtain ⟨τ', m, S, a, b, c, e, μ, κ, ν, P, N, O, h0, -, hT, T⟩ := hX₁.exists_tied A₁ hT₁.inj μ0 μ1 κ0 κ1 h₁ h₂
  obtain ⟨ρ, hρ, H⟩ := Metric.eventually_nhds_iff.1 (eventually_midWord A hG hT₁ hX₁ h0 hT)
  obtain ⟨x, l, i', hx, hl, hi', cP, cN, cO⟩ := T.exists_words hT hρ
  have e₁ := H ((dist_pi_lt_iff hρ).2 fun v => by rw [Real.dist_eq]; exact hx v) l hl
  rw [hw] at e₁
  -- the place of the letter
  have e₂ : i' = i := by
    rw [← hr]
    refine Fin.ext (hi'.trans ?_)
    have k := rk_near hG (show M - 1 < M by omega) 1 (A := hp R (M - 1)) (B := hpN M σ R (M - 1))
      (fun _ _ h => h) (fun _ _ h => h) (p := t) (q := s) hS
    refine Eq.trans ?_ k
    unfold rk
    rw [← Finset.card_map σ.toEmbedding]
    congr 1; ext r'
    obtain ⟨r, rfl⟩ := σ.surjective r'
    simp only [Finset.mem_map_equiv, Finset.mem_filter, Finset.mem_univ, true_and, Equiv.symm_apply_apply]
    have e3 : ∀ q, (Sec.pt (hp R (M - 1)) (hpN M σ R (M - 1)) q (mt (hp R (M - 1)) (hpN M σ R (M - 1)) (t, s))) =
        meetD M τ σ R q 0 := fun q => by
      rw [meetD_zero, ← hτ]
      unfold Sec.pt hp hpN angDataNext
      rw [if_neg (by omega)]
    rw [e3, e3, slim_zero, slim_zero, hX₁.tie]
  rw [e₁, e₂] at cP cN
  rw [e₁] at cO
  obtain ⟨B, hB⟩ := T.other
  obtain ⟨C, hC⟩ := T.smooth
  have q : ∀ {A B : PolygonalLink ℝ (Fin 3 → ℝ)}, DeltaEquiv A B → (⟦A⟧ : LinkClass) = ⟦B⟧ :=
    fun h => Quotient.sound h
  refine ⟨P, N, O, ⟨_, _, _, _, _, _, _, _, _, T.held.tri⟩, ?_, ?_, ?_⟩
  · rw [q (T.sub.good T.held.braided).deltaEquiv, T.ang.class_eq cP]
  · rw [q hB, B.class_eq cN]
  · rw [q hC, C.class_eq cO]

end QOU.MathlibExt.PL
