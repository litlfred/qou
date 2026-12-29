import MathlibExt.LineInjectivity
import MathlibExt.RationalKIndecomposable

/-!
# Block sums and the indecomposable K-group

Let `R` be a commutative ring.

* `KTheory.blockPair`: the block sum `GL(R) × GL(R) → GL(R)` for two disjoint sequences of indices. All these maps
  agree on homology.
* `KTheory.levelSum`: the block sum `GL_a(R) × GL_b(R) → GL_{a+b}(R)`.
* `KTheory.levelToInd_levelSum`: its composite with `H_n(GL_{a+b}(R); ℚ) → K_n^ind(R)_ℚ` is the sum over the two
  factors.
* `KTheory.levelToInd_two_surjective`: **`H_3(GL₂(R); ℚ) → K_3^ind(R)_ℚ` is surjective** if `R` has many units.
-/

open groupHomology

universe u

namespace KTheory

local notation "GL" => LinearMap.GeneralLinearGroup

noncomputable section

section Pair

variable {R : Type u} [Ring R] {e : Fin 2 → ℕ → ℕ} (he : Function.Injective fun x : Fin 2 × ℕ => e x.1 x.2)

/-- The block sum of two matrices, for two disjoint sequences of indices. -/
def blockPair : stableGL R × stableGL R →* stableGL R where
  toFun x := pushGL (injective_block he 0) x.1 * pushGL (injective_block he 1) x.2
  map_one' := by rw [Prod.fst_one, Prod.snd_one, map_one, map_one, one_mul]
  map_mul' x y := by
    rw [Prod.fst_mul, Prod.snd_mul, map_mul, map_mul]
    exact (commute_block he (by decide) y.1 x.2).mul_mul_mul_comm _ _

/-- **All block sums agree on homology.** -/
theorem homologyMap_blockPair (k : Type u) [CommRing k] (n : ℕ) :
    homologyMap k (blockPair he) n = homologyMap k (stableBlocks R).mul n := by
  refine homologyMap_eq_of_conj k _ _ (fun S hS => ?_) n
  obtain ⟨N, hN⟩ := exists_levelGL_of_finite (R := R) ((hS.image Prod.fst).union (hS.image Prod.snd))
  obtain ⟨h, h₁, H⟩ := exists_elementary_conj (R := R) (ι := Fin 2) (e := evenOdd) (e' := e) injective_evenOdd he
    (injective_block injective_evenOdd) (injective_block he) N
  refine ⟨⟨h, elementary_le_stableGL h₁⟩, fun s hs => Subtype.ext ?_⟩
  have h₀ := H 0 _ (hN s.1 (Or.inl ⟨s, hs, rfl⟩))
  have h₂ := H 1 _ (hN s.2 (Or.inr ⟨s, hs, rfl⟩))
  refine (congrArg₂ (· * ·) h₀.symm h₂.symm).trans ?_
  change h * _ * h⁻¹ * (h * _ * h⁻¹) = h * (pushUnits _ s.1.1 * pushUnits _ s.2.1) * h⁻¹
  group

end Pair

variable {R : Type u} [CommRing R]

section Level

variable (a b : ℕ)

/-- Two disjoint sequences of indices that begin with `0, …, a - 1` and `a, …, a + b - 1`. -/
def levelSeq (i : Fin 2) (j : ℕ) : ℕ :=
  if i = 0 then (if j < a then j else 2 * j + (a + b)) else if j < b then a + j else 2 * j + (a + b) + 1

theorem levelSeq_injective : Function.Injective fun x : Fin 2 × ℕ => levelSeq a b x.1 x.2 := by
  rintro ⟨i, x⟩ ⟨j, y⟩ h
  change levelSeq a b i x = levelSeq a b j y at h
  fin_cases i <;> fin_cases j <;> simp only [levelSeq] at h <;> simp at h <;> split_ifs at h <;>
    first | (exact Prod.ext rfl (by dsimp only; omega)) | omega

variable (R) in
/-- The block sum `GL_a(R) × GL_b(R) → GL_{a+b}(R)`. -/
def diagSum : GL R (Fin a → R) × GL R (Fin b → R) →* GL R (Fin (a + b) → R) :=
  (LinearMap.GeneralLinearGroup.congrLinearEquiv (LineGenerators.split R rfl)).toMonoidHom.comp
    { toFun := fun x => LinearMap.GeneralLinearGroup.ofLinearEquiv
        ((LinearMap.GeneralLinearGroup.toLinearEquiv x.1).prodCongr
          (LinearMap.GeneralLinearGroup.toLinearEquiv x.2))
      map_one' := Units.ext rfl
      map_mul' := fun _ _ => Units.ext rfl }

theorem split_apply (v : Fin a → R) (w : Fin b → R) :
    LineGenerators.split R rfl (v, w) = blockVec finSumFinEquiv v w := by
  refine funext fun i => ?_
  obtain ⟨i, rfl⟩ := finSumFinEquiv.surjective i
  rcases i with i | i
  · rw [blockVec_inl]
    exact congrArg (Sum.elim v w) (finSumFinEquiv.symm_apply_apply _)
  · rw [blockVec_inr]
    exact congrArg (Sum.elim v w) (finSumFinEquiv.symm_apply_apply _)

theorem diagSum_smul (x : GL R (Fin a → R) × GL R (Fin b → R)) (v : Fin a → R) (w : Fin b → R) :
    (diagSum R a b x).val (blockVec finSumFinEquiv v w) = blockVec finSumFinEquiv (x.1.val v) (x.2.val w) := by
  rw [← split_apply, ← split_apply]
  exact LineHomology.congr_smul (LineGenerators.split R rfl) _ (v, w)

variable (R) in
/-- The block sum of the groups `GL_a(R)` and `GL_b(R)` in `GL(R)`. -/
def levelSum : levelGL R a × levelGL R b →* levelGL R (a + b) :=
  (levelGLEquiv R (a + b)).symm.toMonoidHom.comp
    ((diagSum R a b).comp ((levelGLEquiv R a).toMonoidHom.prodMap (levelGLEquiv R b).toMonoidHom))

/-- The block sum in `GL_{a+b}(R)` is a block sum in `GL(R)`. -/
theorem inclusion_levelSum : (Subgroup.inclusion (levelGL_le_stableGL R (a + b))).comp (levelSum R a b) =
    (blockPair (levelSeq_injective a b)).comp ((Subgroup.inclusion (levelGL_le_stableGL R a)).prodMap
      (Subgroup.inclusion (levelGL_le_stableGL R b))) := by
  have he := levelSeq_injective a b
  have hb₀ (i : ℕ) (hi : i < a) : levelSeq a b 0 i = i := by simp [levelSeq, hi]
  have hb₁ (i : ℕ) (hi : i < b) : levelSeq a b 1 i = a + i := by simp [levelSeq, hi]
  have h₀ : ∀ i j, levelSeq a b 0 i ≠ levelSeq a b 1 j := fun i j h =>
    absurd (congrArg Prod.fst (@he (0, i) (1, j) h)) (by simp)
  refine MonoidHom.ext fun x => ?_
  have hm : (blockPair he ((Subgroup.inclusion (levelGL_le_stableGL R a)) x.1,
      (Subgroup.inclusion (levelGL_le_stableGL R b)) x.2) : (StableEnd R)ˣ) ∈ levelGL R (a + b) :=
    mul_mem (pushGL_mem_levelGL _ (fun i hi => by rw [hb₀ i hi]; omega) x.1.2)
      (pushGL_mem_levelGL _ (fun i hi => by rw [hb₁ i hi]; omega) x.2.2)
  suffices h : levelSum R a b x = ⟨_, hm⟩ from
    Subtype.ext (congrArg (fun y : levelGL R (a + b) => (y : (StableEnd R)ˣ)) h :)
  refine (levelGLEquiv R (a + b)).injective (((levelGLEquiv R (a + b)).apply_symm_apply _).trans
    (Units.ext (LinearMap.ext fun u => ?_)))
  rw [← blockVec_comp finSumFinEquiv u]
  refine (diagSum_smul a b _ _ _).trans ?_
  generalize (fun i => u (finSumFinEquiv (.inl i))) = v
  generalize (fun i => u (finSumFinEquiv (.inr i))) = w
  have hin (k : Fin 2) (v : ℕ →₀ R) (i : ℕ) : blockIn R (levelSeq a b k) v (levelSeq a b k i) = v i :=
    Finsupp.mapDomain_apply_of_injective (injective_block he k) v i
  have hin' {k l : Fin 2} (h : ∀ i j, levelSeq a b k i ≠ levelSeq a b l j) (v : ℕ →₀ R) (i : ℕ) :
      blockIn R (levelSeq a b l) v (levelSeq a b k i) = 0 :=
    Finsupp.mapDomain_notin_range v _ fun ⟨j, hj⟩ => h i j hj.symm
  have hv : levelIncl R (a + b) (blockVec finSumFinEquiv v w) =
      blockIn R (levelSeq a b 0) (levelIncl R a v) + blockIn R (levelSeq a b 1) (levelIncl R b w) := by
    rw [levelIncl_blockVec, levelIncl_apply, levelIncl_apply, map_sum, map_sum]
    refine congrArg₂ (· + ·) (Finset.sum_congr rfl fun i _ => ?_) (Finset.sum_congr rfl fun i _ => ?_)
    · refine Eq.symm (Finsupp.mapDomain_single.trans ?_)
      rw [hb₀ i i.2]; rfl
    · refine Eq.symm (Finsupp.mapDomain_single.trans ?_)
      rw [hb₁ i i.2]; rfl
  have hx : push (injective_block he 0) ((x.1 : (StableEnd R)ˣ) : StableEnd R)
      (push (injective_block he 1) ((x.2 : (StableEnd R)ˣ) : StableEnd R)
        (levelIncl R (a + b) (blockVec finSumFinEquiv v w))) =
        blockIn R (levelSeq a b 0) (((x.1 : (StableEnd R)ˣ) : StableEnd R) (levelIncl R a v)) +
          blockIn R (levelSeq a b 1) (((x.2 : (StableEnd R)ˣ) : StableEnd R) (levelIncl R b w)) := by
    rw [hv, map_add, map_add, push_apply_blockIn _ (fun i j => (h₀ j i).symm), push_apply_blockIn_self,
      push_apply_blockIn_self, push_apply_blockIn _ h₀]
  refine blockVec_ext finSumFinEquiv (fun i => ?_) fun i => ?_
  · have hi : ((finSumFinEquiv (.inl i : Fin a ⊕ Fin b) : Fin (a + b)) : ℕ) = levelSeq a b 0 i := (hb₀ i i.2).symm
    refine Eq.symm ((DFunLike.congr_fun hx _).trans ?_)
    rw [hi, Finsupp.add_apply, hin, hin' h₀, add_zero, blockVec_inl]
    rfl
  · have hi : ((finSumFinEquiv (.inr i : Fin a ⊕ Fin b) : Fin (a + b)) : ℕ) = levelSeq a b 1 i := (hb₁ i i.2).symm
    refine Eq.symm ((DFunLike.congr_fun hx _).trans ?_)
    rw [hi, Finsupp.add_apply, hin, hin' (fun i j => (h₀ j i).symm), zero_add, blockVec_inr]
    rfl

variable (R) in
/-- The diagonal automorphisms of `Rᵃ`. -/
def diagUnits : (Fin a → Rˣ) →* GL R (Fin a → R) where
  toFun l := LinearMap.GeneralLinearGroup.ofLinearEquiv (LinearEquiv.piCongrRight fun i => LinearEquiv.smulOfUnit (l i))
  map_one' := Units.ext (LinearMap.ext fun v => funext fun i => one_mul (v i))
  map_mul' l l' := Units.ext (LinearMap.ext fun v => funext fun i => mul_assoc (l i : R) (l' i) (v i))

theorem diagSum_diagUnits : (diagSum R a b).comp ((diagUnits R a).prodMap (MonoidHom.id _)) =
    LineHomology.levi (LineGenerators.split R rfl) := by
  refine MonoidHom.ext fun x => Units.ext (LinearMap.ext fun u => ?_)
  obtain ⟨⟨v, w⟩, rfl⟩ := (LineGenerators.split R rfl).surjective u
  refine Eq.trans ?_ (LineHomology.levi_smul (LineGenerators.split R rfl) x (v, w)).symm
  exact LineHomology.congr_smul (LineGenerators.split R rfl) _ (v, w)

end Level

section Indecomposable

variable {R : Type} [CommRing R] (n a b : ℕ)

/-- **Block sums become sums in the indecomposable K-group.** -/
theorem levelToInd_levelSum (z) : levelToInd R n (a + b) (homologyMap ℚ (levelSum R a b) n z) =
    levelToInd R n a (homologyMap ℚ (MonoidHom.fst _ _) n z) + levelToInd R n b (homologyMap ℚ (MonoidHom.snd _ _) n z) := by
  let j := (Subgroup.inclusion (levelGL_le_stableGL R a)).prodMap (Subgroup.inclusion (levelGL_le_stableGL R b))
  have e : homologyMap ℚ (Subgroup.inclusion (levelGL_le_stableGL R (a + b))) n (homologyMap ℚ (levelSum R a b) n z) =
      homologyMap ℚ (stableBlocks R).mul n (homologyMap ℚ j n z) := by
    rw [← homologyMap_comp, inclusion_levelSum, homologyMap_comp, homologyMap_blockPair]
  have e₁ : homologyMap ℚ (Subgroup.inclusion (levelGL_le_stableGL R a)) n (homologyMap ℚ (MonoidHom.fst _ _) n z) =
      homologyMap ℚ (MonoidHom.fst _ _) n (homologyMap ℚ j n z) := by
    rw [← homologyMap_comp, ← homologyMap_comp]; rfl
  have e₂ : homologyMap ℚ (Subgroup.inclusion (levelGL_le_stableGL R b)) n (homologyMap ℚ (MonoidHom.snd _ _) n z) =
      homologyMap ℚ (MonoidHom.snd _ _) n (homologyMap ℚ j n z) := by
    rw [← homologyMap_comp, ← homologyMap_comp]; rfl
  rw [levelToInd, levelToInd, levelToInd, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, e, e₁, e₂,
    ← map_add]
  refine (Submodule.Quotient.eq _).2 (Submodule.mem_sup_left ⟨homologyMap ℚ j n z, ?_⟩)
  rw [BlockGroup.additivityDefect, LinearMap.sub_apply, LinearMap.sub_apply, sub_sub]

section ManyUnits

variable [ManyUnits R] [DecidableEq R]

theorem range_levelToInd_succ (m : ℕ) :
    LinearMap.range (levelToInd R 3 (1 + (2 + m))) ≤ LinearMap.range (levelToInd R 3 (2 + m)) := by
  let _ := LineGenerators.decidableEqGL (Pi.basisFun R (Fin (1 + (2 + m))))
  rintro _ ⟨x, rfl⟩
  obtain ⟨z, hz⟩ := LineInjectivity.levi_surjective_three (k := ℚ)
    (LineGenerators.split R (show 3 + m = 1 + (2 + m) by omega)) (LineGenerators.split R rfl)
    (Pi.basisFun R (Fin (2 + m))) (homologyMap ℚ (levelGLEquiv R (1 + (2 + m))).toMonoidHom 3 x)
  let j : (Fin 1 → Rˣ) × GL R (Fin (2 + m) → R) →* levelGL R 1 × levelGL R (2 + m) :=
    ((levelGLEquiv R 1).symm.toMonoidHom.comp (diagUnits R 1)).prodMap (levelGLEquiv R (2 + m)).symm.toMonoidHom
  have hj : (levelSum R 1 (2 + m)).comp j =
      (levelGLEquiv R (1 + (2 + m))).symm.toMonoidHom.comp (LineHomology.levi (LineGenerators.split R rfl)) := by
    rw [← diagSum_diagUnits]
    refine MonoidHom.ext fun x => congrArg (levelGLEquiv R (1 + (2 + m))).symm (congrArg (diagSum R 1 (2 + m)) ?_)
    exact Prod.ext ((levelGLEquiv R 1).apply_symm_apply _) ((levelGLEquiv R (2 + m)).apply_symm_apply _)
  have hx : homologyMap ℚ (levelSum R 1 (2 + m)) 3 (homologyMap ℚ j 3 z) = x := by
    rw [← homologyMap_comp, hj, homologyMap_comp, hz, ← homologyMap_comp]
    have h : (levelGLEquiv R (1 + (2 + m))).symm.toMonoidHom.comp (levelGLEquiv R (1 + (2 + m))).toMonoidHom =
        MonoidHom.id _ := MonoidHom.ext fun y => (levelGLEquiv R (1 + (2 + m))).symm_apply_apply y
    rw [h, homologyMap_id]
  rw [← hx, levelToInd_levelSum, levelToInd_one, LinearMap.zero_apply, zero_add]
  exact ⟨_, rfl⟩

/-- **The rational third homology of `GL₂(R)` maps onto the indecomposable `K₃`**, if `R` has many units. -/
theorem levelToInd_two_surjective : Function.Surjective (levelToInd R 3 2) := by
  have key (m : ℕ) : LinearMap.range (levelToInd R 3 (2 + m)) ≤ LinearMap.range (levelToInd R 3 2) := by
    induction m with
    | zero => exact le_rfl
    | succ m ih =>
      have h : 2 + (m + 1) = 1 + (2 + m) := by omega
      rw [h]
      exact (range_levelToInd_succ m).trans ih
  intro y
  obtain ⟨x, rfl⟩ := (decomposable R 3).mkQ_surjective y
  obtain ⟨N, z, rfl⟩ := exists_homologyMap_subtype_eq ℚ (levelInStable_directed R) (iSup_levelInStable R) 3 x
  let j : levelInStable R N →* levelGL R (2 + N) :=
    (Subgroup.inclusion (levelGL_mono R (Nat.le_add_left N 2))).comp
      ((stableGL R).subtype.subgroupComap (levelGL R N))
  refine key N ⟨homologyMap ℚ j 3 z, congrArg (decomposable R 3).mkQ ?_⟩
  rw [← homologyMap_comp]
  rfl

end ManyUnits

end Indecomposable

end

end KTheory
