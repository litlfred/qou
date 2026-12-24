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
