import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-factor-shell-closed",
  title: "Proof of Shell-closed $Z = N$ even-even nuclei give $a = 1$ exactly",
  uses: ["cor:knot-factor-shell-closed"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "Open gap: the statement's projection claim chi_lambda(beta beta*) = delta_{lambda,(n)} chi_(n)(1)^2 fails for the sign character, which is a product of nonzero scalars (-q^{-1} or its inverse) on any braid word, and beta beta* is invertible so it cannot project onto the non-invertible idempotent e_(n) for n >= 2. The proof's appeal to the Wigner pairing does not compute any block. A statement change is needed. The former Application paragraph (a list of nuclei, two of which are not Z = N) was removed from the proof." },
  ],
});
