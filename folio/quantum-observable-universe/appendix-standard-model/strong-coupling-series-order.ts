import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strong-coupling-series-order",
  title: "The full strong-coupling series has order m·Rt·Rx for any channel exponent at least m off the singlet",
  lean: { ref: "qou:QOU.StandardModel.ColourStrongCouplingSeries.order_series" },
  uses: ["prop:character-expansion-order"],
  tags: ["confinement", "wilson-loop", "area-law", "strong-coupling", "power-series"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D, confinement S6 group). Covers ColourStrongCouplingSeries (epic qou-f2xg). Formal power series over a commutative ring; the index set may be infinite. Sorry-free, no measured value." },
  ],
});
