import MathlibExt.LineHomology

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Detection of homology classes on lines

Let `E` be a free module of rank `N` over a commutative ring `R`, and let `θ : Rⁿ ⊕ E' ≃ E` with `n ≤ N`.
The map from the homology of the block diagonal automorphisms to `H_q(GL(E); C_n)` has a partial inverse.

* `LineDetection.detect`: a map `H_q(GL(E); C_n) → H_q((Rˣ)ⁿ × GL(E'); k)`, for every commutative ring `R`.
* `LineDetection.detect_leviClass`: on the class of `z` its value is the alternating sum of the images of `z`
  under the permutations of the `n` coordinates.
-/

open CategoryTheory AlternatingChains Config Submodule Module groupHomology KTheory LineConfiguration LineStabilizer
  LineHomology
open scoped Pointwise

universe u

namespace LineDetection

local notation "GL" => LinearMap.GeneralLinearGroup

noncomputable section

section Vector

variable (k : Type u) [CommRing k] {G K : Type u} [Group G] [Group K] (f : K →* G) {C D : Rep k G} (q : ℕ)

/-- The map `k → C`, `1 ↦ v`, for a vector fixed by the image of `f`. -/
def vecHom (v : C) (h : ∀ s, C.ρ (f s) v = v) : Rep.trivial k K k ⟶ (Rep.resFunctor f).obj C :=
  Rep.ofHom ⟨LinearMap.toSpanSingleton k C v,
    fun s => (LinearMap.ext_ring (by
    change (1 : k) • v = C.ρ (f s) ((1 : k) • v)
    rw [one_smul, h s]))⟩

/-- The map on homology given by a vector fixed by the image of `f`. -/
def vecClass (v : C) (h : ∀ s, C.ρ (f s) v = v) : groupHomology (Rep.trivial k K k) q →ₗ[k] groupHomology C q :=
  (groupHomology.map f (vecHom k f v h) q).hom

theorem vecClass_congr {f f' : K →* G} (hf : f = f') {v v' : C} (hv : v = v') (h : ∀ s, C.ρ (f s) v = v) (z) :
    vecClass k f q v h z = vecClass k f' q v' (by subst hf; subst hv; exact h) z := by
  subst hf; subst hv; rfl

theorem vecClass_comp {K' : Type u} [Group K'] (u : K' →* K) (v : C) (h : ∀ s, C.ρ (f s) v = v)
    (z : groupHomology (Rep.trivial k K' k) q) :
    vecClass k f q v h (homologyMap k u q z) = vecClass k (f.comp u) q v (fun s => h (u s)) z := by
  have e := groupHomology.map_comp (A := Rep.trivial k K' k) (B := Rep.trivial k K k) (C := C) u f
    (𝟙 _) (vecHom k f v h) q
  refine (congrArg (fun φ => φ.hom z) e).symm.trans ?_
  exact congrArg (fun φ => φ.hom z) (map_congr k (C := C) (f := f.comp u) q rfl _ (vecHom k (f.comp u) v fun s => h (u s)) rfl)

theorem vecClass_rho [DecidableEq G] (g : G) (v : C) (h : ∀ s, C.ρ (f s) v = v)
    (h' : ∀ s, C.ρ (((MulAut.conj g).toMonoidHom.comp f) s) (C.ρ g v) = C.ρ g v) (z) :
    vecClass k ((MulAut.conj g).toMonoidHom.comp f) q (C.ρ g v) h' z = vecClass k f q v h z := by
  refine Eq.trans ?_ (map_conj C g q (vecClass k f q v h z))
  have e := groupHomology.map_comp (A := Rep.trivial k K k) (B := C) (C := C) f
    (MulAut.conj g).toMonoidHom (vecHom k f v h) (conjSelfHom C g) q
  refine Eq.trans ?_ (congrArg (fun φ => φ.hom z) e)
  refine congrArg (fun φ => φ.hom z) (map_congr k (C := C) (f := (MulAut.conj g).toMonoidHom.comp f) q rfl _ _ ?_)
  change (1 : k) • C.ρ g v = C.ρ g ((1 : k) • v)
  rw [one_smul, one_smul]

theorem vecClass_sum {ι : Type*} (s : Finset ι) (c : ι → k) (v : ι → C) (h : ∀ i s, C.ρ (f s) (v i) = v i)
    (h' : ∀ t, C.ρ (f t) (∑ i ∈ s, c i • v i) = ∑ i ∈ s, c i • v i) (z) :
    vecClass k f q (∑ i ∈ s, c i • v i) h' z = ∑ i ∈ s, c i • vecClass k f q (v i) (h i) z := by
  have e : vecHom k f (∑ i ∈ s, c i • v i) h' = ∑ i ∈ s, c i • vecHom k f (v i) (h i) := by
    let F : (Rep.trivial k K k ⟶ (Rep.resFunctor f).obj C) →+ C :=
      AddMonoidHom.mk' (fun φ => φ.hom (1 : k)) fun a b => rfl
    refine Rep.hom_ext <| Representation.IntertwiningMap.ext <| LinearMap.ext_ring ?_
    refine Eq.trans ?_ (map_sum F _ _).symm
    refine (one_smul k _).trans (Finset.sum_congr rfl fun i _ => ?_)
    exact congrArg (c i • ·) (one_smul k (v i)).symm
  have e₂ : (groupHomology.map f (∑ i ∈ s, c i • vecHom k f (v i) (h i)) q).hom =
      ∑ i ∈ s, c i • vecClass k f q (v i) (h i) := by
    rw [map_sum', ModuleCat.hom_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_smul_right]; rfl
  rw [vecClass, e, e₂, LinearMap.sum_apply]; rfl

theorem hmap_vecClass (φ : C ⟶ D) (v : C) (h : ∀ s, C.ρ (f s) v = v) (w : D) (hw : φ.hom v = w)
    (h' : ∀ s, D.ρ (f s) w = w) (z) : hmap φ q (vecClass k f q v h z) = vecClass k f q w h' z := by
  have e := groupHomology.map_comp (A := Rep.trivial k K k) (B := C) (C := D) f (MonoidHom.id G) (vecHom k f v h) φ q
  refine (congrArg (fun φ => φ.hom z) e).symm.trans ?_
  refine congrArg (fun φ => φ.hom z) (map_congr k (C := D) (f := f) q rfl _ (vecHom k f w h') ?_)
  change φ.hom ((1 : k) • v) = (1 : k) • w
  rw [one_smul, one_smul, hw]

end Vector

variable {R E E' : Type u} [CommRing R] [AddCommGroup E] [Module R E] [AddCommGroup E'] [Module R E'] {n : ℕ}
  (θ : ((Fin n → R) × E') ≃ₗ[R] E) {N : ℕ} (k : Type u) [CommRing k]
  (hθ : frame θ ∈ (lines R E N).S n) (q : ℕ)

/-- The block matrices in `GL(E)`. -/
def paraE : Para R E' n →* GL R E := (LinearMap.GeneralLinearGroup.congrLinearEquiv θ).toMonoidHom.comp para

theorem paraE_smul_frame (p : Para R E' n) : paraE θ p • frame θ = frame θ := funext fun i => by
  refine (congr_smul_frame θ (para p) i).trans ?_
  rw [para_smul_coordLine, coordLine, map_span, Set.image_singleton]
  rfl

theorem paraE_inr (l : (Fin n → Rˣ) × GL R E') : paraE θ (SemidirectProduct.inr l) = levi θ l :=
  congrArg (LinearMap.GeneralLinearGroup.congrLinearEquiv θ) (SemidirectProduct.lift_inr _ _ _ _)

theorem exists_paraE_eq (g : GL R E) (hg : g • frame θ = frame θ) : ∃ p, paraE θ p = g := by
  obtain ⟨g, rfl⟩ := (LinearMap.GeneralLinearGroup.congrLinearEquiv θ).surjective g
  obtain ⟨p, hp⟩ := exists_para_eq g fun i => by
    have h := (congr_smul_frame θ g i).symm.trans (congrFun hg i)
    refine Submodule.map_injective_of_injective θ.injective (h.trans ?_)
    rw [coordLine, map_span, Set.image_singleton]
    rfl
  exact ⟨p, congrArg (LinearMap.GeneralLinearGroup.congrLinearEquiv θ) hp⟩

/-- The block matrices as the stabiliser of the lines. -/
def stabEquiv : Para R E' n ≃* MulAction.stabilizer (GL R E) (frame θ) :=
  MulEquiv.ofBijective ((paraE θ).codRestrict _ (paraE_smul_frame θ))
    ⟨fun _ _ h => para_injective ((LinearMap.GeneralLinearGroup.congrLinearEquiv θ).injective
      (congrArg Subtype.val h)), fun g => by
        obtain ⟨p, hp⟩ := exists_paraE_eq θ g.1 g.2
        exact ⟨p, Subtype.ext hp⟩⟩

variable [DecidableEq (GL R E)]

/-- The homology of the stabiliser is the homology with coefficients in the ordered configurations. -/
def orderedEquiv (hN : n ≤ N) : groupHomology (Rep.trivial k (MulAction.stabilizer (GL R E) (frame θ)) k) q ≃ₗ[k]
    groupHomology (Rep.ofMulActionFinsupp k (GL R E) ((lines R E N).S n)) q :=
  LinearEquiv.ofBijective (fixedMap (MulAction.stabilizer (GL R E) (frame θ)) _ q
      (fixedSingle k hθ _ fun _ hg => hg))
    (fixedMap_bijective _ (x₀ := (⟨frame θ, hθ⟩ : (lines R E N).S n)) (fun y => by
      obtain ⟨g, hg⟩ := exists_smul_eq hN hθ y.2
      exact ⟨g, Subtype.ext hg⟩) (fun _ hg => congrArg Subtype.val hg) _ rfl q)

/-- **The detection map** `H_q(GL(E); C_n) → H_q((Rˣ)ⁿ × GL(E'); k)`. -/
def detect (hN : n ≤ N) : groupHomology ((lines R E N).C k n) q →ₗ[k]
    groupHomology (Rep.trivial k ((Fin n → Rˣ) × GL R E') k) q :=
  homologyMap k SemidirectProduct.rightHom q ∘ₗ homologyMap k (stabEquiv θ).symm.toMonoidHom q ∘ₗ
    (orderedEquiv θ k hθ q hN).symm.toLinearMap ∘ₗ hmap ((lines R E N).toOrdered k n) q

variable (R E') in
/-- The permutation of the diagonal entries. -/
def permHom (σ : Equiv.Perm (Fin n)) : (Fin n → Rˣ) × GL R E' →* (Fin n → Rˣ) × GL R E' where
  toFun l := (l.1 ∘ σ, l.2)
  map_one' := rfl
  map_mul' _ _ := rfl

theorem detect_leviClass (hN : n ≤ N) (z) : detect θ k hθ q hN (leviClass θ k hθ q z) =
    ∑ σ : Equiv.Perm (Fin n), Equiv.Perm.sign σ • homologyMap k (permHom R E' σ) q z := by
  let C := Rep.ofMulActionFinsupp k (GL R E) ((lines R E N).S n)
  let v (σ : Equiv.Perm (Fin n)) : C := Finsupp.single ⟨frame θ ∘ σ, (lines R E N).perm_mem σ hθ⟩ 1
  have hv (σ) (s) : C.ρ (levi θ s) (v σ) = v σ := by
    refine (Representation.ofMulActionFinsupp_single _ _ _).trans (congrArg (Finsupp.single · (1 : k)) (Subtype.ext ?_))
    exact funext fun i => congrFun (levi_smul_frame θ s) (σ i)
  let w : C := ∑ σ, ((Equiv.Perm.sign σ : ℤ) : k) • v σ
  have hw (s) : C.ρ (levi θ s) w = w := by
    rw [map_sum]
    exact Finset.sum_congr rfl fun σ _ => by rw [map_smul, hv]
  have e₁ : hmap ((lines R E N).toOrdered k n) q (leviClass θ k hθ q z) = vecClass k (levi θ) q w hw z :=
    hmap_vecClass k (levi θ) q ((lines R E N).toOrdered k n) (⟨wedge k (frame θ), wedge_mem k hθ⟩ : (lines R E N).chains k n)
      (fun s => Subtype.ext ((rep_wedge _ _).trans (congrArg (wedge k) (levi_smul_frame θ s)))) w (by
        refine (orderedLinear_wedge k hθ).trans (Finset.sum_congr rfl fun σ _ => ?_)
        rw [Int.cast_smul_eq_zsmul]; rfl) hw z
  have e₂ (σ : Equiv.Perm (Fin n)) : vecClass k (levi θ) q (v σ) (hv σ) z = orderedEquiv θ k hθ q hN
      (homologyMap k (stabEquiv θ).toMonoidHom q (homologyMap k SemidirectProduct.inr q
        (homologyMap k (permHom R E' σ) q z))) := by
    let H := MulAction.stabilizer (GL R E) (frame θ)
    let v₀ : C := Finsupp.single ⟨frame θ, hθ⟩ 1
    have h₀ (s : H) : C.ρ (H.subtype s) v₀ = v₀ := (fixedSingle k hθ H fun _ hg => hg).2 s s.2
    have r₁ (y) : orderedEquiv θ k hθ q hN y = vecClass k H.subtype q v₀ h₀ y := rfl
    have hf : ((H.subtype.comp (stabEquiv θ).toMonoidHom).comp SemidirectProduct.inr).comp (permHom R E' σ) =
        (levi θ).comp (permHom R E' σ) := MonoidHom.ext fun l => paraE_inr θ _
    rw [r₁, vecClass_comp, vecClass_comp, vecClass_comp]
    have h₁ (s) : C.ρ (((levi θ).comp (permHom R E' σ)) s) v₀ = v₀ :=
      (Representation.ofMulActionFinsupp_single _ _ _).trans (congrArg (Finsupp.single · (1 : k))
        (Subtype.ext (levi_smul_frame θ _)))
    rw [vecClass_congr k q hf (v' := v₀) rfl]
    let g : GL R E := permGL θ σ.symm
    have hg : C.ρ g v₀ = v σ := (Representation.ofMulActionFinsupp_single _ _ _).trans
      (congrArg (Finsupp.single · (1 : k)) (Subtype.ext ((permGL_smul_frame θ σ.symm).trans rfl)))
    have hc : (MulAut.conj g).toMonoidHom.comp ((levi θ).comp (permHom R E' σ)) = levi θ :=
      MonoidHom.ext fun l => by
        change permGL θ σ.symm * levi θ (l.1 ∘ σ, l.2) * (permGL θ σ.symm)⁻¹ = levi θ l
        rw [permGL_mul_levi, mul_inv_cancel_right]
        exact congrArg (levi θ) (Prod.ext (funext fun i => congrArg l.1 (σ.apply_symm_apply i)) rfl)
    refine Eq.trans ?_ (vecClass_rho k _ q g v₀ h₁ (fun s => by rw [hc, hg]; exact hv σ s) z)
    exact (vecClass_congr k q hc hg _ z).symm
  have e₃ (y) : homologyMap k (SemidirectProduct.rightHom (φ := act (R := R) (E' := E') (n := n))) q
      (homologyMap k (stabEquiv θ).symm.toMonoidHom q ((orderedEquiv θ k hθ q hN).symm (orderedEquiv θ k hθ q hN
        (homologyMap k (stabEquiv θ).toMonoidHom q (homologyMap k SemidirectProduct.inr q y))))) = y := by
    rw [LinearEquiv.symm_apply_apply, ← homologyMap_comp k (stabEquiv θ).toMonoidHom]
    have h : (stabEquiv θ).symm.toMonoidHom.comp (stabEquiv θ).toMonoidHom = MonoidHom.id _ :=
      MonoidHom.ext fun p => (stabEquiv θ).symm_apply_apply p
    rw [h, homologyMap_id, ← homologyMap_comp, SemidirectProduct.rightHom_comp_inr, homologyMap_id]
  change homologyMap k SemidirectProduct.rightHom q (homologyMap k (stabEquiv θ).symm.toMonoidHom q
    ((orderedEquiv θ k hθ q hN).symm (hmap ((lines R E N).toOrdered k n) q (leviClass θ k hθ q z)))) = _
  rw [e₁, vecClass_sum k (levi θ) q Finset.univ _ v hv hw, map_sum, map_sum, map_sum]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [map_smul, map_smul, map_smul, e₂, e₃, Int.cast_smul_eq_zsmul]
  rfl

end

end LineDetection
