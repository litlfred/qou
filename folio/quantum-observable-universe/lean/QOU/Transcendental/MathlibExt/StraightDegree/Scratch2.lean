import QOU.Transcendental.MathlibExt.StraightDegree.Scratch
import MathlibExt.CycleClass
import Mathlib.RingTheory.Ideal.Quotient.Basic
import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Finsupp CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SubdivisionDetection
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.CycleClass

section away

variable {d : ℕ} {Y : Type*} [TopologicalSpace Y] {g : Geom d Y} {k : Type*} [CommRing k]
  {N : Type*} [AddCommGroup N] [Module k N] (n₀ : N) {l : Filter Y} {x : Y}

theorem Geom.degGerm_away (hx : l ≤ 𝓝 x) {σ : (singular Y).S d} (h : (g.away x).P σ) :
    g.degGerm (k := k) n₀ l (single σ 1) = 0 := by
  obtain ⟨⟨C, hC, hCx⟩, hσ⟩ := h
  rw [Geom.degGerm_single]
  refine Germ.coe_eq.2 (?_ : _ =ᶠ[l] fun _ => (0 : N))
  filter_upwards [hx hCx] with y hy
  have : g.dg (vts σ) y = 0 :=
    deg_of_notMem fun hc => hy (hC _ (vts σ) (fun i => hσ ⟨vert d i, rfl⟩) hc)
  rw [this, zero_smul]

theorem Geom.exists_leb_away [T2Space Y] {n : ℕ} (σ : (singular Y).S n)
    (h : (inS ({x}ᶜ : Set Y)).P σ) : ∃ r, Leb (g.away x) σ r := by
  refine exists_leb_of_range (X := Y) σ fun t => ?_
  obtain ⟨_, h⟩ := h
  have hne : (show C(Δ n, Y) from σ) t ≠ x := h ⟨t, rfl⟩
  obtain ⟨U, V, hU, hV, htU, hxV, hd⟩ := t2_separation hne
  obtain ⟨C, hCo, htC, hCU, hC⟩ := g.exists_conv _ (hU.mem_nhds htU)
  exact ⟨⟨C, hC, mem_of_superset (hV.mem_nhds hxV)
    (hd.subset_compl_left.trans (compl_subset_compl.2 hCU))⟩, hCo.mem_nhds htC⟩

end away

variable {k : Type} [CommRing k] {m : ℕ} {Y : Type} [TopologicalSpace Y] {g : Geom (m + 1) Y}
  {x : Y}

/-- The chains of `Y ∖ x`. -/
abbrev off (k : Type) [CommRing k] (x : Y) : SubCpx k (singular Y) := onSetCpx k (inS {x}ᶜ)

section detect

variable [T2Space Y] [MeasurableSpace Y] {ν : Measure Y} (hν : g.NullPlanes ν)
  {N : Type*} [AddCommGroup N] [Module k N] (n₀ : N)

include hν in
/-- **The degree detects local classes.** If a relative cycle `c` of `(Y, Y ∖ x)` has class zero
and its boundary is a chain of flat simplices plus a multiple of a scalar `a` that kills `N`, then
its degree germ at `x`, with values in `N`, is zero. -/
theorem Geom.degGerm_eq_zero {c : relCyc (off k x) m} (hc : relCls (off k x) m c = 0) {a : k}
    (ha : ∀ n : N, a • n = 0) (hb : sbd m c.1 ∈ Qmod k g.flat a m) :
    g.degGerm (k := k) n₀ (ae ν ⊓ 𝓝 x) c.1 = 0 := by
  obtain ⟨b, hb'⟩ := (relCls_eq_zero_iff _ m c).1 hc
  have hI := g.degGerm_sbd (k := k) n₀ hν (l := ae ν ⊓ 𝓝 x) inf_le_left
  have h := apply_eq_zero hI (D := g.flat) (V := g.away x) (P := inS {x}ᶜ)
    (fun σ hσ => Geom.degGerm_flat n₀ hσ) (fun σ hσ => Geom.degGerm_away n₀ inf_le_right hσ)
    (fun σ hσ => Geom.exists_leb_away σ hσ) (a := a)
    (fun G => by
      induction G using Germ.inductionOn with
      | _ f => exact congrArg _ (funext fun y => ha (f y))) hb'
    (by rw [map_sub, sbd_sbd, sub_zero]; exact hb)
  rwa [map_sub, hI, sub_zero] at h

end detect

/-- A singular simplex, as a chain. -/
abbrev sg (k : Type*) [CommRing k] {Y : Type*} [TopologicalSpace Y] {n : ℕ} (τ : C(Δ n, Y)) :
    SC (singular Y) k n :=
  Finsupp.single (α := (singular Y).S n) τ 1

/-- A simplex with straight faces, off whose faces `x` lies, is a relative cycle. -/
def Geom.FaceStraight.cyc {τ : C(Δ (m + 1), Y)} (hτ : g.FaceStraight τ)
    (hx : ∀ j : Fin (m + 2), x ∉ g.hull (vts τ ∘ j.succAbove)) : relCyc (off k x) m :=
  ⟨sg k τ, by
    show sbd m (sg k τ) ∈ (off k x).N m
    rw [sbd_single]
    refine Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (single_mem_Csm ⟨(), ?_⟩)
    rintro _ ⟨t, rfl⟩ h
    exact hx j (h ▸ hτ j t)⟩

theorem Geom.FaceStraight.sbd_mem {τ : C(Δ (m + 1), Y)} (hτ : g.FaceStraight τ) :
    sbd m (sg k τ) ∈ Csm g.flat k m := by
  rw [sbd_single]
  exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (single_mem_Csm ⟨_, hτ j⟩)

theorem Geom.degGerm_const {τ : C(Δ (m + 1), Y)} {N : Type*} [AddCommGroup N] [Module k N]
    (n₀ : N) {l : Filter Y} (hl : l ≤ 𝓝 x)
    (hx : ∀ j : Fin (m + 2), x ∉ g.hull (vts τ ∘ j.succAbove)) :
    g.degGerm (k := k) n₀ l (sg k τ) = ((fun _ => g.dg (vts τ) x • n₀ : Y → N) : Germ l N) := by
  rw [Geom.degGerm_single]
  refine Germ.coe_eq.2 ?_
  filter_upwards [hl (g.dg_eventually_eq (vts τ) hx)] with y hy
  rw [hy]

section main

variable [T2Space Y] [MeasurableSpace Y] {ν : Measure Y} (hν : g.NullPlanes ν)
  [NeBot (ae ν ⊓ 𝓝 x)] {τ₀ τ : C(Δ (m + 1), Y)}
  (h₀ : g.FaceStraight τ₀) (hx₀ : ∀ j : Fin (m + 2), x ∉ g.hull (vts τ₀ ∘ j.succAbove))
  (hd : IsUnit (g.dg (vts τ₀) x))
  (hτ : g.FaceStraight τ) (hx : ∀ j : Fin (m + 2), x ∉ g.hull (vts τ ∘ j.succAbove))

omit [TopologicalSpace Y] [T2Space Y] [MeasurableSpace Y] in
theorem const_germ_inj {N : Type*} {l : Filter Y} [NeBot l] {a b : N}
    (h : ((fun _ => a : Y → N) : Germ l N) = ((fun _ => b : Y → N) : Germ l N)) : a = b :=
  eventually_const.1 (Germ.coe_eq.1 h)

include hν hd in
/-- **A straight simplex around `x` generates the local homology at `x`.** If
`H_{m+1}(Y, Y ∖ x; k) ≅ k`, the class of a simplex with straight faces and degree `±1` at `x`
corresponds to a unit of `k`. -/
theorem Geom.isUnit_class (e : relHS k Y {x}ᶜ (m + 1) ≅ ModuleCat.of k k) :
    IsUnit (e.hom.hom (relCls (off k x) m (h₀.cyc hx₀))) := by
  by_contra hu
  obtain ⟨I, hI, haI⟩ := exists_max_ideal_of_mem_nonunits hu
  set a : k := e.hom.hom (relCls (off k x) m (h₀.cyc hx₀))
  obtain ⟨c, hc⟩ := relCls_surjective (off k x) m (e.inv.hom (1 : k))
  have hz : relCls (off k x) m (h₀.cyc hx₀ - a • c) = 0 := by
    apply e.toLinearEquiv.injective
    show e.hom.hom _ = e.hom.hom 0
    rw [map_sub, map_smul, hc, map_sub, map_smul, map_zero]
    have : e.hom.hom (e.inv.hom (1 : k)) = (1 : k) := e.toLinearEquiv.apply_symm_apply 1
    rw [this]
    show a - a • (1 : k) = 0
    rw [smul_eq_mul, mul_one, sub_self]
  have key := Geom.degGerm_eq_zero (g := g) (x := x) hν (N := k ⧸ I) 1 hz (a := a)
    (fun n => by
      induction n using Submodule.Quotient.induction_on with
      | H b => exact (Submodule.Quotient.mk_eq_zero I).2 (I.mul_mem_right b haI))
    (by
      show sbd m ((h₀.cyc hx₀).1 - a • c.1) ∈ _
      rw [map_sub, map_smul]
      exact Submodule.sub_mem _ (Submodule.mem_sup_left h₀.sbd_mem)
        (Submodule.mem_sup_right ⟨_, rfl⟩))
  have hG : ∀ G : Germ (ae ν ⊓ 𝓝 x) (k ⧸ I), a • G = 0 := fun G => by
    induction G using Germ.inductionOn with
    | _ f =>
      refine congrArg _ (funext fun y => ?_)
      show a • f y = 0
      induction f y using Submodule.Quotient.induction_on with
      | H b => exact (Submodule.Quotient.mk_eq_zero I).2 (I.mul_mem_right b haI)
  change g.degGerm (k := k) (1 : k ⧸ I) (ae ν ⊓ 𝓝 x) (sg k τ₀ - a • c.1) = 0 at key
  rw [map_sub, map_smul, hG, sub_zero, Geom.degGerm_const _ inf_le_right hx₀] at key
  have h1 : g.dg (vts τ₀) x • (1 : k ⧸ I) = 0 := const_germ_inj key
  have : (1 : k ⧸ I) = 0 := by
    rcases Int.isUnit_iff.1 hd with h | h <;> simpa [h] using h1
  exact hI.ne_top ((Ideal.eq_top_iff_one I).2 (Ideal.Quotient.eq_zero_iff_mem.1 this))

include hν hd in
/-- **The local degree of a straight simplex.** The class at `x` of a simplex `τ` with straight
faces, off whose faces `x` lies, is its degree at `x` times the class of a simplex of degree `1`:
the sign of the orientation of its vertices if `x` is inside, and `0` if `x` is outside. -/
theorem Geom.class_eq (e : relHS k Y {x}ᶜ (m + 1) ≅ ModuleCat.of k k) :
    relCls (off k x) m (hτ.cyc hx) =
      (g.dg (vts τ) x * g.dg (vts τ₀) x) • relCls (off k x) m (h₀.cyc hx₀) := by
  obtain ⟨u, hu⟩ := Geom.isUnit_class hν h₀ hx₀ hd e
  set w : k := e.hom.hom (relCls (off k x) m (hτ.cyc hx)) * (↑u⁻¹ : k) with hw
  have hcl : relCls (off k x) m (hτ.cyc hx) = w • relCls (off k x) m (h₀.cyc hx₀) := by
    apply e.toLinearEquiv.injective
    show e.hom.hom _ = e.hom.hom _
    rw [map_smul, ← hu, smul_eq_mul, hw, mul_assoc, Units.inv_mul, mul_one]
  have hz : relCls (off k x) m (hτ.cyc hx - w • h₀.cyc hx₀) = 0 := by
    rw [map_sub, map_smul, hcl, sub_self]
  have key := Geom.degGerm_eq_zero (g := g) (x := x) hν (N := k) 1 hz (a := 0)
    (fun n => zero_smul k n)
    (by
      show sbd m ((hτ.cyc hx).1 - w • (h₀.cyc hx₀).1) ∈ _
      rw [map_sub, map_smul]
      exact Submodule.mem_sup_left (Submodule.sub_mem _ hτ.sbd_mem
        (Submodule.smul_mem _ _ h₀.sbd_mem)))
  change g.degGerm (k := k) (1 : k) (ae ν ⊓ 𝓝 x) (sg k τ - w • sg k τ₀) = 0 at key
  rw [map_sub, map_smul, sub_eq_zero, Geom.degGerm_const _ inf_le_right hx,
    Geom.degGerm_const _ inf_le_right hx₀] at key
  have h1 : g.dg (vts τ) x • (1 : k) = w • (g.dg (vts τ₀) x • (1 : k)) := const_germ_inj key
  rw [hcl, ← Int.cast_smul_eq_zsmul k]
  congr 1
  have h2 : ((g.dg (vts τ₀) x : ℤ) : k) * (g.dg (vts τ₀) x : k) = 1 := by
    rcases Int.isUnit_iff.1 hd with h | h <;> simp [h]
  simp only [zsmul_eq_mul, mul_one, smul_eq_mul] at h1
  push_cast
  rw [h1, mul_assoc, h2, mul_one]

end main

end MathlibExt.StraightDegree
