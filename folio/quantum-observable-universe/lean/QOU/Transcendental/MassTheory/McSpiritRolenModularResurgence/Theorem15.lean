import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Theorem15.TypeSix

/-!
# McSpirit–Rolen, Theorem 1.5

-- Ref: [mcspirit-rolen2025] E. McSpirit, L. Rolen, *Quantum modular forms and resurgence*,
-- Theorem 1.5 (§1.1); proof in §4.

The six types together. The departures from the printed text are the errata (b), (d), (e), (g) and
(h) of `McSpiritRolenModularResurgence`.

The proof differs from the source for Type 6 at a cusp `-d/c` other than `0`, where the source says
that the case is identical to Types 4 and 5. Write `γ = S^{±1} γ''`. The obstruction of `γ''` is
holomorphic near the Borel discs at `-d/c`, so it is the Borel–Laplace sum of its Taylor series
(`isBorelLaplaceSum_taylor`). The other part is the obstruction of `S`, slashed by `γ''`, and in the
Borel plane this slash is a multiplication by an exponential (`IsBorelLaplaceSum.moebius`).

Archimedean step: T2 mcSpirit_rolen_theorem_1_5
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- **McSpirit–Rolen, Theorem 1.5.** For `g` one of
1. a cusp form of weight `k ∈ ℕ` on `Γ₀(N)`,
2. a cusp form of weight `m + ½` on `Γ₀(N)`, `4 ∣ N`,
3. the Eichler integral of a cusp form of weight `k ≥ 1` on `Γ₀(N)`,
4. the Eichler integral of a cusp form of weight `m + ½` on `Γ₀(N)`, `4 ∣ N`,
5. the periodic function of a Maass waveform with `s = ½` on `SL₂(ℤ)`,
6. the periodic function of `E_{1/2}`,

with errata (b), (d), (e), (g) and (h), `g` is a holomorphic quantum modular form of weight `κ`,
that is, `g` is holomorphic on `ℍ` and
each obstruction `h_γ` continues to `ℂ_γ`; and `h_γ` is the Borel–Laplace sum of the asymptotic
series of `g` at `γ⁻¹(i∞) = -d/c`.

For `c = 0` the point `γ⁻¹(i∞)` is `i∞` and there is no such series.

Cited result: arxiv-2505.00799v2#theorem:1.5 -/
theorem mcSpirit_rolen_theorem_1_5 :
    (∀ (N k : ℕ) (F : IntegralCuspForm N k), IsHolQMF F.f k (Gamma0 N) (fun _ => 1) ∧
      ∀ γ ∈ Gamma0 N, γ.c ≠ 0 → ObstructionIsBorelSum F.f k (fun _ => 1) γ) ∧
    (∀ (N m : ℕ) (F : HalfIntegralCuspForm N m),
      IsHolQMF F.f ((m : ℂ) + 1 / 2) (Gamma0 N) F.ν ∧
      ∀ γ ∈ Gamma0 N, γ.c ≠ 0 → ObstructionIsBorelSum F.f ((m : ℂ) + 1 / 2) F.ν γ) ∧
    (∀ (N k : ℕ) (F : IntegralCuspForm N k), 1 ≤ k →
      IsHolQMF F.eichler (2 - k) (Gamma0 N) (fun _ => 1) ∧
      ∀ γ ∈ Gamma0 N, γ.c ≠ 0 → ObstructionIsBorelSum F.eichler (2 - k) (fun _ => 1) γ) ∧
    (∀ (N m : ℕ) (F : HalfIntegralCuspForm N m), F.VanishesAtCusps →
      IsHolQMF F.eichler (2 - ((m : ℂ) + 1 / 2)) {γ ∈ Gamma0 N | 0 < γ.d} F.μ ∧
      ∀ γ ∈ Gamma0 N, 0 < γ.d → γ.c ≠ 0 →
        ObstructionIsBorelSum F.eichler (2 - ((m : ℂ) + 1 / 2)) F.μ γ) ∧
    (∀ U : MaassWaveformHalf, IsHolQMF U.periodic 1 Set.univ (fun _ => 1) ∧
      ∀ γ : SL2Z, γ.c ≠ 0 → ObstructionIsBorelSum U.periodic 1 (fun _ => 1) γ) ∧
    (IsHolQMF type6 1 Set.univ (fun _ => 1) ∧
      ∀ γ : SL2Z, γ.c ≠ 0 → ∃ φ : PowerSeries ℂ,
        IsAsymptoticAt (fun z => type6 z - type6SingularAt γ.c (z + γ.d / γ.c))
          (-(γ.d / γ.c : ℝ)) φ ∧
        ∀ z ∈ upperHalf, ∀ θ : ℝ, 0 < Real.cos (θ - (z + γ.d / γ.c).arg) →
          0 < (γ.c : ℝ) * Real.cos θ → IsBorelLaplaceSum φ θ (z + γ.d / γ.c)
            (type6 z - 1 * ((γ.c : ℂ) * z + γ.d) ^ (-1 : ℂ) * type6 (moebius γ z) -
              (type6SingularAt γ.c (z + γ.d / γ.c) - 1 / ((γ.c : ℂ) * z + γ.d)))) :=
  ⟨fun _ _ F => type_one F, fun _ _ F => type_two F, fun _ _ F hk => type_three F hk,
    fun _ _ F hF => type_four F hF, type_five, type_six⟩

end QOU.MassTheory.McSpiritRolenModularResurgence
