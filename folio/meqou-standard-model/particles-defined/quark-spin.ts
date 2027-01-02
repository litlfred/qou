import { definition } from "../../schema/builders";

export default definition({
  label: "def:quark-spin",
  title: "The spin of a quark",
  tags: ["quark", "spin", "aether", "named-choice"],
  defines: ["quark-spin"],
  uses: ["def:nuclear-isospin", "def:labelled-mass-trace", "meqou-foundations:def:super-time", "meqou-foundations:prop:aether-second-label", "meqou-foundations:sec:introduction-named-choices"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 19:00:53Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM8Yso94aGFsUiYK2nQeBgdK), verbatim option \"Open it, count goes to 14\" on \"Open a PR with the drafted pages for spin in the q-ILP?\". The owner asked 2027-01-02 16:52:42Z: \"why not spin in the q-ILP? if it is in the categorical action least principle it should be represneted.. not a sperate choice a conseuqnce\", and tapped 17:19:36Z \"Yes, draft the pages\" on \"Draft spin in the q-ILP as the second label of the aether?\". Named choice N77. Audit: docs/audits/2027-01-02-spin-from-the-action.md. Bean qou-6ldx." },
    { kind: "status", date: "2027-01-02", body: "Owner card tap 2027-01-02 22:04:50Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM7cpKeVxxqrwFmpQYgANWFk), verbatim option \"Yes, reword and open\" on \"Reword the third part of N77, so spin's inverse crossing follows, and open a PR?\". Part three of N77 no longer compares with O_q(SU(2)): a braid word acts on both labels as an isomorphism of the strands does. Isospin is now the state and spin the functional. Lean QOU/Nuclear/ExchangeOnAether.lean: `transport`, `move_comp`; `three_strands` shows that on three strands only the inverse crossing, up to a scale, is well defined on the aether. Audit: docs/audits/2027-01-02-spin-exchange-from-the-aether.md." },
    { kind: "caveat", date: "2027-01-02", body: "Lean NucleonCovariantAxial (weak-axial-cabibbo-cayley) inverts isospin and not spin. The relative direction is the same and its value is the same for both; the two should be aligned." },
    { kind: "caveat", date: "2027-01-02", body: "Lean QOU/Nuclear/SpinCrossingRatio.lean: `singlet_pair` (the two factors multiply to one on antisymmetric colours) and `three_labels` (one factor for every pair needs q^4 = 1, so the rule cannot be asked of all pairs). QOU/Nuclear/OneFactorExchange.lean on branch claude/one-factor-exchange-2027-01-02 (not merged) proves more: no exchange that keeps the three label symmetries gives one factor to every antisymmetric pair, unless it is a scalar. The definition of the gluon is silent on the spin of its pair; open." },
  ],
});
