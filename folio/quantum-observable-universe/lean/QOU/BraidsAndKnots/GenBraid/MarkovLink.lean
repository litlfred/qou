/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.BraidLink
import QOU.BraidsAndKnots.GenBraid.ConjMoves
import QOU.BraidsAndKnots.GenBraid.StabIdent

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Markov-equivalent braids close to Δ-equivalent links

`GeomBraid.braidLink m` sends a braid on `m + 1` strands to the Δ-class of its closure
(`QOU/BraidsAndKnots/GenBraid/BraidLink.lean`). It is constant on Markov classes, so it descends
to `QOU.LinkCarrier.BraidClosure` (`GeomBraid.closureClass`):

* **conjugation.** Moving the first crossing of a word to its end does not change the class of the
  closure (`GenBraid.deltaEquiv_closureLink_conj`), so neither does moving a whole prefix
  (`GeomBraid.deltaEquiv_closureLink_rotate`). So `braidLink (x * y) = braidLink (y * x)`, and
  `g b g⁻¹` has the class of `(b g⁻¹) g = b`;
* **stabilisation.** `stab m b * σ_m^±` is represented by `inclW w ++ [σ_m^±]` when `w` represents
  `b`, and the closure of that word is Δ-equivalent to the closure of `w`
  (`GenBraid.deltaEquiv_closureLink_stabW`).

## What is a THEOREM here

* `GeomBraid.deltaEquiv_closureLink_rotate` — the closures of `u ++ v` and `v ++ u`.
* `GeomBraid.braidLink_mul_comm` — `braidLink (x * y) = braidLink (y * x)`.
* `GeomBraid.braidLink_stab` — `braidLink (stab m b * σ_m^±) = braidLink b`.
* `GeomBraid.closureClass` — **the link class of a Markov class of braids.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure FreeGroup QOU.LinkCarrier

/-- **Rotating a word does not change the class of its closure.** -/
theorem deltaEquiv_closureLink_rotate {n : ℕ} (u v : BraidWord n) :
    DeltaEquiv (closureLink (u ++ v)) (closureLink (v ++ u)) := by
  induction u generalizing v with
  | nil => simp only [List.nil_append, List.append_nil]; exact Relation.EqvGen.refl _
  | cons c u ih =>
    have h1 := GenBraid.deltaEquiv_closureLink_conj c (u ++ v)
    have h2 := ih (v ++ [c])
    simp only [List.cons_append, List.append_assoc] at h1 h2 ⊢
    exact h1.trans _ _ _ h2

variable {m : ℕ}

lemma toBraidWord_append (L L' : List (Fin m × Bool)) :
    toBraidWord (L ++ L') = toBraidWord L ++ toBraidWord L' := by simp [toBraidWord]

lemma mk_toWord_mk (g : FreeGroup (Fin m)) :
    (QuotientGroup.mk g : Braid m) = QuotientGroup.mk (mk g.toWord) := by rw [mk_toWord]

/-- **`braidLink` is a class function.** -/
theorem braidLink_mul_comm (x y : Braid m) : braidLink m (x * y) = braidLink m (y * x) := by
  obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective x
  obtain ⟨h, rfl⟩ := QuotientGroup.mk_surjective y
  rw [← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul, ← mk_toWord (x := g), ← mk_toWord (x := h),
    mul_mk, mul_mk, braidLink_mk, braidLink_mk, toBraidWord_append, toBraidWord_append]
  exact Quotient.sound (deltaEquiv_closureLink_rotate _ _)

theorem braidLink_conj (g b : Braid m) : braidLink m (g * b * g⁻¹) = braidLink m b := by
  rw [mul_assoc, braidLink_mul_comm, inv_mul_cancel_right]

/-- Stabilisation on words: `stab` adds a strand that no crossing uses. -/
lemma stab_mk (L : List (Fin m × Bool)) :
    stab m (QuotientGroup.mk (mk L)) =
      QuotientGroup.mk (mk (L.map fun x => (Fin.castSucc x.1, x.2))) := by
  have key : (stab m).comp (QuotientGroup.mk' _) =
      (QuotientGroup.mk' (Subgroup.normalClosure (rels (m + 1)))).comp
        (FreeGroup.map Fin.castSucc) := by
    refine FreeGroup.ext_hom _ _ fun i => ?_
    simp only [MonoidHom.comp_apply, QuotientGroup.mk'_apply, FreeGroup.map.of]
    exact stab_σ m i
  have := DFunLike.congr_fun key (mk L)
  simp only [MonoidHom.comp_apply, QuotientGroup.mk'_apply, FreeGroup.map.mk] at this
  exact this

lemma toBraidWord_castSucc (L : List (Fin m × Bool)) :
    toBraidWord (L.map fun x => (Fin.castSucc x.1, x.2)) = GenBraid.inclW (toBraidWord L) := by
  simp only [toBraidWord, GenBraid.inclW, List.map_map]
  congr 1

lemma letter_last (b : Bool) : letter ((Fin.last m, b) : Fin (m + 1) × Bool) = GenBraid.lastC b :=
  rfl

/-- **Stabilisation does not change the closure.** -/
theorem braidLink_stab (b : Braid m) (s : Bool) :
    braidLink (m + 1) (stab m b * QuotientGroup.mk (mk [(Fin.last m, s)])) = braidLink m b := by
  obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective b
  rw [← mk_toWord (x := g), stab_mk, ← QuotientGroup.mk_mul, mul_mk, braidLink_mk, braidLink_mk,
    toBraidWord_append, toBraidWord_castSucc]
  have e : toBraidWord [((Fin.last m : Fin (m + 1)), s)] = [GenBraid.lastC s] := rfl
  rw [e]
  exact Quotient.sound (GenBraid.deltaEquiv_closureLink_stabW (toBraidWord g.toWord) s)

lemma σlast_eq : σlast m = QuotientGroup.mk (mk [(Fin.last m, true)]) := rfl

lemma σlast_inv_eq : (σlast m)⁻¹ = QuotientGroup.mk (mk [(Fin.last m, false)]) := by
  rw [σlast_eq, ← QuotientGroup.mk_inv, inv_mk]; rfl

/-- **The link class of a Markov class of braids**: Markov-equivalent braids close to
Δ-equivalent links. -/
noncomputable def closureClass : BraidClosure → LinkClass :=
  Quot.lift (fun a : AnyBraid => braidLink a.1 a.2) (by
    intro a a' h
    cases h with
    | conj m g b => exact braidLink_conj g b
    | stabPos m b => rw [σlast_eq]; exact braidLink_stab b true
    | stabNeg m b => rw [σlast_inv_eq]; exact braidLink_stab b false)

@[simp] theorem closureClass_close (a : AnyBraid) : closureClass (close a) = braidLink a.1 a.2 :=
  rfl

end GeomBraid

end QOU.MathlibExt.PL
