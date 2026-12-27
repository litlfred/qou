/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLRefineStraight
import QOU.Transcendental.BraidKnotOctonion.PLSubsegmentImage

/-!
# Cutting one edge at increasing parameters (issue #8902, step 3e)

Step 3e of `docs/audits/2026-12-27-pl-isotopy-to-delta-plan.md`. The word that cuts the closing edge
`[lineMap a b s₀, b]` of a polygon at increasing parameters `s₀ < c₁ < … < c_m < 1` inserts the points
`lineMap a b cⱼ` in order. Each insertion lands strictly inside the current closing edge, so the word
is valid; and each piece it cuts off is `[lineMap a b cⱼ, lineMap a b cⱼ₊₁]`, so the word keeps a map
straight as soon as that map is straight on those pieces.

## What is a THEOREM here

* `Polygon.refine_append`, `Polygon.refineValid_append` — refining and validity for a concatenated word;
* `Polygon.cutEdge_refineValid`, `Polygon.cutEdge_straightValid` — the two conditions for the cutting
  word (the second followed by any straight-valid word), with the closing edge it leaves
  (`cutEdge_v_last`, `cutEdge_v_zero`).
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

namespace Polygon

theorem refine_append : ∀ (w₁ w₂ : List (Option E)) (P : Polygon ℝ E),
    refine (w₁ ++ w₂) P = refine w₂ (refine w₁ P)
  | [], _, _ => rfl
  | none :: w₁, w₂, P => refine_append w₁ w₂ P.rotate
  | some _ :: w₁, w₂, _ => refine_append w₁ w₂ _

theorem refineValid_append : ∀ (w₁ w₂ : List (Option E)) (P : Polygon ℝ E),
    RefineValid (w₁ ++ w₂) P ↔ RefineValid w₁ P ∧ RefineValid w₂ (refine w₁ P)
  | [], _, _ => by simp [RefineValid, refine]
  | none :: w₁, w₂, P => refineValid_append w₁ w₂ P.rotate
  | some _ :: w₁, w₂, _ => by
    simp only [List.cons_append, RefineValid, refine, refineValid_append w₁ w₂, and_assoc]

/-- The word that inserts `lineMap a b c` for each `c` of the list, in order. -/
noncomputable def cutWord (a b : E) (cs : List ℝ) : List (Option E) :=
  cs.map fun c => some (AffineMap.lineMap a b c)

theorem cutEdge_v_zero (a b : E) : ∀ (cs : List ℝ) (P : Polygon ℝ E),
    (refine (cutWord a b cs) P).v 0 = P.v 0
  | [], _ => rfl
  | c :: cs, P => by
    rw [cutWord, List.map_cons, refine, ← cutWord, cutEdge_v_zero a b cs]
    exact P.subdivideLast_v_castSucc _ 0

theorem cutEdge_v_last (a b : E) : ∀ (c : ℝ) (cs : List ℝ) (P : Polygon ℝ E),
    (refine (cutWord a b (c :: cs)) P).v (Fin.last _) =
      AffineMap.lineMap a b ((c :: cs).getLast (List.cons_ne_nil _ _))
  | c, [], P => P.subdivideLast_v_last _
  | c, d :: cs, P => by
    rw [cutWord, List.map_cons, refine, ← cutWord, cutEdge_v_last a b d cs]
    rfl

/-- **The cutting word is valid**: the closing edge is `[lineMap a b s₀, b]`, and the
parameters increase strictly from `s₀` and stay below `1`. -/
theorem cutEdge_refineValid {a b : E} : ∀ (s₀ : ℝ) (cs : List ℝ) (P : Polygon ℝ E),
    P.v (Fin.last P.n) = AffineMap.lineMap a b s₀ → P.v 0 = b →
    (s₀ :: cs).Pairwise (· < ·) → (∀ c ∈ cs, c < 1) → RefineValid (cutWord a b cs) P
  | _, [], _, _, _, _, _ => trivial
  | s₀, c :: cs, P, hl, h0, hs, h1 => by
    rw [cutWord, List.map_cons, RefineValid, ← cutWord]
    have hsc : s₀ < c := List.rel_of_pairwise_cons hs List.mem_cons_self
    have hc1 : c < 1 := h1 c List.mem_cons_self
    refine ⟨?_, cutEdge_refineValid c cs _ (P.subdivideLast_v_last _)
      (by rw [show (0 : Fin ((P.subdivideLast _).n + 1)) = (0 : Fin (P.n + 1)).castSucc from rfl,
        P.subdivideLast_v_castSucc]; exact h0)
      (List.pairwise_cons.1 hs).2 fun d hd => h1 d (List.mem_cons_of_mem _ hd)⟩
    rw [hl, h0]
    -- `lineMap a b c` is strictly between `lineMap a b s₀` and `lineMap a b 1 = b`
    have key : AffineMap.lineMap a b c =
        AffineMap.lineMap (AffineMap.lineMap a b s₀) b ((c - s₀) / (1 - s₀)) := by
      have h := lineMap_lineMap_rescale a b (s₁ := s₀) (s₂ := 1) (by linarith) c
      rw [AffineMap.lineMap_apply_one] at h
      exact h.symm
    rw [key]
    refine ⟨1 - (c - s₀) / (1 - s₀), (c - s₀) / (1 - s₀), ?_, ?_, by ring, ?_⟩
    · rw [sub_pos, div_lt_one (by linarith)]; linarith
    · exact div_pos (by linarith) (by linarith)
    · exact (AffineMap.lineMap_apply_module _ _ _).symm

/-- **The cutting word keeps `g` straight**, followed by any word `w` that does, when `g` is straight
on each piece `[lineMap a b x, lineMap a b y]` for consecutive `x, y` of `s₀ :: cs`. -/
theorem cutEdge_straightValid (g : E → F) (a b : E) (w : List (Option E)) :
    ∀ (s₀ : ℝ) (cs : List ℝ) (P : Polygon ℝ E),
    P.v (Fin.last P.n) = AffineMap.lineMap a b s₀ →
    (s₀ :: cs).IsChain (fun x y => SegStraight g (AffineMap.lineMap a b x) (AffineMap.lineMap a b y)) →
    StraightValid g w (refine (cutWord a b cs) P) → StraightValid g (cutWord a b cs ++ w) P
  | _, [], _, _, _, hw => hw
  | s₀, c :: cs, P, hl, hch, hw => by
    rw [cutWord, List.map_cons, List.cons_append, StraightValid, ← cutWord]
    rw [List.isChain_cons_cons] at hch
    refine ⟨hl ▸ hch.1, cutEdge_straightValid g a b w c cs _ (P.subdivideLast_v_last _) hch.2 ?_⟩
    simpa [cutWord, refine] using hw

end Polygon

end QOU.MathlibExt.PL
