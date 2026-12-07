# M_tower F17: what relaxing each ruled-but-underived principle unlocks against the binding no-go

Owner, verbatim (2026-12-01 ~09:00Z): *"relax ruligns w/ no derivation, or say that they can be..."*; standing rule
(2026-11-30): *"earlier rulings subject to review if hard blocker on otherwise consistent"*. Probe and audit only.
**No paper or production change is made here.** Any relaxation goes to the owner as a card. Pre-registration:
[`f17_relaxation_register.md`](../../computations/probes/mtower/briefs/f17_relaxation_register.md) (committed
before the run). Probe: [`f17_orientation_relax_probe.py`](../../computations/probes/mtower/f17_orientation_relax_probe.py)
and its [`.out.txt`](../../computations/probes/mtower/f17_orientation_relax_probe.out.txt).

## The no-go, split into its two layers

Scored form S with the cluster baseline: B = Σ_{k≥1} w_k [f(Π_Y x_k(Y)) − f(x_k(W))], x_k = 1/R̂_k.

- **L1, the cap** ([`WholeWordRatioBound.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/WholeWordRatioBound.lean)).
  `cluster_binding_le` uses only w_k ≥ 0 and f(x_W) ≥ 0, giving B ≤ Σ w_k f(Π x_Y). The baseline is a product of
  numbers in (0,1], so the cap *falls* with A (²H 0.0495, ⁴He 0.00209 tower units). `cluster_binding_le_D` uses
  f(x_W) ≤ f(1), i.e. x_W ≤ 1, giving a cap flat in A, f(1) Σ_{k≥1} w_k = 2.505. Either way the functional is
  intensive, |M| ≤ f(1)[2]² on every word, while AME binding grows with A. In MeV this is the binding no-go.
- **L2, the coupler deficit.** Even where L1 is lifted, the ratios are set by the pattern of κ_k = x_W / Π x_Y of
  the coupler, and every derived coupler gives ⁴He/²H ≤ 6 (pair count): ρ caps near 6 (#10540); κ = ρ² for braid
  couplers in the paired fidelity (#10566); the spectral contact functional is sub-pairwise (#10565); bond-by-bond
  binding fixes the ratios 2 and 3 by construction (`AmeBindingNotPairwise`, F7 #10545). **The coupler is not one
  of the ten principles.**

## Table

"Breaks L1/L2" means the relaxed formula escapes that layer's proof step, not that it passes the ratio test.
Constraints checked: Markov invariance (M), bar covariance (B), finiteness (F), base ring (R).

| # | principle | used in which no-go step | weakest relaxation that breaks the step | what it unlocks | cost / constraints | breaks |
|---|---|---|---|---|---|---|
| 1 | **A1** per-level additivity | the shape Σ_k w_k(·): both Lean caps bound termwise (`Finset.sum_le_sum`) | a non-additive level combination (w_k-normalised, top block, max) | nothing: any non-negative combination of per-level values in [0, f(1)] keeps the termwise cap | loses the derived symmetric-run reading (F10k #10550). M, B, F, R unchanged | neither |
| 2 | **A3** one-row colour tower (choice part) | w_k ≥ 0 and Σ w_k = [2]² < ∞ (the tail and the D cap) | weights that grow with the strand number n (multi-row sectors) | only a strand-dependent weight lifts the cap. Any n-independent summable weight keeps it: F11 proved in Lean that finite masses force a finite measure | no derived n-dependent measure exists. The Markov traces of the central projectors sum to 1 per level, so multi-row does not obviously grow. F at risk | L1 only if n-dependent; not L2 |
| 3 | **extensivity** (the log: f = h ln E) | f bounded and increasing on (0,1] | replace f by the plain extensive coordinate u = −ln x | cap gone. But binding becomes Σ w ln κ⁻¹, which is pair-additive: ⁴He/²H ≈ 6 (ρ route, #10540) | loses P_f (B); R fine | L1 yes; L2 no (it *is* the pairwise failure) |
| 4 | **piece-locality** | not used in the cluster caps (k = 0 cancels). It forces vacuum 0 (`vacuum_forced_zero`) and, bond by bond, ratios 2 and 3 | allow M(unknot) ≠ 0 (form F) | F's k = 0 term (A−1)w₀f(1) is linear in A: ⁴He/²H 2.80 (F10j(c)) | breaks the connected-sum unit | neither |
| 5 | **cluster decomposition** | the product baseline f(Π x_Y), which makes the S cap fall with A | baseline Σ_Y M(Y) instead of M(⊗Y) | brings back the splay, ≤ 0 and linear in the piece count: ratios 1.70 / 1.87 / 2.49 (F3c #10548) | worse on every count | neither (worsens) |
| 6 | **P+** (exclusion slot) | f(0) = 0, f increasing, f(1) finite (`hb` in both lemmas) | bosonic f_B | f_B(1) = 1.5764 = 1.915 f(1), so the D cap doubles: ⁴He ≤ 3.75 MeV (Q_β) vs 28.30. κ is unchanged. With orientation R̂ (row 11) f_B has a pole at x = q₀ < R̂: undefined | violates P+ (`bosonic_factor_neg`) | neither |
| 7 | **Q_β unit** | only the MeV statement | any other unit | ratios are chart-free and untouched. Needed factor: S 17,302×, D 14.5× (Q_β) or 2.7× (E₀) | a CAL choice; no derivation either way | neither (absolute only) |
| 8 | **stretch sign** (S: binds iff κ < 1) | selects `cluster_binding_le` vs `_le_D`. Lean caps both signs | D (binds iff κ > 1) | the flat cap 2.505 allows ⁴He/²H = 12.72 only if B_D(²H) ≤ 0.197. T1 at K = 30: D ratios 0.29 / 0.25 / 0.06 (qou-5a9z) | reverses the 00:24Z ruling | L1 partly (ratio not excluded, MeV still excluded); not L2 |
| 9 | **fixed presentations** | the numerical values of x_k(Y), x_k(W) | conjugation averaging or minimal-strand words | moves κ by word-dependent factors. The cap holds in every presentation (Cauchy–Schwarz). For braid couplers κ = ρ² is a linear-trace (presentation-free) quantity (#10566) | M improves; the averaging is untested (F10m backup) | neither |
| 10 | **vacuum form** (S now; D, F backups) | the k = 0 term cancels in the cluster baseline for S and D | F | as row 4 | as row 4 | neither |
| 11 | **orientation / disc** (x = 1/R̂ ∈ (0,1]). Not on the owner's list: the def's item 2 calls it forced, the 00:05Z P+ row records it as CHOSEN | *both* caps: f ≤ f(1) needs x ≤ 1, and the falling product baseline needs x < 1 | feed f the fidelity R̂ ≥ 1. f's product converges for every x > 0, and f(R̂) ≈ h ln²R̂ / (4 ln q) | **cap removed.** f is quadratic in the extensive u = ln R̂, so it is superextensive (cross terms u_i u_j). Baseline f(Π R̂_Y) at k = 1: ²H 6.39, ⁴He 20.79 | F holds (w_k decays geometrically, f ~ k²). B: f(1/x) = −f(x) + Θ-term (F12e), so the orientation flip is the sign flip plus a non-negative Gaussian. R: leaves the formal disc (needs the product, not the series). Same M status as now | **L1 yes**; L2 no (below) |

## Ranked recommendation

1. **Orientation (row 11), tested first, because it is the only relaxation that removes L1 with every other ruling
   kept.** Result below: it removes the cap but fails the ratio test with every pre-registered coupler.
2. **Orientation × per-port functional (F9, #10576), the minimal pair.** This is the only pair that changes both
   the cap and the coupler sensitivity. F9's ports already give ⁴He/²H = 5.83 in S, the best seen. Under the stretch
   rule pairwise couplers lower the port resistance and anti-bind. The orientation flip changes the magnitudes, not
   that sign. Handed to F9, who owns the port functional.
3. **The coupler, not a principle.** L2 is untouched by every row. A derived genuinely many-body coupler (F9c's
   Brunnian couplers are the live candidate) is the blocker. This is not a ruling to relax.
4. Rows 1, 4, 5, 9 and 10 are not worth relaxing: none escapes either layer. Rows 6 and 7 move only the absolute
   scale, and not enough.

## The ratio test of the top candidate (pre-registered; anti-fit; K = 1 plus the qou-5a9z full sums)

H17 = orientation R̂ with the stretch sign kept: B = Σ_{k≥1} w_k [f(R̂_W) − f(Π R̂_Y)], binds iff κ < 1.
C\*D = orientation R̂ with the compression sign (= −B_str of qou-5a9z). C0 (the current S) reproduces
f3d_cluster_kappa_probe to every printed digit (²H R33-chain 0.0085828363; T1 −0.015114998).

| cell | coupler | K | ³H/²H | ³He/²H | ⁴He/²H | ²H, ⁴He (MeV, Q_β) | verdict |
|---|---|---|---|---|---|---|---|
| H17 | T1, T2 | 1 | — | — | — | — | FAIL: κ₁ > 1 for every nucleus, so all anti-bind |
| H17 | T1 | 30 | — | — | — | — | FAIL: κ_k > 1 at every colour (qou-5a9z B_str < 0) |
| H17 | R33-chain | 1 | 18.6 | 18.3 | 34.1 | 0.54, 18.5 | FAIL (prediction 19 / 19 / 35) |
| H17 | R33-chain (²H) | 4 | — | — | — | ²H −2.11 units | ²H anti-binds from K = 2 (κ₂ = 1.24 > 1) |
| C\*D | T1 | 1 | 3.61 | 2.45 | 4.40 | 0.69, 3.03 | FAIL: ⁴He (prediction 3.7 / 2.5 / 4.5) |
| C\*D | T2 | 1 | 2.87 | 1.89 | 4.30 | 0.69, 2.97 | FAIL: ⁴He (prediction 2.9 / 1.9 / 4.4) |
| C\*D | T1 | 30 | 2.34 | 1.06 | 2.44 | 27.3, 66.5 | FAIL: ³He, ⁴He; converged (last term < 1e-4) |
| C\*D | T2 | 8 | 2.63 | 1.33 | 3.09 | 26.8, 82.8 | FAIL: ³He, ⁴He; tail still ~2 % |
| AME | | | 3.81 | 3.47 | 12.72 | 2.22, 28.30 | PASS needs every ratio within 2× |

**Verdict.** The pre-registered prediction holds: relaxing the orientation **breaks the logical step of the no-go**
(the cap is gone, and C\*D now *over*-binds in MeV: ²H 12×, ⁴He 2.4×), **but it does not remove the binding
blocker.** The ratios stay at or below 3 because the κ pattern of T1, T2 and R33-chain is near pairwise and
sub-extensive. Under the stretch sign that the owner ruled, no pre-registered coupler binds at the full colour sum.
Note that qou-5a9z had already evaluated H17 as B_str ("test both charts", owner 00:24Z). F17 places it in the
relaxation table and adds the K = 1 cells, the R33-chain and the C\*D sign.

**No single relaxation and no pair of the ten (plus the orientation) removes the no-go.** L1 is removable by the
orientation (row 11) or by n-dependent extensivity (F9's ports, row 2/3). L2 is coupler-side. So the honest
statement for the paper (F9f's remark) is: *every listed principle is adopted and relaxable; relaxing any one of
them, or the orientation, does not by itself yield nuclear binding ratios; the remaining blocker is the absence
of a derived many-body coupler.*

## Proposed card (owner; via the lead)

**Relax a ruling to fix binding?** F17 tested every ruled-but-underived principle against the no-go. Only the
orientation (feeding f the fidelity R̂ instead of 1/R̂) removes the energy cap. Even then, ⁴He/²H ≤ 3.1 against
12.72 for every derived coupler, so the blocker is the coupler, not a ruling.
- **Keep all rulings; record F17 as a negative (Recommended).** Pro: nothing that would help is lost. Con: none.
- **Relax the orientation as a backup and test it with F9's ports.** Pro: this is the only pair that changes both
  layers. Con: it also flips the sign (C\*D) against the stretch ruling.
- **Relax the stretch sign (C\*D).** Pro: T1 and T2 bind. Con: the ratios still fail, and the stretch ruling is
  reversed.
