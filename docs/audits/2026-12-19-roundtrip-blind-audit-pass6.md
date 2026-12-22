# Round-trip blind audit, pass 6 (2026-12-19)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 5](2026-12-19-roundtrip-blind-audit-pass5.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Restatements, kind changes
and disclosures in §4 are owner decisions.

## 1. Sample, and the sampler fix in this PR

`scripts/roundtrip-blind-sample.py 30 --offset 60` (population 849), minus the
111 labels audited in passes 1 to 5: **17** blocks remained (P01 to P17). No
label was skipped.

This PR also fixes the two packet defects reported in passes 4 and 5:

- The statement/proof split now skips a `:=` nested inside brackets, so the
  named argument `quot (F := F)` no longer cuts a statement short (checked on
  `prop:bloch-group-quotient-construction`).
- A dotted declaration name (`Ns.decl`) is renamed to `thm` like a plain one,
  so the Lean name no longer leaks to the blind legs (checked on
  `prop:categorical-hodge-star-unique`).

## 2. Lean proof class (leg B)

| Class | Blocks |
|---|---|
| G | P02, P03, P05, P06, P07, P09, P14, P15, P16, P17 |
| W | P01, P04, P08, P10, P11, P12, P13 |

No A or T this pass. Most proofs call lemmas not in the packet, so verdicts
assume those lemmas state what their names say.

## 3. Per-block findings

**verified** = checked against the files by this session; **agent** = blind-leg
finding not yet checked by hand.

| # | Label | Lean | Findings |
|---|---|---|---|
| P01 | thm:fcc-simplicial-dihedral-closure-and-geometric-ratios | W | Power-of-q identities read off structure fields; the unification conjecture class in context is unused; `.md` cites AME2020 for free ring symbols (agent). |
| P02 | prop:vacuum-restriction-braided | G | Needs ε∘η = id stated; unit-braiding fact used without citation (agent). |
| P03 | prop:hecke-no-scalar-commutation | G | Hypothesis `hw` introduces `wi`, unused in the conclusion; the unit hypotheses may be unnecessary over the standard free basis; "distant generators" remark vacuous in H₃ (agent). |
| P04 | prop:qou-flat-d4-operator-exhaustion | W | `inMassiveNuPhysicsSm27` is defined as `isFlatSingleDoubletDimLe4`, so the two empty-difference filters hold by definition (verified). Counts 35/27/25/8 are counts of hand-entered lists, checked by `decide`; the 432-tuple census leaves Lorentz and flavour structure out (agent). Leg A's "duplicate `inductive`" is a packet artifact: the file declares it once (verified). |
| P05 | thm:hyperreal-limit-transfer | G | Three standard hyperreal facts. The `.md` statement mixes a theorem, a verdict on a conjecture and a design judgement; the six birthday axioms are not stated (agent). |
| P06 | prop:spectrahedral-phase-collapse | G | The "auxiliary" loop weight z_aux = q̌/(q̌²+1) with q̌² = q equals √q/(q+1), which is **convention C** (verified from the statement). Multiplicity 5 of the zero of det G bounds the kernel dimension but does not equal it; PSD condition left open; empirical decimals in the statement (agent). Leg C recomputed the determinant factorisation exactly. |
| P07 | prop:vacuum-network-principles | G | Narrative writes J for both currents; item 4 needs M to be an upper bound; S undefined (agent). |
| P08 | prop:alpha-basis-knot-delta-q | W | `deltaTop` identity holds by unfolding; the rest is the standard q-integer identity (agent). |
| P09 | prop:coxeter-strong-exchange | G | "A length descent forces η = 1" asserted; indexing switches to zero-based (agent). |
| P10 | prop:mtower-radial-trace-log | W | 13 conjuncts; only the `towerSum` equation, its uniqueness and tsum form are about the tower; two iff conjuncts solve for exponents making chosen expressions equal 1 (agent). |
| P11 | prop:one-loop-prefactor-provenance | W | k² = 1/2 read off a tailored hypothesis; item 3 depends on saddle-point asymptotics the proof calls pending; power-law exponent fitted from two points (agent). |
| P12 | prop:tetrahedral-drift-sweedler-mean-and-euler-operator | W | Ring identities under physics names; vanishing off-diagonal moment is an extra property of the chosen vectors; `Step2` context unused (agent). |
| P13 | prop:incoherent-transmission-composition | W | Elementary ordered-ring facts; narrative cancels by "D ≠ 0" where the factor cancelled is T₁T₂ (conclusion still holds) (agent). |
| P14 | thm:braiding-naturality-simplicity-and-euler-divided-powers | G | Commutator entries recomputed by leg C. Item 2 (positivity of q-exponential partial sums) asserted; uses the non-symmetric q-integer, clashing with the symmetric [n]_q elsewhere; "normalized" partial sums divide in an ordered ring (agent). |
| P15 | prop:q-laplacian-spectral-tower | G | [k] = [r−k] at q^r = −1, so the nonzero spectrum has about ⌈(r−1)/2⌉ distinct values; "the tower truncates" wording and "[k]² are quantum dimensions" are wrong (agent). Leg D's "statement truncated" was not confirmed: the `.md` ends cleanly (verified). |
| P16 | prop:q-casimir-classical-limit | G | Content in an unshown lemma; domain of j unspecified, and half-integer j needs q^{1/2} (agent). |
| P17 | prop:hypercharge-fermat-cubic | G | Genuine classification via Fermat n = 3; holds over ℚ only; typo "Give" (agent). |

## 4. Owner decisions raised (not applied)

1. **P06 convention C.** The block evaluates the Gram form at z = √q/(q+1),
   which is convention C, excised on 2026-08-09 and 2026-08-15, under the name
   "auxiliary". Keep it as a labelled comparison, move it to convention D, or
   retire it.
2. **P04:** the exhaustion is by definition and hand-entered lists. State it as
   a finite check of the encoded catalogue, or derive the catalogue.
3. **W blocks P01, P08, P10, P11, P12, P13:** restate the Lean to the `.md`,
   narrow the `.md`, or split bundled statements. P11 rests on a pending
   saddle-point step.
4. **Wording:** P15's spectrum count and "quantum dimensions"; P14's q-integer
   convention.

## 5. Running total

Passes 1 to 6 have audited **128** of 849 eligible blocks.
