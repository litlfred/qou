import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.CliffordAlgebra.Contraction
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Projection
import Mathlib.LinearAlgebra.Dimension.Localization
import Mathlib.RingTheory.TensorProduct.IsBaseChangePi
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic

/-!
# §3 Lemma 3.6 of [fothleitner2003], corrected: the rank classification

Let `V` be a finite-dimensional vector space over a field `K` and `ξ ∈ ⋀⁴ V` nonzero. The
**rank** of `ξ` is the dimension of the span `W` of all contractions
`γ ⌋ β ⌋ α ⌋ ξ ∈ V`. This file proves:

* `carries_span` / `span_le_of_carries`: `W` is the smallest subspace `U` with `ξ ∈ ⋀⁴ U`;
* `four_le_rank`: the rank is at least `4`;
* `rank_eq_four_iff`: the rank is `4` exactly when `ξ` is decomposable;
* `rank_ne_five`, `six_le_rank_of_not_decomposable`: otherwise the rank is at least `6`.

No basis of `⋀⁴ V` is used. The working tool is the pair of operators
`Pᵢ x = bᵢ ∧ (bⁱ ⌋ x)` and `Qᵢ x = bⁱ ⌋ (bᵢ ∧ x)` for a vector `bᵢ` and a covector `bⁱ`
with `bⁱ(bᵢ) = 1`, which add up to the identity (`P_add_Q`). Every field `K` works.
-/

namespace FothLeitner2003.RankClassification

open CliffordAlgebra

section Ring

variable {K : Type*} [CommRing K] {V : Type*} [AddCommGroup V] [Module K V]

local notation "ιE" => ExteriorAlgebra.ι K
local notation "Λ" => ExteriorAlgebra K V
/-- Left contraction by a covector, `d ⌋ x`. -/
local notation:70 d " ⌋ " x => contractLeft (Q := (0 : QuadraticForm K V)) d x

/-! ### Contraction identities -/

lemma cl_ι_mul (d : Module.Dual K V) (a : V) (b : Λ) :
    (d ⌋ (ιE a * b)) = d a • b - ιE a * (d ⌋ b) :=
  contractLeft_ι_mul (Q := (0 : QuadraticForm K V)) d a b

lemma cl_ι (d : Module.Dual K V) (a : V) : (d ⌋ (ιE a : Λ)) = algebraMap K Λ (d a) :=
  contractLeft_ι (Q := (0 : QuadraticForm K V)) d a

lemma cl_one (d : Module.Dual K V) : (d ⌋ (1 : Λ)) = 0 :=
  contractLeft_one (Q := (0 : QuadraticForm K V)) d

lemma cl_comm (d d' : Module.Dual K V) (x : Λ) : (d ⌋ (d' ⌋ x)) = -(d' ⌋ (d ⌋ x)) :=
  contractLeft_comm (Q := (0 : QuadraticForm K V)) d d' x

/-- Moving the outermost of four contractions to the innermost position costs a sign. -/
lemma cl_swap4 (a b c d : Module.Dual K V) (x : Λ) :
    (d ⌋ (c ⌋ (b ⌋ (a ⌋ x)))) = -(c ⌋ (b ⌋ (a ⌋ (d ⌋ x)))) := by
  rw [cl_comm d c, cl_comm d b, cl_comm d a]
  simp only [map_neg, neg_neg]

/-- `Pᵢ + Qᵢ = 1`: for `d a = 1`, `a ∧ (d ⌋ x) + d ⌋ (a ∧ x) = x`. -/
lemma P_add_Q (d : Module.Dual K V) (a : V) (h : d a = 1) (x : Λ) :
    ιE a * (d ⌋ x) + (d ⌋ (ιE a * x)) = x := by
  rw [cl_ι_mul, h, one_smul]; abel

/-! ### Degrees -/

/-- `⋀⁰ V` is the scalars. -/
lemma exists_algebraMap_of_mem_zero {x : Λ} (hx : x ∈ ⋀[K]^0 V) : ∃ r : K, x = algebraMap K Λ r := by
  rw [← ExteriorAlgebra.ιMulti_span_fixedDegree] at hx
  have hr : Set.range (ExteriorAlgebra.ιMulti K 0 (M := V)) = {1} := by
    ext y; simp [eq_comm]
  rw [hr, Submodule.mem_span_singleton] at hx
  obtain ⟨r, rfl⟩ := hx
  exact ⟨r, (Algebra.algebraMap_eq_smul_one r).symm⟩

/-- `⋀¹ V` is `ι(V)`. -/
lemma exists_ι_of_mem_one {x : Λ} (hx : x ∈ ⋀[K]^1 V) : ∃ v : V, x = ιE v := by
  rw [← ExteriorAlgebra.ιMulti_span_fixedDegree] at hx
  refine Submodule.span_induction (p := fun x _ => ∃ v : V, x = ιE v) ?_ ?_ ?_ ?_ hx
  · rintro _ ⟨w, rfl⟩
    exact ⟨w 0, by simp [Matrix.vecTail]⟩
  · exact ⟨0, by simp⟩
  · rintro _ _ _ _ ⟨a, rfl⟩ ⟨b, rfl⟩
    exact ⟨a + b, by simp⟩
  · rintro r _ _ ⟨a, rfl⟩
    exact ⟨r • a, by simp⟩

/-- Contraction lowers the degree by one, on products. -/
lemma cl_ιMulti_mem (d : Module.Dual K V) :
    ∀ (k : ℕ) (v : Fin (k + 1) → V), (d ⌋ ExteriorAlgebra.ιMulti K (k + 1) v) ∈ ⋀[K]^k V
  | 0, v => by
    rw [ExteriorAlgebra.ιMulti_succ_apply, ExteriorAlgebra.ιMulti_zero_apply, mul_one, cl_ι]
    rw [← ExteriorAlgebra.ιMulti_span_fixedDegree]
    have : (algebraMap K Λ (d (v 0))) = d (v 0) • ExteriorAlgebra.ιMulti K 0 (M := V) ![] := by
      simp [Algebra.algebraMap_eq_smul_one]
    rw [this]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩)
  | k + 1, v => by
    rw [ExteriorAlgebra.ιMulti_succ_apply, cl_ι_mul]
    refine Submodule.sub_mem _ (Submodule.smul_mem _ _ ?_) ?_
    · exact ExteriorAlgebra.ιMulti_range K (k + 1) ⟨_, rfl⟩
    · have h := cl_ιMulti_mem d k (Matrix.vecTail v)
      have h1 : ιE (v 0) ∈ ⋀[K]^1 V := by
        have := ExteriorAlgebra.ιMulti_range K 1 (M := V) ⟨![v 0], rfl⟩
        simp only [ExteriorAlgebra.ιMulti_succ_apply, ExteriorAlgebra.ιMulti_zero_apply, mul_one,
          Matrix.cons_val_zero] at this
        exact this
      have e : ⋀[K]^(k + 1) V = ⋀[K]^1 V * ⋀[K]^k V := by
        rw [ExteriorAlgebra.exteriorPower, ExteriorAlgebra.exteriorPower,
          ExteriorAlgebra.exteriorPower, pow_one, pow_succ']
      rw [e]
      exact Submodule.mul_mem_mul h1 h

/-- Contraction lowers the degree by one. -/
lemma cl_mem {k : ℕ} (d : Module.Dual K V) {x : Λ} (hx : x ∈ ⋀[K]^(k + 1) V) :
    (d ⌋ x) ∈ ⋀[K]^k V := by
  rw [← ExteriorAlgebra.ιMulti_span_fixedDegree] at hx
  refine Submodule.span_induction (p := fun x _ => (d ⌋ x) ∈ ⋀[K]^k V) ?_ ?_ ?_ ?_ hx
  · rintro _ ⟨w, rfl⟩; exact cl_ιMulti_mem d k w
  · simp
  · intro _ _ _ _ ha hb; rw [map_add]; exact Submodule.add_mem _ ha hb
  · intro r _ _ ha; rw [map_smul]; exact Submodule.smul_mem _ _ ha

/-! ### Carriers -/

/-- The `k`-vectors carried by `U`: the span of products of `k` vectors of `U`, that is, the
image of `⋀ᵏ U` in `⋀ᵏ V`. -/
def Carried (k : ℕ) (U : Submodule K V) : Submodule K Λ :=
  Submodule.span K {x | ∃ v : Fin k → V, (∀ i, v i ∈ U) ∧ x = ExteriorAlgebra.ιMulti K k v}

lemma ιMulti_mem_carried {k : ℕ} {U : Submodule K V} (v : Fin k → V) (hv : ∀ i, v i ∈ U) :
    ExteriorAlgebra.ιMulti K k v ∈ Carried k U :=
  Submodule.subset_span ⟨v, hv, rfl⟩

lemma carried_le (k : ℕ) (U : Submodule K V) : Carried k U ≤ ⋀[K]^k V := by
  rw [Carried, Submodule.span_le]
  rintro _ ⟨v, -, rfl⟩
  exact ExteriorAlgebra.ιMulti_range K k ⟨v, rfl⟩

/-- A covector vanishing on `U` contracts every product of vectors of `U` to zero. -/
lemma cl_ιMulti_eq_zero {U : Submodule K V} {δ : Module.Dual K V}
    (hδ : δ ∈ U.dualAnnihilator) :
    ∀ (k : ℕ) (v : Fin k → V), (∀ i, v i ∈ U) → (δ ⌋ ExteriorAlgebra.ιMulti K k v) = 0
  | 0, v, _ => by rw [ExteriorAlgebra.ιMulti_zero_apply, cl_one]
  | k + 1, v, hv => by
    rw [ExteriorAlgebra.ιMulti_succ_apply, cl_ι_mul,
      cl_ιMulti_eq_zero hδ k (Matrix.vecTail v) (fun i => hv _),
      (Submodule.mem_dualAnnihilator δ).1 hδ _ (hv 0)]
    simp

/-- A covector vanishing on `U` contracts every `k`-vector carried by `U` to zero. -/
lemma cl_eq_zero_of_carried {k : ℕ} {U : Submodule K V} {δ : Module.Dual K V}
    (hδ : δ ∈ U.dualAnnihilator) {x : Λ} (hx : x ∈ Carried k U) : (δ ⌋ x) = 0 := by
  refine Submodule.span_induction (p := fun x _ => (δ ⌋ x) = 0) ?_ ?_ ?_ ?_ hx
  · rintro _ ⟨v, hv, rfl⟩; exact cl_ιMulti_eq_zero hδ k v hv
  · simp
  · intro _ _ _ _ ha hb; rw [map_add, ha, hb, add_zero]
  · intro r _ _ ha; rw [map_smul, ha, smul_zero]

/-! ### The projection operators `Qⱼ` -/

section Proj

variable {m : ℕ} (f : Fin m → Module.Dual K V) (b : Fin m → V)

/-- `Qⱼ x = bʲ ⌋ (bⱼ ∧ x)`. -/
noncomputable def Qop (j : Fin m) : Λ →ₗ[K] Λ :=
  (contractLeft (Q := (0 : QuadraticForm K V)) (f j)).comp (LinearMap.mulLeft K (ιE (b j)))

/-- The composite `Q_{j₁} ∘ ⋯ ∘ Q_{jₙ}` along a list of indices. -/
noncomputable def Qlist : List (Fin m) → Λ →ₗ[K] Λ
  | [] => LinearMap.id
  | j :: l => (Qop f b j).comp (Qlist l)

/-- The vector part that `Qlist l` leaves: `v - ∑_{j ∈ l} bʲ(v) bⱼ`. -/
def plist (l : List (Fin m)) (v : V) : V := v - (l.map fun j => f j v • b j).sum

variable {f b}
variable (hfb : ∀ i j, f i (b j) = if i = j then 1 else 0)
include hfb

lemma f_plist {j : Fin m} {l : List (Fin m)} (hj : j ∉ l) (v : V) :
    f j (plist f b l v) = f j v := by
  rw [plist, map_sub, map_list_sum, List.map_map, sub_eq_self]
  refine List.sum_eq_zero fun x hx => ?_
  obtain ⟨i, hi, rfl⟩ := List.mem_map.1 hx
  have : j ≠ i := fun h => hj (h ▸ hi)
  simp [hfb, this]

lemma Qop_one (j : Fin m) : Qop f b j 1 = 1 := by
  simp [Qop, hfb]

lemma Qop_fix (j : Fin m) {x : Λ} (hx : (f j ⌋ x) = 0) : Qop f b j x = x := by
  have h := P_add_Q (f j) (b j) (by simp [hfb]) x
  rw [hx, mul_zero, zero_add] at h
  simpa [Qop] using h

lemma Qlist_fix (l : List (Fin m)) {x : Λ} (hx : ∀ j ∈ l, (f j ⌋ x) = 0) :
    Qlist f b l x = x := by
  induction l with
  | nil => rfl
  | cons j l ih =>
    simp only [Qlist, LinearMap.comp_apply]
    rw [ih (fun i hi => hx i (List.mem_cons_of_mem _ hi)), Qop_fix hfb j (hx j List.mem_cons_self)]

lemma Qlist_one (l : List (Fin m)) : Qlist f b l 1 = 1 := by
  induction l with
  | nil => rfl
  | cons j l ih => simp only [Qlist, LinearMap.comp_apply, ih, Qop_one hfb]

/-- The key step: `Qlist l (v ∧ y) = (plist l v) ∧ Qlist l y`. -/
lemma Qlist_ι_mul (l : List (Fin m)) (hl : l.Nodup) (v : V) (y : Λ) :
    Qlist f b l (ιE v * y) = ιE (plist f b l v) * Qlist f b l y := by
  induction l with
  | nil => simp [Qlist, plist]
  | cons j l ih =>
    rw [List.nodup_cons] at hl
    simp only [Qlist, LinearMap.comp_apply, ih hl.2]
    set w := plist f b l v
    set z := Qlist f b l y
    have hw : plist f b (j :: l) v = w - f j v • b j := by
      simp only [plist, List.map_cons, List.sum_cons, w]; abel
    have hfw : f j (plist f b (j :: l) v) = 0 := by
      rw [hw, map_sub, map_smul, f_plist hfb hl.1, hfb, if_pos rfl, smul_eq_mul, mul_one, sub_self]
    have hsplit : w = plist f b (j :: l) v + f j v • b j := by rw [hw]; abel
    set w' := plist f b (j :: l) v
    have hb : ιE (b j) * (ιE w * z) = -(ιE w' * (ιE (b j) * z)) := by
      have h1 : ιE (b j) * ιE (b j) = 0 := ExteriorAlgebra.ι_sq_zero _
      have h2 : ιE (b j) * ιE w' = -(ιE w' * ιE (b j)) :=
        eq_neg_of_add_eq_zero_left (ExteriorAlgebra.ι_add_mul_swap _ _)
      rw [hsplit, map_add, map_smul, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, ← mul_assoc, h2,
        ← mul_assoc (ιE (b j)) (ιE (b j)), h1, zero_mul, smul_zero, add_zero, neg_mul, mul_assoc]
    simp only [Qop, LinearMap.comp_apply, LinearMap.mulLeft_apply]
    rw [hb, map_neg, cl_ι_mul, hfw, zero_smul, zero_sub, neg_neg]

lemma Qlist_ιMulti (l : List (Fin m)) (hl : l.Nodup) :
    ∀ (k : ℕ) (v : Fin k → V),
      Qlist f b l (ExteriorAlgebra.ιMulti K k v) = ExteriorAlgebra.ιMulti K k (plist f b l ∘ v)
  | 0, v => by simp [Qlist_one hfb]
  | k + 1, v => by
    rw [ExteriorAlgebra.ιMulti_succ_apply, Qlist_ι_mul hfb l hl, Qlist_ιMulti l hl k,
      ExteriorAlgebra.ιMulti_succ_apply]
    rfl

end Proj

/-- **Carrier criterion.** Let `U` have a complement `C` with a finite basis. If every covector
vanishing on `U` contracts the `k`-vector `x` to zero, then `x` is carried by `U`. -/
lemma carried_of_isCompl {k m : ℕ} {U C : Submodule K V} (hUC : IsCompl U C)
    (bC : Module.Basis (Fin m) K C) {x : Λ}
    (hx : x ∈ ⋀[K]^k V) (h : ∀ δ ∈ U.dualAnnihilator, (δ ⌋ x) = 0) : x ∈ Carried k U := by
  let f : Fin m → Module.Dual K V :=
    fun j => (bC.coord j).comp (C.linearProjOfIsCompl U hUC.symm)
  let b : Fin m → V := fun j => (bC j : V)
  have hfb : ∀ i j, f i (b j) = if i = j then 1 else 0 := by
    intro i j
    simp only [f, b, LinearMap.comp_apply, Submodule.linearProjOfIsCompl_apply_left,
      Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_apply]
    by_cases hij : i = j
    · subst hij; simp
    · simp [hij, Ne.symm hij]
  have hfU : ∀ j, f j ∈ U.dualAnnihilator := by
    intro j
    rw [Submodule.mem_dualAnnihilator]
    intro u hu
    simp [f, Submodule.linearProjOfIsCompl_apply_right' hUC.symm u hu]
  have hp : ∀ v : V, plist f b (List.finRange _) v ∈ U := by
    intro v
    have hsum : ((List.finRange _).map fun j => f j v • b j).sum =
        ((C.linearProjOfIsCompl U hUC.symm v : C) : V) := by
      rw [← Fin.sum_univ_def]
      have := congrArg Subtype.val (bC.sum_repr (C.linearProjOfIsCompl U hUC.symm v))
      rw [← this, Submodule.coe_sum]
      simp only [f, b, LinearMap.comp_apply, Module.Basis.coord_apply, Submodule.coe_smul]
    have hker := Submodule.linearProjOfIsCompl_ker (p := C) (q := U) hUC.symm
    rw [plist, hsum]
    have hm : v - ((C.linearProjOfIsCompl U hUC.symm v : C) : V) ∈
        LinearMap.ker (C.linearProjOfIsCompl U hUC.symm) := by
      rw [LinearMap.mem_ker, map_sub, Submodule.linearProjOfIsCompl_apply_left, sub_self]
    rwa [hker] at hm
  have hfix : x = Qlist f b (List.finRange _) x :=
    (Qlist_fix hfb _ fun j _ => h _ (hfU j)).symm
  rw [hfix]
  rw [← ExteriorAlgebra.ιMulti_span_fixedDegree] at hx
  refine Submodule.span_induction (p := fun x _ => Qlist f b (List.finRange _) x ∈ Carried k U)
    ?_ ?_ ?_ ?_ hx
  · rintro _ ⟨v, rfl⟩
    rw [Qlist_ιMulti hfb _ (List.nodup_finRange _)]
    exact ιMulti_mem_carried _ fun i => hp (v i)
  · simp
  · intro _ _ _ _ ha hb; rw [map_add]; exact Submodule.add_mem _ ha hb
  · intro r _ _ ha; rw [map_smul]; exact Submodule.smul_mem _ _ ha

/-- **Non-degeneracy.** On a finite free module over a commutative ring, a `(k+1)`-vector that
every covector contracts to zero is zero. -/
lemma eq_zero_of_cl_eq_zero [Module.Free K V] [Module.Finite K V] {k : ℕ} {x : Λ}
    (hx : x ∈ ⋀[K]^(k + 1) V) (h : ∀ δ : Module.Dual K V, (δ ⌋ x) = 0) : x = 0 := by
  cases subsingleton_or_nontrivial K
  · have := Module.subsingleton K Λ
    exact Subsingleton.elim _ _
  have hc := carried_of_isCompl (isCompl_bot_top (α := Submodule K V))
    ((Module.finBasis K V).map Submodule.topEquiv.symm) hx (fun δ _ => h δ)
  refine Submodule.span_induction (p := fun x _ => x = 0) ?_ ?_ ?_ ?_ hc
  · rintro _ ⟨v, hv, rfl⟩
    rw [ExteriorAlgebra.ιMulti_succ_apply, (Submodule.mem_bot K).1 (hv 0), map_zero, zero_mul]
  · rfl
  · rintro _ _ _ _ rfl rfl; simp
  · rintro r _ _ rfl; simp

/-! ### Products of vectors of a small subspace -/

lemma ι_mul_carried {k : ℕ} {U : Submodule K V} {w : V} (hw : w ∈ U) {x : Λ}
    (hx : x ∈ Carried k U) : ιE w * x ∈ Carried (k + 1) U := by
  refine Submodule.span_induction (p := fun x _ => ιE w * x ∈ Carried (k + 1) U) ?_ ?_ ?_ ?_ hx
  · rintro _ ⟨v, hv, rfl⟩
    have : ιE w * ExteriorAlgebra.ιMulti K k v = ExteriorAlgebra.ιMulti K (k + 1) (Fin.cons w v) := by
      rw [ExteriorAlgebra.ιMulti_succ_apply]; rfl
    rw [this]
    exact ιMulti_mem_carried _ fun i => Fin.cases hw hv i
  · simp
  · intro _ _ _ _ ha hb; rw [mul_add]; exact Submodule.add_mem _ ha hb
  · intro r _ _ ha; rw [mul_smul_comm]; exact Submodule.smul_mem _ _ ha

/-- Contraction by any covector keeps a carrier. -/
lemma cl_carried {U : Submodule K V} (δ : Module.Dual K V) :
    ∀ {k : ℕ} {x : Λ}, x ∈ Carried (k + 1) U → (δ ⌋ x) ∈ Carried k U := by
  have key : ∀ (k : ℕ) (v : Fin (k + 1) → V), (∀ i, v i ∈ U) →
      (δ ⌋ ExteriorAlgebra.ιMulti K (k + 1) v) ∈ Carried k U := by
    intro k
    induction k with
    | zero =>
      intro v _
      rw [ExteriorAlgebra.ιMulti_succ_apply, ExteriorAlgebra.ιMulti_zero_apply, mul_one, cl_ι,
        Algebra.algebraMap_eq_smul_one, ← ExteriorAlgebra.ιMulti_zero_apply (R := K) (M := V) ![]]
      exact Submodule.smul_mem _ _ (ιMulti_mem_carried _ fun i => i.elim0)
    | succ k ih =>
      intro v hv
      rw [ExteriorAlgebra.ιMulti_succ_apply, cl_ι_mul]
      exact Submodule.sub_mem _ (Submodule.smul_mem _ _ (ιMulti_mem_carried _ fun i => hv _))
        (ι_mul_carried (hv 0) (ih _ fun i => hv _))
  intro k x hx
  refine Submodule.span_induction (p := fun x _ => (δ ⌋ x) ∈ Carried k U) ?_ ?_ ?_ ?_ hx
  · rintro _ ⟨v, hv, rfl⟩; exact key k v hv
  · simp
  · intro _ _ _ _ ha hb; rw [map_add]; exact Submodule.add_mem _ ha hb
  · intro r _ _ ha; rw [map_smul]; exact Submodule.smul_mem _ _ ha

/-- A `1`-vector carried by `U` is a vector of `U`. -/
lemma ιInv_mem_of_carried {U : Submodule K V} {x : Λ} (hx : x ∈ Carried 1 U) :
    ExteriorAlgebra.ιInv x ∈ U := by
  refine Submodule.span_induction (p := fun x _ => ExteriorAlgebra.ιInv x ∈ U) ?_ ?_ ?_ ?_ hx
  · rintro _ ⟨v, hv, rfl⟩
    rw [ExteriorAlgebra.ιMulti_succ_apply, ExteriorAlgebra.ιMulti_zero_apply, mul_one,
      ExteriorAlgebra.ι_leftInverse]
    exact hv 0
  · simp
  · intro _ _ _ _ ha hb; rw [map_add]; exact Submodule.add_mem _ ha hb
  · intro r _ _ ha; rw [map_smul]; exact Submodule.smul_mem _ _ ha

/-- In a submodule `U` with a basis `e` of `n` elements, every product of `n` vectors of `U` is
a multiple of `e₁ ∧ ⋯ ∧ eₙ`. -/
lemma ιMulti_eq_det_smul {n : ℕ} {U : Submodule K V} (e : Module.Basis (Fin n) K U)
    (v : Fin n → U) :
    ExteriorAlgebra.ιMulti K n (fun i => (v i : V)) =
      e.det v • ExteriorAlgebra.ιMulti K n (fun i => (e i : V)) := by
  let g : U [⋀^Fin n]→ₗ[K] Λ := (ExteriorAlgebra.ιMulti K n).compLinearMap U.subtype
  have hg : g = e.det.smulRight (g e) := by
    refine e.ext_alternating fun σ hσ => ?_
    have hbij : Function.Bijective σ := Finite.injective_iff_bijective.1 hσ
    let τ : Equiv.Perm (Fin n) := Equiv.ofBijective σ hbij
    have hτ : (fun i => e (σ i)) = e ∘ τ := rfl
    rw [hτ, AlternatingMap.smulRight_apply, AlternatingMap.map_perm, AlternatingMap.map_perm,
      e.det_self, Units.smul_def, Units.smul_def, smul_one_smul]
  have := congrArg (fun F : U [⋀^Fin n]→ₗ[K] Λ => F v) hg
  simpa [g] using this

lemma carried_le_span {n : ℕ} {U : Submodule K V}
    (e : Module.Basis (Fin n) K U) :
    Carried n U ≤ K ∙ ExteriorAlgebra.ιMulti K n (fun i => (e i : V)) := by
  rw [Carried, Submodule.span_le]
  rintro _ ⟨v, hv, rfl⟩
  have := ιMulti_eq_det_smul e (fun i => ⟨v i, hv i⟩)
  simp only at this
  rw [SetLike.mem_coe, this]
  exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)

/-! ### The rank -/

/-- The contraction `γ ⌋ β ⌋ α ⌋ ξ`, read as a vector. -/
def contrVec (ξ : Λ) (α β γ : Module.Dual K V) : V :=
  ExteriorAlgebra.ιInv (γ ⌋ (β ⌋ (α ⌋ ξ)))

/-- `W(ξ)`, the image of contraction `⋀³ V* → V` (it is spanned by the contractions by
decomposable `α ∧ β ∧ γ`). -/
def contrSpan (ξ : Λ) : Submodule K V :=
  Submodule.span K (Set.range fun t : Module.Dual K V × Module.Dual K V × Module.Dual K V =>
    contrVec ξ t.1 t.2.1 t.2.2)

/-- The **rank** of `ξ`: `dim W(ξ)`. -/
noncomputable def rank (ξ : Λ) : ℕ := Module.finrank K (contrSpan ξ)

/-- `ξ` is decomposable: `ξ = v₁ ∧ v₂ ∧ v₃ ∧ v₄`. -/
def IsDecomposable (ξ : Λ) : Prop := ∃ v : Fin 4 → V, ξ = ExteriorAlgebra.ιMulti K 4 v

variable {ξ : ExteriorAlgebra K V}

lemma ι_contrVec (hξ : ξ ∈ ⋀[K]^4 V) (α β γ : Module.Dual K V) :
    ιE (contrVec ξ α β γ) = (γ ⌋ (β ⌋ (α ⌋ ξ))) := by
  obtain ⟨v, hv⟩ := exists_ι_of_mem_one (cl_mem γ (cl_mem β (cl_mem α hξ)))
  rw [contrVec, hv, ExteriorAlgebra.ι_leftInverse]

lemma algebraMap_dual_contrVec (hξ : ξ ∈ ⋀[K]^4 V) (α β γ δ : Module.Dual K V) :
    algebraMap K Λ (δ (contrVec ξ α β γ)) = (δ ⌋ (γ ⌋ (β ⌋ (α ⌋ ξ)))) := by
  rw [← cl_ι, ι_contrVec hξ]

lemma cl_eq_zero_of_contrVec_mem [Module.Free K V] [Module.Finite K V] (hξ : ξ ∈ ⋀[K]^4 V)
    (U : Submodule K V) (h : ∀ α β γ, contrVec ξ α β γ ∈ U) {δ : Module.Dual K V}
    (hδ : δ ∈ U.dualAnnihilator) : (δ ⌋ ξ) = 0 := by
  have h3 : ∀ α β γ : Module.Dual K V, (γ ⌋ (β ⌋ (α ⌋ (δ ⌋ ξ)))) = 0 := by
    intro α β γ
    have := algebraMap_dual_contrVec hξ α β γ δ
    rw [(Submodule.mem_dualAnnihilator δ).1 hδ _ (h α β γ), map_zero, cl_swap4] at this
    exact neg_eq_zero.1 this.symm
  have hη : (δ ⌋ ξ) ∈ ⋀[K]^3 V := cl_mem δ hξ
  have h2 : ∀ α β : Module.Dual K V, (β ⌋ (α ⌋ (δ ⌋ ξ))) = 0 := fun α β =>
    eq_zero_of_cl_eq_zero (k := 0) (cl_mem β (cl_mem α hη)) (fun γ => h3 α β γ)
  have h1 : ∀ α : Module.Dual K V, (α ⌋ (δ ⌋ ξ)) = 0 := fun α =>
    eq_zero_of_cl_eq_zero (k := 1) (cl_mem α hη) (fun β => h2 α β)
  exact eq_zero_of_cl_eq_zero (k := 2) hη h1

/-- **`W(ξ)` lies in every carrier**: if `ξ ∈ ⋀⁴ U` then `W(ξ) ⊆ U`, for every submodule `U` of
every module over a commutative ring. -/
theorem contrSpan_le_of_carried {U : Submodule K V} (hU : ξ ∈ Carried 4 U) : contrSpan ξ ≤ U :=
  Submodule.span_le.2 (by
    rintro _ ⟨⟨α, β, γ⟩, rfl⟩
    exact ιInv_mem_of_carried (cl_carried γ (cl_carried β (cl_carried α hU))))

/-- The zero 4-vector has rank 0. -/
theorem rank_zero [Nontrivial K] : rank (0 : ExteriorAlgebra K V) = 0 := by
  have : contrSpan (0 : ExteriorAlgebra K V) = ⊥ := by
    rw [contrSpan, Submodule.span_eq_bot]
    rintro _ ⟨t, rfl⟩
    simp [contrVec]
  rw [rank, this, finrank_bot]

end Ring

/-! ### Over a field

The case of a field, to which the case of a domain is reduced below. -/

namespace OverField
variable {K : Type*} [Field K] {V : Type*} [AddCommGroup V] [Module K V] {ξ : ExteriorAlgebra K V}

local notation "ιE" => ExteriorAlgebra.ι K
local notation "Λ" => ExteriorAlgebra K V
local notation:70 d " ⌋ " x => contractLeft (Q := (0 : QuadraticForm K V)) d x

lemma carried_of_cl_eq_zero [FiniteDimensional K V] {k : ℕ} (U : Submodule K V) {x : Λ}
    (hx : x ∈ ⋀[K]^k V) (h : ∀ δ ∈ U.dualAnnihilator, (δ ⌋ x) = 0) : x ∈ Carried k U := by
  obtain ⟨C, hUC⟩ := Submodule.exists_isCompl U
  exact carried_of_isCompl hUC (Module.finBasis K C) hx h

/-- A `k`-vector carried by a subspace of dimension less than `k` is zero. -/
lemma eq_zero_of_carried [FiniteDimensional K V] {k : ℕ} {U : Submodule K V}
    (hU : Module.finrank K U < k) {x : Λ} (hx : x ∈ Carried k U) : x = 0 := by
  refine Submodule.span_induction (p := fun x _ => x = 0) ?_ ?_ ?_ ?_ hx
  · rintro _ ⟨v, hv, rfl⟩
    refine AlternatingMap.map_linearDependent _ v fun hli => ?_
    have h1 := finrank_span_eq_card hli
    have h2 : Submodule.span K (Set.range v) ≤ U := Submodule.span_le.2 (by
      rintro _ ⟨i, rfl⟩; exact hv i)
    have h3 := Submodule.finrank_mono h2
    simp only [Fintype.card_fin] at h1
    omega
  · rfl
  · rintro _ _ _ _ rfl rfl; simp
  · rintro r _ _ rfl; simp

/-- **`W(ξ)` carries `ξ`**: `ξ ∈ ⋀⁴ W(ξ)`. -/
theorem carried_contrSpan [FiniteDimensional K V] (hξ : ξ ∈ ⋀[K]^4 V) :
    ξ ∈ Carried 4 (contrSpan ξ) :=
  carried_of_cl_eq_zero _ hξ fun _ hδ => cl_eq_zero_of_contrVec_mem hξ _
    (fun α β γ => Submodule.subset_span (Set.mem_range_self (α, β, γ))) hδ

/-- **Rank at least 4.** -/
theorem four_le_rank [FiniteDimensional K V] (hξ : ξ ∈ ⋀[K]^4 V) (h0 : ξ ≠ 0) : 4 ≤ rank ξ := by
  by_contra h
  exact h0 (eq_zero_of_carried (by unfold rank at h; omega) (carried_contrSpan hξ))

/-- A decomposable 4-vector has rank at most 4. -/
theorem rank_le_four_of_isDecomposable [FiniteDimensional K V] (hξ : ξ ∈ ⋀[K]^4 V)
    (h : IsDecomposable ξ) : rank ξ ≤ 4 := by
  obtain ⟨v, rfl⟩ := h
  have hle := contrSpan_le_of_carried
    (ιMulti_mem_carried (U := Submodule.span K (Set.range v)) v
      fun i => Submodule.subset_span ⟨i, rfl⟩)
  have := (Submodule.finrank_mono hle).trans (finrank_range_le_card (R := K) v)
  simpa [rank] using this

/-- **Rank 4 means decomposable.** -/
theorem isDecomposable_of_rank_eq_four [FiniteDimensional K V] (hξ : ξ ∈ ⋀[K]^4 V)
    (h4 : rank ξ = 4) : IsDecomposable ξ := by
  let e := Module.finBasisOfFinrankEq K (contrSpan ξ) h4
  obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.1 (carried_le_span e (carried_contrSpan hξ))
  refine ⟨Function.update (fun i => (e i : V)) 0 (c • (e 0 : V)), ?_⟩
  rw [AlternatingMap.map_update_smul, Function.update_eq_self, hc]

/-! ### Rank 5 does not occur -/

lemma eq_ι_mul_cl {d : Module.Dual K V} {a : V} (hd : d a = 1) {x : ExteriorAlgebra K V}
    (hx : ιE a * x = 0) : x = ιE a * (d ⌋ x) := by
  have h := P_add_Q d a hd x
  rw [hx, map_zero, add_zero] at h
  exact h.symm

lemma ι_mul_cl_eq_zero {d : Module.Dual K V} {a : V} (hd : d a = 0) {x : ExteriorAlgebra K V}
    (hx : ιE a * x = 0) : ιE a * (d ⌋ x) = 0 := by
  have h := cl_ι_mul d a x
  rw [hx, map_zero, hd, zero_smul, zero_sub] at h
  exact neg_eq_zero.1 h.symm

/-- Independent vectors have dual covectors. -/
lemma exists_dual {n : ℕ} {u : Fin n → V} (hu : LinearIndependent K u) :
    ∃ f : Fin n → Module.Dual K V, ∀ i j, f i (u j) = if i = j then 1 else 0 := by
  let B := Module.Basis.span hu
  choose g hg using fun i => LinearMap.exists_extend (B.coord i)
  refine ⟨g, fun i j => ?_⟩
  have h := LinearMap.congr_fun (hg i) (B j)
  rw [LinearMap.comp_apply, Submodule.subtype_apply, Module.Basis.span_apply,
    Module.Basis.coord_apply, Module.Basis.repr_self, Finsupp.single_apply] at h
  rw [h]
  by_cases hij : i = j
  · subst hij; simp
  · simp [hij, Ne.symm hij]

/-- **Four independent annihilating vectors make `ξ` decomposable.** If `uᵢ ∧ ξ = 0` for four
independent vectors `uᵢ`, then `ξ` is a multiple of `u₁ ∧ u₂ ∧ u₃ ∧ u₄`. -/
theorem isDecomposable_of_ι_mul_eq_zero (hξ : ξ ∈ ⋀[K]^4 V) (u : Fin 4 → V)
    (f : Fin 4 → Module.Dual K V) (hfu : ∀ i j, f i (u j) = if i = j then 1 else 0)
    (h : ∀ i, ιE (u i) * ξ = 0) : IsDecomposable ξ := by
  have o : ∀ i, f i (u i) = 1 := fun i => by simp [hfu]
  have z : ∀ i j, i ≠ j → f i (u j) = 0 := fun i j hij => by simp [hfu, hij]
  have e0 := eq_ι_mul_cl (o 0) (h 0)
  have k1 := ι_mul_cl_eq_zero (z 0 1 (by decide)) (h 1)
  have e1 := eq_ι_mul_cl (o 1) k1
  have k2 := ι_mul_cl_eq_zero (z 1 2 (by decide)) (ι_mul_cl_eq_zero (z 0 2 (by decide)) (h 2))
  have e2 := eq_ι_mul_cl (o 2) k2
  have k3 := ι_mul_cl_eq_zero (z 2 3 (by decide)) (ι_mul_cl_eq_zero (z 1 3 (by decide))
    (ι_mul_cl_eq_zero (z 0 3 (by decide)) (h 3)))
  have e3 := eq_ι_mul_cl (o 3) k3
  obtain ⟨c, hc⟩ := exists_algebraMap_of_mem_zero
    (cl_mem (f 3) (cl_mem (f 2) (cl_mem (f 1) (cl_mem (f 0) hξ))))
  have hξ' : ξ = c • (ιE (u 0) * (ιE (u 1) * (ιE (u 2) * ιE (u 3)))) := by
    calc ξ = ιE (u 0) * (f 0 ⌋ ξ) := e0
      _ = ιE (u 0) * (ιE (u 1) * (f 1 ⌋ (f 0 ⌋ ξ))) := by rw [← e1]
      _ = ιE (u 0) * (ιE (u 1) * (ιE (u 2) * (f 2 ⌋ (f 1 ⌋ (f 0 ⌋ ξ))))) := by rw [← e2]
      _ = ιE (u 0) * (ιE (u 1) * (ιE (u 2) * (ιE (u 3) *
            (f 3 ⌋ (f 2 ⌋ (f 1 ⌋ (f 0 ⌋ ξ))))))) := by rw [← e3]
      _ = c • (ιE (u 0) * (ιE (u 1) * (ιE (u 2) * ιE (u 3)))) := by
        rw [hc, Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one, mul_smul_comm,
          mul_smul_comm, mul_smul_comm]
  have hm : ExteriorAlgebra.ιMulti K 4 u = ιE (u 0) * (ιE (u 1) * (ιE (u 2) * ιE (u 3))) := by
    simp [ExteriorAlgebra.ιMulti_succ_apply, Matrix.vecTail]
  refine ⟨Function.update u 0 (c • u 0), ?_⟩
  rw [AlternatingMap.map_update_smul, Function.update_eq_self, hm, hξ']

/-- **Rank 5 does not occur.** -/
theorem rank_ne_five [FiniteDimensional K V] (hξ : ξ ∈ ⋀[K]^4 V) : rank ξ ≠ 5 := by
  intro h5
  let W := contrSpan ξ
  let e := Module.finBasisOfFinrankEq K W h5
  let φ : W →ₗ[K] ExteriorAlgebra K V :=
    (LinearMap.mulRight K ξ).comp ((ExteriorAlgebra.ι K).comp W.subtype)
  have hφ : LinearMap.range φ ≤ K ∙ ExteriorAlgebra.ιMulti K 5 (fun i => (e i : V)) := by
    rintro _ ⟨w, rfl⟩
    exact carried_le_span e (ι_mul_carried w.2 (carried_contrSpan hξ))
  have hr : Module.finrank K (LinearMap.range φ) ≤ 1 := by
    refine (Submodule.finrank_mono hφ).trans ?_
    have := finrank_span_le_card (R := K) ({ExteriorAlgebra.ιMulti K 5 (fun i => (e i : V))} :
      Set (ExteriorAlgebra K V))
    simpa using this
  have hk : 4 ≤ Module.finrank K (LinearMap.ker φ) := by
    have := LinearMap.finrank_range_add_finrank_ker φ
    have h5' : Module.finrank K W = 5 := h5
    omega
  let fb := Module.finBasis K (LinearMap.ker φ)
  let u : Fin 4 → V := fun i => ((fb (Fin.castLE hk i) : W) : V)
  have hu : LinearIndependent K u := by
    have h1 := fb.linearIndependent.comp _ (Fin.castLE_injective hk)
    have h2 := h1.map' (LinearMap.ker φ).subtype (Submodule.ker_subtype _)
    exact h2.map' W.subtype (Submodule.ker_subtype _)
  obtain ⟨f, hfu⟩ := exists_dual hu
  have hann : ∀ i, ιE (u i) * ξ = 0 := fun i => (fb (Fin.castLE hk i)).2
  have := rank_le_four_of_isDecomposable hξ (isDecomposable_of_ι_mul_eq_zero hξ u f hfu hann)
  omega

/-- **Rank 4 exactly when decomposable.** -/
theorem rank_eq_four_iff [FiniteDimensional K V] (hξ : ξ ∈ ⋀[K]^4 V) (h0 : ξ ≠ 0) :
    rank ξ = 4 ↔ IsDecomposable ξ :=
  ⟨isDecomposable_of_rank_eq_four hξ, fun h =>
    le_antisymm (rank_le_four_of_isDecomposable hξ h) (four_le_rank hξ h0)⟩

end OverField

end FothLeitner2003.RankClassification
