# Preregistration: core + valence traces through one annular K-matrix letter

Committed on 2026-12-10, before any probe code exists or runs. No measured value is used anywhere before Gate 3, and nothing in this file may be changed after a probe has run. A change means a new, dated preregistration that keeps this one.

Owner card 2026-12-10, verbatim option: *"Preregister now (Recommended)"*. The card text read: *"J fixed by the construction; matched against the full-strand trace before any AME comparison"*. Source: the Ben-Zvi–Brochier–Jordan note analysis (coordinator note `bzbj-analysis.md`, claims 10, 19, 20 and 22).

## Question

A nucleus word has N_c core strands and n valence strands. When can its Markov trace be computed with the core collapsed into one reflection letter T₀? That is, can a word in H_{N_c + n}(q) be reduced as a word in n valence strands plus T₀, and does the result equal the full-strand trace exactly?

## Mathematics fixed in advance

1. **Annular words only.**
   - A word w ∈ B_{N_c + n} is *annular* if w = c · ι(v). Here c is a braid on the core strands alone, v is a braid in the annular braid group on n strands around one puncture (the type-B Artin group), and ι cables the puncture into the N_c core strands. So the valence strands meet the core only as a bundle.
   - A word that is not annular is outside the method. It is counted and reported, never forced.
   - Whether a word is annular is decided by the probe's classifier, with exhaustive search over the cabling decomposition. It is not decided by inspection.
2. **The core is not chosen; J is not chosen.**
   - The core is the core sub-braid exactly as the production producer builds it.
   - V^{⊗N_c} = ⊕_J m_J V_J, with the Jones–Wenzl isotypic projectors p_J.
   - Every J with m_J ≠ 0 is summed. No J is selected or dropped.
3. **The reflection letter is derived, not tuned.**
   - On the J-isotypic part, T₀(J) is the double braiding of the fundamental V with V_J.
   - Its eigenvalues are q^J on V_{J+1} and q^{−J−2} on V_{J−1}, in the R-matrix scaling. Multiply by q to get the Hecke scaling, where J = 1 gives σ₀² with eigenvalues q², q⁻², as in `QOU/Nuclear/TypeBHiggsPoleSplit.lean`.
   - At J = 0 the letter is scalar: one channel, and the K-matrix is the identity up to a scalar.
   - There is no free parameter Q, and none may be introduced.
4. **The factorised trace.** For an annular w = c · ι(v),

   tr(w) = Σ_J  tr_J(c) · [J+1]_q⁻¹ · tr^{(J)}(v),

   where:
   - tr is the corpus pivotal Markov trace (loop value [2]_q) on H_{N_c + n}(q);
   - tr_J(c) is the pivotal trace of c restricted to the J-isotypic part (multiplicity space included);
   - tr^{(J)} is the pivotal trace on End(V^{⊗n} ⊗ V_J), with T₀ acting as T₀(J).

   The weights are quantum dimensions, never classical counts. Products are taken in the order the word gives; no two letters are commuted unless a proof says they commute.
5. **Normal forms.** The valence-plus-T₀ word is reduced in the type-B Hecke algebra with the quadratic of item 3, written as (T₀ − a)(T₀ − b) = 0 with a, b from item 3. It is not written as T₀² = (Q − Q⁻¹)T₀ + 1, which would need a square root of −1 outside ℤ[q^{±1}]. For sl₂ the image of the action on V^{⊗n} ⊗ V_J is the blob quotient, of dimension C(2n, n) for J ≥ n, not all of H_n^B.

## Gates, in order (a gate that fails stops the probe)

| Gate | Test | Pass condition |
|---|---|---|
| G0 | Classify the production words: ⁴He core with valence, ⁶Li, ⁷Li and ³H, read at a pinned commit and frozen into `words.json` in the probe's first commit, before any trace is evaluated | Reported: the number of annular words. **If zero, stop: the route is a recorded Negative for production use.** |
| G1 | Synthetic identity: every annular word with N_c ≤ 3, n ≤ 2, and v of length ≤ 4 in the annular generators | Exact symbolic equality of item 4 in ℤ[q^{±1}] (or ℚ(q) with cleared denominators). A single failure is a Negative, unless a reproduced implementation bug is found and fixed with a test. |
| G2 | The identity on every annular production word from G0 | Exact symbolic equality, and numeric agreement at the proton-pinned q₀ to ≤ 1 ppQ relative, at 40 or more digits |
| G3 | Only after G1 and G2 pass: run time, and comparison with AME2020 | Run time is reported, not scored. The AME comparison is a **report only**: the factorised trace is the full-strand trace by G1–G2, so it cannot change any binding value. No input above may change after the AME numbers are seen. |

## Expected outcome (written before running)

- G1 is expected to pass. Item 4 is Schur–Weyl duality with the Jones–Wenzl decomposition of the core, a classical identity (Martin–Saleur 1994; Graham–Lehrer 2004; Hoefsmit 1974 for type B).
- The main uncertainty is G0. Production nucleus words braid core strands with valence strands individually, so few or none may be annular. A zero count at G0 is the most likely single outcome, and it would close this route as a speed-up for production.
- Whatever happens, no production number changes: when the method applies it equals the existing trace.

## Refutation criteria

- The factorisation is refuted if G1 fails after implementation errors are ruled out.
- The speed-up route is refuted for production if G0 finds no annular production word.
- Any step that needs a Q, J or weight not fixed above is a protocol violation. Its result is discarded and not reported as evidence.

## Not in scope

- No new physics claim.
- No change to any block or to the production producer.
- No comparison with measured values before G3, and none used to choose anything.
