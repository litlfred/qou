import { remark } from "../../schema/builders";

export default remark({
  label: "rem:standard-model-notes",
  title: "Whose ideas these are",
  tags: ["history", "attribution", "axioms"],
  cites: ["glashow1961", "weinberg1967", "greenberg1964", "han-nambu1965", "gunaydin-gursey1973", "furey2015", "furey2016", "fritzsch-minkowski1975", "georgi-glashow1974", "pati-salam1974", "bouchiat-iliopoulos-meyer1972", "lee-yang-1956", "wu1957parity", "sudarshan-marshak1958", "feynman-gellmann1958", "cabibbo1963", "kobayashi-maskawa1973", "jarlskog1985"],
  interprets: "def:standard-model",
  uses: ["def:standard-model", "prop:sm-anomalies", "prop:sm-charge", "prop:sm-handedness", "prop:sm-three-generations-complete"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: 15:41 UTC \"in std model, we use fuery model.. we should name the assumption ? ... can we make sure clean / axiomatic defn?\"; taps \"Yes, and try to cut it down\" (15:44), \"Names and notes, all volumes\" (15:47), \"Define in Vol. I, require in Vol. II\" (15:57), \"Yes, fold it in\" (15:58), \"Yes, three axioms\" (16:04, card cmsg_01CLiYvjTLE97k3bqmy2GDQMG4TyxAmd1WZ4b5WH1BYnY6), \"Yes, and test it for W3\" (16:06). Nakano and Nishijima are left out because their charge formula is not what the statement on charges says. Epic qou-x2v3." },
  ],
});
