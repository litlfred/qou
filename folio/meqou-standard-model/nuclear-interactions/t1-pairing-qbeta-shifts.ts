import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:t1-pairing-qbeta-shifts",
  title: "Beta-minus shifts from the like-pair pairing term",
  lean: {
    ref: "qou:QOU.Nuclear.T1InterfacePairing.qbeta_shift_package",
    validation: "leanok",
  },
  uses: ["def:t1-interface-pairing"],
  tags: ["nuclear-binding", "pairing", "beta-decay"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split out of the former conj:t1-interface-pairing on the owner's card tap of 2027-01-01 18:04Z, \"Apply all 12, open one PR\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMFbRowKhrbJ7FRYK9pY4ogd). These counts were already proved in Lean (`qbeta_shift_oddOdd`, `qbeta_shift_evenEven`, `qbeta_shift_oddA_n`, `qbeta_shift_oddA_z`); `qbeta_shift_package` bundles them." },
  ],
});
