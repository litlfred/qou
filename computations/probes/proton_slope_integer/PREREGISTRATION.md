# Why is the slope integer 2 for the proton and 1 for the muon? (preregistered 2026-12-28)

Owner, 2026-12-28 20:55Z: "They should take on all of them" (the open questions, including this one).
Law: m_p/m_e = 2·F_Bor·Vol(4₁)/ħ² − 12 = n·[(Vol(4₁)/ħ²)·F_Bor − 6] with n_p = 2; the muon's slope has n_μ = 1 (#19859, audit 2026-12-26-proton-khovanov-count.md).

## What counts as a derivation
A rule n(w) that (i) is computed from the word, its closure or its bundle, with no mass used; (ii) is fixed here, with its reason, before the values below are computed; (iii) is applied with one fixed choice of object per particle; and (iv) gives 1 for the muon and 2 for the proton. A rule that passes (iv) is a **candidate**. It becomes a derivation only if its reason follows from the paper's premises (mass additive on exact sequences, sum over tetrahedra). A rule is never chosen by how close its law comes to a measured mass.

Objects, fixed in advance: the proton is V³ = (σ₀σ₁⁻¹)³, whose closure is the Borromean rings. For invariants of a closure the muon is V² (its closure is 4₁, whose complement is the punctured-torus bundle of V that gives Vol(4₁)). The connector V closes to the unknot, which has no hyperbolic invariants. The fact that the muon needs V² for closures and V for the count rule G is itself a mismatch, and is reported.

## Rules and their stated reasons
- R1: half the number of cusps of the braid-axis bundle, (c+1)/2. Reason: one unit per boundary torus. (Class D of the 12-27 note; found by looking.)
- R2: half the first Betti number of the fibre of the closure (half the degree of the Conway polynomial, for a fibred link). Reason: the rank of the space the monodromy acts on. Noticed while writing this, so found by looking.
- R3: Vol(closure complement)/Vol(4₁). Reason: the muon argument's sum over tetrahedra, applied to the particle's own link.
- R4: half the number of ideal tetrahedra in the canonical (Epstein–Penner) decomposition of the closure complement, with octahedra counted as 4. Reason: as R3, counting cells instead of volume.
- R5: Vol(three-strand bundle of the letter)/Vol(punctured-torus bundle of the letter). This is #19859's row; recomputed here as a check.

Controls: tau σ₀⁶σ₁⁻¹; the two minimal confined two-connector words aBaBBaaBaB and aBaBaBBBaa (12-26 note), for which each rule's n is a prediction with no mass law to test it yet.
