import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra

/-!
# Backing for `prop:pauli-factor-wedderburn`

The Hecke algebra is the canonical two-parameter σ-form `QOU.SchurWeyl.Hecke R q q' m`
(presentation C of the 2026-12-07 owner ruling; `σᵢ² = (q − q')σᵢ + q q'`, which is
`σᵢ² = (q − q⁻¹)σᵢ + 1` once `q q' = 1`). Its two one-dimensional blocks are the trivial
character `ε₊(σᵢ) = q` (`trivialChar`) and the sign character `ε₋(σᵢ) = −q⁻¹`
(`signChar`, the image of `ε₊` under the Goldman–Iwahori involution `σᵢ ↦ −σᵢ⁻¹`). Both are
`R`-algebra maps out of the Hecke algebra, built by its universal property, so they are
characters of `H_n(R, q)`.

For a braid word with `p` positive letters `σᵢ` and `m` negative letters `σᵢ⁻¹`
(writhe `w = p − m`), `ε₊ = q^p q⁻ᵐ` and `ε₋ = (−q⁻¹)^p (−q)^m`, so

  `ε₋(β) = (−1)^{p+m} · q⁻²ᵖ · q²ᵐ · ε₊(β) = (−1)^w q^{−2w} ε₊(β)`

(`sign_eq_pauli_mul_triv`), the division-free form of the boxed ratio. The factor
`(−1)^{p+m} q⁻²ᵖ q²ᵐ` is a unit (`pauliFactor_mul_inv`) and `ε₊(β)` is a unit
(`triv_mul_inv`), so the ratio is defined for every braid, never vanishes, and
depends on `p, m` only through `w` (`pauliFactor_eq_of_writhe`).

The Pauli factor itself is the ratio of the block integrals `∫ e_{(1ⁿ)} β` and
`∫ e_{(n)} β`. On a one-dimensional block the idempotent absorbs `β` as its character
value, so the integrals are the character values times the block weights `∫ e_λ`, and
`pauli_factor_wedderburn` states the ratio identity without division.

Base ring: generic `[CommRing R]` with `q * q⁻¹ = 1` written `q * q' = 1`; no division.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/pauli-factor-wedderburn.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.PauliFactorWedderburn

open QOU.SchurWeyl

variable {R : Type*} [CommRing R] {m : ℕ} {q q' : R}

/-- The positive crossing `σᵢ`. -/
def gen (i : Fin m) : Hecke R q q' m := Hecke.σ R q q' m i

/-- The negative crossing `σᵢ⁻¹ = σᵢ − h`, `h = q − q⁻¹`. -/
def genInv (i : Fin m) : Hecke R q q' m := gen i - algebraMap R _ (q - q')

theorem gen_mul_genInv (hq : q * q' = 1) (i : Fin m) :
    gen (q := q) (q' := q') i * genInv i = 1 := by
  have h := Hecke.σ_mul_σInv R q q' m hq i
  simpa [gen, genInv, Hecke.σInv, Algebra.algebraMap_eq_smul_one] using h

theorem genInv_mul_gen (hq : q * q' = 1) (i : Fin m) :
    genInv (q := q) (q' := q') i * gen i = 1 := by
  have h := Hecke.σInv_mul_σ R q q' m hq i
  simpa [gen, genInv, Hecke.σInv, Algebra.algebraMap_eq_smul_one] using h

/-- The trivial character `ε₊(σᵢ) = q`, an `R`-algebra map `H_n(R, q) → R`. -/
def trivialChar (_hq : q * q' = 1) : Hecke R q q' m →ₐ[R] R :=
  Hecke.lift R q q' m (fun _ => q) (fun _ => by simp only [smul_eq_mul]; ring)
    (fun _ _ => by ring) (fun _ _ _ => by ring)

@[simp] theorem trivialChar_gen (hq : q * q' = 1) (i : Fin m) :
    trivialChar hq (gen (q := q) (q' := q') i) = q := by
  simp [trivialChar, gen]

/-- A braid word: a list of letters `(i, true) = σᵢ`, `(i, false) = σᵢ⁻¹`. -/
def wordVal : List (Fin m × Bool) → Hecke R q q' m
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

/-- The sign character `ε₋(σᵢ) = −q⁻¹`, an `R`-algebra map `H_n(R, q) → R`. -/
def signChar (_hq : q * q' = 1) : Hecke R q q' m →ₐ[R] R :=
  Hecke.lift R q q' m (fun _ => -q') (fun _ => by simp only [smul_eq_mul]; ring)
    (fun _ _ => by ring) (fun _ _ _ => by ring)

theorem signChar_gen (i : Fin m) : signChar hq (gen (q := q) (q' := q') i) = -q' := by
  simp [signChar, gen]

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

/-- **A block integral on a one-dimensional block.** If `e` absorbs `a` as the scalar
`c` (`e * a = c • e`, as the central idempotent of a one-dimensional block does), any
`R`-linear functional `τ` gives `τ (e * a) = c * τ e`. For two such blocks whose
scalars differ by the factor `P`, the block integrals satisfy the division-free ratio
identity below. -/
theorem block_integral_ratio {A : Type*} [Ring A] [Algebra R A] (τ : A →ₗ[R] R)
    (e₀ e₁ a : A) (c₀ c₁ P : R) (h₀ : e₀ * a = c₀ • e₀) (h₁ : e₁ * a = c₁ • e₁)
    (hc : c₁ = P * c₀) :
    τ (e₁ * a) * τ e₀ = P * (τ (e₀ * a) * τ e₁) := by
  rw [h₀, h₁, map_smul, map_smul, hc, smul_eq_mul, smul_eq_mul]
  ring

/-- **The Pauli factor as a ratio of block integrals.** Let `τ` be the Frobenius
integral and `e₀`, `e₁` the idempotents of the symmetric block `(n)` and the
alternating block `(1ⁿ)`, which absorb the Hecke algebra through the trivial and sign
characters. Then for every braid word `β` of writhe `w = p − m`,

  `∫ e₁ β · ∫ e₀ = (−1)^{p+m} q⁻²ᵖ q²ᵐ · ∫ e₀ β · ∫ e₁`,

the division-free form of `F_Pauli(β) = (−1)^w q^{−2w} · (∫ e₁)/(∫ e₀)`. -/
theorem pauli_factor_wedderburn (τ : Hecke R q q' m →ₗ[R] R) (e₀ e₁ : Hecke R q q' m)
    (h₀ : ∀ a, e₀ * a = trivialChar hq a • e₀) (h₁ : ∀ a, e₁ * a = signChar hq a • e₁)
    (w : List (Fin m × Bool)) :
    τ (e₁ * wordVal w) * τ e₀
      = pauliFactor q q' (nPos w) (nNeg w) * (τ (e₀ * wordVal w) * τ e₁) :=
  block_integral_ratio τ e₀ e₁ _ _ _ _ (h₀ _) (h₁ _) (sign_eq_pauli_mul_triv hq w)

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
