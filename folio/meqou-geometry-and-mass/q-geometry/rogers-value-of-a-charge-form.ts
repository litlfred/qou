import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:rogers-value-of-a-charge-form",
  title: "The Rogers value of a charge form is the critical value of its potential",
  lean: { ref: "qou:ExtendedBloch.critical_value_eq_rogers" },
  proofs: ["prf:rogers-value-of-a-charge-form"],
  uses: ["prop:charge-form-gives-a-bloch-class", "thm:hyperbolic-complex-volume-rogers"],
  cites: ["neumann2004", "nahm2007"],
  tags: ["bloch-group", "rogers-dilogarithm", "nahm-equation", "hyperbolic-volume"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card 2027-01-01 (\"One general section, plus two fixes\"). Lean, sorry-free, standard axioms, in `QOU/Transcendental/QCalculus/ExtendedBloch/RingForm/`: (a) `potential_critical_iff`, (b) `critical_value_eq_rogers` (`ChargeCriticalValue.lean`), from `value_eq_potential`. The target is the extended pre-Bloch group of the ring C with the logarithms given by exp up to sign (`complexLog`, `ringRogers`); it has the lifted five-term relations and no transfer relation; the Rogers dilogarithm respects them by `altRogers_coherent`. `RingForm/Compare.lean` shows that each Rogers value on Neumann's group is a value on it; an isomorphism with Neumann's group is not proved." },
  ],
});
