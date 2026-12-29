import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Map
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic.Module
import Mathlib.Tactic.FinCases

/-!
# `sl₂`-modules over a commutative ring: the modules `V(n)` and their tensor products

An `sl₂`-module structure on an `R`-module `M` is a triple of endomorphisms `e, f, h` with

    [e, f] = h,     [h, e] = 2 e,     [h, f] = −2 f .

This file works over an arbitrary commutative ring `R` (ring-first) and builds:

* `Sl2Mod.V n`, the standard module of highest weight `n` on `Fin (n+1) → R`, in its integral
  (Kostant) form: with `v i` the `i`-th coordinate vector,

      h v_i = (n − 2i) v_i,   f v_i = (i+1) v_{i+1},   e v_i = (n − i + 1) v_{i−1};

  over `ℂ` this is the irreducible representation of `sl₂ ℂ` of dimension `n+1`, i.e. the spin
  `j = n/2` representation `V_j` of `SU(2)` [fulton-harris1991, Lecture 11, §11.1];
* the tensor product `ρ.tensor σ` (with `X ↦ X ⊗ 1 + 1 ⊗ X`) and the direct sum `ρ.prod σ`;
* `Sl2Mod.Intertwines`, the `sl₂`-module maps.

The symmetric and alternating squares are taken inside `M ⊗ M` as the `+1` and `−1` eigenspaces
of the swap `x ⊗ y ↦ y ⊗ x`, which commutes with the action (`Sl2Mod.tensor_comm_intertwines`).
When `2` is a unit these are the usual `Sym² M` and `Λ² M`.

No `Field`, no matrices, no division: the results that need `1/2` or `1/3` state the
integral identity (`Φ ∘ Ψ = 12 • id`) and take the unit hypothesis only at the end.

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V (the modules `V(n)` of `U(sl(2))`)
-/

namespace Sl2Mod

open TensorProduct

variable {R : Type*} [CommRing R]

/-- An `sl₂`-module structure on `M`: endomorphisms `e, f, h` with `[e,f] = h`, `[h,e] = 2e`,
`[h,f] = −2f`. -/
structure Rep (R : Type*) [CommRing R] (M : Type*) [AddCommGroup M] [Module R M] where
  /-- The raising operator. -/
  e : Module.End R M
  /-- The lowering operator. -/
  f : Module.End R M
  /-- The weight operator. -/
  h : Module.End R M
  ef : e * f - f * e = h
  he : h * e - e * h = (2 : R) • e
  hf : h * f - f * h = -((2 : R) • f)

variable {M N P : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
  [AddCommGroup P] [Module R P]

/-- A linear map intertwines two `sl₂`-module structures when it commutes with `e`, `f`, `h`. -/
structure Intertwines (ρ : Rep R M) (σ : Rep R N) (φ : M →ₗ[R] N) : Prop where
  e : φ ∘ₗ ρ.e = σ.e ∘ₗ φ
  f : φ ∘ₗ ρ.f = σ.f ∘ₗ φ
  h : φ ∘ₗ ρ.h = σ.h ∘ₗ φ

namespace Rep

lemma ef_apply (ρ : Rep R M) (x : M) : ρ.e (ρ.f x) = ρ.h x + ρ.f (ρ.e x) := by
  have := congrArg (fun T : Module.End R M => T x) ρ.ef
  simp only [LinearMap.sub_apply, Module.End.mul_apply] at this
  rw [← this]; abel

lemma he_apply (ρ : Rep R M) (x : M) : ρ.h (ρ.e x) = (2 : R) • ρ.e x + ρ.e (ρ.h x) := by
  have := congrArg (fun T : Module.End R M => T x) ρ.he
  simp only [LinearMap.sub_apply, Module.End.mul_apply, LinearMap.smul_apply] at this
  rw [← this]; abel

lemma hf_apply (ρ : Rep R M) (x : M) : ρ.h (ρ.f x) = -((2 : R) • ρ.f x) + ρ.f (ρ.h x) := by
  have := congrArg (fun T : Module.End R M => T x) ρ.hf
  simp only [LinearMap.sub_apply, Module.End.mul_apply, LinearMap.smul_apply,
    LinearMap.neg_apply] at this
  rw [← this]; abel

/-- Rebuild a structure from the three relations on vectors. -/
def ofApply (e f h : Module.End R M) (ef : ∀ x, e (f x) - f (e x) = h x)
    (he : ∀ x, h (e x) - e (h x) = (2 : R) • e x)
    (hf : ∀ x, h (f x) - f (h x) = -((2 : R) • f x)) : Rep R M where
  e := e
  f := f
  h := h
  ef := LinearMap.ext ef
  he := LinearMap.ext he
  hf := LinearMap.ext hf

/-- The tensor product of two `sl₂`-modules: `X` acts as `X ⊗ 1 + 1 ⊗ X`. -/
noncomputable def tensor (ρ : Rep R M) (σ : Rep R N) : Rep R (M ⊗[R] N) :=
  ofApply (ρ.e.rTensor N + σ.e.lTensor M) (ρ.f.rTensor N + σ.f.lTensor M)
    (ρ.h.rTensor N + σ.h.lTensor M)
    (by
      intro t
      induction t using TensorProduct.induction_on with
      | zero => simp
      | tmul x y =>
        simp only [LinearMap.add_apply, LinearMap.rTensor_tmul, LinearMap.lTensor_tmul,
          map_add]
        rw [ρ.ef_apply, σ.ef_apply]
        simp only [add_tmul, tmul_add]
        abel
      | add a b ha hb => simp only [map_add] at ha hb ⊢; rw [← ha, ← hb]; abel)
    (by
      intro t
      induction t using TensorProduct.induction_on with
      | zero => simp
      | tmul x y =>
        simp only [LinearMap.add_apply, LinearMap.rTensor_tmul, LinearMap.lTensor_tmul,
          map_add]
        rw [ρ.he_apply, σ.he_apply]
        simp only [add_tmul, tmul_add, smul_tmul', tmul_smul, smul_add]
        abel
      | add a b ha hb => simp only [map_add, smul_add] at ha hb ⊢; rw [← ha, ← hb]; abel)
    (by
      intro t
      induction t using TensorProduct.induction_on with
      | zero => simp
      | tmul x y =>
        simp only [LinearMap.add_apply, LinearMap.rTensor_tmul, LinearMap.lTensor_tmul,
          map_add]
        rw [ρ.hf_apply, σ.hf_apply]
        simp only [add_tmul, tmul_add, smul_tmul', tmul_smul, smul_add, neg_tmul, tmul_neg,
          neg_add]
        abel
      | add a b ha hb => simp only [map_add, smul_add, neg_add] at ha hb ⊢; rw [← ha, ← hb]; abel)

/-- The direct sum of two `sl₂`-modules. -/
def prod (ρ : Rep R M) (σ : Rep R N) : Rep R (M × N) :=
  ofApply (ρ.e.prodMap σ.e) (ρ.f.prodMap σ.f) (ρ.h.prodMap σ.h)
    (fun x => by
      ext <;> simp [LinearMap.prodMap_apply, ρ.ef_apply, σ.ef_apply])
    (fun x => by
      ext <;> simp [LinearMap.prodMap_apply, ρ.he_apply, σ.he_apply])
    (fun x => by
      ext <;> simp [LinearMap.prodMap_apply, ρ.hf_apply, σ.hf_apply])

end Rep

/-! ### The standard modules `V(n)` -/

/-- The weight operator of `V(n)`: `(h v)_i = (n − 2i) v_i`. -/
def hV (n : ℕ) : Module.End R (Fin (n + 1) → R) :=
  LinearMap.pi fun i => ((n : R) - 2 * (i.val : R)) • LinearMap.proj i

/-- The lowering operator of `V(n)`: `(f v)_i = i · v_{i−1}`, so `f v_i = (i+1) v_{i+1}`. -/
def fV (n : ℕ) : Module.End R (Fin (n + 1) → R) :=
  LinearMap.pi fun i =>
    if hi : 0 < i.val then (i.val : R) • LinearMap.proj ⟨i.val - 1, by omega⟩ else 0

/-- The raising operator of `V(n)`: `(e v)_i = (n − i) · v_{i+1}`, so `e v_i = (n − i + 1) v_{i−1}`. -/
def eV (n : ℕ) : Module.End R (Fin (n + 1) → R) :=
  LinearMap.pi fun i =>
    if hi : i.val < n then ((n : R) - i.val) • LinearMap.proj ⟨i.val + 1, by omega⟩ else 0

lemma hV_apply (n : ℕ) (v : Fin (n + 1) → R) (i : Fin (n + 1)) :
    hV n v i = ((n : R) - 2 * i.val) * v i := by
  simp [hV]

lemma fV_apply (n : ℕ) (v : Fin (n + 1) → R) (i : Fin (n + 1)) :
    fV n v i = if hi : 0 < i.val then (i.val : R) * v ⟨i.val - 1, by omega⟩ else 0 := by
  simp only [fV, LinearMap.pi_apply]; split_ifs <;> simp

lemma eV_apply (n : ℕ) (v : Fin (n + 1) → R) (i : Fin (n + 1)) :
    eV n v i = if hi : i.val < n then ((n : R) - i.val) * v ⟨i.val + 1, by omega⟩ else 0 := by
  unfold eV; split_ifs <;> simp [*]

/-- The standard `sl₂`-module `V(n)` of highest weight `n`, on `Fin (n+1) → R`. -/
def V (n : ℕ) : Rep R (Fin (n + 1) → R) :=
  Rep.ofApply (eV n) (fV n) (hV n)
    (fun v => by
      funext i
      simp only [Pi.sub_apply, eV_apply, fV_apply, hV_apply]
      rcases i with ⟨i, hi⟩
      by_cases h1 : i < n <;> by_cases h0 : 0 < i <;> simp only [h1, h0, dif_pos, dif_neg,
        not_false_eq_true]
      · simp only [show i + 1 - 1 = i from rfl, Nat.sub_add_cancel h0, Nat.cast_add,
          Nat.cast_one, Nat.cast_sub (Nat.one_le_of_lt h0), show (0 : ℕ) < i + 1 by omega,
          dif_pos, show i - 1 < n by omega]
        ring
      · have : i = 0 := by omega
        subst this; simp
      · have : i = n := by omega
        subst this
        simp only [show i - 1 < i by omega, dif_pos, Nat.sub_add_cancel h0]
        push_cast [Nat.cast_sub (Nat.one_le_of_lt h0)]
        ring
      · have : i = 0 ∧ n = 0 := by omega
        obtain ⟨rfl, rfl⟩ := this; simp)
    (fun v => by
      funext i
      simp only [Pi.sub_apply, Pi.smul_apply, eV_apply, hV_apply, smul_eq_mul]
      split_ifs <;> push_cast <;> ring)
    (fun v => by
      funext i
      simp only [Pi.sub_apply, Pi.smul_apply, Pi.neg_apply, fV_apply, hV_apply, smul_eq_mul]
      split_ifs with h0
      · push_cast [Nat.cast_sub (Nat.one_le_of_lt h0)]; ring
      · ring)

@[simp] lemma v_e (n : ℕ) : (V (R := R) n).e = eV n := rfl
@[simp] lemma v_f (n : ℕ) : (V (R := R) n).f = fV n := rfl
@[simp] lemma v_h (n : ℕ) : (V (R := R) n).h = hV n := rfl

@[simp] lemma Rep.tensor_e (ρ : Rep R M) (σ : Rep R N) :
    (ρ.tensor σ).e = ρ.e.rTensor N + σ.e.lTensor M := rfl
@[simp] lemma Rep.tensor_f (ρ : Rep R M) (σ : Rep R N) :
    (ρ.tensor σ).f = ρ.f.rTensor N + σ.f.lTensor M := rfl
@[simp] lemma Rep.tensor_h (ρ : Rep R M) (σ : Rep R N) :
    (ρ.tensor σ).h = ρ.h.rTensor N + σ.h.lTensor M := rfl
@[simp] lemma Rep.prod_e (ρ : Rep R M) (σ : Rep R N) : (ρ.prod σ).e = ρ.e.prodMap σ.e := rfl
@[simp] lemma Rep.prod_f (ρ : Rep R M) (σ : Rep R N) : (ρ.prod σ).f = ρ.f.prodMap σ.f := rfl
@[simp] lemma Rep.prod_h (ρ : Rep R M) (σ : Rep R N) : (ρ.prod σ).h = ρ.h.prodMap σ.h := rfl

/-- The swap `x ⊗ y ↦ y ⊗ x` on `M ⊗ M` is a map of `sl₂`-modules. -/
theorem tensor_comm_intertwines (ρ : Rep R M) :
    Intertwines (ρ.tensor ρ) (ρ.tensor ρ) (TensorProduct.comm R M M).toLinearMap := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · apply TensorProduct.ext'
    intro x y
    simp only [LinearMap.comp_apply, Rep.tensor_e, Rep.tensor_f, Rep.tensor_h,
      LinearMap.add_apply, LinearMap.rTensor_tmul, LinearMap.lTensor_tmul, map_add,
      LinearEquiv.coe_coe, TensorProduct.comm_tmul]
    abel

/-! ### The basis vectors and the action tables for `V(0)`, `V(2)`, `V(4)` -/

/-- The `i`-th coordinate vector `v_i` of `V(n)`. -/
def vb (R : Type*) [CommRing R] (n : ℕ) (i : Fin (n + 1)) : Fin (n + 1) → R := Pi.single i 1

@[simp] lemma eV_vb_0_0 : eV (R := R) 0 (vb R 0 0) = 0 := by
  funext j; fin_cases j; norm_num (config := {decide := true}) [vb, eV_apply, Pi.single_apply]

@[simp] lemma fV_vb_0_0 : fV (R := R) 0 (vb R 0 0) = 0 := by
  funext j; fin_cases j; norm_num (config := {decide := true}) [vb, fV_apply, Pi.single_apply]

@[simp] lemma hV_vb_0_0 : hV (R := R) 0 (vb R 0 0) = 0 := by
  funext j; fin_cases j; norm_num (config := {decide := true}) [vb, hV_apply, Pi.single_apply]

@[simp] lemma eV_vb_2_0 : eV (R := R) 2 (vb R 2 0) = 0 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, eV_apply, Pi.single_apply]

@[simp] lemma fV_vb_2_0 : fV (R := R) 2 (vb R 2 0) = vb R 2 1 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, fV_apply, Pi.single_apply]

@[simp] lemma hV_vb_2_0 : hV (R := R) 2 (vb R 2 0) = (2 : R) • vb R 2 0 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, hV_apply, Pi.single_apply]

@[simp] lemma eV_vb_2_1 : eV (R := R) 2 (vb R 2 1) = (2 : R) • vb R 2 0 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, eV_apply, Pi.single_apply]

@[simp] lemma fV_vb_2_1 : fV (R := R) 2 (vb R 2 1) = (2 : R) • vb R 2 2 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, fV_apply, Pi.single_apply]

@[simp] lemma hV_vb_2_1 : hV (R := R) 2 (vb R 2 1) = 0 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, hV_apply, Pi.single_apply]

@[simp] lemma eV_vb_2_2 : eV (R := R) 2 (vb R 2 2) = vb R 2 1 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, eV_apply, Pi.single_apply]

@[simp] lemma fV_vb_2_2 : fV (R := R) 2 (vb R 2 2) = 0 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, fV_apply, Pi.single_apply]

@[simp] lemma hV_vb_2_2 : hV (R := R) 2 (vb R 2 2) = (-2 : R) • vb R 2 2 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, hV_apply, Pi.single_apply]

@[simp] lemma eV_vb_4_0 : eV (R := R) 4 (vb R 4 0) = 0 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, eV_apply, Pi.single_apply]

@[simp] lemma fV_vb_4_0 : fV (R := R) 4 (vb R 4 0) = vb R 4 1 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, fV_apply, Pi.single_apply]

@[simp] lemma hV_vb_4_0 : hV (R := R) 4 (vb R 4 0) = (4 : R) • vb R 4 0 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, hV_apply, Pi.single_apply]

@[simp] lemma eV_vb_4_1 : eV (R := R) 4 (vb R 4 1) = (4 : R) • vb R 4 0 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, eV_apply, Pi.single_apply]

@[simp] lemma fV_vb_4_1 : fV (R := R) 4 (vb R 4 1) = (2 : R) • vb R 4 2 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, fV_apply, Pi.single_apply]

@[simp] lemma hV_vb_4_1 : hV (R := R) 4 (vb R 4 1) = (2 : R) • vb R 4 1 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, hV_apply, Pi.single_apply]

@[simp] lemma eV_vb_4_2 : eV (R := R) 4 (vb R 4 2) = (3 : R) • vb R 4 1 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, eV_apply, Pi.single_apply]

@[simp] lemma fV_vb_4_2 : fV (R := R) 4 (vb R 4 2) = (3 : R) • vb R 4 3 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, fV_apply, Pi.single_apply]

@[simp] lemma hV_vb_4_2 : hV (R := R) 4 (vb R 4 2) = 0 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, hV_apply, Pi.single_apply]

@[simp] lemma eV_vb_4_3 : eV (R := R) 4 (vb R 4 3) = (2 : R) • vb R 4 2 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, eV_apply, Pi.single_apply]

@[simp] lemma fV_vb_4_3 : fV (R := R) 4 (vb R 4 3) = (4 : R) • vb R 4 4 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, fV_apply, Pi.single_apply]

@[simp] lemma hV_vb_4_3 : hV (R := R) 4 (vb R 4 3) = (-2 : R) • vb R 4 3 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, hV_apply, Pi.single_apply]

@[simp] lemma eV_vb_4_4 : eV (R := R) 4 (vb R 4 4) = vb R 4 3 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, eV_apply, Pi.single_apply]

@[simp] lemma fV_vb_4_4 : fV (R := R) 4 (vb R 4 4) = 0 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, fV_apply, Pi.single_apply]

@[simp] lemma hV_vb_4_4 : hV (R := R) 4 (vb R 4 4) = (-4 : R) • vb R 4 4 := by
  funext j; fin_cases j <;> norm_num (config := {decide := true}) [vb, hV_apply, Pi.single_apply]


end Sl2Mod
