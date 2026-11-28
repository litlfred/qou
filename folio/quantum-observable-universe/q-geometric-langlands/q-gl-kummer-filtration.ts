import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-gl-kummer-filtration",
  lean: { ref: "qou:BraidKnotOctonion.q_gl_kummer_filtration", validation: "not_checked" },
  title: "Kummer filtration on $q$-local systems",
  uses: [
    "prop:q-gl-obstruction-calc",
    "conj:q-geometric-langlands",
  ],
  cites: ["yekutieli2010"],
  tags: ["geometric-langlands", "kummer", "filtration"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "**Algebraic Kummer filtration vs. jet filtration (`cj05`, §7c `0 Real.*`).** `lean/BraidKnotOctonion/q_gl_kummer_filtration.lean` drops `Mathlib.Data.Real.Basic` and proves unconditionally (`0 sorry`) over generic monoids and `[CommRing R]`: (1) the ascending torsion tower `rootsOfUnitySet_mono_dvd` ($m \\mid n \\implies \\mu_m(M) \\subseteq \\mu_n(M)$) and invariance of $\\mathbb{G}_m^{\\mathrm{nt}}(R)$ under Langlands duality $q \\mapsto q^{-1}$ (`inv_mem_nonTorsionUnits`); (2) Part 1 (`kummerSublocus_one`) and descending $(\\mathbb{N}_+, \\mid)$-filtration (`kummerSublocus_antitone_dvd`) for any monoid-valued monodromy family; (3) separation from the linear jet order $(\\mathbb{N}, \\le)$ (`kummerSublocus_not_antitone_le` via $8 = 2^3$ vs. `ZMod 3`) and Bring Kummer levels $\\{1,2,3,6\\}$ vs. holomorphic jet-splitting level $\\{3\\}$ (`bring_kummer_levels_iff`, `bringJetExtensionScalar_eq_zero_iff`). The §3b-cond carrier `q_gl_kummer_filtration` remains instance-free per rule 13a and now also encodes Part 2 (`langlands_preserves_level`), deriving `dmodInLevel_one` and `dmodInLevel_antitone_dvd`.",
    },
  ],
});
