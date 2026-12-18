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
z_k = θ_k/dim_q(Sym^k) = z^k q^{k(k−1)}/τ_k: k single-strand weights, k(k−1) internal self-crossings of the cable, divided by the projector weight τ_k. Exact-rational checks: k=2 (n ≤ 3) and k=3 (n ≤ 2, 9 strands, `probe_k.py 3`, 12 + 12 runs, all exactly equal to the preregistered prediction at q=2, N=2 and generic u). The k=2 identity is also a Lean theorem (addendum below). k ≥ 3 is verified numerically only; no Lean statement yet. No conditional class is needed or added.

## Consequence for B2
Markov-II holds for the k=2 cabled tower with scalars z_2^{±} (no residual), once P1/P2 (bond-angle thread) hold. This matches the k=1 pattern, so no new obstruction to colour k ≥ 2 appears at this level.

## Addendum: symbolic proof, general n and general N
Preregistered route: `computations/probes/colour_k2_stabilisation_weight/PREREGISTRATION_PROOF.md`. Lean: `folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/CableStabilisationWeight.lean`, lean-direct exit 0 against the restored oleans (`scripts/lean-verify.sh`, `-DautoImplicit=false`), no `sorry`, no `native_decide`; axioms `propext`, `Classical.choice`, `Quot.sound` only (subagent run, re-verified by exit 0 here). Import cone not rebuilt with `-B`, so the check is against the restored snapshot.
- `tr_cable_stabilisation`: tr(Z·(b a c b)·(c+q⁻¹)) = z² q² (q+q⁻¹) tr Z, Z = y(a+q⁻¹), for any Markov trace tower with BraidedTower, any z, any level m. Dividing by [2]² and the projector weight gives z_2⁺ = z² q²/τ₂, so the exact-rational check is now a theorem, not a sample.
- `tr_cable_stabilisation_inv`: same with the inverse generators, scalar zinv² q⁻² (q+q⁻¹), via the swapped trace g↔ginv, q↔q⁻¹.
It is unconditional (hypotheses are the tower relations, no conjecture class), so no Conditional row is created. Scope: the identity holds for the cabled block with a single projector at each end; Markov-I and the cabled braid relations are the bond-angle thread's P1/P2.

## Addendum 2: what is in the Lean and what is narrative
Lean (`tr_cable_stabilisation`, `tr_cable_stabilisation_inv`) proves the traced identities with unnormalised S = g + q⁻¹: tr(Z·C·S_c) = z² q² (q+q⁻¹)·tr Z and, with zinv the Markov parameter of the inverse generator (zinv = z − (q−q⁻¹) in a tower where both exist), tr(Z·C⁻¹·S_c) = zinv² q⁻² (q+q⁻¹)·tr Z. The step to z_2^± is narrative, not in the Lean: divide by [2]² (each projector is S/[2]) and by the projector weight τ₂ = tr P, giving z_2⁺ = z² q²/τ₂ and z_2⁻ = zinv² q⁻²/τ₂. Checked numerically (the exact-rational runs above), not formalised. The Lean was compiled `lean`-direct against the restored olean snapshot, not a rebuilt import cone; the merge steward should rerun it on a rebuilt cone.

## Addendum 3: k = 3
Preregistered in `PREREGISTRATION_K3.md` before the run. P = Sym₃/[3]!, cable block of 9 crossings, β ∈ B_n for n = 1, 2. At q=2, N=2: z_3⁺ = 32768/85 = q¹²/[4] = θ_3/dim_q Sym³, z_3⁻ = 1/43520; generic u likewise (6328125/10166 and 295245/41639936). All 12 runs equal the prediction exactly and are β-independent. tr P = [4]/[2]³ = 17/25 at N=2 confirms the projector normalisation.

## Addendum 4: k=3 in Lean (positive sign)
`folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/CableStabilisationWeightK3.lean`: lean-direct exit 0 (re-run here with `scripts/lean-verify.sh`), no sorry, no native_decide, axioms `propext`, `Classical.choice`, `Quot.sound` only (subagent `#print axioms`; negative controls q⁶→q⁵ and dropping the +1 of [3] both fail to compile). Theorem `tr_cable3_stabilisation`: tr(y·S_A·C·S_B) = z³ q⁶ [2][3] tr(y·S_A), y ∈ H(m+2), S = symm3 (= S₂·F₂, absorbs both generators as q, S² = [3]!·S), C = (g3g2g1)(g4g3g2)(g5g4g3), naturality C·S_B = S_A·C proved. Matches the numerical constant z³q⁶[3]!/ (normalised z_3⁺ = z³q⁶/τ₃).
Not proved: the negative-sign analogue (needs the 9-letter braid identity between the ascending and descending forms and a `ginv` Braid5), the argument that the descending word equals the probe's word as a braid (argued, not formalised), and general k. Compiled against the restored olean snapshot, not a rebuilt cone; the merge steward should rerun it on a rebuilt cone.

## Addendum 5: k=3 negative sign in Lean
`CableStabilisationWeightK3Neg.lean`: theorem `tr_cable3_stabilisation_inv` for the literal inverse word C⁻¹ = (g3⁻¹g4⁻¹g5⁻¹)(g2⁻¹g3⁻¹g4⁻¹)(g1⁻¹g2⁻¹g3⁻¹) with `ginv`: tr(y·S_A·C⁻¹·S_B) = zinv³ q⁻⁶ [2][3] tr(y·S_A). The 9-letter identity `cable3_rev_eq` (ascending = descending form) is proved from commutations and braid relations only. lean-direct exit 0 (parent oleans built with `lean -o` in a scratch root, since the cache snapshot lacks them), no sorry, no native_decide, no axiom declarations. Not yet run on a rebuilt import cone; the merge steward should rerun K3 and K3Neg there. Still open: general k, and a formal link between the Lean cable word and the probe's `cable_word_k` (argued, not formalised). Addenda 3 and 4 flagged these; the k=2-only statement at the top of this report is superseded by Addenda 3 to 5.
