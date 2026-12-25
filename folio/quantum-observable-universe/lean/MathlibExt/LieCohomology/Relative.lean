import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.Algebra.Homology.ShortComplex.HomologicalComplex
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.Algebra.Lie.Subalgebra
import MathlibExt.LieCohomology.ChevalleyEilenberg

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Relative Lie algebra cohomology

Let `L` be a Lie algebra over a commutative ring `R`, `M` a Lie module, `K` a Lie subalgebra of `L`
and `S` a family of symmetries of the pair `(L, M)`. A cochain is *relative* to `(K, S)` when

* it vanishes as soon as one argument lies in `K`,
* its Lie derivative `θ_x f` is zero for every `x ∈ K`,
* it is fixed by every symmetry in `S`.

Relative cochains form a subcomplex, `relComplex`, and `relCohomology K S n` is its cohomology
`Hⁿ(L, K, S; M)`.

* With no symmetries (`Symmetries.none`) this is `Hⁿ(L, K; M)`, and with `K = ⊥` as well it is the
  cohomology of `L`.
* For a group `G` acting on `L` and `M`, take the symmetry of `g` to be `g⁻¹` on `L` and `g` on `M`.
  The cochains are then the `G`-invariant ones. For a compact group `G` with Lie algebra `K` this
  is `(𝔤, K)`-cohomology; the group matters when it is not connected, as for `O(N)`.

`relMap` is the map on cohomology given by a morphism of such data.

Reference: A. Borel and N. Wallach, *Continuous cohomology, discrete subgroups, and representations
of reductive groups*, Chapter I.
-/

set_option autoImplicit false

open CategoryTheory

namespace LieCohomology

universe u v w

variable {R : Type u} {L : Type v} {M : Type w} [CommRing R] [LieRing L] [LieAlgebra R L]
variable [AddCommGroup M] [Module R M] [LieRingModule L M] [LieModule R L M]
variable {n : ℕ}

variable (R L M) in
/-- A family of symmetries of the pair `(L, M)`: Lie algebra maps `φ : L → L` with linear maps
`ψ : M → M` such that `ψ [φ x, m] = [x, ψ m]`. A cochain `f` is fixed when `ψ ∘ f ∘ φ = f`. -/
structure Symmetries (G : Type*) where
  /-- The map on the Lie algebra. -/
  onLie : G → L →ₗ⁅R⁆ L
  /-- The map on the coefficients. -/
  onMod : G → M →ₗ[R] M
  compat : ∀ (g : G) (x : L) (m : M), onMod g ⁅onLie g x, m⁆ = ⁅x, onMod g m⁆

variable (R L M) in
/-- The empty family of symmetries. -/
def Symmetries.none : Symmetries R L M Empty :=
  ⟨Empty.elim, Empty.elim, fun g => g.elim⟩

variable {G : Type*} (K : LieSubalgebra R L) (S : Symmetries R L M G)

omit [LieRingModule L M] [LieModule R L M] in
/-- A cochain killed by `ι_x` vanishes as soon as one argument is `x`. -/
theorem apply_eq_zero_of_curryLeft_eq_zero {f : L [⋀^Fin (n + 1)]→ₗ[R] M} {x : L}
    (h : f.curryLeft x = 0) (v : Fin (n + 1) → L) (i : Fin (n + 1)) (hi : v i = x) : f v = 0 := by
  have key : ∀ w : Fin (n + 1) → L, w 0 = x → f w = 0 := by
    intro w hw
    have := DFunLike.congr_fun h (Fin.tail w)
    rw [curryLeft_apply_cons, ← hw, Fin.cons_self_tail] at this
    exact this
  rcases eq_or_ne i 0 with rfl | h0
  · exact key v hi
  · have := f.map_swap v h0
    rw [key _ (by simp [hi])] at this
    exact neg_eq_zero.mp this.symm

/-- If `f` vanishes as soon as one argument is `x`, then `ι_x (d f) = θ_x f`. -/
theorem curryLeft_d_of_horizontal {x : L} {f : L [⋀^Fin n]→ₗ[R] M}
    (h : ∀ (v : Fin n → L) (i : Fin n), v i = x → f v = 0) :
    (d R L M n f).curryLeft x = lieDer n x f :=
  (dAux n).2 x f h

/-- The cochains relative to `(K, S)`. -/
def relCochains (n : ℕ) : Submodule R (L [⋀^Fin n]→ₗ[R] M) where
  carrier := {f | (∀ x ∈ K, ∀ (v : Fin n → L) (i : Fin n), v i = x → f v = 0) ∧
    (∀ x ∈ K, lieDer n x f = 0) ∧ ∀ g, map (S.onLie g : L →ₗ[R] L) (S.onMod g) n f = f}
  add_mem' := by
    rintro f f' ⟨h₁, h₂, h₃⟩ ⟨h₁', h₂', h₃'⟩
    refine ⟨fun x hx v i hi => ?_, fun x hx => ?_, fun g => ?_⟩
    · rw [AlternatingMap.add_apply, h₁ x hx v i hi, h₁' x hx v i hi, add_zero]
    · rw [map_add, h₂ x hx, h₂' x hx, add_zero]
    · rw [map_add, h₃, h₃']
  zero_mem' := ⟨fun _ _ _ _ _ => rfl, fun _ _ => map_zero _, fun _ => map_zero _⟩
  smul_mem' := by
    rintro c f ⟨h₁, h₂, h₃⟩
    refine ⟨fun x hx v i hi => ?_, fun x hx => ?_, fun g => ?_⟩
    · rw [AlternatingMap.smul_apply, h₁ x hx v i hi, smul_zero]
    · rw [map_smul, h₂ x hx, smul_zero]
    · rw [map_smul, h₃]

variable {K S} in
theorem mem_relCochains {f : L [⋀^Fin n]→ₗ[R] M} :
    f ∈ relCochains K S n ↔ (∀ x ∈ K, ∀ (v : Fin n → L) (i : Fin n), v i = x → f v = 0) ∧
      (∀ x ∈ K, lieDer n x f = 0) ∧
      ∀ g, map (S.onLie g : L →ₗ[R] L) (S.onMod g) n f = f := Iff.rfl

variable {K S} in
/-- The differential of a relative cochain is relative. -/
theorem d_mem_relCochains {f : L [⋀^Fin n]→ₗ[R] M} (hf : f ∈ relCochains K S n) :
    d R L M n f ∈ relCochains K S (n + 1) := by
  obtain ⟨h₁, h₂, h₃⟩ := hf
  refine ⟨fun x hx v i hi => ?_, fun x hx => ?_, fun g => ?_⟩
  · exact apply_eq_zero_of_curryLeft_eq_zero
      ((curryLeft_d_of_horizontal (h₁ x hx)).trans (h₂ x hx)) v i hi
  · rw [lieDer_d, h₂ x hx, map_zero]
  · rw [← map_d (S.onLie g) (S.onMod g) (S.compat g), h₃]

/-- The differential on relative cochains. -/
def relD (n : ℕ) : relCochains K S n →ₗ[R] relCochains K S (n + 1) :=
  (d R L M n).restrict fun _ hf => d_mem_relCochains hf

@[simp]
theorem coe_relD (f : relCochains K S n) : (relD K S n f : L [⋀^Fin (n + 1)]→ₗ[R] M) =
    d R L M n f := rfl

theorem relD_relD (n : ℕ) : (relD K S (n + 1)).comp (relD K S n) = 0 :=
  LinearMap.ext fun f => Subtype.ext (d_d (f : L [⋀^Fin n]→ₗ[R] M))

/-- The complex of cochains relative to `(K, S)`. -/
noncomputable def relComplex : CochainComplex (ModuleCat.{max v w} R) ℕ :=
  CochainComplex.of (fun n => ModuleCat.of R (relCochains K S n))
    (fun n => ModuleCat.ofHom (relD K S n))
    (fun n => ModuleCat.hom_ext (relD_relD K S n))

/-- **Relative Lie algebra cohomology** `Hⁿ(L, K, S; M)`. -/
noncomputable abbrev relCohomology (n : ℕ) : ModuleCat.{max v w} R := (relComplex K S).homology n

/-- If the relative differentials into and out of degree `n` vanish, the cohomology in degree `n`
is the module of relative cochains. -/
noncomputable def relCohomologyIsoOfRelDEqZero (h : ∀ n, relD K S n = 0) (n : ℕ) :
    relCohomology K S n ≃ₗ[R] relCochains K S n := by
  have h0 : ∀ i j, (relComplex K S).d i j = 0 := by
    intro i j
    by_cases hij : i + 1 = j
    · subst hij
      simp only [relComplex, CochainComplex.of_d, h]; rfl
    · simp only [relComplex]; exact CochainComplex.of_d_ne _ _ hij
  exact (((relComplex K S).isoHomologyπ _ n rfl (h0 _ _)).symm ≪≫
    (relComplex K S).iCyclesIso n _ rfl (h0 _ _)).toLinearEquiv

/-! ## Functoriality -/

section Functoriality

variable {L' : Type v} {M' : Type w} [LieRing L'] [LieAlgebra R L']
variable [AddCommGroup M'] [Module R M'] [LieRingModule L' M'] [LieModule R L' M']
variable {G' : Type*} {K S} {K' : LieSubalgebra R L'} {S' : Symmetries R L' M' G'}

/-- A morphism of the data defining relative cohomology, from `(L, K, S, M)` to
`(L', K', S', M')`: a Lie algebra map `φ : L' → L` and a linear map `ψ : M → M'`. -/
structure RelHom (K : LieSubalgebra R L) (S : Symmetries R L M G)
    (K' : LieSubalgebra R L') (S' : Symmetries R L' M' G') where
  /-- The map of Lie algebras. -/
  φ : L' →ₗ⁅R⁆ L
  /-- The map of coefficients. -/
  ψ : M →ₗ[R] M'
  compat : ∀ (x : L') (m : M), ψ ⁅φ x, m⁆ = ⁅x, ψ m⁆
  map_mem : ∀ x ∈ K', φ x ∈ K
  symm : ∀ g' : G', ∃ g : G, (∀ x, φ (S'.onLie g' x) = S.onLie g (φ x)) ∧
    ∀ m, S'.onMod g' (ψ m) = ψ (S.onMod g m)

variable (F : RelHom K S K' S')

theorem RelHom.map_mem_relCochains {f : L [⋀^Fin n]→ₗ[R] M} (hf : f ∈ relCochains K S n) :
    map (F.φ : L' →ₗ[R] L) F.ψ n f ∈ relCochains K' S' n := by
  obtain ⟨h₁, h₂, h₃⟩ := hf
  refine ⟨fun x hx v i hi => ?_, fun x hx => ?_, fun g' => ?_⟩
  · rw [map_apply, h₁ (F.φ x) (F.map_mem x hx) _ i (by rw [hi]; rfl), map_zero]
  · rw [lieDer_map F.φ F.ψ F.compat, h₂ _ (F.map_mem x hx), map_zero]
  · obtain ⟨g, hφ, hψ⟩ := F.symm g'
    ext v
    have := DFunLike.congr_fun (h₃ g) fun i => F.φ (v i)
    simp only [map_apply, LieHom.coe_toLinearMap] at this ⊢
    simp only [hφ, hψ, this]

/-- The map on relative cochains. -/
def RelHom.onCochains (n : ℕ) : relCochains K S n →ₗ[R] relCochains K' S' n :=
  (map (F.φ : L' →ₗ[R] L) F.ψ n).restrict fun _ hf => F.map_mem_relCochains hf

/-- The map of complexes. -/
noncomputable def RelHom.onComplex : relComplex K S ⟶ relComplex K' S' :=
  CochainComplex.ofHom (fun n => ModuleCat.ofHom (F.onCochains n)) fun n =>
    ModuleCat.hom_ext <| LinearMap.ext fun (f : relCochains K S n) => Subtype.ext <| by
      simp only [relComplex, CochainComplex.of_d, ModuleCat.hom_comp, ModuleCat.hom_ofHom,
        LinearMap.coe_comp, Function.comp_apply]
      exact map_d F.φ F.ψ F.compat (f : L [⋀^Fin n]→ₗ[R] M)

/-- The map on relative cohomology. -/
noncomputable def relMap (n : ℕ) : relCohomology K S n ⟶ relCohomology K' S' n :=
  HomologicalComplex.homologyMap F.onComplex n

/-- The identity morphism. -/
def RelHom.id (K : LieSubalgebra R L) (S : Symmetries R L M G) : RelHom K S K S :=
  ⟨LieHom.id, LinearMap.id, fun _ _ => rfl, fun _ h => h, fun g => ⟨g, fun _ => rfl, fun _ => rfl⟩⟩

theorem relMap_id (n : ℕ) : relMap (RelHom.id K S) n = 𝟙 _ := by
  have : (RelHom.id K S).onComplex = 𝟙 (relComplex K S) := rfl
  rw [relMap, this, HomologicalComplex.homologyMap_id]

variable {L'' : Type v} {M'' : Type w} [LieRing L''] [LieAlgebra R L'']
variable [AddCommGroup M''] [Module R M''] [LieRingModule L'' M''] [LieModule R L'' M'']
variable {G'' : Type*} {K'' : LieSubalgebra R L''} {S'' : Symmetries R L'' M'' G''}

/-- The composite of two morphisms. -/
def RelHom.comp (E : RelHom K' S' K'' S'') (F : RelHom K S K' S') : RelHom K S K'' S'' where
  φ := F.φ.comp E.φ
  ψ := E.ψ ∘ₗ F.ψ
  compat x m := by
    rw [LieHom.comp_apply, LinearMap.comp_apply, F.compat, E.compat, LinearMap.comp_apply]
  map_mem x hx := F.map_mem _ (E.map_mem x hx)
  symm g'' := by
    obtain ⟨g', h₁, h₂⟩ := E.symm g''
    obtain ⟨g, h₃, h₄⟩ := F.symm g'
    exact ⟨g, fun x => by rw [LieHom.comp_apply, h₁, h₃, LieHom.comp_apply],
      fun m => by rw [LinearMap.comp_apply, h₂, h₄, LinearMap.comp_apply]⟩

theorem relMap_comp (E : RelHom K' S' K'' S'') (F : RelHom K S K' S') (n : ℕ) :
    relMap (E.comp F) n = relMap F n ≫ relMap E n := by
  have : (E.comp F).onComplex = F.onComplex ≫ E.onComplex := rfl
  rw [relMap, this, HomologicalComplex.homologyMap_comp]; rfl

end Functoriality

end LieCohomology
