import BraidKnotOctonion.TLKernelConvention
import BraidKnotOctonion.JimboKernelGeneric

/-!
# The Hecke trace radical IS the Temperley–Lieb kernel, after the twist `θ`

`TLKernelConvention` showed that the pulled-back Temperley–Lieb kernel `tlKernelPulled` is
**not** contained in `rad(wtrace)` (`tlKernelPulled_not_le_rad`), and defined the involution
`θ : σ_i ↦ (q - q⁻¹) - σ_i = -σ_i⁻¹`.  This file proves that the two ideals agree exactly up
to `θ`:

    x ∈ rad(wtrace)  ↔  θ x ∈ tlKernelPulled           (`theta_mem_tlKernelPulled_iff`)
    y ∈ tlKernelPulled  ↔  θ y ∈ rad(wtrace)           (`mem_tlKernelPulled_iff`)

over any field of characteristic zero, for `q ≠ 0` not a root of unity.

## Route

No new mathematics: the corpus already has `H/rad ≃ₐ TL`
(`JimboKernelGeneric.traceQuotTLEquiv`, from a dimension count), and its composite with the
quotient map, `heckeToTLGeneric`, sends `σ_i ↦ q - e_i`.  The skein quotient map twisted by
`θ` sends `σ_i ↦ (q - q⁻¹) - (e_i - q⁻¹) = q - e_i` as well (`skeinToTL_theta_σ`).  Two algebra
maps out of `H` that agree on generators are equal (`skeinToTL_comp_theta`), so their kernels
coincide, and the kernel of `heckeToTLGeneric` is `rad(wtrace)` because the second factor is an
isomorphism.

So the convention collision recorded in `rem:hecke-radical-is-temperley-lieb` is resolved: the
corpus's `H/rad ≅ TL` is the `e_i ↦ q - σ_i` presentation, which is the `θ`-twist of the
`U_i = T_i + 1` presentation used by `HeckeToTemperleyLieb` and `TLCarrierBridge`.

Purely algebraic.
-/

namespace QOU.IwahoriHecke.TLKernelEquality

open QOU.SchurWeyl QOU.SchurWeyl.JimboKernelGeneric
open QOU.MathlibExt.HeckeToTemperleyLieb QOU.MathlibExt.TemperleyLieb
open QOU.MathlibExt.IwahoriHecke QOU.IwahoriHecke.CoxeterCarrier
open QOU.IwahoriHecke.TLCarrierBridge QOU.IwahoriHecke.TLKernelConvention
open QOU.QBeta.TemperleyLiebTower

variable {K : Type*} [Field K]

/-- The skein quotient map sends `σ_i` to `e_i - q⁻¹`. -/
theorem skeinToTL_σ {q : K} (hq0 : q ≠ 0) (n : ℕ) (i : Fin n) :
    skeinToTL (mul_inv_cancel₀ hq0) n (δ := q + q⁻¹) (by linear_combination mul_inv_cancel₀ hq0) (Hecke.σ K q q⁻¹ n i)
      = e K (q + q⁻¹) adjFin i - algebraMap K _ q⁻¹ := by
  show heckeToTL _ (isTypeADiagram_AMat n) (skeinCoxeterEquiv (mul_inv_cancel₀ hq0) n (Hecke.σ K q q⁻¹ n i)) = _
  rw [skeinCoxeterEquiv_σ, map_smul, heckeToTL_T, u, smul_sub, smul_smul, inv_mul_cancel₀ hq0,
    one_smul, Algebra.algebraMap_eq_smul_one]

/-- **After `θ`, the skein quotient map sends `σ_i` to `q - e_i`** — the generator image of
`heckeToTLGeneric`. -/
theorem skeinToTL_theta_σ {q : K} (hq0 : q ≠ 0) (n : ℕ) (i : Fin n) :
    skeinToTL (mul_inv_cancel₀ hq0) n (δ := q + q⁻¹) (by linear_combination mul_inv_cancel₀ hq0) (theta q hq0 n (Hecke.σ K q q⁻¹ n i))
      = algebraMap K _ q - e K (q + q⁻¹) adjFin i := by
  rw [theta_σ, map_sub, map_smul, map_one, skeinToTL_σ hq0, Algebra.algebraMap_eq_smul_one,
    Algebra.algebraMap_eq_smul_one]
  module

variable [CharZero K]

/-- **The `θ`-twisted skein quotient map is `heckeToTLGeneric`.** -/
theorem skeinToTL_comp_theta {q : K} (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    (n : ℕ) :
    (skeinToTL (mul_inv_cancel₀ hq0) n (δ := q + q⁻¹) (by linear_combination mul_inv_cancel₀ hq0)).comp (theta q hq0 n)
      = heckeToTLGeneric hq0 hq2 n := by
  apply Hecke.hom_ext
  intro i
  rw [AlgHom.comp_apply, skeinToTL_theta_σ hq0, heckeToTLGeneric_σ]

/-- `heckeToTLGeneric x = 0` exactly on the trace radical. -/
theorem heckeToTLGeneric_eq_zero_iff {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (x : Hecke K q q⁻¹ n) :
    heckeToTLGeneric hq0 hq2 n x = 0
      ↔ x ∈ traceRadical (⇑(SeminormalRep.wtrace q hq0 hq2 n)) := by
  rw [← proj_eq_zero_iff hq0 hq2 n x]
  show (traceQuotTLEquiv hq0 hq2 n) (proj q hq0 hq2 n x) = 0 ↔ _
  exact map_eq_zero_iff _ (traceQuotTLEquiv hq0 hq2 n).injective

/-- **`x ∈ rad(wtrace) ↔ θ x ∈ tlKernelPulled`**, for every `δ` with `q δ = q² + 1`. -/
theorem theta_mem_tlKernelPulled_iff {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) {δ : K} (hδ : q * δ = q ^ 2 + 1) (n : ℕ)
    (x : Hecke K q q⁻¹ n) :
    theta q hq0 n x ∈ tlKernelPulled (mul_inv_cancel₀ hq0) n hδ
      ↔ x ∈ traceRadical (⇑(SeminormalRep.wtrace q hq0 hq2 n)) := by
  obtain rfl : δ = q + q⁻¹ := by
    linear_combination q⁻¹ * hδ - (δ - q) * mul_inv_cancel₀ hq0
  rw [tlKernelPulled, TwoSidedIdeal.mem_ker, ← heckeToTLGeneric_eq_zero_iff hq0 hq2 n x,
    ← skeinToTL_comp_theta hq0 hq2 n]
  rfl

/-- **`tlKernelPulled = θ(rad(wtrace))`**: `y` is in the pulled-back Temperley–Lieb kernel
exactly when `θ y` is in the trace radical. -/
theorem mem_tlKernelPulled_iff {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) {δ : K} (hδ : q * δ = q ^ 2 + 1) (n : ℕ)
    (y : Hecke K q q⁻¹ n) :
    y ∈ tlKernelPulled (mul_inv_cancel₀ hq0) n hδ
      ↔ theta q hq0 n y ∈ traceRadical (⇑(SeminormalRep.wtrace q hq0 hq2 n)) := by
  rw [← theta_mem_tlKernelPulled_iff hq0 hq2 hδ n, theta_theta]

/-- **`θ(tlKernelPulled) ⊆ rad(wtrace)`** — the twisted inclusion, as a corollary. -/
theorem theta_mem_rad {q : K} (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    {δ : K} (hδ : q * δ = q ^ 2 + 1) (n : ℕ) {x : Hecke K q q⁻¹ n}
    (hx : x ∈ tlKernelPulled (mul_inv_cancel₀ hq0) n hδ) :
    theta q hq0 n x ∈ traceRadical (⇑(SeminormalRep.wtrace q hq0 hq2 n)) :=
  (mem_tlKernelPulled_iff hq0 hq2 hδ n x).mp hx


omit [CharZero K] in
/-- `q · (q + q⁻¹) = q² + 1`: the loop value `δ = q + q⁻¹` in the cleared form the skein
quotient takes. -/
theorem q_mul_delta {q : K} (hq0 : q ≠ 0) : q * (q + q⁻¹) = q ^ 2 + 1 := by
  rw [mul_add, mul_inv_cancel₀ hq0, sq]

/-- **Part 3 over any `CharZero` field**: the skein relator `U₁U₂U₁ - q²U₁` lies in `ker π`
but not in the trace radical.  (Field form; the ring form is `ker_not_le_radOf_two`.) -/
theorem ker_not_le_rad_two {q : K} (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
    {δ : K} (hδ : q * δ = q ^ 2 + 1) :
    ∃ x ∈ tlKernelPulled (mul_inv_cancel₀ hq0) 2 hδ,
      x ∉ traceRadical (⇑(SeminormalRep.wtrace q hq0 hq2 2)) := by
  refine ⟨skeinRelator q hq0, skeinRelator_mem q δ hq0 hδ, fun hx => ?_⟩
  have hvan := (TraceQuotGeneric.mem_rad_iff_twoRow_blocks_vanish hq0 hq2 2
    (skeinRelator q hq0)).mp hx threeRow threeRow_card threeRow_rowLen_two
  rw [seminormalRep_skeinRelator_oneRow q hq0 hq2 threeRow_card threeRow_rowLen_one] at hvan
  obtain ⟨T⟩ : Nonempty (QOU.Mathlib.StandardYoungTableau threeRow) := inferInstance
  have h0 := congrFun (congrFun hvan T) T
  rw [Algebra.algebraMap_eq_smul_one, Matrix.smul_apply, Matrix.one_apply_eq, smul_eq_mul,
    mul_one, Matrix.zero_apply] at h0
  have h4 : q ^ 4 ≠ 1 := hq2 4 (by norm_num)
  have h6 : q ^ 6 ≠ 1 := hq2 6 (by norm_num)
  have ha : q ^ 2 + 1 ≠ 0 := fun h => h4 (by linear_combination (q ^ 2 - 1) * h)
  have hb : (q ^ 2 + 1) ^ 2 - q ^ 2 ≠ 0 := fun h => h6 (by linear_combination (q ^ 2 - 1) * h)
  exact mul_ne_zero ha hb h0

/-- **`thm:hecke-radical-is-tl-kernel`, field form.**  With `δ = q + q⁻¹`:
`π(σ_i) = e_i - q⁻¹`; `y ∈ ker π ↔ θ y ∈ rad` and `θ ∘ θ = id` (so `ker π = θ(rad)`);
an algebra isomorphism `H_n(q)/rad ≃ₐ TL_{n+1}(δ)` sends `σ_i + rad ↦ q - e_i`, where the
quotient map kills exactly `rad`; and at `n = 2` some element of `ker π` is not in `rad`.
The commutative-ring statement is
`QOU.MassTheory.Backing.HeckeRadicalIsTlKernel.hecke_radical_is_tl_kernel`. -/
theorem hecke_radical_is_tl_kernel_field {q : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    (∀ i : Fin n, skeinToTL (mul_inv_cancel₀ hq0) n (δ := q + q⁻¹) (q_mul_delta hq0) (Hecke.σ K q q⁻¹ n i)
        = e K (q + q⁻¹) adjFin i - algebraMap K _ q⁻¹)
    ∧ (∀ y : Hecke K q q⁻¹ n, y ∈ tlKernelPulled (mul_inv_cancel₀ hq0) n (δ := q + q⁻¹) (q_mul_delta hq0)
        ↔ theta q hq0 n y ∈ traceRadical (⇑(SeminormalRep.wtrace q hq0 hq2 n)))
    ∧ (∀ x : Hecke K q q⁻¹ n, theta q hq0 n (theta q hq0 n x) = x)
    ∧ (∀ x : Hecke K q q⁻¹ n,
        proj q hq0 hq2 n x = 0 ↔ x ∈ traceRadical (⇑(SeminormalRep.wtrace q hq0 hq2 n)))
    ∧ (∃ Φ : Quot q hq0 hq2 n ≃ₐ[K] TLFin K (q + q⁻¹) n, ∀ i : Fin n,
        Φ (proj q hq0 hq2 n (Hecke.σ K q q⁻¹ n i)) = algebraMap K _ q - e K (q + q⁻¹) adjFin i)
    ∧ (∃ x ∈ tlKernelPulled (mul_inv_cancel₀ hq0) 2 (δ := q + q⁻¹) (q_mul_delta hq0),
        x ∉ traceRadical (⇑(SeminormalRep.wtrace q hq0 hq2 2))) :=
  ⟨skeinToTL_σ hq0 n, mem_tlKernelPulled_iff hq0 hq2 _ n, theta_theta q hq0 n,
    proj_eq_zero_iff hq0 hq2 n, ⟨traceQuotTLEquiv hq0 hq2 n, traceQuotTLEquiv_σ hq0 hq2 n⟩,
    ker_not_le_rad_two hq0 hq2 _⟩

/-! ## Over a commutative ring

Everything above holds over a commutative ring with `q * qi = 1`, `GenericUnits q` and block
separation by unit differences, with `δ = q + qi`.  The skein map is the same composite
(`carrierEquiv` then the Coxeter presentation then `heckeToTL`); only the three scalar identities
of `carrierEquiv` are proved from `q * qi = 1` instead of by `field_simp`. -/

section RingForm

open QOU.SchurWeyl.TraceQuotGeneric (BlockSeparation hq21_of_genericUnits hgen_of_genericUnits
  mem_rad_iff_twoRow_blocks_vanishOf TwoRowIdx)
open QOU.Mathlib (StandardYoungTableau)
open QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.TableauCells QOU.SchurWeyl.Seminormal

variable {R : Type*} [CommRing R]

/-- **`H^skein_n(q) ≃ₐ HeckeAlgebra R q² (Aₙ n)`** over a commutative ring, for `q * qi = 1`. -/
noncomputable def skeinCoxeterEquivOf {q qi : R} (hqi : q * qi = 1) (n : ℕ) :
    Hecke R q qi n ≃ₐ[R] HeckeAlgebra R (q ^ 2) (AMat n) :=
  (QOU.SchurWeyl.skeinIwahoriEquiv hqi n).trans (coxeterCarrierEquiv R (q ^ 2) n)

@[simp] theorem skeinCoxeterEquivOf_σ {q qi : R} (hqi : q * qi = 1) (n : ℕ) (i : Fin n) :
    skeinCoxeterEquivOf hqi n (Hecke.σ R q qi n i) = qi • T R (q ^ 2) (AMat n) i := by
  simp only [skeinCoxeterEquivOf, AlgEquiv.trans_apply, QOU.SchurWeyl.skeinIwahoriEquiv,
    QOU.SchurWeyl.carrierEquiv,
    AlgEquiv.ofAlgHom_apply, QOU.SchurWeyl.toIwahori, QOU.SchurWeyl.Hecke.lift_σ, map_smul,
    coxeterCarrierEquiv_σ]

/-- **The skein Temperley–Lieb quotient map** over a commutative ring, `δ = q + qi`. -/
noncomputable def skeinToTLOf {q qi : R} (hqi : q * qi = 1) (n : ℕ) :
    Hecke R q qi n →ₐ[R] TemperleyLiebAlgebra R (q + qi) (adjFin (n := n)) :=
  (heckeToTL (v := q) (δ := q + qi) (M := AMat n) (Adj := adjFin) (by linear_combination hqi)
      (isTypeADiagram_AMat n)).comp (skeinCoxeterEquivOf hqi n).toAlgHom

/-- The pulled-back Temperley–Lieb kernel, over a commutative ring. -/
noncomputable def tlKernelPulledOf {q qi : R} (hqi : q * qi = 1) (n : ℕ) :
    TwoSidedIdeal (Hecke R q qi n) :=
  TwoSidedIdeal.ker (skeinToTLOf hqi n).toRingHom

theorem skeinToTLOf_σ {q qi : R} (hqi : q * qi = 1) (n : ℕ) (i : Fin n) :
    skeinToTLOf hqi n (Hecke.σ R q qi n i) = e R (q + qi) adjFin i - algebraMap R _ qi := by
  show heckeToTL _ (isTypeADiagram_AMat n) (skeinCoxeterEquivOf hqi n (Hecke.σ R q qi n i)) = _
  rw [skeinCoxeterEquivOf_σ, map_smul, heckeToTL_T, u, smul_sub, smul_smul,
    show qi * q = 1 by rw [mul_comm]; exact hqi, one_smul, Algebra.algebraMap_eq_smul_one]

/-- **The involution `θ : σ_i ↦ (q − qi) − σ_i`** over a commutative ring. -/
noncomputable def thetaOf {q qi : R} (hqi : q * qi = 1) (n : ℕ) : Hecke R q qi n →ₐ[R] Hecke R q qi n :=
  Hecke.lift R q qi n (fun i => (q - qi) • 1 - Hecke.σ R q qi n i)
    (fun i => by
      rw [hqi, one_smul]
      exact TLKernelConvention.twist_quad _ (Hecke.σ_quadratic_qou R q qi n hqi i))
    (fun i hi => TLKernelConvention.twist_braid _ (Hecke.σ_quadratic_qou R q qi n hqi _)
      (Hecke.σ_quadratic_qou R q qi n hqi _) (Hecke.σ_braid R q qi n i hi))
    (fun i j h => TLKernelConvention.twist_comm _ (Hecke.σ_commute R q qi n i j h))

@[simp] theorem thetaOf_σ {q qi : R} (hqi : q * qi = 1) (n : ℕ) (i : Fin n) :
    thetaOf hqi n (Hecke.σ R q qi n i) = (q - qi) • 1 - Hecke.σ R q qi n i :=
  Hecke.lift_σ R q qi n _ _ _ _ i

theorem thetaOf_theta {q qi : R} (hqi : q * qi = 1) (n : ℕ) (x : Hecke R q qi n) :
    thetaOf hqi n (thetaOf hqi n x) = x := by
  have h : (thetaOf hqi n).comp (thetaOf hqi n) = AlgHom.id R _ := by
    apply Hecke.hom_ext
    intro i
    simp only [AlgHom.comp_apply, thetaOf_σ, map_sub, map_smul, map_one, AlgHom.id_apply]
    abel
  exact congrArg (fun φ : Hecke R q qi n →ₐ[R] Hecke R q qi n => φ x) h

theorem skeinToTLOf_theta_σ {q qi : R} (hqi : q * qi = 1) (n : ℕ) (i : Fin n) :
    skeinToTLOf hqi n (thetaOf hqi n (Hecke.σ R q qi n i))
      = algebraMap R _ q - e R (q + qi) adjFin i := by
  rw [thetaOf_σ, map_sub, map_smul, map_one, skeinToTLOf_σ, Algebra.algebraMap_eq_smul_one,
    Algebra.algebraMap_eq_smul_one]
  module

/-- **The `θ`-twisted skein map is `heckeToTLGenericOf`**, over a commutative ring. -/
theorem skeinToTLOf_comp_theta {q qi : R} (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (hsep : BlockSeparation q n) :
    (skeinToTLOf hqi n).comp (thetaOf hqi n) = heckeToTLGenericOf hqi hq2 n hsep := by
  apply Hecke.hom_ext
  intro i
  rw [AlgHom.comp_apply, skeinToTLOf_theta_σ, heckeToTLGenericOf_σ]

theorem heckeToTLGenericOf_eq_zero_iff {q qi : R} (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (hsep : BlockSeparation q n)
    (x : Hecke R q qi n) :
    heckeToTLGenericOf hqi hq2 n hsep x = 0
      ↔ x ∈ traceRadical (⇑(SeminormalRep.wtraceOf q qi hqi hq2 n)) := by
  rw [← projOf_eq_zero_iff hqi hq2 n x]
  show (traceQuotTLEquivOf hqi hq2 n hsep) (projOf q qi hqi hq2 n x) = 0 ↔ _
  exact map_eq_zero_iff _ (traceQuotTLEquivOf hqi hq2 n hsep).injective

/-- **`x ∈ rad(wtraceOf) ↔ θ x ∈ tlKernelPulledOf`**, over a commutative ring. -/
theorem thetaOf_mem_tlKernelPulledOf_iff {q qi : R} (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (hsep : BlockSeparation q n)
    (x : Hecke R q qi n) :
    thetaOf hqi n x ∈ tlKernelPulledOf hqi n
      ↔ x ∈ traceRadical (⇑(SeminormalRep.wtraceOf q qi hqi hq2 n)) := by
  rw [tlKernelPulledOf, TwoSidedIdeal.mem_ker,
    ← heckeToTLGenericOf_eq_zero_iff hqi hq2 n hsep x, ← skeinToTLOf_comp_theta hqi hq2 n hsep]
  rfl

/-- **`tlKernelPulledOf = θ(rad(wtraceOf))`**, over a commutative ring. -/
theorem mem_tlKernelPulledOf_iff {q qi : R} (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (hsep : BlockSeparation q n)
    (y : Hecke R q qi n) :
    y ∈ tlKernelPulledOf hqi n
      ↔ thetaOf hqi n y ∈ traceRadical (⇑(SeminormalRep.wtraceOf q qi hqi hq2 n)) := by
  rw [← thetaOf_mem_tlKernelPulledOf_iff hqi hq2 n hsep, thetaOf_theta]

/-- The Temperley–Lieb relator `U₀U₁U₀ − q²U₀`, `U_i = q σ_i + 1`, on the skein carrier. -/
noncomputable def skeinRelatorOf (q qi : R) : Hecke R q qi 2 :=
  (q • Hecke.σ R q qi 2 0 + 1) * (q • Hecke.σ R q qi 2 1 + 1) * (q • Hecke.σ R q qi 2 0 + 1)
    - algebraMap R (Hecke R q qi 2) (q ^ 2) * (q • Hecke.σ R q qi 2 0 + 1)

/-- **The relator lies in the pulled-back Temperley–Lieb kernel.** -/
theorem skeinRelatorOf_mem {q qi : R} (hqi : q * qi = 1) :
    skeinRelatorOf q qi ∈ tlKernelPulledOf hqi 2 := by
  rw [tlKernelPulledOf, TwoSidedIdeal.mem_ker]
  have hU : ∀ i : Fin 2, skeinToTLOf hqi 2 (q • Hecke.σ R q qi 2 i + 1)
      = q • e R (q + qi) adjFin i := by
    intro i
    rw [map_add, map_smul, map_one, skeinToTLOf_σ, smul_sub, Algebra.algebraMap_eq_smul_one,
      smul_smul, hqi, one_smul, sub_add_cancel]
  show skeinToTLOf hqi 2 (skeinRelatorOf q qi) = 0
  simp only [skeinRelatorOf, map_sub, map_mul, AlgHom.commutes, hU,
    Algebra.algebraMap_eq_smul_one, map_smul, map_one]
  have hadj : e R (q + qi) adjFin (0 : Fin 2) * e R (q + qi) adjFin 1
      * e R (q + qi) adjFin 0 = e R (q + qi) adjFin 0 :=
    e_adjacent (show adjFin (0 : Fin 2) 1 from Or.inl rfl)
  simp only [smul_mul_assoc, mul_smul_comm, one_mul, smul_smul, hadj]
  rw [← sub_smul, show q * (q * q) - q * q ^ 2 = 0 by ring, zero_smul]

/-- **On a one-row shape every generator matrix is the scalar `q`**, over a ring. -/
theorem genMat_eq_smul_one_of_oneRow_ring {μ : YoungDiagram} (q : R) (hq : IsUnit q)
    (hq2 : GenericParameter.GenericUnits q) (h : μ.rowLen 1 = 0) (k : ℕ) (hk : 1 ≤ k)
    (hkn : k + 1 ≤ μ.cells.card) :
    genMat q k hk hkn = q • (1 : Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) R) := by
  ext T' T
  by_cases hTT : T' = T
  · subst hTT
    rw [genMat_diag, TLKernelConvention.axialDist_eq_one_of_oneRow h T' hk hkn,
      seminormalParam_one_of_isUnit q hq (hq2.isUnit (by norm_num))]
    simp
  · rw [genMat_of_not_admissible q k hk hkn hTT
      (TLKernelConvention.not_swapAdmissible_of_oneRow h T hk hkn)]
    simp [hTT]

/-- **On a one-row shape the relator is the scalar `(q² + 1)((q² + 1)² − q²)`**, over a ring. -/
theorem seminormalRepOf_skeinRelatorOf_oneRow {q qi : R} (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) {μ : YoungDiagram} (hN : μ.cells.card = 2 + 1)
    (h : μ.rowLen 1 = 0) :
    seminormalRepOf q qi hqi hq2 2 hN (skeinRelatorOf q qi)
      = algebraMap R (Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) R)
          ((q ^ 2 + 1) * ((q ^ 2 + 1) ^ 2 - q ^ 2)) := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  have hU : ∀ i : Fin 2, seminormalRepOf q qi hqi hq2 2 hN (q • Hecke.σ R q qi 2 i + 1)
      = algebraMap R _ (q ^ 2 + 1) := by
    intro i
    rw [map_add, map_smul, map_one, seminormalRepOf_σ]
    show q • genMat q ((i : ℕ) + 1) _ _ + 1 = _
    rw [genMat_eq_smul_one_of_oneRow_ring q hq hq2 h, smul_smul, map_add, map_one,
      Algebra.algebraMap_eq_smul_one, sq]
  simp only [skeinRelatorOf, map_sub, map_mul, AlgHom.commutes, hU]
  simp only [← map_mul, ← map_sub]
  congr 1
  ring

/-- **Part 3 over a commutative ring**: the relator lies in `ker π` but not in the trace
radical.  The one-row block sees the scalar `(q² + 1)((q² + 1)² − q²)`, a unit because
`(1 − q²)(q² + 1) = 1 − q⁴` and `(1 − q²)((q² + 1)² − q²) = 1 − q⁶`. -/
theorem ker_not_le_radOf_two [Nontrivial R] {q qi : R} (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (hsep : BlockSeparation q 2) :
    ∃ x ∈ tlKernelPulledOf hqi 2,
      x ∉ traceRadical (⇑(SeminormalRep.wtraceOf q qi hqi hq2 2)) := by
  refine ⟨skeinRelatorOf q qi, skeinRelatorOf_mem hqi, fun hx => ?_⟩
  obtain ⟨lam, hlam⟩ := QOU.Mathlib.exists_partitionShape_eq TLKernelConvention.threeRow
    TLKernelConvention.threeRow_card
  have hvan := (mem_rad_iff_twoRow_blocks_vanishOf q qi hqi hq2 2 hsep (skeinRelatorOf q qi)).mp
    hx ⟨lam, by rw [hlam]; exact TLKernelConvention.threeRow_rowLen_two⟩
  have hgen := hgen_of_genericUnits hq2
  have h1 : (QOU.Mathlib.partitionShape lam).rowLen 1 = 0 := by
    rw [hlam]; exact TLKernelConvention.threeRow_rowLen_one
  rw [seminormalRepOf_skeinRelatorOf_oneRow hqi hq2 _ h1] at hvan
  obtain ⟨T⟩ : Nonempty (StandardYoungTableau (QOU.Mathlib.partitionShape lam)) := inferInstance
  have h0 := congrFun (congrFun hvan T) T
  rw [Algebra.algebraMap_eq_smul_one, Matrix.smul_apply, Matrix.one_apply_eq, smul_eq_mul,
    mul_one, Matrix.zero_apply] at h0
  have ha : IsUnit (q ^ 2 + 1) := hq21_of_genericUnits hq2
  have hb : IsUnit ((q ^ 2 + 1) ^ 2 - q ^ 2) := by
    have h := hgen 3 (by norm_num)
    have he : 1 - (q ^ 2) ^ 3 = ((q ^ 2 + 1) ^ 2 - q ^ 2) * (1 - q ^ 2) := by ring
    rw [he] at h
    exact isUnit_of_mul_isUnit_left h
  exact not_isUnit_zero (h0 ▸ ha.mul hb)

end RingForm

end QOU.IwahoriHecke.TLKernelEquality
