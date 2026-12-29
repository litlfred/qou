# Preregistration: the unbonded-contact weight and the N44 shares as trace weights (2026-12-19)

Bean `qou-h1e0`. Builds on PR 15917 (z_D Wenzl weights: `[n−2k+1]_q/[2]_q^n` on the two-row shape
`(n−k, k)`, 0 on shapes with three or more rows) and PR 15928 (lead 10: an unbonded contact weighs
`1/[2]²` of a bond). Written and committed **before** any computation below is run.

## Literature read first
- Turaev–Viro (Topology 31, 1992): edge weight `d_j = [2j+1]_q`, tetrahedron weight a q-6j symbol;
  admissibility `j₁+j₂+j₃ ∈ ℤ` on every triangle.
- Kirillov–Reshetikhin (1989): q-6j closed form; quantum dimension `d_j`.
- Jones (1983), Wenzl (1988): Markov trace at the index point, `τ(f) = [2]^{-2}` for the Jones
  projection `f = e/[2]`; Wenzl weights of the two-row shapes.
- Corpus: `2026-12-07-tf-arc-factor.md` (Turaev–Viro does not give per-cell factors; link-locality
  is a Conditional class `EdgeLinkLocal`), `2026-12-18-bonded-octahedron-edge-label.md` (a bond is
  label `j = 0`), `2026-12-05-octahedral-turaev-viro-weight.md` (no label `j ≥ 1` is derived),
  N44 row of `intro-named-choices.md` (`s₀ = z₂`, `s₄ = τ(e) = 1/[2]`, `T·O = q⁻¹` for the
  tetrahedral and octahedral per-cell factors; the split `κ = T/O` is the chosen number).

## Test T1 (rewrite, no choice of j)
Claim: the lead-10 weight `1/[2]²` is the z_D Wenzl weight of the singlet shape `(1,1)` at `n = 2`,
equivalently `d₀/d_{1/2}²`, the Turaev–Viro probability of label `j = 0` in a pair of strands with
no bond; the label is the channel the cup–cap projects onto, not a choice. On the same `n = 2` trace,
`τ(σ) = z₂ = s₀`, `τ(e) = 1/[2] = s₄`, `τ(e/[2]) = 1/[2]²`, and the two label weights sum to 1.
Prediction: all of this holds as ring identities (Lean, generic commutative ring, no division).

## Test T2 (can the N44 split κ = T/O be a trace weight?)
Structural window (no measured value): `q·T·O = 1`, `0 < T, O < 1` (strict monotonicity
`s_{(1,0)}, s_{(0,1)} < s₀`), `q > 1` ⇒ `q⁻² < κ < q²`.
- T2a: the lead-10 reading "a tetrahedral wedge carries an apex contact, an octahedral wedge does
  not", `κ = 1/[2]²`. Prediction: **excluded for every q > 1** (Lean), because `[2]² > q²`.
- T2b: finite class K = all ratios `y_λ/y_μ` of z_D Wenzl weights on two-row shapes with
  `1 ≤ |λ|, |μ| ≤ 4` (four nucleons per wedge, as in lead 10), together with the ratios among
  `τ(1), τ(σ), τ(σ⁻¹), τ(e), τ(e/[2])` at `n = 2`. Evaluate at the proton pin `q₀` (70 dps, mpmath)
  and report every member inside the window. Prediction: only `κ ≡ 1` (equal factors, i.e.
  link-locality) lies inside at `q₀`; the nearest non-trivial members lie outside. A survivor other
  than 1 would be reported as a candidate, not adopted.

## Bars and what is not done
- No binding energy, AME value or error is computed or used. No spin `j` is chosen by error.
- Pass for T1: Lean sorry-free. Pass for T2a: Lean sorry-free. T2b is a report.
- Not done: a Turaev–Viro cell amplitude with mixed bonded/unbonded labels; the energy reading
  of a trace weight stays a premise. Nothing is wired.

## Addendum T3 (preregistered 2026-12-19, before computing, after T1–T2b were reported)

Question: can the two N44 cell factors themselves, not only their ratio, be trace weights?

- Class: the same set K of ratios as T2b (z_D Wenzl weights on two-row shapes with at most 4
  strands, and the n = 2 traces τ(1), τ(σ), τ(σ⁻¹), τ(e), τ(e/[2])), taken as rational functions
  of q.
- Admissible pair: (T, O) in K × K with `q·T·O ≡ 1` identically in q, and `0 < T < 1`, `0 < O < 1`
  for every q > 1 (checked exactly by real roots, as in T2b).
- Structural fact stated in advance: link-locality `T = O` forces `T² = 1/q`, and no rational
  function of q squares to `1/q`. So the pair `T = O` is not in any class of rational trace weights.
- Prediction: the admissible set is NOT a single pair. Either it is empty (rational trace weights
  cannot realise N44 at all) or it has at least two members (trace weights do not select the
  factors). A single admissible pair would be a positive result and would fix κ.
- No binding energy, AME value or error is used; no spin j is chosen by matching anything.

## Addendum T4 (preregistered 2026-12-19, before computing, after T3 was reported)

Question: once trace weights may carry a power of q as a coefficient (as N44's own balanced share
`s₁₁ = τ(q·e) = q/[2]` does), do they single out the N44 cell factors?

- Class K′: `q^k · r` with `r` in the T2b/T3 class K (75 ratios) and `k ∈ {−2, −1, 0, 1, 2}`.
- Admissible pair: (T, O) in K′ × K′ with `q·T·O ≡ 1`, and `0 < T, O < 1` for every q > 1 (exact
  real roots, as before).
- Stated in advance: `T = O` is still impossible (it needs `T² = 1/q`, not a rational function), so
  link-locality is not in K′.
- Prediction: more than one admissible pair, so trace weights with coefficients still do not
  select the split. A single admissible pair (up to swapping T and O) would be a positive result.
- If pairs exist, report each pair's split κ = T/O and whether it lies in the T2 window (it must,
  since T, O < 1 implies the window). No binding energy, AME value or error is used.

## Addendum T5 (preregistered 2026-12-19, before computing, after T4 was reported)

Question: does the classical limit `q → 1` decide which factor of the T4 pair
`{[2]²/[4], [4]/(q[2]²)}` belongs to the tetrahedron?

- Compute `1 − T` and `1 − O` exactly as rational functions and their order of vanishing at `q = 1`.
- Classical premise to test (not adopted): each cell type lowers the share already at first order in
  `q − 1`, with positive weights (for example weights proportional to the dihedral angles
  `arccos(1/3)` and `π − arccos(1/3)`, both positive).
- Prediction: one factor of the pair is `1 − O((q−1)²)` and the other `1 − O(q−1)`. Then the
  classical premise is incompatible with the pair in BOTH orientations, so the limit does not decide
  the orientation; it only says that, under this pair, one cell type is invisible at first order.
- No binding energy, AME value or error is used.

## Addendum T6 (preregistered 2026-12-27, before computing, after T5 was reported)

Question: does bar invariance decide which factor of the T4 pair `{[2]²/[4], [4]/(q[2]²)}` is the
tetrahedron's?

- Premise, from the literature and not derived here: every local weight of the Turaev–Viro state
  sum in its symmetric normalisation (edge weight `(−1)^{2j}[2j+1]`, the symmetric quantum 6j
  symbol of Kirillov–Reshetikhin, and the vertex weight) is a signed ratio of products of quantum
  integers `[n]`. Each `[n]` is fixed by the bar involution `q ↦ q⁻¹`, so every such weight, and
  every product of them, is fixed too. Braiding eigenvalues (`q`, `−q⁻¹`) and ribbon twists are not
  fixed; they enter Reshetikhin–Turaev but cancel out of Turaev–Viro.
- Test: compute `bar(T) − T` and `bar(O) − O` exactly for both members of the pair.
- Prediction: `[2]²/[4]` is bar-invariant and `[4]/(q[2]²)` is not: its bar image is
  `q[4]/[2]² = q²·([4]/(q[2]²))`. So only `[2]²/[4]` can be a Turaev–Viro weight, and if the
  tetrahedron's factor is a Turaev–Viro weight it is `[2]²/[4]`. The other factor is then
  `q⁻¹` times the bar-invariant `[4]/[2]²`, which is a braiding-type factor, not a TV weight.
- What this does not settle: whether the tetrahedron's factor must be a TV weight at all (open item
  2), and the energy reading (open item 3). If the prediction holds, the orientation becomes
  conditional on that premise rather than open.
- Also checked: whether either member equals a symmetric quantum 6j symbol with spins ≤ 3/2. This
  is reported, not used to orient.
- No binding energy, AME value or error is used.

## Addendum T7 (2026-12-27, written before computing)

Question: does [2]^2/[4] arise as a standard SU(2)_q link-invariant ratio, so that it has a place inside a Turaev–Viro / Reshetikhin–Turaev state sum?

Candidate (literature: Kirillov–Reshetikhin 1989; Turaev 1994 ch. II; TV = |RT|^2, Turaev–Walker): the modular S-matrix of SU(2)_q has S_{jk} proportional to [(2j+1)(2k+1)], so the unknot is S_{0,1/2}/S_{00} = [2] and the spin-1/2 Hopf link is S_{1/2,1/2}/S_{00} = [4].

Predictions:
- P7a: [2]^2/[4] = S_{0,1/2}^2/(S_{00} S_{1/2,1/2}) = <unknot>^2/<Hopf> exactly, as rational functions of q. This is the inverse of the normalised spin-1/2 linking factor.
- P7b: the partner [4]/(q[2]^2) is q^{-1} times the inverse ratio, so it carries one unbalanced framing-type factor q^{-1}. A full twist on a spin-1/2 strand gives theta_{1/2} = q^{3/2}, not q^{-1}, so P7b predicts no framing factor explains it. That would leave the partner outside RT/TV weights, consistent with T6.
- P7c (kill test): if P7a fails, the S-matrix reading is dead. If it holds, the result is an identification only. It does not explain why N44's tetrahedron should carry a Hopf-link normalisation. The bean stays open.
