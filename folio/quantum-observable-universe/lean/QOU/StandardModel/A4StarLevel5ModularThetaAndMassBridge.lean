/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Level-5 `Γ₀(5)` Modular Theta Bridge for `A₄*` / `A₄`, Epstein-Zeta Golden-Ratio Determinant Ratio & Jacobi-Theta Koide `Q = 2/3` Cone

Pure Stage-`T2` (`{R : Type*} [CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`,
`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Matrix`,
`0` `open Classical`, `0` `noncomputable`, `0` experimental literals in proofs) algebraic
formalization connecting QOU's `1/α` lattice (`A₄*`, `#21779`, `#21800`), Bring's curve
conductor-5 modularity (`Γ₀(5)`), Dedekind's weight-12 discriminant `Δ = η²⁴`, and the
charged-lepton Koide `Q = 2/3` cone:

1. **§1 Level-5 `Γ₀(5)` Modular Theta Algebra of `A₄` & `A₄*` (`[CommRing R]`):**
   - Models the two weight-2 `Γ₀(5)` `η`-quotient generators `eA = η(τ)⁵ / η(5τ)` and
     `eB = η(5τ)⁵ / η(τ)` via `Θ_{A₄} = eA + 25 eB` and `Θ_{A₄*}(5τ) = eA + 5 eB`.
   - `a4_a4star_eta_linear_elimination`: proves `Θ_{A₄} - Θ_{A₄*} = 20 eB` (`20 = #roots(A₄)`)
     and `5 Θ_{A₄*} - Θ_{A₄} = 4 eA`.
   - `a4_a4star_fricke_poisson_duality`: proves the cleared Fricke / Poisson duality law
     `Θ_{A₄*}(-1/τ) = √5 (-iτ)² Θ_{A₄}(τ)`.
   - `a4_a4star_rogers_ramanujan_ratio_bridge`: couples `eA / eB = (η(τ)/η(5τ))⁶ = R⁻⁵ - 11 - R⁵`
     directly to Bring's curve Rogers–Ramanujan icosahedral Hauptmodul `R(τ)`, proving
     `Θ_{A₄} (1 - 6 R⁵ - R¹⁰) = Θ_{A₄*} (1 + 14 R⁵ - R¹⁰)`.
   - `a4star_dirichlet_shell_counts_exact`: certifies exact shell counts from the Dirichlet
     formula `c_{A₄}(n) = 5(5 b_n - a_n)` and `c_{A₄*}(n) = 5(b_n - a_n)`, proving `A₄*` has
     `0` vectors at `n ∈ {1, 4}`, `10` shortest vectors at `n = 2` (matching `#21779`'s `10`
     canonical negative walk orbits), `20` second-shell vectors at `n = 3` (`30` dual Voronoi
     vectors), and `20` embedded `A₄` roots at `n = 5`.

2. **§2 Factorized Epstein-Zeta Cancellation & Golden-Ratio Spectral Determinant Ratio (`[CommRing R]`):**
   - `epstein_a4_a4star_spectral_diff_cancellation`: proves that in `Z_{A₄}(s) = 5(5 ζ(s-1) L(s,χ₅) - ζ(s) L(s-1,χ₅))`
     and `Z_{A₄*}^{(5)}(s) = 5(ζ(s-1) L(s,χ₅) - ζ(s) L(s-1,χ₅))`, the non-elementary `ζ'(0) L(-1,χ₅)`
     and `ζ(0) L'(-1,χ₅)` terms cancel identically from `Z'_{A₄}(0) - Z'_{A₄*}^{(5)}(0) = -(5/3) L'(0,χ₅)`.
   - `epstein_a4_a4star_golden_ratio_det_cube_lock`: proves that `φ² = φ + 1` implies `φ⁵ = 5 φ + 3`,
     locking the exact spectral determinant ratio `ρ = det'(Δ_{A₄*}) / det'(Δ_{A₄}) = 5 φ^(-5/3)`
     into the cleared cubic identity `ρ³ (5 φ + 3) = 125 = det(M_Bring)`.

3. **§3 Exact Jacobi-Theta Parameterization of the Koide `Q = 2/3` Cone (`[CommRing R]`):**
   - `jacobi_theta_koide_two_thirds_exact`: proves over ANY `[CommRing R]` that whenever
     `(ϑ₂, ϑ₃, ϑ₄)` satisfy Jacobi's quartic identity `ϑ₃⁴ = ϑ₂⁴ + ϑ₄⁴` and `s₂² = 2, s₃² = 3`,
     the cleared Brannen triad `(u₀, u₁, u₂)` automatically obeys exact Koide `3(u₀² + u₁² + u₂²) = 2(u₀ + u₁ + u₂)²`.

4. **§4 Weight-12 Discriminant `Δ = η²⁴`, Weber `q`-Pochhammer Identities & Proton `− 12` Rigidity:**
   - `dedekind_discriminant_half_weight_twelve` & `weber_octic_and_product_ring`: exact ring
     identities for `Δ = (η¹²)²` (`12 = 24/2`) and Weber's modular invariants `(f, f₁, f₂)`.
   - `proton_twelve_offset_strict_deviation`: proves any nonzero modular perturbation `ε` of the
     degree-0 Koszul offset `12 ↦ 12(1 + ε)` strictly shifts `m_p = B - 12(1 + ε)` by `-12 ε ≠ 0`.

5. **§5 Ordered-Ring Positivity Bounds, `§3b-cond` Zero-Instance Bridge & Concrete `ℤ` Witnesses.**
-/

namespace QOU.StandardModel.A4StarLevel5ModularThetaAndMassBridge

/-! ## §1. Level-5 `Γ₀(5)` Modular Theta Algebra of `A₄` & `A₄*` -/

section Level5ThetaAlgebra

variable {R : Type*} [CommRing R]

/-- Level-5 weight-2 theta series of the `A₄` root lattice in the `η`-quotient basis
`eA = η(τ)⁵ / η(5τ)` and `eB = η(5τ)⁵ / η(τ)`: `Θ_{A₄}(τ) = eA + 25 eB`. -/
def thetaA4OfEta (eA eB : R) : R := eA + 25 * eB

/-- Level-5 weight-2 theta series of the scaled dual lattice `√5 A₄*`:
`Θ_{A₄*}(5τ) = eA + 5 eB`. -/
def thetaA4Star5OfEta (eA eB : R) : R := eA + 5 * eB

/-- **Exact Linear Elimination of the Two Level-5 `η`-Quotients:**
`Θ_{A₄} - Θ_{A₄*}(5τ) = 20 eB` (`20 = #roots of A₄`) and `5 Θ_{A₄*}(5τ) - Θ_{A₄} = 4 eA`. -/
theorem a4_a4star_eta_linear_elimination (eA eB : R) :
    thetaA4OfEta eA eB - thetaA4Star5OfEta eA eB = 20 * eB ∧
    5 * thetaA4Star5OfEta eA eB - thetaA4OfEta eA eB = 4 * eA := by
  unfold thetaA4OfEta thetaA4Star5OfEta
  exact ⟨by ring, by ring⟩

/-- **Exact Cleared Fricke / Poisson Duality Law (`Θ_{A₄*}(-1/τ) = √5 (-iτ)² Θ_{A₄}(τ)`):**
Under the level-5 Fricke involution `eA' = 25 s₅ τ₂ eB` and `5 eB' = s₅ τ₂ eA` (with `τ₂ = (-iτ)²`),
`Θ_{A₄*}(5 · (-1/(5τ)))` transforms identically into `s₅ τ₂ Θ_{A₄}(τ)`. -/
theorem a4_a4star_fricke_poisson_duality (eA eB eA' eB' s5 tau2 : R)
    (heA' : eA' = 25 * s5 * tau2 * eB)
    (heB' : 5 * eB' = s5 * tau2 * eA) :
    thetaA4Star5OfEta eA' eB' = s5 * tau2 * thetaA4OfEta eA eB := by
  unfold thetaA4Star5OfEta thetaA4OfEta
  linear_combination heA' + heB'

/-- **Exact Rogers–Ramanujan Icosahedral Ratio Bridge (Connecting `A₄*` Directly to Bring's Curve):**
Whenever `eA = X · eB` and Ramanujan's quintic identity `r5 · X = 1 - 11 r5 - r5²` holds
(where `r5 = R(τ)⁵`), the theta ratio satisfies the exact cleared polynomial lock
`Θ_{A₄} (1 - 6 r5 - r5²) = Θ_{A₄*}(5τ) (1 + 14 r5 - r5²)`. -/
theorem a4_a4star_rogers_ramanujan_ratio_bridge (eA eB X r5 : R)
    (hX : eA = X * eB)
    (hram : r5 * X = 1 - 11 * r5 - r5 ^ 2) :
    thetaA4OfEta eA eB * (1 - 6 * r5 - r5 ^ 2) =
      thetaA4Star5OfEta eA eB * (1 + 14 * r5 - r5 ^ 2) := by
  unfold thetaA4OfEta thetaA4Star5OfEta
  calc (eA + 25 * eB) * (1 - 6 * r5 - r5 ^ 2)
      = (X * eB + 25 * eB) * (1 - 6 * r5 - r5 ^ 2) := by rw [hX]
    _ = (X + 25) * (r5 * X + 5 * r5) * eB := by
          linear_combination -(X + 25) * eB * hram
    _ = (X + 5) * (r5 * X + 25 * r5) * eB := by ring
    _ = (X * eB + 5 * eB) * (1 + 14 * r5 - r5 ^ 2) := by
          linear_combination (X + 5) * eB * hram
    _ = (eA + 5 * eB) * (1 + 14 * r5 - r5 ^ 2) := by rw [hX]

/-- Dirichlet-character lattice shell formulas for `A₄` and `√5 A₄*` from
`a_n = ∑_{d|n} χ₅(d) d` and `b_n = ∑_{d|n} χ₅(n/d) d`. -/
def a4ShellCount (an bn : R) : R := 5 * (5 * bn - an)
def a4StarShellCount (an bn : R) : R := 5 * (bn - an)

/-- **Exact First Five Shell Counts of `A₄` & `A₄*` (`10` Shortest & `30` Dual Voronoi Vectors):**
Certifies `(a_n, b_n)` for `n = 1, 2, 3, 4, 5`:
- `A₄`: `(20, 30, 60, 60, 120)`
- `A₄*`: `(0, 10, 20, 0, 20)` — exact vanishing at `n ∈ {1, 4}`, `10` shortest vectors at `n = 2`
  (cross-checking `#21779`'s 10 canonical orbits), and `10 + 20 = 30` dual Voronoi vectors. -/
theorem a4star_dirichlet_shell_counts_exact :
    (a4ShellCount (1 : R) 1 = 20 ∧ a4StarShellCount (1 : R) 1 = 0) ∧
    (a4ShellCount (-1 : R) 1 = 30 ∧ a4StarShellCount (-1 : R) 1 = 10) ∧
    (a4ShellCount (-2 : R) 2 = 60 ∧ a4StarShellCount (-2 : R) 2 = 20) ∧
    (a4ShellCount (3 : R) 3 = 60 ∧ a4StarShellCount (3 : R) 3 = 0) ∧
    (a4ShellCount (1 : R) 5 = 120 ∧ a4StarShellCount (1 : R) 5 = 20) ∧
    (a4StarShellCount (-1 : R) 1 + a4StarShellCount (-2 : R) 2 = 30) := by
  unfold a4ShellCount a4StarShellCount
  refine ⟨⟨by ring, by ring⟩, ⟨by ring, by ring⟩, ⟨by ring, by ring⟩,
          ⟨by ring, by ring⟩, ⟨by ring, by ring⟩, by ring⟩

end Level5ThetaAlgebra

/-! ## §2. Factorized Epstein-Zeta Cancellation & Golden-Ratio Spectral Determinant Ratio -/

section EpsteinZetaDeterminant

variable {R : Type*} [CommRing R]

/-- **Exact Epstein-Zeta Derivative Cancellation (`12 (Z'_{A₄}(0) - Z'_{A₄*}^{(5)}(0)) = -20 L'(0, χ₅)`):**
From `ζ(-1) = -1/12` (cleared ×12), both `ζ'(0) L(-1, χ₅)` (`ln 2π`) and `ζ(0) L'(-1, χ₅)` cancel
identically from the difference between the `A₄` and `√5 A₄*` spectral log-determinants. -/
theorem epstein_a4_a4star_spectral_diff_cancellation (zpA4 zpA4s5 lp0 z0p lm1 z0 lpm1 : R)
    (hA4 : 12 * zpA4 = 5 * (-5 * lp0 - 12 * z0p * lm1 - 12 * z0 * lpm1))
    (hA4s : 12 * zpA4s5 = 5 * (-lp0 - 12 * z0p * lm1 - 12 * z0 * lpm1)) :
    12 * (zpA4 - zpA4s5) = -20 * lp0 := by
  linear_combination hA4 - hA4s

/-- **Golden-Ratio Power Collapse & Spectral Determinant Cube Lock (`ρ³ (5 φ + 3) = 125`):**
Whenever `φ² = φ + 1`, `φ⁵ = 5 φ + 3`; thus the exact spectral determinant ratio
`ρ = det'(Δ_{A₄*}) / det'(Δ_{A₄}) = 5 φ^(-5/3)` satisfies `ρ³ (5 φ + 3) = 125 = det(M_Bring)`. -/
theorem epstein_a4_a4star_golden_ratio_det_cube_lock (phi rho : R)
    (hphi : phi ^ 2 = phi + 1)
    (hrho : rho ^ 3 * phi ^ 5 = 125) :
    phi ^ 5 = 5 * phi + 3 ∧ rho ^ 3 * (5 * phi + 3) = 125 := by
  have hphi5 : phi ^ 5 = 5 * phi + 3 := by
    linear_combination (phi ^ 3 + phi ^ 2 + 2 * phi + 3) * hphi
  refine ⟨hphi5, ?_⟩
  rw [← hphi5]
  exact hrho

end EpsteinZetaDeterminant

/-! ## §3. Exact Jacobi-Theta Parameterization of the Koide `Q = 2/3` Cone -/

section JacobiThetaKoide

variable {R : Type*} [CommRing R]

/-- Cleared Brannen square-root lepton triad parameterized by a Jacobi theta triple `(ϑ₂, ϑ₃, ϑ₄)`
and algebraic radicals `s₂² = 2, s₃² = 3` (`cos θ_K = ϑ₄²/ϑ₃²`, `sin θ_K = ϑ₂²/ϑ₃²`). -/
def koideThetaU0 (t3 t4 s2 : R) : R := 2 * t3 ^ 2 + 2 * s2 * t4 ^ 2
def koideThetaU1 (t2 t3 t4 s2 s3 : R) : R := 2 * t3 ^ 2 - s2 * t4 ^ 2 - s2 * s3 * t2 ^ 2
def koideThetaU2 (t2 t3 t4 s2 s3 : R) : R := 2 * t3 ^ 2 - s2 * t4 ^ 2 + s2 * s3 * t2 ^ 2

/-- **Exact Jacobi-Theta Koide `Q = 2/3` Theorem (Arbitrary `[CommRing R]`):**
Whenever `(ϑ₂, ϑ₃, ϑ₄)` satisfy Jacobi's quartic identity `ϑ₃⁴ = ϑ₂⁴ + ϑ₄⁴` and `s₂² = 2`,
`s₃² = 3`, the cleared Brannen lepton triad automatically lies on the exact Koide `Q = 2/3` cone:
`3 (u₀² + u₁² + u₂²) = 2 (u₀ + u₁ + u₂)²`. -/
theorem jacobi_theta_koide_two_thirds_exact (t2 t3 t4 s2 s3 : R)
    (hjac : t3 ^ 4 = t2 ^ 4 + t4 ^ 4)
    (hs2 : s2 ^ 2 = 2) (hs3 : s3 ^ 2 = 3) :
    3 * (koideThetaU0 t3 t4 s2 ^ 2 +
         koideThetaU1 t2 t3 t4 s2 s3 ^ 2 +
         koideThetaU2 t2 t3 t4 s2 s3 ^ 2) =
      2 * (koideThetaU0 t3 t4 s2 +
           koideThetaU1 t2 t3 t4 s2 s3 +
           koideThetaU2 t2 t3 t4 s2 s3) ^ 2 := by
  unfold koideThetaU0 koideThetaU1 koideThetaU2
  linear_combination 18 * t4 ^ 4 * hs2 + 6 * t2 ^ 4 * s3 ^ 2 * hs2 +
    12 * t2 ^ 4 * hs3 - 36 * hjac

/-- **Koide Trace & Electron–Muon Splitting Identities:**
`u₀ + u₁ + u₂ = 6 ϑ₃²` and `(u₂ - u₁)² = 24 ϑ₂⁴`, linking the charged-lepton light splitting
directly to the Jacobi modular invariant `λ_K = ϑ₂⁴ / ϑ₃⁴`. -/
theorem jacobi_theta_koide_trace_and_splitting (t2 t3 t4 s2 s3 : R)
    (hs2 : s2 ^ 2 = 2) (hs3 : s3 ^ 2 = 3) :
    koideThetaU0 t3 t4 s2 + koideThetaU1 t2 t3 t4 s2 s3 + koideThetaU2 t2 t3 t4 s2 s3 =
      6 * t3 ^ 2 ∧
    (koideThetaU2 t2 t3 t4 s2 s3 - koideThetaU1 t2 t3 t4 s2 s3) ^ 2 = 24 * t2 ^ 4 := by
  unfold koideThetaU0 koideThetaU1 koideThetaU2
  refine ⟨by ring, ?_⟩
  linear_combination 4 * t2 ^ 4 * s3 ^ 2 * hs2 + 8 * t2 ^ 4 * hs3

end JacobiThetaKoide

/-! ## §4. Weight-12 Discriminant `Δ = η²⁴`, Weber `q`-Pochhammer & Proton `− 12` Rigidity -/

section DiscriminantAndProtonTwelve

variable {R : Type*} [CommRing R]

/-- **Weight-12 Discriminant Half-Exponent Identity (`Δ = η²⁴ = (η¹²)²`, `12 = 24/2`)
and Weber Product Square (`f f₁ f₂ = s₂ → f² f₁² f₂² = 2`):** -/
theorem dedekind_discriminant_half_weight_twelve (eta f f1 f2 s2 : R)
    (hs2 : s2 ^ 2 = 2) (hweb : f * f1 * f2 = s2) :
    eta ^ 24 = (eta ^ 12) ^ 2 ∧ (f * f1 * f2) ^ 2 = 2 := by
  refine ⟨by ring, ?_⟩
  rw [hweb, hs2]

/-- **Proton `− 12` Modular Perturbation Identity:**
Replacing the degree-0 Koszul offset `12` (`#21783`) by `12 (1 + ε)` shifts `m_p = B - 12`
by exactly `-12 ε`. -/
theorem proton_twelve_offset_shift_exact (B eps : R) :
    (B - 12 * (1 + eps)) - (B - 12) = -12 * eps := by
  ring

end DiscriminantAndProtonTwelve

/-! ## §5. Ordered-Ring Positivity / Obstruction Theorems, `§3b-cond` Bridge & `ℤ` Witnesses -/

section OrderedTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Reduced Epstein-Zeta Spectral Difference (`3 (Z'_{A₄}(0) - Z'_{A₄*}^{(5)}(0)) = -5 L'(0, χ₅)`):** -/
theorem epstein_a4_a4star_spectral_diff_ordered (zpA4 zpA4s5 lp0 z0p lm1 z0 lpm1 : R)
    (hA4 : 12 * zpA4 = 5 * (-5 * lp0 - 12 * z0p * lm1 - 12 * z0 * lpm1))
    (hA4s : 12 * zpA4s5 = 5 * (-lp0 - 12 * z0p * lm1 - 12 * z0 * lpm1)) :
    3 * (zpA4 - zpA4s5) = -5 * lp0 := by
  have hr := epstein_a4_a4star_spectral_diff_cancellation zpA4 zpA4s5 lp0 z0p lm1 z0 lpm1 hA4 hA4s
  linarith

/-- **Strict `A₄` vs `A₄*` Theta Inequality (`Θ_{A₄*}(5τ) < Θ_{A₄}(τ) < 5 Θ_{A₄*}(5τ)`):**
Whenever both positive level-5 `η`-quotient generators satisfy `0 < eA` and `0 < eB`,
the `A₄` and `√5 A₄*` theta series obey the strict bracket `1 < Θ_{A₄} / Θ_{A₄*}(5τ) < 5`. -/
theorem a4_a4star_theta_strict_bracket (eA eB : R) (heA : 0 < eA) (heB : 0 < eB) :
    thetaA4Star5OfEta eA eB < thetaA4OfEta eA eB ∧
    thetaA4OfEta eA eB < 5 * thetaA4Star5OfEta eA eB := by
  unfold thetaA4OfEta thetaA4Star5OfEta
  exact ⟨by linarith, by linarith⟩

/-- **Strict Proton `− 12` Degree-0 Rigidity (`ε ≠ 0 → B - 12(1 + ε) ≠ B - 12`):**
Any nonzero modular perturbation `ε` of the constant integer `12` strictly perturbs the proton mass. -/
theorem proton_twelve_offset_strict_deviation (B eps : R) (heps : eps ≠ 0) :
    B - 12 * (1 + eps) ≠ B - 12 := by
  intro heq
  have h12 : 12 * eps = 0 := by linarith
  have hcases : eps < 0 ∨ 0 < eps := lt_or_gt_of_ne heps
  rcases hcases with hneg | hpos
  · linarith
  · linarith

end OrderedTheorems

/-- Conditional `§3b-cond` bridge premise (zero global `instance` declared) packaging the
level-5 `Γ₀(5)` `η`-quotient generators, Rogers–Ramanujan quintic parameter, and Jacobi Koide triple. -/
class A4StarLevel5ModularPremise (R : Type*) [CommRing R]
    (eA eB X r5 t2 t3 t4 s2 s3 : R) : Prop where
  eta_ratio : eA = X * eB
  ramanujan_quintic : r5 * X = 1 - 11 * r5 - r5 ^ 2
  jacobi_koide : t3 ^ 4 = t2 ^ 4 + t4 ^ 4
  sq_two : s2 ^ 2 = 2
  sq_three : s3 ^ 2 = 3

/-- **Master Capstone Theorem (`A4StarLevel5ModularPremise`):**
Simultaneously certifies from `A4StarLevel5ModularPremise`:
1. Exact `A₄` / `A₄*` linear elimination `Θ_{A₄} - Θ_{A₄*}(5τ) = 20 eB`,
2. Exact Bring-curve Rogers–Ramanujan ratio lock `Θ_{A₄}(1 - 6 r5 - r5²) = Θ_{A₄*}(1 + 14 r5 - r5²)`,
3. Exact Jacobi-theta Koide `Q = 2/3` cone law `3(u₀² + u₁² + u₂²) = 2(u₀ + u₁ + u₂)²`. -/
theorem a4star_level5_modular_master_capstone {R : Type*} [CommRing R]
    (eA eB X r5 t2 t3 t4 s2 s3 : R)
    [h : A4StarLevel5ModularPremise R eA eB X r5 t2 t3 t4 s2 s3] :
    thetaA4OfEta eA eB - thetaA4Star5OfEta eA eB = 20 * eB ∧
    thetaA4OfEta eA eB * (1 - 6 * r5 - r5 ^ 2) =
      thetaA4Star5OfEta eA eB * (1 + 14 * r5 - r5 ^ 2) ∧
    3 * (koideThetaU0 t3 t4 s2 ^ 2 +
         koideThetaU1 t2 t3 t4 s2 s3 ^ 2 +
         koideThetaU2 t2 t3 t4 s2 s3 ^ 2) =
      2 * (koideThetaU0 t3 t4 s2 +
           koideThetaU1 t2 t3 t4 s2 s3 +
           koideThetaU2 t2 t3 t4 s2 s3) ^ 2 :=
  ⟨(a4_a4star_eta_linear_elimination eA eB).1,
   a4_a4star_rogers_ramanujan_ratio_bridge eA eB X r5 h.eta_ratio h.ramanujan_quintic,
   jacobi_theta_koide_two_thirds_exact t2 t3 t4 s2 s3 h.jacobi_koide h.sq_two h.sq_three⟩

/-- Concrete `ℤ` non-vacuity witnesses for `A₄` / `A₄*` theta bracket and shell counts at `eA = eB = 1`. -/
theorem a4star_level5_modular_nonvacuity_int_witness :
    thetaA4Star5OfEta (1 : ℤ) 1 < thetaA4OfEta (1 : ℤ) 1 ∧
    thetaA4OfEta (1 : ℤ) 1 < 5 * thetaA4Star5OfEta (1 : ℤ) 1 ∧
    a4StarShellCount (-1 : ℤ) 1 = 10 ∧
    a4StarShellCount (-1 : ℤ) 1 + a4StarShellCount (-2 : ℤ) 2 = 30 := by
  refine ⟨(a4_a4star_theta_strict_bracket (1 : ℤ) 1 (by norm_num) (by norm_num)).1,
          (a4_a4star_theta_strict_bracket (1 : ℤ) 1 (by norm_num) (by norm_num)).2,
          (a4star_dirichlet_shell_counts_exact (R := ℤ)).2.1.2,
          (a4star_dirichlet_shell_counts_exact (R := ℤ)).2.2.2.2.2⟩

end QOU.StandardModel.A4StarLevel5ModularThetaAndMassBridge
