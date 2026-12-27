import MathlibExt.FibredValue
import MathlibExt.LineInjectivityTwo
import MathlibExt.PlaneBlochMap
import MathlibExt.PlaneFiveTerm

/-!
# The Bloch map on the general linear groups of all ranks

Let `R` be a commutative ring with many units and `k` a `ℚ`-algebra. The Bloch map `H_3(GL₂(R); k) → k ⊗ P(R)` extends
to `H_3(GL_N(R); k)` for all `N ≥ 2`, and the extension is zero on `Rˣ`.

* `LineTower.ratBloch_eq_zero`: the first step, from the five-term relation for the planes through five lines.
* `LineTower.exists_next`: the other steps, from the injectivity for two lines.
* `LineTower.towerMap`: the maps `H_3(GL_N(R); k) → k ⊗ P(R)`.
* `LineTower.towerMap_levi`: the value on the class of `z ∈ H_3(Rˣ × GL_N(R); k)` in `H_3(GL_{N+1}(R); k)` is the value
  on the image of `z` in `H_3(GL_N(R); k)`.
-/

open CategoryTheory TensorProduct AlternatingChains Config Submodule Module groupHomology KTheory LineConfiguration
  LineStabilizer LineHomology LineFaces LineDetection LineGenerators LineInjectivity LinePlanes PlaneCrossRatio
  PlaneBlochMap PlaneBlochImage MathlibExt.BlochSuslinAndGoncharovB3
open scoped Pointwise

universe u

namespace LineTower

local notation "GL" => LinearMap.GeneralLinearGroup

noncomputable section

variable {R E E' E₁ : Type u} [CommRing R] [AddCommGroup E] [Module R E] [AddCommGroup E'] [Module R E']
  [AddCommGroup E₁] [Module R E₁] (k : Type u) [CommRing k]

section Levi

variable {n : ℕ}

/-- The map on homology does not depend on the decomposition. -/
theorem levi_indep (θ θ' : ((Fin n → R) × E') ≃ₗ[R] E) (q : ℕ) :
    homologyMap k (levi θ) q = homologyMap k (levi θ') q := by
  let g : GL R E := LinearMap.GeneralLinearGroup.ofLinearEquiv (θ.symm.trans θ')
  have hg (x) : g • θ x = θ' x := congrArg θ' (θ.symm_apply_apply x)
  have h : (MulAut.conj g).toMonoidHom.comp (levi θ) = levi θ' := MonoidHom.ext fun l => Units.ext
    (LinearMap.ext fun x => by
      obtain ⟨x, rfl⟩ := θ'.surjective x
      change (g * levi θ l * g⁻¹) • θ' x = levi θ' l • θ' x
      rw [levi_smul, ← hg, mul_smul, mul_smul, inv_smul_smul, levi_smul, hg])
  refine LinearMap.ext fun z => ?_
  rw [← h, homologyMap_comp, KTheory.homologyMap_conj]

/-- The map on `(Rˣ)ⁿ × GL(E')` given by an isomorphism. -/
def congrRight (e : E' ≃ₗ[R] E₁) : (Fin n → Rˣ) × GL R E' →* (Fin n → Rˣ) × GL R E₁ :=
  (MonoidHom.id _).prodMap (LinearMap.GeneralLinearGroup.congrLinearEquiv e).toMonoidHom

theorem levi_congrRight (θ : ((Fin n → R) × E₁) ≃ₗ[R] E) (e : E' ≃ₗ[R] E₁) :
    (levi θ).comp (congrRight e) = levi (((LinearEquiv.refl R (Fin n → R)).prodCongr e).trans θ) :=
  MonoidHom.ext fun l => Units.ext (LinearMap.ext fun x => by
    obtain ⟨x, rfl⟩ := (((LinearEquiv.refl R (Fin n → R)).prodCongr e).trans θ).surjective x
    change levi θ (congrRight e l) • θ (x.1, e x.2) =
      levi (((LinearEquiv.refl R (Fin n → R)).prodCongr e).trans θ) l •
        (((LinearEquiv.refl R (Fin n → R)).prodCongr e).trans θ) x
    rw [levi_smul, levi_smul]
    refine congrArg θ (Prod.ext rfl ?_)
    change e (l.2 • e.symm (e x.2)) = _
    rw [LinearEquiv.symm_apply_apply]
    rfl)

/-- One entry and the block. -/
def pick {m : ℕ} (i : Fin 2) : (Fin 2 → Rˣ) × GL R (Fin m → R) →* (Fin 1 → Rˣ) × GL R (Fin m → R) where
  toFun x := (fun _ => x.1 i, x.2)
  map_one' := rfl
  map_mul' _ _ := rfl

/-- The entry `i` and the block, as a block. -/
theorem snd_drop {m N : ℕ} (e : (R × (Fin m → R)) ≃ₗ[R] (Fin N → R)) (i : Fin 2) :
    ((LinearMap.GeneralLinearGroup.congrLinearEquiv e).toMonoidHom.comp (MonoidHom.snd _ _)).comp
      (drop R (Fin m → R) (n := 1) i) =
    (levi (((LinearEquiv.funUnique (Fin 1) R R).prodCongr (LinearEquiv.refl R (Fin m → R))).trans e)).comp (pick i) :=
  MonoidHom.ext fun l => Units.ext (LinearMap.ext fun x => by
    let θ := ((LinearEquiv.funUnique (Fin 1) R R).prodCongr (LinearEquiv.refl R (Fin m → R))).trans e
    obtain ⟨x, rfl⟩ := θ.surjective x
    change e (addScalar R _ (l.1 i, l.2) • e.symm (e (x.1 0, x.2))) = levi θ (pick i l) • θ x
    rw [levi_smul, LinearEquiv.symm_apply_apply]
    rfl)

end Levi

/-- A linear map that is zero on the kernel of a surjective map factors through it. -/
theorem exists_factor {A B M : Type*} [AddCommGroup A] [Module k A] [AddCommGroup B] [Module k B] [AddCommGroup M]
    [Module k M] {L : A →ₗ[k] B} (hL : Function.Surjective L) (F : A →ₗ[k] M) (h : ∀ a, L a = 0 → F a = 0) :
    ∃ F' : B →ₗ[k] M, ∀ a, F' (L a) = F a := by
  refine ⟨(LinearMap.ker L).liftQ F h ∘ₗ (L.quotKerEquivOfSurjective hL).symm.toLinearMap, fun a => ?_⟩
  have e : (L.quotKerEquivOfSurjective hL).symm (L a) = Submodule.Quotient.mk a := (LinearEquiv.symm_apply_eq _).2 rfl
  change (LinearMap.ker L).liftQ F h ((L.quotKerEquivOfSurjective hL).symm (L a)) = F a
  rw [e]
  exact liftQ_apply _ _ _

/-- The same, for a composite. -/
theorem exists_factor_comp {A B C M : Type*} [AddCommGroup A] [Module k A] [AddCommGroup B] [Module k B]
    [AddCommGroup C] [Module k C] [AddCommGroup M] [Module k M] (f : A →ₗ[k] B) (hf : Function.Surjective f)
    (g : A →ₗ[k] C) (F : C →ₗ[k] M) (h : ∀ a, f a = 0 → F (g a) = 0) : ∃ F' : B →ₗ[k] M, ∀ a, F' (f a) = F (g a) :=
  exists_factor k hf (F ∘ₗ g) h

variable [Algebra ℚ k]

section First

variable [ManyUnits R]

omit [ManyUnits R] in
/-- The projection from the line of a decomposition. -/
theorem projection_spec (θ : ((Fin 1 → R) × E') ≃ₗ[R] E) :
    Function.Surjective (LinearMap.snd R (Fin 1 → R) E' ∘ₗ θ.symm.toLinearMap) ∧
      LinearMap.ker (LinearMap.snd R (Fin 1 → R) E' ∘ₗ θ.symm.toLinearMap) = frame θ 0 := by
  refine ⟨fun y => ⟨θ (0, y), congrArg Prod.snd (θ.symm_apply_apply _)⟩, le_antisymm (fun v hv => ?_) ?_⟩
  · obtain ⟨x, rfl⟩ := θ.surjective v
    have hv : (θ.symm (θ x)).2 = 0 := hv
    rw [LinearEquiv.symm_apply_apply] at hv
    refine mem_span_singleton.2 ⟨x.1 0, ?_⟩
    rw [← map_smul]
    refine congrArg θ (Prod.ext (funext fun i => ?_) ((smul_zero _).trans hv.symm))
    rw [Subsingleton.elim i 0]
    change x.1 0 * (Pi.single 0 1 : Fin 1 → R) 0 = x.1 0
    rw [Pi.single_eq_same, mul_one]
  · rw [frame, span_singleton_le_iff_mem]
    exact congrArg Prod.snd (θ.symm_apply_apply _)

/-- The lines of the plane as planes through the line of a decomposition. -/
def fibreMap (θ : ((Fin 1 → R) × (Fin 2 → R)) ≃ₗ[R] E) :
    FibreMap ((Fin 1 → Rˣ) × GL R (Fin 2 → R)) (lines R (Fin 2 → R) 2) (planes R E) where
  f := MonoidHom.snd _ _
  j := levi θ
  v₀ := frame θ 0
  fix s := congrFun (levi_smul_frame θ s) 0
  p L := L.comap (LinearMap.snd R _ _ ∘ₗ θ.symm.toLinearMap)
  p_smul s L := by
    refine Submodule.ext fun v => ?_
    obtain ⟨x, rfl⟩ := θ.surjective v
    rw [LinePlanes.mem_smul_iff, ← map_inv, levi_smul]
    change (θ.symm (θ x)).2 ∈ s.2 • L ↔ (θ.symm (θ (_, s.2⁻¹ • x.2))).2 ∈ L
    rw [LinearEquiv.symm_apply_apply, LinearEquiv.symm_apply_apply, LinePlanes.mem_smul_iff]
  mem {n x} hx := by
    obtain ⟨hp, hl⟩ := projection_spec θ
    exact ⟨_, hp, hl, x, hx, rfl⟩

/-- **The Bloch map is zero on the kernel** of `H_3(Rˣ × GL₂(R); k) → H_3(GL₃(R); k)`. -/
theorem ratBloch_eq_zero (θ : ((Fin 1 → R) × (Fin 2 → R)) ≃ₗ[R] E) (w) (hw : homologyMap k (levi θ) 3 w = 0) :
    ratBloch k (homologyMap k (MonoidHom.snd (Fin 1 → Rˣ) (GL R (Fin 2 → R))) 3 w) = 0 := by
  have hX : (lines R E 3).GeneralPosition := generalPosition (by norm_num)
  have hθ : frame θ ∈ (lines R E 3).S 1 := LineGenerators.frame_mem θ (Pi.basisFun R (Fin 2)) rfl
  have hx₀ : (fun i : Fin 0 => i.elim0) ∈ (lines R E 3).S 0 := by
    have h := (lines R E 3).face_mem 0 hθ
    rwa [Subsingleton.elim (frame θ ∘ _) fun i : Fin 0 => i.elim0] at h
  obtain ⟨y, hy⟩ := exists_of_toZ_eq_zero hX ((toZ_leviClass k θ hθ hx₀ 3 w).trans (by rw [hw, map_zero]))
  exact (FibreMap.value_eq_zero (P := fibreMap θ) k (genPos R) planes_generalPosition (isCocycle_planeClass k)
    (fun g l P hP => planeClass_smul k g l P hP) (isCocycle_lineClass k) (fun x hx => by
      obtain ⟨hp, hl⟩ := projection_spec θ
      change planeClass k (frame θ 0) (fun i => (x i).comap _) = _
      rw [← hl]
      exact planeClass_apply k hp hx) (contraction R E) hX (fun x hx => PlaneFiveTerm.sum_planeClass k hx)
    (nil_mem (R := R) fun i => i.elim0) hθ rfl (levi_smul_frame θ) w y hy.symm)

end First

section Next

variable [ManyUnits R] [DecidableEq R] {M : Type*} [AddCommGroup M] [Module k M]

/-- The homology of `GL_{m+2}(R)`. -/
abbrev H₃ (m : ℕ) (R : Type u) [CommRing R] : Type u := groupHomology (Rep.trivial k (GL R (Fin (2 + m) → R)) k) 3

/-- The condition for the extension to the next rank. -/
def Extends (m : ℕ) (F : H₃ k m R →ₗ[k] M) : Prop :=
  ∀ (θ : ((Fin 1 → R) × (Fin (2 + m) → R)) ≃ₗ[R] (Fin (2 + (m + 1)) → R)) (w), homologyMap k (levi θ) 3 w = 0 →
    F (homologyMap k (MonoidHom.snd (Fin 1 → Rˣ) (GL R (Fin (2 + m) → R))) 3 w) = 0

/-- A class of one line that is zero in the homology of `GL(E)` is the boundary of a class of two lines. -/
theorem exists_two_lines [DecidableEq (GL R E)] {m : ℕ} (θ₄ : ((Fin 4 → R) × (Fin m → R)) ≃ₗ[R] E)
    (θ₂ : ((Fin 2 → R) × (Fin (2 + m) → R)) ≃ₗ[R] E) (θ₁ : ((Fin 1 → R) × (R × (Fin (2 + m) → R))) ≃ₗ[R] E) (w')
    (hw' : homologyMap k (levi θ₁) 3 w' = 0) :
    ∃ v, w' = ∑ i : Fin 2, (-1 : k) ^ (i : ℕ) • homologyMap k (drop R (Fin (2 + m) → R) (n := 1) i) 3 v := by
  have hX : (lines R E (4 + m)).GeneralPosition := generalPosition (by omega)
  have h₁ : frame θ₁ ∈ (lines R E (4 + m)).S 1 := LineGenerators.frame_mem θ₁ (basisProd R (2 + m)) (by omega)
  have h₂ : frame θ₂ ∈ (lines R E (4 + m)).S 2 :=
    LineGenerators.frame_mem θ₂ (Pi.basisFun R (Fin (2 + m))) (by omega)
  have hx₀ : (fun i : Fin 0 => i.elim0) ∈ (lines R E (4 + m)).S 0 := by
    have h := (lines R E (4 + m)).face_mem 0 h₁
    rwa [Subsingleton.elim (frame θ₁ ∘ _) fun i : Fin 0 => i.elim0] at h
  obtain ⟨y, hy⟩ := exists_of_toZ_eq_zero hX ((toZ_leviClass k θ₁ h₁ hx₀ 3 w').trans (by rw [hw', map_zero]))
  obtain ⟨c, rfl⟩ := exists_of_two k θ₄ y
  let _ := LineGenerators.decidableEqGL (Pi.basisFun R (Fin (2 + m)))
  let _ := LineGenerators.decidableEqHom (M' := Fin 2 → R) (Pi.basisFun R (Fin (2 + m)))
  obtain ⟨v, rfl⟩ := leviClass_surjective θ₂ k h₂ 3 (isUnit_factorial k 2) (by omega) c
  rw [← hmap_comp, bd_leviClass k 3 θ₂ θ₁ h₂ h₁ v] at hy
  refine ⟨v, leviClass_one_injective k θ₁ h₁ (by omega) 3 (hy.symm.trans ?_)⟩
  rw [map_sum]
  exact Finset.sum_congr rfl fun i _ => (map_smul _ _ _).symm

/-- The rule of the extension on block sums with a unit. -/
def IsNext (m : ℕ) (F : H₃ k m R →ₗ[k] M) (F' : H₃ k (m + 1) R →ₗ[k] M) : Prop :=
  ∀ (θ : ((Fin 1 → R) × (Fin (2 + m) → R)) ≃ₗ[R] (Fin (2 + (m + 1)) → R)) (w), F' (homologyMap k (levi θ) 3 w) =
    F (homologyMap k (MonoidHom.snd (Fin 1 → Rˣ) (GL R (Fin (2 + m) → R))) 3 w)

/-- The rule of the extension on block sums with a unit, for one decomposition. -/
def IsNextAt (m : ℕ) (F : H₃ k m R →ₗ[k] M) (θ : ((Fin 1 → R) × (Fin (2 + m) → R)) ≃ₗ[R] (Fin (2 + (m + 1)) → R))
    (F' : H₃ k (m + 1) R →ₗ[k] M) : Prop :=
  ∀ w, F' (homologyMap k (levi θ) 3 w) = F (homologyMap k (MonoidHom.snd (Fin 1 → Rˣ) (GL R (Fin (2 + m) → R))) 3 w)

omit [Algebra ℚ k] [ManyUnits R] [DecidableEq R] in
theorem IsNextAt.isNext {m : ℕ} {F : H₃ k m R →ₗ[k] M}
    {θ₀ : ((Fin 1 → R) × (Fin (2 + m) → R)) ≃ₗ[R] (Fin (2 + (m + 1)) → R)} {F' : H₃ k (m + 1) R →ₗ[k] M}
    (h : IsNextAt k m F θ₀ F') : IsNext k m F F' := fun θ w => by
  rw [levi_indep k θ θ₀]; exact h w

omit [Algebra ℚ k] [ManyUnits R] [DecidableEq R] in
theorem exists_isNextAt (m : ℕ) (F : H₃ k m R →ₗ[k] M) (hF : Extends k m F)
    (θ₀ : ((Fin 1 → R) × (Fin (2 + m) → R)) ≃ₗ[R] (Fin (2 + (m + 1)) → R))
    (hs : Function.Surjective (homologyMap k (levi θ₀) 3)) : ∃ F', IsNextAt k m F θ₀ F' :=
  exists_factor_comp k (homologyMap k (levi θ₀) 3) hs (homologyMap k (MonoidHom.snd (Fin 1 → Rˣ) (GL R (Fin (2 + m) → R))) 3) F (hF θ₀)

omit [Algebra ℚ k] [ManyUnits R] [DecidableEq R] in
theorem exists_next_of (m : ℕ) (F : H₃ k m R →ₗ[k] M) (hF : Extends k m F)
    (θ₀ : ((Fin 1 → R) × (Fin (2 + m) → R)) ≃ₗ[R] (Fin (2 + (m + 1)) → R))
    (hs : Function.Surjective (homologyMap k (levi θ₀) 3)) : ∃ F' : H₃ k (m + 1) R →ₗ[k] M, IsNext k m F F' :=
  (exists_isNextAt k m F hF θ₀ hs).imp fun _ h => h.isNext

/-- **The extension to the next rank.** -/
theorem exists_next (m : ℕ) (F : H₃ k m R →ₗ[k] M) (hF : Extends k m F) :
    ∃ F' : H₃ k (m + 1) R →ₗ[k] M, IsNext k m F F' :=
  let _ := LineGenerators.decidableEqGL (Pi.basisFun R (Fin (2 + (m + 1))))
  exists_next_of k m F hF (split R (by omega)) (levi_surjective_three k
    (split R (show 3 + m = 2 + (m + 1) by omega)) (split R (by omega)) (Pi.basisFun R (Fin (2 + m))))

/-- The extension has an extension. -/
theorem extends_next (m : ℕ) (F : H₃ k m R →ₗ[k] M) (F' : H₃ k (m + 1) R →ₗ[k] M) (h : IsNext k m F F') :
    Extends k (m + 1) F' := fun θ w hw => by
  let θ₀ : ((Fin 1 → R) × (Fin (2 + m) → R)) ≃ₗ[R] (Fin (2 + (m + 1)) → R) := split R (by omega)
  let E := Fin (2 + (m + 1 + 1)) → R
  let _ : DecidableEq (GL R E) := LineGenerators.decidableEqGL (Pi.basisFun R (Fin (2 + (m + 1 + 1))))
  let e : (R × (Fin (2 + m) → R)) ≃ₗ[R] (Fin (2 + (m + 1)) → R) :=
    ((LinearEquiv.funUnique (Fin 1) R R).symm.prodCongr (LinearEquiv.refl R _)).trans θ₀
  let θ₁ : ((Fin 1 → R) × (R × (Fin (2 + m) → R))) ≃ₗ[R] E := ((LinearEquiv.refl R (Fin 1 → R)).prodCongr e).trans θ
  let θ₂ : ((Fin 2 → R) × (Fin (2 + m) → R)) ≃ₗ[R] E := split R (by omega)
  let w' := homologyMap k (congrRight (n := 1) e.symm) 3 w
  have hee : (congrRight (n := 1) e).comp (congrRight e.symm) = MonoidHom.id _ := MonoidHom.ext fun x =>
    Prod.ext rfl ((LinearMap.GeneralLinearGroup.congrLinearEquiv e).apply_symm_apply x.2)
  have hw' : homologyMap k (levi θ₁) 3 w' = 0 := by
    rw [← homologyMap_comp, ← levi_congrRight, MonoidHom.comp_assoc, hee, MonoidHom.comp_id, hw]
  obtain ⟨v, hv⟩ := exists_two_lines k (split R (show 4 + m = 2 + (m + 1 + 1) by omega)) θ₂ θ₁ w' hw'
  let G := F' ∘ₗ homologyMap k ((LinearMap.GeneralLinearGroup.congrLinearEquiv e).toMonoidHom.comp
    (MonoidHom.snd (Fin 1 → Rˣ) (GL R (R × (Fin (2 + m) → R))))) 3
  have hG : F' (homologyMap k (MonoidHom.snd _ _) 3 w) = G w' := by
    change _ = F' (homologyMap k _ 3 (homologyMap k _ 3 w))
    rw [← homologyMap_comp]
    refine congrArg (fun f => F' (homologyMap k f 3 w)) (MonoidHom.ext fun x => ?_)
    exact ((LinearMap.GeneralLinearGroup.congrLinearEquiv e).apply_symm_apply x.2).symm
  have hd (i : Fin 2) : G (homologyMap k (drop R (Fin (2 + m) → R) (n := 1) i) 3 v) =
      F (homologyMap k (MonoidHom.snd (Fin 2 → Rˣ) _) 3 v) := by
    change F' (homologyMap k _ 3 (homologyMap k _ 3 v)) = _
    rw [← homologyMap_comp, snd_drop, homologyMap_comp, h, ← homologyMap_comp]
    rfl
  rw [hG, hv, Fin.sum_univ_two, map_add, map_smul, map_smul, hd, hd]
  change (-1 : k) ^ 0 • _ + (-1 : k) ^ 1 • _ = 0
  rw [pow_zero, pow_one, one_smul, neg_smul, one_smul, add_neg_cancel]

variable (R) in
/-- The maps on the homology of all ranks, with the condition for the next one. -/
def towerAux : ∀ m : ℕ, {F : H₃ k m R →ₗ[k] k ⊗[ℤ] PreBlochGroup₂ R // Extends k m F}
  | 0 => ⟨ratBloch k, fun θ w hw => ratBloch_eq_zero k θ w hw⟩
  | m + 1 => ⟨_, extends_next k m _ _ (exists_next k m (towerAux m).1 (towerAux m).2).choose_spec⟩

variable (R) in
/-- **The Bloch map** `H_3(GL_{m+2}(R); k) → k ⊗ P(R)`. -/
def towerMap (m : ℕ) : H₃ k m R →ₗ[k] k ⊗[ℤ] PreBlochGroup₂ R := (towerAux R k m).1

theorem towerMap_zero : towerMap R k 0 = ratBloch k := rfl

/-- **The Bloch map on a block sum with a unit.** -/
theorem towerMap_levi (m : ℕ) (θ : ((Fin 1 → R) × (Fin (2 + m) → R)) ≃ₗ[R] (Fin (2 + (m + 1)) → R)) (w) :
    towerMap R k (m + 1) (homologyMap k (levi θ) 3 w) = towerMap R k m (homologyMap k (MonoidHom.snd _ _) 3 w) :=
  (exists_next k m (towerAux R k m).1 (towerAux R k m).2).choose_spec θ w

end Next

end

end LineTower
