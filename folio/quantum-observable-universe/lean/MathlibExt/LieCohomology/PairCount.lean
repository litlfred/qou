import MathlibExt.LieCohomology.KunnethInvariants
import MathlibExt.LieCohomology.SymmetricPair

/-!
# Counting the relative cohomology of a symmetric pair

For a symmetric pair `L = K ⊕ P` with symmetries `σ`, the relative cohomology with trivial
coefficients consists of the alternating forms on `P` killed by the derivations `[x, ·]`, `x ∈ K`
(`pairDer`), and fixed by the restrictions of the `σ g` (`pairSubst`). So `HasCount` for these two
sets is the statement that, in degrees `n ≤ N` and for every coefficient module `M` with trivial
action, `Hⁿ(L, K, σ; M)` is a sum of `c n` copies of `M`; see `HasCount.relCohomology` and
`hasCount_of_relCohomology`.
-/

set_option autoImplicit false

namespace LieCohomology

universe u

variable {R : Type*} {L : Type u} [CommRing R] [LieRing L] [LieAlgebra R L] {G : Type*}

/-- The derivations `[x, ·]` of `P`, for `x ∈ K`. -/
def pairDer (K : LieSubalgebra R L) (P : Submodule R L) : Set (P →ₗ[R] P) :=
  {d | ∃ x ∈ K, ∀ y : P, (d y : L) = ⁅x, (y : L)⁆}

/-- The restrictions to `P` of the symmetries `σ g`. -/
def pairSubst (σ : G → L →ₗ⁅R⁆ L) (P : Submodule R L) : Set (P →ₗ[R] P) :=
  {a | ∃ g, ∀ y : P, (a y : L) = σ g y}

theorem zero_mem_pairDer (K : LieSubalgebra R L) (P : Submodule R L) : 0 ∈ pairDer K P :=
  ⟨0, K.zero_mem, fun y => (zero_lie (y : L)).symm⟩

theorem id_mem_pairSubst {σ : G → L →ₗ⁅R⁆ L} (P : Submodule R L) {g : G} (hg : ∀ x, σ g x = x) :
    LinearMap.id ∈ pairSubst σ P := ⟨g, fun y => (hg y).symm⟩

/-- A symmetric decomposition `L = K ⊕ P` preserved by the family `σ` of Lie algebra maps, with no
mention of coefficients. The family contains the identity, as a group does. -/
structure IsPair (K : LieSubalgebra R L) (P : Submodule R L) (σ : G → L →ₗ⁅R⁆ L) : Prop where
  isCompl : IsCompl K.toSubmodule P
  lie_KP : ∀ x ∈ K, ∀ y ∈ P, ⁅x, y⁆ ∈ P
  lie_PP : ∀ x ∈ P, ∀ y ∈ P, ⁅x, y⁆ ∈ K
  symm_K : ∀ g, ∀ x ∈ K, σ g x ∈ K
  symm_P : ∀ g, ∀ x ∈ P, σ g x ∈ P
  exists_id : ∃ g, ∀ x, σ g x = x

theorem IsPair.isSymmetricPair {K : LieSubalgebra R L} {P : Submodule R L} {M : Type*}
    [AddCommGroup M] [Module R M] [LieRingModule L M] {T : Symmetries R L M G}
    (h : IsPair K P T.onLie) : IsSymmetricPair K P T :=
  ⟨h.isCompl, h.lie_KP, h.lie_PP, h.symm_K, h.symm_P⟩

theorem IsSymmetricPair.isPair {K : LieSubalgebra R L} {P : Submodule R L} {M : Type*}
    [AddCommGroup M] [Module R M] [LieRingModule L M] {T : Symmetries R L M G}
    (h : IsSymmetricPair K P T) (hT : ∃ g, ∀ x, T.onLie g x = x) : IsPair K P T.onLie :=
  ⟨h.isCompl, h.lie_KP, h.lie_PP, h.symm_K, h.symm_P, hT⟩

section Forms

variable {S : Type*} [CommRing S] [Algebra R S] {M : Type*} [AddCommGroup M] [Module R M]
variable [Module S M] [IsScalarTower R S M] [LieRingModule L M] [LieModule R L M]
variable {K : LieSubalgebra R L} {P : Submodule R L} {T : Symmetries R L M G}

omit [LieModule R L M] in
/-- When the symmetries fix the coefficients, the invariant forms only depend on the two sets. -/
theorem IsSymmetricPair.mem_invForms_iff (h : IsSymmetricPair K P T)
    (hT : ∀ g m, T.onMod g m = m) {n : ℕ} (f : P [⋀^Fin n]→ₗ[R] M) :
    f ∈ h.invForms n ↔ f ∈ invAlt S (pairDer K P) (pairSubst T.onLie P) n M := by
  have hm : ∀ g (f : P [⋀^Fin n]→ₗ[R] M), (T.onMod g).compAlternatingMap f = f := fun g f => by
    ext v; exact hT g _
  constructor
  · rintro ⟨h₁, h₂⟩
    refine ⟨?_, ?_⟩
    · rintro d ⟨x, hx, hd⟩
      rw [show d = h.adP ⟨x, hx⟩ from LinearMap.ext fun y => Subtype.ext (hd y)]
      exact h₁ _
    · rintro a ⟨g, ha⟩
      rw [show a = h.symmP g from LinearMap.ext fun y => Subtype.ext (ha y)]
      exact (hm g _).symm.trans (h₂ g)
  · rintro ⟨h₁, h₂⟩
    exact ⟨fun x => h₁ _ ⟨x, x.2, fun _ => rfl⟩, fun g => (hm g _).trans (h₂ _ ⟨g, fun _ => rfl⟩)⟩

variable (S) in
/-- The relative cohomology of a symmetric pair, with trivial coefficients. -/
noncomputable def IsSymmetricPair.relCohomologyEquivInvAlt [LieModule.IsTrivial L M]
    (h : IsSymmetricPair K P T) (hT : ∀ g m, T.onMod g m = m) (n : ℕ) :
    relCohomology K T n ≃ₗ[R] invAlt S (pairDer K P) (pairSubst T.onLie P) n M :=
  (h.relCohomologyEquivInvForms n).trans
    { toFun := fun f => ⟨f.1, (h.mem_invForms_iff hT f.1).mp f.2⟩
      invFun := fun f => ⟨f.1, (h.mem_invForms_iff hT f.1).mpr f.2⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }

end Forms

section Count

variable {S : Type*} [CommRing S] [Algebra R S] {N : ℕ} {φ : PowerSeries ℕ}
variable {K : LieSubalgebra R L} {P : Submodule R L}

/-- From the count of invariant forms to relative cohomology. -/
theorem HasCount.relCohomology {M : Type u} [AddCommGroup M] [Module R M] [Module S M]
    [IsScalarTower R S M] [LieRingModule L M] [LieModule R L M] [LieModule.IsTrivial L M]
    {T : Symmetries R L M G} (hc : HasCount S (pairDer K P) (pairSubst T.onLie P) N φ)
    (h : IsSymmetricPair K P T) (hT : ∀ g m, T.onMod g m = m) {n : ℕ} (hn : n ≤ N) :
    Nonempty (relCohomology K T n ≃ₗ[R] (Fin (PowerSeries.coeff n φ) → M)) :=
  (hc n hn M).map (h.relCohomologyEquivInvAlt S hT n).trans

/-- The trivial action of `L` on `M`. -/
abbrev trivialLieRingModule (L M : Type*) [LieRing L] [AddCommGroup M] : LieRingModule L M where
  bracket _ _ := 0
  add_lie _ _ _ := (add_zero _).symm
  lie_add _ _ _ := (add_zero _).symm
  leibniz_lie _ _ _ := (add_zero _).symm

/-- From relative cohomology, for all trivial coefficient modules, to the count of invariant
forms. -/
theorem hasCount_of_relCohomology (σ : G → L →ₗ⁅R⁆ L)
    (H : ∀ n ≤ N, ∀ (M : Type u) [AddCommGroup M] [Module R M] [Module S M] [IsScalarTower R S M]
      [LieRingModule L M] [LieModule R L M] [LieModule.IsTrivial L M],
      ∃ T : Symmetries R L M G, T.onLie = σ ∧ (∀ g m, T.onMod g m = m) ∧ IsSymmetricPair K P T ∧
        Nonempty (LieCohomology.relCohomology K T n ≃ₗ[R] (Fin (PowerSeries.coeff n φ) → M))) :
    HasCount S (pairDer K P) (pairSubst σ P) N φ := by
  intro n hn M _ _ _ _
  let _ : LieRingModule L M := trivialLieRingModule L M
  have : LieModule R L M := ⟨fun t _ _ => (smul_zero t).symm, fun t _ _ => (smul_zero t).symm⟩
  have : LieModule.IsTrivial L M := ⟨fun _ _ => rfl⟩
  obtain ⟨T, rfl, hT, h, ⟨e⟩⟩ := H n hn M
  exact ⟨(h.relCohomologyEquivInvAlt S hT n).symm.trans e⟩

end Count

end LieCohomology
