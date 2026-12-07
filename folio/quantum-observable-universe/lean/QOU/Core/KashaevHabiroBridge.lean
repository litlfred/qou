import QCalculus.HabiroCyclotomicSeries
import QOU.Core.TarskiSignKashaev

/-!
# QOU.Core.KashaevHabiroBridge — the figure-eight Kashaev sum is a Habiro value

Bean `qou-28qh`, phase 1 (`qou-6a2z` `[CommRing]` retarget).
`QOU.Core.TarskiSignKashaev.kashaevFigureEight c N` is the integer polynomial in
`c = ζ + ζ⁻¹` whose value is `⟨4₁⟩_N`, used by the sign certificates of `qou-pc7n`.
This file shows that, at a root `ζ` of `Φ_N` (`N ≠ 0`) in **any** commutative `R`-algebra `S`
(with `ζ⁻¹ = evalRoot qInv = ζ ^ (N - 1)`), it is the image of the single Habiro element
`QCalculus.HabiroSeries.figureEight ∈ R̂[q]` under the evaluation ring map:

  `evalRoot ζ figureEight = kashaevFigureEight (ζ + ζ ^ (N - 1)) N`,

and for `ζ : Sˣ`:

  `evalRoot (ζ : S) figureEight = kashaevFigureEight ((ζ : S) + ((ζ⁻¹ : Sˣ) : S)) N`.

So the per-`N` values of `TarskiSignKashaev` are the cyclotomic shadows of one
algebraic object, and the dependence on `N` is the choice of ring map, not a
new definition per `N`. Purely algebraic over any commutative rings `R, S` (`0` `[Field]`).
-/

namespace QOU.Core.KashaevHabiroBridge

open Polynomial Finset QCalculus.HabiroSeries QOU.Core.TarskiSignKashaev

/-- Division-free Dickson identity `C_j(q + qi) = q^j + qi^j` over any `[CommRing S]`
whenever `q * qi = 1`. -/
theorem dicksonC_add_of_mul_eq_one {S : Type*} [CommRing S] {q qi : S}
    (hqi : q * qi = 1) (j : ℕ) :
    dicksonC (q + qi) j = q ^ j + qi ^ j := by
  induction j using Nat.strong_induction_on with
  | _ j ih =>
    match j, ih with
    | 0, _ => simp [dicksonC]; ring
    | 1, _ => simp [dicksonC]
    | m + 2, ih =>
      rw [dicksonC_add_two, ih (m + 1) (by omega), ih m (by omega)]
      linear_combination (q ^ m + qi ^ m) * hqi

/-- Division-free Kashaev norm factor `(1 - q^j)(1 - qi^j) = 2 - C_j(q + qi)` over any
`[CommRing S]` whenever `q * qi = 1`. -/
theorem kashaev_factor_of_mul_eq_one {S : Type*} [CommRing S] {q qi : S}
    (hqi : q * qi = 1) (j : ℕ) :
    (1 - q ^ j) * (1 - qi ^ j) = 2 - dicksonC (q + qi) j := by
  rw [dicksonC_add_of_mul_eq_one hqi]
  have hp : q ^ j * qi ^ j = 1 := by rw [← mul_pow, hqi, one_pow]
  linear_combination hp

/-- **The bridge (`[CommRing R]`, `[CommRing S]`).** At any root `ζ : S` of `Φ_N` (`N ≠ 0`)
in any commutative `R`-algebra `S`, the image of `figureEight` equals `kashaevFigureEight`
evaluated at `ζ + ζ ^ (N - 1)`. -/
theorem evalRoot_figureEight_eq_kashaevFigureEight {R S : Type*} [CommRing R] [CommRing S]
    [Algebra R S] {N : ℕ} (hN : N ≠ 0) {ζ : S} (hζ : aeval ζ (cyclotomic N R) = 0) :
    evalRoot hN ζ hζ (figureEight (R := R)) = kashaevFigureEight (ζ + ζ ^ (N - 1)) N := by
  have hqi : ζ * ζ ^ (N - 1) = 1 := (cyclotomicRootUnit hN hζ).val_inv
  rw [evalRoot_figureEight_pow_pred hN hζ, kashaevFigureEight]
  refine sum_congr rfl fun k _ => ?_
  rw [poch, poch, ← prod_mul_distrib]
  refine prod_congr rfl fun j _ => ?_
  rw [mul_comm, kashaev_factor_of_mul_eq_one hqi]

/-- **Unit-root form (`ζ : Sˣ`).** At any unit root `ζ : Sˣ` of `Φ_N` (`N ≠ 0`) in any
commutative `R`-algebra `S`, `evalRoot` of `figureEight` equals
`kashaevFigureEight ((ζ : S) + ((ζ⁻¹ : Sˣ) : S)) N`. -/
theorem evalRoot_figureEight_unit_eq_kashaevFigureEight {R S : Type*} [CommRing R] [CommRing S]
    [Algebra R S] {N : ℕ} (hN : N ≠ 0) (ζ : Sˣ) (hζ : aeval (ζ : S) (cyclotomic N R) = 0) :
    evalRoot hN (ζ : S) hζ (figureEight (R := R)) =
      kashaevFigureEight ((ζ : S) + (↑ζ⁻¹ : S)) N := by
  have hqi : (ζ : S) * (↑ζ⁻¹ : S) = 1 := ζ.mul_inv
  rw [evalRoot_figureEight_unit hN ζ hζ, kashaevFigureEight]
  refine sum_congr rfl fun k _ => ?_
  rw [poch, poch, ← prod_mul_distrib]
  refine prod_congr rfl fun j _ => ?_
  rw [mul_comm, kashaev_factor_of_mul_eq_one hqi]

end QOU.Core.KashaevHabiroBridge
