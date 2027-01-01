import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:root-of-unity-mtc-truncation",
  title:
    "At a root of unity, the truncated $U_q(\\mathfrak{sl}_2)$ category gives the non-abelian anyons",
  uses: [
    "conj:hecke-anyonic-aether",
    "meqou-geometry-and-mass:def:observable-mtc",
    "meqou-geometry-and-mass:prop:observable-mtc-modular",
    "meqou-geometry-and-mass:prop:observable-mtc-verlinde",
    "meqou-foundations:prop:hecke-simple-modules-restricted",
    "meqou-foundations:prop:restricted-partitions-crystal",
    "meqou-foundations:prop:basic-module-crystal-base",
    "meqou-geometry-and-mass:prop:truncated-category-every-root",
    "meqou-geometry-and-mass:prop:tilting-modules-tensor-powers",
  ],
  cites: [
    "kitaev2006",
    "nayak2008",
    "bakalovkirillov2001",
    "andersen1992",
  ],
  tags: [
    "tier:S",
    "anyon",
    "modular-tensor-category",
    "non-abelian-anyon",
    "root-of-unity",
    "klr",
    "tilting-modules",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Issue #18549: the identification of the crystal in item 1 with B(Lambda_0) now points at prop:basic-module-crystal-base, proved in Lean, and its citation is dropped. The conjecture itself is unchanged." },
    { kind: "status", date: "2026-12-23", body: "Issue #18520: the description by tilting modules in item 2 now points at prop:tilting-modules-tensor-powers, proved in Lean. The conjecture itself is unchanged." },
    { kind: "status", date: "2026-12-23", body: "Issue #18506: item 2 at the roots of unity other than e^{πi/ℓ} now points at prop:truncated-category-every-root, proved in Lean. Only the description by tilting modules stays cited. The conjecture itself is unchanged." },
    { kind: "status", date: "2026-12-23", body: "Issue #18503: the good-node description of the labels in item 1 now points at prop:restricted-partitions-crystal, proved in Lean. Only the identification with Kashiwara's B(Lambda_0) stays cited. The conjecture itself is unchanged." },
    { kind: "status", date: "2026-12-23", body: "The labelling of the simple modules in item 1 now points at prop:hecke-simple-modules-restricted, proved in Lean; the crystal structure on the labels stays cited. The conjecture itself is unchanged." },
    { kind: "status", date: "2026-12-23", body: "Item 2 at q = e^{πi/ℓ} now points at the proofs merged in PR 18092 (TLGluedModularRoot, TLGluedFusion) instead of being only cited. The conjecture itself is unchanged." },
    { kind: "status", date: "2026-12-15", body: "Restated (owner card \"All six as proposed\", 2026-12-15; issue #14952; answers the audit verdict FALSE of 2026-11-28): the simple H_n(q)-modules at a root of unity are labelled by e-restricted partitions (Ariki 2007 survey Thms 3.27, 3.31; Kleshchev's labelling, the transpose of Dipper–James's e-regular one), and the modular category is the tilting-module quotient of U_q(sl_2) (Andersen 1992; Bakalov–Kirillov 2001 §3.3); both are stated as cited items. The conjecture is now only the identification of its simple objects with the aether anyons. The lean.ref to the old stub carrier is dropped. Superseded wording in fsh-guts retired-content/2026-12-15-t2-restatements/." },
    { kind: "deprecated", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: FALSE (as stated). Simple H_n(q)-modules at q of order e are labelled by e-restricted partitions (Dipper–James), not by partitions with at most k−1 columns: n = 4, k = 2 gives 2 simples ((1⁴), (2,1,1)) against 1 partition. Module categories of cyclotomic KLR algebras are not modular tensor categories; Bakalov–Kirillov's MTCs come from quantum-group tilting modules modulo negligibles.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
