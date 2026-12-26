import Mathlib.Tactic
import Mathlib.Algebra.Group.Conj

/-!
# Readings of "its own antiparticle" under the CP image: `Z`, `γ` and the Higgs candidates

N12 follow-on, bean `qou-4tee` (2026-12-18). Audit note:
`/mnt/project-files/n12-electroweak-attack-2026-12-18/followon-higgs-qou-4tee.md`.

`def:antiparticle` (owner rulings 2026-12-05 "Route A", 2026-12-07 "CP image: dual weights plus
mirror") makes the antiparticle the mirror word (`σᵢ^ε ↦ σᵢ^{-ε}`, order kept) with dual weights.
On a Hecke element the mirror is the bar involution (`σ ↦ σ⁻¹`, `q ↦ q⁻¹`, coefficients barred).
The Z boson `σ₀⁶` closes to the chiral link `T(2,6)`, so it is not self-conjugate in the strict
(isotopy) sense. This file proves the algebra behind the readings compared in the audit note.

Scope (owner ruling 2026-12-26, `QOU.StandardModel.HiggsCarrierCriterion`): the Higgs carrier
`T(2,8)` stands for the doublet `H`, and the boson `h` is its bar-even part (`aplus_eight`). The
"its own antiparticle" test applies to that `A₊` part, not to the chiral word `σ₀⁸`, so the
exponent-sum obstruction of §1 on `σ₀⁸` is not an objection to `T(2,8)` as the carrier.

* §1 `not_isConj_mirror_of_expSum`: in any group with a homomorphism to `ℤ` that the mirror
  negates (the exponent sum of `B_n`, Artin), an element of non-zero exponent sum is never
  conjugate to its mirror. Exponent sums of the candidate words (`expSum_*`).
* §2 Components of the closures, by `decide` (`components_*`).
* §3 The photon. `photon_cp_family`: the CP image of `γ(φ)` is again of the photon's shape,
  `(1 - hΦ̄)·γ(φ')`. `photon_cp_chars`: the two one-dimensional characters force
  `[2](Φ - Φ̄) = 0` and `φ̄₀₁ - φ₀₁ = qΦ̄ - q⁻¹Φ` if the CP image is conjugate to `γ(φ)`.
  `photon_cp_det_diff`: in the two-dimensional irreducible representation, on the line
  `φ₁ = -φ₀` with bar-fixed weights, the determinants differ by `2φ₀φ₀₁(q³ - q⁻³)`.
  `photon_neutral_line_cp_fixed`: on `φ₁ = -φ₀, φ₀₁ = 0` the CP image is `γ` itself.
* §4 The two-strand slot. `mirror_not_linear`: `σ ↦ σ⁻¹` is not a linear algebra map
  (`t² - (h t + 1) = -2h t`). `iota_quadratic`: `σ ↦ -σ⁻¹` is (the Iwahori–Matsumoto-type
  involution, which is the channel swap). `aplus_six`, `aplus_eight`: the bar-even part of
  `σ⁶`, `σ⁸` in the slot is the scalar `q⁶ + q⁻⁶`, `q⁸ + q⁻⁸`.

Mathlib only, ring-first (no division; `q * qi = 1` as a hypothesis), no `sorry`, no axiom.
Cited, not formalised: the exponent sum `B_n → ℤ` is a homomorphism (Artin 1925; Kassel–Turaev
GTM 247, §1.1); the closure permutation fixes the component count (Rolfsen ch. 1).
-/

set_option autoImplicit false

namespace QOU.StandardModel.HiggsCPReadings

/-! ## §1 The exponent-sum obstruction -/

/-- In a group with a homomorphism `e` to `ℤ` that the mirror `M` negates, an element with
non-zero exponent sum is not conjugate to its mirror. -/
theorem not_isConj_mirror_of_expSum {G : Type*} [Group G] (e : G →* Multiplicative ℤ)
    (M : G →* G) (hM : ∀ g, e (M g) = (e g)⁻¹) (β : G)
    (hβ : Multiplicative.toAdd (e β) ≠ 0) : ¬ IsConj β (M β) := by
  intro h
  obtain ⟨c, hc⟩ := isConj_iff.mp h
  have h1 : e β = e (M β) := by
    rw [← hc, map_mul, map_mul, map_inv, mul_comm (e c) (e β), mul_assoc, mul_inv_cancel,
      mul_one]
  rw [hM] at h1
  apply hβ
  have h2 : Multiplicative.toAdd (e β) = Multiplicative.toAdd ((e β)⁻¹) := congrArg _ h1
  rw [toAdd_inv] at h2
  omega

/-- Corollary used for the helicity reading: conjugate to its mirror forces exponent sum `0`. -/
theorem expSum_zero_of_isConj_mirror {G : Type*} [Group G] (e : G →* Multiplicative ℤ)
    (M : G →* G) (hM : ∀ g, e (M g) = (e g)⁻¹) (β : G) (h : IsConj β (M β)) :
    Multiplicative.toAdd (e β) = 0 := by
  by_contra hne
  exact not_isConj_mirror_of_expSum e M hM β hne h

/-- Words: letter `±(i+1)` is `σᵢ^{±1}`. -/
abbrev Word := List ℤ

def sgn (a : ℤ) : ℤ := if 0 < a then 1 else -1

/-- Exponent sum (= writhe of the closure diagram). -/
def expSum (w : Word) : ℤ := (w.map sgn).sum

def mirror (w : Word) : Word := w.map (fun a => -a)

def fig8 : Word := [1, -2, 1, -2]
def torus (n : ℕ) : Word := List.replicate n 1
def higgsB3 : Word := List.replicate 8 1 ++ [2]
def belted : Word := [1, 1, 2, 2, 1, -3, -2, -2, -2, -3]
def electron : Word := [1, 2, 1]
def vertex : Word := [1, -2]

theorem expSum_values :
    expSum fig8 = 0 ∧ expSum belted = 0 ∧ expSum vertex = 0 ∧ expSum (torus 6) = 6 ∧
    expSum (torus 8) = 8 ∧ expSum higgsB3 = 9 ∧ expSum electron = 3 ∧
    expSum [1] = 1 ∧ expSum [2] = 1 := by decide

theorem expSum_mirror_values :
    expSum (mirror (torus 6)) = -6 ∧ expSum (mirror (torus 8)) = -8 ∧
    expSum (mirror fig8) = 0 ∧ expSum (mirror belted) = 0 := by decide

/-! ## §2 Components of the closures -/

def swapAt : ℕ → List ℕ → List ℕ
  | 0, a :: b :: l => b :: a :: l
  | i + 1, a :: l => a :: swapAt i l
  | _, l => l

def finalLabels : Word → List ℕ → List ℕ
  | [], l => l
  | a :: w, l => finalLabels w (swapAt (a.natAbs - 1) l)

/-- Final position of the strand that starts at position `i`. -/
def endPos (w : Word) (n i : ℕ) : ℕ := (finalLabels w (List.range n)).idxOf i

def iter (f : ℕ → ℕ) : ℕ → ℕ → ℕ
  | 0, x => x
  | k + 1, x => iter f k (f x)

/-- Number of closure components: positions that are the least element of their orbit. -/
def components (w : Word) (n : ℕ) : ℕ :=
  ((List.range n).filter
    (fun i => (List.range n).all (fun k => decide (i ≤ iter (endPos w n) k i)))).length

theorem components_values :
    components fig8 3 = 1 ∧ components (torus 6) 2 = 2 ∧ components (torus 8) 2 = 2 ∧
    components higgsB3 3 = 2 ∧ components belted 4 = 2 ∧ components electron 3 = 2 ∧
    components [] 3 = 3 ∧ components [1] 3 = 2 ∧ components [2] 3 = 2 ∧
    components vertex 3 = 1 := by decide

/-! ## §3 The photon `γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` -/

section Photon

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The CP image of the photon representative is again of the photon's shape:
`1 + a σ₀⁻¹ + b σ₁⁻¹ + c σ₀⁻¹σ₁ = (1 - h(a+b)) + (a + hc) σ₀ + (b - hc) σ₁ + c σ₀σ₁⁻¹`,
using only `σᵢ⁻¹ = σᵢ - h`. Here `a, b, c` are the barred weights. -/
theorem photon_cp_family (s0 s1 t0 t1 : A) (h a b c : R)
    (ht0 : t0 = s0 - algebraMap R A h) (ht1 : t1 = s1 - algebraMap R A h) :
    (1 : A) + a • t0 + b • t1 + c • (t0 * s1)
      = (1 - h * (a + b)) • (1 : A) + (a + h * c) • s0 + (b - h * c) • s1
          + c • (s0 * t1) := by
  subst ht0 ht1
  simp only [Algebra.algebraMap_eq_smul_one, sub_mul, mul_sub, smul_mul_assoc, one_mul,
    mul_one, mul_smul_comm]
  module

/-- The two one-dimensional characters (`σ ↦ q`, `σ ↦ -q⁻¹`) are class functions, so if the CP
image is conjugate to `γ(φ)` their values agree. With `Φ = φ₀ + φ₁`, `Φb` its bar, `p = φ₀₁`,
`pb` its bar, the equalities force `[2](Φ - Φb) = 0` and `pb - p = q Φb - qi Φ`. -/
theorem photon_cp_chars (q qi Φ Φb p pb : R)
    (hplus : 1 + q * Φ + p = 1 + qi * Φb + pb)
    (hminus : 1 - qi * Φ + p = 1 - q * Φb + pb) :
    (q + qi) * (Φ - Φb) = 0 ∧ pb - p = q * Φb - qi * Φ := by
  constructor
  · linear_combination hplus - hminus
  · linear_combination -hminus

/-- Bar-fixed weights, generic `q` (a domain with `q - qi ≠ 0`): the trivial character alone
forces `Φ = φ₀ + φ₁ = 0`. -/
theorem photon_cp_chars_barfixed {K : Type*} [CommRing K] [IsDomain K] (q qi Φ p : K)
    (hh : q - qi ≠ 0) (hplus : 1 + q * Φ + p = 1 + qi * Φ + p) : Φ = 0 := by
  have : (q - qi) * Φ = 0 := by linear_combination hplus
  rcases mul_eq_zero.mp this with h | h
  · exact absurd h hh
  · exact h

/-- The CP image of a class function's argument: a multiplicative character into a commutative
monoid takes one value on a conjugacy class. -/
theorem char_conj {G M : Type*} [Monoid G] [CommMonoid M] (χ : G →* M) (u : Gˣ) (x : G) :
    χ (↑u * x * ↑u⁻¹) = χ x := by
  rw [map_mul, map_mul, mul_comm (χ ↑u) (χ x), mul_assoc, ← map_mul, Units.mul_inv, map_one,
    mul_one]

/-- On the line `φ₁ = -φ₀`, `φ₀₁ = 0`, the CP image is the photon itself (the `h` cancels). -/
theorem photon_neutral_line_cp_fixed (s0 s1 t0 t1 : A) (h a : R)
    (ht0 : t0 = s0 - algebraMap R A h) (ht1 : t1 = s1 - algebraMap R A h) :
    (1 : A) + a • t0 - a • t1 = 1 + a • s0 - a • s1 := by
  subst ht0 ht1
  rw [smul_sub, smul_sub]
  abel

end Photon

section TwoDim

variable {R : Type*} [CommRing R]

/-- A `2 × 2` array over `R`, kept as four entries (no `Matrix` type; strangler `matrix-use`). -/
@[ext] structure M2 (R : Type*) where
  (a b c d : R)

namespace M2

def mul (x y : M2 R) : M2 R :=
  ⟨x.a * y.a + x.b * y.c, x.a * y.b + x.b * y.d, x.c * y.a + x.d * y.c, x.c * y.b + x.d * y.d⟩
def add (x y : M2 R) : M2 R := ⟨x.a + y.a, x.b + y.b, x.c + y.c, x.d + y.d⟩
def sub (x y : M2 R) : M2 R := ⟨x.a - y.a, x.b - y.b, x.c - y.c, x.d - y.d⟩
def smul (r : R) (x : M2 R) : M2 R := ⟨r * x.a, r * x.b, r * x.c, r * x.d⟩
def one : M2 R := ⟨1, 0, 0, 1⟩
def det (x : M2 R) : R := x.a * x.d - x.b * x.c

end M2

open M2

/-- The two-dimensional irreducible representation of `H₃` (eigenvalues `q`, `-qi`). -/
def S0 (q qi : R) : M2 R := ⟨q, 1, 0, -qi⟩
def S1 (q qi : R) : M2 R := ⟨-qi, 0, 1, q⟩

theorem S0_quadratic (q qi : R) (hq : q * qi = 1) :
    mul (S0 q qi) (S0 q qi) = add (smul (q - qi) (S0 q qi)) one := by
  ext <;> simp [S0, mul, add, smul, one] <;> first | ring1 | linear_combination hq

theorem S1_quadratic (q qi : R) (hq : q * qi = 1) :
    mul (S1 q qi) (S1 q qi) = add (smul (q - qi) (S1 q qi)) one := by
  ext <;> simp [S1, mul, add, smul, one] <;> first | ring1 | linear_combination hq

theorem S_braid (q qi : R) (hq : q * qi = 1) :
    mul (mul (S0 q qi) (S1 q qi)) (S0 q qi) = mul (mul (S1 q qi) (S0 q qi)) (S1 q qi) := by
  ext <;> simp [S0, S1, mul] <;> first
    | ring1
    | linear_combination hq
    | linear_combination -hq
    | linear_combination (q + qi) * hq
    | linear_combination (-(q + qi)) * hq

/-- The inverses `σᵢ⁻¹ = σᵢ - h` in the two-dimensional representation, written out. -/
def T0 (q qi : R) : M2 R := ⟨qi, 1, 0, -q⟩
def T1 (q qi : R) : M2 R := ⟨-q, 0, 1, qi⟩

theorem T0_eq (q qi : R) : T0 q qi = sub (S0 q qi) (smul (q - qi) one) := by
  ext <;> (simp [T0, S0, sub, smul, one]; try ring)

theorem T1_eq (q qi : R) : T1 q qi = sub (S1 q qi) (smul (q - qi) one) := by
  ext <;> (simp [T1, S1, sub, smul, one]; try ring)

/-- On the line `φ₁ = -φ₀` with bar-fixed weights `(a, c) = (φ₀, φ₀₁)`, the determinants of
`γ` and of its CP image in the two-dimensional irreducible representation differ by
`2 a c (q³ - qi³)`. Since the determinant is a class function, for generic `q` the CP image is
conjugate to `γ` (even in `H₃^×`) only if `a c = 0`. -/
theorem photon_cp_det_diff (q qi a c : R) (hq : q * qi = 1) :
    det (add (sub (add one (smul a (S0 q qi))) (smul a (S1 q qi)))
          (smul c (mul (S0 q qi) (T1 q qi))))
      - det (add (sub (add one (smul a (T0 q qi))) (smul a (T1 q qi)))
          (smul c (mul (T0 q qi) (S1 q qi))))
      = 2 * a * c * (q ^ 3 - qi ^ 3) := by
  simp only [det, add, sub, smul, mul, one, S0, S1, T0, T1]
  linear_combination 2 * a * c * (q - qi) * hq

end TwoDim

/-! ## §4 The two-strand slot `R[s]`, `s² = h s + 1`, `t = s⁻¹ = s - h` -/

section Slot

variable {R : Type*} [CommRing R]

/-- The linear map `s ↦ s⁻¹` does not respect the quadratic relation: the defect is `-2 h t`. -/
theorem mirror_not_linear (s h : R) (hs : s ^ 2 = h * s + 1) :
    (s - h) ^ 2 - (h * (s - h) + 1) = -2 * h * (s - h) := by
  linear_combination hs

/-- `s ↦ -s⁻¹` does respect it (the channel swap). -/
theorem iota_quadratic (s h : R) (hs : s ^ 2 = h * s + 1) :
    (-(s - h)) ^ 2 = h * (-(s - h)) + 1 := by
  linear_combination hs

theorem slot_mul_inv (s h : R) (hs : s ^ 2 = h * s + 1) : s * (s - h) = 1 := by
  linear_combination hs

theorem aplus_two (s q qi : R) (hq : q * qi = 1) (hs : s ^ 2 = (q - qi) * s + 1) :
    s ^ 2 + (s - (q - qi)) ^ 2 = q ^ 2 + qi ^ 2 := by
  linear_combination 2 * hs - 2 * hq

/-- The bar-even part of the Z slot word `σ⁶` is the scalar `q⁶ + q⁻⁶`. -/
theorem aplus_six (s q qi : R) (hq : q * qi = 1) (hs : s ^ 2 = (q - qi) * s + 1) :
    s ^ 6 + (s - (q - qi)) ^ 6 = q ^ 6 + qi ^ 6 := by
  have h2 := aplus_two s q qi hq hs
  have hst := slot_mul_inv s (q - qi) hs
  set t := s - (q - qi)
  set c := s ^ 2 + t ^ 2
  set c' := q ^ 2 + qi ^ 2
  have hc : s ^ 6 + t ^ 6 = c ^ 3 - 3 * (s * t) ^ 2 * c := by simp only [c]; ring
  have hc' : q ^ 6 + qi ^ 6 = c' ^ 3 - 3 * (q * qi) ^ 2 * c' := by simp only [c']; ring
  rw [hc, hc', hst, hq, h2]

/-- The bar-even part of the Higgs slot word `σ⁸` is the scalar `q⁸ + q⁻⁸`. -/
theorem aplus_eight (s q qi : R) (hq : q * qi = 1) (hs : s ^ 2 = (q - qi) * s + 1) :
    s ^ 8 + (s - (q - qi)) ^ 8 = q ^ 8 + qi ^ 8 := by
  have h2 := aplus_two s q qi hq hs
  have hst := slot_mul_inv s (q - qi) hs
  set t := s - (q - qi)
  have hc : s ^ 8 + t ^ 8 = ((s ^ 2 + t ^ 2) ^ 2 - 2 * (s * t) ^ 2) ^ 2 - 2 * (s * t) ^ 4 := by
    ring
  have hc' : q ^ 8 + qi ^ 8 = ((q ^ 2 + qi ^ 2) ^ 2 - 2 * (q * qi) ^ 2) ^ 2 - 2 * (q * qi) ^ 4 := by
    ring
  rw [hc, hc', hst, hq, h2]

/-- Bar-even parts are always fixed: for any involution `ι`, `x + ι x` is `ι`-fixed. So the
"A₊ part" reading passes every word and separates none. -/
theorem aplus_fixed {M : Type*} [AddCommMonoid M] (ι : M →+ M) (hι : ∀ x, ι (ι x) = x) (x : M) :
    ι (x + ι x) = x + ι x := by
  rw [map_add, hι, add_comm]

end Slot

end QOU.StandardModel.HiggsCPReadings
