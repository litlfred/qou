---
# qou-n93b
$schema: bean/1.0.0
title: 'Local Hamiltonian: is tr_M a sum of local projector terms that reproduces the per-generator volumes?'
status: completed
type: task
priority: normal
tags:
    - graph-theory
created_at: 2026-11-29T22:54:38Z
updated_at: 2026-11-29T23:49:48Z
parent: qou-tpzf
---

Owner card 2026-11-29 22:50Z ("b+c lite, then d"). Follow-on from qou-g2ph. The physics reading is speculative [S] and stays out of proofs.

**Question.** The selection LP and the mass formula use the linear cost tr_M(x). Is there a local Hamiltonian H = Σ_e h_e (a sum of local projectors, one per crossing slot or hinge, e.g. TL idempotents e_i or the Wedderburn projectors of H_2 at each slot) such that tr_M(H x) reproduces the per-generator volumes V̂_i that feed the tower formula (prop:mass-endomorphism-tower), for Z = 1–118? If so, "tr_M is the energy" is replaced by "the energy is the expectation of a sum of local terms", which is the [S] bridge qou-g2ph left open.

**Known state of the inputs (read 22:58Z).**
- pyhecke `atom.atom_per_generator_volumes` uses hard-coded H_3 Wedderburn weights at every A, which is a known bug (docs/audits/2026-05-25-h3-vs-h3a-legacy-bug-audit.md, bean qou-2tuv). No weight scheme is known-good: normalized_plancherel sits at the Φ_q pole, and jones_wenzl weights do not sum to 1.
- The canonical H_{3A} route (computations/mass_at_3A_proper.py) runs over p(3A) partitions and fails for 3A ≳ 35, so Z = 1–118 cannot use it.
- So "reproduce the V̂_i for Z = 1–118" has no trustworthy target past light nuclei. The first step is to fix a target.

**Plan.**
1. Pick the target: light nuclei A ≤ 11 (3A ≤ 33) on the canonical H_{3A} route, where it runs.
2. Candidate local terms: h_i = Wedderburn projectors of the slot-i H_2 (two per slot), and TL e_i. Fit nothing: the test is whether V̂_i is an exact linear image of the local expectations, with coefficients fixed by the algebra.
3. Report where it matches and where it fails, and why.

**Done when.** Either an exact identity V̂_i = Σ c_k tr_M(h_k x) with algebra-fixed c_k on the light nuclei, or a counterexample with the reason.

## Progress 23:10Z: the linear layer is local (#10472 merged); the tower layer is not linear
- **Lean (LocalSlotProjectors.lean, sorry-free).** With s² = (q − q⁻¹)s + 1: P₊ = (s + q⁻¹)/(q + q⁻¹) and P₋ = (q − s)/(q + q⁻¹) are orthogonal idempotents summing to 1, and a s + b = (aq + b)P₊ + (b − a q⁻¹)P₋. So any trace of a slot word is the expectation of the local operator h_i = λ₊P₊ + λ₋P₋, with λ± the word's eigenvalues (not fitted).
- **At q₀.** τ(P₊) = 0.7527 = w_[3] + w_[2,1] and τ(P₋) = 0.2473 = w_[2,1]. So V̂_i = 0.7527 λ₊ + 0.2473 λ₋ for every slot.
- **Answer to the bean question, structural part.** The per-generator volumes V̂_i = tr_M(W_i) are exactly local one-slot expectations [L]. The tower mass 𝔪 = |Π V̂_i| + Σ Φ_q(|V̂_i|) + z² Σ_{|i−j|=1} Φ_q(|V̂_i V̂_j|) is nonlinear in them. So the mass is a sum of one-slot and nearest-neighbour terms in the local expectations, but it is not ⟨Σ h_e⟩ for any fixed H. "The energy is the expectation of a local Hamiltonian" is false at the tower layer and true at the linear layer.
- **Not done.** No Z = 1–118 comparison. The volume target is untrustworthy past light nuclei (qou-2tuv pole; H_{3A} fails for 3A ≳ 35), and the structural answer does not need it.
- **Possible next (owner's call).** (i) Ask whether Φ_q(|V̂|) is itself ⟨f(h_i)⟩ for a spectral function f: true if the word's two eigenvalues are both inside the cap, since then f(h_i) = f(λ₊)P₊ + f(λ₋)P₋. That needs Φ_q(⟨h⟩) vs ⟨Φ_q(h)⟩, which differ by Jensen. (ii) Stop here.

## Progress 23:25Z: A and B (light part) done (#10477, #10478 merged)
- **Lean #10477 OneLoopDefect.lean.** τ(s₀s₁s₀) − z³ = z(1 + hz − z²), zero iff z = q or z = −q⁻¹. A word that revisits a strand is not the product of its slot traces. A word using each strand once in increasing order factors exactly (Markov rule).
- **A, Jensen test (jensen_tower_gap.py, Z = 1–118, most bound isotope, production clip 0.98 q).**
  - 35,057 of 86,966 slot eigenvalues and 14,531 of 43,483 slot volumes are past the Φ_q pole: exactly one slot per nucleon.
  - Relative gap Σ⟨Φ(h_i)⟩ / Σ Φ(|V̂_i|) − 1 is 0.09 at Z = 1, 0.26 at Z = 2, and settles at 0.44–0.46 from Z ≈ 8.
  - Both sums are set by the clipped pole slots (≈ 2.67e7 each), so the tower's one-slot term is a function of the clip, not of the algebra. The tower is not a local spectral expectation, and the reason is the qou-2tuv pole.
- **B, light part (nucleon_loop_residual.py).** Exact tr_M of the alternating nucleon block vs the product of its two slot volumes: proton 0.62933 vs 1.14576 (ratio 0.549), neutron 0.47513 vs 0.98774 (ratio 0.481).
  - The product equals the grouped-order trace recorded in atom_braid_word_3A (1.145759692457). So per-generator volumes are blind to the alternating Borromean ordering of the qou-hu1f ruling: they compute the grouped word.
  - Bridge slots factor exactly, so every deviation of tr_M(x_A) from ∏ V̂_i sits inside the nucleons, at about a factor 0.55 (p) and 0.48 (n) per nucleon.
- **Not done.** Normalized ⟨H⟩ = tr_M(Hx)/tr_M(x) on the global H_{3A} states for A ≤ 11. The existing H_{3A} trace (markov_trace_3A) is the deprecated Plancherel form, and the canonical tr_M_word cannot expand 3A-strand atom words, so this needs a new evaluator.
- **Findings worth an owner decision.** (1) The tower's per-generator volumes cannot see the Borromean ordering inside a nucleon. (2) One slot per nucleon is always past the Φ_q pole, so that slot's tower contribution is the clip value.

## Progress 23:45Z: dictionary in Lean (#10479) and exact O(A) evaluator (#10481), both merged
- **Owner chose B (build the H_3A evaluator first), 23:20Z.**
- **Lean #10479 RewritingDictionary.lean**, one theorem per row, standard axioms only:
  - far_slide: far commutation is disjoint support.
  - pow_normal_form and pow_proj: sⁿ = qⁿP₊ + (−q⁻¹)ⁿP₋.
  - chain_trace and chain_factors: the Markov peel on increasing chains.
  - braid_overlap_defect.
  - corner_hinge_count: 3F = 2·interior + boundary.
  - cut_trace and paired_cut_trace: τ(YX) = τ(Y)τ(X) and τ(X′Y′YX) = τ(Y′Y)τ(XX′). These assume that the conditional expectation is scalar on the upper generator range, which is not proved in Lean.
- **The atom word is nearest-neighbour.** Nucleon k uses σ₃ₖ and σ₃ₖ₊₁, and one interface letter σ₃ₖ₊₂ follows it. Backsteps go back by at most 1 and stay inside a block. The word splits at every piece boundary, so the transfer matrices are 1×1.
- **Evaluator #10481 (exact_atom_trace.py).**
  - tr(x) and tr(x†x) are products over pieces. Each ⟨P₋,ᵢ⟩ comes from a window of at most 4 strands.
  - It agrees with direct H₆ computation to 0 for both traces and to 5e-41 for ⟨P₋⟩, and it runs to Z = 118 in under a minute.
- **Table for A ≤ 12, atom minus free, per nucleon.**
  - The linear Σ⟨P₋⟩ is between −0.027 and +0.004, with no ⁴He spike. Its Spearman correlation with reference B/A is +0.34.
  - ln tr(x†x) is between −0.026 and +0.044, with an odd–even pattern and no ⁴He spike. Spearman +0.25.
  - The clipped tower binding is about 1e7 per nucleon and grows with A. It is set by z²Φ_q(|V̂_pole·V̂_j|), whose clipped value is reached whenever the partner slot has V̂ = 1, as it does at the free interfaces. Its Spearman of +0.75 follows A, not the algebra.
- **Slot values.** Every ⟨P₋⟩ lies in [0.191, 0.312]. On ⁸Be, the bridge between the two α blocks is 0.247295, which is the empty-slot value τ(P₋) = 0.247298 to five digits.
- **Chain no-go, Lean #10482 ChainTraceProduct.lean (merged, standard axioms).** These theorems iterate the cut lemma:
  - chain_trace_prod: τ(x) = ∏ τ(aᵢ).
  - chain_paired_prod: τ(x⋆x) = ∏ τ(aᵢ⋆aᵢ).
  - chain_ratio: chains that differ only on S have ratio ∏_S.
  So the exact binding of a chain word is a sum of one-piece terms, and on these words it cannot single out ⁴He. A card is open on the next step; the recommended option is D, the Lean no-go and then a probe of a closed α word.

## Progress 23:55Z: owner chose D (B, then C); C done (#10483 merged)
- **Closed α probe (closed_alpha_probe.py), A ≤ 4.** The production word is unchanged. A non-adjacent bond is the production bond letter conjugated by a band word.
- **Checks.** Traces use the two-row (TL) factorization, δ = 2.0109. That factorization agrees with the exact Ocneanu trace for n = 3–6 to 7e-18, and with the factorized ⁴He chain to 3e-15.
- **Result: ln tr(x†x), atom minus free, per nucleon.**
  - ⁴He: chain 0.011, ring 0.042, complete 0.053. With the closing bonds placed first, complete is 0.081.
  - ³He: chain 0.044, ring and complete 0.080, closing bonds first 0.083.
  - So closing the bonds does not single out ⁴He, and the value depends on where the closing bonds are placed, which is a free choice the model would have to fix.
- **What the probe can't reach.** A ≥ 5 is out of range for the dense two-row probe: n = 18 needs representations of dimension 4862.

## Progress 23:50Z: owner asked to Lean-prove all assertions; #10484 merged
- **AtomWordCutTrace.lean**, standard axioms only. On any braided Markov tower the cut hypothesis is no longer needed, because the disjoint-block law disjointBlock_of_braided is already proved from the Hecke relations. The file proves:
  - paired_cut;
  - chain_tr and chain_paired_tr, at increasing cut levels;
  - slot_window and slot_window_ratio: τ(x′Px) = τ(Y′Y)·τ(W′PW)·τ(XX′), assuming P commutes with Y;
  - pp_bond_norm (1 + hz) and nn_bond_norm (1 − h(z − h));
  - averaged_letter: the pn letter is u·g + v·g⁻¹ with u + v = 1, and its trace is z − hv. With v = ½ − δ/4 that trace is 0.508, not 0. This corrects a pasted claim that the pn letter is traceless.
- **Still numerical only.** The two-row TL weight formula w_k = [n−2k+1]_t/δⁿ used by closed_alpha_probe.py; it is checked to 7e-18 for n = 3–6. The commutation P·Y = Y·P (far commutation) is taken as a hypothesis.
- **Owner, 23:42Z.** The owner forwarded advice to hold off on any model change, such as spin labels or α blocks. The open card recommends A: record and close.

## Correction 2026-11-29 23:58Z (#10485 merged): the paper's tower uses Li₂^q, not Φ_q
- prop:mass-endomorphism-tower, and the default term="tower_term" of mass_from_tower_safe, use T(x) = −Li₂^q(−x). The 0.98 clip belongs to the historical Φ_q form (term="phi_q") only.
- The earlier entries here ("the clip sets the tower binding", and the Jensen test's "clip sets the sums") are about the historical Φ_q form. They are not about the paper's tower.
- On the Li₂^q tower, the binding (free minus atom) per nucleon on A ≤ 12 is finite and uses no clip. It runs from 0.75 (²H) to 4.65 (¹²C) and grows with A through the all-pairs cross sum. ³H (1.28) is above ³He (1.09), which is the mirror order. There is no ⁴He spike. Spearman +0.755, which tracks A.

## Closed 2026-11-29: owner "Ok both" (record and close; draft the paper remark for OK)
- Record: Lean #10472, #10477, #10479, #10482, #10484; probes #10478, #10481, #10483, #10485. Summary in the entries above.
- A remark on the tower is drafted for the owner's OK before it enters the paper.
