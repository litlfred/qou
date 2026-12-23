import MathlibExt.CoveringMonodromy
import MathlibExt.SingularSet

/-!
# Voltages of a regular covering

Let `p : E → X` be a covering map and let a group `G` act on `E` by homeomorphisms
preserving `p`, freely and transitively on every fibre. Fix `e : E`. For a path `γ` from
`p e`, the lift of `γ` starting at `e` ends at `g • e` for exactly one `g : G`, the
*voltage* of `γ` (`voltage`).

The voltage depends only on the homotopy class of `γ` (`voltage_eq_of_homotopic`), the
constant path has voltage `1` (`voltage_refl`), and voltages multiply along composite loops
(`voltage_trans`): the lift of `γ · δ` runs along the lift of `γ` to `g • e` and then along
`g •` (lift of `δ` from `e`), because `G` carries lifts to lifts. So the voltage is a
homomorphism from the loops at `p e` to `G` (`voltageHom`, into `Gᵐᵒᵖ` because the
fundamental group composes right to left). It is onto when `E` is path-connected, and its
kernel is the image of `π₁(E, e)` (`voltage_eq_one_iff`). The orbit map of a free action is
regular (`isRegular_quotient`), and so is that of the regular locus (`isRegular_regularLocus`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CoveringVoltage

open CoveringMonodromy SingularSet

universe u v w

variable {E : Type u} {X : Type v} [TopologicalSpace E] [TopologicalSpace X] {p : E → X}
  {G : Type w} [Group G] [MulAction G E]

/-- A regular covering: `G` preserves `p` and acts freely and transitively on each fibre. -/
structure IsRegular (p : E → X) (G : Type w) [Group G] [MulAction G E] : Prop where
  comp_smul : ∀ (g : G) (e : E), p (g • e) = p e
  fibre : ∀ e e' : E, p e = p e' → ∃! g : G, g • e = e'

omit [TopologicalSpace E] in
/-- The orbit map of a free action is regular. -/
theorem isRegular_quotient (hfree : ∀ (g : G) (x : E), g • x = x → g = 1) :
    IsRegular (Quotient.mk (MulAction.orbitRel G E)) G where
  comp_smul g x := Quotient.sound ⟨g, rfl⟩
  fibre x x' h := by
    obtain ⟨g, hg⟩ := MulAction.mem_orbit_iff.1 (MulAction.orbitRel_apply.1 (Quotient.exact h.symm))
    refine ⟨g, hg, fun k hk => ?_⟩
    have : (g⁻¹ * k) • x = x := by rw [mul_smul, hk, ← hg, inv_smul_smul]
    rw [← mul_inv_cancel_left g k, hfree _ _ this, mul_one]

omit [TopologicalSpace E] in
/-- The orbit map of the regular locus is regular. -/
theorem isRegular_regularLocus :
    letI := regularAction G E
    IsRegular (Quotient.mk (MulAction.orbitRel G ↥(singularSet G E)ᶜ)) G :=
  letI := regularAction G E
  isRegular_quotient fun g x h => by
    by_contra hg
    exact x.2 ⟨g, hg, congrArg Subtype.val h⟩

variable (cov : IsCoveringMap p) (reg : IsRegular p G)

/-- `G` carries the lift from `e` to the lift from `g • e`. -/
theorem smul_lift [ContinuousConstSMul G E] {x y : X} (γ : Path x y) (e : Fibre p x) (g : G) :
    (fun t => g • lift cov γ e t) = lift cov γ ⟨g • e.1, (reg.comp_smul g e.1).trans e.2⟩ := by
  have h := (cov.eq_liftPath_iff' (γ := γ.toContinuousMap) (e := g • e.1)
    (γ_0 := by simp [reg.comp_smul, e.2]) (Γ := ⟨fun t => g • lift cov γ e t,
      (continuous_const_smul g).comp (lift cov γ e).continuous⟩)).2
    ⟨funext fun t => by
      show p (g • lift cov γ e t) = γ t
      rw [reg.comp_smul]
      exact congr_fun (cov.liftPath_lifts γ.toContinuousMap e.1 (by simp [e.2])) t,
     by simp [lift, cov.liftPath_zero]⟩
  exact congrArg DFunLike.coe h

variable (e : E)

/-- The **voltage** of a path `γ` from `p e`: the unique `g` with `g • e` the end of the lift
of `γ` from `e`. -/
def voltage {y : X} (γ : Path (p e) y) (hy : y = p e) : G :=
  (reg.fibre e (endpoint cov γ ⟨e, rfl⟩).1
    ((endpoint cov γ ⟨e, rfl⟩).2.trans hy).symm).exists.choose

theorem voltage_spec {y : X} (γ : Path (p e) y) (hy : y = p e) :
    voltage cov reg e γ hy • e = (endpoint cov γ ⟨e, rfl⟩).1 :=
  (reg.fibre e _ ((endpoint cov γ ⟨e, rfl⟩).2.trans hy).symm).exists.choose_spec

theorem voltage_eq_iff {y : X} (γ : Path (p e) y) (hy : y = p e) (g : G) :
    voltage cov reg e γ hy = g ↔ g • e = (endpoint cov γ ⟨e, rfl⟩).1 := by
  refine ⟨fun h => h ▸ voltage_spec cov reg e γ hy, fun h => ?_⟩
  exact (reg.fibre e _ ((endpoint cov γ ⟨e, rfl⟩).2.trans hy).symm).unique
    (voltage_spec cov reg e γ hy) h

/-- The voltage depends only on the homotopy class. -/
theorem voltage_eq_of_homotopic (γ δ : Path (p e) (p e)) (h : γ.Homotopic δ) :
    voltage cov reg e γ rfl = voltage cov reg e δ rfl := by
  rw [voltage_eq_iff, voltage_spec]
  exact (cov.liftPath_apply_one_eq_of_homotopicRel h e _ _).symm

/-- The constant loop has voltage `1`. -/
theorem voltage_refl : voltage cov reg e (Path.refl (p e)) rfl = (1 : G) := by
  rw [voltage_eq_iff, one_smul]
  have := (monodromy cov).map_id (⟨p e⟩ : FundamentalGroupoid X)
  exact (congrArg Subtype.val (congr_fun this ⟨e, rfl⟩)).symm

/-- **Voltages multiply along composite loops.** -/
theorem voltage_trans [ContinuousConstSMul G E] (γ δ : Path (p e) (p e)) :
    voltage cov reg e (γ.trans δ) rfl = voltage cov reg e γ rfl * voltage cov reg e δ rfl := by
  rw [voltage_eq_iff]
  set g := voltage cov reg e γ rfl
  have hcomp := congr_fun ((monodromy cov).map_comp
    (X := (⟨p e⟩ : FundamentalGroupoid X)) (Y := ⟨p e⟩) (Z := ⟨p e⟩)
    (Quotient.mk _ γ) (Quotient.mk _ δ)) ⟨e, rfl⟩
  have h1 : endpoint cov (γ.trans δ) ⟨e, rfl⟩ = endpoint cov δ (endpoint cov γ ⟨e, rfl⟩) := hcomp
  have hg : endpoint cov γ ⟨e, rfl⟩ = ⟨g • e, reg.comp_smul g e⟩ :=
    Subtype.ext (voltage_spec cov reg e γ rfl).symm
  rw [h1, hg, mul_smul]
  have := congr_fun (smul_lift cov reg δ ⟨e, rfl⟩ g) 1
  show g • voltage cov reg e δ rfl • e = lift cov δ ⟨g • e, _⟩ 1
  rw [← this, voltage_spec]
  rfl

/-- A loop has voltage `1` exactly when it is homotopic to the image of a loop at `e`. -/
theorem voltage_eq_one_iff [PathConnectedSpace E] (γ : Path (p e) (p e)) :
    voltage cov reg e γ rfl = 1 ↔ ∃ Γ : Path e e, (Γ.map cov.continuous).Homotopic γ := by
  rw [voltage_eq_iff, one_smul, ← (endpoint_transitive_stabilizer cov e).2 γ]
  exact ⟨fun h => Subtype.ext h.symm, fun h => (congrArg Subtype.val h).symm⟩

/-- Every element of `G` is a voltage when `E` is path-connected. -/
theorem voltage_surjective [PathConnectedSpace E] (g : G) :
    ∃ γ : Path (p e) (p e), voltage cov reg e γ rfl = g := by
  obtain ⟨γ, hγ⟩ := (endpoint_transitive_stabilizer cov e).1 ⟨g • e, reg.comp_smul g e⟩
  exact ⟨γ, (voltage_eq_iff cov reg e γ rfl g).2 (congrArg Subtype.val hγ).symm⟩

/-- The voltage of a homotopy class of loops at `p e`. -/
def voltageClass (c : Path.Homotopic.Quotient (p e) (p e)) : G :=
  Quotient.lift (s := Path.Homotopic.setoid (p e) (p e)) (fun γ => voltage cov reg e γ rfl)
    (fun γ δ h => voltage_eq_of_homotopic cov reg e γ δ h) c

/-- **The voltage homomorphism** `π₁(X, p e) → Gᵐᵒᵖ`. The opposite group appears because the
fundamental group composes right to left: `f * g` runs `g` first. -/
def voltageHom [ContinuousConstSMul G E] : FundamentalGroup X (p e) →* Gᵐᵒᵖ where
  toFun f := MulOpposite.op (voltageClass cov reg e f.hom)
  map_one' := by
    show MulOpposite.op (voltageClass cov reg e ⟦Path.refl (p e)⟧) = 1
    rw [voltageClass, Quotient.lift_mk, voltage_refl, MulOpposite.op_one]
  map_mul' f g := by
    rw [CategoryTheory.Aut.Aut_mul_def, CategoryTheory.Iso.trans_hom, ← MulOpposite.op_mul,
      MulOpposite.op_inj]
    induction f.hom using Quotient.inductionOn with | h γ => ?_
    induction g.hom using Quotient.inductionOn with | h δ => ?_
    show voltageClass cov reg e ⟦δ.trans γ⟧ = _
    simp only [voltageClass, Quotient.lift_mk, voltage_trans]

end MathlibExt.CoveringVoltage
