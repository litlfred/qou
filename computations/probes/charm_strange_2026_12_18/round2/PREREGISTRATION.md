# Round 2 preregistration (written before any evaluation; Dec 18 2026)

Corpus: read-only clone /home/user/qou @ 4794cec50 (paths below relative to folio/quantum-observable-universe/).
Rules: common-brief.md. No empirical value enters any derivation. Ordering tests (u<d, c>s, t>b) are the same
qualitative kill criterion KC5 used in route 2 / route 3 and are applied symbolically for all q > 1.
Weight convention: primary w₊ = q⁻¹, w₋ = q (as route 2); the alternative is reported, never chosen by outcome.
Notation: r_k = M(k,+)/M(k,−); h_jk = r_k / r_j.

## A. Second generation structure with fixed coefficient (classification only, NO evaluation)
Criterion (from route-3 T2): a corpus object helps only if it supplies ALL of
 (i) a generation vector/operator b not parallel to the existing one,
 (ii) a weight vector c' not parallel to (w₊, w₋),
 (iii) the relative coefficient λ between the two pieces, fixed by a corpus file:line.
Missing (iii) or missing the pairing of a specific (i) with a specific (ii) = KC1 (free choice) → kill.
Reduces to diag(q^{2T3 f(k)}) = route 1 → discard. Objects to classify: Bring S4/S5 projectors and S3 democratic /
Cabibbo block (BringGenerationSplitAndCKMTexture.lean), Prym zero modes and Λ¹F⊕Λ²F* hypercharges
(BringPrymRiemannRochGenerations.lean), 4⊗4̄ = 1⊕15 (BringThreeGenerationsAndTauSatellite.lean), T_3R / SU(2)_R
content, weak/colour gauge traces, N5 stabilisation signs, jet-level (s = t−2) data, connector volumes.

## B. Electron word (exact sympy, symbolic q)
Rule under test = route-2 C2: "up word = down word with its stabilising letter's sign reversed"; μ = σ0⁴σ1⁻¹,
τ = σ0⁶σ1⁻¹ fixed. Electron inputs, each evaluated for h12, h23, r_k, ordering:
 E1 σ0σ1σ0 with the middle letter as stabilising letter (N5: e ~ σ0²σ1). PRIMARY (this is the corpus word + N5).
 E1' σ0σ1σ0 flipping the first or the last letter instead (sensitivity: which letter is "stabilising" in Δ).
 E2 σ0²σ1 (N5 conjugate) — must equal E1.
 E3 σ0²σ1⁻¹ (uniform ladder ℓ₁; not named as the electron in the corpus) — sensitivity only.
 E4 trefoil σ0³ ∈ B2, E5 Hopf σ0² ∈ B2: no stabilising letter → rule undefined; reported, not evaluated.
Also: F-check: with the Markov-normalised (link-invariant, framing-free) trace, C2 must give h ≡ 1.

## C. μ vs τ beyond the core
List corpus data distinguishing μ and τ beyond σ0^{2g}. Evaluate under the C2 rule only the τ words with a
stabilising letter: K5 = σ0⁶σ1⁻¹, K7 = σ0⁵σ1σ0. Legacy C0 = σ0²σ1⁻¹σ0σ1⁻¹ (two σ1⁻¹ letters) → undefined.
Prove: if r_k takes one of two values set by a binary label, the pattern r₁<1<r₂, r₃>1 forces h23 = 1.

## D. Lemma: over an ordered comm ring, positive rank-1 3×2 array ⇒ sign(M(k,+)−M(k,−)) independent of k;
flip ⇒ a strictly signed nonzero minor ⇒ not a single rank-one piece. Paper proof + Lean draft (Mathlib only).

## E. Data block (run once, last)
Only for a NEW candidate that is fully corpus-fixed and passes KC5 for all q>1. Tolerance and observables
exactly as route 2 §6 (q₀ = 1.10997858275; |ln(pred/obs)| ≤ ln 1.25 on h12, h23, u/d, c/s, t/b; values from
Xing–Zhang–Zhou 1112.3112 as in route 2, flagged unverified). If no new candidate survives, the block prints
the route-2 C2 numbers unchanged for reference and states that nothing new was compared.
