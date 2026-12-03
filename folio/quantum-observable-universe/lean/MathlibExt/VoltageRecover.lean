import MathlibExt.VoltageLift

/-!
# `QOU.RiemannSurface.VoltageRecover` — every free action on a map is a voltage lift

Thread "Close the Bring surface gaps" (2026-12-03), bean `qou-gu23`, step (i) of the
several-orbit plan in `docs/audits/2026-12-03-bring-gaps-status.md`.

`VoltageLift.lean` proves that a voltage assignment on a base map gives a derived map with a free
`G`-action. This file proves the converse (Gross–Tucker): if `G` acts **freely** on darts `D` and a
permutation `π` of `D` commutes with the action, then, after choosing a section of `D → D/G`,

* `toLiftEquiv : D ≃ Lift G (D/G)` is a `G`-equivariant bijection (`toLiftEquiv_smul`), and
* it carries `π` to the voltage lift `liftPerm (quotPerm π) (voltage π)` of the quotient permutation
  (`toLiftEquiv_perm`).

The bijection does not depend on `π`, so the vertex rotation and the edge involution of a map are
lifted along the **same** identification. For an involution the voltage is inverse-symmetric
(`voltage_involution`).

What stays open for bean `qou-gu23` is step (iii): on a planar quotient, gauge the voltages and
read off a product-one relation.

No `sorry`, no axiom, no `native_decide`.

Ref: J. L. Gross and T. W. Tucker, *Topological Graph Theory* (Wiley, 1987), §2.1–2.2, §4
(no bibliography key yet); [farkas-kra1992] §V.1.
-/

set_option autoImplicit false

namespace QOU.RiemannSurface.VoltageRecover

open MulAction Equiv QOU.RiemannSurface.CombinatorialMapQuotient QOU.RiemannSurface.VoltageLift

variable {G D : Type*} [Group G] [MulAction G D]

/-- The chosen section of `D → D/G`. -/
noncomputable def sec (ω : orbitRel.Quotient G D) : D := ω.out

theorem mk_sec (ω : orbitRel.Quotient G D) :
    (Quotient.mk'' (sec ω) : orbitRel.Quotient G D) = ω := Quotient.out_eq' ω

theorem mk_smul (g : G) (x : D) :
    (Quotient.mk'' (g • x) : orbitRel.Quotient G D) = Quotient.mk'' x :=
  Quotient.sound' ⟨g, rfl⟩

theorem exists_smul_sec (d : D) :
    ∃ g : G, g • sec (Quotient.mk'' d : orbitRel.Quotient G D) = d := by
  have h : (Quotient.mk'' (sec (Quotient.mk'' d : orbitRel.Quotient G D)) :
      orbitRel.Quotient G D) = Quotient.mk'' d := mk_sec _
  obtain ⟨g, hg⟩ := Quotient.exact' h
  exact ⟨g⁻¹, by rw [← hg, inv_smul_smul]⟩

/-- The sheet coordinate of a dart: the unique `g` with `g • sec ⟦d⟧ = d` (for a free action). -/
noncomputable def coord (d : D) : G := Classical.choose (exists_smul_sec (G := G) d)

theorem coord_spec (d : D) :
    coord (G := G) d • sec (Quotient.mk'' d : orbitRel.Quotient G D) = d :=
  Classical.choose_spec (exists_smul_sec d)

/-- Freeness of the action on darts. -/
def IsFree (G D : Type*) [Group G] [MulAction G D] : Prop := ∀ (g : G) (x : D), g • x = x → g = 1

theorem smul_inj_of_free (hfree : IsFree G D) {g h : G} {x : D} (e : g • x = h • x) : g = h := by
  have : (h⁻¹ * g) • x = x := by rw [mul_smul, e, inv_smul_smul]
  have := hfree _ _ this
  rw [← mul_left_cancel_iff (a := h⁻¹), this, inv_mul_cancel]

theorem coord_eq_of_smul (hfree : IsFree G D) {g : G} {d : D}
    (e : g • sec (Quotient.mk'' d : orbitRel.Quotient G D) = d) : coord (G := G) d = g :=
  smul_inj_of_free hfree ((coord_spec d).trans e.symm)

/-- **The identification of darts with sheets over the quotient.** -/
noncomputable def toLiftEquiv (hfree : IsFree G D) : D ≃ Lift G (orbitRel.Quotient G D) where
  toFun d := (coord (G := G) d, Quotient.mk'' d)
  invFun p := p.1 • sec p.2
  left_inv d := coord_spec d
  right_inv p := by
    obtain ⟨g, ω⟩ := p
    have hmk : (Quotient.mk'' (g • sec ω) : orbitRel.Quotient G D) = ω := by
      rw [mk_smul, mk_sec]
    refine Lift.ext' ?_ hmk
    change coord (g • sec ω) = g
    exact coord_eq_of_smul hfree (by rw [hmk])

/-- The identification is `G`-equivariant. -/
theorem toLiftEquiv_smul (hfree : IsFree G D) (h : G) (d : D) :
    toLiftEquiv hfree (h • d) = h • toLiftEquiv hfree d := by
  refine Lift.ext' ?_ (mk_smul h d)
  change coord (h • d) = h * coord d
  refine coord_eq_of_smul hfree ?_
  rw [mk_smul, mul_smul, coord_spec]

/-- The voltage of an equivariant permutation `π` on the quotient dart `ω`. -/
noncomputable def voltage (π : Perm D) (ω : orbitRel.Quotient G D) : G := coord (π (sec ω))

/-- **Gross–Tucker converse.** Under `toLiftEquiv`, an equivariant permutation `π` of the darts is
the voltage lift of its quotient permutation. -/
theorem toLiftEquiv_perm (hfree : IsFree G D) {π : Perm D} (hπ : Equivariant π G) (d : D) :
    toLiftEquiv hfree (π d) =
      liftPerm (quotPerm hπ) (voltage π) (toLiftEquiv hfree d) := by
  refine Lift.ext' ?_ rfl
  change coord (π d) = coord d * voltage π (Quotient.mk'' d)
  refine coord_eq_of_smul hfree ?_
  set s := sec (Quotient.mk'' d : orbitRel.Quotient G D)
  have hs : (Quotient.mk'' s : orbitRel.Quotient G D) = Quotient.mk'' d := mk_sec _
  have hπs : (Quotient.mk'' (π s) : orbitRel.Quotient G D) = Quotient.mk'' (π d) := by
    rw [← quotPerm_mk hπ, hs, quotPerm_mk]
  have hv := coord_spec (G := G) (π s)
  rw [hπs] at hv
  calc (coord d * voltage π (Quotient.mk'' d)) • sec (Quotient.mk'' (π d))
      = coord d • (coord (π s) • sec (Quotient.mk'' (π d))) := by
        rw [mul_smul]; rfl
    _ = coord d • π s := by rw [hv]
    _ = π (coord d • s) := (hπ _ _).symm
    _ = π d := by rw [coord_spec]

theorem coord_sec (hfree : IsFree G D) (ω : orbitRel.Quotient G D) : coord (G := G) (sec ω) = 1 :=
  coord_eq_of_smul hfree (by rw [one_smul, mk_sec])

/-- For an involution the recovered voltage is inverse-symmetric: `ν(ᾱ ω) = ν(ω)⁻¹`. -/
theorem voltage_involution (hfree : IsFree G D) {α : Perm D} (hα : Equivariant α G)
    (hinv : α * α = 1) (ω : orbitRel.Quotient G D) :
    voltage α (quotPerm hα ω) = (voltage α ω)⁻¹ := by
  have h2 : α (α (sec ω)) = sec ω := by
    have := congrArg (fun f : Perm D => f (sec ω)) hinv; simpa [Perm.mul_apply] using this
  have e1 := toLiftEquiv_perm hfree hα (α (sec ω))
  rw [h2, toLiftEquiv_perm hfree hα (sec ω)] at e1
  have e2 := congrArg Prod.fst e1
  simp only [liftPerm_fst, liftPerm_snd] at e2
  change coord (sec ω) = coord (sec ω) * voltage α (Quotient.mk'' (sec ω)) *
    voltage α (quotPerm hα (Quotient.mk'' (sec ω))) at e2
  rw [coord_sec hfree, mk_sec, one_mul] at e2
  exact eq_inv_of_mul_eq_one_right e2.symm

end QOU.RiemannSurface.VoltageRecover
