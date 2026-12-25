import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:bar-involution-invariance",
  proofs: ["prf:bar-involution-invariance-sketch"],
  renamedFrom: ["prop:bar-involution-invariance"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Split (bean qou-skf0): items (1) and (2) are now `prop:bar-involution-plancherel`, proved with Lean `PlancherelWeightBar.bar_involution_plancherel`. This conjecture keeps item (3) only. The former Lean ref `QOU.ParticleInteractions.bar_involution_invariance` proves only items (1) and (2) over an abstract hook class, so it is dropped here. Missing step: for the standard bar involution of H_n(q), the bar of T_w is the inverse of T_{w^{-1}}, which differs from T_w when w is not 1, so item (3) can hold only for the particular normal forms that the pair-production engine outputs; an argument must characterise those outputs under `conj:cpt-orbit-closure-density`." },
    { kind: "status", date: "2026-12-01", body: "Demoted from proposition to conjecture: uses `conj:cpt-orbit-closure-density` (owner: propagation runs both ways). Items 1 and 2 are proved unconditionally (Lean `bar_involution_invariance`); item 3 is stated under the conditional hypothesis and its argument is a sketch, and the Lean does not take the `conj:cpt-orbit-closure-density` class. Flip back when `conj:cpt-orbit-closure-density` is proved." },
  ],
  title:
    "Bar-involution invariance of Type-B-folded normal forms",
  tracking: ["qou-skf0"],
  uses: ["conj:cpt-orbit-closure-density", "prop:bar-involution-plancherel"],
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
