import QOU.Core.HeckeGoldmanIwahori

/-!
# Backing for `prop:pauli-factor-wedderburn`

The two one-dimensional blocks of `H_n(R, q)` are the trivial character
`ε₊(σᵢ) = q` (`QOU.GoldmanIwahori.trivialChar`) and the sign character
`ε₋(σᵢ) = −q⁻¹`, which is `ε₊ ∘ θ` for the Goldman–Iwahori involution
`θ(σᵢ) = −σᵢ⁻¹` (`QOU.GoldmanIwahori.theta`). Both are `R`-algebra maps out of the
Hecke algebra, so they are characters of `H_n(R, q)`.

For a braid word with `p` positive letters `σᵢ` and `m` negative letters `σᵢ⁻¹`
(writhe `w = p − m`), `ε₊ = q^p q⁻ᵐ` and `ε₋ = (−q⁻¹)^p (−q)^m`, so

  `ε₋(β) = (−1)^{p+m} · q⁻²ᵖ · q²ᵐ · ε₊(β) = (−1)^w q^{−2w} ε₊(β)`

(`sign_eq_pauli_mul_triv`), the division-free form of the boxed ratio. The factor
`(−1)^{p+m} q⁻²ᵖ q²ᵐ` is a unit (`pauliFactor_mul_inv`) and `ε₊(β)` is a unit
(`triv_mul_inv`), so the ratio is defined for every braid, never vanishes, and
depends on `p, m` only through `w` (`pauliFactor_eq_of_writhe`).

Base ring: generic `[CommRing R]` with `q * q⁻¹ = 1` written `q * q' = 1`; no division.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/pauli-factor-wedderburn.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.PauliFactorWedderburn

open QOU.GoldmanIwahori

variable {R : Type*} [CommRing R] {m : ℕ} {q q' : R}

/-- The negative crossing `σᵢ⁻¹ = σᵢ − h`, `h = q − q⁻¹`. -/
def genInv (i : Fin m) : Hecke R m q q' := gen i - algebraMap R _ (q - q')

theorem gen_mul_genInv (i : Fin m) : gen (q := q) (q' := q') i * genInv i = 1 := by
  rw [genInv, mul_sub, gen_sq, Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one]
  abel

theorem genInv_mul_gen (i : Fin m) : genInv (q := q) (q' := q') i * gen i = 1 := by
  rw [genInv, sub_mul, gen_sq, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  abel

/-- A braid word: a list of letters `(i, true) = σᵢ`, `(i, false) = σᵢ⁻¹`. -/
def wordVal : List (Fin m × Bool) → Hecke R m q q'
  | [] => 1
  | (i, true) :: w => gen i * wordVal w
  | (i, false) :: w => genInv i * wordVal w

/-- Number of positive letters. -/
def nPos : List (Fin m × Bool) → ℕ
  | [] => 0
  | (_, true) :: w => nPos w + 1
  | (_, false) :: w => nPos w

/-- Number of negative letters. -/
def nNeg : List (Fin m × Bool) → ℕ
  | [] => 0
  | (_, true) :: w => nNeg w
  | (_, false) :: w => nNeg w + 1

variable (hq : q * q' = 1)

/-- The sign character `ε₋ = ε₊ ∘ θ`, an `R`-algebra map `H_n(R, q) → R`. -/
def signChar : Hecke R m q q' →ₐ[R] R := (trivialChar hq).comp (theta (q := q) (q' := q')).toAlgHom

include hq in
theorem signChar_gen (i : Fin m) : signChar hq (gen (q := q) (q' := q') i) = -q' :=
  trivialChar_theta_gen hq i

include hq in
theorem signChar_genInv (i : Fin m) : signChar hq (genInv (q := q) (q' := q') i) = -q := by
  rw [genInv, map_sub, signChar_gen, AlgHom.commutes]
  simp only [Algebra.algebraMap_self, RingHom.id_apply]
  ring

include hq in
theorem trivialChar_genInv (i : Fin m) : trivialChar hq (genInv (q := q) (q' := q') i) = q' := by
  rw [genInv, map_sub, trivialChar_gen, AlgHom.commutes]
  simp only [Algebra.algebraMap_self, RingHom.id_apply]
  ring

/-- The Pauli factor `(−1)^{p+m} q⁻²ᵖ q²ᵐ`, that is `(−1)^w q^{−2w}` with `w = p − m`. -/
def pauliFactor (q q' : R) (p n : ℕ) : R := (-1) ^ (p + n) * q' ^ (2 * p) * q ^ (2 * n)

/-- **The two one-dimensional characters of a braid** differ by the Pauli factor. -/
theorem sign_eq_pauli_mul_triv :
    ∀ w : List (Fin m × Bool),
      signChar hq (wordVal (q := q) (q' := q') w)
        = pauliFactor q q' (nPos w) (nNeg w) * trivialChar hq (wordVal w)
  | [] => by simp [wordVal, nPos, nNeg, pauliFactor]
  | (i, true) :: w => by
      have ih := sign_eq_pauli_mul_triv w
      rw [wordVal, map_mul, map_mul, signChar_gen, trivialChar_gen, ih, nPos, nNeg]
      unfold pauliFactor
      linear_combination
        ((-1 : R) ^ (nPos w + nNeg w) * q' ^ (2 * nPos w) * q ^ (2 * nNeg w)
          * trivialChar hq (wordVal (q := q) (q' := q') w) * q') * hq
  | (i, false) :: w => by
      have ih := sign_eq_pauli_mul_triv w
      rw [wordVal, map_mul, map_mul, signChar_genInv, trivialChar_genInv, ih, nPos, nNeg]
      unfold pauliFactor
      linear_combination
        ((-1 : R) ^ (nPos w + nNeg w) * q' ^ (2 * nPos w) * q ^ (2 * nNeg w)
          * trivialChar hq (wordVal (q := q) (q' := q') w) * q) * hq

/-- **`ε₊(β)` is a unit**: its inverse is `q^m q⁻ᵖ`. -/
theorem triv_mul_inv :
    ∀ w : List (Fin m × Bool),
      trivialChar hq (wordVal (q := q) (q' := q') w) * (q' ^ nPos w * q ^ nNeg w) = 1
  | [] => by simp [wordVal, nPos, nNeg]
  | (i, true) :: w => by
      have ih := triv_mul_inv w
      rw [wordVal, map_mul, trivialChar_gen, nPos, nNeg, pow_succ]
      linear_combination (trivialChar hq (wordVal (q := q) (q' := q') w)
        * q' ^ nPos w * q ^ nNeg w) * hq + ih
  | (i, false) :: w => by
      have ih := triv_mul_inv w
      rw [wordVal, map_mul, trivialChar_genInv, nPos, nNeg, pow_succ]
      linear_combination (trivialChar hq (wordVal (q := q) (q' := q') w)
        * q' ^ nPos w * q ^ nNeg w) * hq + ih

include hq in
/-- **The Pauli factor is a unit**, with inverse `(−1)^{p+m} q²ᵖ q⁻²ᵐ`; in particular it
never vanishes when `1 ≠ 0`. -/
theorem pauliFactor_mul_inv (p n : ℕ) :
    pauliFactor q q' p n * ((-1) ^ (p + n) * q ^ (2 * p) * q' ^ (2 * n)) = 1 := by
  unfold pauliFactor
  have e : ((-1 : R) ^ (p + n) * q' ^ (2 * p) * q ^ (2 * n))
      * ((-1) ^ (p + n) * q ^ (2 * p) * q' ^ (2 * n))
      = ((-1) ^ (p + n) * (-1) ^ (p + n)) * (q * q') ^ (2 * p) * (q * q') ^ (2 * n) := by
    ring
  rw [e, hq, one_pow, one_pow, mul_one, mul_one, ← mul_pow]
  norm_num

include hq in
/-- **The Pauli factor depends only on the writhe**: words with the same `p − m` have
the same factor. -/
theorem pauliFactor_eq_of_writhe {p n p₂ n₂ : ℕ} (hw : p + n₂ = p₂ + n) :
    pauliFactor q q' p n = pauliFactor q q' p₂ n₂ := by
  unfold pauliFactor
  have hsign : (-1 : R) ^ (p + n) = (-1) ^ (p₂ + n₂) := by
    have h1 : (-1 : R) ^ (p + n) = (-1) ^ (p + n + 2 * n₂) := by
      rw [pow_add _ (p + n), pow_mul]; norm_num
    have h2 : (-1 : R) ^ (p₂ + n₂) = (-1) ^ (p₂ + n₂ + 2 * n) := by
      rw [pow_add _ (p₂ + n₂), pow_mul]; norm_num
    rw [h1, h2, show p + n + 2 * n₂ = p₂ + n₂ + 2 * n by omega]
  have hqq : ∀ a b c d : ℕ, a + d = c + b →
      q' ^ (2 * a) * q ^ (2 * b) = q' ^ (2 * c) * q ^ (2 * d) := by
    intro a b c d habcd
    have key : ∀ a b k : ℕ, q' ^ (2 * (a + k)) * q ^ (2 * (b + k)) = q' ^ (2 * a) * q ^ (2 * b) := by
      intro a b k
      have : q' ^ (2 * (a + k)) * q ^ (2 * (b + k))
          = q' ^ (2 * a) * q ^ (2 * b) * (q * q') ^ (2 * k) := by ring
      rw [this, hq, one_pow, mul_one]
    rcases le_total a c with hac | hca
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hac
      have hb : d = b + k := by omega
      rw [hb, key]
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hca
      have hd : b = d + k := by omega
      rw [hd, key]
  rw [hsign, mul_assoc, mul_assoc, hqq p n p₂ n₂ (by omega)]

end QOU.MassTheory.Backing.PauliFactorWedderburn
