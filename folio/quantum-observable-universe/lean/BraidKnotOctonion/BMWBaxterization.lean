import BraidKnotOctonion.BMWAlgebra
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# The R-matrix with spectral parameter of the BMW algebra

Let `t_i`, `e_i` satisfy the relations of the BMW algebra with `z = ρ - ρ⁻¹`. Then

`Ř_i(x) = (x - 1)(x t_i - rρ t_i⁻¹) + z (1 - rρ) x`

satisfies the braid relation with spectral parameter,
`Ř_i(x) Ř_{i+1}(xy) Ř_i(y) = Ř_{i+1}(y) Ř_i(xy) Ř_{i+1}(x)` (`IsBMWRep.spectral_braid`). It is
quadratic in `x`, its coefficient of `x²` is `t_i` (`spectral_eq`), and `Ř_i(1)` is a scalar
(`spectral_one`). For the vector representations of `so(N)` and `sp(N)`, where `rρ = q^{2-N}` with
`ρ = q` and `rρ = q^{-2-N}` with `ρ = -q⁻¹`, this is the trigonometric R-matrix of type `B`, `C`,
`D` in the vector representation, whose leading coefficient is the `T(q)` of
Kohno's Theorem 1.2.8.

## Proof

Both sides are expanded into the fifteen elements that span the algebra on three strands. The
products that are not among them reduce by the defining relations, except `t₂ t₁ e₂`-type products
and `t₁ e₂ t₁`, which is `t₂⁻¹ e₁ t₂⁻¹` (`IsBMWRep.tet`).

-- Ref: [jimbo1986] M. Jimbo, "Quantum R matrix for the generalized Toda system", CMP 102 (1986)
-- Ref: [jones1990] V. F. R. Jones, "Baxterization", Int. J. Mod. Phys. B 4 (1990)
-- Ref: [cheng-ge-xue1991] Y. Cheng, M.-L. Ge, K. Xue, "Yang-Baxterization of braid group
--   representations", CMP 136 (1991)

## Base ring (§7c)

Any commutative ring.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- `Ř(x) = (x - 1)(x t - b t⁻¹) + z (1 - b) x`, with `t⁻¹ = t - z + z e`. -/
def spectral (z b : K) (t e : A) (x : K) : A :=
  (x - 1) • (x • t - b • (t - z • 1 + z • e)) + (z * (1 - b) * x) • (1 : A)

/-- **`Ř(x)` is quadratic in `x` with leading coefficient `t`.** -/
theorem spectral_eq (z b : K) (t e : A) (x : K) : spectral z b t e x =
    x ^ 2 • t + x • ((z * (1 - b)) • (1 : A) - t - b • (t - z • 1 + z • e)) +
      b • (t - z • 1 + z • e) := by
  rw [spectral]; module

/-- `Ř(1)` is a scalar. -/
theorem spectral_one (z b : K) (t e : A) : spectral z b t e 1 = (z * (1 - b)) • (1 : A) := by
  rw [spectral, sub_self, zero_smul, zero_add, mul_one]

namespace IsBMWRep

variable {m : ℕ} {z r r' δ : K} {t e : Fin m → A} (h : IsBMWRep m z r r' δ t e)
include h

lemma tinv_mul (i : Fin m) : (t i - z • 1 + z • e i) * t i = 1 := by
  rw [add_mul, sub_mul, h.skein, smul_mul_assoc, smul_mul_assoc, h.et, one_mul, smul_smul]
  abel

lemma mul_tinv (i : Fin m) : t i * (t i - z • 1 + z • e i) = 1 := by
  rw [mul_add, mul_sub, h.skein, mul_smul_comm, mul_smul_comm, h.te, mul_one, smul_smul]
  abel

/-- `t_i t_j e_i = e_j e_i` for neighbours in either order, and the other relations. -/
private structure Nb (z r r' δ : K) (t₁ t₂ e₁ e₂ : A) : Prop where
  s₁ : t₁ * t₁ = 1 + z • t₁ - (z * r) • e₁
  u₂ : (t₂ - z • 1 + z • e₂) * t₂ = 1
  v₂ : t₂ * (t₂ - z • 1 + z • e₂) = 1
  te₁ : t₁ * e₁ = r • e₁
  et₁ : e₁ * t₁ = r • e₁
  ee₁ : e₁ * e₁ = δ • e₁
  eee : e₁ * e₂ * e₁ = e₁
  tte : t₁ * t₂ * e₁ = e₂ * e₁
  tte' : t₂ * t₁ * e₂ = e₁ * e₂
  ett : e₁ * t₂ * t₁ = e₁ * e₂
  ett' : e₂ * t₁ * t₂ = e₂ * e₁
  ete : e₁ * t₂ * e₁ = r' • e₁

omit h in
/-- `t₁ e₂ e₁ = t₂⁻¹ e₁`. -/
private lemma Nb.tee {t₁ t₂ e₁ e₂ : A} (h : Nb z r r' δ t₁ t₂ e₁ e₂) :
    t₁ * e₂ * e₁ = t₂ * e₁ - z • e₁ + z • (e₂ * e₁) := by
  have h1 : t₂ * (t₁ * e₂ * e₁) = e₁ := by rw [← mul_assoc, ← mul_assoc, h.tte', h.eee]
  calc t₁ * e₂ * e₁ = (t₂ - z • 1 + z • e₂) * t₂ * (t₁ * e₂ * e₁) := by rw [h.u₂, one_mul]
    _ = (t₂ - z • 1 + z • e₂) * e₁ := by rw [mul_assoc, h1]
    _ = _ := by rw [add_mul, sub_mul, smul_mul_assoc, smul_mul_assoc, one_mul]

omit h in
/-- `e₁ e₂ t₁ = e₁ t₂⁻¹`. -/
private lemma Nb.eet {t₁ t₂ e₁ e₂ : A} (h : Nb z r r' δ t₁ t₂ e₁ e₂) :
    e₁ * e₂ * t₁ = e₁ * t₂ - z • e₁ + z • (e₁ * e₂) := by
  have h1 : e₁ * e₂ * t₁ * t₂ = e₁ := by
    rw [mul_assoc e₁, mul_assoc e₁, h.ett', ← mul_assoc, h.eee]
  calc e₁ * e₂ * t₁ = e₁ * e₂ * t₁ * (t₂ * (t₂ - z • 1 + z • e₂)) := by rw [h.v₂, mul_one]
    _ = e₁ * (t₂ - z • 1 + z • e₂) := by rw [← mul_assoc, h1]
    _ = _ := by rw [mul_add, mul_sub, mul_smul_comm, mul_smul_comm, mul_one]

omit h in
/-- `t₁ e₂ t₁ = t₂⁻¹ e₁ t₂⁻¹`. -/
private lemma Nb.tet {t₁ t₂ e₁ e₂ : A} (h : Nb z r r' δ t₁ t₂ e₁ e₂) :
    t₁ * e₂ * t₁ = (t₂ - z • 1 + z • e₂) * e₁ * (t₂ - z • 1 + z • e₂) := by
  have h1 : t₂ * (t₁ * e₂ * t₁) * t₂ = e₁ := by
    rw [← mul_assoc, ← mul_assoc, h.tte', mul_assoc e₁, mul_assoc e₁, h.ett', ← mul_assoc, h.eee]
  calc t₁ * e₂ * t₁ = (t₂ - z • 1 + z • e₂) * t₂ * (t₁ * e₂ * t₁) *
        (t₂ * (t₂ - z • 1 + z • e₂)) := by rw [h.u₂, h.v₂, one_mul, mul_one]
    _ = (t₂ - z • 1 + z • e₂) * (t₂ * (t₁ * e₂ * t₁) * t₂) * (t₂ - z • 1 + z • e₂) := by
      simp only [mul_assoc]
    _ = _ := by rw [h1]

omit h in
/-- The product of three combinations of `t`, `1`, `e` in the spanning set. -/
private lemma Nb.prod {t₁ t₂ e₁ e₂ : A} (h : Nb z r r' δ t₁ t₂ e₁ e₂)
    (a₁ b₁ c₁ a₂ b₂ c₂ a₃ b₃ c₃ : K) :
    (a₁ • t₁ + b₁ • 1 + c₁ • e₁) * (a₂ • t₂ + b₂ • 1 + c₂ • e₂) * (a₃ • t₁ + b₃ • 1 + c₃ • e₁) =
      (a₁ * a₂ * a₃) • (t₁ * t₂ * t₁) + (a₁ * c₂ * a₃) • (t₁ * e₂ * t₁) +
      (a₁ * b₂ * a₃ + b₁ * b₂ * b₃) • (1 : A) +
      (z * (a₁ * b₂ * a₃) + b₁ * b₂ * a₃ + a₁ * b₂ * b₃) • t₁ + (b₁ * a₂ * b₃) • t₂ +
      (a₁ * a₂ * b₃) • (t₁ * t₂) + (b₁ * a₂ * a₃) • (t₂ * t₁) +
      (-(z * r) * (a₁ * b₂ * a₃) + r * (a₁ * b₂ * c₃) - z * (a₁ * c₂ * c₃) + r * (c₁ * b₂ * a₃)
        - z * (c₁ * c₂ * a₃) + r' * (c₁ * a₂ * c₃) + δ * (c₁ * b₂ * c₃) + c₁ * c₂ * c₃ +
        b₁ * b₂ * c₃ + c₁ * b₂ * b₃) • e₁ + (b₁ * c₂ * b₃) • e₂ +
      (a₁ * a₂ * c₃ + z * (a₁ * c₂ * c₃) + b₁ * c₂ * c₃) • (e₂ * e₁) +
      (c₁ * a₂ * a₃ + z * (c₁ * c₂ * a₃) + c₁ * c₂ * b₃) • (e₁ * e₂) +
      (a₁ * c₂ * c₃ + b₁ * a₂ * c₃) • (t₂ * e₁) + (c₁ * c₂ * a₃ + c₁ * a₂ * b₃) • (e₁ * t₂) +
      (a₁ * c₂ * b₃) • (t₁ * e₂) + (b₁ * c₂ * a₃) • (e₂ * t₁) := by
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, h.s₁, h.te₁,
    h.et₁, h.ee₁, h.eee, h.tte, h.ett, h.ete, h.tee, h.eet]
  module

private lemma nb {i j : Fin m} (hij : (i : ℕ) + 1 = j) : Nb z r r' δ (t i) (t j) (e i) (e j) :=
  ⟨h.skein i, h.tinv_mul j, h.mul_tinv j, h.te i, h.et i, h.ee i, h.eee i j hij, h.tte i j hij,
    h.tte' i j hij, h.ett i j hij, h.ett' i j hij, h.ete i j hij⟩

private lemma nb' {i j : Fin m} (hij : (i : ℕ) + 1 = j) : Nb z r r' δ (t j) (t i) (e j) (e i) :=
  ⟨h.skein j, h.tinv_mul i, h.mul_tinv i, h.te j, h.et j, h.ee j, h.eee' i j hij, h.tte' i j hij,
    h.tte i j hij, h.ett' i j hij, h.ett i j hij, h.ete' i j hij⟩

/-- `t_i e_j t_i = t_j⁻¹ e_i t_j⁻¹`. -/
theorem tet {i j : Fin m} (hij : (i : ℕ) + 1 = j) :
    t i * e j * t i = (t j - z • 1 + z • e j) * e i * (t j - z • 1 + z • e j) := (h.nb hij).tet

/-- **The braid relation with spectral parameter.** -/
theorem spectral_braid {ρ ρ' : K} (hz : z = ρ - ρ') (hρ : ρ * ρ' = 1) (hr : r * r' = 1)
    (loop : z * δ = z + r' - r) {i j : Fin m} (hij : (i : ℕ) + 1 = j) (x y : K) :
    spectral z (r * ρ) (t i) (e i) x * spectral z (r * ρ) (t j) (e j) (x * y) *
        spectral z (r * ρ) (t i) (e i) y =
      spectral z (r * ρ) (t j) (e j) y * spectral z (r * ρ) (t i) (e i) (x * y) *
        spectral z (r * ρ) (t j) (e j) x := by
  have hs (t e : A) (x : K) : spectral z (r * ρ) t e x = ((x - 1) * (x - r * ρ)) • t +
      ((x - 1) * (r * ρ) * z + z * (1 - r * ρ) * x) • 1 + (-((x - 1) * (r * ρ) * z)) • e := by
    rw [spectral]; module
  have ht : t i * e j * t i = t j * e i * t j - z • (t j * e i) - z • (e i * t j) +
      z • (t i * e j) + z • (e j * t i) + (z * z) • e i - (z * z) • e j := by
    rw [h.tet hij]
    simp only [add_mul, mul_add, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
      h.eee' i j hij, (h.nb' hij).tee, (h.nb' hij).eet]
    module
  simp only [hs, (h.nb hij).prod, (h.nb' hij).prod, ht, h.braid i j hij]
  subst hz
  generalize t j * t i * t j = w₁
  generalize t j * e i * t j = w₂
  have key : ∀ a : K, a = 0 → a • e i = a • e j := fun a ha => by rw [ha, zero_smul, zero_smul]
  refine sub_eq_zero.1 (Eq.trans ?_ (sub_eq_zero.2 (key
    ((ρ ^ 2 * r ^ 2 * (ρ - ρ') ^ 2 * (x - 1) * (y - 1) * (x * y - ρ * r)) *
        ((ρ - ρ') * δ - ((ρ - ρ') + r' - r)) +
      (ρ ^ 2 * r * x * y * (ρ - ρ') ^ 2 * (x - 1) * (y - 1) * (x * y - ρ * r)) * (r * r' - 1) +
      (r * x * y * (ρ - ρ') ^ 2 * (x - 1) * (y - 1) * (x * y - ρ * r)) * (ρ * ρ' - 1)) ?_)))
  · module
  · rw [loop, hr, hρ]; ring

end IsBMWRep

end QOU.KohnoBCD
