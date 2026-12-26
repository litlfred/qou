# RT-3 blind round-trip audit, pass 13 (bean qou-da6d)

Date: 2026-12-26. Epic qou-ncxf. Method as in passes 4–12: four blind legs
(A Lean statement, B Lean proof, C narrative proof, D narrative statement),
each reading only its own packet; findings adjudicated against the real files.
"verified" = checked against the source by the adjudicator; "agent" = blind-leg
finding not re-checked. This audit records findings only; restatements and kind
changes are owner decisions (§4).

## 1. Sample

20 blocks: 9 left over from the offset-210 draw plus 11 from the offset-240 draw
(`scripts/roundtrip-blind-sample.py`). Cumulative: 267 of 849 audited.

## 2. Lean proof classes

G 17, A 1, T 1, W 1. No `sorry`, `axiom` or `native_decide` in any of the 20.
Screens: no old σ₀σ₁ photon term; every Markov parameter is convention D.

## 3. Per-block findings

| # | Block | Lean | Finding | Status |
|---|---|---|---|---|
| P01 | prop:rigid-monoidal-structural-gap-invariance | G | Φ conjunct is a congruence on the uniqueness lemma; statement carries a tabulated binding energy and m_e; trailing empty archimedean banner | agent |
| P02 | prop:cl3-zeta5-orbit-sum-identity | G | Constants reproduced at 50 digits; closing regulator-image table and "independent depth-3 element" claim unproved | agent |
| P03 | prop:confinement-level-unique | G | Antisymmetry uniqueness; narrative statement contains its own proof | verified |
| P04 | prop:hoefsmit-seminormal-form | W | Proves `∃ φ` from the named witness `hoefsmitRep` + `hoefsmitRep_σ_vec`, less than the witness lemma gives; ρ used for both axial distance and the representation | verified |
| P05 | lem:qou-exists-axiom-3 | T | First conjunct is the iso-invariance hypothesis `hc e` verbatim; second is a `rw` | verified |
| P06 | prop:descent-eigenspaces | G | Prose says "descent projection", label says involution | agent |
| P07 | prop:trace-ratio-observable | G | Proportionality is a declared modelling postulate on a provable kind; `q`, `1 < q` unused | verified |
| P08 | prop:qbeta-c8-c10-silver-rationals | G | Statement hard-codes `c3 := -2` (a near-match, not derived) at q = 1+√2 and checks rationals; c_k pattern extrapolated; cites a compute witness as support | verified |
| P09 | prop:kron-tower-resistance | G | Bundle of independent lemmas; narrative proof thin | agent |
| P10 | prop:lagrange-resolvent-transform | G | "Hermitian" used for a complex quadric; pairing claim overstated | agent |
| P11 | prop:sorting-color-energy | G | Narrative part (2) shows no σ_i maps Λ² to Sym², undercutting part (3); interpretation in statement | agent |
| P12 | prop:bar-apply-transfer | G | Existence part trivially satisfiable; "continuity" clause trivial; Δ(E_q) < 0 asserted unproved | agent |
| P13 | thm:maximal-torus-kms-csco-and-sl3-modular | G | Lean is elementary integer arithmetic; narrative packs many claims; leg D reads rank of End(Rⁿ⊗Rⁿ) as n² (should be n⁴) — not re-checked | agent |
| P14 | thm:half-twist-dihedral-framing-and-pion-sphere-ladder | G | Hypotheses carry physics-named constants and chosen coefficients (u_s³ = 9π/8, 384 factor, a_K2 = ε/3), `π`/`√2` free variables; item 4 assumes conj:pauli-ladder-fermi-spacing without banner; possible A via `[FermiSpacing]` | agent |
| P15 | prop:shell-filling-exchange | G | Two conjectures used as hypotheses, no conditional banner | agent |
| P16 | prop:frobenius-positivity-filter | G | Counts sign patterns, not configurations; admission needs parent and daughter; unnamed "sign mechanism" | agent |
| P17 | prop:pn-averaging-uniqueness | G | Statement carries its own proof, scope note and an unproved derivation chain (Bring genus 4, T(3,5), q¹⁰), then "all statements above are proved" | agent |
| P18 | prop:reeb-beltrami-regular-flow | G | Clean; cited inputs declared as hypotheses | agent |
| P19 | prop:higgs-singlet-adjoint-channels | G | Narrative sets d = −[2] yet the clasp is e² = +[2]e (sign mismatch with loop value); "quantum dimension" used for graded weight-space dimension; `piece_at_one`, `cupcap_mirror_fixed` near-trivial | verified |
| P20 | cor:lr-tensor-character-bridge | A | Projection of class field `tensorChar_eq_multiplicitySum` plus reindexing; `iteratedLR`/`lrCoefficient` are placeholders and `trivialModel` inhabits the class vacuously | verified |

## 4. Owner decisions (none taken here)

1. P20: replace the placeholder Littlewood–Richardson coefficients and derive the
   bridge, or demote to a conditional/conjecture.
2. P05: restate as a definitional remark or keep as a lemma.
3. P07, P14, P15: provable kinds resting on modelling postulates or unbannered
   conjectures; banner or demote.
4. P08: c₃ = −2 enters the statement as a constant; rescope as "at the
   near-match c₃ = −2" or derive.
5. P19: reconcile the loop sign d = −[2] with e² = +[2]e.
