# B2 colour k=2: stabilisation weight of the cabled Markov trace (P3)

Scope (a) positive check, nothing wired, no Lean class added. Preregistration committed before any compute: `computations/probes/colour_k2_stabilisation_weight/PREREGISTRATION.md`. Partner split with the bond-angle thread (P1, P2 are theirs).

## Literature
Wenzl 1987 (Hecke reps, projectors), Aiston–Morton (idempotents of Hecke algebras, coloured Jones), Turaev cabling and the ribbon-category fact that the partial quantum trace of the braiding on V⊗V is the twist θ_V on V. Corpus: `ColourWeightFromTrace.lean` (`tr_sym_conventionD`: tr P = [k+1]/[2]^k = τ_k) and `OcneanuExpectationHecke.lean`. Not re-proved here.

## Setup
Young seminormal irreps of H_N(q) (σ eigenvalues q, −1/q; braid relation checked exactly), Ocneanu weights y_λ = Π_boxes [N+c]/[hook] / [N]^n with u = q^N free, z = u(q−q⁻¹)/(u−u⁻¹) (so [N]z = q^N). Sanity: tr(1)=1, tr(xσ_n) = z·tr(x) exactly. Colour projector P = (σ+q⁻¹)/[2], cable(σ_i) = σ_{2i}σ_{2i−1}σ_{2i+1}σ_{2i}. Normalised tr_2(β) = tr(cable(β)P^{⊗n})/tr(P)^n. Exact Fractions at q = 2 and 3/2; u = q² (N = 2) and a generic rational u = 5/3.

## Result (28 runs, β ∈ B_n for n = 1, 2, 3, stabilised to 8 strands)
- P3a holds: the ratio tr_2(βσ_n^{±1})/tr_2(β) is independent of β in every run.
- P3b holds: the positive ratio equals the preregistered z_2 = z² q² / τ_2 (at generic u: θ_2/dim_q Sym², θ_2 = u²q², dim_q = [N][N+1]/[2]). At N=2, q=2: 256/21 = q⁶/[3]. At N=2, q=3/2: 6561/2128.
- P3c, with a correction to the preregistered wording: the negative ratio is a β-independent scalar, but it is **not** z_2⁻¹. It equals θ_2⁻¹/dim_q Sym² (N=2: q⁻⁶/[3], 1/336 at q=2), the cabled analogue of σ⁻¹ = σ − (q−q⁻¹). So "z_k^{±1}" in the B2 preregistration should read z_k^{+} and z_k^{−} = z_k^{+}/θ_k², not z_k and 1/z_k. The negative value was a Reading in the preregistration and matched.

## Derivation reading
z_k = θ_k/dim_q(Sym^k) = z^k q^{k(k−1)}/τ_k: k single-strand weights, k(k−1) internal self-crossings of the cable, divided by the projector weight τ_k. Verified only for k=2, n ≤ 3, at four (q,u) points; generic q is covered by the exact rational points, not by a symbolic proof. Arbitrary k needs the Lean statement; a conditional class on the cabled tower would take the two stabilisation scalars as hypotheses, not conclusions, and is not added here.

## Consequence for B2
Markov-II holds for the k=2 cabled tower with scalars z_2^{±} (no residual), once P1/P2 (bond-angle thread) hold. This matches the k=1 pattern, so no new obstruction to colour k ≥ 2 appears at this level.

## Addendum: symbolic proof, general n and general N
Preregistered route: `computations/probes/colour_k2_stabilisation_weight/PREREGISTRATION_PROOF.md`. Lean: `folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/CableStabilisationWeight.lean`, lean-direct exit 0 against the restored oleans (`scripts/lean-verify.sh`, `-DautoImplicit=false`), no `sorry`, no `native_decide`; axioms `propext`, `Classical.choice`, `Quot.sound` only (subagent run, re-verified by exit 0 here). Import cone not rebuilt with `-B`, so the check is against the restored snapshot.
- `tr_cable_stabilisation`: tr(Z·(b a c b)·(c+q⁻¹)) = z² q² (q+q⁻¹) tr Z, Z = y(a+q⁻¹), for any Markov trace tower with BraidedTower, any z, any level m. Dividing by [2]² and the projector weight gives z_2⁺ = z² q²/τ₂, so the exact-rational check is now a theorem, not a sample.
- `tr_cable_stabilisation_inv`: same with the inverse generators, scalar zinv² q⁻² (q+q⁻¹), via the swapped trace g↔ginv, q↔q⁻¹.
It is unconditional (hypotheses are the tower relations, no conjecture class), so no Conditional row is created. Scope: the identity holds for the cabled block with a single projector at each end; Markov-I and the cabled braid relations are the bond-angle thread's P1/P2.
