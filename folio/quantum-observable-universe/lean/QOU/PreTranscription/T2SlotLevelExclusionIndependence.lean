import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.Order.Defs.LinearOrder
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# Exclusion on the levels of a slot: what forces it and what does not

`R` is any commutative ring, `q` a unit with inverse `qi`; `q + qi` is the loop value `δ`.

* `coeff_eq_zero`, `sq_eq_zero_of_separated`: if `ψᵢ²` is a combination of independent products
  `ψⱼψₖ`, a diagonal algebra endomorphism kills the coefficient of every pair whose weight it
  separates from `ψᵢ²`. `slot_weight_coeff_eq_zero`: the slot weights `q^{-(2m+1)}` kill all pairs
  except `j + k = 2i`.
* `Three`: on three levels the remaining coefficient `a` in `ψ₁² = a ψ₀ψ₂` is free. For every `a` the
  algebra is associative, weight-homogeneous and has the strictly ordered monomials as a basis.
* `independence`: for every decidable set `S` of levels there is a braiding of the levels that satisfies the
  Hecke and braid relations, commutes with every diagonal weight, and has exclusion exactly on `S`.
* `exclusion_pair`, `verma_exclusion_collapse`: exclusion on the two top levels of a highest-weight
  string is compatible with the action of `E` and `F` only for the string of `V`; on the weights
  `q^{-(2m+1)}` it forces `ψ₀ψ₁ = 0`.
-/

namespace QOU.PreTranscription.T2SlotLevelExclusionIndependence

open Finset

variable {R : Type*} [CommRing R]

/-! ## 1. Separating the levels by a diagonal operator -/

section Separation
variable {A ι : Type*} [Ring A] [Algebra R A]

/-- A diagonal endomorphism kills the coefficient of every pair that it separates from `ψᵢ²`. -/
theorem coeff_eq_zero (ψ : ι → A) (c : ι → R) (D : A →ₐ[R] A) (hD : ∀ j, D (ψ j) = c j • ψ j)
    (i : ι) (s : Finset (ι × ι)) (a : ι × ι → R)
    (hsq : ψ i * ψ i = ∑ p ∈ s, a p • (ψ p.1 * ψ p.2))
    (hind : ∀ b : ι × ι → R, ∑ p ∈ s, b p • (ψ p.1 * ψ p.2) = 0 → ∀ p ∈ s, b p = 0)
    {p : ι × ι} (hp : p ∈ s)
    (hreg : ∀ y : R, (c i * c i - c p.1 * c p.2) * y = 0 → y = 0) : a p = 0 := by
  have h1 := congrArg D hsq
  simp only [map_mul, map_sum, map_smul, hD, smul_mul_smul_comm, smul_smul] at h1
  rw [hsq, smul_sum, ← sub_eq_zero, ← sum_sub_distrib] at h1
  have h2 := hind (fun p => (c i * c i - c p.1 * c p.2) * a p) (by
    rw [← h1]
    refine sum_congr rfl fun p _ => ?_
    rw [smul_smul, ← sub_smul]
    congr 1; ring) p hp
  exact hreg _ h2

/-- **Separated levels are exterior.** If every pair in the expansion of `ψᵢ²` is separated from it,
then `ψᵢ² = 0`. -/
theorem sq_eq_zero_of_separated (ψ : ι → A) (c : ι → R) (D : A →ₐ[R] A)
    (hD : ∀ j, D (ψ j) = c j • ψ j) (i : ι) (s : Finset (ι × ι)) (a : ι × ι → R)
    (hsq : ψ i * ψ i = ∑ p ∈ s, a p • (ψ p.1 * ψ p.2))
    (hind : ∀ b : ι × ι → R, ∑ p ∈ s, b p • (ψ p.1 * ψ p.2) = 0 → ∀ p ∈ s, b p = 0)
    (hreg : ∀ p ∈ s, ∀ y : R, (c i * c i - c p.1 * c p.2) * y = 0 → y = 0) : ψ i * ψ i = 0 := by
  rw [hsq]
  exact sum_eq_zero fun p hp => by
    rw [coeff_eq_zero ψ c D hD i s a hsq hind hp (hreg p hp), zero_smul]

theorem pow_diff_regular {q qi : R} (hq : q * qi = 1)
    (hreg : ∀ n : ℕ, 0 < n → ∀ y : R, (q ^ (2 * n) - 1) * y = 0 → y = 0) {m n : ℕ} (hmn : m ≠ n)
    (y : R) (h : (qi ^ (2 * m) - qi ^ (2 * n)) * y = 0) : y = 0 := by
  have key : ∀ a b : ℕ, a < b → (qi ^ (2 * a) - qi ^ (2 * b)) * y = 0 → y = 0 := by
    intro a b hab h
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hab
    refine hreg (d + 1) (by omega) y ?_
    have e1 : q ^ (2 * a) * qi ^ (2 * a) = 1 := by rw [← mul_pow, hq, one_pow]
    have e2 : q ^ (2 * (d + 1)) * qi ^ (2 * (d + 1)) = 1 := by rw [← mul_pow, hq, one_pow]
    have e3 : qi ^ (2 * (a + d + 1)) = qi ^ (2 * a) * qi ^ (2 * (d + 1)) := by
      rw [← pow_add]; congr 1; ring
    rw [e3] at h
    linear_combination q ^ (2 * a) * q ^ (2 * (d + 1)) * h
      - (q ^ (2 * (d + 1)) - q ^ (2 * (d + 1)) * qi ^ (2 * (d + 1))) * y * e1 + y * e2
  rcases lt_or_gt_of_ne hmn with h1 | h1
  · exact key m n h1 h
  · exact key n m h1 (by linear_combination -h)

/-- **What the weight alone gives.** With the slot weights `q^{-(2m+1)}`, and `q^{2n} - 1` regular for
`n > 0`, only the pairs `j + k = 2i` can occur in `ψᵢ²`. In particular `ψ₀² = 0`. -/
theorem slot_weight_coeff_eq_zero {q qi : R} (hq : q * qi = 1)
    (hreg : ∀ n : ℕ, 0 < n → ∀ y : R, (q ^ (2 * n) - 1) * y = 0 → y = 0)
    (ψ : ℕ → A) (D : A →ₐ[R] A) (hD : ∀ j, D (ψ j) = qi ^ (2 * j + 1) • ψ j)
    (i : ℕ) (s : Finset (ℕ × ℕ)) (a : ℕ × ℕ → R)
    (hsq : ψ i * ψ i = ∑ p ∈ s, a p • (ψ p.1 * ψ p.2))
    (hind : ∀ b : ℕ × ℕ → R, ∑ p ∈ s, b p • (ψ p.1 * ψ p.2) = 0 → ∀ p ∈ s, b p = 0)
    {p : ℕ × ℕ} (hp : p ∈ s) (hne : p.1 + p.2 ≠ 2 * i) : a p = 0 := by
  refine coeff_eq_zero ψ (fun j => qi ^ (2 * j + 1)) D hD i s a hsq hind hp fun y hy => ?_
  refine pow_diff_regular hq hreg (m := 2 * i + 1) (n := p.1 + p.2 + 1) (by omega) y ?_
  rw [← hy]; ring

end Separation

/-! ## 2. Three levels: the coefficient of `ψ₀ψ₂` in `ψ₁²` is free -/

/-- Coordinates on `1, ψ₀, ψ₁, ψ₂, ψ₀ψ₁, ψ₀ψ₂, ψ₁ψ₂, ψ₀ψ₁ψ₂`. -/
@[ext] structure Three (R : Type*) where
  (o x0 x1 x2 x01 x02 x12 x012 : R)

namespace Three

/-- The product with `ψᵢψⱼ = -ψⱼψᵢ`, `ψ₀² = ψ₂² = 0` and `ψ₁² = a ψ₀ψ₂`. -/
def mul (a : R) (x y : Three R) : Three R where
  o := x.o * y.o
  x0 := x.o * y.x0 + x.x0 * y.o
  x1 := x.o * y.x1 + x.x1 * y.o
  x2 := x.o * y.x2 + x.x2 * y.o
  x01 := x.o * y.x01 + x.x01 * y.o + x.x0 * y.x1 - x.x1 * y.x0
  x02 := x.o * y.x02 + x.x02 * y.o + x.x0 * y.x2 - x.x2 * y.x0 + a * (x.x1 * y.x1)
  x12 := x.o * y.x12 + x.x12 * y.o + x.x1 * y.x2 - x.x2 * y.x1
  x012 := x.o * y.x012 + x.x012 * y.o + x.x0 * y.x12 - x.x1 * y.x02 + x.x2 * y.x01
    + x.x01 * y.x2 - x.x02 * y.x1 + x.x12 * y.x0

def one : Three R := ⟨1, 0, 0, 0, 0, 0, 0, 0⟩
def zero : Three R := ⟨0, 0, 0, 0, 0, 0, 0, 0⟩
def psi0 : Three R := ⟨0, 1, 0, 0, 0, 0, 0, 0⟩
def psi1 : Three R := ⟨0, 0, 1, 0, 0, 0, 0, 0⟩
def psi2 : Three R := ⟨0, 0, 0, 1, 0, 0, 0, 0⟩

theorem mul_assoc' (a : R) (x y z : Three R) : mul a (mul a x y) z = mul a x (mul a y z) := by
  ext <;> simp only [mul] <;> ring

theorem one_mul' (a : R) (x : Three R) : mul a one x = x := by ext <;> simp [mul, one]
theorem mul_one' (a : R) (x : Three R) : mul a x one = x := by ext <;> simp [mul, one]

/-- The strictly ordered monomials are the coordinate vectors, so they form a basis for every `a`. -/
theorem monomials (a : R) : mul a psi0 psi1 = ⟨0, 0, 0, 0, 1, 0, 0, 0⟩ ∧
    mul a psi0 psi2 = ⟨0, 0, 0, 0, 0, 1, 0, 0⟩ ∧ mul a psi1 psi2 = ⟨0, 0, 0, 0, 0, 0, 1, 0⟩ ∧
    mul a (mul a psi0 psi1) psi2 = ⟨0, 0, 0, 0, 0, 0, 0, 1⟩ := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext <;> simp [mul, psi0, psi1, psi2]

theorem squares (a : R) : mul a psi0 psi0 = zero ∧ mul a psi2 psi2 = zero ∧
    mul a psi1 psi1 = ⟨0, 0, 0, 0, 0, a, 0, 0⟩ := by
  refine ⟨?_, ?_, ?_⟩ <;> ext <;> simp [mul, psi0, psi1, psi2, zero]

/-- Exclusion on the middle level holds exactly for `a = 0`. -/
theorem middle_exclusion_iff (a : R) : mul a psi1 psi1 = zero ↔ a = 0 := by
  rw [(squares a).2.2]
  constructor
  · intro h; exact congrArg Three.x02 h
  · rintro rfl; rfl

/-- The weight operator `ψᵢ ↦ cᵢ ψᵢ`. -/
def scale (c0 c1 c2 : R) (x : Three R) : Three R :=
  ⟨x.o, c0 * x.x0, c1 * x.x1, c2 * x.x2, c0 * c1 * x.x01, c0 * c2 * x.x02, c1 * c2 * x.x12,
    c0 * c1 * c2 * x.x012⟩

/-- Weights with `c₁² = c₀c₂` act by algebra maps, for every `a`. -/
theorem scale_mul (a : R) {c0 c1 c2 : R} (h : c1 * c1 = c0 * c2) (x y : Three R) :
    scale c0 c1 c2 (mul a x y) = mul a (scale c0 c1 c2 x) (scale c0 c1 c2 y) := by
  ext <;> simp only [mul, scale] <;> first | ring1 | linear_combination (-(a * x.x1 * y.x1)) * h

/-- The slot weights `q⁻¹, q⁻³, q⁻⁵` are of this kind. -/
theorem slot_scale_mul (a qi : R) (x y : Three R) :
    scale (qi ^ 1) (qi ^ 3) (qi ^ 5) (mul a x y)
      = mul a (scale (qi ^ 1) (qi ^ 3) (qi ^ 5) x) (scale (qi ^ 1) (qi ^ 3) (qi ^ 5) y) :=
  scale_mul a (by ring) x y

end Three

/-! ## 3. Hecke braidings of the levels: exclusion on any prescribed set -/

section Braiding
variable {ι : Type*} [LinearOrder ι]

/-- Jimbo's braiding on pair states, with self-braiding `lam k` on level `k`. -/
def braid (q qi : R) (lam : ι → R) (f : ι → ι → R) (k l : ι) : R :=
  if k = l then lam k * f k k else if k < l then f l k else f l k + (q - qi) * f k l

/-- Braiding of the first two of three strands. -/
def braid12 (q qi : R) (lam : ι → R) (f : ι → ι → ι → R) (i j k : ι) : R :=
  braid q qi lam (fun a b => f a b k) i j

/-- Braiding of the last two of three strands. -/
def braid23 (q qi : R) (lam : ι → R) (f : ι → ι → ι → R) (i j k : ι) : R :=
  braid q qi lam (fun a b => f i a b) j k

/-- A pair state in the `-q⁻¹` channel. -/
def IsSign (q qi : R) (lam : ι → R) (f : ι → ι → R) : Prop :=
  ∀ k l, braid q qi lam f k l = -qi * f k l

/-- Exclusion on level `m`: no state in the `-q⁻¹` channel has two quanta on `m`. -/
def Exclusion (q qi : R) (lam : ι → R) (m : ι) : Prop :=
  ∀ f : ι → ι → R, IsSign q qi lam f → f m m = 0

theorem braid_self (q qi : R) (lam : ι → R) (f : ι → ι → R) (k : ι) :
    braid q qi lam f k k = lam k * f k k := by simp only [braid, if_true]

theorem braid_lt (q qi : R) (lam : ι → R) (f : ι → ι → R) {k l : ι} (h : k < l) :
    braid q qi lam f k l = f l k := by simp only [braid, h.ne, h, if_true, if_false]

theorem braid_gt (q qi : R) (lam : ι → R) (f : ι → ι → R) {k l : ι} (h : l < k) :
    braid q qi lam f k l = f l k + (q - qi) * f k l := by
  simp only [braid, h.ne', not_lt.2 h.le, if_false]

/-- The Hecke relation, for self-braidings that are roots of `t² = (q - q⁻¹) t + 1`. -/
theorem braid_hecke {q qi : R} {lam : ι → R}
    (hlam : ∀ i, lam i * lam i = (q - qi) * lam i + 1) (f : ι → ι → R) (k l : ι) :
    braid q qi lam (braid q qi lam f) k l = (q - qi) * braid q qi lam f k l + f k l := by
  rcases lt_trichotomy k l with h | h | h
  · simp only [braid_lt, braid_gt, h]; ring
  · subst h; simp only [braid_self]; linear_combination f k k * hlam k
  · simp only [braid_lt, braid_gt, h]; ring

/-- The braid relation on three strands. -/
theorem braid_relation {q qi : R} {lam : ι → R}
    (hlam : ∀ i, lam i * lam i = (q - qi) * lam i + 1) (f : ι → ι → ι → R) :
    braid12 q qi lam (braid23 q qi lam (braid12 q qi lam f))
      = braid23 q qi lam (braid12 q qi lam (braid23 q qi lam f)) := by
  funext i j k
  rcases lt_trichotomy i j with h1 | h1 | h1 <;> rcases lt_trichotomy j k with h2 | h2 | h2
  · have h3 := h1.trans h2
    simp only [braid12, braid23, braid_lt, h1, h2, h3]
  · subst h2; simp only [braid12, braid23, braid_lt, braid_self, h1]
  · rcases lt_trichotomy i k with h3 | h3 | h3
    · simp only [braid12, braid23, braid_lt, braid_gt, h1, h2, h3]
    · subst h3; simp only [braid12, braid23, braid_lt, braid_gt, braid_self, h1]; ring
    · simp only [braid12, braid23, braid_lt, braid_gt, h1, h2, h3]; ring
  · subst h1; simp only [braid12, braid23, braid_lt, braid_self, h2]
  · subst h1; subst h2; rfl
  · subst h1; simp only [braid12, braid23, braid_gt, braid_lt, braid_self, h2]
    linear_combination (q - qi) * f i i k * hlam i
  · rcases lt_trichotomy i k with h3 | h3 | h3
    · simp only [braid12, braid23, braid_lt, braid_gt, h1, h2, h3]
    · subst h3; simp only [braid12, braid23, braid_lt, braid_gt, braid_self, h1]; ring
    · simp only [braid12, braid23, braid_lt, braid_gt, h1, h2, h3]; ring
  · subst h2; simp only [braid12, braid23, braid_gt, braid_lt, braid_self, h1]
    linear_combination (-(q - qi) * f i j j) * hlam j
  · have h3 := h2.trans h1
    simp only [braid12, braid23, braid_gt, braid_lt, h1, h2, h3]
    ring

/-- The braiding commutes with every diagonal weight, separating or not. -/
theorem braid_weight (q qi : R) (lam d : ι → R) (f : ι → ι → R) (k l : ι) :
    braid q qi lam (fun a b => d a * d b * f a b) k l = d k * d l * braid q qi lam f k l := by
  simp only [braid]; split_ifs with h
  · subst h; ring
  · ring
  · ring

/-- **Exclusion on a level is a property of its self-braiding alone**: it holds exactly when
`lam m + q⁻¹` is regular. -/
theorem exclusion_iff (q qi : R) (lam : ι → R) (m : ι) :
    Exclusion q qi lam m ↔ ∀ y : R, (lam m + qi) * y = 0 → y = 0 := by
  constructor
  · intro h y hy
    have := h (fun a b => if a = m ∧ b = m then y else 0) (fun k l => by
      simp only [braid]
      by_cases hk : k = m <;> by_cases hl : l = m
      · subst hk; subst hl; simp; linear_combination hy
      · subst hk; simp [hl, Ne.symm hl]
      · subst hl; simp [hk]
      · by_cases hkl : k = l <;> simp [hk, hl, hkl])
    simpa using this
  · intro h f hf
    have := hf m m
    simp only [braid, if_true] at this
    exact h _ (by linear_combination this)

/-- With no zero divisors the Hecke relation leaves two self-braidings, `q` and `-q⁻¹`. -/
theorem self_braiding_cases [NoZeroDivisors R] {q qi t : R} (hq : q * qi = 1)
    (ht : t * t = (q - qi) * t + 1) : t = q ∨ t = -qi := by
  have : (t - q) * (t + qi) = 0 := by linear_combination ht - hq
  rcases mul_eq_zero.1 this with h | h
  · exact Or.inl (sub_eq_zero.1 h)
  · exact Or.inr (eq_neg_of_add_eq_zero_left h)

/-- **Independence.** Let the loop value `q + q⁻¹` be regular. For every decidable set `S` of levels there is a
braiding with the Hecke relation, the braid relation and all diagonal weights as symmetries, for
which exclusion holds exactly on the levels in `S`. -/
theorem independence [Nontrivial R] {q qi : R} (hq : q * qi = 1)
    (hδ : ∀ y : R, (q + qi) * y = 0 → y = 0) (S : Set ι)
    [DecidablePred (· ∈ S)] :
    ∃ lam : ι → R,
      (∀ (f : ι → ι → R) (k l : ι), braid q qi lam (braid q qi lam f) k l
        = (q - qi) * braid q qi lam f k l + f k l) ∧
      (∀ f : ι → ι → ι → R, braid12 q qi lam (braid23 q qi lam (braid12 q qi lam f))
        = braid23 q qi lam (braid12 q qi lam (braid23 q qi lam f))) ∧
      (∀ (d : ι → R) (f : ι → ι → R) (k l : ι),
        braid q qi lam (fun a b => d a * d b * f a b) k l = d k * d l * braid q qi lam f k l) ∧
      ∀ m, Exclusion q qi lam m ↔ m ∈ S := by
  let lam : ι → R := fun i => if i ∈ S then q else -qi
  have hlam : ∀ i, lam i * lam i = (q - qi) * lam i + 1 := by
    intro i
    by_cases h : i ∈ S <;> simp only [lam, h, if_true, if_false]
    · linear_combination hq
    · linear_combination hq
  refine ⟨lam, braid_hecke hlam, braid_relation hlam, braid_weight q qi lam, fun m => ?_⟩
  rw [exclusion_iff]
  by_cases h : m ∈ S
  · simp only [lam, h, if_true, iff_true]; exact hδ
  · simp only [lam, h, if_false, iff_false]
    intro h1
    exact one_ne_zero (h1 1 (by ring))

end Braiding

/-! ## 4. Exclusion against the action of `E` and `F` -/

section Action
variable {A : Type*} [Ring A] [Algebra R A]

/-- **Exclusion on the two top levels of a highest-weight string.** `E` and `F` act on products by
`E(ab) = E(a)K(b) + aE(b)` and `F(ab) = F(a)b + K⁻¹(a)F(b)`; `ψ₀` has weight `k₀` (inverse `k₀i`),
`ψ₁ = Fψ₀` has weight `k₁`, and `Eψ₁ = e ψ₀`. If `ψ₀² = ψ₁² = 0`, then
`e (k₁ - k₀⁻¹) ψ₀ψ₁ = 0`. -/
theorem exclusion_pair (E F : A →+ A) (K Ki : A → A)
    (hE : ∀ a b, E (a * b) = E a * K b + a * E b) (hF : ∀ a b, F (a * b) = F a * b + Ki a * F b)
    {ψ0 ψ1 : A} {k0i k1 e : R} (hF0 : F ψ0 = ψ1) (hE1 : E ψ1 = e • ψ0)
    (hK0 : Ki ψ0 = k0i • ψ0) (hK1 : K ψ1 = k1 • ψ1)
    (h0 : ψ0 * ψ0 = 0) (h1 : ψ1 * ψ1 = 0) : (e * (k1 - k0i)) • (ψ0 * ψ1) = 0 := by
  have a := hF ψ0 ψ0
  rw [h0, map_zero, hF0, hK0, smul_mul_assoc] at a
  have b := hE ψ1 ψ1
  rw [h1, map_zero, hE1, hK1, smul_mul_assoc, mul_smul_comm, mul_smul_comm] at b
  have c : ψ1 * ψ0 = -(k0i • (ψ0 * ψ1)) := eq_neg_of_add_eq_zero_left a.symm
  rw [c] at b
  rw [mul_sub, sub_smul, mul_smul, mul_smul, sub_eq_add_neg, ← smul_neg]
  exact b.symm

/-- **No equivariant exclusion on the slot levels.** On the string with weights `q⁻¹, q⁻³, …`, where
`(q - q⁻¹) e = q⁻¹ - q`, let `q - q⁻¹` be regular in `R` and `q⁴ - 1` regular on `A`. If `E` and `F`
act on the algebra of the levels and `ψ₀² = ψ₁² = 0`, then `ψ₀ψ₁ = 0`. -/
theorem verma_exclusion_collapse {q qi : R} (hq : q * qi = 1) (E F : A →+ A) (K Ki : A → A)
    (hE : ∀ a b, E (a * b) = E a * K b + a * E b) (hF : ∀ a b, F (a * b) = F a * b + Ki a * F b)
    {ψ0 ψ1 : A} {e : R} (hF0 : F ψ0 = ψ1) (hE1 : E ψ1 = e • ψ0)
    (he : (q - qi) * e = qi - q) (hreg : ∀ y : R, (q - qi) * y = 0 → y = 0)
    (hK0 : Ki ψ0 = q • ψ0) (hK1 : K ψ1 = (qi ^ 3) • ψ1)
    (hA : ∀ x : A, (q ^ 4 - 1) • x = 0 → x = 0)
    (h0 : ψ0 * ψ0 = 0) (h1 : ψ1 * ψ1 = 0) : ψ0 * ψ1 = 0 := by
  have h := exclusion_pair E F K Ki hE hF hF0 hE1 hK0 hK1 h0 h1
  have he1 : e = -1 := by
    have := hreg (e + 1) (by linear_combination he)
    exact eq_neg_of_add_eq_zero_left this
  refine hA _ ?_
  have h3 : q ^ 4 - 1 = q ^ 3 * (e * (qi ^ 3 - q)) := by
    rw [he1]
    linear_combination (q ^ 2 * qi ^ 2 + q * qi + 1) * hq
  rw [h3, mul_smul, h, smul_zero]

end Action

end QOU.PreTranscription.T2SlotLevelExclusionIndependence

