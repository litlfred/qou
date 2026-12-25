/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import MathlibExt.SkewMonomialNoetherian

/-!
# Quantum `2 × 2` matrices are Noetherian

`O_q(M₂)` is the `R`-algebra on `a, b, c, d` with the FRT relations
`ab = q ba`, `ac = q ca`, `bd = q db`, `cd = q dc`, `bc = cb`, `ad = da + (q − q⁻¹) bc`,
for a unit `q` of a commutative ring `R`.

* `mono_span`, `mono_linearIndependent`, `basis`: the **PBW theorem**, the ordered monomials
  `dˡ cᵏ bʲ aⁱ` are an `R`-basis. Spanning uses the left multiplication rules
  (`a_mul_mono`, …); independence uses the representation `rep` on `(Fin 4 →₀ ℕ) →₀ R`, which
  is left multiplication written in that basis.
* `isNoetherianRing`: over a Noetherian `R`, `O_q(M₂)` is **left Noetherian**. Left
  multiplication by `a` is not an exact shift of the basis: `a · dˡcᵏbʲaⁱ` has a second term
  `κ t(l) dˡ⁻¹cᵏ⁺¹bʲ⁺¹aⁱ`, with `κ = q − q⁻¹` and `t(l) = Σ_{u<l} q^{2u}`. That term is lower in
  the lexicographic order in which the `a`-degree dominates, so the filtered skew Hilbert basis
  theorem `SkewMonomial.isNoetherianRing_of_basis_leading` applies.
* `isNoetherianRing_op`: `O_q(M₂)` is **right Noetherian**, because `a ↦ d, b ↦ b, c ↦ c,
  d ↦ a` is an anti-automorphism (`flip`, surjective onto `O_q(M₂)ᵐᵒᵖ`).

This is the classical result that `O_q(M₂)` is an iterated Ore extension of `R`
(Artin–Schelter–Tate 1991, Goodearl–Warfield, *An introduction to noncommutative Noetherian
rings*, 2nd ed., Ch. 2), proved here directly from a PBW basis and leading coefficients.
-/

set_option autoImplicit false

namespace QuantumMatrixTwo

open Finsupp

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- The defining relations of `O_q(M₂)` on `a = 0`, `b = 1`, `c = 2`, `d = 3`. -/
inductive Rel : FreeAlgebra R (Fin 4) → FreeAlgebra R (Fin 4) → Prop
  | ab : Rel (FreeAlgebra.ι R 0 * FreeAlgebra.ι R 1) ((q : R) • (FreeAlgebra.ι R 1 * FreeAlgebra.ι R 0))
  | ac : Rel (FreeAlgebra.ι R 0 * FreeAlgebra.ι R 2) ((q : R) • (FreeAlgebra.ι R 2 * FreeAlgebra.ι R 0))
  | bd : Rel (FreeAlgebra.ι R 1 * FreeAlgebra.ι R 3) ((q : R) • (FreeAlgebra.ι R 3 * FreeAlgebra.ι R 1))
  | cd : Rel (FreeAlgebra.ι R 2 * FreeAlgebra.ι R 3) ((q : R) • (FreeAlgebra.ι R 3 * FreeAlgebra.ι R 2))
  | bc : Rel (FreeAlgebra.ι R 1 * FreeAlgebra.ι R 2) (FreeAlgebra.ι R 2 * FreeAlgebra.ι R 1)
  | ad : Rel (FreeAlgebra.ι R 0 * FreeAlgebra.ι R 3)
      (FreeAlgebra.ι R 3 * FreeAlgebra.ι R 0 +
        ((q : R) - ((q⁻¹ : Rˣ) : R)) • (FreeAlgebra.ι R 1 * FreeAlgebra.ι R 2))

/-- **Quantum `2 × 2` matrices** `O_q(M₂) = R⟨a, b, c, d⟩ / (FRT relations)`. -/
abbrev OqM2 : Type _ := RingQuot (Rel q)

/-- The generators `a, b, c, d = gen q 0, 1, 2, 3`. -/
noncomputable def gen (i : Fin 4) : OqM2 q := RingQuot.mkAlgHom R (Rel q) (FreeAlgebra.ι R i)

/-- `q⁻¹` in `R`. -/
abbrev qi : R := ((q⁻¹ : Rˣ) : R)

theorem q_mul_qi : (q : R) * qi q = 1 := Units.mul_inv q

theorem gen_rel {x y : FreeAlgebra R (Fin 4)} (h : Rel q x y) :
    RingQuot.mkAlgHom R (Rel q) x = RingQuot.mkAlgHom R (Rel q) y :=
  RingQuot.mkAlgHom_rel R h

theorem rel_ab : gen q 0 * gen q 1 = (q : R) • (gen q 1 * gen q 0) := by
  simp only [gen, ← map_mul, ← map_smul, gen_rel q Rel.ab]

theorem rel_ac : gen q 0 * gen q 2 = (q : R) • (gen q 2 * gen q 0) := by
  simp only [gen, ← map_mul, ← map_smul, gen_rel q Rel.ac]

theorem rel_bd : gen q 1 * gen q 3 = (q : R) • (gen q 3 * gen q 1) := by
  simp only [gen, ← map_mul, ← map_smul, gen_rel q Rel.bd]

theorem rel_cd : gen q 2 * gen q 3 = (q : R) • (gen q 3 * gen q 2) := by
  simp only [gen, ← map_mul, ← map_smul, gen_rel q Rel.cd]

theorem rel_bc : gen q 1 * gen q 2 = gen q 2 * gen q 1 := by
  simp only [gen, ← map_mul, gen_rel q Rel.bc]

theorem rel_ad : gen q 0 * gen q 3 =
    gen q 3 * gen q 0 + ((q : R) - qi q) • (gen q 1 * gen q 2) := by
  simp only [gen, ← map_mul, ← map_smul, ← map_add, gen_rel q Rel.ad]

/-! ## Commutation rules -/

section Comm

variable {A : Type*} [Ring A] [Algebra R A]

theorem comm_pow {x y : A} {c : R} (h : y * x = c • (x * y)) (n : ℕ) :
    y * x ^ n = c ^ n • (x ^ n * y) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, h, mul_smul_comm, smul_smul,
      ← mul_assoc, pow_succ, mul_comm (c ^ n)]

end Comm

local notation "𝔞" => gen q 0
local notation "𝔟" => gen q 1
local notation "𝔠" => gen q 2
local notation "𝔡" => gen q 3

/-- `κ = q − q⁻¹`, the coefficient of `b c` in `a d − d a`. -/
noncomputable abbrev kap : R := (q : R) - qi q

theorem b_mul_c : 𝔟 * 𝔠 = (1 : R) • (𝔠 * 𝔟) := by rw [one_smul, rel_bc]

theorem bc_mul_d : 𝔟 * 𝔠 * 𝔡 = ((q : R) ^ 2) • (𝔡 * (𝔟 * 𝔠)) := by
  rw [mul_assoc, rel_cd, mul_smul_comm, ← mul_assoc, rel_bd, smul_mul_assoc, smul_smul,
    mul_assoc, sq]

/-- `t n = Σ_{u < n} q^{2u}`. -/
noncomputable def t (n : ℕ) : R := ∑ u ∈ Finset.range n, (q : R) ^ (2 * u)

theorem t_zero : t q 0 = 0 := by simp [t]

theorem t_succ (n : ℕ) : t q (n + 1) = 1 + (q : R) ^ 2 * t q n := by
  rw [t, Finset.sum_range_succ', t, Finset.mul_sum, add_comm]
  simp only [mul_zero, pow_zero]
  congr 1
  exact Finset.sum_congr rfl fun u _ => by ring

theorem t_succ' (n : ℕ) : t q (n + 1) = t q n + (q : R) ^ (2 * n) := by
  simp [t, Finset.sum_range_succ]

/-- `a dⁿ⁺¹ = dⁿ⁺¹ a + κ t(n+1) dⁿ b c`. -/
theorem a_mul_d_pow (n : ℕ) :
    𝔞 * 𝔡 ^ (n + 1) = 𝔡 ^ (n + 1) * 𝔞 + (kap q * t q (n + 1)) • (𝔡 ^ n * (𝔟 * 𝔠)) := by
  induction n with
  | zero => simp [t, rel_ad]
  | succ n ih =>
    rw [pow_succ 𝔡 (n + 1), ← mul_assoc, ih, add_mul, smul_mul_assoc, mul_assoc, rel_ad,
      mul_add, mul_smul_comm, ← mul_assoc, mul_assoc (𝔡 ^ n), bc_mul_d, mul_smul_comm,
      ← mul_assoc (𝔡 ^ n), ← pow_succ, ← pow_succ, smul_smul, add_assoc, ← add_smul,
      t_succ q (n + 1)]
    congr 2
    ring

/-! ## Ordered monomials and left multiplication -/

/-- The exponent vector `(i, j, k, l)` of `dˡ cᵏ bʲ aⁱ`: `a = 0`, `b = 1`, `c = 2`, `d = 3`. -/
noncomputable def idx (i j k l : ℕ) : Fin 4 →₀ ℕ := single 0 i + single 1 j + single 2 k + single 3 l

@[simp] theorem idx_apply0 (i j k l : ℕ) : idx i j k l 0 = i := by simp [idx]
@[simp] theorem idx_apply1 (i j k l : ℕ) : idx i j k l 1 = j := by simp [idx]
@[simp] theorem idx_apply2 (i j k l : ℕ) : idx i j k l 2 = k := by simp [idx]
@[simp] theorem idx_apply3 (i j k l : ℕ) : idx i j k l 3 = l := by simp [idx]

theorem idx_ext {m n : Fin 4 →₀ ℕ} (h0 : m 0 = n 0) (h1 : m 1 = n 1) (h2 : m 2 = n 2)
    (h3 : m 3 = n 3) : m = n := by
  ext u; fin_cases u <;> assumption

theorem eq_idx (m : Fin 4 →₀ ℕ) : m = idx (m 0) (m 1) (m 2) (m 3) :=
  idx_ext (by simp) (by simp) (by simp) (by simp)

@[simp] theorem idx_add0 (i j k l : ℕ) : idx i j k l + single 0 1 = idx (i + 1) j k l :=
  idx_ext (by simp) (by simp) (by simp) (by simp)
@[simp] theorem idx_add1 (i j k l : ℕ) : idx i j k l + single 1 1 = idx i (j + 1) k l :=
  idx_ext (by simp) (by simp) (by simp) (by simp)
@[simp] theorem idx_add2 (i j k l : ℕ) : idx i j k l + single 2 1 = idx i j (k + 1) l :=
  idx_ext (by simp) (by simp) (by simp) (by simp)
@[simp] theorem idx_add3 (i j k l : ℕ) : idx i j k l + single 3 1 = idx i j k (l + 1) :=
  idx_ext (by simp) (by simp) (by simp) (by simp)
@[simp] theorem idx_sub3 (i j k l : ℕ) : idx i j k (l + 1) - single 3 1 = idx i j k l :=
  idx_ext (by simp) (by simp) (by simp) (by simp)
@[simp] theorem idx_sub3_zero (i j k : ℕ) : idx i j k 0 - single 3 1 = idx i j k 0 :=
  idx_ext (by simp) (by simp) (by simp) (by simp)

/-- The ordered monomial `dˡ cᵏ bʲ aⁱ` with `(i, j, k, l) = (m 0, m 1, m 2, m 3)`. -/
noncomputable def mono (m : Fin 4 →₀ ℕ) : OqM2 q :=
  𝔡 ^ m 3 * 𝔠 ^ m 2 * 𝔟 ^ m 1 * 𝔞 ^ m 0

theorem mono_idx (i j k l : ℕ) : mono q (idx i j k l) = 𝔡 ^ l * 𝔠 ^ k * 𝔟 ^ j * 𝔞 ^ i := by
  simp [mono]

theorem d_mul_mono (m : Fin 4 →₀ ℕ) : 𝔡 * mono q m = mono q (m + single 3 1) := by
  rw [eq_idx m, idx_add3, mono_idx, mono_idx, pow_succ']
  simp only [mul_assoc]

theorem c_mul_mono (m : Fin 4 →₀ ℕ) : 𝔠 * mono q m = ((q : R) ^ m 3) • mono q (m + single 2 1) := by
  rw [eq_idx m, idx_add2, mono_idx, mono_idx]
  simp only [idx_apply3, ← mul_assoc]
  rw [comm_pow (rel_cd q), smul_mul_assoc, smul_mul_assoc, smul_mul_assoc,
    mul_assoc (𝔡 ^ m 3) 𝔠, ← pow_succ']

theorem b_mul_mono (m : Fin 4 →₀ ℕ) : 𝔟 * mono q m = ((q : R) ^ m 3) • mono q (m + single 1 1) := by
  rw [eq_idx m, idx_add1, mono_idx, mono_idx]
  simp only [idx_apply3, ← mul_assoc]
  rw [comm_pow (rel_bd q), smul_mul_assoc, smul_mul_assoc, smul_mul_assoc,
    mul_assoc (𝔡 ^ m 3) 𝔟, comm_pow (b_mul_c q), one_pow, one_smul, ← mul_assoc,
    mul_assoc _ 𝔟, ← pow_succ']

/-- `a cᵏ bʲ aⁱ = q^{j+k} cᵏ bʲ aⁱ⁺¹`. -/
theorem a_mul_cba (i j k : ℕ) :
    𝔞 * (𝔠 ^ k * 𝔟 ^ j * 𝔞 ^ i) = ((q : R) ^ (j + k)) • (𝔠 ^ k * 𝔟 ^ j * 𝔞 ^ (i + 1)) := by
  rw [← mul_assoc, ← mul_assoc, comm_pow (rel_ac q), smul_mul_assoc, smul_mul_assoc,
    mul_assoc (𝔠 ^ k) 𝔞, comm_pow (rel_ab q), mul_smul_comm, smul_mul_assoc, smul_smul,
    ← mul_assoc, mul_assoc _ 𝔞, ← pow_succ', ← pow_add, add_comm k j]

/-- `b c cᵏ bʲ = cᵏ⁺¹ bʲ⁺¹`. -/
theorem bc_mul_cb (j k : ℕ) : 𝔟 * 𝔠 * (𝔠 ^ k * 𝔟 ^ j) = 𝔠 ^ (k + 1) * 𝔟 ^ (j + 1) := by
  rw [rel_bc, mul_assoc, ← mul_assoc 𝔟, comm_pow (b_mul_c q), one_pow, one_smul, mul_assoc,
    ← pow_succ', ← mul_assoc, ← pow_succ']

/-- **Left multiplication by `a`**: `a · dˡcᵏbʲaⁱ = q^{j+k} dˡcᵏbʲaⁱ⁺¹ + κ t(l) dˡ⁻¹cᵏ⁺¹bʲ⁺¹aⁱ`. -/
theorem a_mul_mono (m : Fin 4 →₀ ℕ) :
    𝔞 * mono q m = ((q : R) ^ (m 1 + m 2)) • mono q (m + single 0 1) +
      (kap q * t q (m 3)) • mono q (m + single 1 1 + single 2 1 - single 3 1) := by
  rw [eq_idx m]
  generalize m 0 = i; generalize m 1 = j; generalize m 2 = k; generalize m 3 = l
  simp only [idx_add0, idx_add1, idx_add2, idx_apply1, idx_apply2, idx_apply3]
  have hcba := a_mul_cba q i j k
  cases l with
  | zero =>
    simp only [idx_sub3_zero, mono_idx, pow_zero, one_mul, t_zero, mul_zero, zero_smul, add_zero]
    simpa only [mul_assoc] using hcba
  | succ n =>
    simp only [idx_sub3, mono_idx]
    have h1 : 𝔞 * (𝔡 ^ (n + 1) * 𝔠 ^ k * 𝔟 ^ j * 𝔞 ^ i) =
        𝔞 * 𝔡 ^ (n + 1) * (𝔠 ^ k * 𝔟 ^ j * 𝔞 ^ i) := by simp only [mul_assoc]
    rw [h1, a_mul_d_pow, add_mul, smul_mul_assoc, mul_assoc, hcba, mul_smul_comm]
    congr 1
    · simp only [mul_assoc]
    · congr 1
      rw [show 𝔡 ^ n * (𝔟 * 𝔠) * (𝔠 ^ k * 𝔟 ^ j * 𝔞 ^ i) =
          𝔡 ^ n * (𝔟 * 𝔠 * (𝔠 ^ k * 𝔟 ^ j)) * 𝔞 ^ i by simp only [mul_assoc], bc_mul_cb]
      simp only [mul_assoc]

/-! ## Spanning -/

theorem mul_mem_span (z w : OqM2 q) (hw : w ∈ Submodule.span R (Set.range (mono q))) :
    z * w ∈ Submodule.span R (Set.range (mono q)) := by
  obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel q) z
  induction f using FreeAlgebra.induction generalizing w with
  | grade0 r =>
    rw [AlgHom.commutes, ← Algebra.smul_def]
    exact Submodule.smul_mem _ r hw
  | grade1 i =>
    change gen q i * w ∈ _
    induction hw using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨m, rfl⟩ := hx
      fin_cases i
      · show 𝔞 * mono q m ∈ _
        rw [a_mul_mono]
        exact Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩))
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩))
      · show 𝔟 * mono q m ∈ _
        rw [b_mul_mono]
        exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩)
      · show 𝔠 * mono q m ∈ _
        rw [c_mul_mono]
        exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨_, rfl⟩)
      · show 𝔡 * mono q m ∈ _
        rw [d_mul_mono]
        exact Submodule.subset_span ⟨_, rfl⟩
    | zero => simp
    | add x y _ _ hx hy => rw [mul_add]; exact Submodule.add_mem _ hx hy
    | smul r x _ hx => rw [mul_smul_comm]; exact Submodule.smul_mem _ r hx
  | mul a b ha hb =>
    rw [map_mul, mul_assoc]
    exact ha _ (hb _ hw)
  | add a b ha hb =>
    rw [map_add, add_mul]
    exact Submodule.add_mem _ (ha _ hw) (hb _ hw)

theorem mono_zero : mono q 0 = 1 := by simp [mono]

theorem mono_span : ⊤ ≤ Submodule.span R (Set.range (mono q)) := by
  intro z _
  have h1 : (1 : OqM2 q) ∈ Submodule.span R (Set.range (mono q)) :=
    Submodule.subset_span ⟨0, mono_zero q⟩
  simpa using mul_mem_span q z 1 h1

/-! ## The representation on `(Fin 4 →₀ ℕ) →₀ R` -/

/-- `a e(i,j,k,l) = q^{j+k} e(i+1,j,k,l) + κ t(l) e(i,j+1,k+1,l-1)`. -/
noncomputable def opA : Module.End R ((Fin 4 →₀ ℕ) →₀ R) :=
  linearCombination R fun m => single (idx (m 0 + 1) (m 1) (m 2) (m 3)) ((q : R) ^ (m 1 + m 2)) +
    single (idx (m 0) (m 1 + 1) (m 2 + 1) (m 3 - 1)) (kap q * t q (m 3))

/-- `b e(i,j,k,l) = qˡ e(i,j+1,k,l)`. -/
noncomputable def opB : Module.End R ((Fin 4 →₀ ℕ) →₀ R) :=
  linearCombination R fun m => single (idx (m 0) (m 1 + 1) (m 2) (m 3)) ((q : R) ^ m 3)

/-- `c e(i,j,k,l) = qˡ e(i,j,k+1,l)`. -/
noncomputable def opC : Module.End R ((Fin 4 →₀ ℕ) →₀ R) :=
  linearCombination R fun m => single (idx (m 0) (m 1) (m 2 + 1) (m 3)) ((q : R) ^ m 3)

/-- `d e(i,j,k,l) = e(i,j,k,l+1)`. -/
noncomputable def opD : Module.End R ((Fin 4 →₀ ℕ) →₀ R) :=
  linearCombination R fun m => single (idx (m 0) (m 1) (m 2) (m 3 + 1)) (1 : R)

theorem opA_single (i j k l : ℕ) (r : R) : opA q (single (idx i j k l) r) =
    single (idx (i + 1) j k l) (r * (q : R) ^ (j + k)) +
      single (idx i (j + 1) (k + 1) (l - 1)) (r * (kap q * t q l)) := by
  simp [opA, smul_single, smul_add]

theorem opB_single (i j k l : ℕ) (r : R) :
    opB q (single (idx i j k l) r) = single (idx i (j + 1) k l) (r * (q : R) ^ l) := by
  simp [opB, smul_single]

theorem opC_single (i j k l : ℕ) (r : R) :
    opC q (single (idx i j k l) r) = single (idx i j (k + 1) l) (r * (q : R) ^ l) := by
  simp [opC, smul_single]

theorem opD_single (i j k l : ℕ) (r : R) :
    opD (R := R) (single (idx i j k l) r) = single (idx i j k (l + 1)) r := by
  simp [opD, smul_single]

theorem lhom_ext_idx {φ ψ : Module.End R ((Fin 4 →₀ ℕ) →₀ R)}
    (h : ∀ i j k l (r : R), φ (single (idx i j k l) r) = ψ (single (idx i j k l) r)) : φ = ψ := by
  apply Finsupp.lhom_ext
  intro m r
  rw [eq_idx m]
  exact h _ _ _ _ r

theorem rep_ab : opA q * opB q = (q : R) • (opB q * opA q) := by
  refine lhom_ext_idx fun i j k l r => ?_
  cases l with
  | zero =>
    simp [opA_single, opB_single, t_zero, smul_single]
    ring_nf
  | succ n =>
    simp only [Module.End.mul_apply, LinearMap.smul_apply, opA_single, opB_single, map_add,
      smul_add, smul_single, smul_eq_mul, Nat.add_sub_cancel]
    congr 1 <;> congr 1 <;> ring

theorem rep_ac : opA q * opC q = (q : R) • (opC q * opA q) := by
  refine lhom_ext_idx fun i j k l r => ?_
  cases l with
  | zero =>
    simp [opA_single, opC_single, t_zero, smul_single]
    ring_nf
  | succ n =>
    simp only [Module.End.mul_apply, LinearMap.smul_apply, opA_single, opC_single, map_add,
      smul_add, smul_single, smul_eq_mul, Nat.add_sub_cancel]
    congr 1 <;> congr 1 <;> ring

theorem rep_bd : opB q * opD = (q : R) • (opD * opB q) := by
  refine lhom_ext_idx fun i j k l r => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, opB_single, opD_single, smul_single,
    smul_eq_mul]
  congr 1; ring

theorem rep_cd : opC q * opD = (q : R) • (opD * opC q) := by
  refine lhom_ext_idx fun i j k l r => ?_
  simp only [Module.End.mul_apply, LinearMap.smul_apply, opC_single, opD_single, smul_single,
    smul_eq_mul]
  congr 1; ring

theorem rep_bc : opB q * opC q = opC q * opB q := by
  refine lhom_ext_idx fun i j k l r => ?_
  simp only [Module.End.mul_apply, opB_single, opC_single]

theorem rep_ad : opA q * opD = opD * opA q + kap q • (opB q * opC q) := by
  refine lhom_ext_idx fun i j k l r => ?_
  cases l with
  | zero =>
    simp [opA_single, opB_single, opC_single, opD_single, t_zero, smul_single, t_succ']
    ring
  | succ n =>
    simp only [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, opA_single,
      opB_single, opC_single, opD_single, map_add, smul_single, smul_eq_mul, Nat.add_sub_cancel,
      add_assoc, ← single_add]
    congr 2
    rw [show n + (1 + 1) = n + 1 + 1 by rfl, t_succ' q (n + 1)]
    ring

/-- `O_q(M₂)` acting on `(Fin 4 →₀ ℕ) →₀ R`. -/
noncomputable def rep : OqM2 q →ₐ[R] Module.End R ((Fin 4 →₀ ℕ) →₀ R) :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R ![opA q, opB q, opC q, opD], by
    rintro _ _ ⟨⟩ <;>
      simp only [map_mul, map_smul, map_add, FreeAlgebra.lift_ι_apply, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons,
        Matrix.tail_cons]
    · exact rep_ab q
    · exact rep_ac q
    · exact rep_bd q
    · exact rep_cd q
    · exact rep_bc q
    · exact rep_ad q⟩

theorem rep_gen (i : Fin 4) : rep q (gen q i) = ![opA q, opB q, opC q, opD] i := by
  simp [rep, gen, RingQuot.liftAlgHom_mkAlgHom_apply]

theorem idx_zero : idx 0 0 0 0 = 0 := by simp [idx]

theorem opA_pow (i : ℕ) : (opA q ^ i) (single (idx 0 0 0 0) 1) = single (idx i 0 0 0) (1 : R) := by
  induction i with
  | zero => simp
  | succ i ih => rw [pow_succ', Module.End.mul_apply, ih, opA_single]; simp [t_zero]

theorem opB_pow (i j : ℕ) :
    (opB q ^ j) (single (idx i 0 0 0) 1) = single (idx i j 0 0) (1 : R) := by
  induction j with
  | zero => simp
  | succ j ih => rw [pow_succ', Module.End.mul_apply, ih, opB_single]; simp

theorem opC_pow (i j k : ℕ) :
    (opC q ^ k) (single (idx i j 0 0) 1) = single (idx i j k 0) (1 : R) := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ', Module.End.mul_apply, ih, opC_single]; simp

theorem opD_pow (i j k l : ℕ) :
    (opD ^ l) (single (idx i j k 0) 1) = single (idx i j k l) (1 : R) := by
  induction l with
  | zero => simp
  | succ l ih => rw [pow_succ', Module.End.mul_apply, ih, opD_single]

/-- `dˡcᵏbʲaⁱ · e(0) = e(i, j, k, l)`. -/
theorem rep_mono_origin (m : Fin 4 →₀ ℕ) :
    rep q (mono q m) (single 0 1) = single m (1 : R) := by
  rw [eq_idx m, mono_idx, ← idx_zero]
  have h0 := rep_gen q 0; have h1 := rep_gen q 1; have h2 := rep_gen q 2; have h3 := rep_gen q 3
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] at h0 h1 h2 h3
  simp only [map_mul, map_pow, h0, h1, h2, h3, Module.End.mul_apply, opA_pow, opB_pow, opC_pow,
    opD_pow]

/-! ## The PBW basis -/

theorem mono_linearIndependent : LinearIndependent R (mono q) := by
  let L : OqM2 q →ₗ[R] ((Fin 4 →₀ ℕ) →₀ R) :=
    (LinearMap.applyₗ (single 0 (1 : R))).comp (rep q).toLinearMap
  have h : L ∘ mono q = fun m => single m (1 : R) := by
    funext m; simp [L, rep_mono_origin]
  apply LinearIndependent.of_comp L
  rw [h]
  exact (Finsupp.basisSingleOne).linearIndependent

/-- **PBW theorem for `O_q(M₂)`.** The ordered monomials `dˡ cᵏ bʲ aⁱ` are an `R`-basis. -/
noncomputable def basis : Module.Basis (Fin 4 →₀ ℕ) R (OqM2 q) :=
  Module.Basis.mk (mono_linearIndependent q) (mono_span q)

theorem basis_apply (m : Fin 4 →₀ ℕ) : basis q m = mono q m := by
  simp [basis]

/-! ## Noetherian -/

/-- The leading coefficient of `xᵢ · dˡcᵏbʲaⁱ` at `m + eᵢ`. -/
def lead (i : Fin 4) (m : Fin 4 →₀ ℕ) : Rˣ :=
  ![q ^ (m 1 + m 2), q ^ m 3, q ^ m 3, 1] i

theorem lex_lower (m : Fin 4 →₀ ℕ) :
    (MonomialOrder.lex).toSyn (m + single 1 1 + single 2 1 - single 3 1) <
      (MonomialOrder.lex).toSyn (m + single 0 1) := by
  rw [MonomialOrder.lex_lt_iff, Finsupp.lex_lt_iff]
  exact ⟨0, fun j hj => absurd hj (Fin.not_lt_zero j), by simp⟩

theorem lower_ne (m : Fin 4 →₀ ℕ) :
    m + single 1 1 + single 2 1 - single 3 1 ≠ m + single 0 1 := fun h =>
  lt_irrefl _ (h ▸ lex_lower m)

theorem hx_lead (i : Fin 4) (m : Fin 4 →₀ ℕ) :
    (basis q).repr (gen q i * basis q m) (m + single i 1) = lead q i m ∧
      SkewMonomial.VanishAbove MonomialOrder.lex ((basis q).repr (gen q i * basis q m))
        (m + single i 1) := by
  rw [basis_apply]
  fin_cases i
  · show (basis q).repr (𝔞 * mono q m) _ = _ ∧ _
    have e : (basis q).repr (𝔞 * mono q m) =
        single (m + single 0 1) ((q : R) ^ (m 1 + m 2)) +
          single (m + single 1 1 + single 2 1 - single 3 1) (kap q * t q (m 3)) := by
      rw [a_mul_mono, ← basis_apply, ← basis_apply]
      simp only [map_add, map_smul, Module.Basis.repr_self, smul_single, smul_eq_mul, mul_one]
    rw [e]
    refine ⟨?_, fun n hn => ?_⟩
    · simp [lead, Finsupp.single_eq_of_ne (lower_ne m).symm]
    · have h1 : n ≠ m + single 0 1 := fun h => lt_irrefl _ (h ▸ hn)
      have h2 : n ≠ m + single 1 1 + single 2 1 - single 3 1 := fun h =>
        lt_asymm (h ▸ lex_lower m) hn
      change (basis q).repr (𝔞 * mono q m) n = 0
      rw [e, Finsupp.add_apply, Finsupp.single_eq_of_ne h1, Finsupp.single_eq_of_ne h2, add_zero]
  · refine SkewMonomial.repr_of_exact _ _ ?_
    show 𝔟 * mono q m = _
    rw [b_mul_mono, basis_apply]; simp [lead]
  · refine SkewMonomial.repr_of_exact _ _ ?_
    show 𝔠 * mono q m = _
    rw [c_mul_mono, basis_apply]; simp [lead]
  · refine SkewMonomial.repr_of_exact _ _ ?_
    show 𝔡 * mono q m = _
    rw [d_mul_mono, basis_apply]; simp [lead]

/-- **`O_q(M₂)` is left Noetherian** over any Noetherian commutative ring, for a unit `q`. -/
theorem isNoetherianRing [IsNoetherianRing R] : IsNoetherianRing (OqM2 q) :=
  SkewMonomial.isNoetherianRing_of_basis_leading MonomialOrder.lex (basis q) (gen q) (lead q)
    (hx_lead q)

/-! ## Right Noetherian, via the anti-automorphism `a ↔ d` -/

/-- The anti-automorphism `a ↦ d, b ↦ b, c ↦ c, d ↦ a`, as an algebra map into `O_q(M₂)ᵐᵒᵖ`. -/
noncomputable def flip : OqM2 q →ₐ[R] (OqM2 q)ᵐᵒᵖ :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R
    ![MulOpposite.op 𝔡, MulOpposite.op 𝔟, MulOpposite.op 𝔠, MulOpposite.op 𝔞], by
    rintro _ _ ⟨⟩ <;>
      simp only [map_mul, map_smul, map_add, FreeAlgebra.lift_ι_apply, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons,
        Matrix.tail_cons, ← MulOpposite.op_mul, ← MulOpposite.op_smul, ← MulOpposite.op_add]
    · rw [rel_bd]
    · rw [rel_cd]
    · rw [rel_ab]
    · rw [rel_ac]
    · rw [rel_bc]
    · rw [rel_ad, rel_bc]⟩

theorem flip_gen (i : Fin 4) :
    flip q (gen q i) = MulOpposite.op (gen q (![3, 1, 2, 0] i)) := by
  fin_cases i <;> simp [flip, gen, RingQuot.liftAlgHom_mkAlgHom_apply]

theorem flip_surjective : Function.Surjective (flip q) := by
  intro z
  obtain ⟨f, hf⟩ := RingQuot.mkAlgHom_surjective R (Rel q) z.unop
  rw [← MulOpposite.op_unop z, ← hf]
  clear hf z
  induction f using FreeAlgebra.induction with
  | grade0 r => exact ⟨algebraMap R _ r, by simp [AlgHom.commutes]⟩
  | grade1 i =>
    refine ⟨gen q (![3, 1, 2, 0] i), ?_⟩
    rw [flip_gen]
    fin_cases i <;> rfl
  | mul x y hx hy =>
    obtain ⟨x', hx'⟩ := hx
    obtain ⟨y', hy'⟩ := hy
    exact ⟨y' * x', by rw [map_mul, hx', hy', map_mul, MulOpposite.op_mul]⟩
  | add x y hx hy =>
    obtain ⟨x', hx'⟩ := hx
    obtain ⟨y', hy'⟩ := hy
    exact ⟨x' + y', by rw [map_add, hx', hy', map_add, MulOpposite.op_add]⟩

/-- **`O_q(M₂)` is right Noetherian**: `O_q(M₂)ᵐᵒᵖ` is (left) Noetherian. -/
theorem isNoetherianRing_op [IsNoetherianRing R] : IsNoetherianRing (OqM2 q)ᵐᵒᵖ := by
  haveI := isNoetherianRing q
  exact isNoetherianRing_of_surjective _ _ (flip q).toRingHom (flip_surjective q)

end QuantumMatrixTwo
