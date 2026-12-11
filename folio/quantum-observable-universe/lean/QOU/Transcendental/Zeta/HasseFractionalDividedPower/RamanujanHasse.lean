import QOU.Transcendental.Zeta.HasseFractionalDividedPower.PhiExtNatCast
import QOU.Transcendental.Zeta.HasseFractionalDividedPower
import QOU.Transcendental.Zeta.HasseFractionalDividedPower.HasDerivAtSub

/-!
# `HasseFractionalDividedPower`, step 5 of 5: `ramanujan_hasse`

Split from `QOU.Transcendental.Zeta.HasseFractionalDividedPower` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `HasseFractionalDividedPower.lean`, which holds step 1.

Archimedean step: T3 ramanujan_hasse
-/

namespace QOU.Transcendental.Zeta.HasseFractionalDividedPower
open Set MeasureTheory Complex
open QOU.Transcendental.Zeta.HasseConvergence

/-- **Ramanujan's master theorem, Hasse instance.** `F_n(t) = e^{−t}(1 − e^{−t})^n` has Taylor
coefficients `φ_n(N)(−1)^N/N!` (formal side, `MathlibExt.HasseDividedPower.factorial_mul_coeff_F`), and its
Mellin transform is `Γ(s) φ̃_n(−s)` for `Re s > 0`. Proved directly: `F_n` is a finite sum of
exponentials (`newtonKernel_expand`) and `∫ t^{s−1} e^{−(k+1)t} dt = Γ(s)(k+1)^{−s}`. -/
theorem ramanujan_hasse (n : ℕ) {s : ℂ} (hs : 0 < s.re) :
    mellin (fun t => (kernel n t : ℂ)) s = Gamma s * phiExt n (-s) ∧
      ∀ N : ℕ, (N.factorial : ℚ) * PowerSeries.coeff N (HasseDividedPower.F n) =
        HasseNewton.d n N * (-1 : ℚ) ^ N ∧
        phiExt n N = (HasseNewton.d n N : ℂ) :=
  ⟨by rw [mellin_kernel n hs]; rfl,
    fun N => ⟨HasseDividedPower.factorial_mul_coeff_F n N, phiExt_natCast n N⟩⟩

end QOU.Transcendental.Zeta.HasseFractionalDividedPower
