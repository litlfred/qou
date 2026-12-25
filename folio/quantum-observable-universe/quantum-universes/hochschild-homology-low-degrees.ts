import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hochschild-homology-low-degrees",
  title: "Hochschild homology in degrees zero and one, and for a linear category",
  interprets: "def:hochschild-homology",
  tags: ["hochschild-homology", "trace", "cocenter", "kahler-differentials"],
  cites: ["loday-1998", "witherspoon2019"],
  uses: ["def:hochschild-homology"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:hochschild-homology (bean cldt, clarity-defn-tight): the degree-zero, degree-one and category-version paragraphs, unchanged." },
  ],
});
