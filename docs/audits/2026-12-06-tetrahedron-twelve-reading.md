# Does "12 = 3 tetrahedra x 4" explain the 12 m_e in the proton identity? (scope (a) negative)

Issue 12454. Preregistration: `computations/probes/tetrahedron_twelve_reading/preregistration.md` (committed before the run). Probe and output beside it, mpmath 50 dps, no float64. Nothing is wired, no pin, witness or scored row changes. Model register: "proton", "muon" name constructions; CODATA 2022 appears only as the comparison. Builds on PR 12445 (error decomposition), PR 12451 (twelve-term search) and `2026-11-21-proton-minus-twelve-origin.md`.

## 1. Result

The reading is a counting coincidence, not a derivation. (1) No corpus structure produces "3 tetrahedra". (2) No q-dependent tetrahedron piece lands on the needed shift (0 of 25 preregistered trials, null expectation 0.04). (3) An integer count cannot explain the shortfall, only the 12 itself, and the 12 is already reproduced exactly at the proton pin.

Target (measured): at the muon pin the constant that makes m_p exact is 11.99955224, so s = 12 - c = 4.477646e-4 m_e, relative 3.731e-5.

## 2. Part 1: does a corpus structure give 3 tetrahedra x 4?

Literature first. Corpus-grep done: `docs/audits` (q-tetra-fcc-deficit, tetra-fold-magic-shell, tetrahedra-folding-level-cut, binding-error-anatomy, octahedral-turaev-viro-weight), `QOU/Nuclear/FccUpTetrahedraCounting.lean`, `library/INDEX.md`. External literature with a bearing: Kashaev 1997, Andersen-Hansen 2006, Garoufalidis-Zagier 2023 (4_1 as two ideal tetrahedra, already in the corpus); none treats a nucleon mass subtraction.

| quantity | measured | corpus status |
|---|---|---|
| Vol(4_1) / V(ideal regular tetrahedron) | 2.0 | Lean-proved (volume squeeze), the muon has 2 tetrahedra |
| Vol(Borromean) / V(ideal regular tetrahedron) | 7.2198486, not an integer | Borromean complement = 2 ideal regular octahedra (7.32772475); no integer count of regular tetrahedra, and V_oct / V_tet = 3.6099, not 4 |
| 4 up-tetrahedra x 3 edges = 12 edges per FCC site | 12 | Lean-proved (`FccUpTetrahedraCounting`), but it is a lattice site, not a three-strand word |
| "3 tetrahedra" for the nucleon | none | no corpus object |

Every row that reaches 12 is q-independent and the products (3x4, 6x2, 2x3x2, 4x3, 2|S_3|) all equal 12, so the count does not discriminate among readings. The 3-strand x 2-tetrahedra product 6 is the nearest corpus-sourced reading of the 6 m_e, but multiplying by the outer 2 is a reading, not a theorem. The corpus FCC count (4 up-tets x 3 edges) gives 12 with the factors the other way round, which shows the integer cannot tell "3 x 4" from "4 x 3".

## 3. Part 2: q-dependent tetrahedron pieces vs s

Preregistered pieces at the muon pin (q0 = 1.10997859564, edge 2 ln q = 0.20868): regular hyperbolic tetrahedron volume V_T (Schlafli integral, validated: edge 30 gives 1.0149416064 = ideal), FCC edge deficit delta, the dihedral shift theta_T(q) - arccos(1/3), h^2, hbar_q^2; multipliers 1, 3, 4, 6, 12. Orientation ratios x/s:

| piece X | value | X / s | ln|X/s| / ln h |
|---|---|---|---|
| V_T(q) | 1.0577e-3 | 2.36 | -0.55 |
| delta | 1.5224e-2 | 34.0 | -2.25 |
| theta_T - arccos(1/3) | -2.5396e-3 | -5.67 | -1.11 |
| h^2 | 4.3706e-2 | 97.6 | -2.93 |
| hbar_q^2 | 9.817e-3 | 21.9 | -1.97 |

0 hits of 25 at the preregistered |ln ratio| < 0.01. The closest trial is V_T x 1, ratio 2.36, a factor 2.4 off, reported only as a scale and not as a candidate (it was found by looking, the volume of one q-tetrahedron has no stated role in the identity). The pieces start at order h^2 to h^3 relative, and s sits at order h^5 to h^6 (s / h^5 = 1.12, s / h^6 = 5.4), so a tetrahedron term would need cancellation through four orders of h. Nothing in the corpus produces that cancellation.

## 4. Part 3: can an integer explain the 12 but not the shortfall?

Yes, that is the structure of the problem. The identity is solved at the proton pin with c = 12, so c reproduces m_p there to 7e-46 m_e (a round trip, not a test). Any integer count n m_e is q-independent, so it moves m_p identically at every pin. The shortfall is the pin-dependent leftover 4.4776e-4 m_e = 11.614 ppb of q0 between the proton and muon pins. So an integer count (3 x 4 or any other) can at most justify why the constant is 12; it says nothing about the 4.478e-4 m_e, which still needs a q-dependent term of that size on either the proton side or the muon side (2.1e-7 relative on `Vol(4_1)/hbar_q^2`). The owner's reading does not touch the muon side at all.

## 5. Classification

- "12 = 3 tetrahedra x 4" as a derivation: scope (a). Not derived; one of at least six integer readings, and the only corpus-proved tetrahedron count that reaches 12 uses 4 x 3 on a lattice site.
- q-tetrahedron pieces as the shortfall: scope (a), 0 of 25 preregistered. The choice of pieces is not exhaustive; this excludes only these.
- Nothing here is a Lean class or a Conditional row; none is warranted until an object produces a term of size 3.7e-5 relative.

## 6. Next steps (not done)

Needs an owner call: attack a derived q-dependent correction on the muon identity (2.1e-7 relative) or on the proton identity (4.478e-4 m_e). Default if nothing is decided: the 12 stays a fitted constant, the 11.614 ppb stays documented.
