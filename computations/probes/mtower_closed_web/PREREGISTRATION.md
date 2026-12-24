# Preregistration: colour-fidelity tower on the whole cluster word (2026-12-04)

Owner card 2026-12-04 16:48Z, "Run it, preregistered" (replace bond premise P). Owner, 16:48Z:
*"bad assumption -- P: binding is a sum of one bond piece per added nucleon. lots of knot operators can
cause a binding.. depending for examplk eon shell saturation/magic shell etc. different knot topology.
see knot convolution opereatior and qILP"*. Thread "Test the nuclear binding conjectures".

Written before any run of `closed_web_probe.py`.

## Why P fails, in the corpus's own terms

`QOU.Observations.KnotConvolutionOperator.act_comp`: a knot acts on the Peter–Weyl block `k` by its
coloured-Jones scalar, and a connected sum composes, so scalars multiply. Premise P evaluates the tower
on separate bond pieces and adds; that is the tower of a **connected sum** of pieces. A bound nucleus
whose link is prime (not a connected sum) has no reason to be additive.

## Step 1 (this probe): drop the factorisation, keep the ruled words

- Whole cluster word (gg cell G): `W_A = WG + Σ_{i=1}^{A-1} [bond(i−1) + shifted(WG, i)]` on `A + 2`
  strands, the same words production uses, concatenated instead of evaluated piece by piece.
- `B_A = A·M(WG) − M(W_A)`, with `M` the production functional (`τ(P_k) = [k+1]/[2]^k`, `f = −Li₂^q(−x)`,
  vacuum 0, normalised Markov state). Under P this would be `(A−1)·b`.
- Chart-free tests: `B₃/B₂` against AME 3.81, `B₄/B₂` against 12.72. No unit enters.

Predictions:
- The whole-word ratios differ from `2` and `3` (non-additivity is real).
- But `W_A` is still a chain (a tree of bonds, β₁ = 0), so the ratios stay near the additive values:
  `B₃/B₂ ∈ [1.5, 2.5]`, `B₄/B₂ ∈ [2, 4.5]`. Reaching 12.7 needs loops (step 2).

## Step 2 (not run here): topology from the q-ILP

Which link the bound nucleus is (shell saturation, closed K₄ web for ⁴He) should be chosen by the q-ILP
partition function (PR #11348), not by hand. Step 2 needs a corpus closed-web word for K_A; none is
built yet.

## Rule

Nothing is wired. Conditional only if a later step lands on the same error scale with no choice made
against the data.

## Step 2 addendum (written before any step-2 run, 2026-12-04)

Coordinator 17:12Z, on the owner's pointer to the knot convolution operator and the q-ILP: build the
closed web (loops, β₁ > 0) and let the q-ILP choose the topology. Probe `closed_web_qilp_probe.py`.

### State space (fixed before the run)

- Nucleon cells as in step 1: `shifted(WG, i)` on strands `{i, i+1, i+2}`, `n = A + 2` strands.
- Bond graph `G` = the path `0–1–…–(A−1)` plus any subset of the non-path edges of `K_A`
  (A = 3: 2 states; A = 4: 8 states). Port budget deg ≤ 3 holds for every state (proved count 3).
- Bond on pair `(i, j)`, `i < j`, = the bond braid on the strand triple `(i, j, j+1)`:
  `(a_{j,i} · a_{j+1,j}⁻¹)³` with `a_{t,s} = (σ_{t−1}…σ_{s+1}) σ_s (σ_{t−1}…σ_{s+1})⁻¹` the
  Birman–Ko–Lee band generator. For `j = i+1` this is exactly `bond(i)`, so the path state is the step-1
  word letter for letter. Non-path bonds are appended after the path word in lexicographic order.
- Cost(s) = crossing count (word length). q-ILP: `Z_A(q) = Σ_s q^{−cost(s)}`, weight 1 (PR 11348 convention).

### Readings

- R1 (ruling A, crystal limit): the ground state is the q-ILP minimum, the fewest crossings. 
- R2 (energy principle): the ground state is the admissible state with the largest `B_A = A·M(WG) − M(W_s)`.
- R3 (probe B, labelled): Z(q₀)-average of `B_A` over the states.
- Also reported: the saturated webs K₃, K₄ themselves.

### Predictions

1. R1 picks the path at every A (cost grows with each bond), so R1 reproduces step 1: B₃/B₂ 2.59, B₄/B₂ 4.26.
2. Loops add binding: `B_A(K_A) > B_A(path)` at A = 3 and A = 4.
3. Windows for the saturated webs: `B₃/B₂(K₃) ∈ [2.6, 4.5]`, `B₄/B₂(K₄) ∈ [4.5, 9]`. Reaching AME 12.72 at
   A = 4 is predicted NOT to happen at K = 6.
4. R3 sits between the path and the saturated web, nearer the path (q₀^{−12} ≈ 0.29 per extra bond).

### Rule

Chart-free ratios only, no unit, no fit. Nothing wired. The windows are not used to choose a reading:
all three readings are reported whatever lands nearer AME.
