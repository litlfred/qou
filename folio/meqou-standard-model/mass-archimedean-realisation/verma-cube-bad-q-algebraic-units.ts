import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:verma-cube-bad-q-algebraic-units",
  lean: { ref: "qou:QRacahBlock.odd_block_lead" },
  title: "The values of q where the cube survives are algebraic units",
  uses: ["prop:verma-cube-lambda-minus-one", "rem:verma-cube-fixed-q-exceptions"],
  proofs: ["prf:verma-cube-bad-q-algebraic-units"],
  cites: ["askey-wilson1979", "koekoek-lesky-swarttouw2010"],
  tags: ["mass-tower", "verma-module", "braided-exterior-algebra", "q-racah"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Added on Carl's card answer \"Yes, open the PR\" (2027-01-01 17:26Z, thread \"Narrow the mass tower's unknowns\"), card question \"Open the math PR for the algebraic-unit result now that the entries are in Lean?\", after his answer \"Lean for the entries first\" (16:52Z). Audit docs/audits/2027-01-01-verma-cube-bad-q-algebraic-units.md; preregistered probe computations/probes/n18_braided_fock_levels/bad_q_units/; bean qou-vm1x. Lean in litlfred/mathlib4 MathlibContrib (RingTheory/LowestTerm, QuantumAlgebra/QRacah; fork PR 54, pinned) (4.35, axioms propext/Classical.choice/Quot.sound): LowestTerm.entry_lead, QRacahLeads.qRacah_entry_lead (lowest term of every entry), LowestTerm.det_lead, QRacahBlock.odd_block_lead and even_minor_lead (lowest coefficient of the block determinant is a unit), UnitEnds.isUnit_det_of_antiTriangular and isUnit_of_homogeneous_root. The two rational-function identities (normalised coefficients = C/A and (A + C + μ)/A; invariance under q ↦ 1/q) are in Lean too: QRacahLeads.cc_eq, PP_eq, cc_invariant, PP_invariant, qRacah_entry_top (MathlibContrib QuantumAlgebra/QRacah/RawCoeffs, fork PR 54); the sympy checks normalised_coeffs_check.py and inv_symbolic.py agree. The passage from the lowest coefficient to the end coefficients of the integer numerator is argued in the proof. It settles rational q only; nothing is claimed about q₀ as a real number." },
  ],
});
