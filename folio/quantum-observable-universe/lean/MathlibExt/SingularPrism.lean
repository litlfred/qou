/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/

import MathlibExt.GromovChains

/-!
# Homotopy invariance of singular chains: the prism operator

Homotopic maps induce the same map on singular homology, with coefficients in any commutative
ring `R` [hatcher2002, Theorem 2.10]. The proof is the prism operator, written so that every
face computation is an identity between morphisms of the simplex category.

* A homotopy is taken as a map `H : X × Δ¹ → Y`. For `a : ⦋m⦌ → ⦋n⦌` and `b : ⦋m⦌ → ⦋1⦌`,
  `Q H s a b` is the singular simplex `t ↦ H (s (a t), b t)`. Faces act on `Q` by
  precomposition (`map_Q`, `Q_map`), so the boundary of a prism is computed in
  `SimplexCategory`.
* `thr m c : ⦋m⦌ → ⦋1⦌` sends the first `c` vertices to `0`. The `i`-th prism simplex of `s`
  is `Q H s (σ i) (thr (n + 1) (i + 1))`, and `prismSimplex` is their alternating sum: the
  standard triangulation of `Δⁿ × Δ¹`.
* `bd_prism_add_prism_bd`: `∂ P s + P ∂ s = g s − f s`, where `f` and `g` are the two ends of
  the homotopy. The proof splits the double sum of `∂ P s` into the terms on the diagonal,
  which telescope to `g s − f s`, and those below and above it, which cancel the terms of
  `P ∂ s` (`δ_comp_σ_lt`, `δ_comp_σ_gt`, `δ_comp_thr`). `bd_prism_zero` is degree `0`.
* `push_sub_push_mem_boundaries_of_homotopic`: if `f` and `g` are homotopic, then for every
  cycle `z`, `f z − g z` is a boundary (in degree `0`, for every chain).

Everything is proved, with no `sorry`, no axiom beyond Lean's three, and no use of
`Classical` in the file.
-/

open CategoryTheory SimplexCategory Simplicial NNReal

noncomputable section

namespace GromovNorm

lemma val_succAbove {n : ℕ} (p : Fin (n + 1)) (i : Fin n) :
    (p.succAbove i).val = if i.val < p.val then i.val else i.val + 1 := by
  unfold Fin.succAbove
  split_ifs with h1 h2 h2 <;> simp_all [Fin.lt_def]

lemma val_predAbove {n : ℕ} (p : Fin n) (i : Fin (n + 1)) :
    (p.predAbove i).val = if p.val < i.val then i.val - 1 else i.val := by
  unfold Fin.predAbove
  have e : p.castSucc < i ↔ p.val < i.val := Fin.lt_def
  by_cases h : p.castSucc < i
  · rw [dif_pos h, if_pos (e.1 h)]; simp
  · rw [dif_neg h, if_neg (fun h' => h (e.2 h'))]; simp

lemma hom_ext_val {m n : ℕ} {f g : ⦋m⦌ ⟶ ⦋n⦌}
    (h : ∀ j : Fin (m + 1), (f.toOrderHom j).val = (g.toOrderHom j).val) : f = g := by
  ext j : 3
  exact Fin.ext (h j)

@[simp] lemma val_δ {n : ℕ} (k : Fin (n + 2)) (j : Fin (n + 1)) :
    ((δ k).toOrderHom j).val = if j.val < k.val then j.val else j.val + 1 :=
  val_succAbove k j

@[simp] lemma val_σ {n : ℕ} (i : Fin (n + 1)) (j : Fin (n + 2)) :
    ((σ i).toOrderHom j).val = if i.val < j.val then j.val - 1 else j.val :=
  val_predAbove i j

@[simp] lemma val_comp {a b c : SimplexCategory} (f : a ⟶ b) (g : b ⟶ c) (j : Fin (a.len + 1)) :
    ((f ≫ g).toOrderHom j).val = (g.toOrderHom (f.toOrderHom j)).val := rfl

@[simp] lemma val_id {a : SimplexCategory} (j : Fin (a.len + 1)) :
    ((𝟙 a : a ⟶ a).toOrderHom j).val = j.val := rfl

/-- The monotone map `⦋m⦌ → ⦋1⦌` sending the first `c` vertices to `0` and the rest to `1`. -/
def thr (m c : ℕ) : ⦋m⦌ ⟶ ⦋1⦌ :=
  mkHom ⟨fun j => if j.val < c then 0 else 1, fun a b hab => by
    simp only [Fin.le_def] at hab
    dsimp only
    split_ifs with h1 h2 h2 <;> (simp [Fin.le_def]; try omega)⟩

@[simp] lemma val_thr (m c : ℕ) (j : Fin (m + 1)) :
    ((thr m c).toOrderHom j).val = if j.val < c then 0 else 1 := by
  show ((if j.val < c then (0 : Fin 2) else 1 : Fin 2) : ℕ) = _
  split_ifs <;> rfl

/-- Precomposing a threshold map with a face. -/
lemma δ_comp_thr (m c : ℕ) (k : Fin (m + 2)) :
    δ k ≫ thr (m + 1) c = thr m (if k.val < c then c - 1 else c) :=
  hom_ext_val fun j => by
    simp only [val_comp, val_thr, val_δ]
    split_ifs <;> omega

/-- `δ_k ≫ σ_i = 𝟙` for `k = i` or `k = i + 1`. -/
lemma δ_comp_σ_eq_id {n : ℕ} (i : Fin (n + 1)) (k : Fin (n + 2))
    (h : k.val = i.val ∨ k.val = i.val + 1) : δ k ≫ σ i = 𝟙 _ :=
  hom_ext_val fun j => by
    simp only [val_comp, val_δ, val_σ, val_id]
    split_ifs <;> omega

/-- `δ_k ≫ σ_i = σ_{i-1} ≫ δ_k` for `k < i`. -/
lemma δ_comp_σ_lt {n : ℕ} (i : Fin (n + 2)) (k : Fin (n + 3)) (h : k.val < i.val) :
    δ k ≫ σ i = σ (⟨i.val - 1, by omega⟩ : Fin (n + 1)) ≫ δ (⟨k.val, by omega⟩ : Fin (n + 2)) :=
  hom_ext_val fun j => by
    simp only [val_comp, val_δ, val_σ]
    split_ifs <;> omega

/-- `δ_k ≫ σ_i = σ_i ≫ δ_{k-1}` for `k > i + 1`. -/
lemma δ_comp_σ_gt {n : ℕ} (i : Fin (n + 2)) (k : Fin (n + 3)) (h : i.val + 1 < k.val) :
    δ k ≫ σ i = σ (⟨i.val, by omega⟩ : Fin (n + 1)) ≫ δ (⟨k.val - 1, by omega⟩ : Fin (n + 2)) :=
  hom_ext_val fun j => by
    simp only [val_comp, val_δ, val_σ]
    split_ifs <;> omega


lemma toTopMap_comp {a b c : SimplexCategory} (f : a ⟶ b) (g : b ⟶ c) (t : a.toTopObj) :
    toTopMap (f ≫ g) t = toTopMap g (toTopMap f t) := by
  have := toTop₀.map_comp f g
  exact congrArg (fun h => (ConcreteCategory.hom h) t) this

variable {R : Type} [CommRing R]

lemma bd_single (X : TopCat.{0}) (n : ℕ) (s : Simp X (n + 1)) (a : R) :
    bd R X n (Finsupp.single s a) =
      ∑ k : Fin (n + 2), ((-1 : R) ^ (k : ℕ)) •
        Finsupp.single ((TopCat.toSSet.obj X).map (δ k).op s) a := by
  simp only [bd, chainsFunctor, Functor.comp_obj, AlgebraicTopology.alternatingFaceMapComplex_obj_d,
    AlgebraicTopology.AlternatingFaceMapComplex.objD, ModuleCat.hom_sum,
    SimplicialObject.δ,
    SimplicialObject.whiskering_obj_obj_map, ModuleCat.free]
  erw [LinearMap.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  change ((-1 : ℤ) ^ (k : ℕ) • Finsupp.lmapDomain R R ((TopCat.toSSet.obj X).map (δ k).op))
    (Finsupp.single s a) = _
  rw [LinearMap.smul_apply, Finsupp.lmapDomain_apply,
    Finsupp.mapDomain_single, ← Int.cast_smul_eq_zsmul R, Int.cast_pow, Int.cast_neg, Int.cast_one]


/-! ### Finite sum bookkeeping -/
lemma sum_split_four {M : Type} [AddCommMonoid M] {n : ℕ} (i : Fin (n + 2)) (f : Fin (n + 3) → M) :
    ∑ k, f k = f i.castSucc + f i.succ + ∑ k, (if k.val < i.val then f k else 0) +
      ∑ k, (if i.val + 1 < k.val then f k else 0) := by
  have h : ∀ k : Fin (n + 3), f k = (if k = i.castSucc then f k else 0) +
      (if k = i.succ then f k else 0) + (if k.val < i.val then f k else 0) +
      (if i.val + 1 < k.val then f k else 0) := by
    intro k
    have e1 : k = i.castSucc ↔ k.val = i.val := by simp [Fin.ext_iff]
    have e2 : k = i.succ ↔ k.val = i.val + 1 := by simp [Fin.ext_iff]
    by_cases h1 : k.val = i.val
    · rw [if_pos (e1.2 h1), if_neg (fun h => by have := e2.1 h; omega), if_neg (by omega),
        if_neg (by omega)]; simp
    · by_cases h2 : k.val = i.val + 1
      · rw [if_neg (fun h => h1 (e1.1 h)), if_pos (e2.2 h2), if_neg (by omega), if_neg (by omega)]
        simp
      · rw [if_neg (fun h => h1 (e1.1 h)), if_neg (fun h => h2 (e2.1 h))]
        by_cases h3 : k.val < i.val
        · rw [if_pos h3, if_neg (by omega)]; simp
        · rw [if_neg h3, if_pos (by omega)]; simp
  conv_lhs => rw [Finset.sum_congr rfl (fun k _ => h k)]
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_add_distrib,
    Finset.sum_ite_eq', Finset.sum_ite_eq']
  simp

lemma sum_low_reindex {M : Type} [AddCommMonoid M] {n : ℕ} (g : Fin (n + 2) → Fin (n + 3) → M) :
    ∑ i, ∑ k, (if k.val < i.val then g i k else 0) =
      ∑ i : Fin (n + 1), ∑ k : Fin (n + 2), (if k.val ≤ i.val then g i.succ k.castSucc else 0) := by
  rw [Fin.sum_univ_succ]
  simp only [Fin.val_zero, Nat.not_lt_zero, if_false, Finset.sum_const_zero, zero_add]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Fin.sum_univ_castSucc]
  have hl : ¬ (Fin.last (n + 2)).val < i.succ.val := by simp
  rw [if_neg hl, add_zero]
  refine Finset.sum_congr rfl fun k _ => ?_
  simp only [Fin.coe_castSucc, Fin.val_succ, Nat.lt_succ_iff]

lemma sum_high_reindex {M : Type} [AddCommMonoid M] {n : ℕ} (g : Fin (n + 2) → Fin (n + 3) → M) :
    ∑ i, ∑ k, (if i.val + 1 < k.val then g i k else 0) =
      ∑ i : Fin (n + 1), ∑ k : Fin (n + 2), (if i.val < k.val then g i.castSucc k.succ else 0) := by
  rw [Fin.sum_univ_castSucc]
  have hl : ∀ k : Fin (n + 3), ¬ (Fin.last (n + 1)).val + 1 < k.val := by
    intro k; simp; omega
  simp only [hl, if_false, Finset.sum_const_zero, add_zero]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Fin.sum_univ_succ]
  simp only [Fin.val_zero, Nat.not_lt_zero, if_false, zero_add, Fin.coe_castSucc, Fin.val_succ,
    Nat.add_lt_add_iff_right]

lemma sum_telescope {M : Type} [AddCommGroup M] (n : ℕ) (h : ℕ → M) :
    ∑ i : Fin (n + 2), (h i.val - h (i.val + 1)) = h 0 - h (n + 2) := by
  rw [Fin.sum_univ_eq_sum_range (fun i => h i - h (i + 1)), Finset.sum_range_sub']


lemma δ_castSucc_comp_σ_succ {n : ℕ} (i : Fin (n + 1)) (k : Fin (n + 2)) (h : k.val ≤ i.val) :
    δ k.castSucc ≫ σ i.succ = σ i ≫ δ k :=
  hom_ext_val fun j => by
    simp only [val_comp, val_δ, val_σ, Fin.coe_castSucc, Fin.val_succ]
    split_ifs <;> omega

lemma δ_succ_comp_σ_castSucc {n : ℕ} (i : Fin (n + 1)) (k : Fin (n + 2)) (h : i.val < k.val) :
    δ k.succ ≫ σ i.castSucc = σ i ≫ δ k :=
  hom_ext_val fun j => by
    simp only [val_comp, val_δ, val_σ, Fin.coe_castSucc, Fin.val_succ]
    split_ifs <;> omega

lemma neg_one_pow_mul_self (R : Type) [CommRing R] (i : ℕ) : (-1 : R) ^ i * (-1 : R) ^ i = 1 := by
  rw [← mul_pow]; simp

/-! ### Prisms of a homotopy -/

section Prism
variable {X Y : TopCat.{0}} (H : C(X × ⦋1⦌.toTopObj, Y))

/-- The simplex `t ↦ H (σ (a t), b t)` of `Y`, for `a : ⦋m⦌ → ⦋n⦌` and `b : ⦋m⦌ → ⦋1⦌`. -/
def Q {n m : ℕ} (s : SS X ⦋n⦌) (a : ⦋m⦌ ⟶ ⦋n⦌) (b : ⦋m⦌ ⟶ ⦋1⦌) : SS Y ⦋m⦌ :=
  toMap.symm (H.comp (((toMap s).comp ⟨toTopMap a, continuous_toTopMap a⟩).prodMk
    ⟨toTopMap b, continuous_toTopMap b⟩))

lemma toMap_Q {n m : ℕ} (s : SS X ⦋n⦌) (a : ⦋m⦌ ⟶ ⦋n⦌) (b : ⦋m⦌ ⟶ ⦋1⦌) (t : ⦋m⦌.toTopObj) :
    toMap (Q H s a b) t = H (toMap s (toTopMap a t), toTopMap b t) := by
  simp [Q]

lemma map_Q {n m l : ℕ} (s : SS X ⦋n⦌) (a : ⦋m⦌ ⟶ ⦋n⦌) (b : ⦋m⦌ ⟶ ⦋1⦌) (θ : ⦋l⦌ ⟶ ⦋m⦌) :
    (TopCat.toSSet.obj Y).map θ.op (Q H s a b) = Q H s (θ ≫ a) (θ ≫ b) := by
  apply toMap.injective
  ext t
  change toMap (Q H s a b) (toTopMap θ t) = toMap (Q H s (θ ≫ a) (θ ≫ b)) t
  rw [toMap_Q, toMap_Q, toTopMap_comp, toTopMap_comp]

lemma Q_map {n m l : ℕ} (s : SS X ⦋n⦌) (θ : ⦋l⦌ ⟶ ⦋n⦌) (a : ⦋m⦌ ⟶ ⦋l⦌) (b : ⦋m⦌ ⟶ ⦋1⦌) :
    Q H ((TopCat.toSSet.obj X).map θ.op s) a b = Q H s (a ≫ θ) b := by
  apply toMap.injective
  ext t
  rw [toMap_Q, toMap_Q, toTopMap_comp]
  rfl

/-- The end of the homotopy at the vertex `e` of `⦋1⦌`. -/
def endMap (e : Fin 2) : X ⟶ Y :=
  TopCat.ofHom (H.comp ((ContinuousMap.id X).prodMk
    (ContinuousMap.const X (toTopMap (⦋0⦌.const ⦋1⦌ e) default))))

lemma Q_const {n : ℕ} (s : SS X ⦋n⦌) (e : Fin 2) :
    Q H s (𝟙 _) (⦋n⦌.const ⦋0⦌ 0 ≫ ⦋0⦌.const ⦋1⦌ e) = (TopCat.toSSet.map (endMap H e)).app _ s := by
  apply toMap.injective
  ext t
  rw [toMap_Q, toTopMap_comp]
  have h1 : toTopMap (𝟙 ⦋n⦌) t = t := by
    have := toTop₀.map_id ⦋n⦌
    exact congrArg (fun h => (ConcreteCategory.hom h) t) this
  have h2 : toTopMap (⦋n⦌.const ⦋0⦌ 0) t = default := Subsingleton.elim _ _
  rw [h1, h2]
  rfl

lemma thr_zero (m : ℕ) : thr m 0 = ⦋m⦌.const ⦋0⦌ 0 ≫ ⦋0⦌.const ⦋1⦌ 1 :=
  hom_ext_val fun j => by simp; rfl

lemma thr_top (m : ℕ) : thr m (m + 1) = ⦋m⦌.const ⦋0⦌ 0 ≫ ⦋0⦌.const ⦋1⦌ 0 :=
  hom_ext_val fun j => by
    rw [val_thr, if_pos j.isLt]; rfl

variable (R) in
/-- The prism of a singular `n`-simplex `s` under the homotopy `H`: the alternating sum of the
`n + 1` simplices `t ↦ H (s (σ_i t), τ_i t)` that triangulate `Δⁿ × Δ¹`. -/
def prismSimplex {n : ℕ} (s : SS X ⦋n⦌) : Chain R Y (n + 1) :=
  ∑ i : Fin (n + 1), ((-1 : R) ^ (i : ℕ)) • Finsupp.single (Q H s (σ i) (thr (n + 1) (i + 1))) 1

variable (R) in
/-- The prism operator `C_n(X) → C_{n+1}(Y)` of the homotopy `H`. -/
def prism (n : ℕ) : Chain R X n →ₗ[R] Chain R Y (n + 1) :=
  Finsupp.linearCombination R (prismSimplex R H)

lemma prism_single {n : ℕ} (s : SS X ⦋n⦌) (a : R) :
    prism R H n (Finsupp.single s a) = a • prismSimplex R H s := by
  simp [prism]

/-- **The prism identity** in degree `n + 1`: `∂ P s + P ∂ s = g s − f s`, where `f` and `g`
are the two ends of the homotopy. -/
theorem bd_prism_add_prism_bd {n : ℕ} (s : SS X ⦋n + 1⦌) :
    bd R Y (n + 1) (prismSimplex R H s) + prism R H n (bd R X n (Finsupp.single s 1)) =
      Finsupp.single ((TopCat.toSSet.map (endMap H 1)).app _ s) 1 -
        Finsupp.single ((TopCat.toSSet.map (endMap H 0)).app _ s) 1 := by
  -- the terms of `∂ P s` and of `P ∂ s`
  set T : Fin (n + 2) → Fin (n + 3) → Chain R Y (n + 1) := fun i k =>
    ((-1 : R) ^ (i : ℕ) * (-1 : R) ^ (k : ℕ)) •
      Finsupp.single (Q H s (δ k ≫ σ i) (δ k ≫ thr (n + 2) (i + 1))) 1 with hT
  set U : Fin (n + 1) → Fin (n + 2) → Chain R Y (n + 1) := fun i k =>
    ((-1 : R) ^ (i : ℕ) * (-1 : R) ^ (k : ℕ)) •
      Finsupp.single (Q H s (σ i ≫ δ k) (thr (n + 1) (i + 1))) 1 with hU
  have h1 : bd R Y (n + 1) (prismSimplex R H s) = ∑ i, ∑ k, T i k := by
    simp only [prismSimplex, map_sum, map_smul, bd_single, map_Q, Finset.smul_sum, smul_smul, hT]
  have h2 : prism R H n (bd R X n (Finsupp.single s 1)) = ∑ i, ∑ k, U i k := by
    rw [bd_single, map_sum, Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [map_smul, prism_single, one_smul, prismSimplex, Finset.smul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [smul_smul, Q_map, hU, mul_comm]
  set h : ℕ → Chain R Y (n + 1) := fun c => Finsupp.single (Q H s (𝟙 _) (thr (n + 1) c)) 1 with hh
  have hdiag : ∀ i : Fin (n + 2), T i i.castSucc + T i i.succ = h i.val - h (i.val + 1) := by
    intro i
    have e1 : δ i.castSucc ≫ σ i = 𝟙 _ := δ_comp_σ_eq_id i _ (Or.inl (by simp))
    have e2 : δ i.succ ≫ σ i = 𝟙 _ := δ_comp_σ_eq_id i _ (Or.inr (by simp))
    simp only [hT, hh, e1, e2, δ_comp_thr, Fin.coe_castSucc, Fin.val_succ, lt_add_iff_pos_right,
      Nat.lt_irrefl, if_true, if_false, Nat.add_sub_cancel, zero_lt_one,
      neg_one_pow_mul_self, one_smul, pow_succ, mul_neg, mul_one, neg_smul]
    abel
  have hlow : ∀ (i : Fin (n + 1)) (k : Fin (n + 2)),
      (if k.val ≤ i.val then T i.succ k.castSucc else 0) = -(if k.val ≤ i.val then U i k else 0) := by
    intro i k
    split_ifs with hk
    · simp only [hT, hU, δ_castSucc_comp_σ_succ i k hk, δ_comp_thr, Fin.coe_castSucc,
        Fin.val_succ]
      rw [if_pos (by omega), show i.val + 1 + 1 - 1 = i.val + 1 by omega, pow_succ]
      simp only [mul_neg, mul_one, neg_mul, neg_smul]
    · simp
  have hhigh : ∀ (i : Fin (n + 1)) (k : Fin (n + 2)),
      (if i.val < k.val then T i.castSucc k.succ else 0) = -(if i.val < k.val then U i k else 0) := by
    intro i k
    split_ifs with hk
    · simp only [hT, hU, δ_succ_comp_σ_castSucc i k hk, δ_comp_thr, Fin.coe_castSucc,
        Fin.val_succ]
      rw [if_neg (by omega), pow_succ (-1 : R) k.val]
      simp only [mul_neg, mul_one, neg_smul]
    · simp
  have hUsplit : ∑ i, ∑ k, U i k = ∑ i, ∑ k, (if k.val ≤ i.val then U i k else 0) +
      ∑ i, ∑ k, (if i.val < k.val then U i k else 0) := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    by_cases hk : k.val ≤ i.val
    · rw [if_pos hk, if_neg (by omega), add_zero]
    · rw [if_neg hk, if_pos (by omega), zero_add]
  have hends : h 0 - h (n + 1 + 1) = Finsupp.single ((TopCat.toSSet.map (endMap H 1)).app _ s) 1 -
      Finsupp.single ((TopCat.toSSet.map (endMap H 0)).app _ s) 1 := by
    simp only [hh, thr_zero, thr_top, Q_const]
  rw [h1, h2, Finset.sum_congr rfl (fun i _ => sum_split_four i (T i)), Finset.sum_add_distrib,
    Finset.sum_add_distrib, Finset.sum_congr rfl (fun i _ => hdiag i),
    sum_telescope n h, sum_low_reindex T, sum_high_reindex T,
    Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun k _ => hlow i k)),
    Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun k _ => hhigh i k)), hUsplit, ← hends]
  simp only [Finset.sum_neg_distrib]
  abel

/-- **The prism identity** in degree `0`: `∂ P s = g s − f s`. -/
theorem bd_prism_zero (s : SS X ⦋0⦌) :
    bd R Y 0 (prismSimplex R H s) =
      Finsupp.single ((TopCat.toSSet.map (endMap H 1)).app _ s) 1 -
        Finsupp.single ((TopCat.toSSet.map (endMap H 0)).app _ s) 1 := by
  have e0 : δ (0 : Fin 2) ≫ σ (0 : Fin 1) = 𝟙 _ := δ_comp_σ_eq_id 0 0 (Or.inl rfl)
  have e1 : δ (1 : Fin 2) ≫ σ (0 : Fin 1) = 𝟙 _ := δ_comp_σ_eq_id 0 1 (Or.inr rfl)
  have t0 : δ (0 : Fin 2) ≫ thr 1 1 = ⦋0⦌.const ⦋0⦌ 0 ≫ ⦋0⦌.const ⦋1⦌ 1 := by
    rw [δ_comp_thr, if_pos (by decide), thr_zero]
  have t1 : δ (1 : Fin 2) ≫ thr 1 1 = ⦋0⦌.const ⦋0⦌ 0 ≫ ⦋0⦌.const ⦋1⦌ 0 := by
    rw [δ_comp_thr, if_neg (by decide), thr_top]
  have hp : prismSimplex R H s = Finsupp.single (Q H s (σ (0 : Fin 1)) (thr 1 1)) 1 := by
    simp [prismSimplex]
  rw [hp, bd_single, Fin.sum_univ_two, map_Q, map_Q, e0, e1, t0, t1, Q_const, Q_const]
  simp [sub_eq_add_neg]

/-- **The prism operator is a chain homotopy** from `f` to `g`, in degree `n + 1`. -/
theorem bd_prism_add_prism_bd_chain {n : ℕ} (c : Chain R X (n + 1)) :
    bd R Y (n + 1) (prism R H (n + 1) c) + prism R H n (bd R X n c) =
      push R (endMap H 1) (n + 1) c - push R (endMap H 0) (n + 1) c := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add c d hc hd =>
    simp only [map_add]
    rw [add_add_add_comm, hc, hd]
    abel
  | single s a =>
    have := bd_prism_add_prism_bd (R := R) H s
    have hs : Finsupp.single s a = a • Finsupp.single s (1 : R) := by simp
    rw [hs]
    simp only [map_smul, prism_single, one_smul]
    rw [← smul_add, this, push_eq, push_eq, Finsupp.mapDomain_single, Finsupp.mapDomain_single,
      smul_sub]

/-- **Homotopic maps agree on homology, degree `n + 1`.** For a cycle `z`, `g z − f z` is a
boundary. -/
theorem push_sub_push_mem_boundaries {n : ℕ} (z : Chain R X (n + 1)) (hz : bd R X n z = 0) :
    push R (endMap H 1) (n + 1) z - push R (endMap H 0) (n + 1) z ∈ boundaries R Y (n + 1) := by
  refine ⟨prism R H (n + 1) z, ?_⟩
  have := bd_prism_add_prism_bd_chain (R := R) H z
  rw [hz, map_zero, add_zero] at this
  exact this

/-- **Homotopic maps agree on homology, degree `0`.** -/
theorem push_sub_push_mem_boundaries_zero (z : Chain R X 0) :
    push R (endMap H 1) 0 z - push R (endMap H 0) 0 z ∈ boundaries R Y 0 := by
  refine ⟨prism R H 0 z, ?_⟩
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add c d hc hd =>
    simp only [map_add]
    rw [hc, hd]
    abel
  | single s a =>
    have hs : Finsupp.single s a = a • Finsupp.single s (1 : R) := by simp
    rw [hs]
    simp only [map_smul, prism_single, one_smul]
    rw [bd_prism_zero, push_eq, push_eq, Finsupp.mapDomain_single, Finsupp.mapDomain_single,
      smul_sub]

/-- The homotopy `H` made from a homotopy `F` from `f` to `g`, reparametrised by the
topological 1-simplex. -/
def ofHomotopy {f g : C(X, Y)} (F : ContinuousMap.Homotopy f g) : C(X × ⦋1⦌.toTopObj, Y) :=
  F.toContinuousMap.comp ((⟨toTopObjOneHomeo, toTopObjOneHomeo.continuous⟩ :
    C(⦋1⦌.toTopObj, unitInterval)).prodMap (ContinuousMap.id X) |>.comp
      ⟨Prod.swap, continuous_swap⟩)

lemma vertex_coord (e : Fin 2) :
    ((toTopMap (⦋0⦌.const ⦋1⦌ e) default 0 : ℝ≥0) : ℝ) = if e = 0 then 1 else 0 := by
  rw [coe_toTopMap, Finset.sum_filter]
  erw [Fin.sum_univ_one]
  change (((if e = 0 then (default : ⦋0⦌.toTopObj) default else 0 : ℝ≥0)) : ℝ) = _
  split_ifs <;> simp

lemma toTopObjOneHomeo_vertex (e : Fin 2) :
    toTopObjOneHomeo (toTopMap (⦋0⦌.const ⦋1⦌ e) default) = if e = 0 then 1 else 0 := by
  apply Subtype.ext
  show ((toTopMap (⦋0⦌.const ⦋1⦌ e) default 0 : ℝ≥0) : ℝ) = _
  rw [vertex_coord]
  split_ifs <;> rfl

lemma endMap_ofHomotopy_one {f g : C(X, Y)} (F : ContinuousMap.Homotopy f g) :
    endMap (ofHomotopy F) 1 = TopCat.ofHom f := by
  ext x
  simp [endMap, ofHomotopy, toTopObjOneHomeo_vertex]

lemma endMap_ofHomotopy_zero {f g : C(X, Y)} (F : ContinuousMap.Homotopy f g) :
    endMap (ofHomotopy F) 0 = TopCat.ofHom g := by
  ext x
  simp [endMap, ofHomotopy, toTopObjOneHomeo_vertex]

/-- **Homotopy invariance, degree `n + 1`.** Homotopic maps send a cycle to homologous
cycles. Over any commutative ring of coefficients. -/
theorem push_sub_push_mem_boundaries_of_homotopic {f g : C(X, Y)} (hfg : f.Homotopic g) {n : ℕ}
    (z : Chain R X (n + 1)) (hz : bd R X n z = 0) :
    push R (TopCat.ofHom f) (n + 1) z - push R (TopCat.ofHom g) (n + 1) z ∈
      boundaries R Y (n + 1) := by
  obtain ⟨F⟩ := hfg
  have := push_sub_push_mem_boundaries (R := R) (ofHomotopy F) z hz
  rwa [endMap_ofHomotopy_one, endMap_ofHomotopy_zero] at this

/-- **Homotopy invariance, degree `0`.** -/
theorem push_sub_push_mem_boundaries_of_homotopic_zero {f g : C(X, Y)} (hfg : f.Homotopic g)
    (z : Chain R X 0) :
    push R (TopCat.ofHom f) 0 z - push R (TopCat.ofHom g) 0 z ∈ boundaries R Y 0 := by
  obtain ⟨F⟩ := hfg
  have := push_sub_push_mem_boundaries_zero (R := R) (ofHomotopy F) z
  rwa [endMap_ofHomotopy_one, endMap_ofHomotopy_zero] at this

end Prism

end GromovNorm
