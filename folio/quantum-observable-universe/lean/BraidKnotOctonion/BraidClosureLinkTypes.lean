import BraidKnotOctonion.JonesPolynomialClosure

/-!
# Braids on `n ≥ 2` strands close to infinitely many link types

A link type is a class of oriented link diagrams under the Reidemeister moves. The closures of
`σ^k`, `k = 0, 1, 2, …`, with `σ` the last generator on `m + 2` strands, are the torus links
`T(2, k)` with `m` split unknots. Infinitely many of them are different.

The proof evaluates the Jones polynomial at `q = 2`, in `ℚ`. Its value `a_k` on the closure of `σ^k`
is `(5/2)^{m+1} 4^{-k} t_k`, where `t_k` is the Markov trace of `σ^k`. From `σ² = (3/2) σ + 1` and
`t_0 = 1`, `t_1 = 8/5` one gets `t_{k+1} + t_k / 2 = (21/10) 2^k`. So the numbers
`4 a_{k+1} + a_k / 2` are pairwise different, and `a` cannot have a finite range.

## Base ring (§7c)

The statement has no ring. The proof specialises to `ℚ`.

-- Ref: [jones1987] https://doi.org/10.2307/1971403

LaTeX label: `prop:knot-particle-correspondence`
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.BraidClosureLinkTypes

open PLDiagram QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.JonesPolynomialClosure HeckeInclusion
open QOU.Torsion.MassTraceMarkov (signedLength)

/-- **Link types**: oriented link diagrams up to the Reidemeister moves. -/
def LinkType : Type 1 := Quot Move.{0}

/-- The link types of the closures of braids on `m + 1` strands. -/
def closureTypes (m : ℕ) : Set LinkType :=
  Set.range fun w : List (Fin m × Bool) => Quot.mk Move (bc w)

/-- `σ^k` for the last generator on `m + 2` strands. -/
def powWord (m k : ℕ) : List (Fin (m + 1) × Bool) := List.replicate k (Fin.last m, true)

theorem signedLength_powWord (m k : ℕ) : signedLength (powWord m k) = k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [powWord, List.replicate_succ, signedLength, ← powWord, ih]
    push_cast; simp [add_comm]

theorem heckeWord_powWord {R : Type*} [CommRing R] (q qi : R) (m k : ℕ) :
    heckeWord q qi (powWord m k) = Hecke.σ R q qi (m + 1) (Fin.last m) ^ k := by
  simp [heckeWord, powWord, heckeLetter]

/-- The Markov trace of the powers of a generator at `q = 2`. -/
theorem trace_pow {z : ℚ} (T : HeckeCoset.MarkovTraceFamily ℚ 2 2⁻¹ z) (hz : z = 8 / 5)
    (m k : ℕ) :
    T.tr (m + 1) (Hecke.σ ℚ 2 2⁻¹ (m + 1) (Fin.last m) ^ (k + 1))
        + T.tr (m + 1) (Hecke.σ ℚ 2 2⁻¹ (m + 1) (Fin.last m) ^ k) / 2 = 21 / 10 * 2 ^ k := by
  induction k with
  | zero =>
    have h := T.tr_markov m 1
    rw [map_one, one_mul, T.tr_one, mul_one] at h
    rw [zero_add, pow_one, h, pow_zero, T.tr_one, pow_zero, hz]
    norm_num
  | succ k ih =>
    have h := Hecke.σ_quadratic ℚ 2 2⁻¹ (m + 1) (Fin.last m)
    have e : Hecke.σ ℚ 2 2⁻¹ (m + 1) (Fin.last m) ^ (k + 1 + 1)
        = ((2 : ℚ) - 2⁻¹) • Hecke.σ ℚ 2 2⁻¹ (m + 1) (Fin.last m) ^ (k + 1)
          + Hecke.σ ℚ 2 2⁻¹ (m + 1) (Fin.last m) ^ k := by
      rw [pow_succ, pow_succ, mul_assoc, h, mul_inv_cancel₀ two_ne_zero, one_smul, mul_add, mul_one,
        mul_smul_comm]
    rw [e, map_add, map_smul, smul_eq_mul, pow_succ (2 : ℚ)]
    linear_combination 2 * ih

/-- **Braids on `m + 2` strands close to infinitely many link types.** -/
theorem infinite_closureTypes (m : ℕ) : (closureTypes (m + 1)).Infinite := by
  have hq0 : (2 : ℚ) ≠ 0 := two_ne_zero
  have hq : GenericUnits (2 : ℚ) :=
    notRootOfUnity_iff_genericUnits.mp fun k hk => (one_lt_pow₀ one_lt_two hk.ne').ne'
  let q : ℚˣ := Units.mk0 2 hq0
  obtain ⟨T, -⟩ := jones_markov_trace_closure q hq
  have hV : IsJones q (stateSum q) := isJones_stateSum q (by norm_num [q])
  let P : LinkType → ℚ := Quot.lift (stateSum q) fun _ _ h => hV.inv (.rel _ _ h)
  have hP : ∀ k, P (Quot.mk Move (bc (powWord m k)))
      = (5 / 2) ^ (m + 1) * (1 / 4) ^ k * T.tr (m + 1) (Hecke.σ ℚ 2 2⁻¹ (m + 1) (Fin.last m) ^ k) := by
    intro k
    have h := jones_eq_trace hV (JonesMarkovTrace.isUnit_two _ _ (Units.mul_inv q) hq)
      (isUnit_sub_inv hq).mem_nonZeroDivisors T (powWord m k)
    rw [heckeWord_powWord, signedLength_powWord] at h
    refine h.trans ?_
    have e : ((q ^ (-(2 * (k : ℤ))) : ℚˣ) : ℚ) = (1 / 4) ^ k := by
      rw [Units.val_zpow_eq_zpow_val, zpow_neg, zpow_mul, zpow_natCast]
      rw [one_div, inv_pow]
      norm_num [q]
    rw [e, show (q : ℚ) + (↑q⁻¹ : ℚ) = 5 / 2 by norm_num [q]]
    rfl
  intro hfin
  have hA := hfin.image P
  have hB := hA.image2 (fun x y => 4 * x + y / 2) hA
  refine Set.infinite_range_of_injective (f := fun k : ℕ => (1 / 2 : ℚ) ^ k)
    (fun a b h => pow_right_injective₀ (by norm_num) (by norm_num) h) ?_
  refine (hB.image fun x => x / ((5 / 2) ^ (m + 1) * (21 / 10))).subset ?_
  rintro _ ⟨k, rfl⟩
  refine ⟨_, Set.mem_image2_of_mem ⟨_, ⟨powWord m (k + 1), rfl⟩, rfl⟩ ⟨_, ⟨powWord m k, rfl⟩, rfl⟩, ?_⟩
  beta_reduce
  rw [hP, hP]
  have hz : (q : ℚ) ^ 3 * Ring.inverse ((q : ℚ) ^ 2 + 1) = 8 / 5 := by
    rw [Ring.inverse_eq_inv']; norm_num [q]
  have h := trace_pow T hz m k
  rw [div_eq_iff (by positivity)]
  have e : (1 / 4 : ℚ) ^ k * 2 ^ k = (1 / 2) ^ k := by rw [← mul_pow]; norm_num
  rw [pow_succ (1 / 4 : ℚ)]
  linear_combination ((5 / 2 : ℚ) ^ (m + 1) * (1 / 4) ^ k) * h + (5 / 2 : ℚ) ^ (m + 1) * (21 / 10) * e

end QOU.SchurWeyl.BraidClosureLinkTypes
