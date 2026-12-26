import BraidKnotOctonion.MixedTensor.Bend
import BraidKnotOctonion.QuantumGLCommutantEnd

/-!
# Transposition, and the ideal of `e`

`IsAdj f g`: `f` and `g` are adjoint for the dot product of the coordinates. On the mixed tensor space the raising operators
are adjoint to the lowering operators (`isAdj_mixed`), the braidings and `e = coev ∘ ev` are self-adjoint. So `gen` and the
algebra of the operators that commute with `U_q(gl_d)` are stable under adjoints.

`mul_e_mul_mem`: over a commutative ring, let `q` be a generic unit (`GenericUnits`) and `[d]` a unit. If every operator on `V^{⊗(m+1)} ⊗ W^{⊗n}` that commutes with
`U_q(gl_d)` is in `gen`, then `T e T'` is in `gen` for all operators `T`, `T'` on `V^{⊗(m+1)} ⊗ W^{⊗(n+1)}` that commute
with `U_q(gl_d)`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL
open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

variable {K : Type*} [CommRing K] {d : ℕ} {m n : ℕ} {q qi : K} {A B : Type*} [Fintype A] [Fintype B]

/-- `f` and `g` are adjoint. -/
def IsAdj (f : (A → K) →ₗ[K] (B → K)) (g : (B → K) →ₗ[K] (A → K)) : Prop := ∀ u v, f u ⬝ᵥ v = u ⬝ᵥ g v

theorem IsAdj.symm {f : (A → K) →ₗ[K] (B → K)} {g : (B → K) →ₗ[K] (A → K)} (h : IsAdj f g) : IsAdj g f := fun u v => by
  rw [dotProduct_comm, ← h, dotProduct_comm]

theorem IsAdj.mul {f g f' g' : Module.End K (A → K)} (h : IsAdj f g) (h' : IsAdj f' g') : IsAdj (f * f') (g' * g) :=
  fun u v => by rw [Module.End.mul_apply, h, h', Module.End.mul_apply]

theorem IsAdj.add {f g f' g' : Module.End K (A → K)} (h : IsAdj f g) (h' : IsAdj f' g') : IsAdj (f + f') (g + g') :=
  fun u v => by rw [LinearMap.add_apply, add_dotProduct, h, h', LinearMap.add_apply, dotProduct_add]

theorem isAdj_algebraMap (c : K) : IsAdj (A := A) (algebraMap K (Module.End K (A → K)) c) (algebraMap K _ c) := fun u v => by
  rw [Module.algebraMap_end_apply, Module.algebraMap_end_apply, smul_dotProduct, dotProduct_smul]

theorem IsAdj.unique {f f' : (A → K) →ₗ[K] (B → K)} {g : (B → K) →ₗ[K] (A → K)} (h : IsAdj f g) (h' : IsAdj f' g) : f = f' :=
  LinearMap.ext fun u => dotProduct_eq _ _ fun v => by rw [h, h']

theorem exists_adj (f : (A → K) →ₗ[K] (B → K)) : ∃ g, IsAdj f g := by
  refine ⟨{ toFun := fun v a => f (Pi.basisFun K A a) ⬝ᵥ v
            map_add' := fun v w => funext fun a => dotProduct_add _ _ _
            map_smul' := fun c v => funext fun a => dotProduct_smul _ _ _ }, fun u v => ?_⟩
  change ∑ b, f u b * v b = ∑ a, u a * ∑ b, f (Pi.basisFun K A a) b * v b
  simp only [mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun b _ => ?_
  rw [apply_eq_sum_basis f, sum_mul]
  exact sum_congr rfl fun a _ => by ring

/-! ## The mixed tensor space -/

theorem dot_prod (u v : A × B → K) : u ⬝ᵥ v = ∑ b, (fun a => u (a, b)) ⬝ᵥ fun a => v (a, b) := by
  simp only [dotProduct]; exact Fintype.sum_prod_type_right _

theorem dot_prod' (u v : A × B → K) : u ⬝ᵥ v = ∑ a, (fun b => u (a, b)) ⬝ᵥ fun b => v (a, b) := by
  simp only [dotProduct]; exact Fintype.sum_prod_type _

theorem IsAdj.opV {f g : Module.End K (Tensor K d m)} (h : IsAdj f g) : IsAdj (opV K d m n f) (opV K d m n g) := fun u v => by
  rw [dot_prod, dot_prod]
  exact sum_congr rfl fun b _ => h (fun a => u (a, b)) fun a => v (a, b)

theorem IsAdj.opW {f g : Module.End K (Tensor K d n)} (h : IsAdj f g) : IsAdj (opW K d m n f) (opW K d m n g) := fun u v => by
  rw [dot_prod', dot_prod']
  exact sum_congr rfl fun a _ => h (fun b => u (a, b)) fun b => v (a, b)

theorem IsAdj.cop {X X' : (A → K) →ₗ[K] (A → K)} {Y Y' : (B → K) →ₗ[K] (B → K)} (k : B → K) (h : IsAdj X X') (h' : IsAdj Y Y') :
    IsAdj (cop k X Y) (cop k X' Y') := fun u v => by
  have h1 : ∀ (X : (A → K) →ₗ[K] (A → K)) (Y : (B → K) →ₗ[K] (B → K)) u v, MixedTensor.cop k X Y u ⬝ᵥ v =
      (∑ b, k b * (X (fun a => u (a, b)) ⬝ᵥ fun a => v (a, b))) + ∑ a, Y (fun b => u (a, b)) ⬝ᵥ fun b => v (a, b) := by
    intro X Y u v
    have h2 : MixedTensor.cop k X Y u = (fun p => k p.2 * X (fun a => u (a, p.2)) p.1) + fun p => Y (fun b => u (p.1, b)) p.2 := rfl
    rw [h2, add_dotProduct, dot_prod, dot_prod']
    congr 1
    refine sum_congr rfl fun b _ => ?_
    simp only [dotProduct, mul_sum, mul_assoc]
  rw [h1, dotProduct_comm u, h1]
  congr 1
  · exact sum_congr rfl fun b _ => by rw [h, dotProduct_comm]
  · exact sum_congr rfl fun a _ => by rw [h', dotProduct_comm]

theorem isAdj_mixed (i j : Fin d) : IsAdj ((mixed q qi m n).up i j) ((mixed q qi m n).dn i j) :=
  IsAdj.cop _ (fun u v => (dot_lowerEnd q qi i j u v).symm) fun u v => (dot_raiseEnd qi q i j u v).symm

theorem adj_mem_com {T T' : Module.End K ((Fin m → Fin d) × (Fin n → Fin d) → K)} (h : IsAdj T T')
    (hT : T ∈ com (mixed q qi m n)) : T' ∈ com (mixed q qi m n) := by
  have hD : ∀ h', IsAdj (diag (mixed (d := d) q qi m n) h') (diag (mixed q qi m n) h') := fun h' u v =>
    sum_congr rfl fun a _ => by
      change (mixed q qi m n).wt h' a * u a * v a = u a * ((mixed q qi m n).wt h' a * v a); ring
  have key : ∀ {X X' : Module.End K ((Fin m → Fin d) × (Fin n → Fin d) → K)}, IsAdj X X' → T * X' = X' * T →
      T' * X = X * T' := fun hX hc => by
    have h1 := h.symm.mul hX
    rw [← hc] at h1
    exact h1.unique (hX.mul h.symm)
  exact ⟨fun i j hij => LinearMap.congr_fun (key (isAdj_mixed i j) (LinearMap.ext (hT.dn i j hij))),
    fun i j hij => LinearMap.congr_fun (key (isAdj_mixed i j).symm (LinearMap.ext (hT.up i j hij))),
    fun h' => LinearMap.congr_fun (key (hD h') (LinearMap.ext (hT.wt h')))⟩

theorem isAdj_brd (i : ℕ) : IsAdj (brd (d := d) q qi n i) (brd q qi n i) := fun u v => by
  by_cases hi : i + 1 < n
  · have h1 : ∀ (u : Tensor K d n) c, brd q qi n i u c = jimboDiag q qi (c ⟨i, by omega⟩) (c ⟨i + 1, hi⟩) * u c +
        if c ⟨i, by omega⟩ = c ⟨i + 1, hi⟩ then 0 else u (c ∘ Equiv.swap ⟨i, by omega⟩ ⟨i + 1, hi⟩) := fun u c => by
      change (if h : i + 1 < n then _ else _) = _
      rw [dif_pos hi]
    simp only [dotProduct, h1, add_mul, mul_add, sum_add_distrib]
    congr 1
    · exact sum_congr rfl fun c _ => by ring
    · refine Fintype.sum_equiv (Equiv.arrowCongr (Equiv.swap ⟨i, by omega⟩ ⟨i + 1, hi⟩) (Equiv.refl _)) _ _ fun c => ?_
      have h2 : Equiv.arrowCongr (Equiv.swap ⟨i, by omega⟩ ⟨i + 1, hi⟩) (Equiv.refl (Fin d)) c =
          c ∘ Equiv.swap ⟨i, by omega⟩ ⟨i + 1, hi⟩ := by funext k; simp [Equiv.arrowCongr]
      have h3 : (c ∘ Equiv.swap ⟨i, by omega⟩ ⟨i + 1, hi⟩) ∘ Equiv.swap ⟨i, by omega⟩ ⟨i + 1, hi⟩ = c := by
        funext k; simp
      rw [h2, h3]
      simp only [Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right]
      by_cases h : c ⟨i, by omega⟩ = c ⟨i + 1, hi⟩
      · rw [if_pos h, if_pos h.symm]; ring
      · rw [if_neg h, if_neg (Ne.symm h)]
  · rw [brd_of_not hi]; rfl

theorem isAdj_cup_cap : IsAdj (cup (d := d) q m n) (cap q m n) := fun v u => by
  simp only [dotProduct]
  rw [← (((snocE d m).prodCongr (Fin.consEquiv fun _ : Fin (n + 1) => Fin d)).sum_comp _), Fintype.sum_prod_type,
    Fintype.sum_prod_type, Fintype.sum_prod_type]
  refine sum_congr rfl fun a _ => ?_
  have h1 : ∀ x (p : Fin d × (Fin n → Fin d)), (((snocE d m).prodCongr (Fin.consEquiv fun _ : Fin (n + 1) => Fin d)) ((a, x), p)) =
      (Fin.snoc a x, Fin.cons p.1 p.2) := fun x p => rfl
  simp only [h1, cup_apply, Fintype.sum_prod_type, cap_apply, mul_sum]
  rw [sum_comm]
  rw [sum_comm (s := univ (α := Fin n → Fin d))]
  refine sum_congr rfl fun x _ => ?_
  rw [sum_comm]
  refine sum_congr rfl fun b _ => ?_
  simp only [ite_mul, zero_mul, sum_ite_eq', mem_univ, if_true]
  ring

theorem isAdj_con0 : ∀ m n, IsAdj (con0 K d q m n) (con0 K d q m n)
  | m + 1, n + 1 => fun u v => (isAdj_cup_cap _ _).trans (isAdj_cup_cap.symm _ _)
  | 0, _ => fun u v => by
    exact (zero_dotProduct v).trans (dotProduct_zero u).symm
  | _ + 1, 0 => fun u v => by
    exact (zero_dotProduct v).trans (dotProduct_zero u).symm

theorem adj_mem_gen {b : Module.End K ((Fin m → Fin d) × (Fin n → Fin d) → K)} (hb : b ∈ gen d q qi m n) :
    ∃ b' ∈ gen d q qi m n, IsAdj b b' := by
  induction hb using Algebra.adjoin_induction with
  | mem x hx =>
    refine ⟨x, Algebra.subset_adjoin hx, ?_⟩
    rcases hx with (⟨i, rfl⟩ | ⟨j, rfl⟩) | rfl
    · exact (isAdj_brd i).opV
    · exact (isAdj_brd j).opW
    · exact isAdj_con0 m n
  | algebraMap c => exact ⟨_, Subalgebra.algebraMap_mem _ c, isAdj_algebraMap c⟩
  | add x y _ _ hx hy =>
    obtain ⟨x', hx, hx'⟩ := hx
    obtain ⟨y', hy, hy'⟩ := hy
    exact ⟨_, add_mem hx hy, hx'.add hy'⟩
  | mul x y _ _ hx hy =>
    obtain ⟨x', hx, hx'⟩ := hx
    obtain ⟨y', hy, hy'⟩ := hy
    exact ⟨_, mul_mem hy hx, hx'.mul hy'⟩

section Ideal

variable [NeZero d] (hq : IsUnit q) (hgen : GenericParameter.GenericUnits q) (hqi : q * qi = 1)
  (H : com (mixed (d := d) q qi (m + 1) n) ≤ gen d q qi (m + 1) n)
  {T T' : Module.End K ((Fin (m + 1) → Fin d) × (Fin (n + 1) → Fin d) → K)}

include hq hgen hqi H

theorem mul_e_mem (hT : T ∈ com (mixed q qi (m + 1) (n + 1))) :
    T * con0 K d q (m + 1) (n + 1) ∈ gen d q qi (m + 1) (n + 1) := by
  obtain ⟨b, hb, h⟩ := exists_mul_cup hq hgen hqi H hT
  rw [show T * con0 K d q (m + 1) (n + 1) = b * con0 K d q (m + 1) (n + 1) from LinearMap.ext fun v => h (cap q m n v)]
  exact mul_mem hb con0_mem_gen

theorem e_mul_mem (hT : T ∈ com (mixed q qi (m + 1) (n + 1))) :
    con0 K d q (m + 1) (n + 1) * T ∈ gen d q qi (m + 1) (n + 1) := by
  obtain ⟨S, hS⟩ := exists_adj T
  obtain ⟨b, hb, h⟩ := adj_mem_gen (mul_e_mem hq hgen hqi H (adj_mem_com hS hT))
  rwa [((isAdj_con0 (d := d) (q := q) (m + 1) (n + 1)).mul hS).unique h.symm]

theorem mul_e_mul_mem (hd : IsUnit (∑ k ∈ range d, (q ^ 2) ^ k)) (hT : T ∈ com (mixed q qi (m + 1) (n + 1)))
    (hT' : T' ∈ com (mixed q qi (m + 1) (n + 1))) :
    T * con0 K d q (m + 1) (n + 1) * T' ∈ gen d q qi (m + 1) (n + 1) := by
  have h1 : con0 K d q (m + 1) (n + 1) * con0 K d q (m + 1) (n + 1) =
      (∑ k ∈ range d, (q ^ 2) ^ k) • con0 K d q (m + 1) (n + 1) := LinearMap.ext fun v => by
    change cup q m n (cap q m n (cup q m n (cap q m n v))) = _
    rw [cap_cup, map_smul]; rfl
  have h2 : T * con0 K d q (m + 1) (n + 1) * T' = Ring.inverse (∑ k ∈ range d, (q ^ 2) ^ k) •
      ((T * con0 K d q (m + 1) (n + 1)) * (con0 K d q (m + 1) (n + 1) * T')) := by
    rw [show T * con0 K d q (m + 1) (n + 1) * (con0 K d q (m + 1) (n + 1) * T') =
      T * (con0 K d q (m + 1) (n + 1) * con0 K d q (m + 1) (n + 1)) * T' by simp only [mul_assoc], h1, mul_smul_comm,
      smul_mul_assoc, smul_smul, Ring.inverse_mul_cancel _ hd, one_smul]
  rw [h2]
  exact Subalgebra.smul_mem _ (mul_mem (mul_e_mem hq hgen hqi H hT) (e_mul_mem hq hgen hqi H hT')) _

end Ideal

end QOU.SchurWeyl.MixedTensor
