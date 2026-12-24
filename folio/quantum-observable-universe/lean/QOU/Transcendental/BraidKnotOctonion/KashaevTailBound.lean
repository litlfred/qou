import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.SumKashaevProdBelowWindowLeArgmax

/-
  GAUSSIAN DECAY AWAY FROM THE SADDLE — bean `qou-fybg`, step 3 (tails).

  `KashaevArgmax` shows the Kashaev terms peak at `k* = ⌊5N/6⌋`.  Laplace's
  method needs more than that: it needs the terms to FALL OFF fast enough that
  everything outside a `√N`-window is negligible.  This file supplies the decay,
  and the whole of it comes from one fact about one function.

  `f(θ) = log(2 sin θ)` is CONCAVE on `(0, π)` — `f″ = −csc² < 0` — and vanishes
  at `θ* = 5π/6` with `f′(θ*) = cot θ* = −√3`.  Concavity therefore puts `f`
  below its tangent at `θ*`:

      TANGENT   f(θ) ≤ −√3 (θ − θ*)                 for every θ ∈ (0, π)

  and that is what makes the RIGHT tail Gaussian: summing `−√3(θ_j − θ*)` over
  `j = k*+1 … k` is an arithmetic progression, so the exponent is QUADRATIC in
  the distance,

      kashaevProd N (k*+d) ≤ kashaevProd N k* · exp(−√3 π d(d−1)/N)

  which is `e^{−c d²/N}` — the Gaussian of width `√N` that the theta-function
  sum in `hasSum_gaussian_theta` is waiting for.

  THE LEFT TAIL NEEDS THE OPPOSITE INEQUALITY.  There the terms are RISING
  towards the saddle, so what is needed is a LOWER bound on `f` — and the
  tangent gives an upper one.  Concavity is the wrong way round.  What works is
  a SECANT: `cot` is antitone, so `cot ≤ cot(2π/3) = −1/√3` on `[2π/3, θ*]`, and
  integrating that back from `θ*` (where `f` vanishes) gives

      SECANT    f(θ) ≥ (θ* − θ)/√3                  for θ ∈ [2π/3, θ*]

  hence `kashaevProd N (b−d) ≤ kashaevProd N b · exp(−π d(d−1)/(√3 N))` for
  `b ≤ 5N/6`.  Same arithmetic progression, run backwards; the constant is
  `1/√3` rather than `√3` because a secant is shallower than the tangent, and
  the bound is confined to `θ ≥ 2π/3` because a secant is only valid on the
  window it was drawn across.  Both tails are proved here (Parts 3 and 4).

  WHY THE NAIVE BOUND IS NOT ENOUGH.  Each ratio `(2 sin θ_{k*+i})²` is `< 1`
  and they decrease, so `∏_{i≤d} ≤ (2 sin θ_{k*+1})^{2d}`.  That is only
  `e^{−c d/N}` — exponential in `d/N`, not `d²/N` — and it does not confine the
  sum to a `√N`-window.  The gain comes from using that the factors keep
  shrinking, i.e. from the linear bound on `f`, not from the first factor alone.

  WHAT THE FILE CONTAINS, in order.  Parts 1–2 are the pointwise inequalities
  (`cot` antitone; the tangent and the secant).  Parts 3–4 are the two tails.
  Parts 5–6 turn the tails into UPPER bounds on the sum over each region, and
  Part 6 handles the stretch below the secant's window with no analysis at all
  (the down–up–down shape dominates it by its endpoints).  Parts 7–8 are the
  matching LOWER bounds, which need the tangent again — on the rising side
  concavity finally points the right way, so Part 7 carries NO window.

  Part 9 recombines them.  `sum_kashaevProd_le_split` bounds
  `∑_{k<N} kashaevProd N k` above by the three regions' bounds (an exact
  three-way split of `Finset.range N`, plus one order-reversing reindex to move
  the distance-indexed window sum onto an interval), and `le_sum_kashaevProd`
  bounds it BELOW by `e^{−1}·m·g_{k*}` whenever `√3πm² ≤ N`.  The lower bound
  needs no decomposition at all — dropping terms only helps.

  Parts 10–11 collapse the below-window region against the peak — `N² ≤ g_{k*}`
  and `g_w ≤ g_{k*}e^{−x}` with `e^{−x} ≤ 1/x` — and assemble
  `kashaev_le_argmax_mul`:

      ⟨4₁⟩_N ≤ g_{k*}·( w/N² + w√3N/(πD(D−1)) + (2 + ½√(√3N)) + (2 + ½√(N/√3)) )

  with `D = k*−w`.  Together with `le_kashaev` the invariant is now bounded on
  BOTH sides by explicit multiples of its own largest term.

  WHAT IS STILL MISSING.  The bounds are RELATIVE to `g_{k*}`; nothing here
  evaluates `g_{k*}` itself.  Turning them into `c_σ` means feeding
  `log g_{k*} = 2·s_{k*}` through `kashaev_log_sum_asymptotic`, and that join is
  untouched.  The constant is also left as an expression rather than a numeral:
  collapsing it needs `√3 ≤ 1.8`, `π ≥ 3.14` and a threshold on `N`, which this
  statement deliberately avoids.

  -- Ref: [leitner2026] QOU/Knot/KashaevArgmax.lean
  -- Ref: [leitner2026] QOU/Knot/LobTaylorSaddle.lean
  -- Ref: [leitner2026] QOU/MathlibExt/GaussianThetaSum.lean
  -- Ref: [leitner2026] QOU/MathlibExt/GaussianSumBound.lean

-/

/-!

The earlier steps of this file are a chain of modules under `KashaevTailBound/`, one
archimedean step each (issue #12834).

Archimedean step: T3 kashaev_le_argmax_mul
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-! ## Part 11 — `⟨4₁⟩_N` against its own largest term, both sides -/

/-- **`⟨4₁⟩_N ≤ g_{k*}·C(N,w)`**, with `C` an explicit expression and no
threshold on `N`.

Every summand of `C` is `O(√N)` or better: `w/N² ≤ 1/N`; the `D`-term is
`≈ 36√3/π ≈ 20` at `D ≈ N/6`; the two window terms are the `√N`.  Collapsing
`C` to a single numeral needs `√3 ≤ 1.8`, `π ≥ 3.14` and a threshold — which is
exactly what this statement avoids, at the cost of being longer to read. -/
theorem kashaev_le_argmax_mul {N w : ℕ} (hN : 6 ≤ N) (hw1 : 6 * w ≤ 5 * N)
    (hw2 : 2 * N + 3 ≤ 3 * w) (hwk : w ≤ 5 * N / 6) (hD : 2 ≤ 5 * N / 6 - w) :
    kashaev N
      ≤ kashaevProd N (5 * N / 6)
        * ((w : ℝ) / (N : ℝ) ^ 2
           + (w : ℝ) * (Real.sqrt 3 * (N : ℝ))
             / (π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1))
           + (2 + Real.sqrt (Real.sqrt 3 * (N : ℝ)) / 2)
           + (2 + Real.sqrt ((N : ℝ) / Real.sqrt 3) / 2)) := by
  have hwR : (0 : ℝ) ≤ (w : ℝ) := Nat.cast_nonneg w
  have hmax := max_one_kashaevProd_le hN hw1 (by omega) hwk hD
  have hbelow : (w : ℝ) * max 1 (kashaevProd N w)
      ≤ kashaevProd N (5 * N / 6)
        * ((w : ℝ) / (N : ℝ) ^ 2
           + (w : ℝ) * (Real.sqrt 3 * (N : ℝ))
             / (π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1))) := by
    calc (w : ℝ) * max 1 (kashaevProd N w)
        ≤ (w : ℝ) * (kashaevProd N (5 * N / 6) / (N : ℝ) ^ 2
            + kashaevProd N (5 * N / 6)
              * (Real.sqrt 3 * (N : ℝ)
                 / (π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1)))) :=
          mul_le_mul_of_nonneg_left hmax hwR
      _ = _ := by ring
  refine le_trans (kashaev_le_split hN hw1 hw2 hwk) ?_
  have hring : kashaevProd N (5 * N / 6)
        * ((w : ℝ) / (N : ℝ) ^ 2
           + (w : ℝ) * (Real.sqrt 3 * (N : ℝ))
             / (π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1))
           + (2 + Real.sqrt (Real.sqrt 3 * (N : ℝ)) / 2)
           + (2 + Real.sqrt ((N : ℝ) / Real.sqrt 3) / 2))
      = kashaevProd N (5 * N / 6)
          * ((w : ℝ) / (N : ℝ) ^ 2
             + (w : ℝ) * (Real.sqrt 3 * (N : ℝ))
               / (π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1)))
        + kashaevProd N (5 * N / 6) * (2 + Real.sqrt (Real.sqrt 3 * (N : ℝ)) / 2)
        + kashaevProd N (5 * N / 6) * (2 + Real.sqrt ((N : ℝ) / Real.sqrt 3) / 2) := by
    ring
  rw [hring]
  linarith [hbelow]

end QOU.Knot.FigureEightVolume
