import HeckeTemperleyLieb.KaroubiTLJW
import BraidKnotOctonion.TLKernelThreshold
import QOU.MassTheory.MTower.ColourWalkSortedWords
import QOU.MassTheory.MTower.CableSymmetriserEq
import MathlibExt.QStep

/-!
# The Markov trace of the Jones–Wenzl projector: `[2]ᵏ · tr(p_k) = [k+1]`

Closes gap B4 of the mass tower (`docs/audits/2026-12-07-mass-tower-colour-walk-and-cabled-cut.md`):
the colour weight `τ_k = [k+1]/[2]ᵏ` was used as an input, read as a sorted-word probability
(`ColourWalkSortedWords.tau_sorted_words`). Here it is the value of the Markov trace on the
Jones–Wenzl projector `p_k` on `k` strands, the object of the Karoubi envelope of
Temperley–Lieb (`KaroubiTLJW.jwObj`).

Pure algebra over a commutative ring; no division (the trace parameter `ε` is given with
`δ ε = 1`, and each genericity hypothesis is `IsUnit [j]`); no measured value.

Indexing: `TLFin K δ n` has `n` generators and `n + 1` strands, so `p_k` with `k = n + 1`
strands is `jw δ n`, and `[k+1] = qint δ (n + 2)`.

## Main statements

* `tau_jw_sl2` : for every Markov trace `T` on the Temperley–Lieb tower with `δ ε = 1`,
  `δ^(n+1) · τ_n(p) = [n+2]`, i.e. `[2]ᵏ · tr(p_k) = [k+1]`; `tau_jwObj_sl2` states it
  for the idempotent of the Karoubi object `jwObj`.
* `qint_eq_bal` : the Chebyshev numbers of `TemperleyLiebMarkovNondegenerate` are the
  balanced `q`-integers `bal` of `QStepIdentities`.
* `tau_jw_sorted_words` : with `δ = q + q⁻¹`, `τ_n(p) = Σ_{a+b=n+1} (qε)ᵃ (q⁻¹ε)ᵇ`, the
  sorted-word probability of the colour walk. So the input `τ_k` of the mass tower is the
  Markov trace of `p_k`.
* `tr_sym_sl2` : the Hecke-side companion, `tr_sym_slN` at `N = 2`:
  `[2]ᵏ · tr(Sym_k) = Π_{m<k} q^{m+1} [m+3]` for the unnormalised cable symmetriser.
* Non-vacuity: `tau_jw_sl2_jimbo` applies `tau_jw_sl2` to the Temperley–Lieb Markov trace
  descended from the Jimbo trace on the Hecke tower (`TLKernelThreshold.markovTower`), over
  `ℚ` at `q = 2` (`δ = 5/2`), at every `n`.

-- Ref: [jones1983] Index for subfactors; [wenzl1987] On sequences of projections;
-- [kauffman-lins1994] Temperley–Lieb recoupling theory, ch. 3.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MTower.TauJWSl2

open QStep (qIntSym)

open Finset QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov

section Ring

variable {K : Type*} [CommRing K] {δ ε : K}

/-- **`[2]ᵏ · tr(p_k) = [k+1]`.** For a Markov trace on the Temperley–Lieb tower with
`δ ε = 1`, the trace of the Jones–Wenzl projector on `n + 1` strands, multiplied by
`δ^(n+1)`, is the Chebyshev number `[n+2]`. -/
theorem tau_jw_sl2 (T : MarkovTower δ ε) (hε : δ * ε = 1) (n : ℕ)
    (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) :
    δ ^ (n + 1) * T.τ n (jw δ n) = qint δ (n + 2) := by
  rw [tau_jw_of_isUnit T hε n hg
      (fun m _ => jw_spec_of_isUnit δ m (fun k hk => hg k (by omega))),
    mul_left_comm, ← mul_pow, hε, one_pow, mul_one]

/-- The same statement for the idempotent of the Karoubi object `p_n = jwObj δ n`. -/
theorem tau_jwObj_sl2 (T : MarkovTower δ ε) (hε : δ * ε = 1) (n : ℕ)
    (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) :
    δ ^ (n + 1) * T.τ n (QOU.HeckeTemperleyLieb.KaroubiTLJW.jwObj δ n hg).p
      = qint δ (n + 2) :=
  tau_jw_sl2 T hε n hg

/-- The Chebyshev numbers are the balanced `q`-integers. -/
theorem qint_eq_bal (δ : K) : ∀ k : ℕ, qint δ k = QOU.Core.QStepIdentities.bal δ k
  | 0 => rfl
  | 1 => rfl
  | k + 2 => by
    rw [qint_add_two, qint_eq_bal δ (k + 1), qint_eq_bal δ k]
    rfl

/-- **The Markov trace of `p_k` is the sorted-word probability.** With `δ = q + q⁻¹`
(`q · qi = 1`) and `δ ε = 1`, `τ_n(p) = Σ_{a+b=n+1} (q ε)ᵃ (qi ε)ᵇ`: the probability that
`n + 1` independent steps, vertical with probability `q ε = q/[2]` and horizontal with
probability `qi ε = q⁻¹/[2]`, form a sorted word. -/
theorem tau_jw_sorted_words (T : MarkovTower δ ε) {q qi : K} (hq : q * qi = 1)
    (hδ : δ = q + qi) (hε : δ * ε = 1) (n : ℕ) (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) :
    T.τ n (jw δ n) = ∑ p ∈ antidiagonal (n + 1), (q * ε) ^ p.1 * (qi * ε) ^ p.2 := by
  rw [tau_jw_of_isUnit T hε n hg
      (fun m _ => jw_spec_of_isUnit δ m (fun k hk => hg k (by omega))),
    qint_eq_bal, hδ]
  exact QOU.MassTheory.MTower.ColourWalkSortedWords.tau_sorted_words hq (n + 1)

end Ring

section Hecke

open QOU.MassTheory.MTower.CableSymmetriser QOU.MathlibExt.OcneanuTrace
  QOU.MathlibExt.OcneanuExpectationLadder QOU.MathlibExt.HeckeSandwichReduces

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A}

/-- **`tr_sym_slN` at `N = 2`.** If `[2] · z = q²`, then for the unnormalised cable
symmetriser `[2]ᵏ · tr(Sym_k) = Π_{m<k} q^{m+1} [m+3]`. -/
theorem tr_sym_sl2 [BraidedTower T] (q qi h : R) (hqq : q * qi = 1)
    (hq : ∀ m, T.g m * T.g m = h • T.g m + 1) (hqh : q * h + 1 = q * q)
    (hz : qIntSym q qi 2 * T.z = q ^ 2) (b k : ℕ) :
    qIntSym q qi 2 ^ k * T.tr (Sym T q b k)
      = ∏ m ∈ range k, q ^ (m + 1) * qIntSym q qi (m + 3) := by
  rw [tr_sym_slN q qi h hqq hq hqh 2 hz b k]
  exact prod_congr rfl fun m _ => by rw [show 2 + m + 1 = m + 3 by omega]

end Hecke

section NonVacuity

open QOU.IwahoriHecke.TLKernelThreshold QOU.IwahoriHecke.TLKernelThresholdThree

/-- **Non-vacuity.** The Temperley–Lieb Markov trace descended from the Jimbo trace on the
Hecke tower, over `ℚ` at `q = 2` (`δ = 2 + 2⁻¹ = 5/2`), satisfies `[2]ᵏ · tr(p_k) = [k+1]`
on every number of strands. -/
theorem tau_jw_sl2_jimbo (n : ℕ) :
    ((2 : ℚ) + 2⁻¹) ^ (n + 1) *
        (markovTower (2 : ℚ) two_ne_zero (by norm_num)).τ n (jw ((2 : ℚ) + 2⁻¹) n)
      = qint ((2 : ℚ) + 2⁻¹) (n + 2) :=
  tau_jw_sl2 _ (delta_mul_eps (2 : ℚ) (2 : ℚ)⁻¹ (by norm_num) (by norm_num)) n
    (fun k _ => QOU.HeckeTemperleyLieb.KaroubiTLJW.isUnit_qint_succ _ (by norm_num) k)

end NonVacuity

end QOU.MassTheory.MTower.TauJWSl2
