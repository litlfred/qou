import { definition } from "../../schema/builders";

export default definition({
  label: "def:q-angular-momentum",
  defines: ["q-angular-momentum"],
  authorNotes: [
    { kind: "note", body: "Archimedean specialisation (moved from the definition prose 2026-11-19): What follows sits on the archimedean side of the substrate wall. It invokes real- or complex-analytic constructs\u2014real-valued physical observables, real-analytic bounds, transcendental constants, or numerical evaluation at the substrate parameter $q_0$. The generic categorical/$q$-deformation identities it relies upon remain valid over an abstract coefficient ring; only their archimedean realisation is specialised here." },
  ],
  title: "$q$-Angular momentum from the $\\mathrm{SU}_q(2)$ Casimir",
  tags: [
    "angular-momentum",
    "q-deformed",
    "su-q-2",
    "casimir",
    "spin",
    "braid",
    "jones-wenzl",
  ],
  lean: { ref: "qou:QOU.MassTheory.Archimedean.QAngularMomentum",
    validation: "not_checked",
  },
  uses: [
    "def:q-momentum",
    "def:q-casimir",
    "prop:nuclear-spin-parity",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The asymmetry at $q \\neq 1$ connects directly to parity violation ([parity violation](#prop:parity-violation-skein))." },
  ],
});
