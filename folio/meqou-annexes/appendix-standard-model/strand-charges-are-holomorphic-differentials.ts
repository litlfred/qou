import { proposition } from "../../schema/builders";

/**
 * The traceless strand charges (S5 standard rep) twisted by sign equal Bring's
 * holomorphic differentials H0(K) = [2,1,1,1]; dimension 4 forces five strands.
 */
export default proposition({
  label: "prop:strand-charges-are-holomorphic-differentials",
  title: "Strand charges are Bring's holomorphic differentials up to sign",
  uses: ["meqou-geometry-and-mass:prop:bring-hodge-splitting-s5", "prop:strand-count-from-bring", "meqou-geometry-and-mass:prop:bring-harmonic-types", "meqou-geometry-and-mass:prop:bring-holomorphic-differentials", "meqou-geometry-and-mass:prop:genus-four-large-actions", "meqou-geometry-and-mass:lem:bring-map-euler-characteristic"],
  cites: ["farkas-kra1992"],
  lean: {
    ref: "qou:MathlibExt.BringHodgeSplitting.hodge_splitting",
  },
  tags: ["appendix", "standard-model", "brings-surface"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/standard_model/ntable_hadron_tower_gravity_probe.py",
    witness:
      "computations/standard_model/ntable-hadron-tower-gravity.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body:
        "The second sentence of item 3 is `RiemannSurfaceField.bring_forms_representation`, on every Riemann surface of Bring's curve. Still cited: that the eigenspaces of the Hodge star are the holomorphic differentials and their conjugates. Bean qou-hdif.",
    },
    {
      kind: "status",
      date: "2026-12-23",
      body:
        "Items 1 and 2 are proved from the finite map over any commutative ring with 30 a unit and a square root of -1: `MathlibExt.BringHodgeSplitting.hodge_splitting`, with `BringMirrorCohomology.exists_normal_form`. The character of $H^1$ and the splitting into two equal halves are no longer cited inputs. The character identity and item 4 stay in `QOU.StandardModel.StrandDifferentials` (`h0K_is_signed_strand_charges`, `four_dim_irreps`, `strand_count_of_h0K`). Cited: the Hodge star of a compact Riemann surface on harmonic forms. Bean qou-bh1r.",
    },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Sorry-free (`StrandChargesAreHolomorphicDifferentials.lean`), reusing " +
        "`hopf_trace_h1` and `h0K_character_forced` from main (PR #9855). Shows the two " +
        "S5 modules agree up to the sign character; does not prove that strand " +
        "relabellings are Bring's automorphisms, nor that the sign twist is the open " +
        "hypercharge sign. Bean qou-h0zz.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body:
        "Statement scoped to the Lean: h0K_is_signed_strand_charges proves the class-function identity chi_[2,1,1,1] = sgn * (#fix - 1) on the seven representatives; H0(B,K) = [2,1,1,1] (cellular Hopf trace plus Hodge splitting H1 = H0(K) + conj) is not formalised (hopf_trace_h1 is cell-character arithmetic; h0K_character_forced takes the genus facts as hypotheses). It is now an explicit input with the cite farkas-kra1992 and a labelled 'The input' remark carrying the former proof steps. Review sm3 (disagree).",
    },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «The trace formula and the Hodge splitting are cited; their Lean statements are pending.»" },
  ],
});
