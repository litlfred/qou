import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cyclotomic-dimension-synthesis-all-depths-sketch",
  renamedFrom: ["rem:cyclotomic-dimension-synthesis-all-depths-sketch"],
  sketch: true,
  of: "conj:cyclotomic-dimension-synthesis-all-depths",
  title: "Upper-bound sketch for cyclotomic dimension synthesis all depths",
  uses: ["conj:cyclotomic-dimension-synthesis-all-depths"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Stays a sketch (bean qou-skf0, third pass). The upper bound is proved in prop:cyclotomic-dimension-upper-bound. The equality is a statement of Q-linear independence of polylogarithm values, which is open." },
    { kind: "caveat", date: "2026-12-23", body: "Bean qsb4. (1) The paper keeps no history: the heading \"Depth-2 case (corrected 2026-12-18)\" and the superseded paragraph under \"Former text\" are removed. That paragraph read: \"For n = 2: Bloch–Suslin proves the regulator image is precisely K_3^ind(F) ⊗ Q without invoking Beilinson. So: dim_Q V_{2,K} = (K − 1)/2 (unconditional theorem for n = 2).\" It is false as a claim about the individual values. (2) Apéry was cited for zeta(3) not in pi^3 Q. He proved that zeta(3) is irrational; that zeta(3)/pi^3 is irrational is open. The count does not need it, because V is taken modulo the zeta(n) line. (3) Borel ranks: K_{2n-1} has rank r_1 + r_2 for odd n and r_2 for even n; the two were exchanged, with the same value because r_1 = 0." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Depth-2 identification of $G^{(2)}(\\mathcal{H}_q)$ with $K_3^{\\mathrm{ind}}(F) \\otimes \\mathbb{Q}$](#conj:depth-2-identification-bloch-suslin))" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Borel's theorem partially discharges the depth correspondence's sharpness target — explicit dimensions](#prop:borel-partial-resolution))" },
  ],
});
