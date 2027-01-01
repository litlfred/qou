import { remark } from "../../schema/builders";

export default remark({
  label: "rem:dilog-pentagon-is-associator",
  renamedFrom: ["conj:dilog-pentagon-is-associator"],
  interprets: "def:q-dilogarithm",
  title: "Reading: the pentagon coherence descends to the $q$-dilogarithm five-term relation",
  uses: ["def:q-dilogarithm", "prop:q-dilogarithm-exists"],
  cites: ["faddeev_kashaev1994", "1172-4", "mcphail-snyder-reshetikhin2025"],
  tags: ["dilogarithm", "pentagon-identity", "associator", "monoidal", "reading"],
  tracking: ["qou-61dc"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Relabelled conj:dilog-pentagon-is-associator -> rem:dilog-pentagon-is-associator under the owner's one rule of 2027-01-01 (ruling PR #22398); card tap \"Open all of them\" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMXC8VFafAiNhrPZDD6DCnPF); issue #14952. The statement names no defined object (a potential on the shuffle algebra; a descent from the categorical pentagon to a scalar relation), so it is kept as a reading. The Lean ref to the carrier class QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.DilogPentagonIsAssociatorClass is dropped from this block; the Lean file is unchanged. Earlier text and notes: fsh-guts retired-text/b9cj-t2-braid-relabels-2027-01-01." },
  ],
});
