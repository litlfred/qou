# With ordinary spin, the helium-4/deuteron ratio is 3 + 3V₀₁/V₁₀ (bean qou-djv9)

Date 2026-12-27. Follow-on to `docs/audits/2026-12-26-bond-to-energy.md`, item 4 ("ordinary spin, independent of isospin"). Scope (a).
Nothing wired. **This is not a blind preregistration:** I worked out the ratio by hand before writing anything down, so treat it as
a derivation with an evaluation, not a scored prediction.

## Literature
Wigner 1937 (SU(4) supermultiplets). Blatt and Weisskopf, *Theoretical Nuclear Physics* (1952), ch. III: with spin- and
isospin-dependent exchange forces, helium-4's six pairs split three and three between the triplet-even and singlet-even
channels. So the result below is standard. What is new is applying it to the corpus's channel-split weights. Neither source
is held in the library; both are cited from the standard literature.

## Result
1. **Counting (Lean `QOU/Nuclear/SpinIsospinPairRatio.lean`, no sorry).** Helium-4 has A = 4, S = T = 0, shape (1,1,1,1) and
   content sum −6, so Σs = Σt = 0 and Σst = −6. The channel projectors (1+s)(1−t)/4 and (1−s)(1+t)/4 then each count three pairs.
   With a deuteron of one (1,0) pair, `B₄ − 6B₂ = 3(V₀₁ − V₁₀)` (`he4_minus_six_deuteron`). So
   **B₄/B₂ = 3 + 3V₀₁/V₁₀**.
2. **What this answers.** With isospin alone (`ratio_forced`, PR 20274) the ratio is exactly 2. Ordinary spin frees it, but
   only through V₀₁/V₁₀. The ratio is at most 6 whenever the like channel is no stronger than the deuteron channel.
3. **The corpus weights.** Unpolarised channel means (w_like = V₀₁, w_pn = (3V₁₀ + V₀₁)/4) with b_pair, b_like of the
   derived-Wigner arms give V₁₀ = 2.4392 MeV and V₀₁ = 1.7955 MeV, so V₀₁/V₁₀ = 0.736 and **B₄/B₂ = 5.21**.
   AME2020 gives 28.2957/2.2246 = **12.72**. Within pair counting that would need V₀₁/V₁₀ = 3.24: a like channel three times
   stronger than the deuteron's. That is the wrong order, since the dineutron and diproton are unbound.
   (B₄ from the pairs, 12.70 MeV, happens to be close to the ratio 12.72. They are different quantities, and the nearness
   means nothing.)

## Reading
Item 4 is answered in form. Spin escapes `ratio_forced`, but no pair-counting rule with V₀₁ ≤ V₁₀ reaches the measured
ratio on the first two nuclei. Up to A = 4 every pair touches, so item 1 ("which pairs count") cannot help there either.
The standard resolution, kinetic energy, is the large cancellation that leaves the deuteron weakly bound. Pair counting
leaves it out, so the gap points to a kinetic or state term (item 3, "the state of the nucleus"), not a pair rule.
Scope (a): this bounds pair-counting energies with these channels. It does not exclude a non-pair term.
