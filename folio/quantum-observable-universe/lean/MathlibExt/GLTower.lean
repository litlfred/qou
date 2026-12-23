import MathlibExt.PrimitiveTower
import MathlibExt.StableGLBaseChange
import Mathlib.LinearAlgebra.Determinant

/-!
# The determinant step: `GL_N(K)` and the automorphisms with determinant in a subgroup

For a commutative ring `K` and a subgroup `U` of `Kˣ`, let `D N U` be the group of automorphisms
of `K^N` with determinant in `U`.  The block map `h ↦ diag(h, det h⁻¹)` sends `GL_N(K)` into
`D (N + 1) U`, and on primitive classes of degree `≥ 2` it acts as the stabilisation map, since
the primitive classes of the abelian group `Kˣ` vanish (`KTheory.homologyMap_twist_primitive`).

* `KTheory.snocEquiv`, `KTheory.blk`: `K^(N+1) = K^N × K`, and the block-diagonal map
  `GL_N(K) × Kˣ → GL_(N+1)(K)`, with `KTheory.det_blk`.
* `KTheory.lvl`: the automorphisms of `K^N` as the subgroup `GL_N(K)` of `GL(K)`, and
  `KTheory.lvl_blk_one`: `diag(h, 1)` is `h` in `GL(K)`.
* `KTheory.primitive_bijective_GL`: a homomorphism `F : G → GL(K)` from an increasing union of
  subgroups `A N` with `F (A N) ≤ GL_N(K)` induces a bijection on primitive classes of degree
  `m ≥ 2` once each `A N → GL_N(K)` factors through `D N U` by a homology isomorphism in degrees
  `≤ m`.
-/

open CategoryTheory

namespace KTheory

section Block

variable (K : Type) [CommRing K] (N : ℕ)

/-- `K^(N+1) = K^N × K`, splitting off the last coordinate. -/
def snocEquiv : (Fin (N + 1) → K) ≃ₗ[K] (Fin N → K) × K where
  toFun v := (Fin.init v, v (Fin.last N))
  invFun w := Fin.snoc (α := fun _ => K) w.1 w.2
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv v := Fin.snoc_init_self v
  right_inv w := Prod.ext (Fin.init_snoc (α := fun _ => K) w.2 w.1)
    (Fin.snoc_last (α := fun _ => K) w.2 w.1)


/-- **The block-diagonal map** `(h, u) ↦ diag(h, u)`. -/
def blk : ((Fin N → K) ≃ₗ[K] (Fin N → K)) × Kˣ →* ((Fin (N + 1) → K) ≃ₗ[K] (Fin (N + 1) → K)) where
  toFun p := (snocEquiv K N).trans ((p.1.prodCongr (LinearEquiv.smulOfUnit p.2)).trans
    (snocEquiv K N).symm)
  map_one' := by
    refine LinearEquiv.ext fun v => ?_
    change Fin.snoc (α := fun _ => K) (Fin.init v) ((1 : Kˣ) • v (Fin.last N)) = v
    rw [one_smul]; exact Fin.snoc_init_self v
  map_mul' p q := by
    refine LinearEquiv.ext fun v => ?_
    change Fin.snoc (α := fun _ => K) (p.1 (q.1 (Fin.init v))) ((p.2 * q.2) • v (Fin.last N)) =
      Fin.snoc (α := fun _ => K) (p.1 (Fin.init (Fin.snoc (α := fun _ => K) (q.1 (Fin.init v))
        (q.2 • v (Fin.last N)))))
        (p.2 • Fin.snoc (α := fun _ => K) (q.1 (Fin.init v)) (q.2 • v (Fin.last N)) (Fin.last N))
    rw [Fin.init_snoc, Fin.snoc_last, mul_smul]

theorem blk_apply (p : ((Fin N → K) ≃ₗ[K] (Fin N → K)) × Kˣ) (v : Fin (N + 1) → K) :
    blk K N p v = Fin.snoc (α := fun _ => K) (p.1 (Fin.init v)) ((p.2 : K) * v (Fin.last N)) :=
  rfl

/-- `det diag(h, u) = det h · u`. -/
theorem det_blk [Nontrivial K] (p : ((Fin N → K) ≃ₗ[K] (Fin N → K)) × Kˣ) :
    LinearEquiv.det (blk K N p) = LinearEquiv.det p.1 * p.2 := by
  refine Units.ext ?_
  rw [LinearEquiv.coe_det, Units.val_mul, LinearEquiv.coe_det]
  have h : (blk K N p : (Fin (N + 1) → K) →ₗ[K] Fin (N + 1) → K) =
      ((snocEquiv K N).symm : (Fin N → K) × K →ₗ[K] Fin (N + 1) → K) ∘ₗ
        ((p.1 : (Fin N → K) →ₗ[K] Fin N → K).prodMap
          ((LinearEquiv.smulOfUnit p.2 : K ≃ₗ[K] K) : K →ₗ[K] K)) ∘ₗ
        ((snocEquiv K N).symm.symm : (Fin (N + 1) → K) →ₗ[K] (Fin N → K) × K) := rfl
  rw [h, LinearMap.det_conj, LinearMap.det_prodMap]
  congr 1
  have h1 : ((LinearEquiv.smulOfUnit p.2 : K ≃ₗ[K] K) : K →ₗ[K] K) = (p.2 : K) • LinearMap.id :=
    LinearMap.ext fun _ => rfl
  rw [h1, LinearMap.det_smul, LinearMap.det_id, Module.finrank_self, pow_one, mul_one]

theorem levelInStable_mono : Monotone (levelInStable K) :=
  fun _ _ h _ hg => levelGL_mono K h hg

/-- **The automorphisms of `K^N` as the subgroup `GL_N(K)` of `GL(K)`.** -/
noncomputable def lvl : ((Fin N → K) ≃ₗ[K] (Fin N → K)) ≃* levelInStable K N :=
  ((LinearMap.GeneralLinearGroup.generalLinearEquiv K (Fin N → K)).symm.trans
    (levelGLEquiv K N).symm).trans
    (Subgroup.subgroupOfEquivOfLe (le_iSup (levelGL K) N : levelGL K N ≤ stableGL K)).symm

theorem lvl_val (h : (Fin N → K) ≃ₗ[K] (Fin N → K)) :
    (((lvl K N h : stableGL K) : (StableEnd K)ˣ) : StableEnd K) =
      endToStable (h : Module.End K (Fin N → K)) := rfl

theorem lvl_injective : Function.Injective fun h : (Fin N → K) ≃ₗ[K] (Fin N → K) =>
    ((lvl K N h : stableGL K) : (StableEnd K)ˣ) :=
  fun _ _ e => (lvl K N).injective (Subtype.ext (Subtype.ext e))

variable {K N}

theorem levelIncl_snoc (w : Fin N → K) (c : K) :
    levelIncl K (N + 1) (Fin.snoc (α := fun _ => K) w c) =
      levelIncl K N w + Finsupp.single N c := by
  rw [levelIncl_apply, levelIncl_apply, Fin.sum_univ_castSucc]
  simp only [Fin.snoc_castSucc, Fin.snoc_last, Fin.coe_castSucc, Fin.val_last]

/-- **`diag(h, 1)` is `h` in `GL(K)`.** -/
theorem lvl_blk_one (h : (Fin N → K) ≃ₗ[K] (Fin N → K)) :
    lvl K (N + 1) (blk K N (h, 1)) =
      Subgroup.inclusion (levelInStable_mono K N.le_succ) (lvl K N h) := by
  refine Subtype.ext (Subtype.ext (Units.ext ?_))
  change endToStable (R := K) (N := N + 1) _ = endToStable (R := K) (N := N) _
  refine congrArg (fun f : StableEnd K => 1 + f) (LinearMap.ext fun v => ?_)
  change levelIncl K (N + 1) (blk K N (h, 1) (levelRestr K (N + 1) v) - levelRestr K (N + 1) v) =
    levelIncl K N (h (levelRestr K N v) - levelRestr K N v)
  have e : blk K N (h, 1) (levelRestr K (N + 1) v) - levelRestr K (N + 1) v =
      Fin.snoc (α := fun _ => K) (h (levelRestr K N v) - levelRestr K N v) 0 := by
    refine funext fun i => Fin.lastCases ?_ (fun j => ?_) i
    · simp [blk_apply]
    · simp only [blk_apply, Pi.sub_apply, Fin.snoc_castSucc]
      rfl
  rw [e, levelIncl_snoc, Finsupp.single_zero, add_zero]

end Block

section Tower

variable {K : Type} [CommRing K] [Nontrivial K] (U : Subgroup Kˣ)

/-- The automorphisms of `K^N` with determinant in `U`. -/
def detGroup (N : ℕ) : Subgroup ((Fin N → K) ≃ₗ[K] (Fin N → K)) := U.comap LinearEquiv.det

/-- `D N U → GL_N(K) ≤ GL(K)`. -/
noncomputable def towerι (N : ℕ) : detGroup U N →* levelInStable K N :=
  (lvl K N).toMonoidHom.comp (detGroup U N).subtype

omit [Nontrivial K] in
theorem towerι_injective (N : ℕ) : Function.Injective (towerι U N) :=
  (lvl K N).injective.comp Subtype.val_injective

variable (K) in
/-- `h ↦ det h⁻¹` on `GL_N(K)`. -/
noncomputable def detInv (N : ℕ) : levelInStable K N →* Kˣ :=
  (LinearEquiv.det.comp (lvl K N).symm.toMonoidHom)⁻¹

/-- **`h ↦ diag(h, det h⁻¹)`**, from `GL_N(K)` to `D (N + 1) U`. -/
noncomputable def towerφ (N : ℕ) : levelInStable K N →* detGroup U (N + 1) :=
  ((blk K N).comp ((lvl K N).symm.toMonoidHom.prod (detInv K N))).codRestrict _ fun h => by
    change LinearEquiv.det (blk K N _) ∈ U
    rw [det_blk]
    change LinearEquiv.det ((lvl K N).symm h) * (LinearEquiv.det ((lvl K N).symm h))⁻¹ ∈ U
    rw [mul_inv_cancel]
    exact U.one_mem

variable (K) in
/-- `(h, u) ↦ diag(h, u)` on `GL_N(K) × Kˣ`. -/
noncomputable def towerΨ (N : ℕ) : levelInStable K N × Kˣ →* levelInStable K (N + 1) :=
  (lvl K (N + 1)).toMonoidHom.comp
    ((blk K N).comp ((lvl K N).symm.toMonoidHom.prodMap (MonoidHom.id Kˣ)))

theorem towerι_comp_towerφ (N : ℕ) :
    (towerι U (N + 1)).comp (towerφ U N) =
      (towerΨ K N).comp ((MonoidHom.id _).prod (detInv K N)) := rfl

omit [Nontrivial K] in
theorem towerΨ_comp_inl (N : ℕ) :
    (towerΨ K N).comp (MonoidHom.inl _ _) = Subgroup.inclusion (levelInStable_mono K N.le_succ) :=
  MonoidHom.ext fun h => by
    change lvl K (N + 1) (blk K N ((lvl K N).symm h, 1)) = _
    rw [lvl_blk_one, MulEquiv.apply_symm_apply]

/-- `(g, u) ↦ diag(g, u)` on `D N U × U`. -/
noncomputable def towerΨD (N : ℕ) : detGroup U N × U →* detGroup U (N + 1) :=
  ((blk K N).comp ((detGroup U N).subtype.prodMap U.subtype)).codRestrict _ fun p => by
    change LinearEquiv.det (blk K N _) ∈ U
    rw [det_blk]
    exact U.mul_mem p.1.2 p.2.2

/-- `g ↦ det g⁻¹` on `D N U`, with values in `U`. -/
noncomputable def detInvD (N : ℕ) : detGroup U N →* U :=
  ((LinearEquiv.det.comp (detGroup U N).subtype).codRestrict U fun g => g.2)⁻¹

theorem towerφ_comp_towerι (N : ℕ) :
    (towerφ U N).comp (towerι U N) = (towerΨD U N).comp ((MonoidHom.id _).prod (detInvD U N)) :=
  MonoidHom.ext fun g => Subtype.ext <| by
    change blk K N ((lvl K N).symm (lvl K N g), (LinearEquiv.det ((lvl K N).symm (lvl K N g)))⁻¹) =
      blk K N (g, (LinearEquiv.det (g : (Fin N → K) ≃ₗ[K] (Fin N → K)))⁻¹)
    rw [MulEquiv.symm_apply_apply]

theorem towerι_towerΨD_inl (N : ℕ) (g : detGroup U N) :
    towerι U (N + 1) (towerΨD U N (g, 1)) =
      Subgroup.inclusion (levelInStable_mono K N.le_succ) (towerι U N g) :=
  lvl_blk_one (g : (Fin N → K) ≃ₗ[K] (Fin N → K))

/-- **The comparison of primitive classes with `GL(K)`.**  Let `F : G → GL(K)` be a homomorphism
from an increasing union of subgroups `A N` with `F (A N) ≤ GL_N(K)`, and suppose that for
`N ≥ N₀` the restriction `A N → GL_N(K)` factors through the group `D N U` of automorphisms
with determinant in `U` by a map `α N` that is a homology isomorphism in degrees `≤ m`.  Then,
for `m ≥ 2` and over a semisimple `ℚ`-algebra, `F` induces a bijection between the primitive
classes of `H_m(G)` and of `H_m(GL(K))`. -/
theorem primitive_bijective_GL {k : Type} [CommRing k] [IsSemisimpleRing k] [Algebra ℚ k]
    {G : Type} [Group G] (F : G →* stableGL K) {A : ℕ → Subgroup G}
    (hF : ∀ N, A N ≤ (levelInStable K N).comap F) (hA : Monotone A) (hAG : ⨆ N, A N = ⊤)
    (α : ∀ N, A N →* detGroup U N) (hια : ∀ N, (towerι U N).comp (α N) = towerRes F hF N)
    {N₀ m : ℕ} (hm : 2 ≤ m)
    (hα : ∀ N, N₀ ≤ N → ∀ t ≤ m, Function.Bijective (homologyMap k (α N) t)) :
    (∀ x ∈ primitiveHomology k G m, homologyMap k F m x = 0 → x = 0) ∧
      ∀ y ∈ primitiveHomology k (stableGL K) m,
        ∃ x ∈ primitiveHomology k G m, homologyMap k F m x = y := by
  refine primitive_bijective_of_tower k F hF (D := fun N => detGroup U N) α (towerι U)
    (towerφ U) hA hAG (levelInStable_mono K) (iSup_levelInStable K) N₀ m hια hα
    (fun N _ b hb => ?_) (fun N _ a ha => ?_)
  · rw [towerι_comp_towerφ, homologyMap_twist_primitive _ _ hm hb, towerΨ_comp_inl]
  · have key : ((towerΨD U N).comp (MonoidHom.inl _ _)).comp (α N) =
        (α (N + 1)).comp (Subgroup.inclusion (hA N.le_succ)) := by
      refine MonoidHom.ext fun a => towerι_injective U (N + 1) ?_
      have h1 := congrArg (fun f => f a) (hια N)
      have h2 := congrArg (fun f => f (Subgroup.inclusion (hA N.le_succ) a)) (hια (N + 1))
      simp only [MonoidHom.comp_apply] at h1 h2 ⊢
      rw [MonoidHom.inl_apply, towerι_towerΨD_inl, h1, h2]
      rfl
    rw [← MonoidHom.comp_assoc, homologyMap_comp, towerφ_comp_towerι,
      homologyMap_twist_primitive _ _ hm (map_mem_primitiveHomology k (α N) ha),
      ← homologyMap_comp, key]

end Tower

end KTheory
