import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-separable-quantum-integers",
  title: "Centre, separability and splitting of $H_n(R, q)$ over a commutative ring",
  uses: ["prop:hoefsmit-seminormal-form"],
  cites: ["geckpfeiffer2000", "dipper-james1986"],
  lean: {
    ref: "qou:QOU.SchurWeyl.HeckeSplit.hecke_centre_separability_split",
    validation: "leanok",
  },
  tags: ["hecke-algebra", "centre", "trace", "separable", "jucys-murphy"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "Lean: `hecke_centre_separability_split` (`lean/BraidKnotOctonion/HeckeSplitQuantumIntegers.lean`), which adds (4) to `hecke_centre_and_separability` (`HeckeSeparable.lean`), over any commutative ring with $q$ a unit; Lean indexes $H_{n+1}$ and writes the hypothesis of (3) as $1 + q^2 + \\cdots + q^{2(m-1)} = q^{m-1}[m]_q$ being a unit. Supporting files: `HeckeSpecialization.lean` (base change of $H_n$, dual trace functions, centre) and `MathlibExt/SymmetricCasimir.lean` (averaging in a symmetric algebra). No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only. Over a field, (3) and (4) give the semisimple, split half of Dipper and James, Thm. 4.3. Bean qou-md0e.",
    },
  ],
});
