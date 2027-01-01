import BraidKnotOctonion.TorusKnotColouredJones.RossoJones
import MathlibExt.KashaevJones.KashaevInvariant
import QOU.Transcendental.MassTheory.CrewPartialTheta.KashaevGrowth

/-!
# The Kashaev invariants of a torus knot

Let `1 < s < t` be coprime and let `b` be the braid `(σ_0 ⋯ σ_{n-1})^m` with `{n + 1, m} = {s, t}`, whose closure is the torus knot
`T(s,t)`. Kashaev's invariant `K_N` of `b` is the scalar by which his enhanced Yang-Baxter operator of dimension `N` acts on the first
strand, at `r = e^{πi/(2N)}`. By the theorem of Murakami and Murakami it is the coloured Jones polynomial at `q = r^4 = e^{2πi/N}`, by the
formula of Rosso-Jones and Morton that value is a sum of `2N` powers of `q`, and its size is given by a finite sum over
`0 ≤ k < 2st` (`kashaev_expansion`, `kashaev_growth`).

In the statement `N = d + 1`.

Archimedean step: T2 torus_knot_kashaev

-- Ref: [kashaev-tirkkonen2014] R. M. Kashaev, O. Tirkkonen, *Proof of the volume conjecture for torus knots*.
-/

set_option autoImplicit false

open Complex Filter Topology MathlibExt.TorusJones MathlibExt.KashaevJones
open QOU.Mass.QuantumSl2.Alg QOU.MassTheory.CrewPartialTheta
open scoped Real

namespace QOU.BraidsAndKnots

/-- **The volume conjecture for torus knots, with the leading term.** Let `K_N` be the value at `q = e^{2πi/N}` of the `N`-dimensional
coloured Jones polynomial of the closed braid of the torus knot `T(s,t)`.
1. `K_N` is Kashaev's invariant.
2. `e^{2πi c/N} K_N = R_N + √(2st) N^{3/2} e^{-3πi/4} F_N`, where `R_N → 1`, `F_N` is the finite sum `flatSum s t N` and
   `c = (st - s - t)²/(4st) - (s-1)(t-1)/2`.
3. For some `C` and all large `N`, `1/2 ≤ |K_N| ≤ C N^{3/2}`.
4. `(2π/N) log |K_N| → 0`.

Cited result: kashaev-tirkkonen2014 -/
theorem torus_knot_kashaev {s t : ℕ} (h : Good s t) {n m : ℕ} (hs : n + 1 = s ∧ m = t ∨ n + 1 = t ∧ m = s) {r : ℕ → ℂˣ}
    (hr : ∀ d, (r d : ℂ) = exp (π * I / (2 * (d + 1 : ℕ)))) {K : ℕ → ℂ}
    (hK : ∀ d, K d = colouredJones (d + 1) (r d) ⟨n, torusBraid n m⟩) :
    (∀ d, ∃ (_ : Invertible ((d + 1 : ℕ) : ℂ)) (hc : (Polynomial.cyclotomic (4 * (d + 1)) ℂ).IsRoot (r d : ℂ)),
      (kashaevEnh hc).openInv n (torusBraid n m) = K d • 1) ∧
    (∃ R : ℕ → ℂ, Tendsto R atTop (𝓝 1) ∧ ∀ d : ℕ, exp (2 * π * I / (d + 1 : ℕ) * ((preExp s t 0 : ℚ) : ℂ)) * K d =
      R d + Real.sqrt (2 * s * t) * (((d + 1 : ℕ) : ℝ) ^ (3 / 2 : ℝ) : ℝ) * exp (-(3 * π / 4) * I) * flatSum s t (d + 1)) ∧
    (∃ C : ℝ, ∀ᶠ d : ℕ in atTop, 1 / 2 ≤ ‖K d‖ ∧ ‖K d‖ ≤ C * ((d + 1 : ℕ) : ℝ) ^ (3 / 2 : ℝ)) ∧
    Tendsto (fun d : ℕ => 2 * π / (d + 1 : ℕ) * Real.log ‖K d‖) atTop (𝓝 0) := by
  have h1 : ∀ d, K d = lev (r d ^ 4) (torusJones s t (d + 1)) := fun d => by rw [hK, colouredJones_torus h d n m hs]
  have hz : ∀ d, ((r d ^ 4 : ℂˣ) : ℂ) = exp (2 * π * I / (d + 1 : ℕ)) := fun d => by
    rw [Units.val_pow_eq_pow_val, hr, ← exp_nat_mul]
    have : ((d + 1 : ℕ) : ℂ) ≠ 0 := by exact_mod_cast d.succ_ne_zero
    congr 1; field_simp; push_cast; ring
  have hz' : ∀ N, 0 < N → ((r (N - 1) ^ 4 : ℂˣ) : ℂ) = exp (2 * π * I / N) := fun N hN => by
    rw [hz, Nat.sub_add_cancel hN]
  have hs' := tendsto_add_atTop_nat 1
  obtain ⟨R, hR, hE⟩ := kashaev_expansion h
  obtain ⟨⟨C, hC⟩, hlog⟩ := kashaev_growth h (z := fun N => r (N - 1) ^ 4) hz'
  refine ⟨fun d => ?_, ⟨fun d => R (d + 1), hR.comp hs', fun d => ?_⟩, ⟨C, ?_⟩, ?_⟩
  · have h2 : ((d + 1 : ℕ) : ℂ) ≠ 0 := by exact_mod_cast d.succ_ne_zero
    have h3 : IsPrimitiveRoot (r d : ℂ) (4 * (d + 1)) := by
      have := isPrimitiveRoot_exp (4 * (d + 1)) (by positivity)
      rwa [show (2 * π * I / (4 * (d + 1) : ℕ) : ℂ) = π * I / (2 * (d + 1 : ℕ)) by push_cast at h2 ⊢; field_simp; norm_num, ← hr] at this
    refine ⟨invertibleOfNonzero h2, h3.isRoot_cyclotomic (by positivity), ?_⟩
    rw [kashaevEnh_openInv, hK]
  · rw [h1]; exact hE (d + 1) d.succ_pos _ (hz d)
  · filter_upwards [hs'.eventually hC] with d hd
    rw [h1]; exact hd
  · refine (hlog.comp hs').congr fun d => ?_
    rw [h1]; rfl

end QOU.BraidsAndKnots
