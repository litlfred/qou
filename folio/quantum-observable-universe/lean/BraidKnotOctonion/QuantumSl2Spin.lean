/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.QuantumGLIsotypic
import HeckeTemperleyLieb.OcneanuWeightBranching

/-!
# Spin sectors of `V_{1/2}^{⊗(m+1)}` and the spin split of the Jimbo trace

The `d = 2` case of the quantum Schur–Weyl decomposition `QuantumGL.isotypicDecomp`,
`V^{⊗(m+1)} ≅ ⊕_λ M_λ ⊗ S_λ`, read in spin language. A two-row shape `λ = (a, b)` is the
spin `j = (a − b)/2` sector.

* (A) `trace_kOp_mult_twoRow`: the graded character of the multiplicity space of
  `λ = (a, b)` is `Tr(K^{⊗(m+1)}|_{M_λ}) = q^{2b}(1 + q² + ⋯ + q^{2(a−b)})`, the character of
  the spin-`j` module, `2j + 1 = a − b + 1` terms. `trace_kOp_mult_eq_zero_of_three_rows`: a
  shape with three or more rows has character `0`. (Over an ordered field main's
  `QuantumGL.mult_eq_bot_iff` says that space is `0`.)
* (C) `qtr_jimbo_eq_sum_schurPrincipal`: the weighted trace `Tr(K^{⊗(m+1)} ρ(x))` of any Hecke
  element splits over shapes as `Σ_λ s_λ(1, q²) · tr ρ_λ(x)`;
  `schurPrincipal_two_eq_zero_of_three_rows` kills the shapes with three or more rows, and
  `schurPrincipal_two_twoRow` evaluates the spin-`j` weight as `q^{2b}(1 + ⋯ + q^{2(a−b)})`.
  So a transfer-matrix trace is a sum over spins `j` of one `f^λ`-dimensional block trace,
  weighted by the quantum dimension of spin `j`.

## Base ring

A commutative domain `R` with `q` generic (`k ↦ q^k` injective), per the owner ruling of
2026-12-19 ("Restate over a domain"). The Wedderburn split underneath is proved over a field,
so the statements are read in the fraction field `FractionRing R`; no field binder appears.

-- Ref: [jimbo1986] M. Jimbo, *A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter
--   equation*, Lett. Math. Phys. 11 (1986) 247–252.
-/

namespace QOU.SchurWeyl.QuantumSl2Spin

open QOU.SchurWeyl QOU.SchurWeyl.QuantumGL QOU.SchurWeyl.JimboGL QOU.QBeta.WenzlWeight
open QOU.Mathlib SeminormalRep Finset

variable {R : Type*} [CommRing R] [IsDomain R] {q : R}
  (hgen : Function.Injective fun k : ℕ => q ^ k)

/-- `q` in the fraction field. -/
noncomputable abbrev qF (q : R) : FractionRing R := algebraMap R (FractionRing R) q

omit [IsDomain R] in
include hgen in
theorem ne_zero_of_gen : q ≠ 0 := by
  intro h
  have := @hgen 1 2 (by simp [h])
  omega

omit [IsDomain R] in
include hgen in
theorem qF_ne_zero : qF q ≠ 0 :=
  (map_ne_zero_iff _ (IsFractionRing.injective R (FractionRing R))).2 (ne_zero_of_gen hgen)

include hgen in
theorem qF_notRootOfUnity : GenericParameter.NotRootOfUnity (qF q) := by
  intro m hm h
  rw [← map_pow, ← map_one (algebraMap R (FractionRing R))] at h
  have h' := IsFractionRing.injective R (FractionRing R) h
  have := @hgen m 0 (by simpa using h')
  omega

/-- `1 − (q²)^i` is a unit for `i > 0`, in the fraction field. -/
theorem isUnit_one_sub_pow (hq2 : GenericParameter.NotRootOfUnity (qF q)) :
    ∀ i : ℕ, 0 < i → IsUnit (1 - (qF q ^ 2) ^ i) := by
  intro i hi
  refine isUnit_iff_ne_zero.2 fun h => ?_
  have h1 : (qF q) ^ (2 * i) = 1 := by rw [pow_mul]; exact (sub_eq_zero.1 h).symm
  exact hq2 (2 * i) (by omega) h1

include hgen in
/-- **The spin-`j` weight.** For `λ = (a, b)`, `s_λ(1, q²) = q^{2b}(1 + q² + ⋯ + q^{2(a−b)})`. -/
theorem schurPrincipal_two_twoRow {a b : ℕ} (hab : b ≤ a) :
    schurPrincipal 2 (qF q ^ 2) (twoRow a b hab)
      = (qF q ^ 2) ^ b * ∑ i ∈ range (a - b + 1), (qF q ^ 2) ^ i :=
  schurPrincipal_twoRow_ring _ (isUnit_one_sub_pow (qF_notRootOfUnity hgen)) hab

include hgen in
/-- **No spin sector has three rows**: `s_λ(1, q²) = 0` when `λ` has more than two rows. -/
theorem schurPrincipal_two_eq_zero_of_three_rows {μ : YoungDiagram} (hμ : 2 < μ.colLen 0) :
    schurPrincipal 2 (qF q ^ 2) μ = 0 :=
  have hQ0 : IsUnit (qF q ^ 2) := (pow_ne_zero 2 (qF_ne_zero hgen)).isUnit
  have h1 := isUnit_one_sub_pow (qF_notRootOfUnity hgen)
  (schurPrincipal_eq_zero_iff hQ0 (ringZpow_ne_one_of_isUnit_one_sub_pow hQ0 h1) h1 2 μ).2 hμ

/-- **(A) The spin-`j` multiplicity space.** For a two-row shape `λ = (a, b)`, `K^{⊗(m+1)}` has
trace `q^{2b}(1 + q² + ⋯ + q^{2(a−b)})` on `M_λ`: the character of the spin `(a − b)/2` module. -/
theorem trace_kOp_mult_twoRow (m : ℕ) (lam : Nat.Partition (m + 1)) {a b : ℕ} (hab : b ≤ a)
    (hshape : partitionShape lam = twoRow a b hab) :
    LinearMap.trace (FractionRing R) (mult 2 (qF q) (qF_ne_zero hgen) (qF_notRootOfUnity hgen) m lam)
        ((kOp 2 (qF q) m).restrict
          (kOp_mapsTo (qF q) (qF_ne_zero hgen) (qF_notRootOfUnity hgen) m lam))
      = (qF q ^ 2) ^ b * ∑ i ∈ range (a - b + 1), (qF q ^ 2) ^ i := by
  rw [trace_kOp_mult, hshape, schurPrincipal_two_twoRow hgen hab]

/-- **(A) No three-row sector.** A shape with more than two rows has character `0` on `M_λ`. -/
theorem trace_kOp_mult_eq_zero_of_three_rows (m : ℕ) (lam : Nat.Partition (m + 1))
    (hrow : 2 < (partitionShape lam).colLen 0) :
    LinearMap.trace (FractionRing R) (mult 2 (qF q) (qF_ne_zero hgen) (qF_notRootOfUnity hgen) m lam)
        ((kOp 2 (qF q) m).restrict
          (kOp_mapsTo (qF q) (qF_ne_zero hgen) (qF_notRootOfUnity hgen) m lam)) = 0 := by
  rw [trace_kOp_mult, schurPrincipal_two_eq_zero_of_three_rows hgen hrow]

/-- **(C) The spin split of the weighted trace.** For every Hecke element `x`,
`Tr(K^{⊗(m+1)} ρ(x)) = Σ_λ s_λ(1, q²) · tr ρ_λ(x)`, the sum over shapes of `m + 1` boxes; the
three-row terms vanish (`schurPrincipal_two_eq_zero_of_three_rows`) and each two-row term is
the spin-`j` weight (`schurPrincipal_two_twoRow`) times one seminormal block trace. -/
theorem qtr_jimbo_eq_sum_schurPrincipal (m : ℕ) (x : Hecke (FractionRing R) (qF q) (qF q)⁻¹ m) :
    qtr (qF q) (jimbo 2 (qF q) (qF_ne_zero hgen) m x)
      = ∑ ν : {ν : YoungDiagram // ν.cells.card = m + 1},
          schurPrincipal 2 (qF q ^ 2) ν.1
            * (seminormalRep (qF q) (qF_ne_zero hgen) (qF_notRootOfUnity hgen) m ν.2 x).trace := by
  have hL : levelBracket 2 (qF q ^ 2) ^ (m + 1) ≠ 0 :=
    pow_ne_zero _ (levelBracket_ne_zero_of_gen (isUnit_one_sub_pow (qF_notRootOfUnity hgen)) two_ne_zero)
  have h := jimboTrace_eq_wenzl (d := 2) (qF q) (qF_ne_zero hgen) (qF_notRootOfUnity hgen) m x
  rw [jimboTrace_apply, wtraceW_apply] at h
  rw [← mul_right_inj' hL.symm.symm, ← mul_assoc, mul_inv_cancel₀ hL, one_mul] at h
  rw [h, Finset.mul_sum]
  refine Finset.sum_congr rfl fun ν _ => ?_
  rw [wenzlWeight, Ring.inverse_eq_inv', ← div_eq_mul_inv, ν.2, ← mul_assoc, mul_div_cancel₀ _ hL]

end QOU.SchurWeyl.QuantumSl2Spin
