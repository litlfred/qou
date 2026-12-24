import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# Furey's `R ⊂ C ⊂ H ⊂ O` pulled back to the vacuum ring and the aether

Ring-first: `[CommRing K]`, no `Matrix`, `Module`, `Field`, division or `sorry`. Every algebra
is a hand-rolled record of `K`-coefficients.

* **§1 The aether is the first Cayley–Dickson step (stratum V2).** `Aeth K δ` is
  `K[x]/(x² − δx + 1)` on pairs `a + b x`. Its deck map `x ↦ δ − x` is the standard
  involution: `z · z̄ = N(z) ∈ K`, `N` multiplicative, `x · x̄ = 1`. At `δ = 0` the product is the
  complex product and the deck map is complex conjugation (`aeth_zero_is_complex`). The trace-zero
  generator is `ℓ = 2x − δ = q − q⁻¹ = h` with `ℓ² = δ² − 4`, and the classical doubling
  `K ⊕ Kℓ` (`ℓ² = −γ`, `γ = 4 − δ²`) maps into the aether, bijectively iff `2` is a unit
  (`cd1_to_aeth_*`); over `ℤ` it is not onto, so the aether (not `K ⊕ Kℓ`) is the
  characteristic-free first doubling. When the aether is split (a root `q ∈ K`) it has zero
  divisors (`aeth_split_zero_divisor`): no division algebra at real `q ≠ ±1`.
* **§2 Quaternion step.** `CD2 K δ γ = k_q ⊕ k_q ℓ`, `ℓ² = −γ`, `ℓ z = z̄ ℓ`: associative, with
  anti-multiplicative conjugation and norm `N(a) + γ N(b)`. Hamilton's `H` is `δ = 0, γ = 1`
  (norm = sum of four squares). The split form `γ = −1` maps to `End(K²)` (record `M2`),
  conjugation going to the adjugate (the N12 bidoublet conjugation), and the map is bijective
  when `δ² − 4 = h²` is a unit; at `δ = 2` (`q = 1`) it has a kernel. `γ ↦ −γ` when `−1` is a
  square in `K`.
* **§3 Octonion step.** `CD3 K δ γ γ' = CD2 ⊕ CD2 ℓ'`. Alternative (left and right) over every
  `K`, not associative (explicit witness over `ℤ`), `L_{ℓ'}² = −γ'` (complex structure at `γ' = 1`).
* **§4 Ladder operators.** The Koszul dual of the rank-two vacuum algebra
  `Vac(V) = K⟨x₁,x₂⟩/(x₁x₂ − s x₂x₁)` is `Λ_s` (`ξᵢ² = 0`, `ξ₂ξ₁ = −s ξ₁ξ₂`). On it left
  multiplication and the left `s`-derivative satisfy the `s`-twisted CAR, and the number operator
  is the degree (eigenvalues `0, 1, 1, 2`) for every unit `s`. At `s = 1`, rank three
  (the colour `W`), the classical CAR of Furey's `α₁, α₂, α₃` hold, `N` is the degree on
  `Λ(K³)` with multiplicities `1, 3, 3, 1`, and the top state spans `Λ³W`.
-/

namespace QOU.PreTranscription.T2FureyCayleyDicksonAether

/-! ## §1 The aether `k_q = K[x]/(x² − δx + 1)` -/

/-- `a + b x` in `K[x]/(x² − δ x + 1)`. -/
@[ext] structure Aeth (K : Type*) (δ : K) where
  re : K
  im : K
deriving DecidableEq

namespace Aeth

variable {K : Type*} [CommRing K] {δ : K}

def add (z w : Aeth K δ) : Aeth K δ := ⟨z.re + w.re, z.im + w.im⟩
def neg (z : Aeth K δ) : Aeth K δ := ⟨-z.re, -z.im⟩
def sub (z w : Aeth K δ) : Aeth K δ := ⟨z.re - w.re, z.im - w.im⟩
/-- Product, using `x² = δ x − 1`. -/
def mul (z w : Aeth K δ) : Aeth K δ :=
  ⟨z.re * w.re - z.im * w.im, z.re * w.im + z.im * w.re + δ * z.im * w.im⟩
def smul (c : K) (z : Aeth K δ) : Aeth K δ := ⟨c * z.re, c * z.im⟩
def ofK (c : K) : Aeth K δ := ⟨c, 0⟩
def one : Aeth K δ := ofK 1
def zero : Aeth K δ := ofK 0
/-- The chiral root `q = x`. -/
def X : Aeth K δ := ⟨0, 1⟩
/-- Deck involution `x ↦ δ − x` (`q ↔ q⁻¹`). -/
def conj (z : Aeth K δ) : Aeth K δ := ⟨z.re + δ * z.im, -z.im⟩
/-- Norm `N(a + b x) = a² + δ a b + b²`. -/
def norm (z : Aeth K δ) : K := z.re ^ 2 + δ * z.re * z.im + z.im ^ 2
def tr (z : Aeth K δ) : K := 2 * z.re + δ * z.im

theorem X_sq : mul (X : Aeth K δ) X = ⟨-1, δ⟩ := by
  ext <;> simp only [mul, X] <;> ring

theorem conj_X : conj (X : Aeth K δ) = ⟨δ, -1⟩ := by
  ext <;> simp only [conj, X] <;> ring

/-- `q · q⁻¹ = 1` with `q⁻¹ = x̄`, and `q + q⁻¹ = δ`. -/
theorem X_mul_conj_X : mul (X : Aeth K δ) (conj X) = one ∧ add (X : Aeth K δ) (conj X) = ofK δ := by
  constructor <;> ext <;> simp only [mul, add, conj, X, one, ofK] <;> ring

theorem mul_comm' (z w : Aeth K δ) : mul z w = mul w z := by
  ext <;> simp only [mul] <;> ring

theorem mul_assoc' (z w u : Aeth K δ) : mul (mul z w) u = mul z (mul w u) := by
  ext <;> simp only [mul] <;> ring

theorem conj_conj (z : Aeth K δ) : conj (conj z) = z := by
  ext <;> simp only [conj] <;> ring

/-- The deck map is a ring automorphism. -/
theorem conj_mul (z w : Aeth K δ) : conj (mul z w) = mul (conj z) (conj w) := by
  ext <;> simp only [conj, mul] <;> ring

theorem conj_add (z w : Aeth K δ) : conj (add z w) = add (conj z) (conj w) := by
  ext <;> simp only [conj, add] <;> ring

theorem conj_ofK (c : K) : conj (ofK c : Aeth K δ) = ofK c := by
  ext <;> simp only [conj, ofK] <;> ring

theorem mul_conj (z : Aeth K δ) : mul z (conj z) = ofK (norm z) := by
  ext <;> simp only [mul, conj, ofK, norm] <;> ring

theorem add_conj (z : Aeth K δ) : add z (conj z) = ofK (tr z) := by
  ext <;> simp only [add, conj, ofK, tr] <;> ring

theorem norm_mul (z w : Aeth K δ) : norm (mul z w) = norm z * norm w := by
  simp only [norm, mul]; ring

/-- Fixed points of the deck map: `2 b = 0` and `δ b = 0`; with `2` regular, exactly `K`. -/
theorem conj_fixed_iff (z : Aeth K δ) : conj z = z ↔ (2 * z.im = 0 ∧ δ * z.im = 0) := by
  obtain ⟨a, b⟩ := z
  simp only [conj, Aeth.mk.injEq]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨by linear_combination -h2, by linear_combination h1⟩
  · rintro ⟨h1, h2⟩; exact ⟨by linear_combination h2, by linear_combination -h1⟩

/-- **At `δ = 0` the aether is `C` and the deck map is complex conjugation** (`q = i`). -/
theorem aeth_zero_is_complex (a b c d : K) :
    mul (⟨a, b⟩ : Aeth K 0) ⟨c, d⟩ = ⟨a * c - b * d, a * d + b * c⟩ ∧
    conj (⟨a, b⟩ : Aeth K 0) = ⟨a, -b⟩ ∧ mul (X : Aeth K 0) X = ⟨-1, 0⟩ ∧
    norm (⟨a, b⟩ : Aeth K 0) = a ^ 2 + b ^ 2 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext <;> simp only [mul] <;> ring
  · ext <;> simp only [conj] <;> ring
  · ext <;> simp only [mul, X] <;> ring
  · simp only [norm]; ring

/-- The trace-zero generator `ℓ = 2x − δ = q − q⁻¹` (the corpus `h`). -/
def ell (δ : K) : Aeth K δ := ⟨-δ, 2⟩

theorem ell_props :
    ell δ = sub X (conj X) ∧ conj (ell δ) = neg (ell δ) ∧
    mul (ell δ) (ell δ) = ofK (δ ^ 2 - 4) := by
  refine ⟨?_, ?_, ?_⟩
  · ext <;> simp only [ell, sub, X, conj] <;> ring
  · ext <;> simp only [ell, conj, neg] <;> ring
  · ext <;> simp only [ell, mul, ofK] <;> ring

end Aeth

open Aeth

/-- Classical one-step Cayley–Dickson double of `K` (trivial involution): `a + b ℓ`, `ℓ² = −γ`. -/
@[ext] structure CD1 (K : Type*) (γ : K) where
  a : K
  b : K

namespace CD1
variable {K : Type*} [CommRing K] {γ : K}
def mul (u v : CD1 K γ) : CD1 K γ := ⟨u.a * v.a - γ * v.b * u.b, v.b * u.a + u.b * v.a⟩
end CD1

section CD1Aeth
variable {K : Type*} [CommRing K] (δ : K)

/-- `a + b ℓ ↦ a + b (2x − δ)`. -/
def cd1ToAeth (u : CD1 K (4 - δ ^ 2)) : Aeth K δ := ⟨u.a - δ * u.b, 2 * u.b⟩

theorem cd1_to_aeth_mul (u v : CD1 K (4 - δ ^ 2)) :
    cd1ToAeth δ (CD1.mul u v) = Aeth.mul (cd1ToAeth δ u) (cd1ToAeth δ v) := by
  ext <;> simp only [cd1ToAeth, CD1.mul, Aeth.mul] <;> ring

/-- With `2` a unit the classical double **is** the aether. -/
theorem cd1_to_aeth_bijective_of_two_unit (t : K) (ht : 2 * t = 1) :
    (∀ u, (⟨(cd1ToAeth δ u).re + δ * t * (cd1ToAeth δ u).im, t * (cd1ToAeth δ u).im⟩ :
        CD1 K (4 - δ ^ 2)) = u) ∧
    (∀ z : Aeth K δ, cd1ToAeth δ ⟨z.re + δ * t * z.im, t * z.im⟩ = z) := by
  constructor
  · intro u; ext
    · simp only [cd1ToAeth]; linear_combination (δ * u.b) * ht
    · simp only [cd1ToAeth]; linear_combination u.b * ht
  · intro z; ext
    · simp only [cd1ToAeth]; ring
    · simp only [cd1ToAeth]; linear_combination z.im * ht

end CD1Aeth

/-- Over `ℤ` the root `x` is not in the classical double: the aether is the characteristic-free
first Cayley–Dickson step, not `K ⊕ Kℓ`. -/
theorem cd1_to_aeth_not_surjective_int (δ : ℤ) : ¬ ∃ u, cd1ToAeth δ u = (X : Aeth ℤ δ) := by
  rintro ⟨u, hu⟩
  have h := congrArg Aeth.im hu
  simp only [cd1ToAeth, X] at h
  omega

/-- **Split aether at a root `q ∈ K`**: evaluation at `q` is multiplicative, and
`(x − q)(x − q⁻¹) = 0` with `x − q ≠ 0`, `N(x − q) = 0`. So at real `q ≠ ±1` no stage of the
doubling is a division algebra. -/
theorem aeth_split_zero_divisor {K : Type*} [CommRing K] [Nontrivial K] (δ q qi : K)
    (hq : q * qi = 1) (hs : q + qi = δ) :
    (∀ z w : Aeth K δ, (Aeth.mul z w).re + (Aeth.mul z w).im * q =
        (z.re + z.im * q) * (w.re + w.im * q)) ∧
    Aeth.mul (⟨-q, 1⟩ : Aeth K δ) ⟨-qi, 1⟩ = Aeth.zero ∧
    (⟨-q, 1⟩ : Aeth K δ) ≠ Aeth.zero ∧ Aeth.norm (⟨-q, 1⟩ : Aeth K δ) = 0 := by
  have hq2 : q ^ 2 = δ * q - 1 := by rw [← hs]; linear_combination -hq
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro z w; simp only [Aeth.mul]; linear_combination (-(z.im * w.im)) * hq2
  · ext <;> simp only [Aeth.mul, Aeth.zero, Aeth.ofK]
    · linear_combination hq
    · rw [← hs]; ring
  · intro h; have := congrArg Aeth.im h; simp [Aeth.zero, Aeth.ofK] at this
  · simp only [Aeth.norm]; rw [← hs]; linear_combination -hq

/-! ## §2 The quaternion step `CD2 K δ γ = k_q ⊕ k_q ℓ`, `ℓ² = −γ` -/

@[ext] structure CD2 (K : Type*) (δ γ : K) where
  fst : Aeth K δ
  snd : Aeth K δ
deriving DecidableEq

namespace CD2

variable {K : Type*} [CommRing K] {δ γ : K}

def add (u v : CD2 K δ γ) : CD2 K δ γ := ⟨Aeth.add u.fst v.fst, Aeth.add u.snd v.snd⟩
def neg (u : CD2 K δ γ) : CD2 K δ γ := ⟨Aeth.neg u.fst, Aeth.neg u.snd⟩
/-- `(a + bℓ)(c + dℓ) = (ac − γ d̄ b) + (d a + b c̄) ℓ`. -/
def mul (u v : CD2 K δ γ) : CD2 K δ γ :=
  ⟨Aeth.sub (Aeth.mul u.fst v.fst) (Aeth.smul γ (Aeth.mul (Aeth.conj v.snd) u.snd)),
   Aeth.add (Aeth.mul v.snd u.fst) (Aeth.mul u.snd (Aeth.conj v.fst))⟩
def conj (u : CD2 K δ γ) : CD2 K δ γ := ⟨Aeth.conj u.fst, Aeth.neg u.snd⟩
def ofK (c : K) : CD2 K δ γ := ⟨Aeth.ofK c, Aeth.zero⟩
def ofAeth (z : Aeth K δ) : CD2 K δ γ := ⟨z, Aeth.zero⟩
def L : CD2 K δ γ := ⟨Aeth.zero, Aeth.one⟩
def norm (u : CD2 K δ γ) : K := Aeth.norm u.fst + γ * Aeth.norm u.snd

theorem L_sq : mul (L : CD2 K δ γ) L = ofK (-γ) := by
  ext <;> simp only [mul, L, ofK, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add,
    Aeth.zero, Aeth.one, Aeth.ofK] <;> ring

/-- `ℓ z = z̄ ℓ`: the new unit implements the deck involution. -/
theorem L_mul_ofAeth (z : Aeth K δ) :
    mul (L : CD2 K δ γ) (ofAeth z) = mul (ofAeth (Aeth.conj z)) L := by
  ext <;> simp only [mul, L, ofAeth, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add,
    Aeth.zero, Aeth.one, Aeth.ofK] <;> ring

theorem mul_assoc' (u v w : CD2 K δ γ) : mul (mul u v) w = mul u (mul v w) := by
  ext <;> simp only [mul, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add] <;> ring

theorem conj_conj (u : CD2 K δ γ) : conj (conj u) = u := by
  ext <;> simp only [conj, Aeth.conj, Aeth.neg] <;> ring

theorem conj_mul (u v : CD2 K δ γ) : conj (mul u v) = mul (conj v) (conj u) := by
  ext <;> simp only [mul, conj, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add,
    Aeth.neg] <;> ring

theorem mul_conj (u : CD2 K δ γ) : mul u (conj u) = ofK (norm u) := by
  ext <;> simp only [mul, conj, ofK, norm, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add,
    Aeth.neg, Aeth.ofK, Aeth.zero, Aeth.norm] <;> ring

theorem norm_mul (u v : CD2 K δ γ) : norm (mul u v) = norm u * norm v := by
  simp only [norm, mul, Aeth.norm, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add]; ring

/-- **Each doubling with `γ = 1` adjoins a fresh copy of the `δ = 0` aether** (`q = i`):
`a + b ℓ ↦ (a, b)` is multiplicative from `Aeth K 0` and the doubled conjugation restricts to
the deck map. With general `γ`, `K[ℓ] = K[y]/(y² + γ)` is the aether only when `γ = 1`. -/
theorem ell_subalgebra_is_aeth_zero (z w : Aeth K 0) :
    (mul (⟨Aeth.ofK z.re, Aeth.ofK z.im⟩ : CD2 K δ 1) ⟨Aeth.ofK w.re, Aeth.ofK w.im⟩ =
      ⟨Aeth.ofK (Aeth.mul z w).re, Aeth.ofK (Aeth.mul z w).im⟩) ∧
    conj (⟨Aeth.ofK z.re, Aeth.ofK z.im⟩ : CD2 K δ 1) =
      ⟨Aeth.ofK (Aeth.conj z).re, Aeth.ofK (Aeth.conj z).im⟩ := by
  constructor <;> ext <;> simp only [mul, conj, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj,
    Aeth.add, Aeth.neg, Aeth.ofK] <;> ring

/-- Hamilton's quaternions: `δ = 0`, `γ = 1`; the norm is a sum of four squares. -/
theorem hamilton_norm (a b c d : K) :
    norm (⟨⟨a, b⟩, ⟨c, d⟩⟩ : CD2 K 0 1) = a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 := by
  simp only [norm, Aeth.norm]; ring

/-- `γ ↦ −γ` when `u² = −1` in `K`: `(a, b) ↦ (a, u b)` is multiplicative. -/
theorem sign_flip_mul (u : K) (hu : u * u = -1) (x y : CD2 K δ γ) :
    (⟨(mul x y).fst, Aeth.smul u (mul x y).snd⟩ : CD2 K δ (-γ)) =
      mul (⟨x.fst, Aeth.smul u x.snd⟩ : CD2 K δ (-γ)) ⟨y.fst, Aeth.smul u y.snd⟩ := by
  ext <;> simp only [mul, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add]
  · linear_combination (-γ * ((y.snd.re + δ * y.snd.im) * x.snd.re - -y.snd.im * x.snd.im)) * hu
  · linear_combination (-γ * ((y.snd.re + δ * y.snd.im) * x.snd.im + -y.snd.im * x.snd.re +
      δ * -y.snd.im * x.snd.im)) * hu
  · ring
  · ring

end CD2


/-! ### The split form `γ = −1` is `End(K²)`; conjugation is the adjugate -/

/-- `[[a, b], [c, d]] ∈ End(K²)`, recorded without `Matrix`. -/
@[ext] structure M2 (K : Type*) where
  a : K
  b : K
  c : K
  d : K

namespace M2
variable {K : Type*} [CommRing K]
def mul (x y : M2 K) : M2 K :=
  ⟨x.a * y.a + x.b * y.c, x.a * y.b + x.b * y.d, x.c * y.a + x.d * y.c, x.c * y.b + x.d * y.d⟩
/-- Adjugate = quaternion conjugation (the N12 bidoublet conjugation). -/
def adj (x : M2 K) : M2 K := ⟨x.d, -x.b, -x.c, x.a⟩
def det (x : M2 K) : K := x.a * x.d - x.b * x.c
end M2

section Split
variable {K : Type*} [CommRing K] {δ : K}

/-- `a + b ℓ ↦ ι(a) + ι(b) L` with `ι(x) = [[0, −1], [1, δ]]` (companion matrix of the aether
relation) and `L = [[0, 1], [1, 0]]`. -/
def toM2 (u : CD2 K δ (-1)) : M2 K :=
  ⟨u.fst.re - u.snd.im, -u.fst.im + u.snd.re, u.fst.im + u.snd.re + δ * u.snd.im,
   u.fst.re + δ * u.fst.im + u.snd.im⟩

theorem toM2_mul (u v : CD2 K δ (-1)) : toM2 (CD2.mul u v) = M2.mul (toM2 u) (toM2 v) := by
  ext <;> simp only [toM2, M2.mul, CD2.mul, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj,
    Aeth.add] <;> ring

theorem toM2_conj (u : CD2 K δ (-1)) : toM2 (CD2.conj u) = M2.adj (toM2 u) := by
  ext <;> simp only [toM2, M2.adj, CD2.conj, Aeth.conj, Aeth.neg] <;> ring

theorem toM2_det (u : CD2 K δ (-1)) : M2.det (toM2 u) = CD2.norm u := by
  simp only [toM2, M2.det, CD2.norm, Aeth.norm]; ring

/-- The rank-two vacuum relation matrix `E_s = [[0, 1], [−s, 0]]` (corpus `ckm-hodge-dual-coupling`)
squares to `−s`; at `s = 1` it is the complex structure `J`, the `δ = 0` aether root in `End(K²)`.
The companion matrix of the aether relation satisfies `X² = δX − 1`. -/
theorem cup_matrix_sq (s : K) :
    M2.mul (⟨0, 1, -s, 0⟩ : M2 K) ⟨0, 1, -s, 0⟩ = ⟨-s, 0, 0, -s⟩ ∧
    M2.mul (⟨0, -1, 1, δ⟩ : M2 K) ⟨0, -1, 1, δ⟩ = ⟨-1, -δ, δ, δ * δ - 1⟩ := by
  constructor <;> ext <;> simp only [M2.mul] <;> ring

/-- Inverse, available when `4 − δ² = −h²` is a unit. -/
def ofM2 (w : K) (m : M2 K) : CD2 K δ (-1) :=
  let A := m.c - m.b
  let B := m.d - m.a
  let a1 := w * (2 * A - δ * B)
  let b1 := w * (2 * B - δ * A)
  ⟨⟨m.a + b1, a1⟩, ⟨m.b + a1, b1⟩⟩

/-- **`CD(k_q, −1) ≅ End(K²)` whenever `h² = δ² − 4` is a unit.** -/
theorem split_quaternion_iso (w : K) (hw : w * (4 - δ ^ 2) = 1) :
    (∀ m : M2 K, toM2 (ofM2 (δ := δ) w m) = m) ∧ (∀ u : CD2 K δ (-1), ofM2 w (toM2 u) = u) := by
  constructor
  · intro m
    ext <;> simp only [toM2, ofM2]
    · ring
    · ring
    · linear_combination (m.c - m.b) * hw
    · linear_combination (m.d - m.a) * hw
  · intro u
    ext <;> simp only [toM2, ofM2]
    · linear_combination (u.snd.im) * hw
    · linear_combination (u.fst.im) * hw
    · linear_combination (u.fst.im) * hw
    · linear_combination (u.snd.im) * hw

/-- At `δ = 2` (`q = 1`) the map has a kernel: `(1 − x)(1 − ℓ) ↦ 0`. -/
theorem toM2_kernel_at_two :
    toM2 (⟨⟨1, -1⟩, ⟨-1, 1⟩⟩ : CD2 K 2 (-1)) = ⟨0, 0, 0, 0⟩ ∧
    ((⟨⟨1, -1⟩, ⟨-1, 1⟩⟩ : CD2 K 2 (-1)) ≠ ⟨⟨0, 0⟩, ⟨0, 0⟩⟩ ∨ (1 : K) = 0) := by
  refine ⟨?_, ?_⟩
  · ext <;> simp only [toM2] <;> ring
  · by_cases h : (1 : K) = 0
    · exact Or.inr h
    · left; intro he; apply h; have := congrArg (fun u => u.fst.re) he; simpa using this

end Split

/-! ## §3 The octonion step `CD3 K δ γ γ' = CD2 ⊕ CD2 ℓ'` -/

namespace CD2
variable {K : Type*} [CommRing K] {δ γ : K}
def sub (u v : CD2 K δ γ) : CD2 K δ γ := ⟨Aeth.sub u.fst v.fst, Aeth.sub u.snd v.snd⟩
def smul (c : K) (u : CD2 K δ γ) : CD2 K δ γ := ⟨Aeth.smul c u.fst, Aeth.smul c u.snd⟩
def zero : CD2 K δ γ := ofK 0
def one : CD2 K δ γ := ofK 1
end CD2

@[ext] structure CD3 (K : Type*) (δ γ γ' : K) where
  fst : CD2 K δ γ
  snd : CD2 K δ γ
deriving DecidableEq

namespace CD3
variable {K : Type*} [CommRing K] {δ γ γ' : K}

def mul (u v : CD3 K δ γ γ') : CD3 K δ γ γ' :=
  ⟨CD2.sub (CD2.mul u.fst v.fst) (CD2.smul γ' (CD2.mul (CD2.conj v.snd) u.snd)),
   CD2.add (CD2.mul v.snd u.fst) (CD2.mul u.snd (CD2.conj v.fst))⟩
def conj (u : CD3 K δ γ γ') : CD3 K δ γ γ' := ⟨CD2.conj u.fst, CD2.neg u.snd⟩
def smul (c : K) (u : CD3 K δ γ γ') : CD3 K δ γ γ' := ⟨CD2.smul c u.fst, CD2.smul c u.snd⟩
def L' : CD3 K δ γ γ' := ⟨CD2.zero, CD2.one⟩
def norm (u : CD3 K δ γ γ') : K := CD2.norm u.fst + γ' * CD2.norm u.snd

set_option maxHeartbeats 4000000 in
/-- **Left alternativity** `x(xy) = (xx)y` over every commutative ring and every `δ, γ, γ'`. -/
theorem left_alternative (x y : CD3 K δ γ γ') : mul x (mul x y) = mul (mul x x) y := by
  ext <;> simp only [mul, CD2.sub, CD2.smul, CD2.add, CD2.mul, CD2.conj, Aeth.sub,
    Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add, Aeth.neg] <;> ring

set_option maxHeartbeats 4000000 in
/-- **Right alternativity** `(yx)x = y(xx)`. -/
theorem right_alternative (x y : CD3 K δ γ γ') : mul (mul y x) x = mul y (mul x x) := by
  ext <;> simp only [mul, CD2.sub, CD2.smul, CD2.add, CD2.mul, CD2.conj, Aeth.sub,
    Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add, Aeth.neg] <;> ring

/-- `L_{ℓ'} ∘ L_{ℓ'} = −γ'`: a complex structure on `O` at `γ' = 1` (Furey's `L_{e₇}`). -/
theorem L'_left_sq (y : CD3 K δ γ γ') : mul L' (mul L' y) = smul (-γ') y := by
  ext <;> simp only [mul, L', smul, CD2.zero, CD2.one, CD2.ofK, CD2.sub, CD2.smul, CD2.add,
    CD2.mul, CD2.conj, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add, Aeth.neg,
    Aeth.ofK, Aeth.zero] <;> ring

end CD3

/-- **Octonions are not associative**: at `δ = 0, γ = γ' = 1` over `ℤ`,
`(x ℓ) ℓ' ≠ x (ℓ ℓ')` for the three Cayley–Dickson units. -/
theorem octonion_not_associative :
    let i : CD3 ℤ 0 1 1 := ⟨⟨⟨0, 1⟩, ⟨0, 0⟩⟩, CD2.zero⟩
    let j : CD3 ℤ 0 1 1 := ⟨⟨⟨0, 0⟩, ⟨1, 0⟩⟩, CD2.zero⟩
    let l : CD3 ℤ 0 1 1 := ⟨CD2.zero, CD2.one⟩
    CD3.mul (CD3.mul i j) l ≠ CD3.mul i (CD3.mul j l) := by
  intro i j l h
  have := congrArg (fun u : CD3 ℤ 0 1 1 => u.snd.snd.im) h
  simp [i, j, l, CD3.mul, CD2.sub, CD2.smul, CD2.add, CD2.mul, CD2.conj, CD2.zero,
    CD2.one, CD2.ofK, Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add, Aeth.neg, Aeth.ofK,
    Aeth.zero] at this


set_option maxHeartbeats 8000000 in
/-- **Composition (eight-square identity)**: `N(xy) = N(x) N(y)` over every commutative ring. -/
theorem CD3.norm_mul {K : Type*} [CommRing K] {δ γ γ' : K} (x y : CD3 K δ γ γ') :
    CD3.norm (CD3.mul x y) = CD3.norm x * CD3.norm y := by
  simp only [CD3.norm, CD3.mul, CD2.norm, CD2.sub, CD2.smul, CD2.add, CD2.mul, CD2.conj, Aeth.norm,
    Aeth.sub, Aeth.mul, Aeth.smul, Aeth.conj, Aeth.add, Aeth.neg]
  ring


/-! ### Octonions as a `ℤ/2³`-graded quasialgebra (Albuquerque–Majid), checked over `ℤ`

Basis `e i`, `i < 8`, bit 0 = aether root `x`, bit 1 = `ℓ`, bit 2 = `ℓ'`. -/

def octBasis (i : Fin 8) : CD3 ℤ 0 1 1 :=
  let v : ℕ → ℤ := fun k => if i.val = k then 1 else 0
  ⟨⟨⟨v 0, v 1⟩, ⟨v 2, v 3⟩⟩, ⟨⟨v 4, v 5⟩, ⟨v 6, v 7⟩⟩⟩

/-- The associator sign: `−1` iff the three grades are linearly independent in `𝔽₂³`. -/
def amSign (a b c : Fin 8) : ℤ :=
  if a.val ≠ 0 ∧ b.val ≠ 0 ∧ c.val ≠ 0 ∧ a ≠ b ∧ b ≠ c ∧ a ≠ c ∧
      (a.val ^^^ b.val ^^^ c.val) ≠ 0 then -1 else 1

/-- **Grading**: `e_a e_b = ± e_{a ⊕ b}`. -/
theorem oct_graded : ∀ a b : Fin 8,
    CD3.mul (octBasis a) (octBasis b) = octBasis ⟨(a.val ^^^ b.val) % 8, Nat.mod_lt _ (by norm_num)⟩ ∨
    CD3.mul (octBasis a) (octBasis b) =
      CD3.smul (-1) (octBasis ⟨(a.val ^^^ b.val) % 8, Nat.mod_lt _ (by norm_num)⟩) := by
  decide +kernel

/-- **Associator is the `±1` cocycle**: `(e_a e_b) e_c = φ(a,b,c) e_a (e_b e_c)`. -/
theorem oct_associator_sign : ∀ a b c : Fin 8,
    CD3.mul (CD3.mul (octBasis a) (octBasis b)) (octBasis c) =
      CD3.smul (amSign a b c) (CD3.mul (octBasis a) (CD3.mul (octBasis b) (octBasis c))) := by
  decide +kernel


/-! ## §4 Ladder operators on the Koszul dual of the vacuum algebra -/

section KoszulDual
variable {K : Type*} [CommRing K]

/-- Quadratic dual of `Vac(V) = K⟨x₁,x₂⟩/(x₁x₂ − s x₂x₁)`: a degree-two form
`Σ cᵢⱼ ξᵢξⱼ` (coefficients `c₁₁, c₁₂, c₂₁, c₂₂`) annihilates the relation iff it is a
combination of `ξ₁²`, `ξ₂²` and `s ξ₁ξ₂ + ξ₂ξ₁`; the pairing with `x₁x₂ − s x₂x₁` sees only
`c₁₂ − s c₂₁` (`c₁₁, c₂₂` are free). So `Λ_s = K⟨ξ₁,ξ₂⟩/(ξ₁², ξ₂², ξ₂ξ₁ + s ξ₁ξ₂)`. -/
theorem vac_rank_two_quadratic_dual (s c12 c21 : K) :
    (c12 * 1 + c21 * (-s) = 0) ↔
      ∃ t : K, c12 = s * t ∧ c21 = t := by
  constructor
  · intro h; exact ⟨c21, by linear_combination h, rfl⟩
  · rintro ⟨t, h1, h2⟩; subst h1 h2; ring

/-- `Λ_s` on the basis `1, ξ₁, ξ₂, ξ₁ξ₂`. -/
@[ext] structure L4 (K : Type*) where
  e0 : K
  e1 : K
  e2 : K
  e12 : K

namespace L4
variable (s si : K)
/-- creation `c₁ = ξ₁ ·`. -/
def c1 (f : L4 K) : L4 K := ⟨0, f.e0, 0, f.e2⟩
/-- creation `c₂ = ξ₂ ·`, using `ξ₂ξ₁ = −s ξ₁ξ₂`. -/
def c2 (f : L4 K) : L4 K := ⟨0, 0, f.e0, -s * f.e1⟩
/-- annihilation `a₁ = ∂₁`. -/
def a1 (f : L4 K) : L4 K := ⟨f.e1, 0, f.e12, 0⟩
/-- annihilation `a₂ = ∂₂` (needs `s⁻¹ = si`). -/
def a2 (f : L4 K) : L4 K := ⟨f.e2, -si * f.e12, 0, 0⟩
def add (f g : L4 K) : L4 K := ⟨f.e0 + g.e0, f.e1 + g.e1, f.e2 + g.e2, f.e12 + g.e12⟩
def smul (r : K) (f : L4 K) : L4 K := ⟨r * f.e0, r * f.e1, r * f.e2, r * f.e12⟩
def zero : L4 K := ⟨0, 0, 0, 0⟩
/-- Number operator `N = c₁a₁ + c₂a₂`. -/
def N (f : L4 K) : L4 K := add (c1 (a1 f)) (c2 s (a2 si f))
end L4

/-- **`s`-twisted CAR on `Λ_s`** (Pusz–Woronowicz type), for `s · si = 1`. -/
theorem twisted_car (s si : K) (hs : s * si = 1) (f : L4 K) :
    L4.c1 (L4.c1 f) = L4.zero ∧ L4.c2 s (L4.c2 s f) = L4.zero ∧
    L4.a1 (L4.a1 f) = L4.zero ∧ L4.a2 si (L4.a2 si f) = L4.zero ∧
    L4.add (L4.a1 (L4.c1 f)) (L4.c1 (L4.a1 f)) = f ∧
    L4.add (L4.a2 si (L4.c2 s f)) (L4.c2 s (L4.a2 si f)) = f ∧
    L4.c2 s (L4.c1 f) = L4.smul (-s) (L4.c1 (L4.c2 s f)) ∧
    L4.a1 (L4.c2 s f) = L4.smul (-s) (L4.c2 s (L4.a1 f)) ∧
    L4.a2 si (L4.c1 f) = L4.smul (-si) (L4.c1 (L4.a2 si f)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    ext <;> simp only [L4.c1, L4.c2, L4.a1, L4.a2, L4.add, L4.smul, L4.zero] <;>
    first | ring1 | linear_combination f.e1 * hs | linear_combination -f.e1 * hs |
      linear_combination f.e12 * hs

/-- **Charge quantisation at every `s`**: the number operator is the degree,
eigenvalues `0, 1, 1, 2` on `1, ξ₁, ξ₂, ξ₁ξ₂`. -/
theorem number_operator_degree (s si : K) (hs : s * si = 1) (f : L4 K) :
    L4.N s si f = ⟨0, f.e1, f.e2, 2 * f.e12⟩ := by
  ext <;> simp only [L4.N, L4.c1, L4.c2, L4.a1, L4.a2, L4.add]
  · ring
  · ring
  · ring
  · linear_combination f.e12 * hs

/-- `Λ(K³)` (colour `W`, `s = 1`) on `1, e₁, e₂, e₃, e₁₂, e₁₃, e₂₃, e₁₂₃`. -/
@[ext] structure L8 (K : Type*) where
  e0 : K
  e1 : K
  e2 : K
  e3 : K
  e12 : K
  e13 : K
  e23 : K
  e123 : K

namespace L8
def c1 (f : L8 K) : L8 K := ⟨0, f.e0, 0, 0, f.e2, f.e3, 0, f.e23⟩
def c2 (f : L8 K) : L8 K := ⟨0, 0, f.e0, 0, -f.e1, 0, f.e3, -f.e13⟩
def c3 (f : L8 K) : L8 K := ⟨0, 0, 0, f.e0, 0, -f.e1, -f.e2, f.e12⟩
def a1 (f : L8 K) : L8 K := ⟨f.e1, 0, f.e12, f.e13, 0, 0, f.e123, 0⟩
def a2 (f : L8 K) : L8 K := ⟨f.e2, -f.e12, 0, f.e23, 0, -f.e123, 0, 0⟩
def a3 (f : L8 K) : L8 K := ⟨f.e3, -f.e13, -f.e23, 0, f.e123, 0, 0, 0⟩
def add (f g : L8 K) : L8 K :=
  ⟨f.e0 + g.e0, f.e1 + g.e1, f.e2 + g.e2, f.e3 + g.e3, f.e12 + g.e12, f.e13 + g.e13,
   f.e23 + g.e23, f.e123 + g.e123⟩
def neg (f : L8 K) : L8 K :=
  ⟨-f.e0, -f.e1, -f.e2, -f.e3, -f.e12, -f.e13, -f.e23, -f.e123⟩
def zero : L8 K := ⟨0, 0, 0, 0, 0, 0, 0, 0⟩
/-- `{x, y} f = x (y f) + y (x f)`. -/
def acomm (x y : L8 K → L8 K) (f : L8 K) : L8 K := add (x (y f)) (y (x f))
def N (f : L8 K) : L8 K := add (add (c1 (a1 f)) (c2 (a2 f))) (c3 (a3 f))
end L8

/-- **Furey's ladder algebra `{αᵢ, αⱼ†} = δᵢⱼ`, `{αᵢ, αⱼ} = {αᵢ†, αⱼ†} = 0`** on `Λ(W)`,
`rank W = 3`, over any commutative ring. -/
theorem car_rank_three (f : L8 K) :
    L8.acomm L8.a1 L8.c1 f = f ∧ L8.acomm L8.a2 L8.c2 f = f ∧ L8.acomm L8.a3 L8.c3 f = f ∧
    L8.acomm L8.a1 L8.c2 f = L8.zero ∧ L8.acomm L8.a1 L8.c3 f = L8.zero ∧
    L8.acomm L8.a2 L8.c1 f = L8.zero ∧ L8.acomm L8.a2 L8.c3 f = L8.zero ∧
    L8.acomm L8.a3 L8.c1 f = L8.zero ∧ L8.acomm L8.a3 L8.c2 f = L8.zero ∧
    L8.acomm L8.c1 L8.c2 f = L8.zero ∧ L8.acomm L8.c1 L8.c3 f = L8.zero ∧
    L8.acomm L8.c2 L8.c3 f = L8.zero ∧ L8.c1 (L8.c1 f) = L8.zero ∧
    L8.c2 (L8.c2 f) = L8.zero ∧ L8.c3 (L8.c3 f) = L8.zero := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    ext <;> simp only [L8.acomm, L8.add, L8.zero, L8.c1, L8.c2, L8.c3, L8.a1, L8.a2, L8.a3] <;>
    ring

/-- **Number operator = degree on `Λ(W)`**: eigenvalue `|S|` on `e_S`; multiplicities
`1, 3, 3, 1`; the top state `e₁₂₃` spans `Λ³W` (the N34 volume line), eigenvalue `3`.
Furey's `Q = N/3` is the physics reading of this integer grading. -/
theorem number_operator_rank_three (f : L8 K) :
    L8.N f = ⟨0, f.e1, f.e2, f.e3, 2 * f.e12, 2 * f.e13, 2 * f.e23, 3 * f.e123⟩ := by
  ext <;> simp only [L8.N, L8.add, L8.c1, L8.c2, L8.c3, L8.a1, L8.a2, L8.a3] <;> ring

end KoszulDual

end QOU.PreTranscription.T2FureyCayleyDicksonAether

