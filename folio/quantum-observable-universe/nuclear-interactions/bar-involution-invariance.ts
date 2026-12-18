import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:bar-involution-invariance",
  proofs: ["prf:bar-involution-invariance-sketch"],
  renamedFrom: ["prop:bar-involution-invariance"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Demoted from proposition to conjecture: uses `conj:cpt-orbit-closure-density` (owner: propagation runs both ways). Items 1 and 2 are proved unconditionally (Lean `bar_involution_invariance`); item 3 is stated under the conditional hypothesis and its argument is a sketch, and the Lean does not take the `conj:cpt-orbit-closure-density` class. Flip back when `conj:cpt-orbit-closure-density` is proved." },
  ],
  title:
    "Bar-involution invariance of Plancherel weights and Type-B-folded normal forms",
  lean: {
    ref: "qou:QOU.ParticleInteractions.bar_involution_invariance",
    validation: "not_checked",
  },
  uses: ["conj:cpt-orbit-closure-density"],
  cites: [
    "kashiwara1991",
    "khovanovlauda2009",
    "brundankleshchev2009",
  ],
  tags: [
    "bar-involution",
    "type-b-fold",
    "plancherel-weight",
    "invariance",
    "cpt",
    "witness-test",
    "crystal-basis-shortcut",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/audits/brundan_kleshchev_audit.py",
    witness: "computations/audits/brundan-kleshchev-audit.witness.json",
    status: "verified",
  },
});
