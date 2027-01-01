import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Created on Carl's tap 2026-12-25 18:02Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMSGBmHVAA23kHwbX5Ce65gZ, 'Move them to a remark'): the closed quantum-dimension form of the two-row weights (from lem:feynman-markov-identification and its proof), the Rep(SU_q(2)) quantum-observable-universe setting and the single-level mass |tr_M| (from prop:feynman-categorical-trace and its proof) moved here, because the Lean (eigenbasisAmplitude_conventionD and siblings) does not cover them." },
  ],
  label: "rem:feynman-weight-and-mass-readings",
  title: "Quantum-dimension weights and the mass reading of the Feynman–Markov identity",
  interprets: "prop:feynman-categorical-trace",
  tags: ["feynman", "markov-trace", "quantum-dimension", "mass"],
  uses: [
    "lem:feynman-markov-identification",
    "prop:feynman-categorical-trace",
    "prop:categorical-mass-markov",
    "meqou-foundations:def:quantum-observable-universe",
  ],
});
