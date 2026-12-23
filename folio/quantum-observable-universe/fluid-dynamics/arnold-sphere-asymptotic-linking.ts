import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:arnold-sphere-asymptotic-linking",
  title: "Helicity is the mean asymptotic linking number, on $S^3$ with any volume form",
  proofs: ["prf:arnold-sphere-asymptotic-linking"],
  lean: { ref: "qou:MathlibExt.ArnoldSphere.arnold_sphere_paths", validation: "leanok" },
  uses: ["thm:gauss-linking-integral"],
  cites: ["khesin2003"],
  tags: ["helicity", "linking-number", "ergodic-theorem", "3-sphere"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Lean: `QOU/Transcendental/MathlibExt/ArnoldSphere/` (`ArnoldTheorem.lean`; for segments `arnold_sphere`; the integer statement is `exists_int_chartOrbit` in `ArnoldInteger.lean`). `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
});
