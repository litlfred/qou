import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic

/-!
# Transpose-symmetric normalised weights force the Markov parameter to `h/2`

`mass_at_3A_proper.per_generator_V_hat_3A` builds its per-generator V̂ as a
weighted character sum over `λ ⊢ 3A`.  Factoring the collapse out
(`QOU.BraidsAndKnots.prod_eq_linear`) leaves

    V̂_i = α_i · Z + β_i · W,    Z = Σ_λ ω_λ · tr(σ^λ)/dim λ,   W = Σ_λ ω_λ

so `Z` is the effective Markov parameter the whole tower is affine in
(`QOU.BraidsAndKnots.vHat_sub_vHat`), and it is the only place a Markov-
parameter convention could enter.

**Measured** (`computations/probes/tower_vhat_markov_parameter_probe.py`,
50 dps): under the production `normalized_plancherel` scheme

    Z = 0.10453014939781965771542…

**identically at n = 3, 6 and 9** — while the *unnormalised* Plancherel scheme
gives a visibly `n`-dependent `Z` (0.10321727… at n = 3, 0.10359769… at n = 6).
And that value is not a coincidence: it is `(q − q⁻¹)/2 = h/2`, agreeing to the
full precision of the measurement.

This file says why, and the reason turns out to need nothing about Plancherel
weights, Hecke algebras, or partitions.  Two hypotheses suffice:

* the weights are **normalised**, `Σ_λ ω_λ = 1`; and
* they are **transpose-symmetric**, `ω_{λ'} = ω_λ`, together with the
  corresponding fact about the traces — transposing a shape exchanges the two
  Hecke eigenvalues `q` and `−q⁻¹`, so the `±` multiplicities swap and

      tr(σ^λ)/dim λ  +  tr(σ^{λ'})/dim λ'
        = ((m₊ q − m₋ q⁻¹) + (m₋ q − m₊ q⁻¹)) / dim λ
        = (m₊ + m₋)(q − q⁻¹) / dim λ
        = h.

`markov_param_eq_half_h` is then a two-line reindexing argument over any
`[CommRing R] [Invertible (2 : R)]`.
-/

namespace QOU.BraidsAndKnots

open Finset

/-- **Transpose-symmetric normalised weights force `Z = h/2`.**

`τ` is transposition on shapes (any involution would do — the proof uses only
that it is a bijection); `w` the weights; `t λ = tr(σ^λ)/dim λ`.

The hypothesis `ht` is the eigenvalue-exchange fact: transposing a shape swaps
the multiplicities of `q` and `−q⁻¹`, so the two normalised traces sum to
`h = q − q⁻¹` regardless of what those multiplicities are.  Nothing else about
the representation is used. -/
theorem markov_param_eq_half_h
    {ι : Type*} [Fintype ι] {R : Type*} [CommRing R] [Invertible (2 : R)]
    (w t : ι → R) (h : R) (τ : ι ≃ ι)
    (hw : ∀ i, w (τ i) = w i)
    (ht : ∀ i, t i + t (τ i) = h)
    (hsum : ∑ i, w i = 1) :
    ∑ i, w i * t i = h * ⅟(2 : R) := by
  have reindex : ∑ i, w (τ i) * t (τ i) = ∑ i, w i * t i :=
    Equiv.sum_comp τ (fun i => w i * t i)
  have two_mul : (2 : R) * ∑ i, w i * t i = h := by
    calc (2 : R) * ∑ i, w i * t i
        = (∑ i, w i * t i) + ∑ i, w (τ i) * t (τ i) := by rw [reindex]; ring
      _ = ∑ i, (w i * t i + w i * t (τ i)) := by
            rw [← Finset.sum_add_distrib]
            exact Finset.sum_congr rfl fun i _ => by rw [hw]
      _ = ∑ i, w i * h :=
            Finset.sum_congr rfl fun i _ => by rw [← mul_add, ht]
      _ = h := by rw [← Finset.sum_mul, hsum, one_mul]
  calc ∑ i, w i * t i
      = ⅟(2 : R) * ((2 : R) * ∑ i, w i * t i) := by
          rw [← mul_assoc, invOf_mul_self, one_mul]
    _ = h * ⅟(2 : R) := by rw [two_mul, mul_comm]

/-- **Corollary: the value does not depend on which such scheme you pick.** -/
theorem markov_param_indep_of_weights
    {ι : Type*} [Fintype ι] {R : Type*} [CommRing R] [Invertible (2 : R)]
    (w w' t : ι → R) (h : R) (τ : ι ≃ ι)
    (hw : ∀ i, w (τ i) = w i) (hw' : ∀ i, w' (τ i) = w' i)
    (ht : ∀ i, t i + t (τ i) = h)
    (hsum : ∑ i, w i = 1) (hsum' : ∑ i, w' i = 1) :
    ∑ i, w i * t i = ∑ i, w' i * t i := by
  rw [markov_param_eq_half_h w t h τ hw ht hsum,
      markov_param_eq_half_h w' t h τ hw' ht hsum']

/-- The eigenvalue-exchange hypothesis is an identity: if `λ` carries `m₊`
copies of `q` and `m₋` of `−q⁻¹`, and `λ'` carries them the other way round,
the normalised traces sum to `h` for any unit dimension `d = m₊ + m₋`. -/
theorem trace_pair_sum_eq_h
    {R : Type*} [CommRing R] (q d : Rˣ) (mp mm : R)
    (hsum : mp + mm = (d : R)) :
    (mp * (q : R) - mm * (↑q⁻¹ : R)) * (↑d⁻¹ : R) +
      (mm * (q : R) - mp * (↑q⁻¹ : R)) * (↑d⁻¹ : R) = (q : R) - (↑q⁻¹ : R) := by
  calc (mp * (q : R) - mm * (↑q⁻¹ : R)) * (↑d⁻¹ : R) +
        (mm * (q : R) - mp * (↑q⁻¹ : R)) * (↑d⁻¹ : R)
      = ((mp + mm) * (↑d⁻¹ : R)) * ((q : R) - (↑q⁻¹ : R)) := by ring
    _ = (q : R) - (↑q⁻¹ : R) := by rw [hsum, d.mul_inv, one_mul]

end QOU.BraidsAndKnots
