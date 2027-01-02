import MathlibExt.FibreIsomPartial
import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.RingTheory.Jacobson.Ring
import Mathlib.Algebra.Algebra.Subalgebra.Directed

/-!
# Two fibre functors over an algebraically closed field

Over an algebraically closed field, any two exact, faithful, symmetric fibre functors `F`, `G` on a rigid
abelian symmetric category are isomorphic as monoidal functors (`nonempty_isoOver`). The category need not
be small, finite or finitely generated, and nothing is assumed about its simple objects.

A point of `Iso F G` with values in the field is found as a maximal partial point. A partial point is an
algebra map to the field from a subalgebra spanned by symbols of good objects. If some object is not good,
adjoin the finitely many symbols of that object and of its dual. By `sum_mul_ne_one` the partial point does
not generate the unit ideal, so the quotient of the larger subalgebra is a nonzero finitely generated
algebra, and by Hilbert's Nullstellensatz it has a point.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.FibreIsom

open CategoryTheory MonoidalCategory Limits TensorProduct Module FibreCoend

universe w v u

/-! ## Algebraically closed fields -/

/-- Every monic polynomial of positive degree has a root. A field with this property is algebraically
closed. -/
def HasRoots (R : Type*) [CommRing R] : Prop :=
  ∀ f : Polynomial R, f.Monic → f.natDegree ≠ 0 → ∃ r, f.eval r = 0

/-- **Weak Nullstellensatz.** A nonzero finitely generated algebra over an algebraically closed field has
a point. -/
theorem exists_point {R : Type*} [CommRing R] (hR : IsField R) (hr : HasRoots R) {A : Type*}
    [CommRing A] [Algebra R A] [Nontrivial A] [Algebra.FiniteType R A] : Nonempty (A →ₐ[R] R) := by
  letI := hR.toField
  haveI : IsAlgClosed R := IsAlgClosed.of_exists_root R fun f hf hi =>
    hr f hf (hi.natDegree_pos.ne')
  obtain ⟨m, hm⟩ := Ideal.exists_maximal A
  letI := Ideal.Quotient.field m
  haveI : Algebra.FiniteType R (A ⧸ m) :=
    Algebra.FiniteType.of_surjective (Ideal.Quotient.mkₐ R m) (Ideal.Quotient.mkₐ_surjective R m)
  haveI : Module.Finite R (A ⧸ m) := finite_of_finite_type_of_isJacobsonRing R (A ⧸ m)
  have hb := IsAlgClosed.algebraMap_bijective_of_isIntegral (k := R) (K := A ⧸ m)
  exact ⟨((AlgEquiv.ofBijective (Algebra.ofId R (A ⧸ m)) hb).symm : (A ⧸ m) →ₐ[R] R).comp
    (Ideal.Quotient.mkₐ R m)⟩

/-- **Extension of partial points.** Let `p` be multiplicative on the subalgebra `D`. If the kernel of `p`
on `D` does not generate the unit ideal, then `p` extends to every subalgebra that is finitely generated
over `D`. -/
theorem exists_extend_point {R : Type*} [CommRing R] (hR : IsField R) (hr : HasRoots R) {L : Type*}
    [CommRing L] [Algebra R L] (D : Subalgebra R L) (p : L →ₗ[R] R) (h1 : p 1 = 1) (T : Set L)
    (hT : T.Finite) (hI : (1 : L) ∉ Ideal.span {a | a ∈ D ∧ p a = 0}) :
    ∃ g : Algebra.adjoin R ((D : Set L) ∪ T) →ₐ[R] R,
      ∀ a (ha : a ∈ D), g ⟨a, Algebra.subset_adjoin (Or.inl ha)⟩ = p a := by
  let I := Ideal.span {a | a ∈ D ∧ p a = 0}
  let π : L →ₐ[R] L ⧸ I := Ideal.Quotient.mkₐ R I
  let A := Algebra.adjoin R (π '' T)
  haveI : Nontrivial (L ⧸ I) := Ideal.Quotient.nontrivial_iff.2 fun h => hI ((Ideal.eq_top_iff_one _).1 h)
  haveI : Algebra.FiniteType R A :=
    (Subalgebra.fg_iff_finiteType _).1 (Subalgebra.fg_def.2 ⟨_, hT.image _, rfl⟩)
  obtain ⟨g⟩ := exists_point hR hr (A := A)
  have hD : ∀ a ∈ D, π a = algebraMap R _ (p a) := fun a ha => by
    rw [← π.commutes, ← sub_eq_zero, ← map_sub]
    refine Ideal.Quotient.eq_zero_iff_mem.2 (Ideal.subset_span
      ⟨D.sub_mem ha (D.algebraMap_mem _), ?_⟩)
    rw [Algebra.algebraMap_eq_smul_one, map_sub, map_smul, h1, smul_eq_mul, mul_one, sub_self]
  have hle : Algebra.adjoin R ((D : Set L) ∪ T) ≤ A.comap π := Algebra.adjoin_le <| by
    rintro a (ha | ha)
    · change π a ∈ A
      rw [hD a ha]; exact A.algebraMap_mem _
    · exact Algebra.subset_adjoin ⟨a, ha, rfl⟩
  refine ⟨g.comp ((π.comp (Subalgebra.val _)).codRestrict A fun a => hle a.2), fun a ha => ?_⟩
  have h2 : (π.comp (Algebra.adjoin R ((D : Set L) ∪ T)).val).codRestrict A (fun a => hle a.2)
      ⟨a, Algebra.subset_adjoin (Or.inl ha)⟩ = algebraMap R A (p a) := Subtype.ext (hD a ha)
  rw [AlgHom.comp_apply, h2, g.commutes]; rfl

/-! ## Maximal partial points -/

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {R : Type w} [CommRing R]
  {F G : FibreFunctor.{w, v, u} R C} [RightRigidCategory C] [Abelian C] [Linear R C]
  [BraidedCategory C]

/-- Every element of `D` is a symbol of a good object. -/
def Full (D : Subalgebra R (Iso F G)) : Prop :=
  ∀ a ∈ D, ∃ (X : C) (_ : Good D X) (ψ : Dual R (F.obj X)) (x : G.obj X), tc X ψ x = a

theorem Good.mono {D D' : Subalgebra R (Iso F G)} (h : D ≤ D') {X : C} (hX : Good D X) : Good D' X :=
  ⟨fun ψ x => h (hX.1 ψ x), fun φ y => h (hX.2 φ y)⟩

/-- The symbols of good objects form a subalgebra. -/
noncomputable def goodSymbols (hF : F.IsExact) (hG : G.IsExact) (hc : ∀ a b : Iso F G, a * b = b * a)
    (D : Subalgebra R (Iso F G)) : Subalgebra R (Iso F G) where
  carrier := {a | ∃ (X : C) (_ : Good D X) (ψ : Dual R (F.obj X)) (x : G.obj X), tc X ψ x = a}
  mul_mem' := by
    rintro _ _ ⟨X, hX, ψ, x, rfl⟩ ⟨Y, hY, φ, y, rfl⟩
    exact ⟨_, hX.tensor hc hY, _, _, (tc_mul_tc X ψ x Y φ y).symm⟩
  add_mem' := by
    rintro _ _ ⟨X, hX, ψ, x, rfl⟩ ⟨Y, hY, φ, y, rfl⟩
    obtain ⟨z, h1, h2⟩ := hG.exists_biprod x y
    refine ⟨X ⊞ Y, hX.biprod hF hG hY, ψ ∘ₗ F.map biprod.fst + φ ∘ₗ F.map biprod.snd, z, ?_⟩
    rw [map_add, LinearMap.add_apply, tc_dinat, tc_dinat, h1, h2]
  algebraMap_mem' r := ⟨𝟙_ C, good_unit, F.unit.symm.toLinearMap, G.unit r, by
    rw [tc_unit, Algebra.algebraMap_eq_smul_one]; simp⟩

/-- Finitely many symbols of good objects are symbols of one good object at one vector. -/
theorem exists_common (hF : F.IsExact) (hG : G.IsExact) {D : Subalgebra R (Iso F G)} (hD : Full D)
    {n : ℕ} (a : Fin n → Iso F G) (ha : ∀ i, a i ∈ D) :
    ∃ (X : C) (_ : Good D X) (ψ : Fin n → Dual R (F.obj X)) (x : G.obj X), ∀ i, tc X (ψ i) x = a i := by
  induction n with
  | zero => exact ⟨𝟙_ C, good_unit, fun _ => 0, 0, fun i => i.elim0⟩
  | succ n ih =>
    obtain ⟨X, hX, ψ, x, h⟩ := ih (fun i => a i.castSucc) fun i => ha _
    obtain ⟨Y, hY, φ, y, hy⟩ := hD _ (ha (Fin.last n))
    obtain ⟨z, hz1, hz2⟩ := hG.exists_biprod x y
    refine ⟨X ⊞ Y, hX.biprod hF hG hY,
      Fin.lastCases (φ ∘ₗ F.map biprod.snd) fun i => ψ i ∘ₗ F.map biprod.fst, z,
      Fin.lastCases ?_ fun i => ?_⟩
    · beta_reduce; rw [Fin.lastCases_last, tc_dinat, hz2, hy]
    · beta_reduce; rw [Fin.lastCases_castSucc, tc_dinat, hz1, h]

/-- A partial point: the graph of an algebra map to `R` from a full subalgebra. -/
structure PartialPoint (Γ : Subalgebra R (Iso F G × R)) : Prop where
  single : ∀ r, ((0 : Iso F G), r) ∈ Γ → r = 0
  full : Full (Γ.map (AlgHom.fst R (Iso F G) R))

theorem PartialPoint.exists_functional (hR : IsField R) {Γ : Subalgebra R (Iso F G × R)}
    (hΓ : PartialPoint Γ) : ∃ p : Iso F G →ₗ[R] R, ∀ a r, (a, r) ∈ Γ → p a = r := by
  letI := hR.toField
  let f : Γ →ₗ[R] Iso F G := LinearMap.fst R _ _ ∘ₗ Γ.val.toLinearMap
  have hf : LinearMap.ker f = ⊥ := by
    refine (LinearMap.ker_eq_bot').2 fun g hg => Subtype.ext (Prod.ext hg (hΓ.single _ ?_))
    have h := g.2
    rwa [← show ((0 : Iso F G), g.1.2) = g.1 from Prod.ext hg.symm rfl] at h
  obtain ⟨s, hs⟩ := f.exists_leftInverse_of_injective hf
  refine ⟨(LinearMap.snd R _ _ ∘ₗ Γ.val.toLinearMap) ∘ₗ s, fun a r h => ?_⟩
  have h1 : s a = ⟨(a, r), h⟩ := LinearMap.congr_fun hs ⟨(a, r), h⟩
  rw [LinearMap.comp_apply, h1]; rfl

/-- **A maximal partial point is defined everywhere.** -/
theorem exists_partialPoint_ge (hR : IsField R) (hr : HasRoots R) (hF : F.IsExact) (hG : G.IsExact)
    (sF : IsSymm F) (sG : IsSymm G) {Γ : Subalgebra R (Iso F G × R)} (hΓ : PartialPoint Γ) (X₀ : C) :
    ∃ Γ' : Subalgebra R (Iso F G × R), Γ ≤ Γ' ∧ PartialPoint Γ' ∧
      Good (Γ'.map (AlgHom.fst R (Iso F G) R)) X₀ := by
  have hc : ∀ a b : Iso F G, a * b = b * a := mul_comm' sF sG
  letI iL : CommRing (Iso F G) := { (inferInstance : Ring (Iso F G)) with mul_comm := hc }
  obtain ⟨p, hp⟩ := hΓ.exists_functional hR
  let D := Γ.map (AlgHom.fst R (Iso F G) R)
  have hDp : ∀ a ∈ D, (a, p a) ∈ Γ := by
    rintro _ ⟨⟨a, r⟩, h, rfl⟩
    change (a, p a) ∈ Γ
    rw [hp a r h]; exact h
  have h1 : p 1 = 1 := hp 1 1 Γ.one_mem
  have hm : ∀ a ∈ D, ∀ b ∈ D, p (a * b) = p a * p b := fun a ha b hb =>
    hp _ _ (Γ.mul_mem (hDp a ha) (hDp b hb))
  have hI : (1 : Iso F G) ∉ Ideal.span {a | a ∈ D ∧ p a = 0} := fun h => by
    obtain ⟨n, c, a, hsum⟩ := Submodule.mem_span_set'.1 h
    obtain ⟨X, hX, ψ, x, hx⟩ := exists_common hF hG hΓ.full (fun i => (a i).1) fun i => (a i).2.1
    refine sum_mul_ne_one hm hR hF hG sF sG h1 hX x ψ (fun i => ?_) c ?_
    · rw [dual_th, hx]; exact (a i).2.2
    · rw [← hsum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [hx, hc]; rfl
  let T : Set (Iso F G) := Set.range (fun q : F.idx X₀ × G.idx X₀ => tc X₀ (F.e' X₀ q.1) (G.e X₀ q.2)) ∪
    Set.range (fun q : G.idx X₀ × F.idx X₀ => (ic X₀ (G.e' X₀ q.1) (F.e X₀ q.2) : Iso F G))
  have hT : T.Finite := (Set.finite_range _).union (Set.finite_range _)
  obtain ⟨g, hg⟩ := exists_extend_point hR hr D p h1 T hT hI
  let D1 := Algebra.adjoin R ((D : Set (Iso F G)) ∪ T)
  have hDD : D ≤ D1 := fun a ha => Algebra.subset_adjoin (Or.inl ha)
  let Γ' := (D1.val.prod g).range
  have hfst : Γ'.map (AlgHom.fst R (Iso F G) R) = D1 := by
    ext a
    constructor
    · rintro ⟨_, ⟨d, rfl⟩, rfl⟩; exact d.2
    · intro ha; exact ⟨_, ⟨⟨a, ha⟩, rfl⟩, rfl⟩
  have hX₀ : Good D1 X₀ := by
    constructor
    · intro ψ x
      rw [← F.sum_e' X₀ ψ, ← G.sum_e X₀ x]
      simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply]
      exact D1.sum_mem fun i _ => D1.smul_mem (D1.sum_mem fun j _ => D1.smul_mem
        (Algebra.subset_adjoin (Or.inr (Or.inl ⟨(j, i), rfl⟩))) _) _
    · intro φ y
      rw [← icl_apply, ← G.sum_e' X₀ φ, ← F.sum_e X₀ y]
      simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply]
      exact D1.sum_mem fun i _ => D1.smul_mem (D1.sum_mem fun j _ => D1.smul_mem
        (Algebra.subset_adjoin (Or.inr (Or.inr ⟨(j, i), rfl⟩))) _) _
  have hfull : Full D1 := by
    have hle : D1 ≤ goodSymbols hF hG hc D1 := Algebra.adjoin_le <| by
      rintro a (ha | ⟨q, rfl⟩ | ⟨q, rfl⟩)
      · obtain ⟨X, hX, ψ, x, h⟩ := hΓ.full a ha
        exact ⟨X, hX.mono hDD, ψ, x, h⟩
      · exact ⟨X₀, hX₀, _, _, rfl⟩
      · exact ⟨X₀ᘁ, hX₀.dual hc, _, _, rfl⟩
    exact fun a ha => hle ha
  refine ⟨Γ', ?_, ⟨?_, by rw [hfst]; exact hfull⟩, by rw [hfst]; exact hX₀⟩
  · rintro ⟨a, r⟩ h
    have ha : a ∈ D := ⟨_, h, rfl⟩
    exact ⟨⟨a, hDD ha⟩, Prod.ext rfl ((hg a ha).trans (hp a r h))⟩
  · rintro r ⟨d, hd⟩
    have h2 : d = 0 := Subtype.ext (congrArg Prod.fst hd)
    have h3 : g d = r := congrArg Prod.snd hd
    rw [← h3, h2, map_zero]

/-- The algebra of isomorphisms has a point over an algebraically closed field. -/
theorem nonempty_algHom (hR : IsField R) (hr : HasRoots R) (hF : F.IsExact) (hG : G.IsExact)
    (sF : IsSymm F) (sG : IsSymm G) (h01 : (1 : Iso F G) ≠ 0) : Nonempty (Iso F G →ₐ[R] R) := by
  letI := hR.toField
  have h0 : PartialPoint (⊥ : Subalgebra R (Iso F G × R)) := by
    constructor
    · intro r h
      obtain ⟨s, hs⟩ := Algebra.mem_bot.1 h
      have h2 : s • (1 : Iso F G) = 0 := by
        rw [← Algebra.algebraMap_eq_smul_one]; exact congrArg Prod.fst hs
      have h3 : s = r := congrArg Prod.snd hs
      rw [← h3]
      exact (eq_zero_or_eq_zero_of_smul_eq_zero h2).resolve_right h01
    · rintro _ ⟨x, h, rfl⟩
      obtain ⟨s, rfl⟩ := Algebra.mem_bot.1 h
      refine ⟨𝟙_ C, good_unit, F.unit.symm.toLinearMap, G.unit s, ?_⟩
      rw [tc_unit]
      change _ = algebraMap R (Iso F G) s
      rw [Algebra.algebraMap_eq_smul_one]; simp
  obtain ⟨Γ, -, hΓ⟩ := zorn_le_nonempty₀ {Γ : Subalgebra R (Iso F G × R) | PartialPoint Γ}
    (fun c hcs hch y hy => by
      haveI : Nonempty c := ⟨⟨y, hy⟩⟩
      have hd : Directed (· ≤ ·) (fun i : c => i.1) := hch.directed
      have hmem : ∀ z, z ∈ (⨆ i : c, i.1) ↔ ∃ i : c, z ∈ i.1 := fun z => by
        rw [← SetLike.mem_coe, Subalgebra.coe_iSup_of_directed hd, Set.mem_iUnion]; rfl
      refine ⟨⨆ i : c, i.1, ⟨fun r h => ?_, ?_⟩, fun z hz => le_iSup (fun i : c => i.1) ⟨z, hz⟩⟩
      · obtain ⟨i, hi⟩ := (hmem _).1 h
        exact (hcs i.2).single r hi
      · rintro _ ⟨x, h, rfl⟩
        obtain ⟨i, hi⟩ := (hmem _).1 h
        obtain ⟨X, hX, ψ, y, hy⟩ := (hcs i.2).full _ ⟨x, hi, rfl⟩
        exact ⟨X, hX.mono (Subalgebra.map_mono (le_iSup (fun i : c => i.1) i)), ψ, y, hy⟩)
    ⊥ h0
  obtain ⟨p, hp⟩ := hΓ.prop.exists_functional hR
  have htop : ∀ a, (a, p a) ∈ Γ := fun a => by
    obtain ⟨X, ψ, x, rfl⟩ := exists_tc hG a
    obtain ⟨Γ', hle, hP, hX⟩ := exists_partialPoint_ge hR hr hF hG sF sG hΓ.prop X
    obtain ⟨⟨b, r⟩, h, hb⟩ := hX.1 ψ x
    have h2 := hΓ.le_of_ge hP hle h
    have h3 : b = tc X ψ x := hb
    rw [← h3, hp b r h2]; exact h2
  exact ⟨AlgHom.ofLinearMap p (hp 1 1 Γ.one_mem) fun a b => hp _ _ (Γ.mul_mem (htop a) (htop b))⟩

/-- **Two fibre functors over an algebraically closed field are isomorphic.** -/
theorem nonempty_isoOver (hR : IsField R) (hr : HasRoots R) (hF : F.IsExact) (hG : G.IsExact)
    (hf : ∀ {X Y : C} (f g : X ⟶ Y), (∀ x, F.map f x = F.map g x) → f = g)
    (sF : IsSymm F) (sG : IsSymm G) : Nonempty (IsoOver F G R) := by
  letI := hR.toField
  refine (nonempty_algHom hR hr hF hG sF sG fun h => ?_).map ofAlgHom
  have hone : tc (F := F) (𝟙_ C) F.unit.symm.toLinearMap (G.unit 1) = 1 := by rw [tc_unit]; simp
  rw [← hone] at h
  obtain ⟨Z, p, z, hz, hp⟩ := (tc_eq_zero_iff hF hG).1 h
  have h0 : p = 0 := hf _ _ fun ζ => by
    rw [hF.map_zero]
    exact F.unit.symm.injective ((LinearMap.congr_fun hp ζ).trans (map_zero _).symm)
  rw [h0, hG.map_zero] at hz
  exact zero_ne_one (G.unit.injective ((map_zero _).trans hz))

end MathlibExt.FibreIsom
