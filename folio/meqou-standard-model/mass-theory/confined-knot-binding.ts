import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:confined-knot-binding",
  title:
    "Confined knot binding mechanism: character ratio decomposition per jet level",
  lean: { ref: "qou:QOU.BraidKnot.confined_knot_binding",
    validation: "not_checked",
  },
  // conj:nuclear-word-classification dropped from uses[] 2026-11-20 (bean
  // qou-tm3c, owner rule "cut edges the text does not use"). Neither the
  // statement nor prf:confined-knot-binding cites it: the cancellation
  // chi_sym + chi_alt = 0 and the standard-channel volume z - h_A/2 follow
  // from the H_3 characters and the transfer matrix. The edge put 47 provable
  // blocks downstream of that conjecture, 20 of them through it alone.
  uses: ["meqou-foundations:prop:hecke-three-strand-wedderburn", "def:atomic-braid"],
  tags: [
    "binding-mechanism",
    "character-ratio",
    "wedderburn",
    "extremal-cancellation",
    "confined-knot",
  ],
  computation: {
    engine: "python",
    script: "computations/jet_knot_invariants.py",
    witness: [
      "computations/confined-knot-binding.witness.json",
      "computations/intermediate-knot-detection.witness.json",
      "computations/jet-knot-invariants.witness.json",
    ],
    status: "experimental",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "The Lean declaration `confined_knot_binding` works per crossing, over any commutative ring with q a unit and 2 invertible: at the proton-neutron crossing (1, -h_A/2), equal extremal weights give V_pn = W_std (z - h_A/2), with the standard channel read through the Markov trace as c z + d; and, when (q^2+1)/(2q) is a unit, the extremal channels cancel exactly when W_sym = W_alt. The Markov weights y_(3) and y_(1,1,1) at z = q^3/(q^2+1) are taken from the cited weight tables." },
    { kind: "note", date: "2026-11-24", body: "Relocated from the block prose by the reading-order drain (qou-d4kh): [\\tilde w_\\lambda = \\dim_q(\\lambda)^2/[n]_q!](#meqou-foundations:prop:standard-channel-share-upper-bound)" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): Together with the $A \\ge 3$ ill-posedness of the jet word\n([measured](#meqou-geometry-and-mass:prop:pair-counts-do-not-determine-link)), the three-level product is not\nevaluable as written. Either obstruction alone suffices." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Either obstruction alone suffices.\n`the_nuclear_jet_level_is_the_retired_all_pairs_object_probe.py`." },
  ],
});
