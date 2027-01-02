import { remark } from "../../schema/builders";

export default remark({
  label: "rem:field-on-exceptional-divisor",
  title: "A field of finite action around the exceptional divisor",
  interprets: "prop:circle-bundle-field",
  uses: ["prop:circle-bundle-field", "meqou-geometry-and-mass:rem:bring-and-exceptional-divisor"],
  tags: ["self-duality", "exceptional-divisor", "flux"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "The argument is in the text and not in Lean. Longer version: docs/audits/2026-12-31-solitons-by-sector.md, section 3." },
  ],
});
