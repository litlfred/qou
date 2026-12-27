import QOU.MassTheory.rj_canonical_inner_product
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Trace
import Mathlib.Algebra.Algebra.Prod

/-!
# QOU.Archimedean.RossoJonesH4 — Rosso–Jones at `r = 4`, convention D

Part (iii) of [`prop:rj-canonical-inner-product`](../../../knots-particles-confinement/rj-canonical-inner-product.md)
at `r = 4`. Same conventions as `QOU.Archimedean.rj_canonical_inner_product`: Hecke relation
`σ² = (q − q⁻¹)σ + 1`, `[n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹)` (`qIntBal`), `z = z_D = q³/(q²+1)`.
Everything is over a generic commutative ring `R` (§7c), with `q⁻¹ = Ring.inverse q` and `q`,
`q² − 1`, `q² + 1` units (over a field: `q ≠ 0`, `q² ≠ 1`, `q² + 1 ≠ 0`; the field form of the
main result is `h4_markov_rossoJones_field`).

## What this file proves (sorry-free)

* `H4.eval_rs1`, `H4.eval_rs2`, `H4.eval_rs3` — coordinates for `H₄` in the coset
  decomposition `H₄ = H₃ ⊕ H₃σ₃ ⊕ H₃σ₃σ₂ ⊕ H₃σ₃σ₂σ₁` (each coefficient an `H₃` coordinate
  vector from `rj_canonical_inner_product`). Right multiplication by `σ₁, σ₂, σ₃` is derived
  from the Hecke, braid and far-commutation relations in an arbitrary `R`-algebra.
* `H4.markov4_unique` — any linear functional that is normalised, cyclic and Markov at
  levels 2 and 3 takes the value `H4.markovTr` on these coordinates.
* `RJ4.tau_one`, `RJ4.tau_S1`, `RJ4.tau_cyc`, `RJ4.tau_mark2`, `RJ4.tau_mark3_adjoin` —
  existence: on `R × M₃(R) × M₂(R)` (trivial module, and the Temperley–Lieb standard
  modules `W_{4,2}`, `W_{4,0}` with `σᵢ = q − eᵢ`), the trace
  `τ = ([5]·χ₍₄₎ + [3]·tr₍₃,₁₎ + tr₍₂,₂₎)/[2]⁴` satisfies every Markov condition with
  `z = z_D`. So the hypotheses of the main theorem are satisfiable.
* `RJ4.G_pow_four`, `RJ4.H_sq` — `γ = σ₁σ₂σ₃` has `γ⁴ = q⁴` on `W_{4,2}` and `γ² = 1` on
  `W_{4,0}`, and `RJ4.trace_G_pow`, `RJ4.trace_H_pow` give the traces of all powers.
* `H4.h4Trace_rossoJones` and `h4_markov_rossoJones` — for every `s` and every Markov
  trace `t` with `z = z_D` on every algebra carrying such `s₁, s₂, s₃`:

      [2]⁴ · t((s₁s₂s₃)ˢ) = [5]·q^{3s} + [3]·qˢ·χ₄(s) + χ₂(s),

  where `χ₄(s) = 3` if `4 ∣ s` and `−1` otherwise, and `χ₂(s) = 2` if `2 ∣ s` and `0` otherwise.
* `H4.h4Trace_rossoJones_coprime` — for odd `s` (the torus knots `τ(4, s)`) this is
  `[5] q^{3s} − [3] q^{s}`, the block's `[r+1] q^{s(r−1)} − [r−1] q^{s(r−3)}` at `r = 4`.

## What it does NOT prove

* General `r`. The method generalises in outline: Markov uniqueness
  (`QOU.IwahoriHecke.JonesNormalForm`), transfer between algebras
  (`QOU.IwahoriHecke.MarkovTransfer`), and one model with a computable Markov trace. The
  missing general-`r` inputs are the Temperley–Lieb standard modules `W_{r,j}`, the proof
  that `Σ_j [j+1]·tr_{W_{r,j}} / [2]^r` is a Markov trace with `z = z_D`, and the trace of
  `γ_r^s` on each `W_{r,j}`. None of these is formalised.

-- Ref: [rosso-jones1993] Rosso–Jones, *J. Knot Theory Ramifications* 2 (1993)
-/

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace QOU.Archimedean

open QOU.QInteger

variable {R : Type*} [CommRing R]

local notation "ri" => Ring.inverse

/-- Coordinates of an element of `H₄(q)` in the coset decomposition
`H₄ = H₃ ⊕ H₃·σ₃ ⊕ H₃·σ₃σ₂ ⊕ H₃·σ₃σ₂σ₁` (Jones normal form). -/
structure H4 (R : Type*) where
  h0 : H3 R
  h1 : H3 R
  h2 : H3 R
  h3 : H3 R

namespace H4

/-- Right multiplication by `σ₁`. -/
noncomputable def rs1 (q : R) (V : H4 R) : H4 R :=
  ⟨H3.rs1 q V.h0, H3.rs1 q V.h1, V.h3, H3.add V.h2 (H3.smul (q - ri q) V.h3)⟩

/-- Right multiplication by `σ₂`. -/
noncomputable def rs2 (q : R) (V : H4 R) : H4 R :=
  ⟨H3.rs2 q V.h0, V.h2, H3.add V.h1 (H3.smul (q - ri q) V.h2), H3.rs1 q V.h3⟩

/-- Right multiplication by `σ₃`. -/
noncomputable def rs3 (q : R) (V : H4 R) : H4 R :=
  ⟨V.h1, H3.add V.h0 (H3.smul (q - ri q) V.h1), H3.rs2 q V.h2, H3.rs2 q V.h3⟩

/-- The unit. -/
def one : H4 R := ⟨H3.one, ⟨0, 0, 0, 0, 0, 0⟩, ⟨0, 0, 0, 0, 0, 0⟩, ⟨0, 0, 0, 0, 0, 0⟩⟩

/-- Coordinates of `γˢ`, `γ = σ₁σ₂σ₃`. -/
noncomputable def gammaPow (q : R) : ℕ → H4 R
  | 0 => one
  | s + 1 => rs3 q (rs2 q (rs1 q (gammaPow q s)))

/-- The Markov trace on coordinates, as forced by the Markov conditions. -/
noncomputable def markovTr (q z : R) (V : H4 R) : R :=
  H3.markovTr q z V.h0 + z * H3.markovTr q z V.h1 + z * H3.markovTr q z (H3.rs2 q V.h2)
    + z * H3.markovTr q z (H3.rs1 q (H3.rs2 q V.h3))

section Embed

variable {A : Type*} [Ring A] [Algebra R A]

/-- Evaluation in an `R`-algebra with chosen `s₁, s₂, s₃`. -/
def eval (s1 s2 s3 : A) (V : H4 R) : A :=
  H3.eval s1 s2 V.h0 + H3.eval s1 s2 V.h1 * s3 + H3.eval s1 s2 V.h2 * (s3 * s2)
    + H3.eval s1 s2 V.h3 * (s3 * s2 * s1)

variable (q : R) (s1 s2 s3 : A)

theorem eval_rs1 (hs1 : s1 * s1 = (q - ri q) • s1 + 1) (hc : s1 * s3 = s3 * s1) (V : H4 R) :
    eval s1 s2 s3 (rs1 q V) = eval s1 s2 s3 V * s1 := by
  have k1 : s3 * s2 * s1 * s1 = (q - ri q) • (s3 * s2 * s1) + s3 * s2 := by
    rw [mul_assoc, hs1, mul_add, mul_smul_comm, mul_one]
  simp only [eval, rs1, H3.eval_rs1 q s1 s2 hs1, H3.eval_add, H3.eval_smul]
  generalize H3.eval s1 s2 V.h0 = X0
  generalize H3.eval s1 s2 V.h1 = X1
  generalize H3.eval s1 s2 V.h2 = X2
  generalize H3.eval s1 s2 V.h3 = X3
  have e1 : X1 * s1 * s3 = X1 * s3 * s1 := by rw [mul_assoc, hc, ← mul_assoc]
  have e3 : X3 * (s3 * s2 * s1) * s1 = (q - ri q) • (X3 * (s3 * s2 * s1)) + X3 * (s3 * s2) := by
    rw [mul_assoc, k1, mul_add, mul_smul_comm]
  simp only [add_mul, e1, e3, smul_mul_assoc]
  simp only [mul_assoc]
  abel

theorem eval_rs2 (hs1 : s1 * s1 = (q - ri q) • s1 + 1) (hs2 : s2 * s2 = (q - ri q) • s2 + 1)
    (hbr : s1 * s2 * s1 = s2 * s1 * s2) (hc : s1 * s3 = s3 * s1) (V : H4 R) :
    eval s1 s2 s3 (rs2 q V) = eval s1 s2 s3 V * s2 := by
  have k1 : s3 * s2 * s2 = (q - ri q) • (s3 * s2) + s3 := by
    rw [mul_assoc, hs2, mul_add, mul_smul_comm, mul_one]
  have k2 : s3 * s2 * s1 * s2 = s1 * (s3 * s2 * s1) := by
    calc s3 * s2 * s1 * s2 = s3 * (s2 * s1 * s2) := by simp only [mul_assoc]
      _ = s3 * (s1 * s2 * s1) := by rw [hbr]
      _ = (s3 * s1) * (s2 * s1) := by simp only [mul_assoc]
      _ = s1 * (s3 * s2 * s1) := by rw [← hc]; simp only [mul_assoc]
  simp only [eval, rs2, H3.eval_rs2 q s1 s2 hs2 hbr, H3.eval_rs1 q s1 s2 hs1, H3.eval_add,
    H3.eval_smul]
  generalize H3.eval s1 s2 V.h0 = X0
  generalize H3.eval s1 s2 V.h1 = X1
  generalize H3.eval s1 s2 V.h2 = X2
  generalize H3.eval s1 s2 V.h3 = X3
  have e2 : X2 * (s3 * s2) * s2 = (q - ri q) • (X2 * (s3 * s2)) + X2 * s3 := by
    rw [mul_assoc, k1, mul_add, mul_smul_comm]
  have e3 : X3 * (s3 * s2 * s1) * s2 = X3 * s1 * (s3 * s2 * s1) := by
    rw [mul_assoc, k2, ← mul_assoc]
  simp only [add_mul, e2, e3, smul_mul_assoc]
  simp only [mul_assoc]
  abel

theorem eval_rs3 (hs2 : s2 * s2 = (q - ri q) • s2 + 1) (hs3 : s3 * s3 = (q - ri q) • s3 + 1)
    (hbr : s1 * s2 * s1 = s2 * s1 * s2) (hbr' : s2 * s3 * s2 = s3 * s2 * s3)
    (hc : s1 * s3 = s3 * s1) (V : H4 R) :
    eval s1 s2 s3 (rs3 q V) = eval s1 s2 s3 V * s3 := by
  have k2 : s3 * s2 * s3 = s2 * (s3 * s2) := by rw [← hbr', mul_assoc]
  have k3 : s3 * s2 * s1 * s3 = s2 * (s3 * s2 * s1) := by
    calc s3 * s2 * s1 * s3 = s3 * s2 * s3 * s1 := by rw [mul_assoc _ s1, hc, ← mul_assoc]
      _ = s2 * (s3 * s2 * s1) := by rw [k2]; simp only [mul_assoc]
  simp only [eval, rs3, H3.eval_rs2 q s1 s2 hs2 hbr, H3.eval_add, H3.eval_smul]
  generalize H3.eval s1 s2 V.h0 = X0
  generalize H3.eval s1 s2 V.h1 = X1
  generalize H3.eval s1 s2 V.h2 = X2
  generalize H3.eval s1 s2 V.h3 = X3
  have e1 : X1 * s3 * s3 = (q - ri q) • (X1 * s3) + X1 := by
    rw [mul_assoc, hs3, mul_add, mul_smul_comm, mul_one]
  have e2 : X2 * (s3 * s2) * s3 = X2 * s2 * (s3 * s2) := by
    rw [mul_assoc, k2, ← mul_assoc]
  have e3 : X3 * (s3 * s2 * s1) * s3 = X3 * s2 * (s3 * s2 * s1) := by
    rw [mul_assoc, k3, ← mul_assoc]
  simp only [add_mul, e1, e2, e3, smul_mul_assoc]
  simp only [mul_assoc]
  abel


theorem eval_gammaPow (hs1 : s1 * s1 = (q - ri q) • s1 + 1) (hs2 : s2 * s2 = (q - ri q) • s2 + 1)
    (hs3 : s3 * s3 = (q - ri q) • s3 + 1) (hbr : s1 * s2 * s1 = s2 * s1 * s2)
    (hbr' : s2 * s3 * s2 = s3 * s2 * s3) (hc : s1 * s3 = s3 * s1) (s : ℕ) :
    eval s1 s2 s3 (gammaPow q s) = (s1 * s2 * s3) ^ s := by
  induction s with
  | zero => simp [gammaPow, one, eval, H3.one, H3.eval]
  | succ n ih =>
    rw [gammaPow, eval_rs3 q s1 s2 s3 hs2 hs3 hbr hbr' hc, eval_rs2 q s1 s2 s3 hs1 hs2 hbr hc,
      eval_rs1 q s1 s2 s3 hs1 hc, ih, pow_succ]
    simp only [mul_assoc]

omit s3 in
theorem _root_.QOU.Archimedean.H3.eval_mem_adjoin (v : H3 R) :
    H3.eval s1 s2 v ∈ Algebra.adjoin R ({s1, s2} : Set A) := by
  have m1 : s1 ∈ Algebra.adjoin R ({s1, s2} : Set A) := Algebra.subset_adjoin (by simp)
  have m2 : s2 ∈ Algebra.adjoin R ({s1, s2} : Set A) := Algebra.subset_adjoin (by simp)
  unfold H3.eval
  refine Subalgebra.add_mem _ (Subalgebra.add_mem _ (Subalgebra.add_mem _ (Subalgebra.add_mem _
    (Subalgebra.add_mem _ ?_ ?_) ?_) ?_) ?_) ?_ <;>
  refine Subalgebra.smul_mem _ ?_ _
  · exact Subalgebra.one_mem _
  · exact m1
  · exact m2
  · exact Subalgebra.mul_mem _ m1 m2
  · exact Subalgebra.mul_mem _ m2 m1
  · exact Subalgebra.mul_mem _ (Subalgebra.mul_mem _ m1 m2) m1

/-- **Markov uniqueness on `H₄`.** Any `R`-linear functional with `t 1 = 1`,
`t s₁ = z`, `t(xy) = t(yx)`, and the Markov property at levels 2 and 3
(`t(x s₂) = z t(x)` for `x ∈ span{1, s₁}`, `t(x s₃) = z t(x)` for `x` in the
subalgebra generated by `s₁, s₂`) takes the value `markovTr q z V` on `eval V`. -/
theorem markov4_unique (hs1 : s1 * s1 = (q - ri q) • s1 + 1)
    (hs2 : s2 * s2 = (q - ri q) • s2 + 1) (hbr : s1 * s2 * s1 = s2 * s1 * s2)
    (z : R) (t : A →ₗ[R] R) (ht1 : t 1 = 1) (hts1 : t s1 = z)
    (hcyc : ∀ x y : A, t (x * y) = t (y * x))
    (hmark2 : ∀ c d : R, t ((c • (1 : A) + d • s1) * s2) = z * t (c • (1 : A) + d • s1))
    (hmark3 : ∀ x ∈ Algebra.adjoin R ({s1, s2} : Set A), t (x * s3) = z * t x)
    (V : H4 R) : t (eval s1 s2 s3 V) = markovTr q z V := by
  have mt := fun v => H3.markov3_unique q s1 s2 hs1 z t ht1 hts1 hcyc hmark2 v
  have m1 : s1 ∈ Algebra.adjoin R ({s1, s2} : Set A) := Algebra.subset_adjoin (by simp)
  have m2 : s2 ∈ Algebra.adjoin R ({s1, s2} : Set A) := Algebra.subset_adjoin (by simp)
  have T1 : t (H3.eval s1 s2 V.h1 * s3) = z * H3.markovTr q z V.h1 := by
    rw [hmark3 _ (H3.eval_mem_adjoin s1 s2 _), mt]
  have T2 : t (H3.eval s1 s2 V.h2 * (s3 * s2)) = z * H3.markovTr q z (H3.rs2 q V.h2) := by
    rw [← mul_assoc, hcyc, ← mul_assoc,
      hmark3 _ (Subalgebra.mul_mem _ m2 (H3.eval_mem_adjoin s1 s2 _)), hcyc,
      ← H3.eval_rs2 q s1 s2 hs2 hbr, mt]
  have T3 : t (H3.eval s1 s2 V.h3 * (s3 * s2 * s1))
      = z * H3.markovTr q z (H3.rs1 q (H3.rs2 q V.h3)) := by
    rw [mul_assoc s3, ← mul_assoc, hcyc, ← mul_assoc,
      hmark3 _ (Subalgebra.mul_mem _ (Subalgebra.mul_mem _ m2 m1) (H3.eval_mem_adjoin s1 s2 _)),
      hcyc, ← mul_assoc, ← H3.eval_rs2 q s1 s2 hs2 hbr, ← H3.eval_rs1 q s1 s2 hs1, mt]
  simp only [eval, map_add, T1, T2, T3, mt, markovTr]

end Embed

end H4

/-! ### A concrete Markov trace: the three two-row Temperley–Lieb standard modules -/

theorem qIntBal_five (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) :
    qIntBal q 5 = q ^ 4 + q ^ 2 + 1 + ri q ^ 2 + ri q ^ 4 := by
  have e := Ring.mul_inverse_cancel q hq
  have d := Ring.mul_inverse_cancel _ (isUnit_sub_ri q hq hq2)
  rw [qIntBal_unfold]
  linear_combination ((ri (q - ri q))*(q - (ri q))*(q^2 + q*(ri q) + (ri q)^2 + 1)) * e + (q^4 + q^2 + (ri q)^4 + (ri q)^2 + 1) * d

namespace RJ4

/-! ## Operators from kernels

A coordinate kernel `M : m → n → R` gives the operator `kop M : (n → R) →ₗ[R] (m → R)`;
`ent X i j` reads an entry back.  -/

section Kernel

open Finset

set_option linter.unusedSectionVars false

variable {R : Type*} [CommRing R]
variable {m n p m' n' : Type*} [Fintype n] [Fintype p] [Fintype n']

/-- The operator with kernel `M`: `(kop M v) a = Σ_b M a b · v b`. -/
def kop (M : m → n → R) : (n → R) →ₗ[R] (m → R) :=
  LinearMap.pi fun a => ∑ b, M a b • LinearMap.proj b

theorem kop_apply (M : m → n → R) (v : n → R) (a : m) : kop M v a = ∑ b, M a b * v b := by
  simp [kop, LinearMap.sum_apply]

variable [DecidableEq n] [DecidableEq p] [DecidableEq n']

/-- The `(i, j)` entry of an operator on coordinate spaces: the `i`-th coordinate of `X eⱼ`. -/
def ent (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) : R := X (Pi.single j 1) i

theorem ent_kop (M : m → n → R) (i : m) (j : n) : ent (kop M) i j = M i j := by
  simp [ent, kop_apply, Pi.single_apply]

theorem single_eq_smul (k : n) (c : R) :
    (Pi.single k c : n → R) = c • (Pi.single k (1 : R) : n → R) := by
  ext i; simp [Pi.single_apply]

/-- Every operator is the operator of its entries. -/
theorem apply_eq_sum (X : (n → R) →ₗ[R] (m → R)) (v : n → R) (i : m) :
    X v i = ∑ k, ent X i k * v k := by
  conv_lhs => rw [← Finset.univ_sum_single v, map_sum]
  rw [Finset.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [single_eq_smul, LinearMap.map_smul, Pi.smul_apply, smul_eq_mul, mul_comm, ent]

/-- Two operators with the same entries are equal. -/
theorem ext_ent {X Y : (n → R) →ₗ[R] (m → R)} (h : ∀ i j, ent X i j = ent Y i j) : X = Y :=
  LinearMap.ext fun v => funext fun i => by rw [apply_eq_sum, apply_eq_sum]; simp only [h]

theorem ent_comp (X : (n → R) →ₗ[R] (m → R)) (Y : (p → R) →ₗ[R] (n → R)) (i : m) (j : p) :
    ent (X ∘ₗ Y) i j = ∑ k, ent X i k * ent Y k j := by
  rw [ent, LinearMap.comp_apply, apply_eq_sum]; rfl

theorem ent_add (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X + Y) i j = ent X i j + ent Y i j := rfl

theorem ent_sub (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X - Y) i j = ent X i j - ent Y i j := rfl

theorem ent_neg (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (-X) i j = -ent X i j := rfl

theorem ent_smul (c : R) (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (c • X) i j = c * ent X i j := rfl

theorem ent_zero (i : m) (j : n) : ent (0 : (n → R) →ₗ[R] (m → R)) i j = 0 := rfl

theorem ent_one (i j : n) : ent (1 : Module.End R (n → R)) i j = if i = j then 1 else 0 := by
  simp [ent, Pi.single_apply]

theorem ent_mul (X Y : Module.End R (n → R)) (i j : n) :
    ent (X * Y) i j = ∑ k, ent X i k * ent Y k j :=
  ent_comp X Y i j

/-- The trace is the sum of the diagonal entries. -/
theorem trace_eq_sum (X : Module.End R (n → R)) : LinearMap.trace R _ X = ∑ i, ent X i i := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R n), LinearMap.toMatrix_eq_toMatrix']
  change ∑ i, LinearMap.toMatrix' X i i = _
  refine Finset.sum_congr rfl fun i _ => ?_
  have hs : (fun j' => if j' = i then (1 : R) else 0) = Pi.single i 1 := by
    funext j; simp [Pi.single_apply]
  rw [LinearMap.toMatrix'_apply, ent, hs]

end Kernel


/-- `σᵢ = q − eᵢ` on the 3-dimensional standard module `W_{4,2}` (shape `(3,1)`),
basis = position of the single cup, `eᵢ` acting by the Temperley–Lieb rules
`eᵢ bᵢ = [2] bᵢ`, `eᵢ b_{i±1} = bᵢ`. -/
noncomputable def B1 (q : R) : Module.End R (Fin 3 → R) := kop ![![-ri q, -1, 0], ![0, q, 0], ![0, 0, q]]
noncomputable def B2 (q : R) : Module.End R (Fin 3 → R) := kop ![![q, 0, 0], ![-1, -ri q, -1], ![0, 0, q]]
noncomputable def B3 (q : R) : Module.End R (Fin 3 → R) := kop ![![q, 0, 0], ![0, q, 0], ![0, -1, -ri q]]
/-- `σᵢ = q − eᵢ` on the 2-dimensional standard module `W_{4,0}` (shape `(2,2)`),
basis `{(12)(34), (14)(23)}`. -/
noncomputable def C1 (q : R) : Module.End R (Fin 2 → R) := kop ![![-ri q, -1], ![0, q]]
noncomputable def C2 (q : R) : Module.End R (Fin 2 → R) := kop ![![q, 0], ![-1, -ri q]]

/-- The model algebra `R × M₃(R) × M₂(R)` (trivial ⊕ `W_{4,2}` ⊕ `W_{4,0}`). -/
abbrev M (R : Type*) [CommRing R] := R × Module.End R (Fin 3 → R) × Module.End R (Fin 2 → R)

noncomputable def S1 (q : R) : M R := (q, B1 q, C1 q)
noncomputable def S2 (q : R) : M R := (q, B2 q, C2 q)
noncomputable def S3 (q : R) : M R := (q, B3 q, C1 q)

/-- The quantum-dimension weighted trace `([5]·χ₍₄₎ + [3]·χ₍₃,₁₎ + [1]·χ₍₂,₂₎)/[2]⁴`. -/
noncomputable def tau (q : R) : M R →ₗ[R] R where
  toFun x := (qIntBal q 5 * x.1 + qIntBal q 3 * LinearMap.trace R _ x.2.1 + LinearMap.trace R _ x.2.2) * ri (qIntBal q 2 ^ 4)
  map_add' x y := by simp only [Prod.fst_add, Prod.snd_add, map_add]; ring
  map_smul' c x := by
    simp only [Prod.smul_fst, Prod.smul_snd, LinearMap.map_smul, smul_eq_mul, RingHom.id_apply]
    ring

section Rel
variable (q : R) (hq : IsUnit q)
include hq

set_option hygiene false in
/-- Close an entry of a Hecke/braid matrix identity: a polynomial identity in `q`, `ri q`
modulo `q * ri q = 1` (the hypothesis `e`). -/
local macro "hecke_entry" : tactic =>
  `(tactic| first
    | rfl
    | ring1
    | linear_combination e
    | linear_combination -e
    | linear_combination q * e
    | linear_combination -q * e
    | linear_combination Ring.inverse q * e
    | linear_combination -Ring.inverse q * e
    | linear_combination (q - Ring.inverse q) * e
    | linear_combination -(q - Ring.inverse q) * e
    | linear_combination q ^ 3 * Ring.inverse q * e
    | linear_combination q ^ 4 * e
    | linear_combination -q ^ 3 * e
    | linear_combination q ^ 5 * e
    | linear_combination 2 * q ^ 4 * e
    | linear_combination 2 * e
    | linear_combination (q + Ring.inverse q) * e
    | linear_combination -(q + Ring.inverse q) * e
    | linear_combination Ring.inverse q ^ 2 * e
    | linear_combination -Ring.inverse q ^ 2 * e
    | linear_combination q ^ 2 * e
    | linear_combination -q ^ 2 * e
    | (left; linear_combination e)
    | (left; linear_combination -e))

theorem S1_sq : S1 q * S1 q = (q - ri q) • S1 q + 1 := by
  have e := Ring.mul_inverse_cancel q hq
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp [S1]; hecke_entry
  · refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [S1, B1, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_three] <;> hecke_entry
  · refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [S1, C1, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two] <;> hecke_entry

theorem S2_sq : S2 q * S2 q = (q - ri q) • S2 q + 1 := by
  have e := Ring.mul_inverse_cancel q hq
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp [S2]; hecke_entry
  · refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [S2, B2, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_three] <;> hecke_entry
  · refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [S2, C2, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two] <;> hecke_entry

theorem S3_sq : S3 q * S3 q = (q - ri q) • S3 q + 1 := by
  have e := Ring.mul_inverse_cancel q hq
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp [S3]; hecke_entry
  · refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [S3, B3, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_three] <;> hecke_entry
  · refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [S3, C1, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two] <;> hecke_entry

set_option maxHeartbeats 1000000 in
theorem S12_braid : S1 q * S2 q * S1 q = S2 q * S1 q * S2 q := by
  have e := Ring.mul_inverse_cancel q hq
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp [S1, S2]; try ring
  · refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [S1, S2, B1, B2, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_three] <;> hecke_entry
  · refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [S1, S2, C1, C2, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two] <;> hecke_entry

set_option maxHeartbeats 1000000 in
theorem S23_braid : S2 q * S3 q * S2 q = S3 q * S2 q * S3 q := by
  have e := Ring.mul_inverse_cancel q hq
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp [S2, S3]; try ring
  · refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [S2, S3, B2, B3, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_three] <;> hecke_entry
  · refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [S2, S3, C1, C2, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two] <;> hecke_entry

set_option maxHeartbeats 1000000 in
theorem S13_comm : S1 q * S3 q = S3 q * S1 q := by
  have e := Ring.mul_inverse_cancel q hq
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp [S1, S3]; try ring
  · refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
      simp [S1, S3, B1, B3, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_three] <;> hecke_entry
  · simp [S1, S3]

end Rel

section TauMarkov
variable (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) (hq1 : IsUnit (q ^ 2 + 1))
include hq hq2 hq1

theorem tau_one : tau q 1 = 1 := by
  simp only [tau, LinearMap.coe_mk, AddHom.coe_mk, Prod.fst_one, Prod.snd_one, trace_eq_sum, ent_one, ↓reduceIte,
    Fin.sum_univ_three, Fin.sum_univ_two]
  rw [qIntBal_five q hq hq2, qIntBal_three q hq hq2, qIntBal_two q hq hq2]
  have e := Ring.mul_inverse_cancel q hq
  have eR := Ring.mul_inverse_cancel _ hq1
  have hB : IsUnit (q + ri q) := by
    rw [show q + ri q = (q ^ 2 + 1) * ri q by linear_combination (-q) * e]
    exact hq1.mul hq.ringInverse
  have eB := Ring.mul_inverse_cancel _ hB
  rw [← Ring.inverse_pow]
  push_cast
  linear_combination (-2*(ri (q + ri q))^4*(2*q^2 + 3*q*(ri q) + 2*(ri q)^2 + 3)) * e + (((ri (q + ri q))*q + (ri (q + ri q))*(ri q) + 1)*((ri (q + ri q))^2*q^2 + 2*(ri (q + ri q))^2*q*(ri q) + (ri (q + ri q))^2*(ri q)^2 + 1)) * eB

theorem tau_S1 : tau q (S1 q) = markovZD q := by
  simp [tau, LinearMap.coe_mk, AddHom.coe_mk, S1, B1, C1, trace_eq_sum, ent_kop,
    Fin.sum_univ_three, Fin.sum_univ_two]
  rw [qIntBal_five q hq hq2, qIntBal_three q hq hq2, qIntBal_two q hq hq2, markovZD]
  have e := Ring.mul_inverse_cancel q hq
  have eR := Ring.mul_inverse_cancel _ hq1
  have hB : IsUnit (q + ri q) := by
    rw [show q + ri q = (q ^ 2 + 1) * ri q by linear_combination (-q) * e]
    exact hq1.mul hq.ringInverse
  have eB := Ring.mul_inverse_cancel _ hB
  rw [← Ring.inverse_pow]
  linear_combination (-(ri (q + ri q))^4*(ri (q ^ 2 + 1))*(4*q^5 + 6*q^4*(ri q) + 4*q^3*(ri q)^2 + 7*q^3 + q^2*(ri q) + q*(ri q)^2 + 4*q - (ri q)^3 - 2*(ri q))) * e + (-(ri (q + ri q))^4*(q^5 + 3*q^3 - q^2*(ri q) + q*(ri q)^4 + 3*q*(ri q)^2 + 4*q - (ri q)^3 - 2*(ri q))) * eR + ((ri (q ^ 2 + 1))*q^3*((ri (q + ri q))*q + (ri (q + ri q))*(ri q) + 1)*((ri (q + ri q))^2*q^2 + 2*(ri (q + ri q))^2*q*(ri q) + (ri (q + ri q))^2*(ri q)^2 + 1)) * eB

omit hq hq2 hq1 in
theorem tau_cyc (x y : M R) : tau q (x * y) = tau q (y * x) := by
  simp only [tau, LinearMap.coe_mk, AddHom.coe_mk, Prod.fst_mul, Prod.snd_mul,
    LinearMap.trace_mul_comm R x.2.1, LinearMap.trace_mul_comm R x.2.2, mul_comm x.1]

theorem tau_mark2 (c d : R) :
    tau q ((c • (1 : M R) + d • S1 q) * S2 q) = markovZD q * tau q (c • (1 : M R) + d • S1 q) := by
  simp only [add_mul, smul_mul_assoc, one_mul, map_add, map_smul, smul_eq_mul]
  simp [tau, LinearMap.coe_mk, AddHom.coe_mk, S1, S2, B1, B2, C1, C2,
    Prod.mk_mul_mk, Prod.fst_one, Prod.snd_one, trace_eq_sum, ent_mul, ent_one, ent_kop,
    Fin.sum_univ_three, Fin.sum_univ_two]
  rw [qIntBal_five q hq hq2, qIntBal_three q hq hq2, qIntBal_two q hq hq2, markovZD]
  have e := Ring.mul_inverse_cancel q hq
  have eR := Ring.mul_inverse_cancel _ hq1
  have hB : IsUnit (q + ri q) := by
    rw [show q + ri q = (q ^ 2 + 1) * ri q by linear_combination (-q) * e]
    exact hq1.mul hq.ringInverse
  have eB := Ring.mul_inverse_cancel _ hB
  rw [← Ring.inverse_pow]
  linear_combination (-(ri (q + ri q))^4*(ri (q ^ 2 + 1))*(c*q^3 + c*q^2*(ri q) + c*q*(ri q)^2 + 4*c*q - c*(ri q)^3 - 2*c*(ri q) + d*q^4 + d*q^3*(ri q) + d*q^2*(ri q)^2 + 5*d*q^2 - d*q*(ri q)^3 - 2*d*q*(ri q) + d*(ri q)^2 + 2*d)) * e + (-(ri (q + ri q))^4*(c*q^5 + 3*c*q^3 - c*q^2*(ri q) + c*q*(ri q)^4 + 3*c*q*(ri q)^2 + 4*c*q - c*(ri q)^3 - 2*c*(ri q) + d*q^6 + 2*d*q^4 - 2*d*q^3*(ri q) + d*q^2*(ri q)^4 + 2*d*q^2*(ri q)^2 + 3*d*q^2 - 2*d*q*(ri q)^3 - 4*d*q*(ri q) + d*(ri q)^2 + 2*d)) * eR + (0) * eB

set_option maxRecDepth 20000 in
theorem tau_mark3 (v : H3 R) :
    tau q (H3.eval (S1 q) (S2 q) v * S3 q) = markovZD q * tau q (H3.eval (S1 q) (S2 q) v) := by
  simp only [H3.eval, add_mul, smul_mul_assoc, one_mul, map_add, map_smul, smul_eq_mul]
  simp [tau, LinearMap.coe_mk, AddHom.coe_mk, S1, S2, S3, B1, B2, B3, C1, C2,
    Prod.mk_mul_mk, Prod.fst_one, Prod.snd_one, trace_eq_sum, ent_mul, ent_one, ent_kop,
    Fin.sum_univ_three, Fin.sum_univ_two]
  rw [qIntBal_five q hq hq2, qIntBal_three q hq hq2, qIntBal_two q hq hq2, markovZD]
  have e := Ring.mul_inverse_cancel q hq
  have eR := Ring.mul_inverse_cancel _ hq1
  have hB : IsUnit (q + ri q) := by
    rw [show q + ri q = (q ^ 2 + 1) * ri q by linear_combination (-q) * e]
    exact hq1.mul hq.ringInverse
  have eB := Ring.mul_inverse_cancel _ hB
  rw [← Ring.inverse_pow]
  linear_combination (-(ri (q + ri q))^4*(ri (q ^ 2 + 1))*(q^6*v.aba + q^5*(ri q)*v.aba + q^5*v.ab + q^5*v.ba + q^4*(ri q)^2*v.aba + q^4*(ri q)*v.ab + q^4*(ri q)*v.ba + q^4*v.a + 4*q^4*v.aba + q^4*v.b - q^3*(ri q)^3*v.aba + q^3*(ri q)^2*v.ab + q^3*(ri q)^2*v.ba + q^3*(ri q)*v.a - q^3*(ri q)*v.aba + q^3*(ri q)*v.b + 4*q^3*v.ab + 4*q^3*v.ba + q^3*v.e - q^2*(ri q)^3*v.ab - q^2*(ri q)^3*v.ba + q^2*(ri q)^2*v.a + 2*q^2*(ri q)^2*v.aba + q^2*(ri q)^2*v.b - 2*q^2*(ri q)*v.ab - 2*q^2*(ri q)*v.ba + q^2*(ri q)*v.e + 3*q^2*v.a + 3*q^2*v.aba + 5*q^2*v.b - q*(ri q)^3*v.a - q*(ri q)^3*v.aba - q*(ri q)^3*v.b + 2*q*(ri q)^2*v.ab + 2*q*(ri q)^2*v.ba + q*(ri q)^2*v.e - 2*q*(ri q)*v.a - 2*q*(ri q)*v.aba - 2*q*(ri q)*v.b + 3*q*v.ab + 3*q*v.ba + 4*q*v.e - (ri q)^3*v.e + (ri q)^2*v.a + (ri q)^2*v.aba + (ri q)^2*v.b - (ri q)*v.ab - (ri q)*v.ba - 2*(ri q)*v.e + 2*v.b)) * e + (-(ri (q + ri q))^4*(q^8*v.aba + q^7*v.ab + q^7*v.ba + q^6*v.a + q^6*v.aba + q^6*v.b - 2*q^5*(ri q)*v.aba + q^5*v.ab + q^5*v.ba + q^5*v.e + q^4*(ri q)^4*v.aba + 2*q^4*(ri q)^2*v.aba - 3*q^4*(ri q)*v.ab - 3*q^4*(ri q)*v.ba + 2*q^4*v.a + 3*q^4*v.aba + 2*q^4*v.b + q^3*(ri q)^4*v.ab + q^3*(ri q)^4*v.ba - 2*q^3*(ri q)^3*v.aba + q^3*(ri q)^2*v.ab + q^3*(ri q)^2*v.ba - 2*q^3*(ri q)*v.a - 4*q^3*(ri q)*v.aba - 2*q^3*(ri q)*v.b + 3*q^3*v.ab + 3*q^3*v.ba + 3*q^3*v.e + q^2*(ri q)^4*v.a + q^2*(ri q)^4*v.aba + q^2*(ri q)^4*v.b - 3*q^2*(ri q)^3*v.ab - 3*q^2*(ri q)^3*v.ba + 2*q^2*(ri q)^2*v.a + 3*q^2*(ri q)^2*v.aba + 2*q^2*(ri q)^2*v.b - 4*q^2*(ri q)*v.ab - 4*q^2*(ri q)*v.ba - q^2*(ri q)*v.e + 3*q^2*v.a + 3*q^2*v.aba + 3*q^2*v.b + q*(ri q)^4*v.e - 2*q*(ri q)^3*v.a - 2*q*(ri q)^3*v.aba - 2*q*(ri q)^3*v.b + 3*q*(ri q)^2*v.ab + 3*q*(ri q)^2*v.ba + 3*q*(ri q)^2*v.e - 2*q*(ri q)*v.a - 2*q*(ri q)*v.aba - 4*q*(ri q)*v.b + 3*q*v.ab + 3*q*v.ba + 4*q*v.e - (ri q)^3*v.e + (ri q)^2*v.a + (ri q)^2*v.aba + (ri q)^2*v.b - (ri q)*v.ab - (ri q)*v.ba - 2*(ri q)*v.e + 2*v.b)) * eR + (0) * eB

theorem tau_mark3_adjoin (x : M R) (hx : x ∈ Algebra.adjoin R ({S1 q, S2 q} : Set (M R))) :
    tau q (x * S3 q) = markovZD q * tau q x := by
  obtain ⟨v, rfl⟩ := H3.exists_eval_of_mem_adjoin (S1 q) (S2 q) q (S1_sq q hq) (S2_sq q hq)
    (S12_braid q hq) hx
  exact tau_mark3 q hq hq2 hq1 v

end TauMarkov

/-- `γ = σ₁σ₂σ₃` on `W_{4,2}`. -/
noncomputable def G (q : R) : Module.End R (Fin 3 → R) := kop ![![0, 0, -ri q], ![-q ^ 2, 0, 1], ![0, -q ^ 2, -q]]
/-- `γ = σ₁σ₂σ₃` on `W_{4,0}`: the swap of the two cup diagrams. -/
def H (R : Type*) [CommRing R] : Module.End R (Fin 2 → R) := kop ![![0, 1], ![1, 0]]

set_option maxHeartbeats 1000000 in
theorem B123 (q : R) (hq : IsUnit q) : B1 q * B2 q * B3 q = G q := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [B1, B2, B3, G, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_three] <;>
    first | ring1 | linear_combination (1) * e | linear_combination (-(1)) * e | linear_combination (q) * e | linear_combination (-(q)) * e | linear_combination (q ^ 2) * e | linear_combination (-(q ^ 2)) * e | linear_combination (q ^ 3) * e | linear_combination (-(q ^ 3)) * e | linear_combination (q ^ 4) * e | linear_combination (-(q ^ 4)) * e | linear_combination (q ^ 5) * e | linear_combination (-(q ^ 5)) * e | linear_combination (ri q) * e | linear_combination (-(ri q)) * e | linear_combination (ri q ^ 2) * e | linear_combination (-(ri q ^ 2)) * e | linear_combination (q ^ 3 * ri q) * e | linear_combination (-(q ^ 3 * ri q)) * e | linear_combination (2) * e | linear_combination (-(2)) * e | linear_combination (2 * q ^ 4) * e | linear_combination (-(2 * q ^ 4)) * e | linear_combination ((q + ri q)) * e | linear_combination (-((q + ri q))) * e

set_option maxHeartbeats 1000000 in
theorem C121 (q : R) (hq : IsUnit q) : C1 q * C2 q * C1 q = H R := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [C1, C2, H, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two] <;>
    first | ring1 | linear_combination (1) * e | linear_combination (-(1)) * e | linear_combination (q) * e | linear_combination (-(q)) * e | linear_combination (q ^ 2) * e | linear_combination (-(q ^ 2)) * e | linear_combination (q ^ 3) * e | linear_combination (-(q ^ 3)) * e | linear_combination (q ^ 4) * e | linear_combination (-(q ^ 4)) * e | linear_combination (q ^ 5) * e | linear_combination (-(q ^ 5)) * e | linear_combination (ri q) * e | linear_combination (-(ri q)) * e | linear_combination (ri q ^ 2) * e | linear_combination (-(ri q ^ 2)) * e | linear_combination (q ^ 3 * ri q) * e | linear_combination (-(q ^ 3 * ri q)) * e | linear_combination (2) * e | linear_combination (-(2)) * e | linear_combination (2 * q ^ 4) * e | linear_combination (-(2 * q ^ 4)) * e | linear_combination ((q + ri q)) * e | linear_combination (-((q + ri q))) * e

set_option maxHeartbeats 1000000 in
/-- The full twist `Δ² = γ⁴` acts on `W_{4,2}` by the scalar `q⁴`. -/
theorem G_pow_four (q : R) (hq : IsUnit q) : G q ^ 4 = (q ^ 4) • (1 : Module.End R (Fin 3 → R)) := by
  have e := Ring.mul_inverse_cancel q hq
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [G, pow_succ, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_three] <;>
    first | ring1 | linear_combination (1) * e | linear_combination (-(1)) * e | linear_combination (q) * e | linear_combination (-(q)) * e | linear_combination (q ^ 2) * e | linear_combination (-(q ^ 2)) * e | linear_combination (q ^ 3) * e | linear_combination (-(q ^ 3)) * e | linear_combination (q ^ 4) * e | linear_combination (-(q ^ 4)) * e | linear_combination (q ^ 5) * e | linear_combination (-(q ^ 5)) * e | linear_combination (ri q) * e | linear_combination (-(ri q)) * e | linear_combination (ri q ^ 2) * e | linear_combination (-(ri q ^ 2)) * e | linear_combination (q ^ 3 * ri q) * e | linear_combination (-(q ^ 3 * ri q)) * e | linear_combination (2) * e | linear_combination (-(2)) * e | linear_combination (2 * q ^ 4) * e | linear_combination (-(2 * q ^ 4)) * e | linear_combination ((q + ri q)) * e | linear_combination (-((q + ri q))) * e

/-- The full twist acts on `W_{4,0}` by `1`. -/
theorem H_sq : H R ^ 2 = 1 := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;> simp [H, pow_succ, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_two]

theorem trace_G_pow (q : R) (hq : IsUnit q) (s : ℕ) :
    LinearMap.trace R _ (G q ^ s) = q ^ s * (if s % 4 = 0 then 3 else -1) := by
  have e := Ring.mul_inverse_cancel q hq
  induction s using Nat.strong_induction_on with
  | _ s ih =>
    match s, ih with
    | 0, _ => rw [pow_zero, trace_eq_sum]; simp [ent_one, Fin.sum_univ_three]
    | 1, _ =>
      simp [G, trace_eq_sum, ent_kop, Fin.sum_univ_three]
    | 2, _ =>
      simp [G, pow_succ, trace_eq_sum, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_three] <;>
        ring1
    | 3, _ =>
      simp [G, pow_succ, trace_eq_sum, ent_mul, ent_kop, ent_smul, ent_add, ent_sub, ent_one, Fin.sum_univ_three] <;>
        linear_combination (-3*q^3) * e
    | n + 4, ih =>
      rw [pow_add, G_pow_four q hq, mul_smul_comm, mul_one, LinearMap.map_smul, ih n (by omega),
        show (n + 4) % 4 = n % 4 by omega, smul_eq_mul, pow_add]
      ring

theorem trace_H_pow (s : ℕ) : LinearMap.trace R _ (H R ^ s) = if s % 2 = 0 then 2 else 0 := by
  induction s using Nat.strong_induction_on with
  | _ s ih =>
    match s, ih with
    | 0, _ => rw [pow_zero, trace_eq_sum]; simp [ent_one, Fin.sum_univ_two]
    | 1, _ => simp [H, trace_eq_sum, ent_kop, Fin.sum_univ_two]
    | n + 2, ih =>
      rw [pow_add, H_sq, mul_one, ih n (by omega), show (n + 2) % 2 = n % 2 by omega]

end RJ4



namespace H4

open RJ4

theorem qIntBal_two_isUnit (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1))
    (hq1 : IsUnit (q ^ 2 + 1)) : IsUnit (qIntBal q 2) := by
  have e := Ring.mul_inverse_cancel q hq
  rw [qIntBal_two q hq hq2, show q + ri q = (q ^ 2 + 1) * ri q by linear_combination (-q) * e]
  exact hq1.mul hq.ringInverse

/-- **Rosso–Jones at `r = 4`, every `s`**, on the coordinate Markov trace of `H₄(q)`:
`[2]⁴ · tr_M((σ₁σ₂σ₃)ˢ) = [5] q^{3s} + [3] · qˢ · χ₄(s) + χ₂(s)`, where
`χ₄(s) = 3` if `4 ∣ s` else `−1` (the `(3,1)` block, on which `Δ² = γ⁴` acts by `q⁴`),
and `χ₂(s) = 2` if `2 ∣ s` else `0` (the `(2,2)` block, on which `Δ²` acts by `1`).
The value is obtained by evaluating the forced coordinate trace through the concrete
Markov trace `RJ4.tau` (uniqueness, `markov4_unique`). -/
theorem h4Trace_rossoJones (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) (hq1 : IsUnit (q ^ 2 + 1))
    (s : ℕ) :
    qIntBal q 2 ^ 4 * markovTr q (markovZD q) (gammaPow q s)
      = qIntBal q 5 * q ^ (3 * s) + qIntBal q 3 * (q ^ s * (if s % 4 = 0 then 3 else -1))
        + (if s % 2 = 0 then 2 else 0) := by
  have hS := eval_gammaPow q (S1 q) (S2 q) (S3 q) (S1_sq q hq) (S2_sq q hq) (S3_sq q hq)
    (S12_braid q hq) (S23_braid q hq) (S13_comm q hq) s
  have hU := markov4_unique q (S1 q) (S2 q) (S3 q) (S1_sq q hq) (S2_sq q hq) (S12_braid q hq)
    (markovZD q) (tau q) (tau_one q hq hq2 hq1) (tau_S1 q hq hq2 hq1) (tau_cyc q)
    (tau_mark2 q hq hq2 hq1) (tau_mark3_adjoin q hq hq2 hq1) (gammaPow q s)
  rw [← hU, hS]
  have hprod : S1 q * S2 q * S3 q = (q ^ 3, G q, H R) := by
    simp only [S1, S2, S3, Prod.mk_mul_mk, B123 q hq, C121 q hq]
    congr 1; ring
  rw [hprod]
  simp only [tau, LinearMap.coe_mk, AddHom.coe_mk, Prod.pow_mk, trace_G_pow q hq,
    trace_H_pow]
  rw [← pow_mul, mul_comm, mul_assoc, Ring.inverse_mul_cancel _
    ((qIntBal_two_isUnit q hq hq2 hq1).pow 4), mul_one]

/-- **Torus knots `τ(4, s)`, `s` odd**: the block's formula
`[r+1] q^{s(r−1)} − [r−1] q^{s(r−3)}` at `r = 4`. -/
theorem h4Trace_rossoJones_coprime (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1))
    (hq1 : IsUnit (q ^ 2 + 1)) (s : ℕ) (hs : Odd s) :
    qIntBal q 2 ^ 4 * markovTr q (markovZD q) (gammaPow q s)
      = qIntBal q 5 * q ^ (s * 3) - qIntBal q 3 * q ^ (s * 1) := by
  obtain ⟨k, rfl⟩ := hs
  rw [h4Trace_rossoJones q hq hq2 hq1, if_neg (by omega), if_neg (by omega)]
  ring

end H4

open H4 in
/-- **Part (iii) at `r = 4` for every Markov trace.** In any `R`-algebra `A` with
`s₁, s₂, s₃` satisfying the Hecke, braid and far-commutation relations, any linear
functional satisfying the convention-D Markov conditions has
`[2]⁴ · t((s₁s₂s₃)ˢ) = [5] q^{3s} + [3]·qˢ·χ₄(s) + χ₂(s)`. -/
theorem h4_markov_rossoJones {A : Type*} [Ring A] [Algebra R A] (q : R)
    (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 - 1)) (hq1 : IsUnit (q ^ 2 + 1)) (s1 s2 s3 : A)
    (hs1 : s1 * s1 = (q - ri q) • s1 + 1) (hs2 : s2 * s2 = (q - ri q) • s2 + 1)
    (hs3 : s3 * s3 = (q - ri q) • s3 + 1) (hbr : s1 * s2 * s1 = s2 * s1 * s2)
    (hbr' : s2 * s3 * s2 = s3 * s2 * s3) (hc : s1 * s3 = s3 * s1)
    (t : A →ₗ[R] R) (ht1 : t 1 = 1) (hts1 : t s1 = markovZD q)
    (hcyc : ∀ x y : A, t (x * y) = t (y * x))
    (hmark2 : ∀ c d : R,
      t ((c • (1 : A) + d • s1) * s2) = markovZD q * t (c • (1 : A) + d • s1))
    (hmark3 : ∀ x ∈ Algebra.adjoin R ({s1, s2} : Set A), t (x * s3) = markovZD q * t x)
    (s : ℕ) :
    qIntBal q 2 ^ 4 * t ((s1 * s2 * s3) ^ s)
      = qIntBal q 5 * q ^ (3 * s) + qIntBal q 3 * (q ^ s * (if s % 4 = 0 then 3 else -1))
        + (if s % 2 = 0 then 2 else 0) := by
  rw [← eval_gammaPow q s1 s2 s3 hs1 hs2 hs3 hbr hbr' hc,
    markov4_unique q s1 s2 s3 hs1 hs2 hbr (markovZD q) t ht1 hts1 hcyc hmark2 hmark3]
  exact h4Trace_rossoJones q hq hq2 hq1 s

/-- **Part (iii) at `r = 4` for every Markov trace, field form** (`q ≠ 0`, `q² ≠ 1`,
`q² + 1 ≠ 0`, Hecke relation with `q⁻¹`, `z_D = q³/(q²+1)`). -/
theorem h4_markov_rossoJones_field {F A : Type*} [Field F] [Ring A] [Algebra F A] (q : F)
    (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1) (hq1 : q ^ 2 + 1 ≠ 0) (s1 s2 s3 : A)
    (hs1 : s1 * s1 = (q - q⁻¹) • s1 + 1) (hs2 : s2 * s2 = (q - q⁻¹) • s2 + 1)
    (hs3 : s3 * s3 = (q - q⁻¹) • s3 + 1) (hbr : s1 * s2 * s1 = s2 * s1 * s2)
    (hbr' : s2 * s3 * s2 = s3 * s2 * s3) (hc : s1 * s3 = s3 * s1)
    (t : A →ₗ[F] F) (ht1 : t 1 = 1) (hts1 : t s1 = q ^ 3 / (q ^ 2 + 1))
    (hcyc : ∀ x y : A, t (x * y) = t (y * x))
    (hmark2 : ∀ c d : F,
      t ((c • (1 : A) + d • s1) * s2) = q ^ 3 / (q ^ 2 + 1) * t (c • (1 : A) + d • s1))
    (hmark3 : ∀ x ∈ Algebra.adjoin F ({s1, s2} : Set A), t (x * s3) = q ^ 3 / (q ^ 2 + 1) * t x)
    (s : ℕ) :
    qIntBal q 2 ^ 4 * t ((s1 * s2 * s3) ^ s)
      = qIntBal q 5 * q ^ (3 * s) + qIntBal q 3 * (q ^ s * (if s % 4 = 0 then 3 else -1))
        + (if s % 2 = 0 then 2 else 0) := by
  rw [← Ring.inverse_eq_inv] at hs1 hs2 hs3
  rw [← markovZD_eq_div] at hts1 hmark2 hmark3
  exact h4_markov_rossoJones q hq.isUnit (sub_ne_zero.2 hq2).isUnit hq1.isUnit s1 s2 s3 hs1 hs2
    hs3 hbr hbr' hc t ht1 hts1 hcyc hmark2 hmark3 s

end QOU.Archimedean
