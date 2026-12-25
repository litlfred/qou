/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.Braiding.BridgeExistsGen
import QOU.BraidsAndKnots.GenBraid.WordPiece

set_option autoImplicit false

/-!
# Alexander's theorem for braid words

**Every polygonal link is Δ-equivalent to the closure of a braid word**
(`exists_closureLink`).

A polygonal link is Δ-equivalent to the closure of a generic braid (`Bridge.exists_genClosure`),
and that closure to a list of configurations in which the strands move one at a time
(`GenBraid.exists_moveList`). Project the configurations to `φ_ε(y, z) = y + ε z` for a small `ε`
at which every configuration of the list is level: each pair of strands of each configuration
rules out at most one `ε`, and there are finitely many, so one of the values `1 / (4 (i + 1))`
is left (`exists_level`). Then read the list from the left (`read_list`): the part read so far
is the skewed picture of a braid word ending at the standard configuration of the next
configuration, and each straight piece is read by `GenBraid.read_piece`, which adds a letter
at each crossing of the projection. At the end the configuration is the standard one of the
permutation of the braid, so the list is the skewed picture of a word; shrinking `ε` to `0`
gives the picture of the word itself, whose closure is the closure of the word
(`GenBraid.leq_Wl_zero`, `GenBraid.cl_Wl_zero`).

## What is a THEOREM here

* `GenBraid.exists_level` — a small `ε` at which a finite list of configurations is level.
* `GenBraid.read_list` — reading a configuration list as a braid word.
* `GenBraid.genClosure_word` — the closure of a generic braid is Δ-equivalent to the closure
  of a braid word.
* `exists_closureLink` — **every polygonal link is Δ-equivalent to the closure of a braid
  word.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open QOU.BraidKnot QOU.Knot.BraidClosure

namespace GenBraid

variable {n : ℕ}

/-- **A small `ε` at which a finite list of configurations is level.** -/
theorem exists_level (l : List (Cfg n)) (hinj : ∀ X ∈ l, Function.Injective X) :
    ∃ ε : ℝ, |ε| ≤ 1 / 2 ∧ ∀ X ∈ l, Level ε X := by
  let E : Finset ℝ := (Finset.univ : Finset (Fin l.length × Fin n × Fin n)).image fun t =>
    -(l.get t.1 t.2.1 - l.get t.1 t.2.2).1 / (l.get t.1 t.2.1 - l.get t.1 t.2.2).2
  let f : ℕ → ℝ := fun i => 1 / (4 * ((i : ℝ) + 1))
  have hf : Function.Injective f := by
    intro i j h
    simp only [f] at h
    rw [div_eq_div_iff (by positivity) (by positivity), one_mul, one_mul] at h
    have : (i : ℝ) = j := by linarith
    exact_mod_cast this
  have hS : ((Finset.range (E.card + 1)).image f).card = E.card + 1 := by
    rw [Finset.card_image_of_injective _ hf, Finset.card_range]
  obtain ⟨ε, hεS, hεE⟩ := Finset.exists_mem_notMem_of_card_lt_card
    (s := E) (t := (Finset.range (E.card + 1)).image f) (by rw [hS]; omega)
  obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hεS
  have hi : (0 : ℝ) ≤ i := Nat.cast_nonneg i
  refine ⟨f i, ?_, ?_⟩
  · simp only [f]
    rw [abs_of_pos (by positivity), div_le_iff₀ (by positivity)]
    linarith
  · intro X hX p q he
    by_contra hpq
    obtain ⟨j, rfl⟩ := List.get_of_mem hX
    simp only [phi] at he
    by_cases hz : (l.get j p - l.get j q).2 = 0
    · apply hpq
      refine hinj _ hX (Prod.ext ?_ ?_)
      · simp only [Prod.snd_sub] at hz
        rw [sub_eq_zero.1 hz] at he; linarith
      · simp only [Prod.snd_sub] at hz; linarith
    · apply hεE
      refine Finset.mem_image.2 ⟨(j, p, q), Finset.mem_univ _, ?_⟩
      show -(l.get j p - l.get j q).1 / (l.get j p - l.get j q).2 = f i
      rw [div_eq_iff hz]
      simp only [Prod.fst_sub, Prod.snd_sub]
      linear_combination (-1 : ℝ) * he

/-- **Reading a configuration list as a braid word.** -/
theorem read_list {ε : ℝ} (hε : |ε| ≤ 1 / 2) {σ : Equiv.Perm (Fin n)} :
    ∀ (rest : List (Cfg n)) (w : BraidWord n) (C : Cfg n), Adm σ (Wl ε w ++ C :: rest) →
      ⇑(GeomBraid.endPerm w) = rkF ε C → (∀ X ∈ C :: rest, Level ε X) →
      (C :: rest).IsChain Move →
      ∃ w' : BraidWord n, LEq σ (Wl ε w ++ C :: rest) (Wl ε w') ∧ GeomBraid.endPerm w' = σ
  | [], w, C, h, hw, _, _ => by
    have hC : C = stdCfg σ := by have := h.last; simpa using this
    subst hC
    have hσ : GeomBraid.endPerm w = σ := Equiv.ext fun p => by
      have := congrFun hw p; rw [this, rkF_std]
    refine ⟨w, ?_, hσ⟩
    have e : Wl ε w = WlI ε w ++ [stdCfg σ] := by rw [Wl_eq, hσ]
    rw [e] at h ⊢
    simp only [List.append_assoc, List.singleton_append] at h ⊢
    exact leq_unstut (pre := WlI ε w) (suf := []) h
  | C' :: rest, w, C, h, hw, hl, hm => by
    have hm' := List.isChain_cons_cons.1 hm
    obtain ⟨w1, e1, hw1⟩ := read_piece hε (hl C' (by simp)) rest _ C w rfl (hl C (by simp))
      hm'.1 hw h
    obtain ⟨w2, e2, hw2⟩ := read_list hε rest w1 C' e1.right hw1
      (fun X hX => hl X (List.mem_cons_of_mem _ hX)) hm'.2
    exact ⟨w2, e1.trans e2, hw2⟩

lemma cl_Wl_zero' {σ : Equiv.Perm (Fin n)} (w : BraidWord n) (hσ : GeomBraid.endPerm w = σ)
    (h : Adm σ (Wl 0 w)) : DeltaEquiv (cl σ (Wl 0 w) h) (GeomBraid.closureLink w) := by
  subst hσ; exact cl_Wl_zero w h

lemma leq_Wl_zero' {ε : ℝ} (hε : |ε| ≤ 1 / 2) {σ : Equiv.Perm (Fin n)} (w : BraidWord n)
    (hσ : GeomBraid.endPerm w = σ) : LEq σ (Wl ε w) (Wl 0 w) := by
  subst hσ; exact leq_Wl_zero hε w

/-- **The closure of a generic braid is Δ-equivalent to the closure of a braid word.** -/
theorem genClosure_word {K : ℕ} (B : GenBraid n K) (hB : B.Distinct) :
    ∃ w : BraidWord n, DeltaEquiv (B.genClosure hB) (GeomBraid.closureLink w) := by
  obtain ⟨l, h, e0, hm⟩ := exists_moveList B hB
  obtain ⟨ε, hε, hlev⟩ := exists_level l fun X hX => h.inj hX
  obtain ⟨C0, rest, rfl⟩ : ∃ C0 rest, l = C0 :: rest := by
    rcases l with _ | ⟨C0, rest⟩
    · exact absurd rfl h.ne_nil
    · exact ⟨C0, rest, rfl⟩
  have hC0 : C0 = stdCfg 1 := by have := h.head; simpa using this
  subst hC0
  have hW0 : Wl ε ([] : BraidWord n) = [stdCfg 1] := by
    rw [Wl_eq]; simp [WlI, GeomBraid.endPerm, GeomBraid.prefixPerm]
  have e1 := leq_stut (pre := []) (A := stdCfg 1) (suf := rest) h
  have h1 : Adm B.perm (Wl ε [] ++ stdCfg 1 :: rest) := by rw [hW0]; exact e1.right
  have hw : ⇑(GeomBraid.endPerm ([] : BraidWord n)) = rkF ε (stdCfg 1) := by
    rw [rkF_std]; rfl
  obtain ⟨w, e2, hσ⟩ := read_list hε rest [] (stdCfg 1) h1 hw hlev hm
  rw [hW0] at e2
  obtain ⟨ha, hb, d⟩ := e1.trans (e2.trans (leq_Wl_zero' hε w hσ))
  exact ⟨w, e0.trans _ _ _ (d.trans _ _ _ (cl_Wl_zero' w hσ hb))⟩

end GenBraid

/-- **Alexander's theorem: every polygonal link is Δ-equivalent to the closure of a braid
word.** -/
theorem exists_closureLink (L : PolygonalLink ℝ (Fin 3 → ℝ)) :
    ∃ (n : ℕ) (w : BraidWord n), DeltaEquiv L (GeomBraid.closureLink w) := by
  obtain ⟨n, K, B, hB, e⟩ := Bridge.exists_genClosure L
  obtain ⟨w, e'⟩ := GenBraid.genClosure_word B hB
  exact ⟨n, w, e.trans _ _ _ e'⟩

end QOU.MathlibExt.PL
