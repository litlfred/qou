import { remark } from "../../schema/builders";

export default remark({
  label: "rem:meson-octet-traceless-split-scope",
  title: "The octet–singlet split holds when $3$ is invertible",
  lean: { ref: "qou:QOU.EightfoldWay.MesonOctetTracelessSplit.scalar_coeff_unique" },
  uses: ["prop:meson-octet-decomposition"],
  tags: ["eightfold-way", "meson", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "KG backfill (bean qou-8imb group 7). Covers MesonOctetTracelessSplit. Sorry-free." },
  ],
});
