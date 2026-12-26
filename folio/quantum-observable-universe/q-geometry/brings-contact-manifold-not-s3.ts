import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:brings-contact-manifold-not-s3",
  title: "The contact manifold over Bring's surface is not the three-sphere",
  lean: {
    ref: "qou:QOU.Eightfold.CircleBundleBettiObstruction.not_sphere_of_descartes",
  },
  uses: ["def:brings-surface", "thm:descartes", "rem:brings-qou-4tuple", "def:reeb-bundle"],
  cites: ["hatcher2002"],
  tags: ["q-geometry", "brings-surface", "contact-manifold", "exclusion"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 12). Covers CircleBundleBettiObstruction. The Gysin count of b_1 is the cited model (def totalB1); the case analysis is proved. Sorry-free; integer arithmetic only." },
  ],
});
