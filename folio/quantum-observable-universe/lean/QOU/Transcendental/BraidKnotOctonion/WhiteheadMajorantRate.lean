import QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate.TendstoLogWhiteheadLinkMajorantVol

/-
# Whitehead-link majorant rate — brick W6 (bean qou-oiv6)

The `b = 1` Whitehead link's Kashaev sum carries Fresnel phases (vdV Lemma 1
at `4a−c+d = −1`), so `WhiteheadLinkScaffold.lean` splits the volume limit
into (i) the sorry-free triangle bound `‖J_N‖ ≤ whiteheadLinkMajorant N`,
(ii) the `VdVWhiteheadLemma4` conditional class (phases cost at most `N^p` —
the open Gaussian/erfc analytic input), and (iii) a derived conditional
squeeze needing the MAJORANT volume rate as input.  This file supplies that
missing input, sorry-free:

    (2π/N) · log (whiteheadLinkMajorant N)  →  4·Cl₂(π/2) = 4G,

which upgrades the Whitehead-link volume limit to *conditional only on the
named Lemma-4 class* (`whiteheadLink_volume_of_lemma4` below).

## The 2D continuum max, without compactness

The majorant is the phase-free double sum `Σ_n (2n+1) Σ_k S_{n,k}`, whose
per-term scaled log converges to the van der Veen 2-variable functional (in
clausen coordinates `u = 2πn/N`, `v = 2πk/N`)

    g(u,v) = clausen u + 2·clausen v − 2·clausen(u+v)

on the triangle `{u,v ≥ 0, u+v ≤ 2π}` — vdV's `f(x,y) = Λ(x)+2Λ(y)−2Λ(x+y)`
with max `4Λ(π/4)` at `(π/2, π/4)` (arXiv:math/0611181, proof of Lemma 2).
Rather than a 2-variable compactness/critical-point analysis, the max
`g ≤ 4·clausen(π/2)` decomposes into 1D monotone-split bricks in the style
of `WhiteheadSaddleClausen`:

* `u ≤ π` — the sibling brick `clausen_diff_le_shift` (shift `s = u`)
  freezes out `v`, leaving `ψ(u) = clausen u + 4·clausen(π − u/2)`, which is
  monotone up to its endpoint value `ψ(π) = 4·clausen(π/2)` (the derivative
  is `log(2cos(u/4)) − log(2sin(u/4)) ≥ 0`).
* `u ≥ π` — the antisymmetry `clausen(2π−x) = −clausen x` reflects the
  region onto `2·clausen v + 2·clausen(c−v) − clausen c` with
  `c = 2π−u ≤ π`; the symmetric-pair bound
  `clausen v + clausen(c−v) ≤ 2·clausen(c/2)` and the monotone
  `ρ(c) = 4·clausen(c/2) − clausen c ≤ ρ(π) = 4·clausen(π/2)` finish.

The two regions agree at the seam `u = π`, where the saddle
`(u,v) = (π, π/2)` attains the value exactly.

## Grid assembly

The generic W4b deviation brick `abs_log_whiteheadTerm_deviation` (its `M`
slot is a free variable, not tied to `N = 2M+1`) puts every interior grid
term within `10·masterErr N` of `g(2πn/N, 2πk/N)` — with NO grid-shift
slack, since `θ_n + θ_k = θ_{n+k}` exactly.  Upper envelope: at most `2N³`
terms below the continuum max; lower envelope: the single grid term at
`(⌊N/2⌋, ⌊N/4⌋) → (π, π/2)`.  Boundary rows `n = 0` (terms `= 1`) and
`k = 0` (`log S_{n,0} = s_n`) are handled directly.

Numeric confirmation of the target: anchor A3 of
`computations/whitehead_vdv_lemma1.py` (W-link fit `3.66520` vs
`4G = 3.66386`, err `1.3e-3` — the `b=1` row).
-/

/-
**CROSS-REFERENCE (2026-08-19) — a second Whitehead-link VC program exists.**

`QOU/Knot/WhiteheadVolumeConjecture.lean` + `QOU/Knot/WhiteheadSaddleClausen.lean`
(beans `qou-t2sc` / `qou-dw20` / `qou-1gkf`) attack the same theorem from the
OPPOSITE end, by van der Veen's Lemma-1 POSITIVE-sum route:

* they have the MAGNITUDE — `whitehead_vc_innerSum_half` (sorry-free): the
  inner sum `Σ_k S_{n,k}` at the slice `n = ⌊N/2⌋` has scaled log `→ 4G`;
* this program has the PHASES — the majorant bound, its `4G` limit, and the
  residue isolated as `VdVWhiteheadLemma4` (no instance anywhere: open).

The gap between the two ends is non-cancellation of the phased outer sum
`Σ_n (2n+1)·χ_{N,n}^{-1}·(Σ_k S_{n,k})` — which is exactly Lemma 4. The two are
COMPLEMENTARY, not redundant. Coordinate before extending either.

Note their `whitehead_volume_conjecture` is not the VC for `J_N(W)`: it assumes
`hk : kashaev N = whiteheadInnerSum N ((N-1)/2)`, so it concerns the inner sum
at one slice. Their docstring says so; the name alone does not.
Audit: `docs/audits/2026-08-19-volume-conjecture-work-overlap-sweep.md`.
-/

/-!

The earlier steps of this file are a chain of modules under `WhiteheadMajorantRate/`, one
archimedean step each (issue #12834).

Archimedean step: T2 whiteheadLink_volume_of_lemma4
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **The Whitehead-link volume limit, conditional ONLY on vdV Lemma 4.**
    With the majorant rate discharged sorry-free (W6), the scaffold's
    conditional squeeze needs nothing but the named `VdVWhiteheadLemma4`
    class: `(2π/N)·log ‖J_N(W)‖ → 4·Cl₂(π/2) = 4G = Vol(L5a1)`.  The
    Gaussian/erfc non-cancellation is now the SOLE open input on the
    `b = 1` front. -/
theorem whiteheadLink_volume_of_lemma4 [VdVWhiteheadLemma4] :
    Filter.Tendsto
      (fun N : ℕ => (2 * π / N) * Real.log ‖whiteheadLinkKashaev N‖)
      Filter.atTop (nhds (ClausenFunctionMathlibFiller.Vol_Borromean / 2)) :=
  tendsto_log_norm_whiteheadLinkKashaev_of_majorant
    tendsto_log_whiteheadLinkMajorant_vol

end QOU.Knot.FigureEightVolume
