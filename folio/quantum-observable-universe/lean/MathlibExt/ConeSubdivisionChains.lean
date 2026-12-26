import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic

/-!
# Cone and barycentric subdivision operators on chains of vertex tuples

For a type `P` and a commutative ring `k`, let `Ch k P m` be the free `k`-module on the tuples
`w : Fin (m + 1) → P` (the "linear `m`-simplices" with vertices in `P`), with the boundary
`∂ w = Σ_i (-1)^i (w with the `i`-th vertex removed)`.

* The cone `b · w = (b, w_0, …, w_m)` satisfies `∂(b · y) = y - b · ∂y` in positive degree and
  `∂(b · y) = y - ε(y) [b]` in degree `0` (`bd_cone`, `bd_cone_zero`), where `ε` is the
  augmentation. Every tuple is the cone on its tail from its first vertex, so these give
  `∂ ∂ = 0` (`bd_bd`) by induction on the degree.
* Given a choice `bary` of a point for every tuple (in a convex set, the barycentre), the
  subdivision operator `S w = bary(w) · S(∂ w)` (`S 0 = id`) is a chain map (`bd_S`), and
  `T w = bary(w) · (w - T ∂ w)` (`T 0 = 0`) is a chain homotopy from the identity to `S`:
  `∂ T + T ∂ = 1 - S` (`bd_T_add_T_bd`). This is Hatcher, *Algebraic Topology*, Prop. 2.21,
  steps (1) and (2), which use only the cone identities.
* A map `f : P → P'` with `f (bary w) = bary (f ∘ w)` commutes with `∂`, `S` and `T`
  (`map_bd`, `map_S`, `map_T`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.ConeSubdivisionChains

open Finsupp

variable (k : Type*) [CommRing k] (P : Type*)

/-- The free `k`-module on the tuples `Fin (m + 1) → P`. -/
abbrev Ch (m : ℕ) := (Fin (m + 1) → P) →₀ k

variable {k P}

/-- The boundary `∂ w = Σ_i (-1)^i w ∘ succAbove i`. -/
def bd (m : ℕ) : Ch k P (m + 1) →ₗ[k] Ch k P m :=
  linearCombination k fun w => ∑ i : Fin (m + 2), ((-1 : k) ^ (i : ℕ)) • single (w ∘ i.succAbove) 1

/-- The augmentation. -/
def aug : Ch k P 0 →ₗ[k] k := linearCombination k fun _ => 1

/-- The cone from `b`: `(w_0, …, w_m) ↦ (b, w_0, …, w_m)`. -/
def cone (b : P) (m : ℕ) : Ch k P m →ₗ[k] Ch k P (m + 1) := lmapDomain k k fun w : Fin (m + 1) → P => (Fin.cons b w : Fin (m + 2) → P)

theorem bd_single (m : ℕ) (w : Fin (m + 2) → P) :
    bd m (single w (1 : k)) = ∑ i : Fin (m + 2), ((-1 : k) ^ (i : ℕ)) • single (w ∘ i.succAbove) 1 := by
  simp [bd]

theorem cone_single (b : P) (m : ℕ) (w : Fin (m + 1) → P) :
    cone b m (single w (1 : k)) = single (Fin.cons b w) 1 := by
  simp [cone]

theorem cons_comp_succAbove_succ {m : ℕ} (b : P) (w : Fin (m + 2) → P) (j : Fin (m + 2)) :
    (Fin.cons b w : Fin (m + 3) → P) ∘ j.succ.succAbove = Fin.cons b (w ∘ j.succAbove) := by
  funext x
  refine Fin.cases ?_ (fun x => ?_) x
  · simp
  · simp [Fin.succ_succAbove_succ]

theorem cons_comp_succ {m : ℕ} (b : P) (w : Fin (m + 1) → P) :
    (Fin.cons b w : Fin (m + 2) → P) ∘ (0 : Fin (m + 2)).succAbove = w := by
  funext x
  simp

/-- `∂(b · y) = y - b · ∂y` in positive degree. -/
theorem bd_cone (b : P) (m : ℕ) (y : Ch k P (m + 1)) :
    bd (m + 1) (cone b (m + 1) y) = y - cone b m (bd m y) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add, sub_add_sub_comm]
  | single w c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, cone_single, bd_single,
      bd_single, Fin.sum_univ_succ, map_sum]
    simp only [Fin.val_zero, pow_zero, one_smul, cons_comp_succ, Fin.val_succ, pow_succ,
      mul_neg_one, neg_smul, Finset.sum_neg_distrib, map_smul, cone_single,
      cons_comp_succAbove_succ]
    rw [smul_add, smul_neg, sub_eq_add_neg]

/-- `∂(b · y) = y - ε(y) [b]` in degree `0`. -/
theorem bd_cone_zero (b : P) (y : Ch k P 0) :
    bd 0 (cone b 0 y) = y - aug y • single (fun _ => b) 1 := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, add_smul, sub_add_sub_comm]
  | single w c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, cone_single, bd_single,
      Fin.sum_univ_two]
    have h1 : (Fin.cons b w : Fin 2 → P) ∘ (0 : Fin 2).succAbove = w := cons_comp_succ b w
    have h2 : (Fin.cons b w : Fin 2 → P) ∘ (1 : Fin 2).succAbove = fun _ => b := by
      funext x
      have hx : x = 0 := Fin.fin_one_eq_zero x
      subst hx
      rfl
    have h3 : (Fin.cons b w : Fin 2 → P) ∘ Fin.succ = w := funext fun x => Fin.cons_succ _ _ _
    simp [h2, h3, aug, sub_eq_add_neg]

/-- Every tuple is the cone on its tail. -/
theorem single_eq_cone {m : ℕ} (w : Fin (m + 2) → P) :
    single w (1 : k) = cone (w 0) m (single (Fin.tail w) 1) := by
  rw [cone_single, Fin.cons_self_tail]

theorem aug_bd (y : Ch k P 1) : aug (bd 0 y) = 0 := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
  | single w c =>
    rw [← smul_single_one, map_smul, map_smul, bd_single, Fin.sum_univ_two]
    simp [aug]

/-- `∂ ∂ = 0`. -/
theorem bd_bd (m : ℕ) (y : Ch k P (m + 2)) : bd m (bd (m + 1) y) = 0 := by
  induction m with
  | zero =>
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | single w c =>
      rw [← smul_single_one, map_smul, map_smul, single_eq_cone, bd_cone, map_sub, bd_cone_zero,
        aug_bd, zero_smul, sub_zero, sub_self, smul_zero]
  | succ m ih =>
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | single w c =>
      rw [← smul_single_one, map_smul, map_smul, single_eq_cone, bd_cone, map_sub, bd_cone, ih,
        map_zero, sub_zero, sub_self, smul_zero]

section subdivision

variable (bary : ∀ m : ℕ, (Fin (m + 1) → P) → P)

/-- The subdivision operator: `S 0 = id`, `S w = bary(w) · S(∂ w)`. -/
def S : ∀ m : ℕ, Ch k P m →ₗ[k] Ch k P m
  | 0 => LinearMap.id
  | m + 1 => linearCombination k fun w => cone (bary (m + 1) w) m (S m (bd m (single w 1)))

/-- The subdivision homotopy: `T 0 = 0`, `T w = bary(w) · (w - T ∂ w)`. -/
def T : ∀ m : ℕ, Ch k P m →ₗ[k] Ch k P (m + 1)
  | 0 => 0
  | m + 1 => linearCombination k fun w =>
      cone (bary (m + 1) w) (m + 1) (single w 1 - T m (bd m (single w 1)))

theorem S_single (m : ℕ) (w : Fin (m + 2) → P) :
    S bary (m + 1) (single w (1 : k)) = cone (bary (m + 1) w) m (S bary m (bd m (single w 1))) := by
  simp [S]

theorem T_single (m : ℕ) (w : Fin (m + 2) → P) :
    T bary (m + 1) (single w (1 : k)) =
      cone (bary (m + 1) w) (m + 1) (single w 1 - T bary m (bd m (single w 1))) := by
  simp [T]

/-- `S` is a chain map: `∂ S = S ∂`. -/
theorem bd_S : ∀ (m : ℕ) (y : Ch k P (m + 1)), bd m (S bary (m + 1) y) = S bary m (bd m y)
  | 0, y => by
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | single w c =>
      rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, S_single, bd_cone_zero,
        show S bary 0 = LinearMap.id from rfl, LinearMap.id_apply, aug_bd, zero_smul, sub_zero]
  | m + 1, y => by
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | single w c =>
      rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, S_single, bd_cone,
        bd_S m, bd_bd, map_zero, map_zero, sub_zero]

/-- The homotopy formula in degree `m + 1`, given `∂ T ∂ = ∂ - S ∂` in degree `m`. -/
theorem bd_T_add_of (m : ℕ)
    (h : ∀ z : Ch k P (m + 1), bd m (T bary m (bd m z)) = bd m z - S bary m (bd m z))
    (x : Ch k P (m + 1)) :
    bd (m + 1) (T bary (m + 1) x) + T bary m (bd m x) = x - S bary (m + 1) x := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy =>
    simp only [map_add] at hx hy ⊢
    rw [add_add_add_comm, hx, hy, sub_add_sub_comm]
  | single w c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, map_smul, T_single, S_single,
      bd_cone, map_sub, h, ← smul_sub, ← smul_add]
    congr 1
    abel_nf

theorem bd_T_bd : ∀ (m : ℕ) (z : Ch k P (m + 1)),
    bd m (T bary m (bd m z)) = bd m z - S bary m (bd m z)
  | 0, z => by simp [T, S]
  | m + 1, z => by
    have := bd_T_add_of bary m (bd_T_bd m) (bd (m + 1) z)
    rwa [bd_bd, map_zero, add_zero] at this

/-- `T` is a chain homotopy from the identity to `S`: `∂ T + T ∂ = 1 - S` in positive degree. -/
theorem bd_T_add_T_bd (m : ℕ) (x : Ch k P (m + 1)) :
    bd (m + 1) (T bary (m + 1) x) + T bary m (bd m x) = x - S bary (m + 1) x :=
  bd_T_add_of bary m (bd_T_bd bary m) x

/-- In degree `0`, `∂ T = 1 - S = 0`. -/
theorem bd_T_zero (x : Ch k P 0) : bd 0 (T bary 0 x) = x - S bary 0 x := by
  simp [T, S]

end subdivision

section naturality

variable {P' : Type*}

/-- Push chains forward along `f : P → P'`. -/
def mapCh (f : P → P') (m : ℕ) : Ch k P m →ₗ[k] Ch k P' m :=
  lmapDomain k k fun w : Fin (m + 1) → P => f ∘ w

theorem mapCh_single (f : P → P') (m : ℕ) (w : Fin (m + 1) → P) :
    mapCh f m (single w (1 : k)) = single (f ∘ w) 1 := by
  simp [mapCh]

theorem map_bd (f : P → P') (m : ℕ) (y : Ch k P (m + 1)) :
    mapCh f m (bd m y) = bd m (mapCh f (m + 1) y) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single w c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, mapCh_single, bd_single,
      bd_single, map_sum]
    simp only [map_smul, mapCh_single, Function.comp_assoc]

theorem map_cone (f : P → P') (b : P) (m : ℕ) (y : Ch k P m) :
    mapCh f (m + 1) (cone b m y) = cone (f b) m (mapCh f m y) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single w c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, cone_single, mapCh_single,
      mapCh_single, cone_single, Fin.comp_cons]

variable (bary : ∀ m : ℕ, (Fin (m + 1) → P) → P) (bary' : ∀ m : ℕ, (Fin (m + 1) → P') → P')

theorem map_S (f : P → P') (hf : ∀ m w, f (bary m w) = bary' m (f ∘ w)) :
    ∀ (m : ℕ) (y : Ch k P m), mapCh f m (S bary m y) = S bary' m (mapCh f m y)
  | 0, y => rfl
  | m + 1, y => by
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | single w c =>
      rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, S_single, mapCh_single,
        S_single, map_cone, map_S f hf m, map_bd, mapCh_single, hf]

theorem map_T (f : P → P') (hf : ∀ m w, f (bary m w) = bary' m (f ∘ w)) :
    ∀ (m : ℕ) (y : Ch k P m), mapCh f (m + 1) (T bary m y) = T bary' m (mapCh f m y)
  | 0, y => by simp [T]
  | m + 1, y => by
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | single w c =>
      rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, T_single, mapCh_single,
        T_single, map_cone, map_sub, map_T f hf m, map_bd, mapCh_single, hf]

end naturality

end MathlibExt.ConeSubdivisionChains

end
