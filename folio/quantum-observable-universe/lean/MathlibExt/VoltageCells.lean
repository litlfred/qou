import MathlibExt.VoltageRH
import MathlibExt.VoltageGenusZero

/-!
# `QOU.RiemannSurface.VoltageMonodromy` — the product-one list sees every cell once

Thread "Close the Bring surface gaps", bean `qou-gu23`, stage 3c of the hypermap port.

`genus0_product_one` gives a list `L` of lifted darts, one on each cell of the base (each cycle of
`σ`, `τ` and `στ`). This file links it to Riemann–Hurwitz:

* `orderOf_val`: the value of an entry has the order of the local monodromy of its cell.
* `sum_list_eq_branches`: if the base is connected, summing `n − n / ord(val q)` over `L` gives
  `Σ branches`, the branch term of `Sys.rh`.
* `hol_eq_top`: if the lifted hypermap is connected, the holonomy group is all of `G`.

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false

namespace QOU.RiemannSurface.VoltageMonodromy

open Equiv QOU.RiemannSurface.VoltageLift Function
open QOU.MathlibExt.HypermapEuler (numCycles numComp compRel)

instance : Fintype Tag where
  elems := {.P, .T, .M}
  complete x := by cases x <;> simp

/-- Summing over the fibres of a map. -/
theorem list_sum_fiberwise {α β : Type*} [Fintype β] [DecidableEq β] (L : List α) (κ : α → β)
    (F : α → ℕ) : (L.map F).sum = ∑ b, ((L.filter (fun a => κ a = b)).map F).sum := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have hb : ∀ b, (((a :: L).filter (fun a => κ a = b)).map F).sum =
        (if κ a = b then F a else 0) + ((L.filter (fun a => κ a = b)).map F).sum := by
      intro b; by_cases h : κ a = b <;> simp [h]
    rw [Finset.sum_congr rfl (fun b _ => hb b), Finset.sum_add_distrib, Finset.sum_ite_eq,
      ← ih]
    simp

namespace Sys

variable {G E : Type*} [Group G] [Fintype E] [DecidableEq E] (s : Sys G E)

theorem orderOf_val (q : Tag × Lift G E) :
    orderOf (s.val q) = orderOf (mon (s.base q.1) (s.vol q.1) q.2.2) := by
  obtain ⟨j, x⟩ := q
  have hc : orderOf (ymon (s.base j) (s.vol j) x) = orderOf (mon (s.base j) (s.vol j) x.2) := by
    have := orderOf_inv_mul_mul x.1⁻¹ (mon (s.base j) (s.vol j) x.2)
    rw [inv_inv] at this
    exact this
  cases j
  · exact hc
  · exact hc
  · rw [val_M, orderOf_inv]; exact hc

omit [DecidableEq E] in
theorem orderOf_mon_of_sameCycle (j : Tag) {x y : E} (h : (s.base j).SameCycle x y) :
    orderOf (mon (s.base j) (s.vol j) x) = orderOf (mon (s.base j) (s.vol j) y) :=
  eq_of_sameCycle_of_invariant (fun e => orderOf (mon (s.base j) (s.vol j) e))
    (orderOf_mon_apply _ _) h

omit [Group G] [Fintype E] [DecidableEq E] in
theorem sum_tags (L : List (Tag × Lift G E)) (F : Tag × Lift G E → ℕ) :
    (L.map F).sum = ∑ j : Tag, ((L.filter (fun q => q.1 = j)).map F).sum :=
  list_sum_fiberwise L (fun q => q.1) F

variable [Fintype G]

open Classical in
/-- **The list sees every cell once.** -/
theorem sum_list_eq_branches (e₀ : E) (hconn : ∀ e, s.comp e₀ e)
    (L : List (Tag × Lift G E)) (hcov : ∀ j e, s.comp e₀ e → L.countP (s.hit j e) = 1) :
    (L.map (fun q => Fintype.card G - Fintype.card G / orderOf (s.val q))).sum =
      s.branches.sum := by
  set F := fun q : Tag × Lift G E => Fintype.card G - Fintype.card G / orderOf (s.val q)
  have hj : ∀ j : Tag, ((L.filter (fun q => q.1 = j)).map F).sum = (s.branch j).sum := by
    intro j
    rw [list_sum_fiberwise _ (fun q => Quotient.mk (Perm.SameCycle.setoid (s.base j)) q.2.2),
      branch, Finset.sum_map_toList]
    refine Finset.sum_congr rfl fun c _ => ?_
    induction c using Quotient.inductionOn with
    | h e =>
    have hfil : (L.filter (fun q => q.1 = j)).filter
        (fun q => Quotient.mk (Perm.SameCycle.setoid (s.base j)) q.2.2 = Quotient.mk _ e) =
        L.filter (s.hit j e) := by
      rw [List.filter_filter]
      apply List.filter_congr
      intro q _
      simp only [hit]
      rw [Bool.eq_iff_iff, Bool.and_eq_true, decide_eq_true_eq, decide_eq_true_eq,
        decide_eq_true_eq]
      constructor
      · rintro ⟨h1, h2⟩; exact ⟨h2, Quotient.exact h1⟩
      · rintro ⟨h2, h1⟩; exact ⟨Quotient.sound h1, h2⟩
    rw [hfil]
    have hc := hcov j e (hconn e)
    rw [List.countP_eq_length_filter] at hc
    obtain ⟨q₀, hq₀⟩ := List.length_eq_one_iff.1 hc
    have hmem : q₀ ∈ L.filter (s.hit j e) := by rw [hq₀]; simp
    have hhit := (List.mem_filter.1 hmem).2
    simp only [hit, decide_eq_true_eq] at hhit
    obtain ⟨h1, h2⟩ := hhit
    rw [hq₀]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero, F]
    rw [orderOf_val, h1, s.orderOf_mon_of_sameCycle j h2,
      s.orderOf_mon_of_sameCycle j (Quotient.mk_out (s := Perm.SameCycle.setoid (s.base j)) e)]
  rw [sum_tags, branches, List.sum_append, List.sum_append]
  rw [show (Finset.univ : Finset Tag) = {.P, .T, .M} from rfl]
  simp [hj, add_assoc]

omit [Fintype G] in
/-- **Connected lift, full holonomy.** -/
theorem hol_eq_top (e₀ : E) (h : numComp (s.lift .P) (s.lift .T) = 1) :
    hol s.H s.H_le e₀ = ⊤ := by
  rw [eq_top_iff]
  intro g _
  rw [numComp, Nat.card_eq_one_iff_unique] at h
  have hrel : compRel (s.lift .P) (s.lift .T) ((g, e₀) : Lift G E) ((1, e₀) : Lift G E) :=
    Quotient.exact (h.1.elim (Quotient.mk _ _) (Quotient.mk _ _))
  rw [MulAction.orbitRel_apply, MulAction.mem_orbit_iff] at hrel
  obtain ⟨⟨γ, hγ⟩, hγe⟩ := hrel
  exact ⟨γ, hγ, hγe⟩

end Sys

end QOU.RiemannSurface.VoltageMonodromy
