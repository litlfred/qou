import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qou-obstruction-reduction",
  proofs: ["prf:qou-obstruction-reduction-sketch"],
  renamedFrom: ["thm:qou-obstruction-reduction", "conj:qou-obstruction-reduction"],
  title:
    "The obstruction reduces to the integer $\\chi_A$",
  lean: { ref: "qou:QOU.BringsSurface.qou_obstruction_reduction",
    validation: "not_checked",
  },
  computation: {
    engine: "mpmath",
    script: "computations/probes/uq_sl2_hochschild_obstruction_probe.py",
    witness: "computations/probes/uq-sl2-hochschild-obstruction-probe.witness.json",
    status: "verified",
  },
  uses: [
    "conj:wigner-axiom",
    "meqou-foundations:def:classical-limit-obstruction",
    "meqou-foundations:thm:qu-to-qou",
    "rem:three-euler-characteristics",
  ],
  tags: [
    "obstruction",
    "classical-limit",
    "hochschild-cohomology",
    "observability",
    "frobenius-duality",
    "euler-characteristic",
    "kummer",
  ],
  cites: ["yekutieli2010", "brown-zhang-2008", "feng-tsygan-1991", "hadfield-krahmer-2005", "cartan1956"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated as a proposition (owner card 2027-01-01, option \"Obstruction reduction (Recommended)\": \"Becomes a proposition under four stated assumptions, including the missing one: the trace pairing is the inclusion of the integers.\"). The four properties are hypotheses of the statement; `conj:wigner-axiom`, which asserts them, stays a conjecture. Hypothesis 4 now states the normalisation tr(z) = z, the Lean field `trace_pairing_cast`, without which neither conclusion follows. Lean: `QOU.BringsSurface.qou_obstruction_reduction` over `QouObstructionReductionContext`; `su2QouObstructionReductionContext` is a model for every integer, so the hypotheses are consistent." },
    { kind: "status", date: "2026-12-01", body: "Demoted from theorem to conjecture: uses `conj:wigner-axiom` (owner: propagation runs both ways). Flip back when `conj:wigner-axiom` is proved." },
    {
      kind: "caveat",
      date: "2026-11-22",
      body: "**Statement restated 2026-11-22 to what the Lean proves (owner ruling, round-trip pass 3).** The four hypotheses (duality, rigidity, Kummer vanishing, trace) are now listed explicitly: they are the fields of `QouObstructionReductionContext`, and the conclusions follow from them in one step each, so the theorem is a repackaging of its hypotheses rather than a derivation of them. The former part (a) identification of the integer with χ_eu(M_0) = 2 − 2g(M_0) is no longer claimed in the statement; the Lean proves nothing about M_0. Found by the blind round-trip audit (docs/audits/2026-11-22-roundtrip-blind-audit-pass3.md, block P07).",
    },
    {
      kind: "status",
      date: "2026-09-15",
      body:
        "**RESTATED as conditional on `conj:wigner-axiom` (owner selection C, 2026-09-15).** The former part (a) claimed `dim HH^2(U_q, Ad) = 1` as a theorem. Its proof (i) stated Van den Bergh duality as cohomology-to-dual-cohomology, untwisted, where Brown–Zhang's form is cohomology-to-homology with the Nakayama twist and the untwisted form fails at `q != 1` (dimension drop); (ii) counted \"the unique deformation direction `q`\" as an outer derivation, conflating `HH^1` with `HH^2`; and (iii) is contradicted at `q = 1` by Whitehead's lemma. The one-dimensionality is now the hypothesis (the Wigner axiom); (a) derives the integer from it by Poincaré–Hopf with no HKR step; (b) is unchanged in substance. **The Lean carrier `qou_obstruction_reduction.lean` predates this restatement**: its `INPUT` class fields (`vdb_duality`, `drinfeld_rigidity`, `trace_pairing`, `chern_character`) are the content of the Wigner axiom and it still carries 6 `sorry`; bringing it into line is bean `qou-6tdg`'s cheat-sheet pass. Analysis: `docs/audits/2026-09-15-chi-as-a-component-of-the-chern-character.md` §2.4.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The single `ℝ` here, `phi_1_image`, is only ever equated to an " +
        "integer cast (`phi_1_image = (chi_A : ℝ)`), so on its own content " +
        "this block would be a regenericisation candidate. It is **blocked by " +
        "an `extends` edge**: `QouObstructionReductionContext` is extended by " +
        "`CollatzContactBoundaryContext` in " +
        "`lean/QOU/AlgebraicSubstrate/collatz_contact_boundary.lean` and " +
        "consumed by four further library files, so parameterising it " +
        "rewrites downstream instance binders — the blast radius that blocked " +
        "`qmn_recursive_memoized`, and one of the affected files is currently " +
        "owned by another branch. Recorded here so the next agent does not " +
        "re-derive the diagnosis.",
    },
  ],
});
