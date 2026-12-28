import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-gl-fiber-functor",
  renamedFrom: ["prf:q-gl-fiber-functor-sketch"],
  of: "prop:q-gl-fiber-functor",
  title: "Proof: the normalising objects and the functor they represent",
  uses: [],
  tags: ["geometric-langlands", "module-category"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Full proof (bean qou-skf0). It replaces a sketch whose first step assumed a spectral action for q and whose second step left the construction of the object open." },
  ],
});
