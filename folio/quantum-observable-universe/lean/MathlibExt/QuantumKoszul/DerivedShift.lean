import Mathlib.Algebra.Homology.DerivedCategory.Ext.EnoughProjectives
import Mathlib.Algebra.Homology.DerivedCategory.Ext.ExactSequences
import Mathlib.Algebra.Homology.ShortComplex.Ab
import Mathlib.Algebra.Homology.ShortComplex.ExactFunctor
import Mathlib.CategoryTheory.Abelian.LeftDerived

/-!
# The Ext groups below the top one are derived functors of the top one

Let `C` be an abelian category with enough projectives and `M` an object such that, for some `d`,

* `Extⁱ (M, P) = 0` for every projective `P` and every `i < d`,
* `Extᵈ⁺¹ (M, N) = 0` for every `N`.

Then `Extᵈ (M, -)` is right exact, and its `j`-th left derived functor at `N` is `Extᵈ⁻ʲ (M, N)` for `j ≤ d`, and zero
for `j > d`. This is the formal part of Van den Bergh duality.
-/

set_option autoImplicit false

open CategoryTheory Abelian Category Limits

noncomputable section

namespace MathlibExt.QuantumKoszul

universe w v u

variable {C : Type u} [Category.{v} C] [Abelian C] [HasExt.{w} C]

/-- `Extⁱ (M, P) = 0` for projective `P` and `i < d`, and `Extᵈ⁺¹ (M, -) = 0`. -/
structure DualityAt (M : C) (d : ℕ) : Prop where
  low : ∀ (P : C) [Projective P] (i : ℕ), i < d → ∀ x : Ext M P i, x = 0
  high : ∀ (N : C) (x : Ext M N (d + 1)), x = 0

section Syzygy

omit [HasExt.{w} C]

variable {N : C} (P : ProjectiveResolution N)

/-- The syzygies: `N`, and then the cokernels of the differentials. -/
def syz : ℕ → C
  | 0 => N
  | n + 1 => P.complex.opcycles (n + 1)

/-- `P_{n} → syz n`. -/
def toSyz : ∀ n, P.complex.X n ⟶ syz P n
  | 0 => P.π.f 0
  | n + 1 => P.complex.pOpcycles (n + 1)

/-- `syz (n + 1) → P_n`. -/
def fromSyz (n : ℕ) : syz P (n + 1) ⟶ P.complex.X n := P.complex.fromOpcycles (n + 1) n

theorem toSyz_fromSyz (n : ℕ) : toSyz P (n + 1) ≫ fromSyz P n = P.complex.d (n + 1) n :=
  P.complex.p_fromOpcycles _ _

instance (n : ℕ) : Epi (toSyz P n) := by
  cases n with
  | zero => exact inferInstanceAs (Epi (P.π.f 0))
  | succ n => exact inferInstanceAs (Epi (P.complex.pOpcycles (n + 1)))

theorem d_toSyz (n : ℕ) : P.complex.d (n + 1) n ≫ toSyz P n = 0 := by
  cases n with
  | zero => exact P.complex_d_comp_π_f_zero
  | succ n => exact P.complex.d_pOpcycles _ _

theorem exact_d_toSyz (n : ℕ) : (ShortComplex.mk _ _ (d_toSyz P n)).Exact := by
  cases n with
  | zero => exact P.exact₀
  | succ n =>
    exact ShortComplex.exact_of_g_is_cokernel _ (P.complex.opcyclesIsCokernel (n + 1 + 1) (n + 1) (by simp))

theorem fromSyz_toSyz (n : ℕ) : fromSyz P n ≫ toSyz P n = 0 := by
  rw [← cancel_epi (toSyz P (n + 1)), ← assoc, toSyz_fromSyz, d_toSyz, comp_zero]

instance (n : ℕ) : Mono (fromSyz P n) := by
  have : (P.complex.sc' (n + 1 + 1) (n + 1) n).Exact :=
    (P.complex.exactAt_iff' (n + 1 + 1) (n + 1) n (by simp) (by simp)).1 (P.complex_exactAt_succ n)
  refine Preadditive.mono_of_cancel_zero _ fun {G} g hg => ?_
  obtain ⟨A, π, hπ, x, hx⟩ := surjective_up_to_refinements_of_epi (toSyz P (n + 1)) g
  obtain ⟨B, ρ, hρ, y, hy⟩ := this.exact_up_to_refinements x (by
    change x ≫ P.complex.d (n + 1) n = 0
    rw [← toSyz_fromSyz, ← assoc, ← hx, assoc, hg, comp_zero])
  have hy' : ρ ≫ x = y ≫ P.complex.d (n + 1 + 1) (n + 1) := hy
  rw [← cancel_epi π, ← cancel_epi ρ, hx, ← assoc, hy', assoc, d_toSyz, comp_zero, comp_zero, comp_zero]

/-- `0 → syz (n + 1) → P_n → syz n → 0`. -/
theorem syz_shortExact (n : ℕ) : (ShortComplex.mk _ _ (fromSyz_toSyz P n)).ShortExact where
  exact := by
    let φ : ShortComplex.mk _ _ (d_toSyz P n) ⟶ ShortComplex.mk _ _ (fromSyz_toSyz P n) :=
      { τ₁ := toSyz P (n + 1), τ₂ := 𝟙 _, τ₃ := 𝟙 _
        comm₁₂ := by dsimp; rw [toSyz_fromSyz, comp_id] }
    exact (ShortComplex.exact_iff_of_epi_of_isIso_of_mono φ).1 (exact_d_toSyz P n)

end Syzygy

section Shift

variable {M : C} {d : ℕ} (h : DualityAt M d) {N : C} (P : ProjectiveResolution N)

include h

/-- `Extⁱ (M, syz n) ≃ Extⁱ⁺¹ (M, syz (n + 1))` for `i + 1 < d`. -/
theorem shift_bijective (n i : ℕ) (hi : i + 1 < d) : Function.Bijective fun x : Ext M (syz P n) i =>
    x.comp (syz_shortExact P n).extClass (rfl : i + 1 = i + 1) := by
  constructor
  · refine (injective_iff_map_eq_zero (AddMonoidHom.mk' (fun x : Ext M (syz P n) i =>
      x.comp (syz_shortExact P n).extClass (rfl : i + 1 = i + 1)) fun x y => Ext.add_comp _ _ _ _)).2 fun x hx => ?_
    obtain ⟨y, rfl⟩ := Ext.covariant_sequence_exact₃ M (syz_shortExact P n) x rfl hx
    rw [h.low (P.complex.X n) i (by omega) y, Ext.zero_comp]
  · intro x
    obtain ⟨y, hy⟩ := Ext.covariant_sequence_exact₁ M (syz_shortExact P n) x (h.low (P.complex.X n) (i + 1) hi _) rfl
    exact ⟨y, hy⟩

omit h in
theorem ext_map_comp {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z) (n : ℕ) (x : Ext M X n) :
    (x.comp (Ext.mk₀ f) (add_zero n)).comp (Ext.mk₀ g) (add_zero n) = x.comp (Ext.mk₀ (f ≫ g)) (add_zero n) := by
  rw [Ext.comp_assoc_of_third_deg_zero, Ext.mk₀_comp_mk₀]

/-- `Extᵈ (M, -)` is right exact. -/
theorem top_map_surjective (n : ℕ) (x : Ext M (syz P n) d) :
    ∃ y : Ext M (P.complex.X n) d, y.comp (Ext.mk₀ (toSyz P n)) (add_zero d) = x :=
  Ext.covariant_sequence_exact₃ M (syz_shortExact P n) x rfl (h.high _ _)

theorem top_map_ker (n : ℕ) (x : Ext M (P.complex.X n) d) (hx : x.comp (Ext.mk₀ (toSyz P n)) (add_zero d) = 0) :
    ∃ y : Ext M (P.complex.X (n + 1)) d, y.comp (Ext.mk₀ (P.complex.d (n + 1) n)) (add_zero d) = x := by
  obtain ⟨z, rfl⟩ := Ext.covariant_sequence_exact₂ M (syz_shortExact P n) x hx
  obtain ⟨y, rfl⟩ := top_map_surjective h P (n + 1) z
  exact ⟨y, by rw [← toSyz_fromSyz, ← ext_map_comp]⟩

/-- The classes in `Extᵈ (M, syz (n + 1))` that vanish in `Extᵈ (M, P_n)`. -/
def topKer (M : C) (d : ℕ) (n : ℕ) : AddSubgroup (Ext M (syz P (n + 1)) d) :=
  AddMonoidHom.ker ((Ext.mk₀ (fromSyz P n)).postcomp M (add_zero d))

omit h in
theorem mem_topKer (n : ℕ) (x : Ext M (syz P (n + 1)) d) :
    x ∈ topKer P M d n ↔ x.comp (Ext.mk₀ (fromSyz P n)) (add_zero d) = 0 := Iff.rfl

/-- The homology of `Extᵈ (M, P_•)` at `n + 1`. -/
def homologyEquiv (n : ℕ) :
    (((extFunctorObj M d).mapHomologicalComplex _).obj P.complex).homology (n + 1) ≃+ topKer P M d n := by
  let S : ShortComplex AddCommGrpCat.{w} :=
    ((((extFunctorObj M d).mapHomologicalComplex _).obj P.complex).sc' (n + 1 + 1) (n + 1) n)
  let θ : AddMonoidHom.ker S.g.hom →+ topKer P M d n := AddMonoidHom.mk'
    (fun x => ⟨Ext.comp (show Ext M (P.complex.X (n + 1)) d from x.1) (Ext.mk₀ (toSyz P (n + 1))) (add_zero d), by
      rw [mem_topKer, ext_map_comp, toSyz_fromSyz]
      exact x.2⟩) fun x y => Subtype.ext (Ext.add_comp _ _ _ (add_zero d))
  have hθ : Function.Surjective θ := fun y => by
    obtain ⟨x, hx⟩ := top_map_surjective h P (n + 1) y.1
    refine ⟨⟨x, ?_⟩, Subtype.ext hx⟩
    change x.comp (Ext.mk₀ (P.complex.d (n + 1) n)) (add_zero d) = 0
    rw [← toSyz_fromSyz, ← ext_map_comp, hx]
    exact y.2
  have hker : AddMonoidHom.range S.abToCycles = θ.ker := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      refine Subtype.ext ?_
      change ((show Ext M (P.complex.X (n + 1 + 1)) d from y).comp (Ext.mk₀ (P.complex.d (n + 1 + 1) (n + 1)))
        (add_zero d)).comp (Ext.mk₀ (toSyz P (n + 1))) (add_zero d) = 0
      rw [ext_map_comp, d_toSyz, Ext.mk₀_zero, Ext.comp_zero]
    · intro hx
      obtain ⟨y, hy⟩ := top_map_ker h P (n + 1) x.1 (congrArg Subtype.val hx)
      exact ⟨y, Subtype.ext hy⟩
  exact (HomologicalComplex.homologyIsoSc' _ (n + 1 + 1) (n + 1) n (by simp) (by simp) ≪≫
    S.abHomologyIso).addCommGroupIsoToAddEquiv.trans
      ((QuotientAddGroup.quotientAddEquivOfEq hker).trans (QuotientAddGroup.quotientKerEquivOfSurjective θ hθ))

/-- `Extⁱ (M, syz n)`, with `i + 1 = d`, is the kernel of `Extᵈ (M, syz (n + 1)) → Extᵈ (M, P_n)`. -/
def bottomEquiv (n i : ℕ) (hi : i + 1 = d) : Ext M (syz P n) i ≃+ topKer P M d n :=
  AddEquiv.ofBijective (AddMonoidHom.mk' (fun x : Ext M (syz P n) i =>
    (⟨x.comp (syz_shortExact P n).extClass hi, by
      rw [mem_topKer, Ext.comp_assoc_of_third_deg_zero]
      exact (congrArg (fun z => x.comp z hi) (syz_shortExact P n).extClass_comp).trans (Ext.comp_zero _ _ _ _ _)⟩ :
      topKer P M d n)) fun x y => Subtype.ext (Ext.add_comp _ _ _ hi)) (by
  constructor
  · refine (injective_iff_map_eq_zero _).2 fun x hx => ?_
    obtain ⟨y, rfl⟩ := Ext.covariant_sequence_exact₃ M (syz_shortExact P n) x hi (congrArg Subtype.val hx)
    rw [h.low (P.complex.X n) i (by omega) y, Ext.zero_comp]
  · intro x
    obtain ⟨y, hy⟩ := Ext.covariant_sequence_exact₁ M (syz_shortExact P n) x.1 x.2 hi
    exact ⟨y, Subtype.ext hy⟩)

/-- `Extⁱ (M, N) ≃ Extⁱ⁺ⁿ (M, syz n)` for `i + n < d`. -/
def shiftEquiv (i : ℕ) : ∀ n, i + n < d → (Ext M N i ≃+ Ext M (syz P n) (i + n))
  | 0, _ => AddEquiv.refl _
  | n + 1, hn => (shiftEquiv i n (by omega)).trans (AddEquiv.ofBijective (AddMonoidHom.mk' (fun x =>
      x.comp (syz_shortExact P n).extClass (rfl : i + n + 1 = i + n + 1)) fun x y => Ext.add_comp _ _ _ rfl)
        (shift_bijective h P n (i + n) hn))

/-- `Hom (M, syz (n + 1)) = 0`. -/
theorem hom_syz_eq_zero (hd : 0 < d) (n : ℕ) (x : Ext M (syz P (n + 1)) 0) : x = 0 := by
  obtain ⟨f, rfl⟩ := (Ext.mk₀_bijective _ _).2 x
  have : f ≫ fromSyz P n = 0 := (Ext.mk₀_bijective _ _).1 ((h.low (P.complex.X n) 0 hd _).trans (Ext.mk₀_zero _ _).symm)
  rw [zero_of_comp_mono _ this, Ext.mk₀_zero]

/-- `Extⁱ (M, syz (n + i + 1)) = 0` for `i < d`. -/
theorem ext_syz_eq_zero (i : ℕ) : ∀ (n : ℕ), i < d → ∀ x : Ext M (syz P (n + i + 1)) i, x = 0 := by
  induction i with
  | zero => exact fun n hi x => hom_syz_eq_zero h P hi _ x
  | succ i ih =>
    intro n hi x
    obtain ⟨y, rfl⟩ := (shift_bijective h P (n + i + 1) i hi).2 x
    dsimp only
    rw [ih n (by omega) y, Ext.zero_comp]

section Derived

variable [HasProjectiveResolutions C]

/-- **The left derived functors of `Extᵈ (M, -)`** below the top degree: `L_{j} (N) = Extⁱ (M, N)` for `i + j = d`. -/
def derivedEquiv (i j : ℕ) (hij : i + (j + 1) = d) :
    ((extFunctorObj M d).leftDerived (j + 1)).obj N ≃+ Ext M N i :=
  (P.isoLeftDerivedObj (extFunctorObj M d) (j + 1)).addCommGroupIsoToAddEquiv.trans
    ((homologyEquiv h P j).trans ((bottomEquiv h P j (i + j) hij).symm.trans (shiftEquiv h P i j (by omega)).symm))

omit h in
/-- They vanish beyond `d`. -/
theorem derived_eq_zero (h : DualityAt M d) (j : ℕ) (hj : d < j) (x : ((extFunctorObj M d).leftDerived j).obj N) :
    x = 0 := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_lt hj
  let P := projectiveResolution N
  let e := (P.isoLeftDerivedObj (extFunctorObj M d) (d + n + 1)).addCommGroupIsoToAddEquiv.trans (homologyEquiv h P (d + n))
  suffices hz : ∀ y : topKer P M d (d + n), y = 0 from e.injective ((hz _).trans (map_zero e).symm)
  intro y
  rcases Nat.eq_zero_or_pos d with rfl | hd
  · obtain ⟨f, hf⟩ := (Ext.mk₀_bijective _ _).2 y.1
    have h1 := y.2
    rw [mem_topKer, ← hf, Ext.mk₀_comp_mk₀] at h1
    have h2 : f ≫ fromSyz P (0 + n) = 0 := (Ext.mk₀_bijective _ _).1 (h1.trans (Ext.mk₀_zero _ _).symm)
    exact Subtype.ext (by rw [← hf, zero_of_comp_mono _ h2, Ext.mk₀_zero]; rfl)
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hd.ne'
    refine (bottomEquiv h P _ d rfl).symm.injective ?_
    rw [map_zero]
    have key : ∀ m, m = n + d + 1 → ∀ x : Ext M (syz P m) d, x = 0 := by
      rintro _ rfl x
      exact ext_syz_eq_zero h P d n (Nat.lt_succ_self d) x
    exact key _ (by omega) _

omit h [HasProjectiveResolutions C] in
/-- `Extᵈ (M, -)` is right exact. -/
theorem top_rightExact [EnoughProjectives C] (h : DualityAt M d) :
    PreservesFiniteColimits (extFunctorObj M d : C ⥤ AddCommGrpCat.{w}) := by
  have t := (extFunctorObj M d : C ⥤ AddCommGrpCat.{w}).preservesFiniteColimits_tfae.out 0 3
  refine t.1 fun S hS => And.intro ?_ ?_
  · refine (ShortComplex.ab_exact_iff _).2 fun x hx => ?_
    exact Ext.covariant_sequence_exact₂ M hS x hx
  · refine (AddCommGrpCat.epi_iff_surjective _).2 fun x => ?_
    exact Ext.covariant_sequence_exact₃ M hS x rfl (h.high _ _)

omit h in
/-- **The zeroth derived functor** is `Extᵈ (M, -)`. -/
def derivedZeroEquiv [EnoughProjectives C] (h : DualityAt M d) (N : C) :
    ((extFunctorObj M d).leftDerived 0).obj N ≃+ Ext M N d :=
  haveI := top_rightExact h
  ((extFunctorObj M d).leftDerivedZeroIsoSelf.app N).addCommGroupIsoToAddEquiv

end Derived

end Shift

end MathlibExt.QuantumKoszul
