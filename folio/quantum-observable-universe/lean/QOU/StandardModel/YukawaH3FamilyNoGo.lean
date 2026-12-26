import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# The three-family no-go holds for EVERY family word of `H₃` (follow-up to bean `qou-zefj`)

Draft (not wired). `S` a commutative ring, `A` an `S`-algebra, `q * qi = 1`, `h = q - qi`,
`sᵢ * sᵢ = 1 + h • sᵢ`, braid relation `s₀ s₁ s₀ = s₁ s₀ s₁`. Chirality projectors on `s₀`:
`L = s₀ + qi`, `R = q - s₀`. No measured value, no division.

Human statements.
* `xplus_right`: `X = L (1 + q s₁ + q² s₁ s₀)` (a multiple of the `q`-symmetriser) satisfies
  `X s₀ = q X` and `X s₁ = q X`.
* `xplus_kills`: `X Z R = 0` for every `Z` in the span of the six reduced words, i.e. every `Z ∈ H₃`.
* `left_reduce`: for every `x` in that span, `L x Z R` depends on `x` only through the TWO scalars
  `u = (c₂ + q c₃) - q (c₀ + q c₁)` and `v = (c₄ + q c₅) - q² (c₀ + q c₁)`.
* `family_nogo_H3`: hence for ANY three left family words `xᵢ ∈ H₃`, ANY three right elements
  `Zⱼ = H yⱼ ∈ H₃` (Higgs word times right family word), the Yukawa array `M` with
  `L xᵢ Zⱼ R = Mᵢⱼ • W` (`W = L s₁ R`) has determinant `0`. No restriction to `span{1, s₁}`;
  the lepton words `s₀^{2g} s₁⁻¹` and the electron `s₀ s₁ s₀` are covered.
-/

namespace QOU.StandardModel.YukawaH3FamilyNoGo

variable {S A : Type*} [CommRing S] [Ring A] [Algebra S A]

/-- The six-word combination. -/
def six (s₀ s₁ : A) (c : Fin 6 → S) : A :=
  c 0 • (1 : A) + c 1 • s₀ + c 2 • s₁ + c 3 • (s₀ * s₁) + c 4 • (s₁ * s₀) + c 5 • (s₀ * s₁ * s₀)

theorem xplus_right (q qi : S) (s₀ s₁ : A) (hq : qi * q = 1)
    (h₀ : s₀ * s₀ = 1 + (q - qi) • s₀) (h₁ : s₁ * s₁ = 1 + (q - qi) • s₁)
    (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁) :
    let L := s₀ + qi • (1 : A)
    let X := L * ((1 : A) + q • s₁ + (q * q) • (s₁ * s₀))
    X * s₀ = q • X ∧ X * s₁ = q • X := by
  intro L X
  have hLs : L * s₀ = q • L := by
    simp only [L, add_mul, h₀, smul_mul_assoc, one_mul, smul_add, smul_smul, sub_smul]
    rw [show q * qi = 1 by rw [mul_comm]; exact hq]
    module
  constructor
  · have e : X * s₀ = L * s₀ + q • (L * s₁ * s₀) + (q * q) • (L * s₁ * (s₀ * s₀)) := by
      simp only [X, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, mul_assoc]
    rw [e, hLs, h₀, mul_add, mul_one, mul_smul_comm]
    simp only [X, mul_add, mul_one, mul_smul_comm, ← mul_assoc]
    match_scalars
    all_goals first
      | linear_combination (-q ^ 2) * hq | linear_combination (-(q + q ^ 2)) * hq
      | linear_combination (q - 1) * hq | linear_combination q * hq | linear_combination (-q) * hq
      | linear_combination (-1 : S) * hq | linear_combination (0 : S) * hq
  · have e : X * s₁ = L * s₁ + q • (L * (s₁ * s₁)) + (q * q) • (L * (s₁ * s₀ * s₁)) := by
      simp only [X, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, mul_assoc]
    rw [e, h₁, ← hb, show L * (s₀ * s₁ * s₀) = (L * s₀) * (s₁ * s₀) by noncomm_ring, hLs,
      smul_mul_assoc]
    simp only [X, mul_add, mul_one, mul_smul_comm, ← mul_assoc]
    match_scalars
    all_goals first
      | linear_combination (-q ^ 2) * hq | linear_combination (-(q + q ^ 2)) * hq
      | linear_combination (q - 1) * hq | linear_combination q * hq | linear_combination (-q) * hq
      | linear_combination (-1 : S) * hq | linear_combination (0 : S) * hq

theorem xplus_kills (q qi : S) (s₀ s₁ : A) (hq : qi * q = 1)
    (h₀ : s₀ * s₀ = 1 + (q - qi) • s₀) (h₁ : s₁ * s₁ = 1 + (q - qi) • s₁)
    (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁) (d : Fin 6 → S) :
    (s₀ + qi • (1 : A)) * ((1 : A) + q • s₁ + (q * q) • (s₁ * s₀)) * six s₀ s₁ d
      * (q • (1 : A) - s₀) = 0 := by
  obtain ⟨hX0, hX1⟩ := xplus_right q qi s₀ s₁ hq h₀ h₁ hb
  set X := (s₀ + qi • (1 : A)) * ((1 : A) + q • s₁ + (q * q) • (s₁ * s₀)) with hXdef
  have hXR : X * (q • (1 : A) - s₀) = 0 := by
    rw [mul_sub, mul_smul_comm, mul_one, hX0, sub_self]
  have w01 : X * (s₀ * s₁) = (q * q) • X := by rw [← mul_assoc, hX0, smul_mul_assoc, hX1, smul_smul]
  have w10 : X * (s₁ * s₀) = (q * q) • X := by rw [← mul_assoc, hX1, smul_mul_assoc, hX0, smul_smul]
  have w010 : X * (s₀ * s₁ * s₀) = (q * q * q) • X := by
    rw [← mul_assoc, w01, smul_mul_assoc, hX0, smul_smul]
  have hXZ : X * six s₀ s₁ d = (d 0 + q * d 1 + q * d 2 + q * q * d 3 + q * q * d 4
      + q * q * q * d 5) • X := by
    simp only [six, mul_add, mul_smul_comm, mul_one, hX0, hX1, w01, w10, w010, smul_smul]
    module
  rw [hXZ, smul_mul_assoc, hXR, smul_zero]

/-- Left reduction: the left family word enters only through two scalars. -/
theorem left_reduce (q qi : S) (s₀ s₁ : A) (hq : qi * q = 1)
    (h₀ : s₀ * s₀ = 1 + (q - qi) • s₀) (h₁ : s₁ * s₁ = 1 + (q - qi) • s₁)
    (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁) (c d : Fin 6 → S) :
    (s₀ + qi • (1 : A)) * six s₀ s₁ c * six s₀ s₁ d * (q • (1 : A) - s₀)
      = ((c 2 + q * c 3) - q * (c 0 + q * c 1)) •
          ((s₀ + qi • (1 : A)) * s₁ * six s₀ s₁ d * (q • (1 : A) - s₀))
        + ((c 4 + q * c 5) - q * q * (c 0 + q * c 1)) •
          ((s₀ + qi • (1 : A)) * (s₁ * s₀) * six s₀ s₁ d * (q • (1 : A) - s₀)) := by
  set L := s₀ + qi • (1 : A) with hL
  set R := q • (1 : A) - s₀ with hR
  set Z := six s₀ s₁ d
  have hLs : L * s₀ = q • L := by
    simp only [L, add_mul, h₀, smul_mul_assoc, one_mul, smul_add, smul_smul, sub_smul]
    rw [show q * qi = 1 by rw [mul_comm]; exact hq]
    module
  have hK := xplus_kills q qi s₀ s₁ hq h₀ h₁ hb d
  -- `L Z R = -q L s₁ Z R - q² L s₁ s₀ Z R`
  have hK' : L * Z * R = -(q • (L * s₁ * Z * R)) - (q * q) • (L * (s₁ * s₀) * Z * R) := by
    have : L * ((1 : A) + q • s₁ + (q * q) • (s₁ * s₀)) * Z * R
        = L * Z * R + q • (L * s₁ * Z * R) + (q * q) • (L * (s₁ * s₀) * Z * R) := by
      simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one]
    rw [this] at hK
    rw [← sub_eq_zero, ← hK]; abel
  have t1 : L * s₀ * Z * R = q • (L * Z * R) := by rw [hLs, smul_mul_assoc, smul_mul_assoc]
  have t3 : L * (s₀ * s₁) * Z * R = q • (L * s₁ * Z * R) := by
    rw [← mul_assoc, hLs, smul_mul_assoc, smul_mul_assoc, smul_mul_assoc]
  have t5 : L * (s₀ * s₁ * s₀) * Z * R = q • (L * (s₁ * s₀) * Z * R) := by
    rw [show L * (s₀ * s₁ * s₀) = L * s₀ * (s₁ * s₀) by noncomm_ring, hLs, smul_mul_assoc,
      smul_mul_assoc, smul_mul_assoc]
  have e : L * six s₀ s₁ c * Z * R = c 0 • (L * Z * R) + c 1 • (L * s₀ * Z * R)
      + c 2 • (L * s₁ * Z * R) + c 3 • (L * (s₀ * s₁) * Z * R) + c 4 • (L * (s₁ * s₀) * Z * R)
      + c 5 • (L * (s₀ * s₁ * s₀) * Z * R) := by
    simp only [six, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one]
  rw [e, t1, t3, t5, hK']
  module

/-- A `3 × 3` array `Mᵢⱼ = uᵢ aⱼ + vᵢ bⱼ` has determinant zero. -/
theorem det_rank_two (u v a b : Fin 3 → S) :
    let M : Fin 3 → Fin 3 → S := fun i j => u i * a j + v i * b j
    M 0 0 * (M 1 1 * M 2 2 - M 1 2 * M 2 1) - M 0 1 * (M 1 0 * M 2 2 - M 1 2 * M 2 0)
      + M 0 2 * (M 1 0 * M 2 1 - M 1 1 * M 2 0) = 0 := by
  intro M; simp only [M]; ring

/-- **Family no-go on `H₃`.** Any three left family words `xᵢ = six c i`, any three right
elements `Zⱼ = six d j` (in `H₃`, `Zⱼ = H yⱼ` for the Higgs word `H` and right family word `yⱼ`),
with `L s₁ Zⱼ R = aⱼ • W` and `L s₁ s₀ Zⱼ R = bⱼ • W` (these exist by the one-dimensionality
of the `L → R` sandwiches): then `L xᵢ Zⱼ R = Mᵢⱼ • W` with `det M = 0`. -/
theorem family_nogo_H3 (q qi : S) (s₀ s₁ W : A) (hq : qi * q = 1)
    (h₀ : s₀ * s₀ = 1 + (q - qi) • s₀) (h₁ : s₁ * s₁ = 1 + (q - qi) • s₁)
    (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁) (c d : Fin 3 → Fin 6 → S) (a b : Fin 3 → S)
    (ha : ∀ j, (s₀ + qi • (1 : A)) * s₁ * six s₀ s₁ (d j) * (q • (1 : A) - s₀) = a j • W)
    (hbj : ∀ j, (s₀ + qi • (1 : A)) * (s₁ * s₀) * six s₀ s₁ (d j) * (q • (1 : A) - s₀)
      = b j • W) :
    let u : Fin 3 → S := fun i => (c i 2 + q * c i 3) - q * (c i 0 + q * c i 1)
    let v : Fin 3 → S := fun i => (c i 4 + q * c i 5) - q * q * (c i 0 + q * c i 1)
    let M : Fin 3 → Fin 3 → S := fun i j => u i * a j + v i * b j
    (∀ i j, (s₀ + qi • (1 : A)) * six s₀ s₁ (c i) * six s₀ s₁ (d j) * (q • (1 : A) - s₀)
        = M i j • W) ∧
      M 0 0 * (M 1 1 * M 2 2 - M 1 2 * M 2 1) - M 0 1 * (M 1 0 * M 2 2 - M 1 2 * M 2 0)
        + M 0 2 * (M 1 0 * M 2 1 - M 1 1 * M 2 0) = 0 := by
  intro u v M
  refine ⟨fun i j => ?_, det_rank_two u v a b⟩
  rw [left_reduce q qi s₀ s₁ hq h₀ h₁ hb (c i) (d j), ha j, hbj j, smul_smul, smul_smul,
    ← add_smul]

end QOU.StandardModel.YukawaH3FamilyNoGo
