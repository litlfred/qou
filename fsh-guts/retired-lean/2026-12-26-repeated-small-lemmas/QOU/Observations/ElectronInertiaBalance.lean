import Mathlib.RingTheory.Polynomial.Nilpotent
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Electron inertia from the hydrogen scale balance: requirements

`prop:rydberg-scale-balance` minimises `𝓔(s) = K/s² − κ/s`, giving the ground level
`−κ²/(4K)` (at `n = 1`, `K = L`). In hydrogen `κ = α·ħc` and `L = ħ²/(2m)`.
This file states, over a commutative ring for the balance theorems (`2`, `W`, `L`, ... units;
`/` read as `* Ring.inverse`), and over a nontrivial commutative ring with `2` a unit for the polynomial exclusions, what that forces between the electron's
rest weight `W` (`= m c²`) and its localisation coefficient `L`:

* `ratio_of_inertia`: if `L = (ħc)²/(2W)` then `E₁ = −α² W/2`, so `E₁/W = −α²/2` for every `W`.
* `inertia_of_ratio`: conversely, the ratio forces `L W = (ħc)²/2`. So `L` and `W` are
  one derivation target, not two.
* `hbarq_mul_cq`: in the corpus algebraic units `ħ_q c_q = 1/q`, so the requirement is
  `L W = 1/(2q²)`.
* `u1_excludes_regular_loc`: with the U-1 weight `W = q(q−1)`, no `L` regular at `q = 1`
  (a ratio `P/Q` with `Q(1) ≠ 0`) meets the requirement. Invariant: the zero of `W` at `q = 1`.
* `t5_excludes_regular_loc`: the same holds for the post-hoc weight `W = h z_D²`, which
  also carries the factor `(q − 1)`.
* `u1_excludes_markovD_loc`: in particular no `L` whose denominator is `q^a (q²+1)^b`.
* `locU2_mul_W`, `locU2_at_one`: with the U-2 weight `W = tr_D(e) = q³(q⁴+1)/(q²+1)²`
  the required `L = (q²+1)²/(2q⁵(q⁴+1))` is regular at `q = 1`, with value `1`.
* `u2_excludes_markovD_loc`: but no `L` with denominator `q^a (q²+1)^b` meets it; a factor
  `1/(q⁴+1)` is forced.

No empirical value appears. These are requirements on any future derivation; nothing
here derives `L` or `W` from the electron word.
-/

namespace QOU.Observations.ElectronInertiaBalance

open Polynomial

section Ring

/-! Over a commutative ring, `x / y` reads `x * Ring.inverse y` and `y ≠ 0` reads `IsUnit y`;
over a field these are the quotient and the non-vanishing hypothesis. -/

variable {K : Type*} [CommRing K]

private theorem inverse_eq_of_mul_eq_one {a b : K} (h : a * b = 1) : Ring.inverse a = b :=
  Ring.inverse_unit (⟨a, b, h, by rw [mul_comm]; exact h⟩ : Kˣ)

private theorem four_mul_inverse (h2 : IsUnit (2 : K)) : (4 : K) * Ring.inverse 4 = 1 :=
  Ring.mul_inverse_cancel _ (by
    have h := h2.mul h2
    rwa [show (2 : K) * 2 = 4 by norm_num] at h)

/-- Ground level `−κ²/(4L)` of the scale balance `L/s² − κ/s` (the `n = 1` case of
`QOU.Observations.RydbergContentLadder.rydberg_of_scale_balance`). -/
noncomputable def groundLevel (L κ : K) : K := -κ ^ 2 * Ring.inverse (4 * L)

/-- **Forward requirement.** With `L = (ħc)²/(2W)` and `κ = α ħc`, the ground level is
`−α² W/2`: the rest weight cancels from `E₁/W`. -/
theorem ratio_of_inertia (α hc W : K) (h2 : IsUnit (2 : K)) (hW : IsUnit W) (hhc : IsUnit hc) :
    groundLevel (hc ^ 2 * Ring.inverse (2 * W)) (α * hc) = -(α ^ 2 * W * Ring.inverse 2) := by
  have e2 := Ring.mul_inverse_cancel _ h2
  have eW := Ring.mul_inverse_cancel _ hW
  have eh := Ring.mul_inverse_cancel _ hhc
  have hi : Ring.inverse (4 * (hc ^ 2 * Ring.inverse (2 * W))) =
      W * Ring.inverse 2 * Ring.inverse hc ^ 2 := by
    apply inverse_eq_of_mul_eq_one
    rw [Ring.mul_inverse_rev]
    linear_combination (2*W*(Ring.inverse 2)*hc^2*(Ring.inverse hc)^2*(Ring.inverse W) +
        W*hc^2*(Ring.inverse hc)^2*(Ring.inverse W)) * e2 + (hc^2*(Ring.inverse hc)^2) * eW +
        (hc*(Ring.inverse hc) + 1) * eh
  unfold groundLevel
  rw [hi]
  linear_combination (-(α ^ 2 * W * Ring.inverse 2 * (hc * Ring.inverse hc + 1))) * eh

/-- **Converse.** If the ground level is `−α² W/2` with `κ = α ħc`, then `L W = (ħc)²/2`.
Hence the localisation coefficient is forced by the rest weight and vice versa. -/
theorem inertia_of_ratio (α hc W L : K) (h2 : IsUnit (2 : K)) (hα : IsUnit α) (hL : IsUnit L)
    (h : groundLevel L (α * hc) = -(α ^ 2 * W * Ring.inverse 2)) :
    L * W = hc ^ 2 * Ring.inverse 2 := by
  have e2 := Ring.mul_inverse_cancel _ h2
  have e4 := four_mul_inverse h2
  have ea := Ring.mul_inverse_cancel _ hα
  have eL := Ring.mul_inverse_cancel _ hL
  unfold groundLevel at h
  rw [Ring.mul_inverse_rev] at h
  linear_combination 4 * L * Ring.inverse α ^ 2 * Ring.inverse 2 * h -
    L * W * (2 * Ring.inverse 2 + 1) * e2 +
    (4 * hc ^ 2 * Ring.inverse 2 * Ring.inverse 4 * L * Ring.inverse L * (α * Ring.inverse α + 1) -
      4 * Ring.inverse 2 ^ 2 * L * W * (α * Ring.inverse α + 1)) * ea +
    hc ^ 2 * Ring.inverse 2 * e4 + 4 * hc ^ 2 * Ring.inverse 2 * Ring.inverse 4 * eL

/-- In the corpus algebraic units `ħ_q = (q−1)/q` and `c_q = 1/(q−1)`, so `ħ_q c_q = 1/q`. -/
theorem hbarq_mul_cq (q : K) (h1 : IsUnit (q - 1)) :
    ((q - 1) * Ring.inverse q) * (1 * Ring.inverse (q - 1)) = 1 * Ring.inverse q := by
  have e1 := Ring.mul_inverse_cancel _ h1
  linear_combination Ring.inverse q * e1

/-- The requirement in corpus units: `L W = (ħ_q c_q)²/2 = 1/(2q²)`. -/
theorem requirement_corpus_units (α q W L : K) (h2 : IsUnit (2 : K))
    (h1 : IsUnit (q - 1)) (hα : IsUnit α) (hL : IsUnit L)
    (h : groundLevel L (α * (((q - 1) * Ring.inverse q) * (1 * Ring.inverse (q - 1)))) =
      -(α ^ 2 * W * Ring.inverse 2)) :
    L * W = 1 * Ring.inverse (2 * q ^ 2) := by
  have := inertia_of_ratio α _ W L h2 hα hL h
  rw [this, hbarq_mul_cq q h1, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  ring

/-- The U-2 required localisation coefficient. -/
noncomputable def locU2 (q : K) : K := (q ^ 2 + 1) ^ 2 * Ring.inverse (2 * q ^ 5 * (q ^ 4 + 1))

/-- The U-2 rest weight `tr_D(e) = q³(q⁴+1)/(q²+1)²` times `locU2` is `1/(2q²)`. -/
theorem locU2_mul_W (q : K) (h2 : IsUnit (2 : K)) (hq : IsUnit q) (hA : IsUnit (q ^ 2 + 1))
    (hB : IsUnit (q ^ 4 + 1)) :
    locU2 q * (q ^ 3 * (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2)) =
      1 * Ring.inverse (2 * q ^ 2) := by
  have e2 := Ring.mul_inverse_cancel _ h2
  have eq := Ring.mul_inverse_cancel _ hq
  have eA := Ring.mul_inverse_cancel _ hA
  have eB := Ring.mul_inverse_cancel _ hB
  unfold locU2
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  linear_combination Ring.inverse 2 * Ring.inverse q ^ 2 * (((q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) + 1) * ((q ^ 4 + 1) * Ring.inverse (q ^ 4 + 1)) * (q * Ring.inverse q) ^ 3 * eA +
      (q * Ring.inverse q) ^ 3 * eB + ((q * Ring.inverse q) ^ 2 + q * Ring.inverse q + 1) * eq)

/-- The U-2 coefficient is the inverse of the symmetric-channel Ocneanu weight
`y₍₃₎ = (q⁴+1)/(q²+1)²` at `z_D`, scaled by `1/(2q⁵)`. Since `χ₍₂,₁₎` vanishes on the
half twist, `tr_D(e) = q³ y₍₃₎`, so this restates `L = 1/(2q² W)`: it names the factor
`1/(q⁴+1)` but does not derive `L` independently of `W`. -/
theorem locU2_eq_inv_symWeight (q : K) (h2 : IsUnit (2 : K)) (hq : IsUnit q)
    (hA : IsUnit (q ^ 2 + 1)) (hB : IsUnit (q ^ 4 + 1)) :
    locU2 q = 1 * Ring.inverse (2 * q ^ 5 * ((q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2))) := by
  have e2 := Ring.mul_inverse_cancel _ h2
  have eq := Ring.mul_inverse_cancel _ hq
  have eA := Ring.mul_inverse_cancel _ hA
  have eB := Ring.mul_inverse_cancel _ hB
  have hi : Ring.inverse (2 * q ^ 5 * ((q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2))) =
      Ring.inverse 2 * Ring.inverse q ^ 5 * Ring.inverse (q ^ 4 + 1) * (q ^ 2 + 1) ^ 2 := by
    apply inverse_eq_of_mul_eq_one
    rw [← Ring.inverse_pow]
    linear_combination (q * Ring.inverse q) ^ 5 * ((q ^ 4 + 1) * Ring.inverse (q ^ 4 + 1)) * ((q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1)) ^ 2 * e2 +
      ((q * Ring.inverse q) ^ 4 + (q * Ring.inverse q) ^ 3 + (q * Ring.inverse q) ^ 2 + q * Ring.inverse q + 1) * ((q ^ 4 + 1) * Ring.inverse (q ^ 4 + 1)) * ((q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1)) ^ 2 * eq +
      ((q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1)) ^ 2 * eB + ((q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) + 1) * eA
  rw [hi]
  unfold locU2
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  ring

end Ring

/-- The U-2 coefficient is regular at `q = 1` with value `1`. -/
theorem locU2_at_one : locU2 (1 : ℚ) = 1 := by
  unfold locU2; norm_num

section Poly

variable {K : Type*} [CommRing K]

/-- **U-1 exclusion.** Write `L = P/Q`. The requirement `L · q(q−1) = 1/(2q²)` clears to
`2 P X³ (X − 1) = Q`. If `Q(1) ≠ 0` (L regular at `q = 1`) this is impossible.
Scope (b) for every `L` regular at `q = 1`; the invariant is the zero of `W = q(q−1)`. -/
theorem u1_excludes_regular_loc (P Q : K[X]) (hQ : Q.eval 1 ≠ 0) :
    2 * P * X ^ 3 * (X - 1) ≠ Q := by
  intro h
  apply hQ
  rw [← h]
  simp

/-- **T5 exclusion.** The weight `W = h z_D² = q⁵(q−1)(q+1)/(q²+1)²` (a post-hoc candidate
from the E₀ thread) also vanishes at `q = 1`. Write `L = P/Q`; the requirement
`L W = 1/(2q²)` clears to `2 P X⁷ (X−1)(X+1) = Q (X²+1)²`. If `Q(1) ≠ 0` and `2` is a unit
this is impossible. Same invariant as U-1: any `W` with a factor `(q − 1)` forces `L` to
have a pole at `q = 1`. -/
theorem t5_excludes_regular_loc (P Q : K[X]) (hQ : Q.eval 1 ≠ 0) (h2 : IsUnit (2 : K)) :
    2 * P * X ^ 7 * (X - 1) * (X + 1) ≠ Q * (X ^ 2 + 1) ^ 2 := by
  intro h
  have h1 := congrArg (Polynomial.eval 1) h
  simp only [eval_mul, eval_pow, eval_X, eval_sub, eval_add, eval_one, one_pow, sub_self,
    mul_zero, zero_mul] at h1
  have h4 : Q.eval 1 * (2 : K) ^ 2 = 0 := by
    rw [show (2 : K) = 1 + 1 by norm_num]
    simpa [eq_comm] using h1
  exact hQ ((h2.pow 2).mul_left_eq_zero.mp h4)

/-- In particular no `L` with denominator `q^a (q²+1)^b` (the denominators of Markov traces
at `z_D = q³/(q²+1)`) meets the U-1 requirement, when `2` is a unit. -/
theorem u1_excludes_markovD_loc [Nontrivial K] (P : K[X]) (a b : ℕ) (h2 : IsUnit (2 : K)) :
    2 * P * X ^ 3 * (X - 1) ≠ X ^ a * (X ^ 2 + 1) ^ b := by
  apply u1_excludes_regular_loc
  have h11 : (1 : K) + 1 = 2 := by norm_num
  simp only [eval_mul, eval_pow, eval_X, eval_add, eval_one, one_pow, one_mul, h11]
  exact (h2.pow b).ne_zero

/-- `X⁴ + 1` is coprime to `X`. -/
theorem isCoprime_X4_X : IsCoprime ((X : K[X]) ^ 4 + 1) X :=
  ⟨1, -(X ^ 3), by ring⟩

/-- `X⁴ + 1` is coprime to `X² + 1` when `2` is a unit. -/
theorem isCoprime_X4_X2 (h2 : IsUnit (2 : K)) : IsCoprime ((X : K[X]) ^ 4 + 1) (X ^ 2 + 1) := by
  refine ⟨C (Ring.inverse 2 : K), -(C (Ring.inverse 2 : K) * (X ^ 2 - 1)), ?_⟩
  have : C (Ring.inverse 2 : K) * 2 = 1 := by
    rw [show (2 : K[X]) = C 2 from (map_ofNat C 2).symm, ← C_mul, Ring.inverse_mul_cancel _ h2,
      C_1]
  linear_combination this

/-- **U-2 exclusion for Markov-D denominators.** Write `L = P/(X^a (X²+1)^b)`. The U-2
requirement clears to `2 P X⁵ (X⁴+1) = X^a (X²+1)^(b+2)`, which is impossible: `X⁴+1`
would divide a product of factors coprime to it. So a `L` meeting U-2 needs a factor
`1/(q⁴+1) = 1/(q² [2]_{q²})` that no single Markov trace at `z_D` has. -/
theorem u2_excludes_markovD_loc [Nontrivial K] (P : K[X]) (a b : ℕ) (h2 : IsUnit (2 : K)) :
    2 * P * X ^ 5 * (X ^ 4 + 1) ≠ X ^ a * (X ^ 2 + 1) ^ (b + 2) := by
  intro h
  have hdvd : (X : K[X]) ^ 4 + 1 ∣ X ^ a * (X ^ 2 + 1) ^ (b + 2) :=
    ⟨2 * P * X ^ 5, by rw [← h]; ring⟩
  have hcop : IsCoprime ((X : K[X]) ^ 4 + 1) (X ^ a * (X ^ 2 + 1) ^ (b + 2)) :=
    (isCoprime_X4_X.pow_right).mul_right ((isCoprime_X4_X2 h2).pow_right)
  have hu : IsUnit ((X : K[X]) ^ 4 + 1) := hcop.isUnit_of_dvd' dvd_rfl hdvd
  have h4 := (isUnit_iff_coeff_isUnit_isNilpotent.mp hu).2 4 (by norm_num)
  have hc : ((X : K[X]) ^ 4 + 1).coeff 4 = 1 := by simp [coeff_X_pow, coeff_one]
  rw [hc] at h4
  exact not_isNilpotent_one h4

end Poly

end QOU.Observations.ElectronInertiaBalance
