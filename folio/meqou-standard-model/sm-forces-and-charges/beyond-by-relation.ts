import { remark } from "../../schema/builders";

export default remark({
  label: "rem:beyond-by-relation",
  title: "Beyond the Standard Model: which assumption changes",
  tags: ["assumptions", "scope", "beyond-standard-model"],
  interprets: "def:standard-model",
  uses: ["def:standard-model", "prop:strength-of-the-line", "prop:strands-joined", "prop:further-line", "meqou-foundations:prop:fundamental-strand-degree", "prop:sm-anomalies", "prop:sm-charge", "meqou-foundations:prop:split-bundle-cross-symmetry-single-norm", "meqou-foundations:def:elementary-strand", "meqou-foundations:def:fundamental-object", "meqou-foundations:def:quantum-observable-universe", "rem:beyond-standard-model"],
  cites: ["georgi-glashow1974", "pati-salam1974", "fritzsch-minkowski1975", "frampton-glashow1987", "kobayashi-maskawa1973", "artin-tate-vandenbergh1991"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap 18:18:27Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMKs7SXzy2RDyhdv5upt8Y8A), option \"V and W: two eigenvalues\": S0 says that the crossings of V and of W with themselves have two eigenvalues; not elliptic then follows (over C, by hand with Ohn, arXiv math/0210244, Theorem B)." },
    { kind: "status", date: "2026-12-29", body: "Row on elliptic colour: owner Carl 2026-12-29 18:11:04Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMERYKFL3dbnf8mDwpRWxTQN) \"assume checks out then SM axioms assume non-elliptics\", after the tap 18:10:26Z \"After the elliptic check\". The check in the thread \"Decide if braiding has two eigenvalues\" was positive at 18:12Z for N0, N2, W2, W3, by computer; N1, W0, W1 still open; double braiding of order three. Exact arithmetic at (a, b, c) = (1, 2, 3): the ring has 1, 3, 6, 10, 15, 21 states, and the only infinitesimal symmetry is the overall scaling; the quantum plane at q = 3/2 has the same sizes and three scalings." },
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 17:45:10Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMK9PwrRiccmTFz25mMDGNN1) \"and we can then recacst the beyond the SM into check for which relations? can we recast them very mathematcally as well as the physics?\"; 17:47:30Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM42hsaC6NiUEFjcVhLwmKgf) \"formalize and write up.\" By hand, not in Lean: the matter of the Pati-Salam row from S1 (U is levels i = 1, 3 and V_R is levels j = 0, 2), 3x + 2y = 0 from the volume form of Z. Classical and only cited: the half-spinor." },
  ],
});
