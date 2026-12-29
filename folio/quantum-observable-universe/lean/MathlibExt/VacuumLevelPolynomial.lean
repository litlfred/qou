/-
Copyright (c) 2026 Carl Leitner. Released under CC BY 4.0.

# A monomial of the quantum plane generates a polynomial ring

In the quantum plane `QPlane q` (`x y = q y x`, `q` a unit), every monomial `z = y^b x^a` with
`(a, b) ≠ (0, 0)` has linearly independent powers: `z^n` is a unit times the basis monomial
`y^{nb} x^{na}`. So the subalgebra on the one letter `z` is a polynomial ring `R[z]`, never
`R[z]/(z²)`.

Reading for N20: if the ring of a slot level is the one-letter ring its weight element
generates inside the vacuum algebra `Vac(V) ≅ QPlane`, it is `R[z]`. Its Koszul dual is the
exterior algebra `Λ(ψ)`, `ψ² = 0`, of degree 1, so the level has a finite degree and the
factor `1 + x K_m`. This file covers monomials of `QPlane` itself; the paper's level elements
`(x⁻¹ y)^m x⁻¹` live in the quantum torus (`x` inverted), where the same argument runs on its
Laurent-monomial basis and is not formalised here.
-/
import MathlibContrib.QuantumAlgebra.QuantumPlanePBW

namespace MathlibExt.VacuumLevelPolynomial

open QuantumPlane

variable {R : Type*} [CommRing R]

/-- Moving `x^a` past `y^d` costs `q^{ad}`. -/
theorem gen0_pow_mul_gen1_pow (q : R) (a d : ℕ) :
    gen q 0 ^ a * gen q 1 ^ d = q ^ (a * d) • (gen q 1 ^ d * gen q 0 ^ a) := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [pow_succ', mul_assoc, ih, mul_smul_comm, ← mul_assoc, gen0_mul_gen1_pow, smul_mul_assoc,
      smul_smul, mul_assoc, ← pow_succ']
    congr 1
    rw [← pow_add]
    congr 1
    ring

/-- Product of two monomials: `mono (a, b) * mono (c, d) = q^{ad} • mono (a + c, b + d)`. -/
theorem mono_mul_mono (q : R) (a b c d : ℕ) :
    mono q (a, b) * mono q (c, d) = q ^ (a * d) • mono q (a + c, b + d) := by
  simp only [mono]
  rw [mul_assoc, ← mul_assoc (gen q 0 ^ a), gen0_pow_mul_gen1_pow, smul_mul_assoc,
    mul_smul_comm, ← mul_assoc, ← mul_assoc, ← pow_add, mul_assoc, ← pow_add]

/-- Powers of a monomial are unit multiples of monomials. -/
theorem mono_pow (q : Rˣ) (a b : ℕ) (n : ℕ) :
    ∃ u : Rˣ, mono (q : R) (a, b) ^ n = u • mono (q : R) (n * a, n * b) := by
  induction n with
  | zero => exact ⟨1, by simp [mono_zero]⟩
  | succ n ih =>
    obtain ⟨u, hu⟩ := ih
    refine ⟨u * q ^ (n * a * b), ?_⟩
    have hidx : ((n + 1) * a, (n + 1) * b) = (n * a + a, n * b + b) := by
      ext <;> simp only <;> ring
    rw [pow_succ, hu, smul_mul_assoc, mono_mul_mono, hidx, Units.smul_def, Units.smul_def,
      smul_smul, Units.val_mul, Units.val_pow_eq_pow_val]

/-- **A nonconstant monomial generates a polynomial ring.** Its powers are linearly
independent over `R`. In particular no power of it vanishes, and `z² ≠ 0` when `R` is
nontrivial: the one-letter ring on `z` is `R[z]`, not `R[z]/(z²)`. -/
theorem mono_powers_linearIndependent (q : Rˣ) (a b : ℕ) (hab : (a, b) ≠ (0, 0)) :
    LinearIndependent R (fun n : ℕ => mono (q : R) (a, b) ^ n) := by
  choose u hu using mono_pow q a b
  have hinj : Function.Injective (fun n : ℕ => (n * a, n * b)) := by
    intro m n h
    simp only [Prod.mk.injEq] at h
    rcases Nat.eq_zero_or_pos a with ha | ha
    · subst ha
      have hb : b ≠ 0 := by rintro rfl; exact hab rfl
      exact Nat.eq_of_mul_eq_mul_right (Nat.pos_of_ne_zero hb) h.2
    · exact Nat.eq_of_mul_eq_mul_right ha h.1
  have hli : LinearIndependent R (fun n : ℕ => mono (q : R) (n * a, n * b)) :=
    (mono_linearIndependent (q : R)).comp _ hinj
  have := hli.units_smul u
  convert this using 1
  funext n
  exact hu n

/-- `z² ≠ 0` for a nonconstant monomial over a nontrivial ring. -/
theorem mono_sq_ne_zero [Nontrivial R] (q : Rˣ) (a b : ℕ) (hab : (a, b) ≠ (0, 0)) :
    mono (q : R) (a, b) ^ 2 ≠ 0 :=
  (mono_powers_linearIndependent q a b hab).ne_zero 2

end MathlibExt.VacuumLevelPolynomial
