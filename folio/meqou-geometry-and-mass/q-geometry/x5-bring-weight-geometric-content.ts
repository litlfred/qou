import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:x5-bring-weight-identification",
  label: "rem:x5-bring-weight-geometric-content",
  title: "Geometric content of the weight-$(-1)$ identification",
  uses: [
    "prop:x5-bring-weight-identification",
  ],
  cites: ["riera-rodriguez-1992"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Corrected. The remark said that Bring's surface has no Galois quotient of genus 2; by prop:bring-quotient-genus it has two, up to conjugation. That neither is X_5 follows from the Jacobians." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The same categorical weight-$(-1)$ coordinate parametrises the single $\\mathrm{U}(1)$ phase tube of [rem:u1-phase-tube](#meqou-geometry-and-mass:rem:u1-phase-tube) and the first Fourier mode of Bring's geometry. See [rem:x5-bring-prym-jacobian](#speculative-open-problems:rem:x5-bring-prym-jacobian) for the parallel structure at the level of Jacobians." },
  ],
});
