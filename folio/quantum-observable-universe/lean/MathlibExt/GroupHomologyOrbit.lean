import Mathlib.Algebra.Homology.ShortComplex.Linear
import MathlibExt.GroupHomologyNormal
import MathlibExt.RationalKGroup

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Group homology classes carried by a fixed vector, and Shapiro's lemma for an orbit

Let `S` be a subgroup of `G` and `C` a representation of `G` over a commutative ring `k`.  A vector
`x : C` fixed by `S` gives a map `H_n(S; k) → H_n(G; C)`, induced by the inclusion of `S` and by
`1 ↦ x`.

* `groupHomology.fixedMap`: this map, linear in `x`.
* `groupHomology.map_fixedMap`: naturality in `C`.
* `groupHomology.fixedMap_homologyMap`: restriction to a smaller subgroup.
* `groupHomology.fixedMap_smul`: if `g` commutes with `S`, then `x` and `g x` give the same map.
* `groupHomology.fixedMap_bijective`: **Shapiro's lemma for an orbit**.  If `G` acts transitively
  on `X` and `S` is the stabiliser of `x₀`, then `H_n(S; k) → H_n(G; k[X])` is bijective.  The
  isomorphism is given by this explicit map, which is what the stability argument needs.
-/

open CategoryTheory Rep Representation Finsupp MonoidalCategory KTheory

universe u

/-- The permutation representation of `G` on `X →₀ k`, for an action of `G` on `X`: `g` sends the
basis vector at `x` to the one at `g • x`.  (This is what `Representation.ofMulAction k G X` was
before Mathlib moved it onto `MonoidAlgebra k X`.) -/
noncomputable def Representation.ofMulActionFinsupp (k G X : Type*) [CommSemiring k] [Monoid G]
    [MulAction G X] : Representation k G (X →₀ k) where
  toFun g := Finsupp.lmapDomain k k (g • ·)
  map_one' := by ext x y; simp
  map_mul' g h := by ext x y; simp [mul_smul]

theorem Representation.ofMulActionFinsupp_single {k G X : Type*} [CommSemiring k] [Monoid G]
    [MulAction G X] (g : G) (x : X) (r : k) :
    Representation.ofMulActionFinsupp k G X g (single x r) = single (g • x) r :=
  mapDomain_single

theorem Representation.ofMulActionFinsupp_apply {k G X : Type*} [CommSemiring k] [Group G]
    [MulAction G X] (g : G) (f : X →₀ k) (x : X) :
    Representation.ofMulActionFinsupp k G X g f x = f (g⁻¹ • x) := by
  conv_lhs => rw [← smul_inv_smul g x]
  exact mapDomain_apply_of_injective (MulAction.injective g) _ _

/-- The permutation representation of `G` on `X →₀ k`, as an object of `Rep k G`. -/
noncomputable abbrev Rep.ofMulActionFinsupp (k G : Type u) [CommRing k] [Monoid G] (X : Type u)
    [MulAction G X] : Rep k G :=
  Rep.of (Representation.ofMulActionFinsupp k G X)

namespace groupHomology

variable {k G : Type u} [CommRing k] [Group G]

noncomputable section

/-- The vectors of `C` fixed by `S`. -/
def fixedBy (S : Subgroup G) (C : Rep k G) : Submodule k C where
  carrier := {x | ∀ s ∈ S, C.ρ s x = x}
  add_mem' h h' s hs := by rw [map_add, h s hs, h' s hs]
  zero_mem' s _ := map_zero _
  smul_mem' c x h s hs := by rw [map_smul, h s hs]

/-- The map `k → C`, `1 ↦ x`, for a vector `x` fixed by `S`. -/
def fixedHom (S : Subgroup G) (C : Rep k G) (x : fixedBy S C) :
    Rep.trivial k S k ⟶ resSub S C :=
  Rep.ofHom ⟨LinearMap.toSpanSingleton k C x, fun s => LinearMap.ext fun c => by
    change c • (x : C) = C.ρ (s : G) (c • (x : C))
    rw [map_smul, x.2 s s.2]⟩

theorem fixedHom_apply (S : Subgroup G) (C : Rep k G) (x : fixedBy S C) (c : k) :
    (fixedHom S C x).hom c = c • (x : C) := rfl

section Additive

theorem homologyMap_smul_right {K L : ChainComplex (ModuleCat.{u} k) ℕ} (c : k) (f : K ⟶ L)
    (n : ℕ) : HomologicalComplex.homologyMap (c • f) n = c • HomologicalComplex.homologyMap f n :=
  ShortComplex.homologyMap_smul
    ((HomologicalComplex.shortComplexFunctor (ModuleCat.{u} k) (ComplexShape.down ℕ) n).map f) c

variable {H : Type u} [Group H] {A : Rep k G} {B : Rep k H} (f : G →* H)

theorem map_add_right (φ ψ : A ⟶ (Rep.res f B)) (n : ℕ) :
    groupHomology.map f (φ + ψ) n = groupHomology.map f φ n + groupHomology.map f ψ n := by
  have h : chainsMap f (φ + ψ) = chainsMap f φ + chainsMap f ψ := by
    ext n : 1
    refine ModuleCat.hom_ext <| Finsupp.lhom_ext fun x a => ?_
    refine (chainsMap_f_single f (φ + ψ) n x a).trans ?_
    refine Eq.trans ?_ (congrArg₂ (· + ·) (chainsMap_f_single f φ n x a)
      (chainsMap_f_single f ψ n x a)).symm
    exact Finsupp.single_add _ _ _
  exact (congrArg (fun F => HomologicalComplex.homologyMap F n) h).trans
    (HomologicalComplex.homologyMap_add _ _ _)

theorem map_smul_right (c : k) (φ : A ⟶ (Rep.res f B)) (n : ℕ) :
    groupHomology.map f (c • φ) n = c • groupHomology.map f φ n := by
  have h : chainsMap f (c • φ) = c • chainsMap f φ := by
    ext n : 1
    refine ModuleCat.hom_ext <| Finsupp.lhom_ext fun x a => ?_
    refine (chainsMap_f_single f (c • φ) n x a).trans ?_
    refine Eq.trans ?_ (congrArg (c • ·) (chainsMap_f_single f φ n x a)).symm
    exact (Finsupp.smul_single _ _ _).symm
  exact (congrArg (fun F => HomologicalComplex.homologyMap F n) h).trans
    (homologyMap_smul_right _ _ _)

end Additive

/-- The map `H_n(S; k) → H_n(G; C)` induced by the inclusion of `S` and `1 ↦ x`, for a vector `x`
fixed by `S`.  It is linear in `x`. -/
def fixedMap (S : Subgroup G) (C : Rep k G) (n : ℕ) :
    fixedBy S C →ₗ[k] groupHomology (Rep.trivial k S k) n →ₗ[k] groupHomology C n where
  toFun x := (groupHomology.map S.subtype (fixedHom S C x) n).hom
  map_add' x y := by
    have h : fixedHom S C (x + y) = fixedHom S C x + fixedHom S C y := by
      exact Rep.hom_ext <| Representation.IntertwiningMap.ext <| LinearMap.ext fun c => smul_add c (x : C) (y : C)
    rw [h, map_add_right]; rfl
  map_smul' c x := by
    have h : fixedHom S C (c • x) = c • fixedHom S C x := by
      exact Rep.hom_ext <| Representation.IntertwiningMap.ext <| LinearMap.ext fun d => smul_comm d c (x : C)
    rw [h, map_smul_right]; rfl

theorem map_fixedMap (S : Subgroup G) {C D : Rep k G} (f : C ⟶ D) (n : ℕ) (x : fixedBy S C)
    (y : fixedBy S D) (h : f.hom (x : C) = y) (z : groupHomology (Rep.trivial k S k) n) :
    ((groupHomology.functor k G n).map f).hom (fixedMap S C n x z) = fixedMap S D n y z := by
  have e := groupHomology.map_comp (A := Rep.trivial k S k) (B := C) (C := D) S.subtype
    (MonoidHom.id G) (fixedHom S C x) f n
  refine (congrArg (fun φ => φ.hom z) e).symm.trans ?_
  have : fixedHom S C x ≫ (Rep.resFunctor S.subtype).map f = fixedHom S D y := by
    refine Rep.hom_ext <| Representation.IntertwiningMap.ext <| LinearMap.ext fun c => ?_
    change f.hom (c • (x : C)) = c • (y : D)
    rw [← h]; exact map_smul f.hom c (x : C)
  exact congrArg (fun φ => (groupHomology.map S.subtype φ n).hom z) this

theorem fixedMap_homologyMap {S T : Subgroup G} (h : S ≤ T) (C : Rep k G) (n : ℕ)
    (x : fixedBy T C) (z : groupHomology (Rep.trivial k S k) n) :
    fixedMap T C n x (homologyMap k (Subgroup.inclusion h) n z) =
      fixedMap S C n ⟨x, fun s hs => x.2 s (h hs)⟩ z := by
  have e := groupHomology.map_comp (A := Rep.trivial k S k) (B := Rep.trivial k T k) (C := C)
    (Subgroup.inclusion h) T.subtype (𝟙 (Rep.trivial k S k)) (fixedHom T C x) n
  exact (congrArg (fun φ => φ.hom z) e).symm

/-- For trivial coefficients and the vector `1`, the map is the one induced by the inclusion. -/
theorem fixedMap_one (S : Subgroup G) (n : ℕ) (x : fixedBy S (Rep.trivial k G k))
    (hx : (x : k) = 1) : fixedMap S (Rep.trivial k G k) n x = homologyMap k S.subtype n := by
  have : fixedHom S (Rep.trivial k G k) x = 𝟙 (Rep.trivial k S k) := by
    refine Rep.hom_ext <| Representation.IntertwiningMap.ext <| LinearMap.ext fun c => ?_
    change c * (x : k) = c
    rw [hx, mul_one]
  exact congrArg (fun φ => (groupHomology.map S.subtype φ n).hom) this

variable [DecidableEq G]

/-- If `g` commutes with `S`, then `x` and `g x` give the same map. -/
theorem fixedMap_smul (S : Subgroup G) (C : Rep k G) (n : ℕ) (g : G)
    (hg : ∀ s ∈ S, g * s = s * g) (x y : fixedBy S C) (hy : (y : C) = C.ρ g x) :
    fixedMap S C n y = fixedMap S C n x := by
  refine LinearMap.ext fun z => ?_
  refine Eq.trans ?_ (map_conj C g n (fixedMap S C n x z))
  have e := groupHomology.map_comp (A := Rep.trivial k S k) (B := C) (C := C) S.subtype
    (MulAut.conj g).toMonoidHom (fixedHom S C x) (conjSelfHom C g) n
  refine Eq.trans ?_ (congrArg (fun φ => φ.hom z) e)
  have hf : S.subtype = (MulAut.conj g).toMonoidHom.comp S.subtype := by
    ext s
    change (s : G) = g * s * g⁻¹
    rw [hg s s.2, mul_inv_cancel_right]
  have key : ∀ (f : S →* G) (_ : S.subtype = f) (φ : Rep.trivial k S k ⟶ (Rep.res f C)),
      φ.hom (1 : k) = (y : C) → (groupHomology.map S.subtype (fixedHom S C y) n).hom z =
        (groupHomology.map f φ n).hom z := by
    rintro _ rfl φ hφ
    refine congrArg (fun ψ => (groupHomology.map S.subtype ψ n).hom z) ?_
    refine Rep.hom_ext <| Representation.IntertwiningMap.toLinearMap_injective _ _ <|
      LinearMap.ext_ring ?_
    refine Eq.trans ?_ hφ.symm
    exact one_smul k (y : C)
  refine key _ hf _ ?_
  change C.ρ g ((1 : k) • (x : C)) = y
  rw [one_smul, hy]

/-- If `g` commutes with `S`, the translate `g x` is fixed by `S` and gives the same map as `x`. -/
theorem exists_translate (S : Subgroup G) (C : Rep k G) (n : ℕ) (g : G)
    (hg : ∀ s ∈ S, g * s = s * g) (x : fixedBy S C) :
    ∃ y : fixedBy S C, (y : C) = C.ρ g x ∧ fixedMap S C n y = fixedMap S C n x := by
  have h : ∀ s ∈ S, C.ρ s (C.ρ g x) = C.ρ g x := fun s hs => by
    rw [← Module.End.mul_apply, ← map_mul, ← hg s hs, map_mul, Module.End.mul_apply, x.2 s hs]
  exact ⟨⟨C.ρ g x, h⟩, rfl, fixedMap_smul S C n g hg x ⟨C.ρ g x, h⟩ rfl⟩

/-! ### Shapiro's lemma for an orbit -/

section Orbit

open TensorProduct

variable (S : Subgroup G) (C : Rep k G) (x : fixedBy S C)

omit [DecidableEq G] in
theorem orbit_aux (P : Rep k G) (s : S) :
    (Coinvariants.mk (C ⊗ P).ρ ∘ₗ TensorProduct.map (LinearMap.toSpanSingleton k C x)
      (LinearMap.id (M := P))) ∘ₗ (resSub S (Rep.trivial k G k ⊗ P)).ρ s =
      Coinvariants.mk (C ⊗ P).ρ ∘ₗ TensorProduct.map (LinearMap.toSpanSingleton k C x)
        (LinearMap.id (M := P)) := by
  refine TensorProduct.ext' fun c p => ?_
  change Coinvariants.mk (C ⊗ P).ρ ((c • (x : C)) ⊗ₜ[k] P.ρ (s : G) p) =
    Coinvariants.mk (C ⊗ P).ρ ((c • (x : C)) ⊗ₜ[k] p)
  refine Eq.trans ?_ (Coinvariants.mk_self_apply (C ⊗ P).ρ (s : G) ((c • (x : C)) ⊗ₜ[k] p))
  refine congrArg _ ?_
  change _ = C.ρ (s : G) (c • (x : C)) ⊗ₜ[k] P.ρ (s : G) p
  rw [map_smul, x.2 s s.2]

/-- The map `P_S → (C ⊗ P)_G`, `p ↦ x ⊗ p`. -/
def orbitLinear (P : Rep k G) :
    (resSub S (Rep.trivial k G k ⊗ P)).ρ.Coinvariants →ₗ[k] (C ⊗ P).ρ.Coinvariants :=
  Coinvariants.lift _ _ (orbit_aux S C x P)

/-- `orbitLinear` on the bar resolution. -/
def orbitChains : (resBar (k := k) S).complex.coinvariantsTensorObj
      (resSub S (Rep.trivial k G k)) ⟶ (barComplex k G).coinvariantsTensorObj C where
  f n := ModuleCat.ofHom (orbitLinear S C x ((barComplex k G).X n))
  comm' _ _ _ := coinvariantsFunctor_hom_ext <| ModuleCat.hom_ext <|
    TensorProduct.ext' fun _ _ => rfl

theorem chainsMap_fixedHom_comp_iso :
    chainsMap S.subtype (fixedHom S C x) ≫ (inhomogeneousChainsIso C).hom =
      (inhomogeneousChainsIso (resSub S (Rep.trivial k G k))).hom ≫
        compareChains S (Rep.trivial k G k) ≫ orbitChains S C x := by
  ext n : 1
  refine ModuleCat.hom_ext <| Finsupp.lhom_ext fun y a => ?_
  change ((inhomogeneousChainsIso C).hom.f n).hom
      (((chainsMap S.subtype (fixedHom S C x)).f n).hom (single y a)) =
    ((orbitChains S C x).f n).hom (((compareChains S (Rep.trivial k G k)).f n).hom
      (((inhomogeneousChainsIso (resSub S (Rep.trivial k G k))).hom.f n).hom (single y a)))
  rw [inhomogeneousChainsIso_single]
  refine (congrArg _ (chainsMap_f_single S.subtype (fixedHom S C x) n y a)).trans ?_
  refine (inhomogeneousChainsIso_single C n _ _).trans ?_
  change _ = Coinvariants.mk _ ((a • (x : C)) ⊗ₜ[k] (barMapX k S n).hom (single y (.single 1 1)))
  rw [barMapX_single]
  rfl

variable {X : Type u} [MulAction G X] {x₀ : X}

/-- The class in `P_S` of `1 ⊗ p`. -/
def oneTmul (P : Rep k G) : P →ₗ[k] (resSub S (Rep.trivial k G k ⊗ P)).ρ.Coinvariants :=
  Coinvariants.mk (resSub S (Rep.trivial k G k ⊗ P)).ρ ∘ₗ TensorProduct.mk k k P 1

omit [DecidableEq G] in
theorem oneTmul_ρ (P : Rep k G) {g : G} (hg : g ∈ S) (p : P) :
    oneTmul S P (P.ρ g p) = oneTmul S P p :=
  Coinvariants.mk_self_apply (resSub S (Rep.trivial k G k ⊗ P)).ρ ⟨g, hg⟩ ((1 : k) ⊗ₜ[k] p)

omit [DecidableEq G] in
theorem smul_oneTmul (P : Rep k G) (c : k) (p : P) : c • oneTmul S P p =
    Coinvariants.mk (resSub S (Rep.trivial k G k ⊗ P)).ρ (c ⊗ₜ[k] p) := by
  have h : c • ((1 : k) ⊗ₜ[k] p : TensorProduct k k P) = c ⊗ₜ[k] p := by
    rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
  exact ((Coinvariants.mk (resSub S (Rep.trivial k G k ⊗ P)).ρ).map_smul c _).symm.trans
    (congrArg _ h)

/-- The map `k[X] ⊗ P → P_S`, `y ⊗ p ↦ (r y)⁻¹ p`, where `r y` moves `x₀` to `y`. -/
def orbitInvAux (r : X → G) (P : Rep k G) :
    TensorProduct k (X →₀ k) P →ₗ[k] (resSub S (Rep.trivial k G k ⊗ P)).ρ.Coinvariants :=
  TensorProduct.lift (Finsupp.lsum k fun y =>
    LinearMap.toSpanSingleton k _ (oneTmul S P ∘ₗ P.ρ (r y)⁻¹))

omit [DecidableEq G] [MulAction G X] in
theorem orbitInvAux_single (r : X → G) (P : Rep k G) (y : X) (c : k) (p : P) :
    orbitInvAux S r P (single y c ⊗ₜ[k] p) = c • oneTmul S P (P.ρ (r y)⁻¹ p) := by
  rw [orbitInvAux, TensorProduct.lift.tmul, Finsupp.lsum_single]
  rfl

omit [DecidableEq G] in
theorem orbitInvAux_ρ (r : X → G) (hr : ∀ y : X, r y • x₀ = y)
    (hS : ∀ g : G, g • x₀ = x₀ → g ∈ S) (P : Rep k G) (g : G) :
    orbitInvAux S r P ∘ₗ (Rep.ofMulActionFinsupp k G X ⊗ P : Rep k G).ρ g = orbitInvAux S r P := by
  refine TensorProduct.ext' fun f p => ?_
  induction f using Finsupp.induction_linear with
  | zero => rw [TensorProduct.zero_tmul, map_zero, map_zero]
  | add a b ha hb => rw [TensorProduct.add_tmul, map_add, map_add, ha, hb]
  | single y c =>
    change orbitInvAux S r P
      ((Representation.ofMulActionFinsupp k G X g (single y c)) ⊗ₜ[k] P.ρ g p) = _
    rw [Representation.ofMulActionFinsupp_single, orbitInvAux_single]
    refine Eq.trans ?_ (orbitInvAux_single S r P y c p).symm
    have hm : (r (g • y))⁻¹ * g * r y ∈ S := by
      refine hS _ ?_
      rw [mul_smul, mul_smul, hr, inv_smul_eq_iff, hr]
    rw [← oneTmul_ρ S P hm (P.ρ (r y)⁻¹ p), ← Module.End.mul_apply, ← Module.End.mul_apply,
      ← map_mul, ← map_mul, mul_inv_cancel_right]

omit [DecidableEq G] in
theorem orbitLinear_mk (x : fixedBy S (Rep.ofMulActionFinsupp k G X))
    (hx : (x : X →₀ k) = single x₀ 1) (P : Rep k G) (c : k) (p : P) :
    orbitLinear S (Rep.ofMulActionFinsupp k G X) x P
      (Coinvariants.mk (resSub S (Rep.trivial k G k ⊗ P)).ρ (c ⊗ₜ[k] p)) =
        Coinvariants.mk (Rep.ofMulActionFinsupp k G X ⊗ P : Rep k G).ρ (single x₀ c ⊗ₜ[k] p) := by
  change Coinvariants.mk _ ((c • (x : X →₀ k)) ⊗ₜ[k] p) = _
  rw [hx, Finsupp.smul_single, smul_eq_mul, mul_one]
  rfl

omit [DecidableEq G] in
theorem orbitLinear_bijective (hX : ∀ y : X, ∃ g : G, g • x₀ = y)
    (hS : ∀ g : G, g • x₀ = x₀ → g ∈ S) (x : fixedBy S (Rep.ofMulActionFinsupp k G X))
    (hx : (x : X →₀ k) = single x₀ 1) (P : Rep k G) :
    Function.Bijective (orbitLinear S (Rep.ofMulActionFinsupp k G X) x P) := by
  choose r hr using hX
  constructor
  · refine Function.LeftInverse.injective
      (g := Coinvariants.lift _ (orbitInvAux S r P) (orbitInvAux_ρ S r hr hS P)) fun z => ?_
    obtain ⟨v, rfl⟩ := Coinvariants.mk_surjective _ z
    induction v using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul c p =>
      refine (congrArg _ (orbitLinear_mk S x hx P c p)).trans ?_
      refine (orbitInvAux_single S r P x₀ c p).trans ?_
      rw [oneTmul_ρ S P (S.inv_mem (hS _ (hr x₀)))]
      exact smul_oneTmul S P c p
  · intro z
    obtain ⟨v, rfl⟩ := Coinvariants.mk_surjective _ z
    induction v using TensorProduct.induction_on with
    | zero => exact ⟨0, by simp only [map_zero]⟩
    | add a b ha hb =>
      obtain ⟨a', ha'⟩ := ha
      obtain ⟨b', hb'⟩ := hb
      exact ⟨a' + b', by rw [map_add, ha', hb', map_add]⟩
    | tmul f p =>
      induction f using Finsupp.induction_linear with
      | zero => exact ⟨0, by rw [TensorProduct.zero_tmul, map_zero, map_zero]⟩
      | add a b ha hb =>
        obtain ⟨a', ha'⟩ := ha
        obtain ⟨b', hb'⟩ := hb
        exact ⟨a' + b', by rw [map_add, ha', hb', ← map_add, TensorProduct.add_tmul]⟩
      | single y c =>
        refine ⟨Coinvariants.mk _ (c ⊗ₜ[k] P.ρ (r y)⁻¹ p), ?_⟩
        refine (orbitLinear_mk S x hx P c _).trans ?_
        refine (Coinvariants.mk_self_apply (Rep.ofMulActionFinsupp k G X ⊗ P : Rep k G).ρ
          (r y) _).symm.trans (congrArg _ ?_)
        change (Representation.ofMulActionFinsupp k G X (r y) (single x₀ c)) ⊗ₜ[k]
          P.ρ (r y) (P.ρ (r y)⁻¹ p) = _
        rw [Representation.ofMulActionFinsupp_single, hr, ← Module.End.mul_apply, ← map_mul,
          mul_inv_cancel, map_one, Module.End.one_apply]

/-- **Shapiro's lemma for an orbit.**  If `G` acts transitively on `X` and `S` is the stabiliser of
`x₀`, the inclusion of `S` and `1 ↦ x₀` induce a bijection `H_n(S; k) → H_n(G; k[X])`. -/
theorem fixedMap_bijective (hX : ∀ y : X, ∃ g : G, g • x₀ = y)
    (hS : ∀ g : G, g • x₀ = x₀ → g ∈ S) (x : fixedBy S (Rep.ofMulActionFinsupp k G X))
    (hx : (x : X →₀ k) = single x₀ 1) (n : ℕ) :
    Function.Bijective (fixedMap S (Rep.ofMulActionFinsupp k G X) n x) := by
  have h1 : IsIso (orbitChains S (Rep.ofMulActionFinsupp k G X) x) := by
    have (n : ℕ) : IsIso ((orbitChains S (Rep.ofMulActionFinsupp k G X) x).f n) :=
      (ConcreteCategory.isIso_iff_bijective _).2 (orbitLinear_bijective S hX hS x hx _)
    exact HomologicalComplex.Hom.isIso_of_components _
  have h2 : IsIso (groupHomology.map S.subtype (fixedHom S (Rep.ofMulActionFinsupp k G X) x) n) := by
    have e : chainsMap S.subtype (fixedHom S (Rep.ofMulActionFinsupp k G X) x) =
        (inhomogeneousChainsIso (resSub S (Rep.trivial k G k))).hom ≫
        compareChains S (Rep.trivial k G k) ≫ orbitChains S (Rep.ofMulActionFinsupp k G X) x ≫
          (inhomogeneousChainsIso (Rep.ofMulActionFinsupp k G X)).inv := by
      rw [← Category.assoc (compareChains S _), ← Category.assoc, ← chainsMap_fixedHom_comp_iso,
        Category.assoc, Iso.hom_inv_id, Category.comp_id]
    change IsIso (HomologicalComplex.homologyMap _ n)
    rw [e, HomologicalComplex.homologyMap_comp, HomologicalComplex.homologyMap_comp]
    infer_instance
  exact (ConcreteCategory.isIso_iff_bijective _).1 h2

end Orbit

end

end groupHomology
