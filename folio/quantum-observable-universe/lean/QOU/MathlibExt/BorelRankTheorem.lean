import MathlibExt.BorelFreeStable
import MathlibExt.NumberOrderCommensurable
import MathlibExt.RationalKFractionField
import QOU.Transcendental.MathlibExt.ArithmeticHomologyDimension
import QOU.Transcendental.MathlibExt.BorelQuillenStatement
import QOU.Transcendental.MathlibExt.BorelRankStatement
import QOU.Transcendental.MathlibExt.StableRationalHomology

/-!
# Borel's rank theorem

Let `R` be a commutative domain of characteristic zero that is finite over `ℤ`, for example the ring of
integers of a number field, and let `K` be its field of fractions. Let `r₁` be the number of
homomorphisms `R → ℂ` with real values and `r₂` the number of conjugate pairs of the others. In degrees
`≥ 2` the rational K-groups of `R` and of `K` are zero in even degrees, and have dimension `r₂` or
`r₁ + r₂` in degree `2 n - 1`, for `n` even or odd.

* `KTheory.borelRankTheorem`: the theorem for `R`, for the primitive part of `H_i(GL(R); ℚ)`.
* `KTheory.borelRankTheorem_fraction`: the same for `K`.
* `KTheory.quillenRankTheorem`, `KTheory.quillenRankTheorem_fraction`: the same for Quillen's K-groups
  `K_i = π_i(BGL⁺)`.

`R` need not be integrally closed: `GL_m(R)` is commensurable with `GL_m` of the ring of integers of `K`,
and `R` has stable range `2`.

Reference: A. Borel (1974), *Stable real cohomology of arithmetic groups*, Ann. Sci. ÉNS 7, 235-272.
-/

open NumberField MathlibExt.GeneralLinear ComplexHoms

namespace KTheory

variable (R : Type) [CommRing R] [IsNumberOrder R]

/-- `H_n(GL_m(R); ℚ)` has the dimension given by Borel's series for `m ≥ 16 n + 2`. -/
theorem hasBorelDimensions : HasBorelDimensions R (realCount R) (pairCount R) := by
  let K := FractionRing R
  let _ := field R K
  have := numberField R K
  rw [← realCount_eq R K, ← pairCount_eq R K, (counts_eq R K).1, (counts_eq R K).2]
  exact .of_integral (IsFractionRing.injective R K) fun n hn => ⟨16 * n + 2, fun m hm =>
    finrank_rational_homology (IsNumberOrder.commensurable_units R K (Fin m)) hn hm⟩

/-- **Borel's rank theorem** for a domain of characteristic zero that is finite over `ℤ`. -/
theorem borelRankTheorem : BorelRankTheorem R :=
  let _ := IsNumberOrder.decidableEq R
  hasBorelRanks one_le_two (IsNumberOrder.stableRange_two R) (isFreeHomology_stableGL R)
    (hasBorelDimensions R)

/-- Borel's formula passes to Quillen's K-groups. -/
theorem quillenRankTheorem_of {R : Type} [CommRing R] (h : BorelRankTheorem R) :
    QuillenRankTheorem R :=
  BorelRanks.of_equiv h fun i hi => by
    obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' hi
    exact ⟨rationalKEquiv R n⟩

/-- **Borel's rank theorem for Quillen's K-groups** of a domain of characteristic zero that is finite
over `ℤ`. -/
theorem quillenRankTheorem : QuillenRankTheorem R := quillenRankTheorem_of (borelRankTheorem R)

section Fraction

variable (K : Type) [CommRing K] [Algebra R K] [IsFractionRing R K]

include R in
/-- **Borel's rank theorem** for the field of fractions of such a domain. -/
theorem borelRankTheorem_fraction : BorelRankTheorem K := by
  let _ := field R K
  have := numberField R K
  let _ := IsNumberOrder.decidableEq (𝓞 K)
  let _ := decidableEq R K
  have h := hasBorelDimensions (𝓞 K)
  rw [← realCount_eq (𝓞 K) K, ← pairCount_eq (𝓞 K) K] at h
  refine BorelRanks.of_equiv (V := RationalK (𝓞 K)) (hasBorelRanks one_le_two
    (IsNumberOrder.stableRange_two (𝓞 K)) (isFreeHomology_stableGL (𝓞 K)) h) fun i hi => ?_
  exact FractionFieldK.nonempty_rationalK_equiv (R := 𝓞 K) (K := K)
    (fun _ _ _ Γ' hΓ hΓ' hq hN h => (stable_rational_homology hΓ hq hN).2.2 Γ' hΓ'
      (Subgroup.inclusion h) 1 fun _ => (one_mul _).trans (mul_one _).symm) hi

include R in
/-- **Borel's rank theorem for Quillen's K-groups** of its field of fractions. -/
theorem quillenRankTheorem_fraction : QuillenRankTheorem K :=
  quillenRankTheorem_of (borelRankTheorem_fraction R K)

end Fraction

end KTheory
