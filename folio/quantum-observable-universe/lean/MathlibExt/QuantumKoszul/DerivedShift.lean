import Mathlib.Algebra.Homology.DerivedCategory.Ext.EnoughProjectives
import Mathlib.Algebra.Homology.DerivedCategory.Ext.ExactSequences
import Mathlib.Algebra.Homology.ShortComplex.Ab
import Mathlib.Algebra.Homology.ShortComplex.ExactFunctor
import Mathlib.CategoryTheory.Abelian.LeftDerived
import MathlibExt.QuantumKoszul.ExtClassNaturality

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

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

section Map

variable {N' : C} {P} {P' : ProjectiveResolution N'} (f : N ⟶ N') (φ : P.complex ⟶ P'.complex)

/-- The map of syzygies induced by a map of resolutions. -/
def syzMap : ∀ n, syz P n ⟶ syz P' n
  | 0 => f
  | n + 1 => HomologicalComplex.opcyclesMap φ (n + 1)

theorem toSyz_syzMap (hφ : φ.f 0 ≫ P'.π.f 0 = P.π.f 0 ≫ f) (n : ℕ) :
    toSyz P n ≫ syzMap f φ n = φ.f n ≫ toSyz P' n := by
  cases n with
  | zero => exact hφ.symm
  | succ n => exact HomologicalComplex.p_opcyclesMap φ (n + 1)

theorem fromSyz_naturality (n : ℕ) : fromSyz P n ≫ φ.f n = syzMap f φ (n + 1) ≫ fromSyz P' n := by
  have h : toSyz P (n + 1) ≫ syzMap f φ (n + 1) = φ.f (n + 1) ≫ toSyz P' (n + 1) :=
    HomologicalComplex.p_opcyclesMap φ (n + 1)
  rw [← cancel_epi (toSyz P (n + 1)), ← assoc, ← assoc, toSyz_fromSyz, h, assoc, toSyz_fromSyz, φ.comm]

/-- The map of short exact sequences. -/
def syzHom (hφ : φ.f 0 ≫ P'.π.f 0 = P.π.f 0 ≫ f) (n : ℕ) :
    ShortComplex.mk _ _ (fromSyz_toSyz P n) ⟶ ShortComplex.mk _ _ (fromSyz_toSyz P' n) where
  τ₁ := syzMap f φ (n + 1)
  τ₂ := φ.f n
  τ₃ := syzMap f φ n
  comm₁₂ := (fromSyz_naturality f φ n).symm
  comm₂₃ := (toSyz_syzMap f φ hφ n).symm

end Map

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

omit h in
/-- The map from the homology of `Extᵈ (M, P_•)` at `n + 1` to `Extᵈ (M, syz (n + 1))`. -/
def topHom (M : C) (d : ℕ) (n : ℕ) :
    (((extFunctorObj M d).mapHomologicalComplex _).obj P.complex).homology (n + 1) ⟶
      (extFunctorObj M d).obj (syz P (n + 1)) :=
  HomologicalComplex.homologyι _ _ ≫ HomologicalComplex.descOpcycles _ ((extFunctorObj M d).map (toSyz P (n + 1)))
    (n + 1 + 1) (by simp) (by
      change (extFunctorObj M d).map _ ≫ (extFunctorObj M d).map _ = 0
      rw [← Functor.map_comp, d_toSyz, Functor.map_zero])

omit h in
theorem topHom_naturality (M : C) (d : ℕ) {N' : C} {P' : ProjectiveResolution N'} (f : N ⟶ N')
    (φ : P.complex ⟶ P'.complex) (n : ℕ) :
    HomologicalComplex.homologyMap (((extFunctorObj M d).mapHomologicalComplex _).map φ) (n + 1) ≫ topHom P' M d n =
      topHom P M d n ≫ (extFunctorObj M d).map (syzMap f φ (n + 1)) := by
  have e : toSyz P (n + 1) ≫ syzMap f φ (n + 1) = φ.f (n + 1) ≫ toSyz P' (n + 1) :=
    HomologicalComplex.p_opcyclesMap φ (n + 1)
  rw [topHom, topHom, HomologicalComplex.homologyι_naturality_assoc, assoc]
  congr 1
  rw [← cancel_epi (HomologicalComplex.pOpcycles _ _), HomologicalComplex.p_opcyclesMap_assoc,
    HomologicalComplex.p_descOpcycles, HomologicalComplex.p_descOpcycles_assoc, ← Functor.map_comp, e, Functor.map_comp]
  rfl

theorem topHom_injective (n : ℕ) : Function.Injective (topHom P M d n) := by
  let K := ((extFunctorObj M d).mapHomologicalComplex (ComplexShape.down ℕ)).obj P.complex
  refine (injective_iff_map_eq_zero (topHom P M d n).hom).2 fun z hz => ?_
  obtain ⟨x, hx⟩ := (AddCommGrpCat.epi_iff_surjective (K.pOpcycles (n + 1))).1 inferInstance (K.homologyι (n + 1) z)
  have h1 : (show Ext M (P.complex.X (n + 1)) d from x).comp (Ext.mk₀ (toSyz P (n + 1))) (add_zero d) = 0 := by
    have : (extFunctorObj M d).map (toSyz P (n + 1)) x = topHom P M d n z := by
      rw [topHom, ConcreteCategory.comp_apply]
      erw [← hx]
      rw [← ConcreteCategory.comp_apply, HomologicalComplex.p_descOpcycles]
      (try rfl)
    exact this.trans hz
  obtain ⟨y, hy⟩ := top_map_ker h P (n + 1) x h1
  have h2 : K.pOpcycles (n + 1) x = 0 := by
    rw [← show K.d (n + 1 + 1) (n + 1) y = x from hy, ← ConcreteCategory.comp_apply, HomologicalComplex.d_pOpcycles]
    rfl
  refine (AddCommGrpCat.mono_iff_injective (K.homologyι (n + 1))).1 inferInstance ?_
  rw [← hx, h2, map_zero]

theorem topHom_range (n : ℕ) (x : Ext M (syz P (n + 1)) d) :
    (∃ z, topHom P M d n z = x) ↔ x ∈ topKer P M d n := by
  let K := ((extFunctorObj M d).mapHomologicalComplex (ComplexShape.down ℕ)).obj P.complex
  have w : topHom P M d n ≫ (extFunctorObj M d).map (fromSyz P n) = 0 := by
    have : HomologicalComplex.descOpcycles K ((extFunctorObj M d).map (toSyz P (n + 1))) (n + 1 + 1) (by simp) (by
        change (extFunctorObj M d).map _ ≫ (extFunctorObj M d).map _ = 0
        rw [← Functor.map_comp, d_toSyz, Functor.map_zero]) ≫ (extFunctorObj M d).map (fromSyz P n) =
        K.fromOpcycles (n + 1) n := by
      rw [← cancel_epi (K.pOpcycles (n + 1)), HomologicalComplex.p_descOpcycles_assoc, ← Functor.map_comp, toSyz_fromSyz,
        HomologicalComplex.p_fromOpcycles]
      rfl
    rw [topHom, assoc]
    exact (congrArg (fun t => K.homologyι (n + 1) ≫ t) this).trans (K.homologyι_comp_fromOpcycles _ _)
  constructor
  · rintro ⟨z, rfl⟩
    exact ConcreteCategory.congr_hom w z
  · intro hx
    obtain ⟨y, hy⟩ := top_map_surjective h P (n + 1) x
    have hy0 : K.d (n + 1) n y = 0 := by
      change (show Ext M (P.complex.X (n + 1)) d from y).comp (Ext.mk₀ (P.complex.d (n + 1) n)) (add_zero d) = 0
      rw [← toSyz_fromSyz, ← ext_map_comp, hy]
      exact hx
    have ex : (ShortComplex.mk _ _ (K.homologyι_comp_fromOpcycles (n + 1) n)).Exact :=
      ShortComplex.exact_of_f_is_kernel _ (K.homologyIsKernel (n + 1) n (by simp))
    obtain ⟨z, hz⟩ := (ShortComplex.ab_exact_iff _).1 ex (K.pOpcycles (n + 1) y) (by
      change K.fromOpcycles (n + 1) n (K.pOpcycles (n + 1) y) = 0
      rw [← ConcreteCategory.comp_apply, HomologicalComplex.p_fromOpcycles, hy0])
    refine ⟨z, Eq.trans ?_ hy⟩
    rw [topHom, ConcreteCategory.comp_apply]
    erw [hz]
    rw [← ConcreteCategory.comp_apply, HomologicalComplex.p_descOpcycles]
    rfl

omit h in
/-- One step of the shift. -/
def stepHom (M : C) (n i : ℕ) : Ext M (syz P n) i →+ Ext M (syz P (n + 1)) (i + 1) :=
  AddMonoidHom.mk' (fun x => x.comp (syz_shortExact P n).extClass rfl) fun _ _ => Ext.add_comp _ _ _ rfl

omit h in
/-- The iterated shift `Extⁱ (M, N) → Extⁱ⁺ⁿ (M, syz n)`. -/
def shiftHom (M : C) (i : ℕ) : ∀ n, Ext M N i →+ Ext M (syz P n) (i + n)
  | 0 => AddMonoidHom.id _
  | n + 1 => (stepHom P M n (i + n)).comp (shiftHom M i n)

omit h in
theorem shiftHom_naturality (M : C) (i : ℕ) {N' : C} {P' : ProjectiveResolution N'} (f : N ⟶ N')
    (φ : P.complex ⟶ P'.complex) (hφ : φ.f 0 ≫ P'.π.f 0 = P.π.f 0 ≫ f) (n : ℕ) (x : Ext M N i) :
    shiftHom P' M i n (x.comp (Ext.mk₀ f) (add_zero i)) =
      (shiftHom P M i n x).comp (Ext.mk₀ (syzMap f φ n)) (add_zero (i + n)) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change (shiftHom P' M i n _).comp (syz_shortExact P' n).extClass rfl =
      ((shiftHom P M i n x).comp (syz_shortExact P n).extClass rfl).comp _ _
    rw [ih, Ext.comp_assoc_of_third_deg_zero, Ext.comp_assoc_of_second_deg_zero]
    exact congrArg (fun t => (shiftHom P M i n x).comp t rfl)
      (extClass_naturality (syz_shortExact P n) (syz_shortExact P' n) (syzHom f φ hφ n)).symm

theorem stepHom_bijective (n i : ℕ) (hi : i + 1 < d) : Function.Bijective (stepHom P M n i) := shift_bijective h P n i hi

theorem stepHom_injective (n i : ℕ) (hi : i < d) : Function.Injective (stepHom P M n i) := by
  refine (injective_iff_map_eq_zero _).2 fun x hx => ?_
  obtain ⟨y, rfl⟩ := Ext.covariant_sequence_exact₃ M (syz_shortExact P n) x rfl hx
  rw [h.low (P.complex.X n) i hi y, Ext.zero_comp]

omit h in
theorem stepHom_range (n i : ℕ) (x : Ext M (syz P (n + 1)) (i + 1)) :
    (∃ y, stepHom P M n i y = x) ↔ x ∈ topKer P M (i + 1) n := by
  constructor
  · rintro ⟨y, rfl⟩
    rw [mem_topKer]
    change (y.comp (syz_shortExact P n).extClass rfl).comp _ _ = 0
    rw [Ext.comp_assoc_of_third_deg_zero]
    exact (congrArg (fun z => y.comp z rfl) (syz_shortExact P n).extClass_comp).trans (Ext.comp_zero _ _ _ _ _)
  · intro hx
    exact Ext.covariant_sequence_exact₁ M (syz_shortExact P n) x hx rfl

theorem shiftHom_bijective (i : ℕ) : ∀ n, i + n < d → Function.Bijective (shiftHom P M i n)
  | 0, _ => Function.bijective_id
  | n + 1, hn => (stepHom_bijective h P n (i + n) hn).comp (shiftHom_bijective i n (by omega))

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

omit h in
/-- The map `L_{j+1} (N) → Extᵈ (M, syz (j + 1))`. -/
def derivedHom (M : C) (d j : ℕ) :
    ((extFunctorObj M d).leftDerived (j + 1)).obj N ⟶ (extFunctorObj M d).obj (syz P (j + 1)) :=
  (P.isoLeftDerivedObj (extFunctorObj M d) (j + 1)).hom ≫ topHom P M d j

omit h in
theorem derivedHom_naturality (M : C) (d j : ℕ) {N' : C} (P' : ProjectiveResolution N') (f : N ⟶ N')
    (φ : P.complex ⟶ P'.complex) (hφ : φ.f 0 ≫ P'.π.f 0 = P.π.f 0 ≫ f) :
    ((extFunctorObj M d).leftDerived (j + 1)).map f ≫ derivedHom P' M d j =
      derivedHom P M d j ≫ (extFunctorObj M d).map (syzMap f φ (j + 1)) := by
  rw [derivedHom, derivedHom, ← assoc, ProjectiveResolution.isoLeftDerivedObj_hom_naturality f P P' φ hφ, assoc, assoc,
    ← topHom_naturality P M d f φ j]
  rfl

theorem derivedHom_injective (j : ℕ) : Function.Injective (derivedHom P M d j) := by
  intro x y hxy
  rw [derivedHom, ConcreteCategory.comp_apply, ConcreteCategory.comp_apply] at hxy
  exact (AddCommGrpCat.mono_iff_injective (P.isoLeftDerivedObj (extFunctorObj M d) (j + 1)).hom).1 inferInstance
    (topHom_injective h P j hxy)

theorem derivedHom_range (j : ℕ) (x : Ext M (syz P (j + 1)) d) :
    (∃ z, derivedHom P M d j z = x) ↔ x ∈ topKer P M d j := by
  rw [← topHom_range h P j x]
  constructor
  · rintro ⟨z, rfl⟩
    exact ⟨_, (ConcreteCategory.comp_apply _ _ _).symm⟩
  · rintro ⟨z, rfl⟩
    obtain ⟨y, rfl⟩ := (AddCommGrpCat.epi_iff_surjective
      (P.isoLeftDerivedObj (extFunctorObj M d) (j + 1)).hom).1 inferInstance z
    exact ⟨y, ConcreteCategory.comp_apply _ _ _⟩

omit h in
/-- Classes correspond when they have the same image in `Extᵈ (M, syz (j + 1))`. -/
theorem exists_unique_match (i j : ℕ) (h : DualityAt M (i + (j + 1)))
    (x : ((extFunctorObj M (i + (j + 1))).leftDerived (j + 1)).obj N) :
    ∃! y : Ext M N i, shiftHom P M i (j + 1) y = derivedHom P M (i + (j + 1)) j x := by
  obtain ⟨z, hz⟩ := (stepHom_range P j (i + j) _).2 ((derivedHom_range h P j _).1 ⟨x, rfl⟩)
  obtain ⟨y, rfl⟩ := (shiftHom_bijective h P i j (by omega)).2 z
  refine ⟨y, hz, fun y' hy' => ?_⟩
  exact (shiftHom_bijective h P i j (by omega)).1 (stepHom_injective h P j (i + j) (by omega) (hy'.trans hz.symm))

omit h in
/-- **The left derived functors of `Extᵈ (M, -)`** below the top degree: `L_{j} (N) = Extⁱ (M, N)` for `i + j = d`. -/
theorem exists_derivedEquiv (i j : ℕ) (h : DualityAt M (i + (j + 1))) :
    ∃ e : ∀ N : C, ((extFunctorObj M (i + (j + 1))).leftDerived (j + 1)).obj N ≃+ Ext M N i,
      ∀ (N N' : C) (f : N ⟶ N') (x : _), e N' (((extFunctorObj M (i + (j + 1))).leftDerived (j + 1)).map f x) =
        (e N x).comp (Ext.mk₀ f) (add_zero i) := by
  have key := fun N : C => fun x => exists_unique_match (N := N) (projectiveResolution N) i j h x
  choose g hg hu using key
  have hadd : ∀ N x y, g N (x + y) = g N x + g N y := fun N x y =>
    (hu N _ _ (by dsimp only; rw [map_add, map_add]; exact congrArg₂ _ (hg N x) (hg N y))).symm
  refine ⟨fun N => AddEquiv.ofBijective (AddMonoidHom.mk' (g N) (hadd N)) ⟨fun x y hxy => ?_, fun y => ?_⟩,
    fun N N' f x => ?_⟩
  · refine derivedHom_injective h (projectiveResolution N) j ?_
    rw [← hg N x, ← hg N y]
    exact congrArg _ hxy
  · obtain ⟨x, hx⟩ := (derivedHom_range h (projectiveResolution N) j _).2
      ((stepHom_range (projectiveResolution N) j (i + j) _).1 ⟨shiftHom (projectiveResolution N) M i j y, rfl⟩)
    exact ⟨x, (hu N x y hx.symm).symm⟩
  · let φ := ProjectiveResolution.lift f (projectiveResolution N) (projectiveResolution N')
    have hφ : φ.f 0 ≫ (projectiveResolution N').π.f 0 = (projectiveResolution N).π.f 0 ≫ f :=
      ProjectiveResolution.lift_commutes_zero f _ _
    refine (hu N' _ _ ?_).symm
    dsimp only
    refine (shiftHom_naturality _ M i f φ hφ (j + 1) (g N x)).trans ?_
    rw [hg N x]
    exact (ConcreteCategory.congr_hom (derivedHom_naturality (projectiveResolution N) M _ j _ f φ hφ) x).symm

omit h in
/-- They vanish beyond `d`. -/
theorem derived_eq_zero (h : DualityAt M d) (j : ℕ) (hj : d < j) (x : ((extFunctorObj M d).leftDerived j).obj N) :
    x = 0 := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_lt hj
  let P := projectiveResolution N
  have hx := (derivedHom_range h P (d + n) _).1 ⟨x, rfl⟩
  suffices hz : ∀ y ∈ topKer P M d (d + n), y = 0 from
    derivedHom_injective h P (d + n) ((hz _ hx).trans (map_zero (derivedHom P M d (d + n)).hom).symm)
  intro y hy
  rcases Nat.eq_zero_or_pos d with rfl | hd
  · obtain ⟨f, rfl⟩ := (Ext.mk₀_bijective _ _).2 y
    rw [mem_topKer, Ext.mk₀_comp_mk₀] at hy
    have h2 : f ≫ fromSyz P (0 + n) = 0 := (Ext.mk₀_bijective _ _).1 (hy.trans (Ext.mk₀_zero _ _).symm)
    rw [zero_of_comp_mono _ h2, Ext.mk₀_zero]
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hd.ne'
    obtain ⟨z, rfl⟩ := (stepHom_range P _ d y).2 hy
    have key : ∀ m, m = n + d + 1 → ∀ x : Ext M (syz P m) d, x = 0 := by
      rintro _ rfl x
      exact ext_syz_eq_zero h P d n (Nat.lt_succ_self d) x
    rw [key _ (by omega) z, map_zero]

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

/-- Isomorphic functors have isomorphic left derived functors. -/
def leftDerivedIso {C : Type*} [Category C] [Abelian C] [HasProjectiveResolutions C] {D : Type*} [Category D] [Abelian D]
    {F G : C ⥤ D} [F.Additive] [G.Additive] (e : F ≅ G) (j : ℕ) : F.leftDerived j ≅ G.leftDerived j where
  hom := NatTrans.leftDerived e.hom j
  inv := NatTrans.leftDerived e.inv j
  hom_inv_id := by rw [← NatTrans.leftDerived_comp, e.hom_inv_id, NatTrans.leftDerived_id]
  inv_hom_id := by rw [← NatTrans.leftDerived_comp, e.inv_hom_id, NatTrans.leftDerived_id]

end MathlibExt.QuantumKoszul
