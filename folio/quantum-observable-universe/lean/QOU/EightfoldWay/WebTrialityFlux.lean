import Mathlib.Tactic

/-!
# QOU.Eightfold.WebTrialityFlux — what `sl₃` webs conserve, and what they do not

An `sl₃` web (Kuperberg, *Spiders for rank 2 Lie algebras*, CMP 180 (1996)) is an oriented
graph whose internal vertices are trivalent sources (three edges leave) or trivalent sinks
(three edges arrive), with edge ends allowed on a boundary.  This file counts edge ends.

## What is proved

* `three_mul_sources_add_bin` / `three_mul_sinks_add_bout` — double counting of tails and heads.
* **`boundary_flux_eq`** — for every web, `bin − bout = 3 · (#sinks − #sources)` in `ℤ`,
  where `bin` counts edges entering the web from the boundary and `bout` edges leaving it.
* **`boundary_triality`** — hence `bin ≡ bout (mod 3)`: boundary triality is a web invariant.
  This is a statement about graphs only; it uses no web relation, so it holds for every web
  and is therefore preserved by every Kuperberg relation (both sides share a boundary).
* **`conserved_charge_three_torsion`** — the converse limit.  If a charge `c` in any additive
  group is conserved by *every* web (`bin • c = bout • c`), then `3 • c = 0`.  The single sink
  vertex `V ⊗ V ⊗ V → 𝟙` (`sinkWeb`) is a web with `bin = 3`, `bout = 0`.
* **`no_integer_conserved_charge`** — so in `ℤ` the only conserved quark charge is `0`.

## Consequence for baryon number

Webs conserve quark number only modulo `3`.  An integer baryon number `B ∈ ℤ` is therefore
**not** a consequence of `sl₃` web combinatorics: the sink vertex is the colour `ε`-tensor,
which joins three quarks to the vacuum.  Integer `B` needs an input beyond the colour web
category.  Triality mod 3 is what colour gives, and `QOU.Eightfold.TrialitySelectionRule`
already carries its singlet consequences.
-/

namespace QOU.Eightfold.WebTrialityFlux

open Finset

/-- An `sl₃` web as an oriented graph: internal vertices `V`, boundary points `B`, edges `E`.
Each internal vertex is a trivalent source or a trivalent sink.  Closed loops carry no ends
and play no role in the counts. -/
structure TrivalentWeb (V B E : Type) [Fintype V] [Fintype B] [Fintype E]
    [DecidableEq V] [DecidableEq B] where
  tail : E → V ⊕ B
  head : E → V ⊕ B
  isSource : V → Bool
  tail_deg : ∀ v, (univ.filter (fun e => tail e = Sum.inl v)).card =
    if isSource v then 3 else 0
  head_deg : ∀ v, (univ.filter (fun e => head e = Sum.inl v)).card =
    if isSource v then 0 else 3

variable {V B E : Type} [Fintype V] [Fintype B] [Fintype E] [DecidableEq V] [DecidableEq B]

namespace TrivalentWeb

variable (W : TrivalentWeb V B E)

/-- Number of edges entering the web from the boundary (tail on the boundary). -/
def bin : ℕ := ∑ b : B, (univ.filter (fun e => W.tail e = Sum.inr b)).card

/-- Number of edges leaving the web to the boundary (head on the boundary). -/
def bout : ℕ := ∑ b : B, (univ.filter (fun e => W.head e = Sum.inr b)).card

/-- Number of source vertices. -/
def sources : ℕ := (univ.filter (fun v => W.isSource v = true)).card

/-- Number of sink vertices. -/
def sinks : ℕ := (univ.filter (fun v => W.isSource v = false)).card

private lemma card_split (f : E → V ⊕ B) :
    Fintype.card E = (∑ v : V, (univ.filter (fun e => f e = Sum.inl v)).card) +
      ∑ b : B, (univ.filter (fun e => f e = Sum.inr b)).card := by
  have h := Finset.card_eq_sum_card_fiberwise (s := (univ : Finset E)) (t := univ) (f := f)
    (by intro x _; exact mem_univ _)
  rw [card_univ] at h
  rw [h, Fintype.sum_sum_type]

/-- Tails: every edge has one, at a source (three each) or on the boundary. -/
theorem three_mul_sources_add_bin : Fintype.card E = 3 * W.sources + W.bin := by
  rw [card_split W.tail]
  congr 1
  simp_rw [W.tail_deg]
  rw [sources, card_filter, mul_sum]
  refine sum_congr rfl fun v _ => ?_
  cases W.isSource v <;> simp

/-- Heads: every edge has one, at a sink (three each) or on the boundary. -/
theorem three_mul_sinks_add_bout : Fintype.card E = 3 * W.sinks + W.bout := by
  rw [card_split W.head]
  congr 1
  simp_rw [W.head_deg]
  rw [sinks, card_filter, mul_sum]
  refine sum_congr rfl fun v _ => ?_
  cases W.isSource v <;> simp

/-- Boundary flux: `bin − bout = 3 (#sinks − #sources)`. -/
theorem boundary_flux_eq :
    (W.bin : ℤ) - W.bout = 3 * ((W.sinks : ℤ) - W.sources) := by
  have h1 := W.three_mul_sources_add_bin
  have h2 := W.three_mul_sinks_add_bout
  have : (3 * W.sources + W.bin : ℤ) = 3 * W.sinks + W.bout := by exact_mod_cast h1.symm.trans h2
  linarith

/-- Boundary triality: `bin ≡ bout (mod 3)` for every web. -/
theorem boundary_triality : ((W.bin : ℕ) : ZMod 3) = ((W.bout : ℕ) : ZMod 3) := by
  have h := W.boundary_flux_eq
  have h' : ((W.bin : ℤ) : ZMod 3) - ((W.bout : ℤ) : ZMod 3) =
      3 * (((W.sinks : ℤ) : ZMod 3) - ((W.sources : ℤ) : ZMod 3)) := by
    exact_mod_cast congrArg (fun z : ℤ => (z : ZMod 3)) h
  have h3 : (3 : ZMod 3) = 0 := rfl
  rw [h3, zero_mul, sub_eq_zero] at h'
  exact_mod_cast h'

end TrivalentWeb

/-- The single sink vertex `V ⊗ V ⊗ V → 𝟙`: three boundary edges flow into one sink. -/
def sinkWeb : TrivalentWeb Unit (Fin 3) (Fin 3) where
  tail e := Sum.inr e
  head _ := Sum.inl ()
  isSource _ := false
  tail_deg v := by cases v; decide
  head_deg v := by cases v; decide

theorem sinkWeb_bin : sinkWeb.bin = 3 := by decide

theorem sinkWeb_bout : sinkWeb.bout = 0 := by decide

/-- A charge conserved by every web is `3`-torsion. -/
theorem conserved_charge_three_torsion {G : Type*} [AddCommGroup G] (c : G)
    (cons : ∀ (V B E : Type) [Fintype V] [Fintype B] [Fintype E] [DecidableEq V]
      [DecidableEq B] (W : TrivalentWeb V B E), W.bin • c = W.bout • c) :
    3 • c = 0 := by
  have h := cons Unit (Fin 3) (Fin 3) sinkWeb
  rwa [sinkWeb_bin, sinkWeb_bout, zero_smul] at h

/-- No nonzero integer quark charge is conserved by all `sl₃` webs. -/
theorem no_integer_conserved_charge (c : ℤ)
    (cons : ∀ (V B E : Type) [Fintype V] [Fintype B] [Fintype E] [DecidableEq V]
      [DecidableEq B] (W : TrivalentWeb V B E), W.bin • c = W.bout • c) :
    c = 0 := by
  have h := conserved_charge_three_torsion c cons
  simp at h
  omega

end QOU.Eightfold.WebTrialityFlux
