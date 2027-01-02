import QOU.MassTheory.FigureEightClassIndependence
import QOU.Transcendental.MassTheory.Fig8WeightTwoPrimitive.Fig8ClassNsmulNeZero

/-!
# No multiple of the figure-eight class comes from the base ring

`QOU.MassTheory.FigureEightClassIndependence` proves this for a ring `L` when `2[ω]` has infinite order over `L[ω]`. Here the order
is infinite because `L[ω]` has a map to `ℂ` with `ω ↦ e^{πi/3}`, where the class has positive volume.

Archimedean step: T1 figureEight_independent_of_base (through `fig8Class_nsmul_ne_zero`, the positive volume)
-/

namespace QOU.Archimedean.FigureEightClassIndependence

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmBlochBridge
  QOU.Archimedean.PreBlochSymmetry QOU.Archimedean.Fig8WeightTwoPrimitive

set_option autoImplicit false

/-- **No nonzero multiple of the figure-eight class comes from `L`**, for every commutative ring `L` in which `2` and `3` are units
and for which `L[ω]` has a map to `ℂ` with `ω ↦ e^{πi/3}`. -/
theorem figureEight_independent_of_base {L : Type*} [CommRing L] [Nontrivial L] [DecidableEq L] [Nontrivial (Hex L)]
    [DecidableEq (Hex L)] (h2 : IsUnit (2 : Hex L)) (h3 : IsUnit (3 : Hex L)) (φ : Hex L →+* ℂ)
    (hφ : φ (AdjoinRoot.root _) = zeta6) (c : PreBloch L) {n : ℤ}
    (e : n • fig8Class (AdjoinRoot.root _ : Hex L) = mapP (AdjoinRoot.of _) c) : n = 0 :=
  independent_of_base h2 h3 (infinite_order_of_map φ (hex_root L) hφ fun _ hk => fig8Class_nsmul_ne_zero hk) c e

end QOU.Archimedean.FigureEightClassIndependence
