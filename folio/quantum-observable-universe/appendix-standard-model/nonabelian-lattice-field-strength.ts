import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nonabelian-lattice-field-strength",
  title: "The non-abelian lattice field strength is the abelian curvature plus g times one commutator",
  lean: { ref: "qou:QOU.StandardModel.Sm36YangMillsNonAbelian.Fna_sub_abelian" },
  uses: ["prose:sm-params-strong-coupling"],
  tags: ["yang-mills", "lattice-gauge", "lie-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 2). Covers Sm36YangMillsNonAbelian (SM-36 rows 2–3). Lie ring over a commutative ring; sl₂, sl₃ over ℂ enter as the complexified su(2), su(3). Sorry-free, no measured value." },
  ],
});
