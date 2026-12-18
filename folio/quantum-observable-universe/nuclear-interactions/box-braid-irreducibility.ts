import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-16",
      body: "Lean (bean qou-i2nx): `QOU.BraidsAndKnots.TorusKnotT35.torus_knot_t35_crossing_ten_and_braid_index_three` (`QOU/BraidsAndKnots/TorusKnotT35CrossingAndBraidIndex.lean`, Stage T2 over generic `[CommRing R]`, axioms propext, Classical.choice, Quot.sound only) proves Morton's (1986) two Seifert-circle degree inequalities ($w - (s - 1) \\le d_v \\le w + (s - 1)$ and $d_z \\le c - s + 1$) inductively on Seifert-circle-preserving HOMFLY skein resolution trees, evaluates the explicit 10-crossing 3-strand tree `t35MortonTree` for $(\\sigma_0\\sigma_1)^5 \\in B_3$ (matching its closed-form ring evaluation and Jones specialization $t^4 + t^6 - t^{10}$), and derives both $s(D) \\ge 3$ (hence braid index $b(T_{3,5}) = 3$) and $c(D) \\ge 10$ (hence crossing number $c(T_{3,5}) = 10$).",
    },
    {
      kind: "status",
      date: "2026-12-09",
      body: "The torus-knot crossing number $c(T_{3,5}) = \\min((3-1)\\cdot 5, 3\\cdot(5-1)) = 10$ and braid index $b(T_{3,5}) = \\min(3, 5) = 3$ (together with realization on $(\\sigma_0\\sigma_1)^5 \\in B_3$) are cited (`provedIn`) to Murasugi Thm. 7.5.2 / Lickorish Cor. 3.6 and Franks--Williams Cor. 2.4 / Morton.",
    },
    { kind: "caveat", date: "2026-11-29", body: "(Resolved 2026-12-16 on the knot-invariant lower bounds: `lean.ref` now points at `QOU.BraidsAndKnots.TorusKnotT35.torus_knot_t35_crossing_ten_and_braid_index_three`, deriving $b(T_{3,5}) = 3$ and $c(T_{3,5}) = 10$ via Morton's Seifert-circle inequalities.)" },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Repointed `lean.ref` from the `Prop` alias `QOU.Archimedean.BoxBraidIrreducibility` to the sorry-free theorem `QOU.Archimedean.photon_neutrino_requires_T35` (`T35.crossingNumber = 10 ∧ torusBraidWordLength 3 5 = 10 ∧ T35.braidIndex = 3`).",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:box-braid-irreducibility",
  title:
    "The $T_{3,5}$ box braid is minimal: crossing number $10$ and braid index $3$",
  tags: [
    "neutrino",
    "stability",
    "box-diagram",
    "groebner-basis",
    "irreducibility",
    "skein-relation",
    "weak-force",
    "photon",
    "virtual-particles",
  ],
  lean: { ref: "qou:QOU.BraidsAndKnots.TorusKnotT35.torus_knot_t35_crossing_ten_and_braid_index_three",
    validation: "leanok",
  },
  // rem:electron-immortality dropped from uses[] 2026-11-20 (owner choice, bean qou-tm3c):
  // not cited in the statement or proof. A remark carries no premise; the edge only put this block
  // downstream of a conjecture.
  cites: ["murasugi1996", "lickorish1997", "franks1987", "morton1986"],
  provedIn: {
    cite: "murasugi1996",
    locator:
      "Thm. 7.5.2 (torus-knot crossing number c(T_{p,q}) = min((p-1)q, p(q-1)), giving c(T_{3,5}) = 10; see also lickorish1997, Cor. 3.6); torus-knot braid index b(T_{p,q}) = min(p, q) = 3 from the Morton–Franks–Williams inequality in franks1987, Cor. 2.4 & morton1986",
  },
  uses: [
    "rem:virtual-particles-exceptional-divisor",
    "ex:photon-wavefront"
  ],
});
