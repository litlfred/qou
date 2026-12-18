import Mathlib.GroupTheory.Perm.Fin
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.GroupTheory.Perm.Closure
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Group

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false


/-!
# `QOU.BringsSurface.ChevalleyWeilS5` — the `H¹` character of an `S₅`-curve of signature `(0;2,4,5)`

Thread "Close the Bring surface gaps" (2026-12-03), bean `qou-w8es` (gap G3, `H¹(M₀) ⊗ ℂ = 2W`).
Owner ruling (card, 22:33Z): drop G3 from the genus chain and work it as a research front;
literature first. The literature step (audit `docs/audits/2026-12-03-bring-gaps-status.md`,
"G3 research front") found that the character of `H¹` is fixed by the signature of the quotient
(Chevalley–Weil), so irreducibility is a consequence of the branch data.

## What is proved here (finite computation, `decide`)

Take the generating vector `c₁ = (0 1)`, `c₃ = (0 1 2 3 4)` and `c₂ = c₁⁻¹ c₃⁻¹`, a 4-cycle, so
`c₁ c₂ c₃ = 1` with orders `2, 4, 5` and `⟨c₁, c₂, c₃⟩ = S₅` (`generates`). The orbifold
Riemann–Hurwitz count gives genus 4 (`genus_four`). For `g ∈ S₅` let

* `fixCount c m g = #{h : h⁻¹ g h ∈ ⟨c⟩} / m`, the number of points over the branch value of `c`
  fixed by `g` (the cosets `h⟨c⟩` with `g h⟨c⟩ = h⟨c⟩`);
* `cwTrace g = 2g_X = 8` if `g = 1`, and `2 − Σᵢ fixCount cᵢ mᵢ g` otherwise.

Then `cwTrace = 2 · ψ` on all 120 elements (checked on class representatives, both sides being
class functions), where `ψ(g) = sgn(g)·(#Fix_{Fin 5}(g) − 1)` is the
character of `W ⊗ sgn`, `W` the 4-dimensional standard representation (`cwTrace_eq`). And
`Σ_g ψ(g)² = 120 = |S₅|` (`psi_norm`), so `W ⊗ sgn` is irreducible.

## What stays Conditional

The bridge `tr(g | H¹(X; ℂ)) = cwTrace g` is the Lefschetz fixed-point formula for a holomorphic
automorphism together with the fixed-point count of a branched `G`-cover with given monodromy
(Riemann existence). Neither is in Mathlib. So G3 reads: **Conditional** on (a) the `S₅` action on
`M₀` with signature `(0;2,4,5)`, (b) the existence step (bean `qou-gu23`), and (c) the
Lefschetz/Chevalley–Weil formula. Given those, `H¹ ⊗ ℂ = 2(W ⊗ sgn)`, agreeing with the cellular
computation on Bring's regular map (`BringH1Standard.lean`), now without reading Bring off.

No `sorry`, no axiom, no `native_decide`.

Ref: [farkas-kra1992] §V.2 (Lefschetz fixed-point formula, Chevalley–Weil).
-/

set_option autoImplicit false

namespace QOU.BringsSurface.ChevalleyWeilS5

open Equiv Finset

/-- Branch generator of order 2: a transposition. -/
def c1 : Perm (Fin 5) := swap 0 1
/-- Branch generator of order 5: the 5-cycle. -/
def c3 : Perm (Fin 5) := finRotate 5
/-- Branch generator of order 4, fixed by the product relation. -/
def c2 : Perm (Fin 5) := c1⁻¹ * c3⁻¹

theorem prod_eq_one : c1 * c2 * c3 = 1 := by unfold c2; group

theorem orders : c1 ^ 2 = 1 ∧ c2 ^ 4 = 1 ∧ c2 ^ 2 ≠ 1 ∧ c3 ^ 5 = 1 := by decide

/-- `(c₁, c₂, c₃)` generates `S₅`. -/
theorem generates : Subgroup.closure ({c1, c2, c3} : Set (Perm (Fin 5))) = ⊤ := by
  have h : Subgroup.closure ({c3, swap 0 (c3 0)} : Set (Perm (Fin 5))) = ⊤ :=
    Perm.closure_cycle_adjacent_swap isCycle_finRotate support_finRotate 0
  have h0 : swap (0 : Fin 5) (c3 0) = c1 := by decide
  rw [h0] at h
  refine top_le_iff.mp (h ▸ Subgroup.closure_le _ |>.mpr ?_)
  intro w hw
  rcases hw with h | h <;> rw [h] <;> exact Subgroup.subset_closure (by simp)

/-- Orbifold Riemann–Hurwitz for `(0;2,4,5)` and `|G| = 120`: `2g − 2 = 6`, genus 4. -/
theorem genus_four :
    (2 * 4 - 2 : ℚ) = 120 * (-2 + (1 - 1 / 2) + (1 - 1 / 4) + (1 - 1 / 5)) := by norm_num

/-- Points over the branch value of `c` (order `m`) fixed by `g`. -/
def fixCount (c : Perm (Fin 5)) (m : ℕ) (g : Perm (Fin 5)) : ℕ :=
  (univ.filter fun h : Perm (Fin 5) => ∃ k : Fin m, c ^ (k : ℕ) = h⁻¹ * g * h).card / m

/-- The Chevalley–Weil / Lefschetz trace on `H¹` (real dimension `2g = 8`). -/
def cwTrace (g : Perm (Fin 5)) : ℤ :=
  if g = 1 then 8 else 2 - ((fixCount c1 2 g + fixCount c2 4 g + fixCount c3 5 g : ℕ) : ℤ)

/-- Character of `W ⊗ sgn`: `sgn(g)·(#Fix(g) − 1)`. -/
def psi (g : Perm (Fin 5)) : ℤ :=
  (Perm.sign g : ℤ) * (((univ.filter fun i => g i = i).card : ℤ) - 1)

theorem fixCount_conj (c : Perm (Fin 5)) (m : ℕ) (g x : Perm (Fin 5)) :
    fixCount c m (x * g * x⁻¹) = fixCount c m g := by
  unfold fixCount
  congr 1
  refine Finset.card_equiv (Equiv.mulLeft x⁻¹) fun h => ?_
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Equiv.coe_mulLeft]
  have : h⁻¹ * (x * g * x⁻¹) * h = (x⁻¹ * h)⁻¹ * g * (x⁻¹ * h) := by group
  rw [this]

theorem cwTrace_conj (g x : Perm (Fin 5)) : cwTrace (x * g * x⁻¹) = cwTrace g := by
  have h1 : x * g * x⁻¹ = 1 ↔ g = 1 := by
    constructor
    · intro h; have := congrArg (fun y => x⁻¹ * y * x) h; simpa [mul_assoc] using this
    · rintro rfl; simp
  unfold cwTrace
  simp only [h1, fixCount_conj]

theorem psi_conj (g x : Perm (Fin 5)) : psi (x * g * x⁻¹) = psi g := by
  unfold psi
  have hs : Perm.sign (x * g * x⁻¹) = Perm.sign g := by
    rw [Perm.sign_mul, Perm.sign_mul, Perm.sign_inv, mul_comm (Perm.sign x), mul_assoc,
      Int.units_mul_self, mul_one]
  have hf : (univ.filter fun i => (x * g * x⁻¹) i = i).card = (univ.filter fun i => g i = i).card :=
    Finset.card_equiv (x⁻¹ : Perm (Fin 5)) fun i => by
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Perm.mul_apply]
      constructor
      · intro h; have := congrArg (x⁻¹ : Perm (Fin 5)) h; simpa using this
      · intro h; rw [h]; simp
  rw [hs, hf]

set_option maxRecDepth 100000 in
/-- Every element of `S₅` has one of seven cycle types. -/
theorem cycleType_cases : ∀ g : Perm (Fin 5), g.cycleType = 0 ∨ g.cycleType = {2} ∨
    g.cycleType = {2, 2} ∨ g.cycleType = {3} ∨ g.cycleType = {3, 2} ∨ g.cycleType = {4} ∨
    g.cycleType = {5} := by decide

/-- Reduce a class-function identity to a class representative. -/
theorem of_rep {r g : Perm (Fin 5)} (hct : r.cycleType = g.cycleType)
    (hr : cwTrace r = 2 * psi r) : cwTrace g = 2 * psi g := by
  obtain ⟨x, hx⟩ := isConj_iff.mp (Perm.isConj_iff_cycleType_eq.mpr hct)
  rw [← hx, cwTrace_conj, psi_conj, hr]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- **`H¹ ⊗ ℂ = 2(W ⊗ sgn)` at the level of characters**, for every `g ∈ S₅`. Checked on the seven
class representatives; both sides are class functions (`cwTrace_conj`, `psi_conj`). -/
theorem cwTrace_eq (g : Perm (Fin 5)) : cwTrace g = 2 * psi g := by
  rcases cycleType_cases g with h | h | h | h | h | h | h
  · exact of_rep (r := 1) (by rw [h]; decide) (by decide)
  · exact of_rep (r := swap 0 1) (by rw [h]; decide) (by decide)
  · exact of_rep (r := swap 0 1 * swap 2 3) (by rw [h]; decide) (by decide)
  · exact of_rep (r := swap 0 1 * swap 1 2) (by rw [h]; decide) (by decide)
  · exact of_rep (r := swap 0 1 * swap 1 2 * swap 3 4) (by rw [h]; decide) (by decide)
  · exact of_rep (r := swap 0 1 * swap 1 2 * swap 2 3) (by rw [h]; decide) (by decide)
  · exact of_rep (r := finRotate 5) (by rw [h]; decide) (by decide)

set_option maxRecDepth 100000 in
/-- `ψ` has norm one, so `W ⊗ sgn` is irreducible. -/
theorem psi_norm : ∑ g : Perm (Fin 5), psi g ^ 2 = 120 := by decide

theorem psi_one : psi 1 = 4 := by decide

end QOU.BringsSurface.ChevalleyWeilS5
