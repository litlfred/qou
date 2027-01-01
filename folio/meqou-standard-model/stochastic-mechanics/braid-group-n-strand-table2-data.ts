import { table } from "../../schema/builders";
export default table({ label: "tbl:braid-group-n-strand-table2-data", title: "Specialisations of the $n$-strand braid interface for $n = 2, 3, 4, 6$", uses: ["meqou-foundations:rem:braid-group-n-strand"], tags: ["extracted-table"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): | $n$ | Recovers | Status |\n|---:|---|---|\n| 2 | `Braid2 := ℤ` and `closure2` | Already proved (Atom 1 + 2 from `rem:markov-closure-map-axiomatic`) |\n| 3 | `TypedBraidWord3` with `averaged` crossings | Extracted from `rem:typed-b3-sub-braid-extraction` |\n| 4 | Borromean baryon braids | Open R&D — links into the deuteron/nuclear physics regime |\n| 6 | Di-baryon (deuteron) braids | Open R&D — needed for $\\Delta S$ (n−p) at higher precision |\n| 12 | $\\alpha$-particle braids | Open R&D — Wedderburn block sum $\\sum w_\\lambda(q)$ at $n=12$ is on the open conjecture list |" },
  ],
});
