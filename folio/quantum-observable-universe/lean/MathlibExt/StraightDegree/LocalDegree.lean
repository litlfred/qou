import MathlibExt.StraightDegree.DegreeGerm
import MathlibExt.SubdivisionDetection
import QOU.Transcendental.MathlibExt.SingularLebesgueLocal
import QOU.Transcendental.MathlibExt.StraightDegree.ExistsConv
import QOU.Transcendental.MathlibExt.StraightDegree.IsOpenDegree
import QOU.Transcendental.MathlibExt.StraightDegree.ExistsGeneric
import Mathlib.RingTheory.Ideal.Quotient.Basic
import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic

/-!
# The local degree of a straight simplex

Let `Y` be a Hausdorff space with a geometry of dimension `m + 1` that fills its hyperplane
locally, `k` any commutative ring, and suppose `H_{m+1}(Y, Y ∖ x; k) ≅ k`.

* A simplex with straight faces and degree `±1` at `x` generates the local homology: its class
  corresponds to a unit of `k` (`Geom.isUnit_class`).
* The class at `x` of any simplex `τ` with straight faces, off whose faces `x` lies, is its degree
  at `x` times the class of a simplex of degree `1` (`Geom.class_eq`): the sign of the orientation
  of its vertices if `x` is inside, and `0` if `x` is outside.

**Why.** Let a combination `c` of such simplices be zero in the local homology, so `c = ∂b + p`
with `p` away from `x`. Subdivide until the simplices of `p` lie in small convex sets away from
`x`; these have degree zero near `x`, the flat simplices that subdivision produces on the faces
have degree zero, and boundaries have degree zero at generic points. So the degree of `c` near `x`
is zero (`Geom.degGerm_eq_zero`). For the unit, do this with coefficients in the residue field `k ⧸
I` of a maximal ideal `I` that would contain the class.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Finsupp CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SubdivisionDetection
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.CycleClass

/-- A simplex that avoids `x` becomes small and away from `x` after subdivision. -/
theorem Geom.exists_leb_away {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type*} [TopologicalSpace Y] [T2Space Y] (g : Geom d V Y)
    {x : Y} {n : ℕ} (σ : (singular Y).S n) (h : (inS ({x}ᶜ : Set Y)).P σ) :
    ∃ r, Leb (g.away x) σ r := by
  refine SingularLebesgueLocal.exists_leb_of_range (X := Y) σ fun t => ?_
  obtain ⟨_, h⟩ := h
  have hne : (show C(Δ n, Y) from σ) t ≠ x := h ⟨t, rfl⟩
  obtain ⟨U, V, hU, hV, htU, hxV, hd⟩ := t2_separation hne
  obtain ⟨C, hCo, htC, hCU, hC⟩ := g.exists_conv hU htU
  exact ⟨⟨C, hC, fun hx => (hd.closure_left hV).le_bot ⟨closure_mono hCU hx, hxV⟩⟩,
    hCo.mem_nhds htC⟩

variable {k : Type} [CommRing k] {m : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type} [TopologicalSpace Y] [T2Space Y]
  {g : Geom (m + 1) V Y} {x : Y}

section detect

variable {l : Filter Y} (hx : Near l x) (hl : g.Generic l) {N : Type*} [AddCommGroup N] [Module k N]
  (n₀ : N)

include hx hl in
/-- **The degree detects local classes.** If a relative cycle `c` of `(Y, Y ∖ x)` has class zero
and its boundary is a chain of flat simplices plus a multiple of a scalar `a` that kills `N`, then
its degree germ at `x`, with values in `N`, is zero. -/
theorem Geom.degGerm_eq_zero {c : relCyc (off k x) m} (hc : relCls (off k x) m c = 0) {a : k}
    (ha : ∀ n : N, a • n = 0) (hb : sbd m c.1 ∈ Qmod k g.flat a m) :
    g.degGerm (k := k) l n₀ c.1 = 0 := by
  obtain ⟨b, hb'⟩ := (relCls_eq_zero_iff _ m c).1 hc
  have hI := Geom.degGerm_sbd (k := k) n₀ hl
  have h := apply_eq_zero hI (D := g.flat) (V := g.away x) (P := inS {x}ᶜ)
    (fun σ hσ => Geom.degGerm_flat n₀ hσ) (fun σ hσ => Geom.degGerm_away n₀ hx hσ)
    (fun σ hσ => g.exists_leb_away σ hσ) (a := a)
    (fun G => by
      induction G using Germ.inductionOn with
      | _ f => exact congrArg _ (funext fun y => ha (f y))) hb'
    (by rw [map_sub, sbd_sbd, sub_zero]; exact hb)
  rwa [map_sub, hI, sub_zero] at h

omit [T2Space Y] in
include hx in
/-- Off its faces, the degree of a simplex is constant near `x`. -/
theorem Geom.degGerm_const {τ : C(Δ (m + 1), Y)}
    (hτ : ∀ j : Fin (m + 2), x ∉ g.hull (vts τ ∘ j.succAbove)) :
    g.degGerm (k := k) l n₀ (sg k τ) = ((fun _ => g.dg (vts τ) x • n₀ : Y → N) : Germ l N) := by
  refine (Geom.degGerm_single _ _).trans (Germ.coe_eq.2 ?_)
  by_cases hD : g.ω (g.L ∘ vts τ) = 0
  · exact Eventually.of_forall fun y => by simp [Geom.dg, deg_of_apply_eq_zero hD]
  · filter_upwards [hx _ (Geom.isOpen_dg hD (g.dg (vts τ) x)) ⟨hτ, rfl⟩] with y hy
    rw [hy.2]

end detect

section main

variable (hg : g.Full) {τ₀ τ : C(Δ (m + 1), Y)}
  (h₀ : g.FaceStraight τ₀) (hx₀ : ∀ j : Fin (m + 2), x ∉ g.hull (vts τ₀ ∘ j.succAbove))
  (hd : IsUnit (g.dg (vts τ₀) x))
  (hτ : g.FaceStraight τ) (hx : ∀ j : Fin (m + 2), x ∉ g.hull (vts τ ∘ j.succAbove))

include hg hd in
/-- **A straight simplex around `x` generates the local homology at `x`.** If
`H_{m+1}(Y, Y ∖ x; k) ≅ k`, the class of a simplex with straight faces and degree `±1` at `x`
corresponds to a unit of `k`. -/
theorem Geom.isUnit_class (e : relHS k Y {x}ᶜ (m + 1) ≅ ModuleCat.of k k) :
    IsUnit (e.hom.hom (relCls (off k x) m (h₀.cyc hx₀))) := by
  obtain ⟨l, _, hx', hl⟩ := hg.exists_generic x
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
  have key := Geom.degGerm_eq_zero hx' hl (N := k ⧸ I) 1 hz (a := a)
    (fun n => by
      induction n using Submodule.Quotient.induction_on with
      | H b => exact (Submodule.Quotient.mk_eq_zero I).2 (I.mul_mem_right b haI))
    (by
      show sbd m ((h₀.cyc hx₀).1 - a • c.1) ∈ _
      rw [map_sub, map_smul]
      exact Submodule.sub_mem _ (Submodule.mem_sup_left h₀.sbd_mem)
        (Submodule.mem_sup_right ⟨_, rfl⟩))
  have hG : ∀ G : Germ l (k ⧸ I), a • G = 0 := fun G => by
    induction G using Germ.inductionOn with
    | _ f =>
      refine congrArg _ (funext fun y => ?_)
      show a • f y = 0
      induction f y using Submodule.Quotient.induction_on with
      | H b => exact (Submodule.Quotient.mk_eq_zero I).2 (I.mul_mem_right b haI)
  change g.degGerm (k := k) l (1 : k ⧸ I) (sg k τ₀ - a • c.1) = 0 at key
  rw [map_sub, map_smul, hG, sub_zero, Geom.degGerm_const hx' _ hx₀] at key
  have h1 : g.dg (vts τ₀) x • (1 : k ⧸ I) = 0 := const_germ_inj key
  have : (1 : k ⧸ I) = 0 := by
    rcases Int.isUnit_iff.1 hd with h | h <;> rw [h] at h1 <;> simp at h1
  exact hI.ne_top ((Ideal.eq_top_iff_one I).2 (Ideal.Quotient.eq_zero_iff_mem.1 this))

include hg hd in
/-- **The local degree of a straight simplex.** The class at `x` of a simplex `τ` with straight
faces, off whose faces `x` lies, is its degree at `x` times the class of a simplex of degree `1`:
the sign of the orientation of its vertices if `x` is inside, and `0` if `x` is outside. -/
theorem Geom.class_eq (e : relHS k Y {x}ᶜ (m + 1) ≅ ModuleCat.of k k) :
    relCls (off k x) m (hτ.cyc hx) =
      (g.dg (vts τ) x * g.dg (vts τ₀) x) • relCls (off k x) m (h₀.cyc hx₀) := by
  obtain ⟨l, _, hx', hl⟩ := hg.exists_generic x
  obtain ⟨u, hu⟩ := Geom.isUnit_class hg h₀ hx₀ hd e
  set w : k := e.hom.hom (relCls (off k x) m (hτ.cyc hx)) * (↑u⁻¹ : k) with hw
  have hcl : relCls (off k x) m (hτ.cyc hx) = w • relCls (off k x) m (h₀.cyc hx₀) := by
    apply e.toLinearEquiv.injective
    show e.hom.hom _ = e.hom.hom _
    rw [map_smul, ← hu, smul_eq_mul, hw, mul_assoc, Units.inv_mul, mul_one]
  have hz : relCls (off k x) m (hτ.cyc hx - w • h₀.cyc hx₀) = 0 := by
    rw [map_sub, map_smul, hcl, sub_self]
  have key := Geom.degGerm_eq_zero hx' hl (N := k) 1 hz (a := 0)
    (fun n => zero_smul k n)
    (by
      show sbd m ((hτ.cyc hx).1 - w • (h₀.cyc hx₀).1) ∈ _
      rw [map_sub, map_smul]
      exact Submodule.mem_sup_left (Submodule.sub_mem _ hτ.sbd_mem
        (Submodule.smul_mem _ _ h₀.sbd_mem)))
  change g.degGerm (k := k) l (1 : k) (sg k τ - w • sg k τ₀) = 0 at key
  rw [map_sub, map_smul, sub_eq_zero, Geom.degGerm_const hx' _ hx,
    Geom.degGerm_const hx' _ hx₀] at key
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
