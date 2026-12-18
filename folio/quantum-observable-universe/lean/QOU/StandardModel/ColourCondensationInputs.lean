import Mathlib.Tactic

/-!
# The two inputs behind `Λ³W ≅ 𝟙`: level 3 is forced, and the determinant is a transparent boson

**Tier: standard.** Beans `qou-omyv` / `qou-ni4b`, `qou-lxh5`. Follows
`ColourSingletFramingPhase.lean`, which reduced the named hypothesis
`Λ³W ≅ 𝟙` to two inputs: (i) reading the corpus Hecke strand at Markov level 3,
(ii) condensing its determinant `Λ³W`. Owner ruling 2026-12-04: `Λ³W ≅ 𝟙` stays a
named hypothesis until derived; the flavour `W` is not reused.

Ring-first throughout: every statement is a polynomial identity over a
commutative ring (no inverses), or uses only an order on the ring.

## §1 Level 3 is the only level that can be condensed

At Markov level `N` the strand has `dim_q Λᵏ W = q^{−k(N−k)} · G(N, k)` with `G`
the Gaussian binomial (Jimbo; Gasper–Rahman §1; cited). Two requirements:

* colour antisymmetry needs `Λ³W ≠ 0` (corpus chain
  `FibreDimensionForcesTL`, `qou-lxh5`), so `G(N, 3) ≠ 0`;
* condensing `Λ³W` needs it **invertible**. Then `Λ³W ⊗ W` is simple, and it
  contains both `S^{(2,1,1)}W` and `Λ⁴W`; with the first nonzero this forces
  `Λ⁴W = 0`, so `G(N, 4) = 0`.

`level_three_unique`: at `q > 0` these hold together iff `N = 3`, and then
`G(3, 3) = 1` (`gauss_self`): `Λ³W` has quantum dimension a unit.

## §2 The full twist on `S^{(2,1,1)}`

`S^{(3,1)}` is the Temperley–Lieb standard module on one cup and two through
lines (basis: cup at `{0,1}`, `{1,2}`, `{2,3}`); the conjugate `S^{(2,1,1)}` has
`σ'_i = e_i − q⁻¹`. Clearing the denominator, `T_i = q·σ'_i = q·e_i − 1` is a
polynomial matrix with `T² = (q² − 1)T + q²`. `fullTwist_211`:
`(T₁T₂T₃)⁴ = q⁸`, i.e. the full twist is `q⁻⁴ = q^{2c(2,1,1)}`.

## §3 Transparency pins the `SU(3)` normalisation to one value

The monodromy of `Λ³W` around `W` lives on `Λ³W ⊗ W ≅ S^{(2,1,1)}W` and equals
`θ_{(2,1,1)} / (θ_{Λ³W} θ_W) = κ¹²t⁴q⁻⁴ / (κ⁶t³q⁻⁶ · t) = κ⁶q²`
(ribbon axiom, `θ = ν_n · full twist`, `ν_n = κ^{n(n−1)} tⁿ`). Condensing
`Λ³W` to `𝟙` **as a braided category** needs `Λ³W` a transparent boson:
monodromy `1`, self-braiding `1` (`κ⁹q³ = 1`, `blockBraid_detSq`), twist `1`
(`κ⁶t³ = q⁶`). `transparent_boson_pins`: these give `κ³q = 1` and `t³ = q⁸`,
sharper than the `κ¹⁸`, `t⁹` relations of the earlier file. `su3_values` checks
`κ = s⁻¹`, `t = s⁸`, `q = s³` (written ring-first as `κ s = 1`).

## Status

The level is now **derived** from two named requirements (antisymmetry and
invertibility). The condensation itself (de-equivariantisation by the
Tannakian `⟨Λ³W⟩ ≅ Rep 𝔾_m`, Müller; Bruguières; EGNO §8.23) is cited, and its
hypotheses are exactly the transparent-boson equations of §3. What is **not**
derived: that the physical colour sector must be condensed (that is the
statement "colour singlets are `𝟙`"), which stays the named hypothesis.

## Literature

Jimbo (1986) and Gasper–Rahman, *Basic Hypergeometric Series*, §1 (Gaussian
binomials as `q`-dimensions); Goodman–Wenzl (1993) and Mathas (1999) for the
Temperley–Lieb / Specht dictionary; Müger, *Galois theory for braided tensor
categories* (2000); Bruguières (2000); Etingof–Gelaki–Nikshych–Ostrik,
*Tensor Categories* (2015) §8.23.
-/

namespace QOU.StandardModel.ColourCondensationInputs

open Matrix

/-! ## §1 Gaussian binomials and the level -/

section Gauss
variable {R : Type*} [CommRing R]

/-- Gaussian binomial `G(n, k)` by the `q`-Pascal rule
    `G(n+1, k+1) = G(n, k) + q^{k+1} G(n, k+1)`. -/
def gauss (q : R) : ℕ → ℕ → R
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => gauss q n k + q ^ (k + 1) * gauss q n (k + 1)

theorem gauss_eq_zero_of_lt (q : R) : ∀ {n k : ℕ}, n < k → gauss q n k = 0
  | 0, _ + 1, _ => rfl
  | n + 1, k + 1, h => by
    simp only [gauss]
    rw [gauss_eq_zero_of_lt q (by omega : n < k), gauss_eq_zero_of_lt q (by omega : n < k + 1)]
    ring

theorem gauss_self (q : R) : ∀ n : ℕ, gauss q n n = 1
  | 0 => rfl
  | n + 1 => by
    simp only [gauss]
    rw [gauss_self q n, gauss_eq_zero_of_lt q (Nat.lt_succ_self n)]; ring

end Gauss

section GaussPos
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem gauss_pos {q : R} (hq : 0 < q) : ∀ {n k : ℕ}, k ≤ n → 0 < gauss q n k
  | _, 0, _ => by simp [gauss]
  | 0, _ + 1, h => by omega
  | n + 1, k + 1, h => by
    simp only [gauss]
    have h1 : 0 < gauss q n k := gauss_pos hq (by omega)
    have h2 : 0 ≤ q ^ (k + 1) * gauss q n (k + 1) := by
      rcases Nat.lt_or_ge n (k + 1) with hlt | hge
      · rw [gauss_eq_zero_of_lt q hlt, mul_zero]
      · exact mul_nonneg (pow_nonneg hq.le _) (gauss_pos hq hge).le
    linarith

/-- **Level 3 is forced.** At `q > 0`, `Λ³ ≠ 0` and `Λ⁴ = 0` hold together exactly
    at level `N = 3`. -/
theorem level_three_unique {q : R} (hq : 0 < q) (N : ℕ) :
    (gauss q N 3 ≠ 0 ∧ gauss q N 4 = 0) ↔ N = 3 := by
  constructor
  · rintro ⟨h3, h4⟩
    by_contra hN
    rcases Nat.lt_or_ge N 3 with hlt | hge
    · exact h3 (gauss_eq_zero_of_lt q hlt)
    · have : 4 ≤ N := by omega
      exact (gauss_pos hq this).ne' h4
  · rintro rfl
    exact ⟨by rw [gauss_self]; exact one_ne_zero, gauss_eq_zero_of_lt q (by norm_num)⟩

end GaussPos

/-! ## §2 The full twist on `S^{(2,1,1)}` -/

section Specht211
variable {R : Type*} [CommRing R] (q : R)

/-- `T_i = q·e_i − 1` on the three cup positions (`q·σ'_i` with denominators cleared). -/
def tT1 : Matrix (Fin 3) (Fin 3) R := !![q ^ 2, q, 0; 0, -1, 0; 0, 0, -1]
def tT2 : Matrix (Fin 3) (Fin 3) R := !![-1, 0, 0; q, q ^ 2, q; 0, 0, -1]
def tT3 : Matrix (Fin 3) (Fin 3) R := !![-1, 0, 0; 0, -1, 0; 0, q, q ^ 2]

/-- Certificates for `P = T₁T₂T₃` and `P²`. -/
def tP : Matrix (Fin 3) (Fin 3) R := !![0, 0, q ^ 4; q, 0, -q ^ 3; 0, q, q ^ 2]
def tP2 : Matrix (Fin 3) (Fin 3) R := !![0, q ^ 5, q ^ 6; 0, -q ^ 4, 0; q ^ 2, q ^ 3, 0]

theorem tT_quadratic :
    tT1 q * tT1 q = (q ^ 2 - 1) • tT1 q + q ^ 2 • 1 ∧
    tT2 q * tT2 q = (q ^ 2 - 1) • tT2 q + q ^ 2 • 1 ∧
    tT3 q * tT3 q = (q ^ 2 - 1) • tT3 q + q ^ 2 • 1 := by
  refine ⟨?_, ?_, ?_⟩ <;> ext a b <;> fin_cases a <;> fin_cases b <;>
    simp [tT1, tT2, tT3, Matrix.mul_apply, Fin.sum_univ_three] <;> ring

theorem tT_braid :
    tT1 q * tT2 q * tT1 q = tT2 q * tT1 q * tT2 q ∧
    tT2 q * tT3 q * tT2 q = tT3 q * tT2 q * tT3 q ∧
    tT1 q * tT3 q = tT3 q * tT1 q := by
  refine ⟨?_, ?_, ?_⟩ <;> ext a b <;> fin_cases a <;> fin_cases b <;>
    simp [tT1, tT2, tT3, Matrix.mul_apply, Fin.sum_univ_three] <;> ring

theorem tP_eq : tT1 q * tT2 q * tT3 q = tP q := by
  ext a b; fin_cases a <;> fin_cases b <;>
    simp [tT1, tT2, tT3, tP, Matrix.mul_apply, Fin.sum_univ_three] <;> ring

theorem tP2_eq : tP q * tP q = tP2 q := by
  ext a b; fin_cases a <;> fin_cases b <;>
    simp [tP, tP2, Matrix.mul_apply, Fin.sum_univ_three] <;> ring

/-- **Full twist on `S^{(2,1,1)}`:** `(T₁T₂T₃)⁴ = q⁸`, i.e. `(σ'₁σ'₂σ'₃)⁴ = q⁻⁴`. -/
theorem fullTwist_211 : (tT1 q * tT2 q * tT3 q) ^ 4 = q ^ 8 • (1 : Matrix (Fin 3) (Fin 3) R) := by
  rw [tP_eq, show (4 : ℕ) = 2 + 2 from rfl, pow_add, sq, tP2_eq]
  ext a b; fin_cases a <;> fin_cases b <;>
    simp [tP2, Matrix.mul_apply, Fin.sum_univ_three] <;> ring

end Specht211

/-! ## §3 Transparent boson -/

section Transparent
variable {R : Type*} [CommRing R]

/-- **Transparency pins the normalisation.** Monodromy `κ⁶q² = 1`, self-braiding
    `κ⁹q³ = 1` and twist `κ⁶t³ = q⁶` give `κ³q = 1` and `t³ = q⁸`. -/
theorem transparent_boson_pins (q κ t : R) (hmon : κ ^ 6 * q ^ 2 = 1)
    (hbr : κ ^ 9 * q ^ 3 = 1) (htw : κ ^ 6 * t ^ 3 = q ^ 6) :
    κ ^ 3 * q = 1 ∧ t ^ 3 = q ^ 8 := by
  constructor
  · linear_combination (-(κ ^ 3 * q)) * hmon + hbr
  · linear_combination (-(t ^ 3)) * hmon + q ^ 2 * htw

/-- Monodromy alone (no braiding input) already gives the twist relation
    `t³ = q⁸` from the twist equation. -/
theorem twist_from_monodromy (q κ t : R) (hmon : κ ^ 6 * q ^ 2 = 1)
    (htw : κ ^ 6 * t ^ 3 = q ^ 6) : t ^ 3 = q ^ 8 := by
  linear_combination (-(t ^ 3)) * hmon + q ^ 2 * htw

/-- The `SU(3)` values solve all three equations: `q = s³`, `κ s = 1`, `t = s⁸`. -/
theorem su3_values (s κ : R) (hκ : κ * s = 1) :
    κ ^ 6 * (s ^ 3) ^ 2 = 1 ∧ κ ^ 9 * (s ^ 3) ^ 3 = 1 ∧ κ ^ 6 * (s ^ 8) ^ 3 = (s ^ 3) ^ 6 := by
  refine ⟨?_, ?_, ?_⟩
  · calc κ ^ 6 * (s ^ 3) ^ 2 = (κ * s) ^ 6 := by ring
      _ = 1 := by rw [hκ, one_pow]
  · calc κ ^ 9 * (s ^ 3) ^ 3 = (κ * s) ^ 9 := by ring
      _ = 1 := by rw [hκ, one_pow]
  · calc κ ^ 6 * (s ^ 8) ^ 3 = (κ * s) ^ 6 * s ^ 18 := by ring
      _ = (s ^ 3) ^ 6 := by rw [hκ]; ring

end Transparent

end QOU.StandardModel.ColourCondensationInputs
