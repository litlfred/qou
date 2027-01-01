import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:knot-particle-correspondence",
  title:
    "Knot--particle correspondence via $q$-Schur--Weyl duality",
  tags: ["knot", "particle", "dictionary", "schur-weyl", "markov-trace"],
  lean: { ref: "qou:QOU.Braiding.knot_particle_correspondence",
    validation: "not_checked",
  },
  uses: [
    "def:hadron",
    "meqou-foundations:prop:knot-eigenbasis-complete",
    "meqou-foundations:def:localized-knot",
    "meqou-foundations:thm:jones-markov-trace",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Both inputs that were cited are proved. `infinite_closureTypes` (`lean/BraidKnotOctonion/BraidClosureLinkTypes.lean`): closures of braids on $n \\ge 2$ strands have infinitely many link types, by the Jones polynomial at $q = 2$ on the powers of a generator. `jones_eq_sum_characters`: the weights of the blocks in the invariant. Link types are the classes of the combinatorial diagrams of `MathlibExt/LinkDiagramCode.lean` under the Reidemeister moves; that isotopic links have such diagrams is Reidemeister's theorem and is not used. The moves act on codes with no planarity condition, and it is not claimed there that they generate all oriented Reidemeister moves. Bean qou-klt2." },
    { kind: "note", date: "2026-12-14", body: "(Superseded 2026-12-23.) Lean statement pending for the cited input that the closures give infinitely many link types; the q-Schur-Weyl labelling is prop:knot-eigenbasis-complete (moved from prose)." },
    { kind: "note", date: "2026-12-14", body: "(Superseded 2026-12-23.) Lean statement pending for the cited Markov-trace normalisation of the link invariant (moved from prose)." },
  ],
});
