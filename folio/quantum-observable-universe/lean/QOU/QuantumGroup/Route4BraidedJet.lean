/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Route 4 Braided Jet Algebra over an Arbitrary Commutative Ring (`[CommRing R]`)

Pure ring-first (`[CommRing R]`, associative `R`-algebra `[Ring A] [Algebra R A]`) proof of the
M2 Route 4 braided-jet algebraic core — no `ℝ`, no `ℂ`, no `Field`, no `Matrix`, no `Classical`.

Two closely related 4-generator quantum-group coordinate algebras appear in Route 4:

1. **FRT quantum coordinate algebra `O_q(SL_2)` (`SLq2Gen`):** generators `a, b, c, d : A` with
   invertible `q, qi : R` (`q * qi = 1`) satisfying the six FRT/Manin relations
   `ab = q ba`, `ac = q ca`, `bd = q db`, `cd = q dc`, `bc = cb`, `ad - da = (q - q⁻¹) bc`.
   We prove that the quantum determinant `det_q := a d - q b c` equals `d a - q⁻¹ b c` and is
   **central**: it commutes with all four generators `a, b, c, d` over any `[CommRing R]`.

2. **Braided-symmetric 4D first-jet algebra `BM_q(2)` (`BraidedJetGen`):** transmuted reflection-
   equation generators `a, b, c, d : A` (Majid braided Minkowski space / Woronowicz `4D_+`
   first-order braided-symmetric jet `Sym_Ψ(Γ₁(u))`) satisfying:
   `ba = q² ab`, `ca = q⁻² ac`, `da = ad`,
   `db - bd = (1 - q⁻²) ab`, `cd - dc = (1 - q⁻²) ca`, `bc - cb = (1 - q⁻²) a(d - a)`.
   We prove over any `[CommRing R]`:
   * the braided energy-time coordinate `x₀ := q⁻¹ a + q d` is **central** (`[x₀, a] = [x₀, b] = [x₀, c] = [x₀, d] = 0`);
   * the braided determinant / Minkowski quadratic Casimir `det_B := a d - q² c b` is **central**
     (`[det_B, a] = [det_B, b] = [det_B, c] = [det_B, d] = 0`);
   * the exact braided Minkowski mass-shell identity
     `x₀² - x₃² - 4 q² c b = 4 det_B`, where `x₃ := q⁻¹ a - q d`;
   * non-vacuity via the commutative specialization `q = 1` over any `[CommRing R]`.

`0` `sorry`, `0` custom axioms.
-/

set_option autoImplicit false

namespace QOU.QuantumGroup.Route4BraidedJet

section FRT

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- Generators of the FRT quantum matrix algebra `O_q(M_2)` over an arbitrary `[CommRing R]`. -/
structure SLq2Gen (R : Type*) [CommRing R] (A : Type*) [Ring A] [Algebra R A] where
  q : R
  qi : R
  hq : q * qi = 1
  a : A
  b : A
  c : A
  d : A
  hab : a * b = q • (b * a)
  hac : a * c = q • (c * a)
  hbd : b * d = q • (d * b)
  hcd : c * d = q • (d * c)
  hbc : b * c = c * b
  had : a * d - d * a = (q - qi) • (b * c)

namespace SLq2Gen

variable (g : SLq2Gen R A)

/-- The quantum determinant `det_q := a d - q b c`. -/
def qdet : A := g.a * g.d - g.q • (g.b * g.c)

lemma qi_mul_q : g.qi * g.q = 1 := by
  rw [mul_comm, g.hq]

lemma ad_eq : g.a * g.d = g.d * g.a + (g.q - g.qi) • (g.b * g.c) :=
  eq_add_of_sub_eq' g.had

lemma da_eq : g.d * g.a = g.a * g.d - (g.q - g.qi) • (g.b * g.c) := by
  have h := g.had
  exact eq_sub_of_add_eq' (by rw [← h]; abel)

/-- Alternate form `det_q = d a - q⁻¹ b c`. -/
theorem qdet_eq_da_sub : g.qdet = g.d * g.a - g.qi • (g.b * g.c) := by
  unfold qdet
  rw [g.ad_eq, sub_smul, add_sub_assoc]
  have h1 : g.q • (g.b * g.c) - g.qi • (g.b * g.c) - g.q • (g.b * g.c) =
      -(g.qi • (g.b * g.c)) := by abel
  rw [h1, sub_eq_add_neg]

/-- Auxiliary commutation `a * (b * c) = q² • ((b * c) * a)`. -/
lemma a_mul_bc : g.a * (g.b * g.c) = (g.q ^ 2) • ((g.b * g.c) * g.a) := by
  calc
    g.a * (g.b * g.c) = (g.a * g.b) * g.c := by rw [mul_assoc]
    _ = (g.q • (g.b * g.a)) * g.c := by rw [g.hab]
    _ = g.q • (g.b * (g.a * g.c)) := by rw [smul_mul_assoc, mul_assoc]
    _ = g.q • (g.b * (g.q • (g.c * g.a))) := by rw [g.hac]
    _ = (g.q * g.q) • ((g.b * g.c) * g.a) := by rw [mul_smul_comm, smul_smul, mul_assoc]
    _ = (g.q ^ 2) • ((g.b * g.c) * g.a) := by rw [sq]

/-- Auxiliary commutation `(b * c) * d = q² • (d * (b * c))`. -/
lemma bc_mul_d : (g.b * g.c) * g.d = (g.q ^ 2) • (g.d * (g.b * g.c)) := by
  calc
    (g.b * g.c) * g.d = g.b * (g.c * g.d) := by rw [mul_assoc]
    _ = g.b * (g.q • (g.d * g.c)) := by rw [g.hcd]
    _ = g.q • ((g.b * g.d) * g.c) := by rw [mul_smul_comm, mul_assoc]
    _ = g.q • ((g.q • (g.d * g.b)) * g.c) := by rw [g.hbd]
    _ = (g.q * g.q) • (g.d * (g.b * g.c)) := by rw [smul_mul_assoc, smul_smul, mul_assoc]
    _ = (g.q ^ 2) • (g.d * (g.b * g.c)) := by rw [sq]

/-- `det_q` commutes with `a`. -/
theorem qdet_comm_a : g.qdet * g.a = g.a * g.qdet := by
  calc
    g.qdet * g.a = (g.a * g.d - g.q • (g.b * g.c)) * g.a := rfl
    _ = g.a * (g.d * g.a) - g.q • ((g.b * g.c) * g.a) := by
      rw [sub_mul, mul_assoc, smul_mul_assoc]
    _ = g.a * (g.a * g.d - (g.q - g.qi) • (g.b * g.c)) - g.q • ((g.b * g.c) * g.a) := by
      rw [g.da_eq]
    _ = g.a * (g.a * g.d) - (g.q - g.qi) • (g.a * (g.b * g.c)) - g.q • ((g.b * g.c) * g.a) := by
      rw [mul_sub, mul_smul_comm]
    _ = g.a * (g.a * g.d) - ((g.q - g.qi) * g.q ^ 2) • ((g.b * g.c) * g.a) -
        g.q • ((g.b * g.c) * g.a) := by
      rw [g.a_mul_bc, smul_smul]
    _ = g.a * (g.a * g.d) - ((g.q - g.qi) * g.q ^ 2 + g.q) • ((g.b * g.c) * g.a) := by
      rw [sub_sub, ← add_smul]
    _ = g.a * (g.a * g.d) - (g.q * g.q ^ 2) • ((g.b * g.c) * g.a) := by
      have hsc : (g.q - g.qi) * g.q ^ 2 + g.q = g.q * g.q ^ 2 := by
        linear_combination -g.q * g.hq
      rw [hsc]
    _ = g.a * (g.a * g.d) - g.q • (g.a * (g.b * g.c)) := by
      rw [← smul_smul, ← g.a_mul_bc]
    _ = g.a * g.qdet := by
      unfold qdet
      rw [mul_sub, mul_smul_comm]

/-- `det_q` commutes with `b`. -/
theorem qdet_comm_b : g.qdet * g.b = g.b * g.qdet := by
  have h1 : g.a * (g.d * g.b) = g.b * (g.a * g.d) := by
    have hbd' : g.d * g.b = g.qi • (g.b * g.d) := by
      rw [g.hbd, smul_smul, g.qi_mul_q, one_smul]
    calc
      g.a * (g.d * g.b) = g.a * (g.qi • (g.b * g.d)) := by rw [hbd']
      _ = g.qi • ((g.a * g.b) * g.d) := by rw [mul_smul_comm, mul_assoc]
      _ = g.qi • ((g.q • (g.b * g.a)) * g.d) := by rw [g.hab]
      _ = (g.qi * g.q) • (g.b * (g.a * g.d)) := by rw [smul_mul_assoc, smul_smul, mul_assoc]
      _ = g.b * (g.a * g.d) := by rw [g.qi_mul_q, one_smul]
  have h2 : (g.b * g.c) * g.b = g.b * (g.b * g.c) := by
    calc
      (g.b * g.c) * g.b = g.b * (g.c * g.b) := by rw [mul_assoc]
      _ = g.b * (g.b * g.c) := by rw [← g.hbc]
  unfold qdet
  rw [sub_mul, mul_sub, mul_assoc, h1, smul_mul_assoc, mul_smul_comm, h2]

/-- `det_q` commutes with `c`. -/
theorem qdet_comm_c : g.qdet * g.c = g.c * g.qdet := by
  have h1 : g.a * (g.d * g.c) = g.c * (g.a * g.d) := by
    have hcd' : g.d * g.c = g.qi • (g.c * g.d) := by
      rw [g.hcd, smul_smul, g.qi_mul_q, one_smul]
    calc
      g.a * (g.d * g.c) = g.a * (g.qi • (g.c * g.d)) := by rw [hcd']
      _ = g.qi • ((g.a * g.c) * g.d) := by rw [mul_smul_comm, mul_assoc]
      _ = g.qi • ((g.q • (g.c * g.a)) * g.d) := by rw [g.hac]
      _ = (g.qi * g.q) • (g.c * (g.a * g.d)) := by rw [smul_mul_assoc, smul_smul, mul_assoc]
      _ = g.c * (g.a * g.d) := by rw [g.qi_mul_q, one_smul]
  have h2 : (g.b * g.c) * g.c = g.c * (g.b * g.c) := by
    calc
      (g.b * g.c) * g.c = (g.c * g.b) * g.c := by rw [g.hbc]
      _ = g.c * (g.b * g.c) := by rw [mul_assoc]
  unfold qdet
  rw [sub_mul, mul_sub, mul_assoc, h1, smul_mul_assoc, mul_smul_comm, h2]

/-- `det_q` commutes with `d`. -/
theorem qdet_comm_d : g.qdet * g.d = g.d * g.qdet := by
  calc
    g.qdet * g.d = (g.d * g.a - g.qi • (g.b * g.c)) * g.d := by rw [g.qdet_eq_da_sub]
    _ = g.d * (g.a * g.d) - g.qi • ((g.b * g.c) * g.d) := by
      rw [sub_mul, mul_assoc, smul_mul_assoc]
    _ = g.d * (g.a * g.d) - (g.qi * g.q ^ 2) • (g.d * (g.b * g.c)) := by
      rw [g.bc_mul_d, smul_smul]
    _ = g.d * (g.a * g.d) - g.q • (g.d * (g.b * g.c)) := by
      have hsc : g.qi * g.q ^ 2 = g.q := by
        linear_combination g.q * g.hq
      rw [hsc]
    _ = g.d * g.qdet := by
      unfold qdet
      rw [mul_sub, mul_smul_comm]

end SLq2Gen

end FRT

section BraidedJet

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- Generators of the Route 4 braided-symmetric 4D first-jet algebra `BM_q(2)`
(Majid braided Minkowski space / Woronowicz `4D_+` first-order braided jet) over an
arbitrary `[CommRing R]`. -/
structure BraidedJetGen (R : Type*) [CommRing R] (A : Type*) [Ring A] [Algebra R A] where
  q : R
  qi : R
  hq : q * qi = 1
  a : A
  b : A
  c : A
  d : A
  hba : b * a = (q ^ 2) • (a * b)
  hca : c * a = (qi ^ 2) • (a * c)
  hda : d * a = a * d
  hdb : d * b - b * d = (1 - qi ^ 2) • (a * b)
  hcd : c * d - d * c = (1 - qi ^ 2) • (c * a)
  hbc : b * c - c * b = (1 - qi ^ 2) • (a * d - a * a)

namespace BraidedJetGen

variable (g : BraidedJetGen R A)

lemma qi_mul_q : g.qi * g.q = 1 := by
  rw [mul_comm, g.hq]

lemma q2_mul_qi2 : g.q ^ 2 * g.qi ^ 2 = 1 := by
  linear_combination (g.q * g.qi + 1) * g.hq

lemma qi2_mul_q2 : g.qi ^ 2 * g.q ^ 2 = 1 := by
  rw [mul_comm, g.q2_mul_qi2]

lemma db_eq : g.d * g.b = g.b * g.d + (1 - g.qi ^ 2) • (g.a * g.b) :=
  eq_add_of_sub_eq' g.hdb

lemma dc_eq : g.d * g.c = g.c * g.d - (1 - g.qi ^ 2) • (g.c * g.a) := by
  have h := g.hcd
  exact eq_sub_of_add_eq' (by rw [← h]; abel)

lemma bc_eq : g.b * g.c = g.c * g.b + (1 - g.qi ^ 2) • (g.a * g.d - g.a * g.a) :=
  eq_add_of_sub_eq' g.hbc

/-- The braided-symmetric central energy-time coordinate `x₀ := q⁻¹ a + q d`. -/
def x0 : A := g.qi • g.a + g.q • g.d

/-- The longitudinal spatial coordinate `x₃ := q⁻¹ a - q d`. -/
def x3 : A := g.qi • g.a - g.q • g.d

/-- The braided determinant (Minkowski quadratic Casimir) `det_B := a d - q² c b`. -/
def detB : A := g.a * g.d - (g.q ^ 2) • (g.c * g.b)

/-- `x₀` commutes with `a`. -/
theorem x0_comm_a : g.x0 * g.a = g.a * g.x0 := by
  unfold x0
  rw [add_mul, mul_add, smul_mul_assoc, smul_mul_assoc, mul_smul_comm, mul_smul_comm, g.hda]

/-- `x₀` commutes with `d`. -/
theorem x0_comm_d : g.x0 * g.d = g.d * g.x0 := by
  unfold x0
  rw [add_mul, mul_add, smul_mul_assoc, smul_mul_assoc, mul_smul_comm, mul_smul_comm, g.hda]

/-- `x₀` commutes with `b`. -/
theorem x0_comm_b : g.x0 * g.b = g.b * g.x0 := by
  unfold x0
  rw [add_mul, mul_add, smul_mul_assoc, smul_mul_assoc, mul_smul_comm, mul_smul_comm]
  rw [g.db_eq, g.hba, smul_add, smul_smul, smul_smul]
  have hsc1 : g.qi + g.q * (1 - g.qi ^ 2) = g.q := by
    linear_combination -g.qi * g.hq
  have hsc2 : g.qi * g.q ^ 2 = g.q := by
    linear_combination g.q * g.hq
  rw [hsc2]
  calc
    g.qi • (g.a * g.b) + (g.q • (g.b * g.d) + (g.q * (1 - g.qi ^ 2)) • (g.a * g.b))
        = (g.qi + g.q * (1 - g.qi ^ 2)) • (g.a * g.b) + g.q • (g.b * g.d) := by
          rw [add_smul]; abel
    _ = g.q • (g.a * g.b) + g.q • (g.b * g.d) := by rw [hsc1]

/-- `x₀` commutes with `c`. -/
theorem x0_comm_c : g.x0 * g.c = g.c * g.x0 := by
  unfold x0
  rw [add_mul, mul_add, smul_mul_assoc, smul_mul_assoc, mul_smul_comm, mul_smul_comm]
  rw [g.dc_eq, g.hca, smul_sub]
  simp only [smul_smul]
  have hsc : g.qi - g.q * ((1 - g.qi ^ 2) * g.qi ^ 2) = g.qi * g.qi ^ 2 := by
    linear_combination (g.qi ^ 3 - g.qi) * g.hq
  calc
    g.qi • (g.a * g.c) + (g.q • (g.c * g.d) - (g.q * ((1 - g.qi ^ 2) * g.qi ^ 2)) • (g.a * g.c))
        = (g.qi - g.q * ((1 - g.qi ^ 2) * g.qi ^ 2)) • (g.a * g.c) + g.q • (g.c * g.d) := by
          rw [sub_smul]; abel
    _ = (g.qi * g.qi ^ 2) • (g.a * g.c) + g.q • (g.c * g.d) := by rw [hsc]

/-- Auxiliary commutation `(c * b) * a = a * (c * b)`. -/
lemma cb_mul_a : (g.c * g.b) * g.a = g.a * (g.c * g.b) := by
  calc
    (g.c * g.b) * g.a = g.c * (g.b * g.a) := by rw [mul_assoc]
    _ = g.c * ((g.q ^ 2) • (g.a * g.b)) := by rw [g.hba]
    _ = (g.q ^ 2) • ((g.c * g.a) * g.b) := by rw [mul_smul_comm, mul_assoc]
    _ = (g.q ^ 2) • (((g.qi ^ 2) • (g.a * g.c)) * g.b) := by rw [g.hca]
    _ = (g.q ^ 2 * g.qi ^ 2) • (g.a * (g.c * g.b)) := by rw [smul_mul_assoc, smul_smul, mul_assoc]
    _ = g.a * (g.c * g.b) := by rw [g.q2_mul_qi2, one_smul]

/-- `det_B` commutes with `a`. -/
theorem detB_comm_a : g.detB * g.a = g.a * g.detB := by
  unfold detB
  rw [sub_mul, mul_sub, mul_assoc, g.hda, ← mul_assoc, smul_mul_assoc, mul_smul_comm, g.cb_mul_a]

/-- `det_B` commutes with `b`. -/
theorem detB_comm_b : g.detB * g.b = g.b * g.detB := by
  have h1 : g.a * (g.d * g.b) = g.a * (g.b * g.d) + (1 - g.qi ^ 2) • (g.a * (g.a * g.b)) := by
    rw [g.db_eq, mul_add, mul_smul_comm]
  have h2 : g.b * (g.a * g.d) = (g.q ^ 2) • (g.a * (g.b * g.d)) := by
    calc
      g.b * (g.a * g.d) = (g.b * g.a) * g.d := by rw [mul_assoc]
      _ = ((g.q ^ 2) • (g.a * g.b)) * g.d := by rw [g.hba]
      _ = (g.q ^ 2) • (g.a * (g.b * g.d)) := by rw [smul_mul_assoc, mul_assoc]
  have h3 : g.b * (g.c * g.b) = (g.c * g.b) * g.b +
      (1 - g.qi ^ 2) • (g.a * (g.d * g.b) - g.a * (g.a * g.b)) := by
    calc
      g.b * (g.c * g.b) = (g.b * g.c) * g.b := by rw [mul_assoc]
      _ = (g.c * g.b + (1 - g.qi ^ 2) • (g.a * g.d - g.a * g.a)) * g.b := by rw [g.bc_eq]
      _ = (g.c * g.b) * g.b + (1 - g.qi ^ 2) • (g.a * (g.d * g.b) - g.a * (g.a * g.b)) := by
        rw [add_mul, smul_mul_assoc, sub_mul, mul_assoc, mul_assoc, mul_assoc]
  have h4 : g.q ^ 2 * (1 - g.qi ^ 2) = g.q ^ 2 - 1 := by
    linear_combination -(g.q * g.qi + 1) * g.hq
  have h5 : (g.q ^ 2 - 1) * (1 - g.qi ^ 2) = (g.q ^ 2 - 1) - (1 - g.qi ^ 2) := by
    linear_combination -(g.q * g.qi + 1) * g.hq
  calc
    g.detB * g.b = g.a * (g.d * g.b) - (g.q ^ 2) • ((g.c * g.b) * g.b) := by
      unfold detB; rw [sub_mul, mul_assoc, smul_mul_assoc]
    _ = g.a * (g.b * g.d) + (1 - g.qi ^ 2) • (g.a * (g.a * g.b)) -
        (g.q ^ 2) • ((g.c * g.b) * g.b) := by rw [h1]
    _ = (g.q ^ 2) • (g.a * (g.b * g.d)) -
        (g.q ^ 2) • ((g.c * g.b) * g.b +
          (1 - g.qi ^ 2) • (g.a * (g.b * g.d) + (1 - g.qi ^ 2) • (g.a * (g.a * g.b)) -
            g.a * (g.a * g.b))) := by
      rw [smul_add, smul_smul, h4, smul_sub, smul_add, smul_smul, h5]
      simp only [sub_smul, one_smul]
      abel
    _ = g.b * (g.a * g.d) - (g.q ^ 2) • (g.b * (g.c * g.b)) := by
      rw [← h1, ← h3, ← h2]
    _ = g.b * g.detB := by
      unfold detB; rw [mul_sub, mul_smul_comm]

/-- `det_B` commutes with `c`. -/
theorem detB_comm_c : g.detB * g.c = g.c * g.detB := by
  have h1 : g.a * (g.d * g.c) = g.a * (g.c * g.d) -
      ((1 - g.qi ^ 2) * g.qi ^ 2) • (g.a * (g.a * g.c)) := by
    rw [g.dc_eq, mul_sub, mul_smul_comm, g.hca, mul_smul_comm, smul_smul]
  have h2 : g.c * (g.a * g.d) = (g.qi ^ 2) • (g.a * (g.c * g.d)) := by
    calc
      g.c * (g.a * g.d) = (g.c * g.a) * g.d := by rw [mul_assoc]
      _ = ((g.qi ^ 2) • (g.a * g.c)) * g.d := by rw [g.hca]
      _ = (g.qi ^ 2) • (g.a * (g.c * g.d)) := by rw [smul_mul_assoc, mul_assoc]
  have h3 : (g.c * g.b) * g.c = g.c * (g.c * g.b) +
      ((1 - g.qi ^ 2) * g.qi ^ 2) • (g.a * (g.c * g.d) - (g.qi ^ 2) • (g.a * (g.a * g.c))) := by
    have hc_aa : g.c * (g.a * g.a) = (g.qi ^ 2 * g.qi ^ 2) • (g.a * (g.a * g.c)) := by
      calc
        g.c * (g.a * g.a) = (g.c * g.a) * g.a := by rw [mul_assoc]
        _ = ((g.qi ^ 2) • (g.a * g.c)) * g.a := by rw [g.hca]
        _ = (g.qi ^ 2) • (g.a * (g.c * g.a)) := by rw [smul_mul_assoc, mul_assoc]
        _ = (g.qi ^ 2) • (g.a * ((g.qi ^ 2) • (g.a * g.c))) := by rw [g.hca]
        _ = (g.qi ^ 2 * g.qi ^ 2) • (g.a * (g.a * g.c)) := by rw [mul_smul_comm, smul_smul]
    calc
      (g.c * g.b) * g.c = g.c * (g.b * g.c) := by rw [mul_assoc]
      _ = g.c * (g.c * g.b + (1 - g.qi ^ 2) • (g.a * g.d - g.a * g.a)) := by rw [g.bc_eq]
      _ = g.c * (g.c * g.b) + (1 - g.qi ^ 2) • (g.c * (g.a * g.d) - g.c * (g.a * g.a)) := by
        rw [mul_add, mul_smul_comm, mul_sub]
      _ = g.c * (g.c * g.b) + (1 - g.qi ^ 2) •
          ((g.qi ^ 2) • (g.a * (g.c * g.d)) - (g.qi ^ 2 * g.qi ^ 2) • (g.a * (g.a * g.c))) := by
        rw [h2, hc_aa]
      _ = g.c * (g.c * g.b) + ((1 - g.qi ^ 2) * g.qi ^ 2) •
          (g.a * (g.c * g.d) - (g.qi ^ 2) • (g.a * (g.a * g.c))) := by
        rw [smul_sub, smul_sub, smul_smul, smul_smul, smul_smul, mul_assoc]
  have h4 : g.q ^ 2 * ((1 - g.qi ^ 2) * g.qi ^ 2) = 1 - g.qi ^ 2 := by
    linear_combination (1 - g.qi ^ 2) * (g.q * g.qi + 1) * g.hq
  calc
    g.detB * g.c = g.a * (g.d * g.c) - (g.q ^ 2) • ((g.c * g.b) * g.c) := by
      unfold detB; rw [sub_mul, mul_assoc, smul_mul_assoc]
    _ = g.a * (g.c * g.d) - ((1 - g.qi ^ 2) * g.qi ^ 2) • (g.a * (g.a * g.c)) -
        (g.q ^ 2) • (g.c * (g.c * g.b) +
          ((1 - g.qi ^ 2) * g.qi ^ 2) • (g.a * (g.c * g.d) - (g.qi ^ 2) • (g.a * (g.a * g.c)))) := by
      rw [h1, h3]
    _ = (g.qi ^ 2) • (g.a * (g.c * g.d)) - (g.q ^ 2) • (g.c * (g.c * g.b)) := by
      rw [smul_add, smul_smul, h4, smul_sub, smul_smul, sub_smul, one_smul]
      abel
    _ = g.c * (g.a * g.d) - (g.q ^ 2) • (g.c * (g.c * g.b)) := by rw [← h2]
    _ = g.c * g.detB := by
      unfold detB; rw [mul_sub, mul_smul_comm]

/-- `det_B` commutes with `d`. -/
theorem detB_comm_d : g.detB * g.d = g.d * g.detB := by
  have hcb_d : (g.c * g.b) * g.d = g.d * (g.c * g.b) := by
    have h1 : g.c * (g.d * g.b) = g.c * (g.b * g.d) + (1 - g.qi ^ 2) • ((g.c * g.a) * g.b) := by
      rw [g.db_eq, mul_add, mul_smul_comm, mul_assoc]
    have h2 : g.d * (g.c * g.b) = g.c * (g.d * g.b) - (1 - g.qi ^ 2) • ((g.c * g.a) * g.b) := by
      calc
        g.d * (g.c * g.b) = (g.d * g.c) * g.b := by rw [mul_assoc]
        _ = (g.c * g.d - (1 - g.qi ^ 2) • (g.c * g.a)) * g.b := by rw [g.dc_eq]
        _ = g.c * (g.d * g.b) - (1 - g.qi ^ 2) • ((g.c * g.a) * g.b) := by
          rw [sub_mul, mul_assoc, smul_mul_assoc]
    rw [h2, h1, add_sub_cancel_right, mul_assoc]
  unfold detB
  rw [sub_mul, mul_sub, ← mul_assoc g.d, g.hda, smul_mul_assoc, mul_smul_comm, hcb_d]

/-- Exact braided Minkowski / mass-shell quadratic Casimir identity over any `[CommRing R]`:
`x₀² - x₃² - 4 q² c b = 4 det_B`. -/
theorem minkowski_casimir :
    g.x0 * g.x0 - g.x3 * g.x3 - (4 * g.q ^ 2) • (g.c * g.b) = (4 : R) • g.detB := by
  unfold x0 x3 detB
  have h1 : (g.qi • g.a + g.q • g.d) * (g.qi • g.a + g.q • g.d) =
      (g.qi ^ 2) • (g.a * g.a) + (2 : R) • (g.a * g.d) + (g.q ^ 2) • (g.d * g.d) := by
    rw [add_mul, mul_add, mul_add]
    simp only [smul_mul_assoc, mul_smul_comm, smul_smul, g.hda, g.qi_mul_q, g.hq, one_smul, sq]
    rw [two_smul]
    abel
  have h2 : (g.qi • g.a - g.q • g.d) * (g.qi • g.a - g.q • g.d) =
      (g.qi ^ 2) • (g.a * g.a) - (2 : R) • (g.a * g.d) + (g.q ^ 2) • (g.d * g.d) := by
    rw [sub_mul, mul_sub, mul_sub]
    simp only [smul_mul_assoc, mul_smul_comm, smul_smul, g.hda, g.qi_mul_q, g.hq, one_smul, sq]
    rw [two_smul]
    abel
  rw [h1, h2, smul_sub, ← smul_smul]
  have h4 : (2 : R) • (g.a * g.d) + (2 : R) • (g.a * g.d) = (4 : R) • (g.a * g.d) := by
    rw [← add_smul]
    congr 1
    ring
  have hdiff :
      ((g.qi ^ 2) • (g.a * g.a) + (2 : R) • (g.a * g.d) + (g.q ^ 2) • (g.d * g.d)) -
      ((g.qi ^ 2) • (g.a * g.a) - (2 : R) • (g.a * g.d) + (g.q ^ 2) • (g.d * g.d)) =
      (4 : R) • (g.a * g.d) := by
    rw [← h4]; abel
  rw [hdiff]

end BraidedJetGen

/-- Non-vacuity: the commutative specialization `q = 1` gives an explicit instance of
`BraidedJetGen R R` for any `[CommRing R]` and any `a, b, c, d : R`. -/
def braidedJetCommModel (a b c d : R) : BraidedJetGen R R where
  q := 1
  qi := 1
  hq := one_mul 1
  a := a
  b := b
  c := c
  d := d
  hba := by simp [mul_comm]
  hca := by simp [mul_comm]
  hda := mul_comm d a
  hdb := by simp [mul_comm]
  hcd := by simp [mul_comm]
  hbc := by simp [mul_comm]

end BraidedJet

end QOU.QuantumGroup.Route4BraidedJet
