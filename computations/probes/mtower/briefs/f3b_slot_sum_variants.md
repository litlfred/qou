Front F3b (follow-on to F3, merged in #10489). Read computations/probes/mtower/briefs/f1_qbase_jensen_vacuum.md for the shared rules block (everything above "Your front"); it applies here unchanged.

Owner, 2026-11-30, on the card "Which single-slot sum should the mass tower use?": "try all...".
Starting point: computations/probes/mtower/f3_presentation_invariance_probe.py (+ .out.txt). It showed that S = Σf(|V̂_i|) is not a function of the element, and that Σf(R_k) (telescoping conditional-expectation ratios) is, but is not conjugation- or Markov-invariant.
Task: compute the three candidates side by side, exactly (mpmath at COMPUTE_DPS), for p, n and every nucleus A ≤ 12 that binding_3A_tower / exact_atom_trace.py supports:
  (A) Σ_k f(R_k), f = −Li₂^q(−·);
  (B) Σ_k f(R_k) averaged over the strand flip and over conjugation by the generators (state the averaging set before computing; pre-register it);
  (C) S as the code computes it.
For each: per-nucleon value; behaviour under an added identity slot; the Spearman rank correlation with B/A (AME2020 reference, as in exact_atom_trace.py). The correlation is a diagnostic only: no fitting, no tuning, no selection by correlation. If a candidate needs a choice the corpus leaves open (e.g. which conjugates), ask the owner on a card.
Branch: claude/mtower-f3b_slot_sum_variants.
