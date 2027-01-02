import { remark } from "../../schema/builders";

export default remark({
  label: "rem:time-difference-related-work",
  title: "Related work on the twist as time",
  interprets: "def:time-difference",
  uses: ["def:time-difference", "def:categorical-time", "prop:time-difference-calculus", "prop:time-commutator"],
  tags: ["time-operator", "twist", "differential-calculus", "related-work"],
  cites: ["alekseev-faddeev1992", "isaev-pyatov2009", "faddeev-kashaev2002", "majid1998-bicovariant", "schupp-watts-zumino1993", "lychagin1998", "fiore2006", "majid2012-wave", "majid2005-time", "ardizzoni-et-al2025"],
  authorNotes: [
    { kind: "note", date: "2026-12-29", body: "Added on the owner's card of 2026-12-29 14:39Z, option \"Remark plus commutator rule\". Places read: Isaev-Pyatov Example 4.3; Faddeev-Kashaev eq. 2.5; Majid q-alg/9608016 Prop. 2.6; Schupp-Watts-Zumino sec. 2.4, eq. 88; Lychagin secs 2.1, 2.6, 2.7; Fiore eq. 2.33; Majid 1009.2201 Lemma 2.1; Ardizzoni et al. Def. 1.1." },
  ],
});
