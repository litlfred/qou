import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Complex.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Algebra.Module.Pi
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel
import Mathlib.Algebra.NoZeroSMulDivisors.Basic

set_option linter.unusedSectionVars false

/-!
# `Λ²(k^n)` under the symmetric group: `V_std ⊕ Λ²V_std`, both irreducible

Block `prop:exterior-square-borromean`. A 2-tensor on `k^α` is a function `α → α → k`;
`Λ²(k^α)` is the skew ones (`IsSkew`), spanned by wedges `v∧w = (i,j) ↦ vᵢwⱼ − vⱼwᵢ`
(`span_e`). The symmetric group permutes both indices (`act`), which on wedges is
`σ·(v∧w) = σv∧σw` (`act_wedge`). Read a skew tensor as a flow on the complete graph.

* `lam2Std_irreducible`: `Λ²V_std` (divergence-free flows) is irreducible. A nonzero
  subrepresentation contains a flow with nonzero circulation around some triangle
  (`eq_zero_of_circ`); the signed sum over the six relabellings of that triangle is a
  nonzero multiple of the triangle cycle (`antisym`); permutations carry it to every
  triangle (`smul_tri_mem`), and triangles span (`span_tri`).
* `std_irreducible`: the same for `V_std`, from `v − (a b)v = (v_a − v_b)(δ_a − δ_b)`.
* `decomposition_exists`, `decomposition_unique`: `Λ²(k^α) = grad(V_std) ⊕ Λ²V_std`
  (discrete Hodge decomposition on the complete graph), `grad` equivariant (`grad_act1`).
* `exterior_square_nat_decomposition_S10`: all of it for `n = 10` over `ℂ`, with explicit
  coordinates of sizes `45`, `9`, `36`.

Ring-first and module-free: subspaces are predicates closed under `+`, scalars and the
action (`IsSubrep`); the general results hold over a commutative domain of characteristic
`0`, the one field step being the hypothesis that nonzero scalars are units (true in `ℂ`).
-/

namespace QOU.MassTheory.ExteriorSquarePerm

variable {k : Type*} [CommRing k] {α : Type*} [Fintype α] [DecidableEq α]

/-! ## Tensors, the permutation action, triangles -/

/-- `S_α` acts on 2-tensors by permuting both indices: `(σ·f)(i,j) = f(σ⁻¹i, σ⁻¹j)`.
On wedges this is `σ·(v∧w) = (σ·v)∧(σ·w)` (`act_wedge`). -/
def act (σ : Equiv.Perm α) (f : α → α → k) : α → α → k :=
  fun i j => f (σ.symm i) (σ.symm j)

/-- The permutation representation on `k^α`: `(σ·v)(i) = v(σ⁻¹ i)`. -/
def act1 (σ : Equiv.Perm α) (v : α → k) : α → k := fun i => v (σ.symm i)

/-- `f ∈ Λ²(k^α)`: an alternating (skew) 2-tensor. By `span_e` these are the
combinations of wedges `δ_x ∧ δ_y`. -/
def IsSkew (f : α → α → k) : Prop := ∀ i j, f i j = - f j i

/-- `v ∈ V_std = {v : Σᵢ vᵢ = 0}`, the standard representation. -/
def InStd (v : α → k) : Prop := ∑ i, v i = 0

/-- `f ∈ Λ²(V_std)`: a skew 2-tensor whose rows (hence columns) lie in `V_std`. By
`wedge_mem` and `lam2Std_wedge_expansion` these are the combinations of wedges of standard
vectors. -/
def InLam2Std (f : α → α → k) : Prop := IsSkew f ∧ ∀ i, ∑ j, f i j = 0

/-- The wedge `v ∧ w` as an alternating 2-tensor. -/
def wedge (v w : α → k) : α → α → k := fun i j => v i * w j - v j * w i

/-- The basis vector `δ_x`. -/
def delta (x : α) : α → k := fun i => if i = x then 1 else 0

/-- `δ_x − δ_y ∈ V_std`. -/
def dd (x y : α) : α → k := fun i => (if i = x then 1 else 0) - (if i = y then 1 else 0)

/-- The elementary alternating tensor `δ_x ∧ δ_y` (`e_eq_wedge`). -/
def e (x y : α) : α → α → k := fun i j =>
  (if i = x ∧ j = y then 1 else 0) - (if i = y ∧ j = x then 1 else 0)

/-- The triangle cycle `t_{abc} = e_{ab} + e_{bc} + e_{ca}`. -/
def tri (a b c : α) : α → α → k := e a b + e b c + e c a

/-- Circulation of a 2-tensor around the oriented triangle `(a,b,c)`. -/
def circ (f : α → α → k) (a b c : α) : k := f a b + f b c + f c a

/-- The gradient `k^α → Λ²(k^α)`, `(grad h)(i,j) = h_i − h_j`. -/
def grad (h : α → k) : α → α → k := fun i j => h i - h j

/-- `W` is a subrepresentation of the 2-tensors: a subspace stable under every
permutation. -/
structure IsSubrep (W : (α → α → k) → Prop) : Prop where
  zero : W 0
  add : ∀ f g, W f → W g → W (f + g)
  smul : ∀ (c : k) f, W f → W (c • f)
  act : ∀ (σ : Equiv.Perm α) f, W f → W (act σ f)

/-- `W` is a subrepresentation of `k^α`. -/
structure IsSubrep1 (W : (α → k) → Prop) : Prop where
  zero : W 0
  add : ∀ v w, W v → W w → W (v + w)
  smul : ∀ (c : k) v, W v → W (c • v)
  act : ∀ (σ : Equiv.Perm α) v, W v → W (act1 σ v)

theorem IsSubrep.sub {W : (α → α → k) → Prop} (hW : IsSubrep W) {f g : α → α → k}
    (hf : W f) (hg : W g) : W (f - g) := by
  have := hW.add _ _ hf (hW.smul (-1) g hg)
  rwa [neg_one_smul, ← sub_eq_add_neg] at this

theorem IsSubrep.sum {W : (α → α → k) → Prop} (hW : IsSubrep W) {ι : Type*} (s : Finset ι)
    (F : ι → α → α → k) (h : ∀ x ∈ s, W (F x)) : W (∑ x ∈ s, F x) :=
  Finset.sum_induction F W (fun a b ha hb => hW.add a b ha hb) hW.zero h

theorem IsSubrep1.sub {W : (α → k) → Prop} (hW : IsSubrep1 W) {v w : α → k}
    (hv : W v) (hw : W w) : W (v - w) := by
  have := hW.add _ _ hv (hW.smul (-1) w hw)
  rwa [neg_one_smul, ← sub_eq_add_neg] at this

theorem IsSubrep1.sum {W : (α → k) → Prop} (hW : IsSubrep1 W) {ι : Type*} (s : Finset ι)
    (F : ι → α → k) (h : ∀ x ∈ s, W (F x)) : W (∑ x ∈ s, F x) :=
  Finset.sum_induction F W (fun a b ha hb => hW.add a b ha hb) hW.zero h

theorem unit_cancel {c : k} (hc : IsUnit c) {P : (α → α → k) → Prop}
    (hsmul : ∀ (d : k) f, P f → P (d • f)) {f : α → α → k} (h : P (c • f)) : P f := by
  obtain ⟨u, rfl⟩ := hc
  have := hsmul (↑u⁻¹ : k) _ h
  rwa [smul_smul, Units.inv_mul, one_smul] at this

theorem unit_cancel1 {c : k} (hc : IsUnit c) {P : (α → k) → Prop}
    (hsmul : ∀ (d : k) v, P v → P (d • v)) {v : α → k} (h : P (c • v)) : P v := by
  obtain ⟨u, rfl⟩ := hc
  have := hsmul (↑u⁻¹ : k) _ h
  rwa [smul_smul, Units.inv_mul, one_smul] at this

/-- Permutations move triangle cycles: `σ·t_{abc} = t_{σa,σb,σc}`. -/
theorem act_tri (σ : Equiv.Perm α) (a b c : α) :
    act σ (tri (k := k) a b c) = tri (σ a) (σ b) (σ c) := by
  funext i j
  simp only [act, tri, e, Pi.add_apply, Equiv.symm_apply_eq]

theorem act_smul (σ : Equiv.Perm α) (d : k) (f : α → α → k) : act σ (d • f) = d • act σ f := rfl

theorem act1_smul (σ : Equiv.Perm α) (d : k) (v : α → k) : act1 σ (d • v) = d • act1 σ v := rfl

theorem act_wedge (σ : Equiv.Perm α) (v w : α → k) :
    act σ (wedge v w) = wedge (act1 σ v) (act1 σ w) := rfl

theorem grad_act1 (σ : Equiv.Perm α) (h : α → k) : grad (act1 σ h) = act σ (grad h) := rfl

/-- **Antisymmetriser identity.** The signed sum of the six relabellings of `f` by
`Sym{a,b,c}` vanishes off the triangle and is a multiple of `t_{abc}`. -/
theorem antisym (f : α → α → k) (a b c : α)
    (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c) :
    f - act (Equiv.swap a b) f - act (Equiv.swap b c) f - act (Equiv.swap a c) f
      + act (Equiv.swap a b * Equiv.swap b c) f + act (Equiv.swap b c * Equiv.swap a b) f
      = (circ f a b c - circ f a c b) • tri a b c := by
  have hba := hab.symm; have hcb := hbc.symm; have hca := hac.symm
  funext i j
  simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, act, tri, e, circ,
    Equiv.Perm.mul_def, Equiv.symm_trans_apply]
  rcases (show i = a ∨ i = b ∨ i = c ∨ (i ≠ a ∧ i ≠ b ∧ i ≠ c) by tauto) with
    hi | hi | hi | ⟨hia, hib, hic⟩ <;>
  rcases (show j = a ∨ j = b ∨ j = c ∨ (j ≠ a ∧ j ≠ b ∧ j ≠ c) by tauto) with
    hj | hj | hj | ⟨hja, hjb, hjc⟩ <;>
  simp [Equiv.swap_apply_of_ne_of_ne, Equiv.swap_apply_left, Equiv.swap_apply_right, *] <;>
  ring

theorem e_skew (x y i j : α) : e (k := k) x y i j = - e x y j i := by
  simp only [e]; simp only [and_comm (a := j = x), and_comm (a := j = y)]; ring

theorem e_rowsum (x y i : α) :
    ∑ j, e (k := k) x y i j = (if i = x then 1 else 0) - (if i = y then 1 else 0) := by
  simp [e, Finset.sum_sub_distrib, ite_and, Finset.sum_ite_eq']

theorem tri_mem (a b c : α) : InLam2Std (tri (k := k) a b c) := by
  refine ⟨fun i j => ?_, fun i => ?_⟩
  · simp only [tri, Pi.add_apply, e_skew (k := k) _ _ i j]; ring
  · simp only [tri, Pi.add_apply, Finset.sum_add_distrib, e_rowsum]; ring

theorem circ_swap_of_skew {f : α → α → k} (hf : IsSkew f) (a b c : α) :
    circ f a c b = - circ f a b c := by
  simp only [circ, hf a c, hf c b, hf b a]; ring

theorem diag_zero [IsDomain k] [CharZero k] {f : α → α → k} (hf : IsSkew f) (a : α) :
    f a a = 0 := (self_eq_neg k k).mp (hf a a)

theorem colsum_zero {f : α → α → k} (hf : InLam2Std f) (x : α) : ∑ y, f y x = 0 := by
  rw [show (∑ y, f y x) = ∑ y, -f x y from Finset.sum_congr rfl (fun y _ => hf.1 y x),
    Finset.sum_neg_distrib, hf.2 x, neg_zero]

theorem card_ne_zero_of [CharZero k] (i : α) : (Fintype.card α : k) ≠ 0 := by
  have : Nonempty α := ⟨i⟩
  exact Nat.cast_ne_zero.mpr Fintype.card_ne_zero

/-- A vector of `Λ²V_std` with zero circulation around every triangle is zero. -/
theorem eq_zero_of_circ [IsDomain k] [CharZero k] {f : α → α → k} (hf : InLam2Std f)
    (h : ∀ a b c, circ f a b c = 0) : f = 0 := by
  funext i j
  have hs : ∑ a, circ f a i j = 0 := Finset.sum_eq_zero (fun a _ => h a i j)
  simp only [circ, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at hs
  rw [colsum_zero hf i, hf.2 j, zero_add, add_zero] at hs
  exact (mul_eq_zero.mp hs).resolve_left (card_ne_zero_of i)

theorem e_self (x : α) : e (k := k) x x = 0 := by funext i j; simp [e]

theorem e_flip (x y : α) : e (k := k) y x = - e x y := by funext i j; simp [e]

theorem tri_degenerate {x y z : α} (h : x = y ∨ y = z ∨ x = z) : tri (k := k) x y z = 0 := by
  rcases h with rfl | rfl | rfl
  · rw [tri, e_self, e_flip x z]; simp
  · rw [tri, e_self, e_flip x y]; simp
  · rw [tri, e_self, e_flip x y]; simp

/-- A subrepresentation containing one nondegenerate (scaled) triangle contains them all. -/
theorem smul_tri_mem {W : (α → α → k) → Prop} (hW : IsSubrep W) {d : k} {a b c : α}
    (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c) (h : W (d • tri a b c)) (x y z : α) :
    W (d • tri x y z) := by
  have key : ∀ (σ : Equiv.Perm α) {p q r : α}, W (d • tri p q r) →
      W (d • tri (σ p) (σ q) (σ r)) := fun σ p q r hp => by
    have := hW.act σ _ hp; rwa [act_smul, act_tri] at this
  by_cases hdeg : x = y ∨ y = z ∨ x = z
  · rw [tri_degenerate hdeg, smul_zero]; exact hW.zero
  push_neg at hdeg
  obtain ⟨hxy, hyz, hxz⟩ := hdeg
  have h1 := key (Equiv.swap a x) h
  rw [Equiv.swap_apply_left] at h1
  set b1 := Equiv.swap a x b
  set c1 := Equiv.swap a x c
  have hb1x : b1 ≠ x := by
    have := (Equiv.swap a x).injective.ne hab.symm; rwa [Equiv.swap_apply_left] at this
  have hc1x : c1 ≠ x := by
    have := (Equiv.swap a x).injective.ne hac.symm; rwa [Equiv.swap_apply_left] at this
  have hb1c1 : b1 ≠ c1 := (Equiv.swap a x).injective.ne hbc
  have h2 := key (Equiv.swap b1 y) h1
  rw [Equiv.swap_apply_of_ne_of_ne hb1x.symm hxy, Equiv.swap_apply_left] at h2
  set c2 := Equiv.swap b1 y c1
  have hc2x : c2 ≠ x := by
    have := (Equiv.swap b1 y).injective.ne hc1x
    rwa [Equiv.swap_apply_of_ne_of_ne hb1x.symm hxy] at this
  have hc2y : c2 ≠ y := by
    have := (Equiv.swap b1 y).injective.ne hb1c1.symm
    rwa [Equiv.swap_apply_left] at this
  have h3 := key (Equiv.swap c2 z) h2
  rwa [Equiv.swap_apply_of_ne_of_ne hc2x.symm hxz, Equiv.swap_apply_of_ne_of_ne hc2y.symm hyz,
    Equiv.swap_apply_left] at h3

/-- Triangles span `Λ²V_std`: `2f = Σ_{b,c} f(b,c) t_{abc}` for any base vertex `a`. -/
theorem span_tri {f : α → α → k} (hf : InLam2Std f) (a : α) :
    ∑ b, ∑ c, f b c • tri a b c = (2 : k) • f := by
  funext i j
  have hcol := colsum_zero hf
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, tri, Pi.add_apply, e, mul_add, mul_sub,
    Finset.sum_add_distrib, Finset.sum_sub_distrib, mul_ite, mul_one, mul_zero, ite_and]
  simp [Finset.sum_ite_eq, Finset.sum_ite_irrel, hf.2, hcol]
  rw [hf.1 j i]; ring

/-- **`Λ²V_std` is irreducible** (any finite `α`, a domain of characteristic `0` whose
nonzero elements are units): a nonzero subrepresentation inside it is all of it. -/
theorem lam2Std_irreducible [IsDomain k] [CharZero k] (hunit : ∀ c : k, c ≠ 0 → IsUnit c)
    {W : (α → α → k) → Prop} (hW : IsSubrep W) (hle : ∀ f, W f → InLam2Std f)
    (hne : ∃ w, W w ∧ w ≠ 0) : ∀ f, InLam2Std f → W f := by
  obtain ⟨w, hwW, hw0⟩ := hne
  have hwS := hle w hwW
  obtain ⟨a, b, c, hc⟩ : ∃ a b c, circ w a b c ≠ 0 := by
    by_contra hcon; push_neg at hcon; exact hw0 (eq_zero_of_circ hwS hcon)
  have hz := diag_zero hwS.1
  have hab : a ≠ b := by
    rintro rfl; apply hc; simp only [circ, hz, hwS.1 c a]; ring
  have hbc : b ≠ c := by
    rintro rfl; apply hc; simp only [circ, hz, hwS.1 b a]; ring
  have hac : a ≠ c := by
    rintro rfl; apply hc; simp only [circ, hz, hwS.1 b a]; ring
  have hA := antisym w a b c hab hbc hac
  rw [circ_swap_of_skew hwS.1 a b c] at hA
  have hmem : W ((circ w a b c - -circ w a b c) • tri a b c) := by
    rw [← hA]
    exact hW.add _ _ (hW.add _ _ (hW.sub (hW.sub (hW.sub hwW (hW.act _ _ hwW)) (hW.act _ _ hwW))
      (hW.act _ _ hwW)) (hW.act _ _ hwW)) (hW.act _ _ hwW)
  set d := circ w a b c - -circ w a b c with hd
  have hd0 : d ≠ 0 := by
    rw [hd, sub_neg_eq_add, ← two_mul]; exact mul_ne_zero two_ne_zero hc
  intro f hf
  refine unit_cancel (hunit _ (mul_ne_zero two_ne_zero hd0)) hW.smul ?_
  have hsum : (2 * d) • f = ∑ x, ∑ y, f x y • (d • tri a x y) := by
    rw [mul_comm, mul_smul, ← span_tri hf a, Finset.smul_sum]
    refine Finset.sum_congr rfl (fun x _ => ?_)
    rw [Finset.smul_sum]
    refine Finset.sum_congr rfl (fun y _ => ?_)
    rw [smul_comm]
  rw [hsum]
  exact hW.sum _ _ (fun x _ => hW.sum _ _ (fun y _ =>
    hW.smul _ _ (smul_tri_mem hW hab hbc hac hmem a x y)))

/-! ## The standard representation -/

theorem act1_dd (σ : Equiv.Perm α) (x y : α) : act1 σ (dd (k := k) x y) = dd (σ x) (σ y) := by
  funext i; simp only [act1, dd, Equiv.symm_apply_eq]

/-- `v − (a b)·v = (v_a − v_b)(δ_a − δ_b)`. -/
theorem sub_swap (v : α → k) {a b : α} (hab : a ≠ b) :
    v - act1 (Equiv.swap a b) v = (v a - v b) • dd a b := by
  funext i
  simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, act1, dd, Equiv.symm_swap]
  rcases (show i = a ∨ i = b ∨ (i ≠ a ∧ i ≠ b) by tauto) with hi | hi | ⟨hia, hib⟩
  · subst hi; simp [hab]
  · subst hi; simp [hab.symm]
  · simp [Equiv.swap_apply_of_ne_of_ne hia hib, hia, hib]

theorem dd_mem (x y : α) : InStd (dd (k := k) x y) := by
  simp [InStd, dd, Finset.sum_sub_distrib]

theorem span_dd {v : α → k} (hv : InStd v) (a : α) : ∑ x, v x • dd x a = v := by
  funext i
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, dd, mul_sub, Finset.sum_sub_distrib,
    mul_ite, mul_one, mul_zero]
  simp [Finset.sum_ite_eq, Finset.sum_ite_irrel, show ∑ x, v x = 0 from hv]

theorem exists_ne_of_std [IsDomain k] [CharZero k] {v : α → k} (hv : InStd v) (h0 : v ≠ 0) :
    ∃ a b, v a ≠ v b := by
  by_contra hcon; push_neg at hcon
  apply h0; funext i
  have hv' : ∑ x, v x = 0 := hv
  rw [show (∑ x, v x) = ∑ _x : α, v i from Finset.sum_congr rfl (fun x _ => hcon x i)] at hv'
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at hv'
  exact (mul_eq_zero.mp hv').resolve_left (card_ne_zero_of i)

theorem smul_dd_mem {W : (α → k) → Prop} (hW : IsSubrep1 W) {d : k} {a b : α}
    (hab : a ≠ b) (h : W (d • dd a b)) (x y : α) : W (d • dd x y) := by
  have key : ∀ (σ : Equiv.Perm α) {p q : α}, W (d • dd p q) → W (d • dd (σ p) (σ q)) :=
    fun σ p q hp => by have := hW.act σ _ hp; rwa [act1_smul, act1_dd] at this
  by_cases hxy : x = y
  · subst hxy
    have : dd (k := k) x x = 0 := by funext i; simp [dd]
    rw [this, smul_zero]; exact hW.zero
  have h1 := key (Equiv.swap a x) h
  rw [Equiv.swap_apply_left] at h1
  set b1 := Equiv.swap a x b
  have hb1x : b1 ≠ x := by
    have := (Equiv.swap a x).injective.ne hab.symm; rwa [Equiv.swap_apply_left] at this
  have h2 := key (Equiv.swap b1 y) h1
  rwa [Equiv.swap_apply_of_ne_of_ne hb1x.symm hxy, Equiv.swap_apply_left] at h2

/-- **`V_std` is irreducible** (same hypotheses). -/
theorem std_irreducible [IsDomain k] [CharZero k] (hunit : ∀ c : k, c ≠ 0 → IsUnit c)
    {W : (α → k) → Prop} (hW : IsSubrep1 W) (hle : ∀ v, W v → InStd v)
    (hne : ∃ w, W w ∧ w ≠ 0) : ∀ v, InStd v → W v := by
  obtain ⟨w, hwW, hw0⟩ := hne
  obtain ⟨a, b, hab⟩ := exists_ne_of_std (hle w hwW) hw0
  have hab' : a ≠ b := fun h => hab (h ▸ rfl)
  have hmem : W ((w a - w b) • dd a b) := by
    rw [← sub_swap w hab']; exact hW.sub hwW (hW.act _ _ hwW)
  intro v hv
  refine unit_cancel1 (hunit _ (sub_ne_zero.mpr hab)) hW.smul ?_
  rw [← span_dd hv a, Finset.smul_sum]
  refine hW.sum _ _ (fun x _ => ?_)
  rw [smul_comm]
  exact hW.smul _ _ (smul_dd_mem hW hab' hmem x a)

/-! ## The decomposition -/

theorem std_act {v : α → k} (hv : InStd v) (σ : Equiv.Perm α) : InStd (act1 σ v) := by
  unfold InStd act1; rw [Equiv.sum_comp σ.symm v]; exact hv

theorem lam2Std_act {f : α → α → k} (hf : InLam2Std f) (σ : Equiv.Perm α) :
    InLam2Std (act σ f) := by
  refine ⟨fun i j => hf.1 _ _, fun i => ?_⟩
  simp only [act]
  rw [Equiv.sum_comp σ.symm (fun j => f (σ.symm i) j)]
  exact hf.2 _

theorem skew_act {f : α → α → k} (hf : IsSkew f) (σ : Equiv.Perm α) : IsSkew (act σ f) :=
  fun _ _ => hf _ _

theorem grad_skew (h : α → k) : IsSkew (grad h) := fun i j => by simp only [grad]; ring

theorem grad_rowsum {h : α → k} (hh : InStd h) (i : α) :
    ∑ j, grad h i j = (Fintype.card α : k) * h i := by
  have hh' : ∑ j, h j = 0 := hh
  simp only [grad]
  rw [Finset.sum_sub_distrib, hh', sub_zero, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]

/-- `grad` is injective on `V_std`; indeed `grad(V_std) ∩ Λ²V_std = 0`. -/
theorem grad_inj_std [IsDomain k] [CharZero k] {h : α → k} (hh : InStd h)
    (h0 : InLam2Std (grad h)) : h = 0 := by
  funext i
  have hr := h0.2 i
  rw [grad_rowsum hh] at hr
  exact (mul_eq_zero.mp hr).resolve_left (card_ne_zero_of i)

/-- Uniqueness in `Λ²(k^α) = grad(V_std) ⊕ Λ²V_std`. -/
theorem decomposition_unique [IsDomain k] [CharZero k] {h h' : α → k} {g g' : α → α → k}
    (hh : InStd h) (hh' : InStd h') (hg : InLam2Std g) (hg' : InLam2Std g')
    (heq : grad h + g = grad h' + g') : h = h' ∧ g = g' := by
  have hd : InStd (h - h') := by
    unfold InStd at *; simp [Finset.sum_sub_distrib, hh, hh']
  have hgd : grad (h - h') = g' - g := by
    funext i j
    have := congrFun (congrFun heq i) j
    simp only [grad, Pi.add_apply, Pi.sub_apply] at this ⊢
    linear_combination this
  have hmem : InLam2Std (grad (h - h')) := by
    rw [hgd]
    refine ⟨fun i j => ?_, fun i => ?_⟩
    · simp only [Pi.sub_apply, hg.1 i j, hg'.1 i j]; ring
    · simp [Finset.sum_sub_distrib, hg.2 i, hg'.2 i]
  have h0 := grad_inj_std hd hmem
  refine ⟨sub_eq_zero.mp h0, ?_⟩
  rw [h0] at hgd
  have : grad (0 : α → k) = 0 := by funext i j; simp [grad]
  rw [this] at hgd
  exact (sub_eq_zero.mp hgd.symm).symm

theorem skew_total_zero [IsDomain k] [CharZero k] {f : α → α → k} (hf : IsSkew f) :
    ∑ i, ∑ j, f i j = 0 := by
  have h1 : ∑ i, ∑ j, f i j = - ∑ i, ∑ j, f i j := by
    conv_lhs => rw [Finset.sum_comm]
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl (fun j _ => hf j i)
  exact (self_eq_neg k k).mp h1

/-- Existence in `Λ²(k^α) = grad(V_std) ⊕ Λ²V_std`. -/
theorem decomposition_exists [IsDomain k] [CharZero k] (hunit : ∀ c : k, c ≠ 0 → IsUnit c)
    {f : α → α → k} (hf : IsSkew f) :
    ∃ h g, InStd h ∧ InLam2Std g ∧ f = grad h + g := by
  by_cases hα : Nonempty α
  swap
  · refine ⟨0, 0, by simp [InStd], ⟨fun i => absurd ⟨i⟩ hα, fun i => absurd ⟨i⟩ hα⟩, ?_⟩
    funext i; exact absurd ⟨i⟩ hα
  obtain ⟨i0⟩ := hα
  obtain ⟨u, hu⟩ := hunit _ (card_ne_zero_of (k := k) i0)
  let dv : α → k := fun i => ∑ j, f i j
  have hdv : ∑ i, dv i = 0 := skew_total_zero hf
  let h : α → k := (↑u⁻¹ : k) • dv
  have hh : InStd h := by
    unfold InStd; simp only [h, Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum, hdv, mul_zero]
  refine ⟨h, f - grad h, hh, ⟨fun i j => ?_, fun i => ?_⟩, by abel⟩
  · simp only [Pi.sub_apply, hf i j, grad]; ring
  · simp only [Pi.sub_apply]
    rw [Finset.sum_sub_distrib, grad_rowsum hh, ← hu]
    simp only [h, Pi.smul_apply, smul_eq_mul, dv, ← mul_assoc, Units.mul_inv, one_mul, sub_self]

/-! ## The wedge model -/

theorem ite_and_one (p q : Prop) [Decidable p] [Decidable q] :
    (if p ∧ q then (1 : k) else 0) = (if p then 1 else 0) * (if q then 1 else 0) := by
  by_cases hp : p <;> by_cases hq : q <;> simp [hp, hq]

theorem tri_eq_wedge (a b c : α) : tri (k := k) a b c = wedge (dd a c) (dd b c) := by
  funext i j
  simp only [tri, e, wedge, dd, Pi.add_apply, ite_and_one]
  ring

theorem e_eq_wedge (x y : α) : e (k := k) x y = wedge (delta x) (delta y) := by
  funext i j
  simp only [e, wedge, delta, ite_and_one]
  ring

theorem wedge_skew (v w : α → k) : IsSkew (wedge v w) := fun i j => by simp only [wedge]; ring

theorem wedge_mem {v w : α → k} (hv : InStd v) (hw : InStd w) : InLam2Std (wedge v w) := by
  refine ⟨wedge_skew v w, fun i => ?_⟩
  simp only [wedge, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.sum_mul,
    show ∑ j, v j = 0 from hv, show ∑ j, w j = 0 from hw]
  ring

/-- `2f = Σ_{b,c} f(b,c)·(δ_a − δ_c)∧(δ_b − δ_c)`. -/
theorem lam2Std_wedge_expansion {f : α → α → k} (hf : InLam2Std f) (a : α) :
    (2 : k) • f = ∑ b, ∑ c, f b c • wedge (dd a c) (dd b c) := by
  rw [← span_tri hf a]; simp only [tri_eq_wedge]

/-- `Λ²(k^α)` is spanned by wedges: `2f = Σ_{x,y} f(x,y) δ_x∧δ_y`. -/
theorem span_e {f : α → α → k} (hf : IsSkew f) :
    (2 : k) • f = ∑ x, ∑ y, f x y • wedge (delta x) (delta y) := by
  simp only [← e_eq_wedge]
  funext i j
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, e, mul_sub, Finset.sum_sub_distrib,
    mul_ite, mul_one, mul_zero, ite_and]
  simp [Finset.sum_ite_eq, Finset.sum_ite_irrel]
  rw [hf j i]; ring


/-! ## Coordinates and dimensions -/

section Dim

variable {k : Type*} [CommRing k]

/-- Index pairs `i < j`. -/
abbrev Pairs (n : ℕ) := {p : Fin n × Fin n // p.1 < p.2}

/-- Coordinates of a skew tensor on `Fin n`: its values on pairs `i < j`. -/
def toPairs {n : ℕ} (f : Fin n → Fin n → k) : Pairs n → k := fun p => f p.1.1 p.1.2

/-- The skew tensor with given values on pairs `i < j`. -/
def ofPairs {n : ℕ} (g : Pairs n → k) : Fin n → Fin n → k :=
  fun i j => if h : i < j then g ⟨(i, j), h⟩ else if h' : j < i then -g ⟨(j, i), h'⟩ else 0

theorem ofPairs_skew {n : ℕ} (g : Pairs n → k) : IsSkew (ofPairs g) := fun i j => by
  rcases lt_trichotomy i j with h | rfl | h
  · simp [ofPairs, h, not_lt_of_gt h]
  · simp [ofPairs]
  · simp [ofPairs, h, not_lt_of_gt h]

theorem toPairs_ofPairs {n : ℕ} (g : Pairs n → k) : toPairs (ofPairs g) = g := by
  funext p; simp [toPairs, ofPairs, p.2]

theorem ofPairs_toPairs [IsDomain k] [CharZero k] {n : ℕ} {f : Fin n → Fin n → k}
    (hf : IsSkew f) : ofPairs (toPairs f) = f := by
  funext i j
  rcases lt_trichotomy i j with h | rfl | h
  · simp [ofPairs, toPairs, h]
  · simp [ofPairs, diag_zero hf i]
  · simp [ofPairs, toPairs, h, not_lt_of_gt h, hf j i]

theorem toPairs_add {n : ℕ} (f g : Fin n → Fin n → k) :
    toPairs (f + g) = toPairs f + toPairs g := rfl

theorem toPairs_smul {n : ℕ} (c : k) (f : Fin n → Fin n → k) :
    toPairs (c • f) = c • toPairs f := rfl

theorem card_pairs_10 : Fintype.card (Pairs 10) = 45 := by decide

theorem card_pairs_9 : Fintype.card (Pairs 9) = 36 := by decide

def stdRestrict {m : ℕ} (v : Fin (m + 1) → k) : Fin m → k := fun i => v i.castSucc

/-- `k^m ≅ V_std ⊂ k^{m+1}`: append minus the sum. -/
def stdExtend {m : ℕ} (u : Fin m → k) : Fin (m + 1) → k :=
  Fin.lastCases (motive := fun _ => k) (-∑ i, u i) u

theorem stdExtend_mem {m : ℕ} (u : Fin m → k) : InStd (stdExtend u) := by
  simp [InStd, stdExtend, Fin.sum_univ_castSucc]

theorem stdRestrict_extend {m : ℕ} (u : Fin m → k) : stdRestrict (stdExtend u) = u := by
  funext i; simp [stdRestrict, stdExtend]

theorem stdExtend_restrict {m : ℕ} {v : Fin (m + 1) → k} (hv : InStd v) :
    stdExtend (stdRestrict v) = v := by
  have hv' : ∑ i, v i = 0 := hv
  rw [Fin.sum_univ_castSucc] at hv'
  funext i
  induction i using Fin.lastCases with
  | last => simp [stdExtend, stdRestrict]; linear_combination -hv'
  | cast i => simp [stdExtend, stdRestrict]

def lamRestrict {m : ℕ} (f : Fin (m + 1) → Fin (m + 1) → k) : Fin m → Fin m → k :=
  fun i j => f i.castSucc j.castSucc

/-- Skew tensors on `Fin m` `≅ Λ²V_std` on `Fin (m+1)`: fill the last row and column so
that rows sum to zero. -/
def lamExtend {m : ℕ} (g : Fin m → Fin m → k) : Fin (m + 1) → Fin (m + 1) → k :=
  fun i j => Fin.lastCases (motive := fun _ => k)
    (Fin.lastCases (motive := fun _ => k) 0 (fun j' => ∑ l, g j' l) j)
    (fun i' => Fin.lastCases (motive := fun _ => k) (-∑ l, g i' l) (fun j' => g i' j') j) i

theorem lamExtend_mem [IsDomain k] [CharZero k] {m : ℕ} {g : Fin m → Fin m → k}
    (hg : IsSkew g) : InLam2Std (lamExtend g) := by
  refine ⟨fun i j => ?_, fun i => ?_⟩
  · induction i using Fin.lastCases with
    | last =>
      induction j using Fin.lastCases with
      | last => simp [lamExtend]
      | cast j => simp [lamExtend]
    | cast i =>
      induction j using Fin.lastCases with
      | last => simp [lamExtend]
      | cast j => simp [lamExtend, hg i j]
  · rw [Fin.sum_univ_castSucc]
    induction i using Fin.lastCases with
    | last => simp [lamExtend, skew_total_zero hg]
    | cast i => simp [lamExtend]

theorem lamRestrict_skew {m : ℕ} {f : Fin (m + 1) → Fin (m + 1) → k} (hf : IsSkew f) :
    IsSkew (lamRestrict f) := fun _ _ => hf _ _

theorem lamRestrict_extend {m : ℕ} (g : Fin m → Fin m → k) : lamRestrict (lamExtend g) = g := by
  funext i j; simp [lamRestrict, lamExtend]

theorem lamExtend_restrict [IsDomain k] [CharZero k] {m : ℕ} {f : Fin (m + 1) → Fin (m + 1) → k}
    (hf : InLam2Std f) : lamExtend (lamRestrict f) = f := by
  have hrow : ∀ i, ∑ l : Fin m, f i l.castSucc + f i (Fin.last m) = 0 := fun i => by
    rw [← Fin.sum_univ_castSucc]; exact hf.2 i
  funext i j
  induction i using Fin.lastCases with
  | last =>
    induction j using Fin.lastCases with
    | last => simp [lamExtend, diag_zero hf.1]
    | cast j =>
      simp only [lamExtend, lamRestrict, Fin.lastCases_last, Fin.lastCases_castSucc]
      rw [hf.1 (Fin.last m) j.castSucc]; linear_combination hrow j.castSucc
  | cast i =>
    induction j using Fin.lastCases with
    | last =>
      simp only [lamExtend, lamRestrict, Fin.lastCases_last, Fin.lastCases_castSucc]
      linear_combination -hrow i.castSucc
    | cast j => simp [lamExtend, lamRestrict]

end Dim

/-! ## `n = 10` over `ℂ` -/

/-- **`Λ²(ℂ¹⁰)` under `S₁₀`.** (1) Every `f ∈ Λ²(ℂ¹⁰)` is uniquely `grad h + g` with
`h ∈ V_std`, `g ∈ Λ²V_std`; `grad` is `S₁₀`-equivariant and both pieces are `S₁₀`-stable, so
`Λ²(ℂ¹⁰) ≅ V_std ⊕ Λ²V_std` as representations. (2) `V_std` and `Λ²V_std` are irreducible and
nonzero. (3) The action on `Λ²` is the one induced on wedges, and the two spaces are spanned
by wedges. (4) Coordinates: `Λ²(ℂ¹⁰) ≅ ℂ^{45}`, `V_std ≅ ℂ⁹`, `Λ²V_std ≅ ℂ^{36}` (linear
bijections onto functions on index sets of these sizes), so the summands have different
dimensions and are not isomorphic. The partition labels `(9,1)`, `(8,1,1)` are not
formalised. -/
theorem exterior_square_nat_decomposition_S10 :
    (∀ f : Fin 10 → Fin 10 → ℂ, IsSkew f → ∃ h g, InStd h ∧ InLam2Std g ∧ f = grad h + g) ∧
    (∀ (h h' : Fin 10 → ℂ) (g g' : Fin 10 → Fin 10 → ℂ), InStd h → InStd h' →
      InLam2Std g → InLam2Std g' → grad h + g = grad h' + g' → h = h' ∧ g = g') ∧
    (∀ (σ : Equiv.Perm (Fin 10)) (h : Fin 10 → ℂ), grad (act1 σ h) = act σ (grad h)) ∧
    (∀ (σ : Equiv.Perm (Fin 10)) (v w : Fin 10 → ℂ),
      act σ (wedge v w) = wedge (act1 σ v) (act1 σ w)) ∧
    (∀ (σ : Equiv.Perm (Fin 10)) (v : Fin 10 → ℂ), InStd v → InStd (act1 σ v)) ∧
    (∀ (σ : Equiv.Perm (Fin 10)) (f : Fin 10 → Fin 10 → ℂ),
      InLam2Std f → InLam2Std (act σ f)) ∧
    (∀ W : (Fin 10 → ℂ) → Prop, IsSubrep1 W → (∀ v, W v → InStd v) →
      (∃ w, W w ∧ w ≠ 0) → ∀ v, InStd v → W v) ∧
    (∀ W : (Fin 10 → Fin 10 → ℂ) → Prop, IsSubrep W → (∀ f, W f → InLam2Std f) →
      (∃ w, W w ∧ w ≠ 0) → ∀ f, InLam2Std f → W f) ∧
    (InStd (dd (k := ℂ) (0 : Fin 10) 1) ∧ dd (k := ℂ) (0 : Fin 10) 1 ≠ 0) ∧
    (InLam2Std (tri (k := ℂ) (0 : Fin 10) 1 2) ∧ tri (k := ℂ) (0 : Fin 10) 1 2 ≠ 0) ∧
    (∀ v w : Fin 10 → ℂ, InStd v → InStd w → InLam2Std (wedge v w)) ∧
    (∀ f : Fin 10 → Fin 10 → ℂ, InLam2Std f →
      (2 : ℂ) • f = ∑ b, ∑ c, f b c • wedge (dd 0 c) (dd b c)) ∧
    (∀ f : Fin 10 → Fin 10 → ℂ, IsSkew f →
      (2 : ℂ) • f = ∑ x, ∑ y, f x y • wedge (delta x) (delta y)) ∧
    (∀ f : Fin 10 → Fin 10 → ℂ, IsSkew f → ofPairs (toPairs f) = f) ∧
    (∀ g : Pairs 10 → ℂ, IsSkew (ofPairs g) ∧ toPairs (ofPairs g) = g) ∧
    Fintype.card (Pairs 10) = 45 ∧
    (∀ v : Fin 10 → ℂ, InStd v → stdExtend (stdRestrict v) = v) ∧
    (∀ u : Fin 9 → ℂ, InStd (stdExtend u) ∧ stdRestrict (stdExtend u) = u) ∧
    (∀ f : Fin 10 → Fin 10 → ℂ, InLam2Std f →
      ofPairs (toPairs (lamRestrict f)) = lamRestrict f ∧ lamExtend (lamRestrict f) = f) ∧
    (∀ g : Pairs 9 → ℂ, InLam2Std (lamExtend (ofPairs g)) ∧
      toPairs (lamRestrict (lamExtend (ofPairs g))) = g) ∧
    Fintype.card (Pairs 9) = 36 := by
  have hu : ∀ c : ℂ, c ≠ 0 → IsUnit c := fun c hc => hc.isUnit
  refine ⟨fun f hf => decomposition_exists hu hf,
    fun h h' g g' a b c d e => decomposition_unique a b c d e, grad_act1, act_wedge,
    fun σ v hv => std_act hv σ, fun σ f hf => lam2Std_act hf σ,
    fun W hW hle hne => std_irreducible hu hW hle hne,
    fun W hW hle hne => lam2Std_irreducible hu hW hle hne,
    ⟨dd_mem 0 1, fun h => by have := congrFun h 0; simp [dd] at this⟩,
    ⟨tri_mem 0 1 2, fun h => by have := congrFun (congrFun h 0) 1; simp [tri, e] at this⟩,
    fun v w hv hw => wedge_mem hv hw, fun f hf => lam2Std_wedge_expansion hf 0,
    fun f hf => span_e hf, fun f hf => ofPairs_toPairs hf,
    fun g => ⟨ofPairs_skew g, toPairs_ofPairs g⟩, card_pairs_10,
    fun v hv => stdExtend_restrict hv, fun u => ⟨stdExtend_mem u, stdRestrict_extend u⟩,
    fun f hf => ⟨ofPairs_toPairs (lamRestrict_skew hf.1), lamExtend_restrict hf⟩,
    fun g => ⟨lamExtend_mem (ofPairs_skew g), by rw [lamRestrict_extend, toPairs_ofPairs]⟩,
    card_pairs_9⟩

end QOU.MassTheory.ExteriorSquarePerm
