import MathlibExt.LevelBlockSum
import MathlibExt.LineTower

/-!
# The Bloch map on the stable general linear group

Let `R` be a commutative ring with many units and `k` a `ℚ`-algebra.

* `StableBloch.exists_colimit`: a compatible family of linear maps on a directed union.
* `StableBloch.stableBloch`: the map `H_3(GL(R); k) → k ⊗ P(R)` that extends the Bloch maps of all ranks.
* `StableBloch.stableBloch_additivity`: it takes block sums to sums.
* `StableBloch.stableBloch_one`: it is zero on `H_3(Rˣ; k)`.
-/

open CategoryTheory TensorProduct groupHomology KTheory LineHomology LineGenerators LineTower PlaneBlochMap
  MathlibExt.BlochSuslinAndGoncharovB3

universe u

namespace StableBloch

local notation "GL" => LinearMap.GeneralLinearGroup

noncomputable section

/-- **A compatible family of linear maps on a directed union** gives a linear map on the union. -/
theorem exists_colimit {k : Type*} [CommRing k] {A : ℕ → Type*} [∀ n, AddCommGroup (A n)] [∀ n, Module k (A n)]
    {B M : Type*} [AddCommGroup B] [Module k B] [AddCommGroup M] [Module k M] (ι : ∀ n, A n →ₗ[k] B)
    (F : ∀ n, A n →ₗ[k] M) (h₁ : ∀ y, ∃ n x, ι n x = y) (h₂ : ∀ n x, ι n x = 0 → F n x = 0)
    (h₃ : ∀ n m, n ≤ m → ∀ x, ∃ x', ι m x' = ι n x ∧ F m x' = F n x) :
    ∃ Φ : B →ₗ[k] M, ∀ n x, Φ (ι n x) = F n x := by
  choose N X hX using h₁
  have key (n m l : ℕ) (x y z) (h : ι n x + ι m y = ι l z) : F n x + F m y = F l z := by
    obtain ⟨x', hx, hx'⟩ := h₃ n (n + m + l) (by omega) x
    obtain ⟨y', hy, hy'⟩ := h₃ m (n + m + l) (by omega) y
    obtain ⟨z', hz, hz'⟩ := h₃ l (n + m + l) (by omega) z
    rw [← hx', ← hy', ← hz', ← sub_eq_zero, ← map_add, ← map_sub]
    refine h₂ _ _ ?_
    rw [map_sub, map_add, hx, hy, hz, h, sub_self]
  have key' (n m : ℕ) (x y) (h : ι n x = ι m y) : F n x = F m y := by
    have := key n n m x 0 y (by rw [map_zero, add_zero, h])
    rwa [map_zero, add_zero] at this
  refine ⟨{ toFun := fun y => F _ (X y), map_add' := fun a b => ?_, map_smul' := fun c a => ?_ }, fun n x => ?_⟩
  · exact (key _ _ _ _ _ _ (by rw [hX, hX, hX])).symm
  · refine (key' _ _ _ (c • X a) (by rw [hX, map_smul, hX])).trans (map_smul _ _ _)
  · exact key' _ _ _ _ (hX _)

section Level

variable {R : Type u} [CommRing R]

/-- The last basis vector and the others. -/
def lastSplit (R : Type u) [CommRing R] (a : ℕ) : ((Fin 1 → R) × (Fin a → R)) ≃ₗ[R] (Fin (a + 1) → R) :=
  (LinearEquiv.prodComm R _ _).trans (split R rfl)

/-- The inclusion `GL_a(R) → GL_{a+1}(R)`. -/
theorem levelGLEquiv_inclusion (a : ℕ) : (levelGLEquiv R (a + 1)).toMonoidHom.comp
      (Subgroup.inclusion (levelGL_mono R (Nat.le_succ a))) =
    ((levi (lastSplit R a)).comp (MonoidHom.inr _ _)).comp (levelGLEquiv R a).toMonoidHom := by
  refine MonoidHom.ext fun g => Units.ext (LinearMap.ext fun u => ?_)
  obtain ⟨⟨w, v⟩, rfl⟩ := (lastSplit R a).surjective u
  refine Eq.trans ?_ (levi_smul (lastSplit R a) (1, levelGLEquiv R a g) (w, v)).symm
  change levelRestr R (a + 1) (((g : (StableEnd R)ˣ) : StableEnd R) (levelIncl R (a + 1) (split R rfl (v, w)))) =
    split R rfl (levelRestr R a (((g : (StableEnd R)ˣ) : StableEnd R) (levelIncl R a v)), fun i => 1 * w i)
  have h : levelIncl R (a + 1) (split R rfl (v, w)) = levelIncl R a v + Finsupp.single a (w 0) := by
    rw [split_apply, levelIncl_blockVec, levelIncl_apply, Fin.sum_univ_one]
    rfl
  have hg : ((g : (StableEnd R)ˣ) : StableEnd R) (Finsupp.single a (w 0)) = Finsupp.single a (w 0) := by
    have h := (mem_levelGL_iff.1 g.2).2 a le_rfl
    rw [← mul_one (w 0), ← smul_eq_mul, ← Finsupp.smul_single, map_smul, h]
  have hv : ((g : (StableEnd R)ˣ) : StableEnd R) (levelIncl R a v) a = 0 := by
    have h := (mem_levelGL_iff.1 g.2).1 (levelIncl R a v) a le_rfl
    rw [h, levelIncl_apply, Finsupp.finset_sum_apply]
    exact Finset.sum_eq_zero fun i _ => Finsupp.single_eq_of_ne (by omega)
  rw [h, map_add, hg, split_apply]
  refine blockVec_ext finSumFinEquiv (fun i => ?_) fun i => ?_
  · rw [blockVec_inl]
    change ((g : (StableEnd R)ˣ) : StableEnd R) (levelIncl R a v) i + Finsupp.single a (w 0) (i : ℕ) = _
    rw [Finsupp.single_eq_of_ne (by omega), add_zero]
    rfl
  · obtain rfl := Subsingleton.elim i 0
    rw [blockVec_inr]
    change ((g : (StableEnd R)ˣ) : StableEnd R) (levelIncl R a v) a + Finsupp.single a (w 0) a = _
    rw [hv, zero_add, Finsupp.single_eq_same, one_mul]

end Level

variable {R : Type u} [CommRing R] [ManyUnits R] [DecidableEq R] (k : Type u) [CommRing k] [Algebra ℚ k]

/-- The Bloch map on `GL_{m+2}(R)`, as a subgroup of `GL(R)`. -/
def levelBloch (m : ℕ) : groupHomology (Rep.trivial k (levelGL R (2 + m)) k) 3 →ₗ[k] k ⊗[ℤ] PreBlochGroup₂ R :=
  towerMap R k m ∘ₗ homologyMap k (levelGLEquiv R (2 + m)).toMonoidHom 3

theorem levelBloch_succ (m : ℕ) (x) : levelBloch k (m + 1)
    (homologyMap k (Subgroup.inclusion (levelGL_mono R (Nat.le_succ (2 + m)))) 3 x) = levelBloch k m x := by
  have h := LinearMap.congr_fun (congrArg (fun f => homologyMap k f 3) (levelGLEquiv_inclusion (R := R) (2 + m))) x
  have h' := (homologyMap_comp k _ _ 3 x).symm.trans h
  refine (congrArg (towerMap R k (m + 1)) h').trans ?_
  rw [homologyMap_comp, homologyMap_comp]
  refine (towerMap_levi k m (lastSplit R (2 + m)) _).trans (congrArg (towerMap R k m) ?_)
  rw [← homologyMap_comp]
  exact homologyMap_id' k 3 _

theorem levelBloch_mono {m n : ℕ} (h : m ≤ n) (x) : levelBloch k n
    (homologyMap k (Subgroup.inclusion (levelGL_mono R (Nat.add_le_add_left h 2))) 3 x) = levelBloch k m x := by
  induction n, h using Nat.le_induction with
  | base => exact congrArg _ (homologyMap_id' k 3 x)
  | succ n h ih =>
    rw [← ih, ← levelBloch_succ k n, ← homologyMap_comp]
    rfl

/-- The inclusion of `GL_N(R)` in `GL(R)`. -/
abbrev inStable (R : Type u) [CommRing R] (N : ℕ) : levelGL R N →* stableGL R :=
  Subgroup.inclusion (levelGL_le_stableGL R N)

theorem exists_stableBloch : ∃ Φ : groupHomology (Rep.trivial k (stableGL R) k) 3 →ₗ[k] k ⊗[ℤ] PreBlochGroup₂ R,
    ∀ m x, Φ (homologyMap k (inStable R (2 + m)) 3 x) = levelBloch k m x := by
  refine exists_colimit (fun m => homologyMap k (inStable R (2 + m)) 3) (levelBloch k) (fun y => ?_)
    (fun m x hx => ?_) fun m n h x => ⟨_, ?_, levelBloch_mono k h x⟩
  · obtain ⟨N, z, rfl⟩ := exists_homologyMap_subtype_eq k (levelInStable_directed R) (iSup_levelInStable R) 3 y
    let j : levelInStable R N →* levelGL R (2 + N) :=
      (Subgroup.inclusion (levelGL_mono R (Nat.le_add_left N 2))).comp
        ((stableGL R).subtype.subgroupComap (levelGL R N))
    refine ⟨N, homologyMap k j 3 z, ?_⟩
    rw [← homologyMap_comp]
    rfl
  · let e : levelGL R (2 + m) →* levelInStable R (2 + m) := (inStable R (2 + m)).codRestrict _ fun g => g.2
    obtain ⟨j, h, hj⟩ := exists_homologyMap_inclusion_eq_zero k (levelInStable_directed R) (iSup_levelInStable R) 3
      (homologyMap k e 3 x) (by rw [← homologyMap_comp]; exact hx)
    let b : levelInStable R j →* levelGL R (2 + (m + j)) :=
      (Subgroup.inclusion (levelGL_mono R (by omega : j ≤ 2 + (m + j)))).comp
        ((stableGL R).subtype.subgroupComap (levelGL R j))
    have hb := congrArg (homologyMap k b 3) hj
    rw [map_zero, ← homologyMap_comp, ← homologyMap_comp] at hb
    rw [← levelBloch_mono k (Nat.le_add_right m j) x]
    exact (congrArg (levelBloch k (m + j)) hb).trans (map_zero _)
  · rw [← homologyMap_comp]
    rfl

variable (R) in
/-- **The Bloch map** `H_3(GL(R); k) → k ⊗ P(R)`. -/
def stableBloch : groupHomology (Rep.trivial k (stableGL R) k) 3 →ₗ[k] k ⊗[ℤ] PreBlochGroup₂ R :=
  (exists_stableBloch k).choose

theorem stableBloch_level (m : ℕ) (x) : stableBloch R k (homologyMap k (inStable R (2 + m)) 3 x) =
    towerMap R k m (homologyMap k (levelGLEquiv R (2 + m)).toMonoidHom 3 x) := (exists_stableBloch k).choose_spec m x

variable (R) in
/-- The Bloch map on `GL_N(R)`. -/
def rankBloch (N : ℕ) : groupHomology (Rep.trivial k (GL R (Fin N → R)) k) 3 →ₗ[k] k ⊗[ℤ] PreBlochGroup₂ R :=
  stableBloch R k ∘ₗ homologyMap k ((inStable R N).comp (levelGLEquiv R N).symm.toMonoidHom) 3

theorem rankBloch_add (m : ℕ) : rankBloch R k (2 + m) = towerMap R k m := LinearMap.ext fun x => by
  rw [rankBloch, LinearMap.comp_apply, homologyMap_comp, stableBloch_level, ← homologyMap_comp]
  have h : (levelGLEquiv R (2 + m)).toMonoidHom.comp (levelGLEquiv R (2 + m)).symm.toMonoidHom = MonoidHom.id _ :=
    MonoidHom.ext fun y => (levelGLEquiv R (2 + m)).apply_symm_apply y
  rw [h, homologyMap_id']

theorem stableBloch_inStable (N : ℕ) (x) : stableBloch R k (homologyMap k (inStable R N) 3 x) =
    rankBloch R k N (homologyMap k (levelGLEquiv R N).toMonoidHom 3 x) := by
  rw [rankBloch, LinearMap.comp_apply, ← homologyMap_comp]
  refine congrArg (fun f => stableBloch R k (homologyMap k f 3 x)) (MonoidHom.ext fun y => ?_)
  exact congrArg (inStable R N) ((levelGLEquiv R N).symm_apply_apply y).symm

variable {E' : Type u} [AddCommGroup E'] [Module R E']

/-- The Bloch map is zero on a class of units and a block with zero image in the homology of the block. -/
theorem rankBloch_levi_eq_zero {N m : ℕ} (hN : N = 2 + (m + 1)) (θ : ((Fin 1 → R) × E') ≃ₗ[R] (Fin N → R))
    (e : E' ≃ₗ[R] (Fin (2 + m) → R)) (w : groupHomology (Rep.trivial k ((Fin 1 → Rˣ) × GL R E') k) 3)
    (hw : homologyMap k (MonoidHom.snd (Fin 1 → Rˣ) (GL R E')) 3 w = 0) :
    rankBloch R k N (homologyMap k (levi θ) 3 w) = 0 := by
  subst hN
  let θ' : ((Fin 1 → R) × (Fin (2 + m) → R)) ≃ₗ[R] (Fin (2 + (m + 1)) → R) :=
    ((LinearEquiv.refl R (Fin 1 → R)).prodCongr e.symm).trans θ
  have h : levi θ = (levi θ').comp (congrRight e) := by
    rw [levi_congrRight]
    refine congrArg levi (LinearEquiv.ext fun x => congrArg θ (Prod.ext rfl ?_))
    exact (e.symm_apply_apply x.2).symm
  rw [rankBloch_add, h, homologyMap_comp, towerMap_levi, ← homologyMap_comp]
  have h' : (MonoidHom.snd (Fin 1 → Rˣ) (GL R (Fin (2 + m) → R))).comp (congrRight (n := 1) e) =
      (LinearMap.GeneralLinearGroup.congrLinearEquiv e).toMonoidHom.comp (MonoidHom.snd _ _) := rfl
  rw [h', homologyMap_comp, hw, map_zero, map_zero]

section Blocks

variable {E₁ E₂ E : Type u} [AddCommGroup E₁] [Module R E₁] [AddCommGroup E₂] [Module R E₂] [AddCommGroup E] [Module R E]

omit [ManyUnits R] [DecidableEq R] in
variable (R E₁ E₂) in
/-- The product of two automorphisms. -/
def prodGL : GL R E₁ × GL R E₂ →* GL R (E₁ × E₂) where
  toFun x := LinearMap.GeneralLinearGroup.ofLinearEquiv
    ((LinearMap.GeneralLinearGroup.toLinearEquiv x.1).prodCongr (LinearMap.GeneralLinearGroup.toLinearEquiv x.2))
  map_one' := Units.ext rfl
  map_mul' _ _ := Units.ext rfl

/-- The block sum of two automorphisms, for a decomposition. -/
def blockGL (s : (E₁ × E₂) ≃ₗ[R] E) : GL R E₁ × GL R E₂ →* GL R E :=
  (LinearMap.GeneralLinearGroup.congrLinearEquiv s).toMonoidHom.comp (prodGL R E₁ E₂)

omit [ManyUnits R] [DecidableEq R] in
theorem blockGL_smul (s : (E₁ × E₂) ≃ₗ[R] E) (g : GL R E₁ × GL R E₂) (x : E₁ × E₂) :
    blockGL s g • s x = s (g.1 • x.1, g.2 • x.2) := by
  change s (prodGL R E₁ E₂ g • s.symm (s x)) = _
  rw [LinearEquiv.symm_apply_apply]
  rfl

omit [ManyUnits R] [DecidableEq R] in
theorem blockGL_swap (s : (E₁ × E₂) ≃ₗ[R] E) : (blockGL ((LinearEquiv.prodComm R E₂ E₁).trans s)).comp
    (MulEquiv.prodComm (M := GL R E₁) (N := GL R E₂)).toMonoidHom = blockGL s :=
  MonoidHom.ext fun g => Units.ext (LinearMap.ext fun x => by
    obtain ⟨x, rfl⟩ := s.surjective x
    exact (blockGL_smul ((LinearEquiv.prodComm R E₂ E₁).trans s) (g.2, g.1) (x.2, x.1)).trans
      (blockGL_smul s g x).symm)

/-- A unit and an automorphism as an entry and a block. -/
def unitBlock (R E' E₂ : Type u) [CommRing R] [AddCommGroup E'] [Module R E'] [AddCommGroup E₂] [Module R E₂] :
    Rˣ × GL R E₂ →* (Fin 1 → Rˣ) × GL R (E' × E₂) where
  toFun x := (fun _ => x.1, prodGL R E' E₂ (1, x.2))
  map_one' := Prod.ext rfl (map_one (prodGL R E' E₂))
  map_mul' x y := Prod.ext rfl ((congrArg (prodGL R E' E₂) (Prod.ext (one_mul 1).symm rfl)).trans
    (map_mul (prodGL R E' E₂) (1, x.2) (1, y.2)))

/-- The decomposition with one line and the rest. -/
def lineSplit (s : (E₁ × E₂) ≃ₗ[R] E) (θ : ((Fin 1 → R) × E') ≃ₗ[R] E₁) : ((Fin 1 → R) × (E' × E₂)) ≃ₗ[R] E :=
  ((LinearEquiv.prodAssoc R (Fin 1 → R) E' E₂).symm.trans (θ.prodCongr (LinearEquiv.refl R E₂))).trans s

omit [ManyUnits R] [DecidableEq R] in
theorem blockGL_scalarOne (s : (E₁ × E₂) ≃ₗ[R] E) (θ : ((Fin 1 → R) × E') ≃ₗ[R] E₁) :
    (blockGL s).comp ((scalarOne θ).prodMap (MonoidHom.id _)) = (levi (lineSplit s θ)).comp (unitBlock R E' E₂) :=
  MonoidHom.ext fun g => Units.ext (LinearMap.ext fun x => by
    obtain ⟨⟨a, b, c⟩, rfl⟩ := (lineSplit s θ).surjective x
    refine Eq.trans ?_ (levi_smul (lineSplit s θ) (unitBlock R E' E₂ g) (a, b, c)).symm
    refine (blockGL_smul s (scalarOne θ g.1, g.2) (θ (a, b), c)).trans ?_
    rw [scalarOne_smul]
    exact congrArg s (Prod.ext (congrArg θ (Prod.ext rfl (one_smul (GL R E') b).symm)) rfl))

/-- **The Bloch map is zero on the block sums** of a scalar on one line and a block, for a class with zero image in the
homology of the block. -/
theorem rankBloch_scalarOne {N m : ℕ} (hN : N = 2 + (m + 1)) (s : (E₁ × E₂) ≃ₗ[R] (Fin N → R))
    (θ : ((Fin 1 → R) × E') ≃ₗ[R] E₁) (e : (E' × E₂) ≃ₗ[R] (Fin (2 + m) → R)) (w)
    (hw : homologyMap k (MonoidHom.snd Rˣ (GL R E₂)) 3 w = 0) :
    rankBloch R k N (homologyMap k (blockGL s) 3 (homologyMap k ((scalarOne θ).prodMap (MonoidHom.id _)) 3 w)) = 0 := by
  rw [← homologyMap_comp, blockGL_scalarOne, homologyMap_comp]
  refine rankBloch_levi_eq_zero k hN (lineSplit s θ) e _ ?_
  have h : (MonoidHom.snd (Fin 1 → Rˣ) (GL R (E' × E₂))).comp (unitBlock R E' E₂) =
      ((prodGL R E' E₂).comp (MonoidHom.inr _ _)).comp (MonoidHom.snd _ _) := rfl
  rw [← homologyMap_comp, h, homologyMap_comp, hw, map_zero]

end Blocks

section Additivity

omit [Algebra ℚ k] in
theorem fst_cross {G H : Type u} [Group G] [Group H] {p q n : ℕ} (h : p + q = n) (hq : q ≠ 0) (a) (b) :
    homologyMap k (MonoidHom.fst G H) n (cross k h (a ⊗ₜ b)) = 0 := by
  have e := homologyMap_cross k (MonoidHom.id G) (1 : H →* H) h a b
  rw [CentralKill.homologyMap_one k hq, tmul_zero, map_zero] at e
  exact (homologyMap_comp k ((MonoidHom.id G).prodMap (1 : H →* H)) (MonoidHom.fst G H) n _).trans
    ((congrArg _ e).trans (map_zero _))

omit [Algebra ℚ k] in
theorem snd_cross {G H : Type u} [Group G] [Group H] {p q n : ℕ} (h : p + q = n) (hp : p ≠ 0) (a) (b) :
    homologyMap k (MonoidHom.snd G H) n (cross k h (a ⊗ₜ b)) = 0 := by
  have e := homologyMap_cross k (1 : G →* G) (MonoidHom.id H) h a b
  rw [CentralKill.homologyMap_one k hp, zero_tmul, map_zero] at e
  exact (homologyMap_comp k ((1 : G →* G).prodMap (MonoidHom.id H)) (MonoidHom.snd G H) n _).trans
    ((congrArg _ e).trans (map_zero _))

/-- The Bloch map is zero on the block sums of classes of degrees one and two. -/
theorem rankBloch_diagSum_cross (m : ℕ) {p q : ℕ} (h : p + q = 3) (hp : p ≠ 0) (hq : q ≠ 0) (a) (b) :
    rankBloch R k (2 + m + (2 + m)) (homologyMap k (diagSum R (2 + m) (2 + m)) 3 (cross k h (a ⊗ₜ b))) = 0 := by
  let s : ((Fin (2 + m) → R) × (Fin (2 + m) → R)) ≃ₗ[R] (Fin (2 + m + (2 + m)) → R) := split R rfl
  let θ : ((Fin 1 → R) × (Fin (m + 1) → R)) ≃ₗ[R] (Fin (2 + m) → R) := split R (by omega)
  let e : ((Fin (m + 1) → R) × (Fin (2 + m) → R)) ≃ₗ[R] (Fin (2 + (m + 1 + m)) → R) := split R (by omega)
  have hN : 2 + m + (2 + m) = 2 + (m + 1 + m + 1) := by omega
  change rankBloch R k _ (homologyMap k (blockGL s) 3 _) = 0
  obtain rfl | rfl : p = 1 ∨ q = 1 := by omega
  · obtain ⟨a, rfl⟩ := scalarOne_surjective k (m + 1) θ a
    have hc := homologyMap_cross k (scalarOne θ) (MonoidHom.id (GL R (Fin (2 + m) → R))) h a b
    rw [homologyMap_id'] at hc
    rw [← hc]
    exact rankBloch_scalarOne k hN s θ e _ (snd_cross k h hp a b)
  · obtain ⟨b, rfl⟩ := scalarOne_surjective k (m + 1) θ b
    have hc := homologyMap_cross k (MonoidHom.id (GL R (Fin (2 + m) → R))) (scalarOne θ) h a b
    rw [homologyMap_id'] at hc
    have hs := rankBloch_scalarOne k hN ((LinearEquiv.prodComm R _ _).trans s) θ e
      (homologyMap k (MulEquiv.prodComm (M := GL R (Fin (2 + m) → R)) (N := Rˣ)).toMonoidHom 3 (cross k h (a ⊗ₜ b)))
      ((homologyMap_comp k _ _ 3 _).symm.trans (fst_cross k h hq a b))
    rw [← hc, ← blockGL_swap s, homologyMap_comp]
    refine Eq.trans (congrArg (fun z => rankBloch R k (2 + m + (2 + m)) (homologyMap k _ 3 z)) ?_) hs
    rw [← homologyMap_comp, ← homologyMap_comp]
    rfl

omit [ManyUnits R] [DecidableEq R] [Algebra ℚ k] in
theorem mul_inl (n : ℕ) (x) :
    homologyMap k (stableBlocks R).mul n (homologyMap k (MonoidHom.inl _ _) n x) = x := by
  have e : (stableBlocks R).mul.comp (MonoidHom.inl _ _) = (stableBlocks R).place 0 := MonoidHom.ext fun x =>
    (congrArg ((stableBlocks R).place 0 x * ·) (map_one ((stableBlocks R).place 1))).trans (mul_one _)
  rw [← homologyMap_comp, e, homologyMap_eq_of_conj k _ _ ((stableBlocks R).finConj_place 0), homologyMap_id']

omit [ManyUnits R] [DecidableEq R] [Algebra ℚ k] in
theorem mul_inr (n : ℕ) (x) :
    homologyMap k (stableBlocks R).mul n (homologyMap k (MonoidHom.inr _ _) n x) = x := by
  have e : (stableBlocks R).mul.comp (MonoidHom.inr _ _) = (stableBlocks R).place 1 := MonoidHom.ext fun x =>
    (congrArg (· * (stableBlocks R).place 1 x) (map_one ((stableBlocks R).place 0))).trans (one_mul _)
  rw [← homologyMap_comp, e, homologyMap_eq_of_conj k _ _ ((stableBlocks R).finConj_place 1), homologyMap_id']

omit [ManyUnits R] [DecidableEq R] [Algebra ℚ k] in
/-- The block sum of two levels. -/
theorem mul_inStable (a b n : ℕ) (z) :
    homologyMap k (stableBlocks R).mul n (homologyMap k ((inStable R a).prodMap (inStable R b)) n z) =
      homologyMap k (inStable R (a + b)) n (homologyMap k (levelSum R a b) n z) := by
  rw [← homologyMap_blockPair (levelSeq_injective a b), ← homologyMap_comp, ← inclusion_levelSum, homologyMap_comp]

variable (R) in
/-- The difference between the value on a block sum and the sum of the values. -/
def defect : groupHomology (Rep.trivial k (stableGL R × stableGL R) k) 3 →ₗ[k] k ⊗[ℤ] PreBlochGroup₂ R :=
  stableBloch R k ∘ₗ (stableBlocks R).additivityDefect k 3

theorem defect_apply (z) : defect R k z = stableBloch R k (homologyMap k (stableBlocks R).mul 3 z) -
    stableBloch R k (homologyMap k (MonoidHom.fst _ _) 3 z) - stableBloch R k (homologyMap k (MonoidHom.snd _ _) 3 z) := by
  rw [defect, LinearMap.comp_apply, BlockGroup.additivityDefect, LinearMap.sub_apply, LinearMap.sub_apply, map_sub,
    map_sub]

theorem defect_inl (x) : defect R k (homologyMap k (MonoidHom.inl _ _) 3 x) = 0 := by
  rw [defect_apply, mul_inl, ← homologyMap_comp, ← homologyMap_comp, MonoidHom.fst_comp_inl, MonoidHom.snd_comp_inl,
    homologyMap_id', CentralKill.homologyMap_one k (by omega), map_zero, sub_self, sub_zero]

theorem defect_inr (x) : defect R k (homologyMap k (MonoidHom.inr _ _) 3 x) = 0 := by
  rw [defect_apply, mul_inr, ← homologyMap_comp, ← homologyMap_comp, MonoidHom.fst_comp_inr, MonoidHom.snd_comp_inr,
    homologyMap_id', CentralKill.homologyMap_one k (by omega), map_zero, sub_zero, sub_self]

/-- The difference is zero if one of the degrees is zero. -/
theorem defect_cross_zero {p q : ℕ} (h : p + q = 3) (hpq : p = 0 ∨ q = 0) (a) (b) :
    defect R k (cross k h (a ⊗ₜ b)) = 0 := by
  obtain rfl | rfl := hpq
  · have e := homologyMap_cross k (1 : stableGL R →* stableGL R) (MonoidHom.id _) h a b
    rw [homologyMap_id', homologyMap_zero_end] at e
    rw [← e, show (1 : stableGL R →* stableGL R).prodMap (MonoidHom.id (stableGL R)) =
      (MonoidHom.inr _ _).comp (MonoidHom.snd _ _) from rfl, homologyMap_comp]
    exact defect_inr k _
  · have e := homologyMap_cross k (MonoidHom.id _) (1 : stableGL R →* stableGL R) h a b
    rw [homologyMap_id', homologyMap_zero_end] at e
    rw [← e, show (MonoidHom.id (stableGL R)).prodMap (1 : stableGL R →* stableGL R) =
      (MonoidHom.inl _ _).comp (MonoidHom.fst _ _) from rfl, homologyMap_comp]
    exact defect_inl k _

/-- The value on the block sum of classes of degrees one and two. -/
theorem stableBloch_mul_cross (m : ℕ) {p q : ℕ} (h : p + q = 3) (hp : p ≠ 0) (hq : q ≠ 0) (a) (b) :
    stableBloch R k (homologyMap k (stableBlocks R).mul 3
      (homologyMap k ((inStable R (2 + m)).prodMap (inStable R (2 + m))) 3 (cross k h (a ⊗ₜ b)))) = 0 := by
  have hs : (levelGLEquiv R (2 + m + (2 + m))).toMonoidHom.comp (levelSum R (2 + m) (2 + m)) =
      (diagSum R (2 + m) (2 + m)).comp ((levelGLEquiv R (2 + m)).toMonoidHom.prodMap
        (levelGLEquiv R (2 + m)).toMonoidHom) :=
    MonoidHom.ext fun x => (levelGLEquiv R (2 + m + (2 + m))).apply_symm_apply _
  rw [mul_inStable, stableBloch_inStable, ← homologyMap_comp, hs, homologyMap_comp, homologyMap_cross]
  exact rankBloch_diagSum_cross k m h hp hq _ _

theorem defect_level (m : ℕ) (z) :
    defect R k (homologyMap k ((inStable R (2 + m)).prodMap (inStable R (2 + m))) 3 z) = 0 := by
  have key : defect R k ∘ₗ homologyMap k ((inStable R (2 + m)).prodMap (inStable R (2 + m))) 3 = 0 :=
    cross_ext k fun p q h a b => by
      rw [LinearMap.zero_apply, LinearMap.comp_apply]
      by_cases hpq : p = 0 ∨ q = 0
      · rw [homologyMap_cross]; exact defect_cross_zero k h hpq _ _
      · rw [defect_apply, stableBloch_mul_cross k m h (fun h => hpq (.inl h)) (fun h => hpq (.inr h)),
          homologyMap_cross, fst_cross k h fun h => hpq (.inr h), snd_cross k h fun h => hpq (.inl h), map_zero,
          sub_zero, sub_zero]
  exact LinearMap.congr_fun key z

/-- **The Bloch map takes block sums to sums.** -/
theorem stableBloch_additivity : stableBloch R k ∘ₗ (stableBlocks R).additivityDefect k 3 = 0 := by
  refine LinearMap.ext fun z => ?_
  obtain ⟨N, z, rfl⟩ := exists_homologyMap_subtype_eq k
    (S := fun N => (levelInStable R N).prod (levelInStable R N)) (fun i j =>
      let ⟨l, hi, hj⟩ := levelInStable_directed R i j
      ⟨l, Subgroup.prod_mono hi hi, Subgroup.prod_mono hj hj⟩)
    (iSup_prod_self (levelInStable_directed R) (iSup_levelInStable R)) 3 z
  let j : levelInStable R N →* levelGL R (2 + N) :=
    (Subgroup.inclusion (levelGL_mono R (Nat.le_add_left N 2))).comp
      ((stableGL R).subtype.subgroupComap (levelGL R N))
  refine Eq.trans (congrArg (defect R k) ?_) (defect_level k N (homologyMap k ((j.prodMap j).comp
    ((levelInStable R N).prodEquiv (levelInStable R N)).toMonoidHom) 3 z))
  rw [← homologyMap_comp]
  rfl

end Additivity

section One

omit [ManyUnits R] [DecidableEq R] in
theorem diagUnits_bijective : Function.Bijective (diagUnits R 1) := by
  refine ⟨fun l l' h => funext fun i => Units.ext ?_, fun g => ?_⟩
  · have h := congrFun (LinearMap.congr_fun (congrArg Units.val h) fun _ => 1) i
    exact (mul_one _).symm.trans (h.trans (mul_one _))
  · have hv (v : Fin 1 → R) : v = v 0 • fun _ => 1 := funext fun i => by
      rw [Subsingleton.elim i 0]; exact (mul_one _).symm
    have hg (g : GL R (Fin 1 → R)) (v : Fin 1 → R) : g.val v = v 0 • g.val fun _ => 1 :=
      (congrArg g.val (hv v)).trans (map_smul _ _ _)
    have hm (g h : GL R (Fin 1 → R)) (hgh : g * h = 1) : g.val (fun _ => 1) 0 * h.val (fun _ => 1) 0 = 1 := by
      have e : g.val (h.val fun _ => 1) = fun _ => 1 := LinearMap.congr_fun (congrArg Units.val hgh) _
      rw [hg] at e
      exact (mul_comm _ _).trans (congrFun e 0)
    refine ⟨fun _ => ⟨g.val (fun _ => 1) 0, g⁻¹.val (fun _ => 1) 0, hm _ _ (mul_inv_cancel g),
      hm _ _ (inv_mul_cancel g)⟩, Units.ext (LinearMap.ext fun v => funext fun i => ?_)⟩
    rw [Subsingleton.elim i 0, hg g v]
    exact mul_comm _ _

/-- **The Bloch map is zero on the units.** -/
theorem stableBloch_one (x) : stableBloch R k (homologyMap k (inStable R 1) 3 x) = 0 := by
  let U := MulEquiv.ofBijective (diagUnits R 1) diagUnits_bijective
  have h₀ : homologyMap k (inStable R 1) 3 x =
      homologyMap k (inStable R (1 + 2)) 3 (homologyMap k (levelSum R 1 2) 3 (homologyMap k (MonoidHom.inl _ _) 3 x)) := by
    have e := homologyMap_comp k (MonoidHom.inl _ _) ((inStable R 1).prodMap (inStable R 2)) 3 x
    rw [← mul_inStable, ← e, show ((inStable R 1).prodMap (inStable R 2)).comp
      (MonoidHom.inl _ _) = (MonoidHom.inl _ _).comp (inStable R 1) from
        MonoidHom.ext fun y => Prod.ext rfl (map_one (inStable R 2)), homologyMap_comp, mul_inl]
  have h₁ : ((levelGLEquiv R (1 + 2)).toMonoidHom.comp (levelSum R 1 2)).comp (MonoidHom.inl _ _) =
      (levi (split R rfl)).comp ((MonoidHom.inl _ _).comp (U.symm.toMonoidHom.comp (levelGLEquiv R 1).toMonoidHom)) := by
    rw [← diagSum_diagUnits]
    refine MonoidHom.ext fun y => ((levelGLEquiv R (1 + 2)).apply_symm_apply _).trans
      (congrArg (diagSum R 1 2) (Prod.ext ?_ (map_one (levelGLEquiv R 2))))
    exact (U.apply_symm_apply (levelGLEquiv R 1 y)).symm
  rw [h₀, stableBloch_inStable, ← homologyMap_comp, ← homologyMap_comp, h₁, homologyMap_comp]
  refine rankBloch_levi_eq_zero k (m := 0) rfl (split R rfl) (LinearEquiv.refl R _) _ ?_
  rw [← homologyMap_comp, ← MonoidHom.comp_assoc, MonoidHom.snd_comp_inl, MonoidHom.one_comp]
  exact CentralKill.homologyMap_one k (by omega) x

end One

end

end StableBloch
