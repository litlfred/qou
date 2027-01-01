import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ns-obstruction-computation-asymptotic",
  title: "Formal asymptotic content of the jet divergence",
  interprets: "conj:ns-obstruction-computation",
  uses: [
    "meqou-foundations:def:surreal-named-blowup-calculus",
    "meqou-foundations:def:surreal-standard-part-functor",
    "meqou-annexes:rem:conway-normal-form",
    "meqou-annexes:rem:body-asymptotics-catalog",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The complete recursive jet tower establishes the [surreal blow-up calculus](#def:surreal-blowup-calculus), while the exact $q \\to 1$ classical-limit extraction requires the [standard-part map](#def:standard-part-functor). See also [Big-O via $\\ordw$](#rem:conway-normal-form) alongside the [body asymptotics catalog](#rem:body-asymptotics-catalog)." },
  ],
  tags: ["navier-stokes", "asymptotics", "surreal", "blowup"],
});
