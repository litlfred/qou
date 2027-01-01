import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:trace-radical-and-zero-divisors",
  title: "When the radical of the Markov trace is the Temperley--Lieb ideal",
  lean: { ref: "qou:QOU.MassTheory.MarkovRadicalSharp.radical_iff_ideal" },
  proofs: ["prf:trace-radical-and-zero-divisors"],
  uses: ["thm:hecke-radical-is-tl-kernel", "prop:markov-trace-gram-determinant", "meqou-standard-model:prop:photons-cannot-hear-tl-kernel", "meqou-foundations:thm:jones-markov-trace"],
  tags: ["hecke", "temperley-lieb", "radical", "root-of-unity"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 6). Lean: radical_iff_ideal is the statement, for any Markov trace family with z (q + 1/q) = q^2, which forces q + 1/q to be a unit. The steps are smul_sym_mem, rad_incl, chi_sym and br_mem_of_rad_le. The cases of roots of unity and q = 1 are read off on this page and are not in Lean." },
  ],
});
