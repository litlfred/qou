# F17 pre-registration: which ruled-but-underived principle, relaxed, removes the binding no-go?

Epic `qou-mfx2`, front F17. Owner, verbatim (2026-12-01 ~09:00Z): *"relax ruligns w/ no derivation, or say that
they can be..."*. Probe only: no paper change, no production change. Any relaxation goes to the owner as a card.
Written and committed BEFORE any number below the "Predictions" heading was computed by script.

## The no-go being attacked

Scored form S (owner 2026-12-01 ~09:00Z), cluster baseline (owner 2026-12-01 ~00:10Z):

    B(W) = Σ_{k≥1} w_k [ f(Π_Y x_k(Y)) − f(x_k(W)) ],   x_k = 1/R̂_k ∈ (0,1],   binds at k iff κ_k = x_W/Πx_Y < 1.

`WholeWordRatioBound.cluster_binding_le` uses f(x_W) ≥ 0 to cap B ≤ Σ_k w_k f(Π_Y x_k(Y)). Because the baseline
Π_Y x_k(Y) is a PRODUCT of numbers in (0,1], the cap FALLS with A (²H 0.0495, ⁴He 0.00209 tower units). The D-form
cap (`cluster_binding_le_D`) is flat in A, ≤ f(1) Σ_{k≥1} w_k = 2.505. In both, the mass is bounded on every word,
|M| ≤ f(1)[2]², independent of the strand number: the functional is intensive, while AME binding grows with A.

Structural reading (to be checked, not assumed): the cap needs (i) x_k ∈ (0,1] AND (ii) f bounded on that range. (i)
is Cauchy–Schwarz (R̂ ≥ 1, derived) PLUS the choice to feed f the inverse 1/R̂ rather than R̂ (the *orientation*;
def item 2 calls it forced via the disc of convergence; the 00:05Z P+ row records "the orientation (the sign of f
modulo θ) stays one CHOSEN item"). The product formula f(x) = h Σ_m ln(1 + x q^{−(2m+1)}) converges for every
x > 0, so f(R̂) is defined; for large R̂, f(R̂) ≈ (ln R̂)²/2 · (h/(2 ln q)), quadratic in the extensive coordinate
u = ln R̂. A quadratic in an additive coordinate produces cross terms u_i·u_j: pair-count-like, superextensive.

## Hypothesis H17 (primary)

Relax the orientation only, keep every other current ruling (S sign = stretch: binds iff κ < 1; cluster baseline;
P+ exclusion f; τ(P_k) weights; vacuum 0; fixed presentations; Q_β unit):

    M_O(W) = Σ_k w_k [ f(1) − f(R̂_k(W)) ]  (≤ 0, vacuum 0, like S),
    B_O(W) = Σ_{k≥1} w_k [ f(R̂_k(W)) − f(Π_Y R̂_k(Y)) ],   binds at k iff κ_k < 1 (same criterion as S).

## Secondary cells (diagnostic, reported in full)

- C0: current S (orientation 1/R̂, stretch) — control; must reproduce f3d_cluster_kappa_probe's B_cd to 6 digits.
- CD: current D (orientation 1/R̂, compression) — control.
- C*D: orientation R̂ with the compression sign, M = Σ w (f(R̂) − f(1)) ≥ 0, binds iff κ > 1 (masses ≥ 0, but
  conflicts with the stretch ruling). Reported because it is the one cell where the pairwise couplers T1/T2 bind.

## Couplers and data (fixed; no selection)

The three pre-registered whole-nucleus couplers already on main (f3d_cluster_kappa_probe.out.txt, F7 engine, 90 dps,
values printed to 15 significant digits): T1 (F10j(c) full twist), T2 (R33² chain), R33-chain. Nucleon R̂_k(p),
R̂_k(n) k ≤ 24; whole words k = 1 only (K = 1, the only colour computed for n = 9, 12); ²H pair words k ≤ 4
(truncation check). Arithmetic: mpmath, 90 dps, inputs parsed from decimal strings; no float64.

## Test (anti-fit)

Ratios ³H/²H, ³He/²H, ⁴He/²H of B (K = 1) against AME 3.81 / 3.47 / 12.72. PASS iff ²H binds and every ratio lies
within a factor 2 of AME. No parameter is tuned; no coupler, colour cut or sign is chosen after seeing numbers. AME is
a diagnostic for the ratios, never an input. The MeV values (Q_β = 0.78233 MeV) are shown, unscored.

## Predictions (by hand, quadratic asymptote f ≈ u²/2 with u = ln R̂, before running)

- H17 / R33-chain: binds all four (κ₁ < 1); B ≈ U δ + δ²/2, U = Σ ln R̂_Y, δ = −ln κ: ratios ≈ 19 / 19 / 35. FAIL
  (²H too weakly bound relative to the others). T1/T2: κ₁ > 1 for every nucleus, so they anti-bind. FAIL.
- C*D / T1: ≈ 3.7 / 2.5 / 4.5; T2: ≈ 2.9 / 1.9 / 4.4. ⁴He fails the factor-2 test (needs ≥ 6.36).
- Expected verdict: the orientation relaxation REMOVES the cap (B unbounded, grows faster than A), i.e. it breaks
  the no-go's logical step, but no pre-registered coupler passes the ratio test at K = 1.
