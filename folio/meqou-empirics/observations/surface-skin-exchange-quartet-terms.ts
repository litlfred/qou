import { definition } from "../../schema/builders";

export default definition({
  label: "def:surface-skin-exchange-quartet-terms",
  renamedFrom: ["conj:surface-symmetry-skin-and-alpha-quartet-hypothesis"],
  title: "Symmetry-skin, exchange, damping and surface-quartet terms of the binding energy",
  lean: { ref: "qou:QOU.Nuclear.SurfaceSymmetrySkinAndAlphaQuartet.SurfaceSymmetrySkinAndAlphaQuartetPremises" },
  uses: ["meqou-standard-model:thm:surface-symmetry-skin-and-alpha-quartet", "meqou-foundations:def:aether-parameter"],
  cites: ["myers-swiatecki1969", "danielewicz2003", "strutinsky1967"],
  tags: ["nuclear-physics", "symmetry-energy", "strutinsky", "alpha-decay", "model-choice"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a choice of the model becomes a definition, and the accuracy rows that rest on it are Selected (rule of 2026-12-10). Kind conjecture -> definition; no computed number changed. Corrected: the former text said that compressing the protons lowers the Coulomb energy. It raises it (`MirrorSplittingExchangeSkin.compression_raises`); what the skin lowers is the splitting of a mirror pair. The former text also asked for a charge-symmetry-breaking attraction without stating one; that is the open point named after `prop:exchange-and-skin-lower-mirror-splitting`. The formulas are those of computations/nuclear/surface_symmetry_skin_and_alpha_quartet_probe.py. The Lean class holds the positive scales and k^2 = 4 only, not the values of kappa or c_FS; it has no instance. Bean qou-fje3. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-model-terms/`." },
  ],
});
