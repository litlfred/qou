import { identification } from "../../schema/builders";

/**
 * Conditional hypothesis packaging decoupled weak axial depletion, second-order Ademollo-Gatto
 * q-octet Cayley Cabibbo dressing, and two-body Siegert-Miyazawa magnetic exchange.
 * Formalised as `CabibboFlavorBreakingAndExchangeMomentClass` (extending `WeakAxialDepletionClass`)
 * with zero global instances.
 */
export default identification({
  label: "ident:cabibbo-flavor-breaking-and-exchange-moment",
  title:
    "Decoupled $(2,1)$ axial depletion, $\\mathrm{SU}(3)_F$ Ademollo--Gatto $q$-octet Cayley Cabibbo dressing, and two-body Siegert--Miyazawa exchange magnetic moment",
  lean: {
    ref: "qou:QOU.StandardModel.CabibboFlavorBreakingAndExchangeMagneticMoment.CabibboFlavorBreakingAndExchangeMomentClass",
  },
  uses: [
    "meqou-standard-model:prop:cabibbo-flavor-breaking-and-exchange-moment",
    "conj:weak-axial-cabibbo-cayley",
    "meqou-standard-model:conj:proton-borromean-assembly",
  ],
  cites: [
    "ademollo-gatto1964",
    "siegert1937",
    "miyazawa1951",
    "flag2024",
    "pdg2024",
    "codata2022",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/cabibbo_flavor_breaking_and_exchange_moment_probe.py",
    witness:
      "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "cabibbo",
    "ademollo-gatto",
    "magnetic-moment",
    "exchange-current",
    "axial-coupling",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Tracked by bean qou-ac7c: packages the decoupled axial hypothesis class `WeakAxialDepletionClass` and extended physical bridge class `CabibboFlavorBreakingAndExchangeMomentClass` (`0` global instances, constructive rational consistency `cabibboFlavorBreakingAndExchangeMoment_consistent` at `q = 2` over `ℚ`) in `QOU/StandardModel/CabibboFlavorBreakingAndExchangeMagneticMoment.lean` and 85-dps witness `computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json`.",
    },
  ],
});
