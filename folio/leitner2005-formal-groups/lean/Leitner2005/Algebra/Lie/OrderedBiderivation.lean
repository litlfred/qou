-- TODO upstream: Mathlib.Algebra.MvPolynomial.Biderivation
import Mathlib.Algebra.MvPolynomial.Derivation
import Mathlib.NumberTheory.Padics.PadicVal.Basic

/-!
# The bi-derivation of a polynomial ring with prescribed values on the variables

For a family `c : σ → σ → R[σ]`, `polyBider c` is the `R`-bilinear map `Π` on `R[σ]` that is a
derivation in each slot and has `Π(X_a, X_b) = c a b`. The set `σ` of variables may be infinite.
On monomials (`polyBider_monomial`)

  `Π(X^m, X^n) = Σ_{a, b} m_a n_b X^{m − ε_a} X^{n − ε_b} c a b`.

`Nat.digit_add_of_not_dvd_choose` is the form of Kummer's theorem used with it: if `p` does not
divide `C(m + n, m)`, then no carry occurs when `m` and `n` are added in base `p`, so digits add.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, (2.2.2), Prop. 6.2.5.
-/

namespace PoissonAlgebra

open MvPolynomial

noncomputable section

variable {R : Type*} [CommRing R] {σ : Type*} (c : σ → σ → MvPolynomial σ R)

/-- The first slot of `Π`, against the variable `X_b`. -/
def polyBiderLeft (b : σ) : Derivation R (MvPolynomial σ R) (MvPolynomial σ R) :=
  mkDerivation R fun a => c a b

/-- The bi-derivation `Π` of `R[σ]` with `Π(X_a, X_b) = c a b`. -/
def polyBider : MvPolynomial σ R →ₗ[R] MvPolynomial σ R →ₗ[R] MvPolynomial σ R :=
  LinearMap.mk₂ R (fun f g => mkDerivation R (fun b => polyBiderLeft c b f) g)
    (fun f f' g => by
      have : mkDerivation R (fun b => polyBiderLeft c b (f + f')) =
          mkDerivation R (fun b => polyBiderLeft c b f) +
            mkDerivation R (fun b => polyBiderLeft c b f') :=
        derivation_ext fun b => by simp
      exact congrArg (fun D => D g) this)
    (fun r f g => by
      have : mkDerivation R (fun b => polyBiderLeft c b (r • f)) =
          r • mkDerivation R (fun b => polyBiderLeft c b f) :=
        derivation_ext fun b => by simp
      exact congrArg (fun D => D g) this)
    (fun _ _ _ => map_add _ _ _) fun _ _ _ => Derivation.map_smul _ _ _

lemma polyBider_apply (f g : MvPolynomial σ R) :
    polyBider c f g = mkDerivation R (fun b => polyBiderLeft c b f) g := rfl

@[simp] lemma polyBider_X_X (a b : σ) : polyBider c (X a) (X b) = c a b := by
  simp [polyBider_apply, polyBiderLeft]

/-- Second slot: `Π(f, g g') = g Π(f, g') + Π(f, g) g'`. -/
theorem polyBider_mul_right (f g g' : MvPolynomial σ R) :
    polyBider c f (g * g') = g * polyBider c f g' + polyBider c f g * g' := by
  rw [polyBider_apply, Derivation.leibniz, smul_eq_mul, smul_eq_mul, mul_comm g']
  rfl

/-- First slot: `Π(f f', g) = f Π(f', g) + Π(f, g) f'`. -/
theorem polyBider_mul_left (f f' g : MvPolynomial σ R) :
    polyBider c (f * f') g = f * polyBider c f' g + polyBider c f g * f' := by
  have : mkDerivation R (fun b => polyBiderLeft c b (f * f')) =
      f • mkDerivation R (fun b => polyBiderLeft c b f') +
        f' • mkDerivation R (fun b => polyBiderLeft c b f) :=
    derivation_ext fun b => by simp [Derivation.leibniz]
  rw [polyBider_apply, this, mul_comm (polyBider c f g)]
  rfl

/-- `Π` on monomials. -/
theorem polyBider_monomial (m n : σ →₀ ℕ) :
    polyBider c (monomial m 1) (monomial n 1) =
      n.sum fun b j => m.sum fun a i =>
        ((i * j : ℕ) : R) • (monomial (m - Finsupp.single a 1) 1 *
          monomial (n - Finsupp.single b 1) 1 * c a b) := by
  rw [polyBider_apply, mkDerivation_monomial, one_smul]
  refine Finsupp.sum_congr fun b _ => ?_
  rw [polyBiderLeft, mkDerivation_monomial, one_smul, smul_eq_mul, Finsupp.mul_sum]
  refine Finsupp.sum_congr fun a _ => ?_
  have h : ∀ (s : σ →₀ ℕ) (k : ℕ), (monomial s (k : R)) = C (k : R) * monomial s 1 := by
    intro s k; rw [C_mul_monomial, mul_one]
  rw [h, h (m - _), smul_eq_mul, smul_eq_C_mul, Nat.cast_mul, C_mul]
  ring

end

end PoissonAlgebra

/-- The digit `r` in base `p`, from the residues modulo `p ^ r` and `p ^ (r + 1)`. -/
lemma Nat.mod_pow_succ_eq_add_digit (p n r : ℕ) :
    n % p ^ (r + 1) = n % p ^ r + p ^ r * (n / p ^ r % p) := Nat.mod_pow_succ

/-- **No carries (Kummer).** If the prime `p` does not divide `C(m + n, m)`, then the base-`p`
digits of `m + n` are the sums of those of `m` and `n`. -/
theorem Nat.digit_add_of_not_dvd_choose {p : ℕ} [hp : Fact p.Prime] {m n : ℕ}
    (h : ¬ p ∣ (m + n).choose m) (r : ℕ) :
    (m + n) / p ^ r % p = m / p ^ r % p + n / p ^ r % p := by
  have hpos : ∀ i, 0 < p ^ i := fun i => pow_pos hp.out.pos i
  have hno : ∀ i, m % p ^ i + n % p ^ i < p ^ i := by
    intro i
    rcases Nat.eq_zero_or_pos i with rfl | hi
    · simp [Nat.mod_one]
    by_contra hc
    push_neg at hc
    have hk := padicValNat_choose' (p := p) (n := n) (k := m)
      (b := max (Nat.log p (n + m) + 1) (i + 1)) (lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _))
    rw [add_comm n m, padicValNat.eq_zero_of_not_dvd h] at hk
    have := Finset.card_eq_zero.mp hk.symm
    exact Finset.notMem_empty i (this ▸ Finset.mem_filter.mpr
      ⟨Finset.mem_Ico.mpr ⟨hi, lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)⟩, hc⟩)
  have hdiv : (m + n) / p ^ r = m / p ^ r + n / p ^ r := by
    rw [Nat.add_div (hpos r), if_neg (not_le.mpr (hno r)), add_zero]
  have hlt : m / p ^ r % p + n / p ^ r % p < p := by
    have h1 := hno (r + 1)
    rw [Nat.mod_pow_succ_eq_add_digit, Nat.mod_pow_succ_eq_add_digit p n, pow_succ] at h1
    by_contra hc
    push_neg at hc
    have := Nat.mul_le_mul_left (p ^ r) hc
    rw [Nat.mul_add] at this
    generalize m % p ^ r = x at h1
    generalize n % p ^ r = y at h1
    omega
  rw [hdiv, Nat.add_mod, Nat.mod_eq_of_lt hlt]
