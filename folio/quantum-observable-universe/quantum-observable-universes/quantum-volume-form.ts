import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-volume-form",
  title: "The quantum determinant and the invariant volume form of $\\mathcal{O}_q(\\mathrm{SL}_n)$",
  lean: {
    ref: "qou:QOU.AlgebraicSubstrate.OqMat.quantum_volume_form",
    validation: "leanok",
  },
  proofs: ["prf:quantum-volume-form"],
  uses: ["def:quantum-observable-universe", "lem:qou-exists-axiom-4"],
  cites: ["kassel1995", "klimyk-schmudgen1997"],
  tags: ["volume-constraint", "quantum-determinant", "exterior-power", "hopf-algebra"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Lean (bean qou-7l5v): `quantum_volume_form` is items 1 to 4 over a commutative ring, for every unit `q` and every `n`; the Hopf algebra structure is the instance `instHopfAlgebraSL`. The case n = 2 is `qdet_two`. The universal property of the exterior algebra is `MathlibExt.QExterior.lift` with `algHom_ext`, its basis is `QExterior.basis`. These modules cover, for every n, what `OqMatQdet`, `OqMatCoprod`, `OqMatCopHom` and `OqMatQdetCentral` prove for n = 2 or n = 3.",
    },
  ],
});
