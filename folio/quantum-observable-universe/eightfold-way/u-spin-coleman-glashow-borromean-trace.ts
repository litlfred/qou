import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:u-spin-coleman-glashow-borromean-trace",
  title: "A Borromean charge trace satisfies Coleman–Glashow with every splitting nonzero",
  lean: {
    ref: "qou:QOU.Eightfold.USpinColemanGlashowLambdaSigma.coleman_glashow_borromeanV3_connected",
  },
  uses: ["rem:u-spin-coleman-glashow", "prop:borromean-decuplet"],
  cites: ["colemanglashow1961"],
  tags: ["eightfold-way", "baryon-octet", "u-spin", "coleman-glashow"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 13). Covers USpinColemanGlashowLambdaSigma. Its Lambda–Sigma0 cleared projector section restates the projectors of prf:baryon-octet-decomposition and gets no block of its own. Sorry-free; CommRing, nonvanishing witness over Q." },
  ],
});
