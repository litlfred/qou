# Pre-registration I: deriving the exchange strength κ without the target

Written 2026-12-03 **before** `kappa_derivation_probe.py` was written or run. Owner: "Then the
derivation" (after merging #10999, which left κ free in the provisional definition P2b).

## What has to be derived

P2b adds an exchange term to the isovector magnetic operator only. To close `μ_p/μ_n` the
needed shift at the proton pin is `ΔG_M = 0.05223·G = 0.08805` (FINDINGS §15:
κ_req·⟨E⟩ = 0.750093 × 0.117387). A derivation must give this shift **without using it**.

## Provisional premises (labelled, owner may overrule)

- **Π1, why the magnetic channel only.** The vector current is conserved, so a crossing
  interaction forces an exchange current through the continuity equation (the Siegert /
  minimal-substitution argument). The axial current has no such conservation law, so it gets
  no forced term. This is the standard physics reason; in QOU it is a premise, not a theorem.
- **Π2, which interaction and how strong.** The crossing interaction is the crossing itself:
  each chiral crossing `X = Ř_i ⊗ Ř_i` acts on the current as `X M X⁻¹ = e^{L} M e^{−L}`,
  `L = log X`. By Baker–Campbell–Hausdorff,
  `X M X⁻¹ = M + [L, M] + ½[L, [L, M]] + …`. The second-order term has coefficient exactly
  ½ and strength exactly one crossing, so it fixes κ: **no free number is chosen**.
  The exchange current is `E_L = Σ_gens ½[L, [L, M_V]]`.

## Ambiguity, called out (not chosen against the target)

`Ř` has eigenvalue `−1/q`, so `log Ř` needs a branch: `−ln q + iπε` with `ε = ±1`. Both
branches are reported. The physical shift must be real; the imaginary part is reported.

## Computation (proton pin Q_50_DIGIT_STR; 50 digits; and q = 1)

1. `⟨p|[L, M_V]|p⟩` (first order; expected 0 by test F's pattern) for each branch.
2. `⟨p|E_L|p⟩` for each branch, chiral crossings. Mirror crossings reported too.
3. The all-orders shift `⟨p|Σ_gens (X M_V X⁻¹ − M_V)|p⟩` (branch-free), reported.

Predictions, made now:

1. At q = 1 the real part of `⟨E_L⟩` is not zero (the iπ branch survives at q = 1, unlike
   P2b's E), so this route also predicts a shift for the undeformed nucleon. That would be a
   problem for the route, since classical SU(6) gives the ratio −3/2 with no such term.
2. `Re⟨E_L⟩` at q₀ is **not** within 1 % of 0.08805. (Expected negative.)
3. Whatever the value, `g_A` is untouched (premise Π1).

No measured value enters a proof. 0.08805 is used only to report the miss.
