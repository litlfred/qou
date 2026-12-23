import QOU.Transcendental.MassTheory.KohnoThm128.ConjugatorAnalytic
import QOU.Transcendental.MassTheory.KohnoThm128.ConjugatorZero

/-!
# Kohno, Theorem 1.2.8 in type A: the conjugacy clause for every number of strands

-- Ref: [kohno1987] Thm 1.2.8.

`kohnoTypeA d N` proves `KohnoTypeA d N` for every `d` and `N`: on `(ℂ^d)^{⊗(N+1)}` there are
`ε > 0` and a matrix `U(κ)`, analytic and invertible on `|κ| < ε`, which conjugates the monodromy
representation of the KZ connection to `σ_j ↦ e^{2πiκ(1-1/d)} T_{j,j+1}(e^{-2πiκ})`. Roots of unity
are included. The proof does not follow Kohno's: it averages over the Hecke algebra.

**Proof.** Let `q = e^{2πiκ}`.

1. After rescaling, the monodromy `θ_κ` and Jimbo's matrices `Ř_{j,j+1}(q)` both give
   representations of `H_{N+1}(q)` (`kzHeckeN`, `jimboRepN`).
2. `U'(κ) = Σ_w Ř(T_w) θ_κ(T_{w⁻¹})` intertwines them (`HeckeIntertwiner.map_mul_average`).
3. The monodromy is entire in `κ` (`KZHolonomy.AnalyticInCoupling`), so `U'` is analytic.
4. At `κ = 0` both representations are the permutation action of the symmetric group, so
   `U'(0) = (N+1)!`, and `U'(κ)` is invertible near `0`.
5. Kohno's `T(q⁻¹)` is `q⁻¹ Ř(q)` in the reversed basis (`conjugator_mul`), so `U = R U'` with `R`
   the reversal.

Archimedean step: T2 kohnoTypeA
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoThm128

open Set Filter Topology

/-- **Kohno's Theorem 1.2.8, type A, conjugacy clause, every `d` and every number of strands.** -/
theorem kohnoTypeA (d N : ℕ) : KohnoTypeA d N := by
  have hev : ∀ᶠ κ in 𝓝 (0 : ℂ), IsUnit (conjugator d N κ) :=
    (analyticAt_conjugator d N 0).continuousAt.eventually
      (Units.isOpen.mem_nhds (conjugator_zero d N))
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff_ball.mp hev
  exact ⟨ε, hε, conjugator d N, fun κ _ => analyticAt_conjugator d N κ,
    fun κ hκ => ⟨hball κ hκ, conjugator_mul d N κ⟩⟩

end QOU.Mass.KohnoThm128
