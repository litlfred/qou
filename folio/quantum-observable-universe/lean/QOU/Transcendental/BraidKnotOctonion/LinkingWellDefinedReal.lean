import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.ExistsGenericNear
import BraidKnotOctonion.Topology.PL.LinkingWellDefined
import BraidKnotOctonion.Topology.PL.VertexMove
import QOU.Transcendental.BraidKnotOctonion.Topology.PL.ThinTriangle
import QOU.Transcendental.BraidKnotOctonion.GeneralPositionReal.IotaEqOfIsPreconnected
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Euclidean-`ℝ³` well-definedness of the PL linking number

Combines the combinatorial joint-switching theorem `joint_switch_invariant`
(`BraidKnotOctonion.Topology.PL.LinkingWellDefined`) with `GeneralPositionReal` and
`ThinTriangle` to define `lk` and prove `lk_spec` in `ℝ³`.

The file is one link of a chain of 20 modules under `LinkingWellDefinedReal/` (one archimedean step per module, per the precedent of #15725); this one is step 19. Import `QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal.LkSpec` for all of them.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)


lemma exists_edge_thickenings (h : Disjoint P.carrier Q.carrier) :
    ∃ ε > 0, ∀ i j, Disjoint (thickening ε (P.edge i)) (thickening ε (Q.edge j)) := by
  have hev : ∀ i j, ∀ᶠ ε in 𝓝[>] (0 : ℝ),
      Disjoint (thickening ε (P.edge i)) (thickening ε (Q.edge j)) := by
    intro i j
    have hd : Disjoint (P.edge i) (Q.edge j) :=
      h.mono (P.edge_subset_carrier i) (Q.edge_subset_carrier j)
    obtain ⟨δ, hδ, hdd⟩ := hd.exists_thickenings (isCompact_segment₃ _ _)
      (isCompact_segment₃ _ _).isClosed
    filter_upwards [Ioo_mem_nhdsGT hδ] with ε hε
    exact hdd.mono (thickening_mono hε.2.le _) (thickening_mono hε.2.le _)
  obtain ⟨ε, hε, hpos⟩ := ((Filter.eventually_all.2 fun i => Filter.eventually_all.2 (hev i)).and
    (self_mem_nhdsWithin : Ioi (0 : ℝ) ∈ 𝓝[>] (0 : ℝ))).exists
  exact ⟨ε, hpos, hε⟩




section Joint

variable {P Q} {ε : ℝ} {x : Bool × Idx P.n Q.n → E3}




variable (hε : ∀ i j, Disjoint (thickening ε (P.edge i)) (thickening ε (Q.edge j)))
  (hx : GeneralPosition x) (h0 : Near P Q ε fun a => x (false, a))
  (h1 : Near P Q ε fun a => x (true, a)) (s : Idx P.n Q.n → Bool)
include hε hx h0 h1





end Joint

theorem exists_lkConeV_wd (h : Disjoint P.carrier Q.carrier) :
    ∃ ε > 0, ∀ c d : Idx P.n Q.n → E3, GeneralPosition c → GeneralPosition d →
      Near P Q ε c → Near P Q ε d → lkConeV P Q c = lkConeV P Q d := by
  obtain ⟨ε, hε, hdisj⟩ := exists_edge_thickenings P Q h
  refine ⟨ε, hε, fun c d hc hd nc nd => ?_⟩
  let T : Fin 3 × Idx P.n Q.n → E3 := fun t => if t.1 = 1 then d t.2 else c t.2
  let pr : Fin 3 → (Fin 3 × Idx P.n Q.n → E3) → Idx P.n Q.n → E3 := fun k t a => t (k, a)
  have cpr : ∀ k, Continuous (pr k) := fun k => continuous_pi fun a => continuous_apply _
  have e0 : pr 0 T = c := by funext a; simp [pr, T]
  have e1 : pr 1 T = d := by funext a; simp [pr, T]
  have e2 : pr 2 T = c := by funext a; simp [pr, T]
  have a0 := (cpr 0).continuousAt (x := T)
  have a1 := (cpr 1).continuousAt (x := T)
  have a2 := (cpr 2).continuousAt (x := T)
  rw [ContinuousAt, e0] at a0
  rw [ContinuousAt, e1] at a1
  rw [ContinuousAt, e2] at a2
  have U : ∀ᶠ t in 𝓝 T,
      (lkConeV P Q (pr 0 t) = lkConeV P Q c ∧ Near P Q ε (pr 0 t)) ∧
      (lkConeV P Q (pr 1 t) = lkConeV P Q d ∧ Near P Q ε (pr 1 t)) ∧ Near P Q ε (pr 2 t) :=
    (a0.eventually ((lkConeV_eventually P Q hc).and ((isOpen_near P Q ε).mem_nhds nc))).and
      ((a1.eventually ((lkConeV_eventually P Q hd).and ((isOpen_near P Q ε).mem_nhds nd))).and
        (a2.eventually ((isOpen_near P Q ε).mem_nhds nc)))
  obtain ⟨t, ⟨⟨l0, n0⟩, ⟨l1, n1⟩, n2⟩, ht⟩ :=
    mem_closure_iff_nhds.1 (dense_generalPosition (ι := Fin 3 × Idx P.n Q.n) T) _ U
  have inj : ∀ k : Fin 3, k ≠ 2 → Function.Injective
      (fun b : Bool × Idx P.n Q.n => ((cond b.1 2 k : Fin 3), b.2)) := by
    intro k hk ⟨b1, a1⟩ ⟨b2, a2⟩ hb
    simp only [Prod.mk.injEq] at hb
    obtain ⟨hb1, rfl⟩ := hb
    cases b1 <;> cases b2 <;> simp_all [eq_comm]
  have j0 := lkConeV_eq_of_joint hdisj (ht.comp (inj 0 (by decide))) n0 n2
  have j1 := lkConeV_eq_of_joint hdisj (ht.comp (inj 1 (by decide))) n1 n2
  change lkConeV P Q (pr 0 t) = lkConeV P Q (pr 2 t) at j0
  change lkConeV P Q (pr 1 t) = lkConeV P Q (pr 2 t) at j1
  rw [← l0, ← l1, j0, j1]


open Classical in
noncomputable def lk : ℤ :=
  if h : Disjoint P.carrier Q.carrier then
    lkConeV P Q (exists_generic_near P Q (exists_lkConeV_wd P Q h).choose_spec.1).choose
  else 0

end QOU.MathlibExt.PL
