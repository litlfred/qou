import { definition } from "../../schema/builders";

export default definition({
  label: "def:fundamental-object",
  defines: ["fundamental-object", "fundamental-strand", "volume-form-of-degree", "vacuum-ring-of-a-strand", "vacuum-algebra"],
  title: "Volume form and fundamental strand",
  lean: { ref: "qou:MathlibExt.FundamentalStrand", validation: "not_checked" },
  uses: ["def:rigid-monoidal-category", "def:snake-identity", "def:quantum-universe-model"],
  examples: ["ex:fundamental-object-su2", "ex:vacuum-algebra-quantum-plane"],
  cites: ["deligne1990", "zhang1998"],
  tags: [
    "category-theory",
    "fundamental-object",
    "self-dual",
    "tannaka-krein",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "The axioms on one strand are collected here (owner card tap 2026-12-29 15:30:57Z, cmsg_01CLiYvjTLE97k3bqmy2GDQMXY1z4DBFQtonhyYXoFe3fW, option \"Split, 'fundamental strand'\"; owner message 15:39:02Z, cmsg_01CLiYvjTLE97k3bqmy2GDQMPo3xk3jyKVEAqxrsoU85rd, \"go ahead and implement those changes and merge\"). The block used to define only the fundamental object (degree two) and its vacuum algebra; N0, W2 and W3 stood in def:quantum-observable-universe for V alone. Lean: MathlibExt/FundamentalStrand.lean. The normalisation (-c)^(k-1) s = 1 is -c = 1/s in degree two and c^2 s = 1 in degree three; balancing alone gives only (c^(k-1) s)^k = 1." },
  ],
});
