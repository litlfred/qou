import Mathlib.LinearAlgebra.ExteriorAlgebra.OfAlternating
import MathlibExt.RationalKGroup

/-!
# Alternating chains

Let `V` be a set. The alternating chains on `V` are the elements of the exterior algebra of the free
module on `V`. The chain of `n` points `x_0, …, x_{n-1}` is their product `wedge x`. The boundary map is the
antiderivation that takes each point to `1`.

* `AlternatingChains.bd`: the boundary map, with `bd (v * z) = z - v * bd z` for a point `v`.
* `AlternatingChains.unwedge`: a map to chains on ordered lists. It takes `wedge x` to the alternating sum
  over the orderings of `x`, so that `wedge ∘ unwedge = n!`.
-/

open ExteriorAlgebra Finsupp

namespace AlternatingChains

variable (k : Type*) [CommRing k] {V W : Type*}

noncomputable section

variable (V) in
/-- Alternating chains on `V`. -/
abbrev Chains : Type _ := ExteriorAlgebra k (V →₀ k)

/-- A point as a chain. -/
def pt (v : V) : Chains k V := ι k (single v 1)

/-- The chain of `n` points. -/
def wedge {n : ℕ} (x : Fin n → V) : Chains k V := ιMulti k n fun i => single (x i) 1

theorem wedge_zero (x : Fin 0 → V) : wedge k x = 1 := ιMulti_zero_apply _

theorem wedge_cons {n : ℕ} (v : V) (x : Fin n → V) :
    wedge k (Fin.cons v x : Fin (n + 1) → V) = pt k v * wedge k x := by
  rw [wedge, ιMulti_succ_apply]
  rfl

theorem wedge_perm {n : ℕ} (x : Fin n → V) (σ : Equiv.Perm (Fin n)) :
    wedge k (x ∘ σ) = Equiv.Perm.sign σ • wedge k x :=
  (ιMulti k n).map_perm (fun i => single (x i) (1 : k)) σ

section Boundary

/-- The sum of the coefficients. -/
def aug : (V →₀ k) →ₗ[k] k := linearCombination k fun _ => 1

/-- The recursion for the boundary map. -/
def bdAux : (V →₀ k) →ₗ[k] Chains k V × Chains k V →ₗ[k] Chains k V :=
  (LinearMap.toSpanSingleton k _ (LinearMap.fst k (Chains k V) (Chains k V))).comp (aug k) -
    ((LinearMap.mul k (Chains k V)).compl₂ (LinearMap.snd k (Chains k V) (Chains k V))).comp (ι k)

theorem bdAux_apply (m : V →₀ k) (x y : Chains k V) :
    bdAux k m (x, y) = aug k m • x - ι k m * y := rfl

theorem bdAux_bdAux (m : V →₀ k) (x y : Chains k V) :
    bdAux k m (ι k m * x, bdAux k m (x, y)) = (0 : QuadraticForm k (V →₀ k)) m • y := by
  rw [bdAux_apply, bdAux_apply]
  change _ = (0 : k) • y
  rw [mul_sub, mul_smul_comm, sub_sub_cancel, zero_smul, ← mul_assoc]
  exact (congrArg (· * y) (ι_sq_zero m)).trans (zero_mul y)

/-- **The boundary map.** -/
def bd : Chains k V →ₗ[k] Chains k V := CliffordAlgebra.foldr' 0 (bdAux k) (bdAux_bdAux k) 0

theorem bd_one : bd k (1 : Chains k V) = 0 := by
  have h := CliffordAlgebra.foldr'_algebraMap (Q := (0 : QuadraticForm k (V →₀ k))) (bdAux k)
    (bdAux_bdAux k) 0 1
  rw [map_one, smul_zero] at h
  exact h

theorem bd_ι_mul (m : V →₀ k) (z : Chains k V) : bd k (ι k m * z) = aug k m • z - ι k m * bd k z :=
  CliffordAlgebra.foldr'_ι_mul _ _ _ _ m z

theorem bd_pt_mul (v : V) (z : Chains k V) : bd k (pt k v * z) = z - pt k v * bd k z := by
  rw [pt, bd_ι_mul, aug, linearCombination_single, one_smul, one_smul]

/-- The boundary of the chain of `n + 1` points is the alternating sum of its faces. -/
theorem bd_wedge : ∀ {n : ℕ} (x : Fin (n + 1) → V),
    bd k (wedge k x) = ∑ i : Fin (n + 1), (-1 : k) ^ (i : ℕ) • wedge k (x ∘ i.succAbove)
  | 0, x => by
    rw [← Fin.cons_self_tail x, wedge_cons, bd_pt_mul, wedge_zero, bd_one, mul_zero, sub_zero,
      Fin.sum_univ_one, wedge_zero, Fin.val_zero, pow_zero, one_smul]
  | n + 1, x => by
    rw [Fin.sum_univ_succ]
    have h₀ : x ∘ (0 : Fin (n + 2)).succAbove = Fin.tail x := funext fun i => rfl
    have h (i : Fin (n + 1)) : x ∘ i.succ.succAbove =
        (Fin.cons (x 0) (Fin.tail x ∘ i.succAbove) : Fin (n + 1) → V) := funext fun j =>
      Fin.cases (congrArg x (Fin.succ_succAbove_zero i)) (fun j => by
        rw [Fin.cons_succ, Function.comp_apply, Fin.succ_succAbove_succ]; rfl) j
    conv_lhs => rw [← Fin.cons_self_tail x, wedge_cons, bd_pt_mul, bd_wedge (Fin.tail x)]
    rw [h₀, Fin.val_zero, pow_zero, one_smul, sub_eq_add_neg, Finset.mul_sum, ← Finset.sum_neg_distrib]
    refine congrArg (_ + ·) (Finset.sum_congr rfl fun i _ => ?_)
    rw [h, wedge_cons, Fin.val_succ, pow_succ, mul_neg_one, neg_smul, mul_smul_comm]

theorem bd_bd (z : Chains k V) : bd k (bd k z) = 0 := by
  induction z using CliffordAlgebra.left_induction with
  | algebraMap r => rw [Algebra.algebraMap_eq_smul_one, map_smul, bd_one, smul_zero, map_zero]
  | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
  | ι_mul x m hx =>
    refine (congrArg (bd k) (bd_ι_mul k m x)).trans ?_
    rw [map_sub, map_smul, bd_ι_mul, hx, mul_zero, sub_zero, sub_self]

end Boundary

section Functoriality

/-- The map on chains given by a map of sets. -/
def mapHom (f : V → W) : Chains k V →ₐ[k] Chains k W := ExteriorAlgebra.map (lmapDomain k k f)

theorem mapHom_ι (f : V → W) (m : V →₀ k) : mapHom k f (ι k m) = ι k (m.mapDomain f) :=
  map_apply_ι _ _

theorem mapHom_pt (f : V → W) (v : V) : mapHom k f (pt k v) = pt k (f v) := by
  rw [pt, mapHom_ι, mapDomain_single]; rfl

theorem mapHom_wedge (f : V → W) {n : ℕ} (x : Fin n → V) :
    mapHom k f (wedge k x) = wedge k (f ∘ x) := by
  refine (map_apply_ιMulti _ _).trans (congrArg (ιMulti k n) (funext fun i => ?_))
  exact mapDomain_single

theorem mapHom_id : mapHom k (id : V → V) = AlgHom.id k _ := by
  rw [mapHom, lmapDomain_id, map_id]

theorem mapHom_comp {X : Type*} (g : W → X) (f : V → W) :
    mapHom k (g ∘ f) = (mapHom k g).comp (mapHom k f) := by
  rw [mapHom, mapHom, mapHom, map_comp_map, lmapDomain_comp]

theorem bd_mapHom (f : V → W) (z : Chains k V) : bd k (mapHom k f z) = mapHom k f (bd k z) := by
  induction z using CliffordAlgebra.left_induction with
  | algebraMap r => rw [Algebra.algebraMap_eq_smul_one, map_smul, map_smul, map_one, bd_one, map_smul,
      bd_one, map_smul, map_zero]
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  | ι_mul x m hx =>
    have h : aug k (m.mapDomain f) = aug k m := by
      rw [aug, linearCombination_mapDomain]; rfl
    change bd k (mapHom k f (ι k m * x)) = mapHom k f (bd k (ι k m * x))
    rw [map_mul, mapHom_ι, bd_ι_mul, bd_ι_mul, hx, map_sub, map_smul, map_mul, mapHom_ι, h]

end Functoriality

section Unwedge

/-- The multilinear map that takes the points `x_i` to the list `x`. -/
def toLists : ∀ n : ℕ, MultilinearMap k (fun _ : Fin n => V →₀ k) ((Fin n → V) →₀ k)
  | 0 => MultilinearMap.constOfIsEmpty k _ (single default 1)
  | n + 1 => LinearMap.uncurryLeft (linearCombination k fun v =>
      (lmapDomain k k fun x : Fin n → V => (Fin.cons v x : Fin (n + 1) → V)).compMultilinearMap (toLists n))

theorem toLists_single : ∀ (n : ℕ) (x : Fin n → V),
    toLists k n (fun i => single (x i) 1) = single x 1
  | 0, x => congrArg (single · (1 : k)) (Subsingleton.elim default x)
  | n + 1, x => by
    rw [toLists, LinearMap.uncurryLeft_apply, linearCombination_single, one_smul]
    change lmapDomain k k _ (toLists k n fun i => single (x i.succ) 1) = _
    rw [toLists_single n, lmapDomain_apply, mapDomain_single]
    exact congrArg (single · (1 : k)) (Fin.cons_self_tail x)

/-- The alternating sum over the orderings. -/
def unwedge (n : ℕ) : Chains k V →ₗ[k] ((Fin n → V) →₀ k) :=
  liftAlternating (Pi.single n (MultilinearMap.alternatization (toLists k n)))

theorem unwedge_wedge {n : ℕ} (x : Fin n → V) : unwedge k n (wedge k x) =
    ∑ σ : Equiv.Perm (Fin n), Equiv.Perm.sign σ • single (x ∘ σ) 1 := by
  rw [unwedge, wedge, liftAlternating_apply_ιMulti, Pi.single_eq_same,
    MultilinearMap.alternatization_apply]
  exact Finset.sum_congr rfl fun σ _ => congrArg (Equiv.Perm.sign σ • ·) (toLists_single k n (x ∘ σ))

/-- **Putting the orderings together again** gives `n!` times the chain. -/
theorem wedge_unwedge {n : ℕ} (x : Fin n → V) :
    linearCombination k (wedge k) (unwedge k n (wedge k x)) = n.factorial • wedge k x := by
  rw [unwedge_wedge, map_sum]
  refine (Finset.sum_congr rfl fun σ _ => ?_).trans ((Finset.sum_const (wedge k x)).trans ?_)
  · refine ((linearCombination k (wedge k)).map_smul_of_tower (Equiv.Perm.sign σ) _).trans ?_
    rw [linearCombination_single, one_smul, wedge_perm, smul_smul, Int.units_mul_self, one_smul]
  · rw [Finset.card_univ, Fintype.card_perm, Fintype.card_fin]

theorem unwedge_mapHom (f : V → W) {n : ℕ} (x : Fin n → V) :
    unwedge k n (mapHom k f (wedge k x)) = (unwedge k n (wedge k x)).mapDomain (f ∘ ·) := by
  rw [mapHom_wedge, unwedge_wedge, unwedge_wedge]
  refine Eq.symm ((map_sum (lmapDomain k k (f ∘ ·)) _ _).trans (Finset.sum_congr rfl fun σ _ => ?_))
  refine ((lmapDomain k k (f ∘ ·)).map_smul_of_tower (Equiv.Perm.sign σ) _).trans ?_
  rw [lmapDomain_apply, mapDomain_single]
  rfl

end Unwedge

end

end AlternatingChains
