import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tritium-charge-symmetry-reading",
  title: "Reading: the strong bond of the three-nucleon triangle is charge symmetric",
  interprets: "prop:tritium-mirror-coulomb-closure",
  uses: ["prop:tritium-mirror-coulomb-closure"],
  tags: ["beta-decay", "tritium", "mirror-nuclei"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split from `conj:tritium-mirror-coulomb-closure` under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\". Lean: the readout statement is `StrongChargeSymmetryFromWeightMirror.pairReadout_pp_eq_nn`; that charge and braiding do not give the equality is `ChargeSymmetryIndependence.exists_braided_not_symmetric`. Owner card 2026-12-13 (13:03Z), \"Relabel (Recommended)\": what remains is the readout identification. Bean qou-af5p." },
  ],
});
