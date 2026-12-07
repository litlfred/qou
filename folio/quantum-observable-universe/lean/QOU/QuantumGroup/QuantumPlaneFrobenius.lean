/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic
import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.MvPolynomial.Basic

/-!
# Linear symmetries of the quantum plane, and the quantum Frobenius centre

Owner, 2026-12-07 03:04Z: *"Keep trying to derive it"* (a quantum function ring on Bring, and
the Galois ↔ Hopf–Galois equivalence beyond special `q`). Preregistration: §7 P1, P2 of
`docs/audits/2026-12-07-podles-bring-galois-connection.md`; results §8.

## P1: which linear maps preserve `u v = q v u`

In any `R`-algebra with `u v = q v u`, put `U = a u + b v`, `V = c u + d v`. Then
(`subst_defect`)

  `U V − q V U = (1 − q) a c · u² + (1 − q²) b c · v u + (1 − q) b d · v²`.

So if `u², vu, v²` are linearly independent (true in the quantum plane; its PBW basis is cited,
not proved here), the substitution preserves the relation iff the three coefficients vanish
(`subst_preserves_iff`). Over a domain (`subst_forces`):

* a substitution with `a c ≠ 0` or `b d ≠ 0` (every non-monomial matrix, e.g. the icosahedral
  rotations of order 3 and 5 off the pole axis) forces `q = 1`;
* one with `b c ≠ 0` (the antidiagonal half-turn) forces `q² = 1`.

And the half-turn `(u, v) ↦ (−v, u)` sends the relation to `U V = q⁻¹ V U` (`half_turn_inverts`):
it is a symmetry of `O_q` only twisted by the Galois automorphism `q ↦ q⁻¹`.

**So no non-monomial linear substitution, in particular no icosahedral rotation of order 3, acts
on the quantum plane unless `q = 1`.** At `q = −1` only monomial maps act. Podleś's icosahedral
quantum subgroups of `SU_{−1}(2)` (CMP 170 (1995), Prop. 2.4(h)) are therefore not linear
symmetries of the quantum plane.

## P2: the Frobenius centre at a root of unity

`pow_comm`: `uⁿ vᵐ = q^{nm} vᵐ uⁿ`. In the quantum plane `QPlane R q` (the free algebra on `u, v`
modulo `u v = q v u`), if `q^N = 1` then `u^N` and `v^N` are central (`uN_central`, `vN_central`):
an element commuting with both generators commutes with everything (`commute_of_gens`).
`frobenius`: the `R`-algebra map `R[s, t] → Z(QPlane R q)` into the centre, `s ↦ u^N`,
`t ↦ v^N` (`frobenius_X`). At `q = e^{iπ/5}`, `N = 10`.

This is the hook for a quantum function ring on Bring: Bring's coordinate ring is a commutative
`R[s, t]`-algebra through its degree-3 projection, and it base-changes along `frobenius` to a
noncommutative algebra. The classical `A₅` acts on `R[s, t]` (through the Frobenius-twisted
coordinates `u^N, v^N`) and on Bring, but by P1 not on `QPlane R q` itself. Labels: P1 and P2 are
Derived; reading the base change as "the" quantum Bring ring is a **Reading**.

Ring arithmetic only. No measured value enters.
-/

namespace QOU.QuantumGroup.QuantumPlaneFrobenius

section Subst

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The defect of a linear substitution, in the basis `u², vu, v²`. -/
theorem subst_defect {q a b c d : R} {u v : A} (h : u * v = q • (v * u)) :
    (a • u + b • v) * (c • u + d • v) - q • ((c • u + d • v) * (a • u + b • v)) =
      ((1 - q) * a * c) • (u * u) + ((1 - q ^ 2) * b * c) • (v * u) +
        ((1 - q) * b * d) • (v * v) := by
  simp only [add_mul, mul_add, smul_mul_smul_comm, h, smul_add]
  module

/-- Under linear independence of `u², vu, v²`, the relation is preserved iff the three
coefficients vanish. -/
theorem subst_preserves_iff {q a b c d : R} {u v : A} (h : u * v = q • (v * u))
    (hli : LinearIndependent R ![u * u, v * u, v * v]) :
    (a • u + b • v) * (c • u + d • v) = q • ((c • u + d • v) * (a • u + b • v)) ↔
      (1 - q) * a * c = 0 ∧ (1 - q ^ 2) * b * c = 0 ∧ (1 - q) * b * d = 0 := by
  rw [← sub_eq_zero, subst_defect h]
  constructor
  · intro h0
    have := (Fintype.linearIndependent_iff.1 hli)
      ![(1 - q) * a * c, (1 - q ^ 2) * b * c, (1 - q) * b * d]
      (by simpa [Fin.sum_univ_three] using h0)
    exact ⟨this 0, this 1, this 2⟩
  · rintro ⟨h1, h2, h3⟩
    rw [h1, h2, h3]; simp

/-- Over a domain: a substitution with `ac ≠ 0` or `bd ≠ 0` forces `q = 1`; one with `bc ≠ 0`
forces `q² = 1`. -/
theorem subst_forces [IsDomain R] {q a b c d : R} {u v : A} (h : u * v = q • (v * u))
    (hli : LinearIndependent R ![u * u, v * u, v * v])
    (hpres : (a • u + b • v) * (c • u + d • v) = q • ((c • u + d • v) * (a • u + b • v))) :
    (a * c ≠ 0 → q = 1) ∧ (b * d ≠ 0 → q = 1) ∧ (b * c ≠ 0 → q ^ 2 = 1) := by
  obtain ⟨h1, h2, h3⟩ := (subst_preserves_iff h hli).1 hpres
  refine ⟨fun hac => ?_, fun hbd => ?_, fun hbc => ?_⟩
  · rw [mul_assoc] at h1
    have := (mul_eq_zero.1 h1).resolve_right hac
    linear_combination -this
  · rw [mul_assoc] at h3
    have := (mul_eq_zero.1 h3).resolve_right hbd
    linear_combination -this
  · rw [mul_assoc] at h2
    have := (mul_eq_zero.1 h2).resolve_right hbc
    linear_combination -this

/-- The half-turn `(u, v) ↦ (−v, u)` sends `u v = q v u` to `U V = q⁻¹ V U`. -/
theorem half_turn_inverts {q qi : R} {u v : A} (h : u * v = q • (v * u)) (hi : qi * q = 1) :
    (-v) * u = qi • (u * (-v)) := by
  have : v * u = qi • (u * v) := by rw [h, smul_smul, hi, one_smul]
  rw [neg_mul, mul_neg, smul_neg, this]

/-- `u vᵐ = q^m vᵐ u`. -/
theorem mul_pow_comm {q : R} {u v : A} (h : u * v = q • (v * u)) (m : ℕ) :
    u * v ^ m = q ^ m • (v ^ m * u) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [pow_succ, ← mul_assoc, ih, smul_mul_assoc, mul_assoc, h, mul_smul_comm, smul_smul,
      ← mul_assoc, pow_succ]

/-- `uⁿ vᵐ = q^{nm} vᵐ uⁿ`. -/
theorem pow_comm {q : R} {u v : A} (h : u * v = q • (v * u)) (n m : ℕ) :
    u ^ n * v ^ m = q ^ (n * m) • (v ^ m * u ^ n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, mul_assoc, mul_pow_comm h, mul_smul_comm, ← mul_assoc, ih, smul_mul_assoc,
      smul_smul, mul_assoc, ← pow_add, ← pow_succ]
    congr 2; ring

end Subst

section Plane

variable (R : Type*) [CommRing R]

/-- The relation `u v = q v u` on the free algebra on `u = 0`, `v = 1`. -/
inductive QRel (q : R) : FreeAlgebra R (Fin 2) → FreeAlgebra R (Fin 2) → Prop
  | uv : QRel q (FreeAlgebra.ι R 0 * FreeAlgebra.ι R 1) (q • (FreeAlgebra.ι R 1 * FreeAlgebra.ι R 0))

/-- The quantum plane `O_q(ℂ²)`. -/
abbrev QPlane (q : R) : Type _ := RingQuot (QRel R q)

variable {R} (q : R)

/-- The generators. -/
noncomputable def gen (i : Fin 2) : QPlane R q := RingQuot.mkAlgHom R (QRel R q) (FreeAlgebra.ι R i)

theorem gen_rel : gen q 0 * gen q 1 = q • (gen q 1 * gen q 0) := by
  unfold gen
  rw [← map_mul, ← map_mul, ← map_smul, RingQuot.mkAlgHom_rel R QRel.uv]

/-- An element commuting with both generators is central. -/
theorem commute_of_gens (z : QPlane R q) (h : ∀ i, Commute z (gen q i)) (x : QPlane R q) :
    Commute z x := by
  obtain ⟨f, rfl⟩ := RingQuot.mkAlgHom_surjective R (QRel R q) x
  induction f using FreeAlgebra.induction with
  | grade0 r => rw [AlgHom.commutes]; exact Algebra.commute_algebraMap_right r z
  | grade1 i => exact h i
  | mul a b ha hb => rw [map_mul]; exact ha.mul_right hb
  | add a b ha hb => rw [map_add]; exact ha.add_right hb

theorem uN_central {N : ℕ} (hN : q ^ N = 1) (x : QPlane R q) : Commute (gen q 0 ^ N) x := by
  refine commute_of_gens q _ (fun i => ?_) x
  fin_cases i
  · exact (Commute.refl _).pow_left N
  · show gen q 0 ^ N * gen q 1 = gen q 1 * gen q 0 ^ N
    have := pow_comm (gen_rel q) N 1
    rw [mul_one, hN, one_smul, pow_one] at this
    exact this

theorem vN_central {N : ℕ} (hN : q ^ N = 1) (x : QPlane R q) : Commute (gen q 1 ^ N) x := by
  refine commute_of_gens q _ (fun i => ?_) x
  fin_cases i
  · show gen q 1 ^ N * gen q 0 = gen q 0 * gen q 1 ^ N
    have := pow_comm (gen_rel q) 1 N
    rw [one_mul, hN, one_smul, pow_one] at this
    exact this.symm
  · exact (Commute.refl _).pow_left N

theorem genN_mem_center {N : ℕ} (hN : q ^ N = 1) (i : Fin 2) :
    gen q i ^ N ∈ Subalgebra.center R (QPlane R q) := by
  rw [Subalgebra.mem_center_iff]
  intro g
  fin_cases i
  · exact (uN_central q hN g).eq.symm
  · exact (vN_central q hN g).eq.symm

/-- The Frobenius map `R[s, t] → Z(QPlane R q)`, `s ↦ u^N`, `t ↦ v^N`, into the centre. -/
noncomputable def frobenius (N : ℕ) (hN : q ^ N = 1) :
    MvPolynomial (Fin 2) R →ₐ[R] Subalgebra.center R (QPlane R q) :=
  MvPolynomial.aeval fun i => ⟨gen q i ^ N, genN_mem_center q hN i⟩

theorem frobenius_X (N : ℕ) (hN : q ^ N = 1) (i : Fin 2) :
    (frobenius q N hN (MvPolynomial.X i) : QPlane R q) = gen q i ^ N := by
  simp [frobenius]

end Plane

end QOU.QuantumGroup.QuantumPlaneFrobenius
