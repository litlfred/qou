import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-kazhdan-wenzl-twist",
  title: "The Kazhdan–Wenzl triality cocycle is a nontrivial class on Z/3 but a coboundary on any integer lift",
  lean: { ref: "qou:QOU.StandardModel.ColourA2Twist.kwExp_not_coboundary" },
  uses: ["def:flavoured-quantum-observable-universe"],
  cites: ["kazhdanwenzl1993"],
  tags: ["colour", "kazhdan-wenzl", "triality", "group-cohomology"],
  proofs: ["prf:colour-kazhdan-wenzl-twist"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 3). Covers ColourKazhdanWenzlTwist (namespace QOU.StandardModel.ColourA2Twist). The class ColourKazhdanWenzlTwist k has no instance. Sorry-free, no measured value." },
  ],
});
