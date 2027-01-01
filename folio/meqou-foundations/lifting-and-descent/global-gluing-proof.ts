import { proof } from "../../schema/builders";

export default proof({
  label: "prf:global-gluing",
  title: "Proof of global gluing via twisted quantization",
  uses: ["prop:global-gluing", "def:quantum-planck-constant", "def:direct-limit-algebra", "def:twisted-associative-deformation"],
  cites: [
    "yekutieli2015-twisted-dq",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Rewritten as a complete proof (bean qou-glgn); it was an account of the cited proof. Lean, step by step: `MathlibExt.AdicDeformation.symbol`, `gaugeSymbol_*` and `gauge_complete` (gauge groups and layers); `QOU.LiftingDescent.exists_layer_contraction`, `smoothContraction` and `Contraction.split_two` (no Čech cohomology); `TwistedDeformation.exists_untwisted`, `OverlapMaps.glued` and `OverlapMaps.exists_sheaf` (item 1); `SheafDeformation.exists_iso` (item 2 on one cover); `TwistedGaugeEquiv.symm`, `.trans`, `.restrict`, `TwistedData.rel_of_iso`, `TwistedData.Rel.exists_iso`, `classes_bijective` and `TwistedData.rel_equivalence` (item 2 over all covers); `directLimit_sections` (item 3)." },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QOU.Torsion.global_gluing` is an instance that reads the ring structure of the global algebra from a field of the structure `GlobalGluing`; the gluing itself is not formalised." },
  ],
});
