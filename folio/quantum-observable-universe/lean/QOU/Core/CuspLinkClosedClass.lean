import QOU.Core.CuspLinkClass
import QOU.Core.CuspLinkCusp
import QOU.Core.CuspLinkShift

/-!
# The class of a closed curve, seen from another corner of its cusp

A closed normal curve has the same class when it is moved to another corner of its component of the vertex links: there is a
closed walk at that corner whose label is the class of the curve.

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definition 2.3.
-/

set_option autoImplicit false

namespace QOU.Core.CuspLinkCoord

open QOU.Core.IdealGluingCombinatorics QOU.Core.CuspWalk QOU.Core.AngledGluing QOU.Core.CuspLinkTiles
open QOU.Core.CuspLinkLabel QOU.Core.CuspLinkCurve QOU.Core.CuspLinkCusp QOU.Core.QuaternionPoincare

/-- **The class of a closed curve is the label of a closed walk** at each corner of its cusp. -/
theorem exists_labelReach_of_closed {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} {c₀ : Fin n × Fin 4} (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹) {s : ℕ → Seg n} {N : ℕ}
    (hs : IsClosedCurve G s N) (h : cuspOf G c₀ = cuspOf G ((s 0).tet, (s 0).v)) :
    ∃ t, LabelReach G pair (sideClass G) c₀ c₀ t (QuotientAddGroup.mk (crossings s N)) := by
  obtain ⟨h, hr⟩ := exists_reach (pair := pair) hwf hpp h
  obtain ⟨y, hy⟩ := exists_labelReach (sideClass G) hr
  obtain ⟨J, hJ0, hJc, hJ⟩ := exists_tiles (pair := pair) hs.follows
  have h1 := labelReach_tiles (a := sideClass G) hJc hJ (b := 0) (by rw [hJc, hJ0]; exact .base) N
  rw [zero_add, sum_sideClass, hJc, hs.closed] at h1
  have h2 := (hy.trans h1).trans (hy.symm hwf hpp fun d hd => sideClass_cross hd)
  rw [add_neg_cancel_comm] at h2
  exact ⟨_, h2⟩

/-- **Two curves at each cusp span the homology** when their classes generate the classes of the closed walks at a corner of
that cusp. -/
theorem spans_of_pairs {n : ℕ} {G : Gluing n} {pair : Fin n → Fin 4 → SL2C} (hwf : G.WellFormed)
    (hpp : ∀ i k, pair (G.partner i k).1 (G.partner i k).2 = (pair i k)⁻¹) (r : Cusp G → Fin n × Fin 4)
    (hr : ∀ c, cuspOf G (r c) = c) (σ : Cusp G → Fin 2 → (ℕ → Seg n) × ℕ)
    (h : ∀ c t x, LabelReach G pair (sideClass G) (r c) (r c) t x → ∃ m : Fin 2 → ℤ,
      x = m 0 • QuotientAddGroup.mk (crossings (σ c 0).1 (σ c 0).2) + m 1 • QuotientAddGroup.mk (crossings (σ c 1).1 (σ c 1).2)) :
    Spans G {x | ∃ c b, σ c b = x} := fun s N hs => by
  obtain ⟨t, hx⟩ := exists_labelReach_of_closed hwf hpp hs (hr (cuspOf G ((s 0).tet, (s 0).v)))
  obtain ⟨m, hm⟩ := h _ t _ hx
  generalize cuspOf G ((s 0).tet, (s 0).v) = c at hm
  have hmem : ∀ b (m : ℤ), m • crossings (σ c b).1 (σ c b).2 ∈ AddSubgroup.closure
      ((fun c : (ℕ → Seg n) × ℕ => crossings c.1 c.2) '' {x | ∃ c b, σ c b = x}) := fun b m =>
    zsmul_mem (AddSubgroup.subset_closure (Set.mem_image_of_mem _ (show σ c b ∈ {x | ∃ c b, σ c b = x} from ⟨c, b, rfl⟩))) m
  have h9 : crossings s N - (m 0 • crossings (σ c 0).1 (σ c 0).2 + m 1 • crossings (σ c 1).1 (σ c 1).2) ∈ boundaries G := by
    rw [← QuotientAddGroup.eq_zero_iff, QuotientAddGroup.mk_sub, QuotientAddGroup.mk_add, QuotientAddGroup.mk_zsmul,
      QuotientAddGroup.mk_zsmul, hm, sub_self]
  have h10 := add_mem (AddSubgroup.mem_sup_right h9)
    (AddSubgroup.mem_sup_left (T := boundaries G) (add_mem (hmem 0 (m 0)) (hmem 1 (m 1))))
  rwa [sub_add_cancel] at h10

end QOU.Core.CuspLinkCoord
