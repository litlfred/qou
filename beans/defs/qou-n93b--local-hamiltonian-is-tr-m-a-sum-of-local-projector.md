---
# qou-n93b
title: 'Local Hamiltonian: is tr_M a sum of local projector terms that reproduces the per-generator volumes?'
status: in-progress
type: task
priority: normal
tags:
    - graph-theory
created_at: 2026-11-29T22:54:38Z
updated_at: 2026-11-29T22:54:38Z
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
