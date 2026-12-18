# How many terms does the Standard Model have, and what would "exhausted" mean? (2026-12-13)

Owner ask (verbatim): "We should also have an agent working on finding the number of terms so that we know that we have exhausted."

Nothing here is Derived, and no measured value enters any proof. This is a counting audit with a literature section. It compares an external count with the QOU SM-36 catalogue.

## Literature first (what was actually read)

Read this session through the WebFetch tool (arxiv.org is blocked for the shell; the fetch tool returned stored copies):

| Source | What was read | Status |
|---|---|---|
| Henning, Lu, Melia, Murayama, arXiv:1512.03433, "2, 84, 30, 993, 560, 15456, 11962, 261485, ...: Higher dimension operators in the SM EFT" | the title sequence, read as one-generation counts at d = 5, 6, ..., 12, **including Hermitian conjugates** | title and abstract only; the per-n_f tables were not read |
| Grzadkowski, Iskrzynski, Misiak, Rosiek, arXiv:1008.4884 (Warsaw basis) | 59 = 15 + 19 + 25 independent d = 6 operators (0, 2, 4 fermion fields), baryon number conserved, flavour and h.c. ignored; 4 more four-fermion operators if B is violated | abstract only |
| DsixTools, arXiv:1704.04504, Appendix A | with three flavours the d = 6 Lagrangian "contains 1350 CP-even and 1149 CP-odd operators" (2499 in total); without flavour 59 operators carry 76 real coefficients | one fetched sentence |

Not verified here, so do not quote: the "3045 with baryon-number violation" figure, the n_f = 3 counts at d = 5, 7, 8, and the gap-table figures for "no derivatives" Hilbert series (d=4: 7, d=6: 45). Those need the HLMM tables.

Consistency check that does hold: the one-generation 84 at d = 6 is 76 (the 59 B-conserving operators counted as real parameters) + 8 (the 4 B-violating operators counted with h.c.). That decomposition is my reading, not a quoted statement.

## The counts, by level

"Term" must be pinned down before it can be counted. Four different things are called terms:

| Level | Object counted | Number | Basis |
|---|---|---|---|
| L4 classes | gauge-invariant renormalisable operator classes, flavour-blind, with nu_R | 27 | QOU's own enumeration (4 gauge + 6 kinetic + 10 gauge-current + 3 Higgs + 4 Yukawa). Independent cross-check below. |
| L4 parameters | free parameters of the renormalisable theory | 19 (no neutrino masses, incl. theta_QCD); 26 with Dirac neutrino masses and PMNS | standard textbook count; not fetched this session |
| L5 | Weinberg operator (LH)^2 | 1 class (2 with h.c., HLMM one-generation); 6 complex entries for three generations (symmetric 3x3, my count) | HLMM title for the 2; the 6 is derived by me |
| L6 | Warsaw basis | 59 classes, 76 real parameters (one generation); 2499 real parameters, three generations, B conserved | Grzadkowski et al., DsixTools |
| L7 and up | HLMM one-generation counts | 30, 993, 560, 15456, 11962, 261485 at d = 7..12 (with h.c.) | HLMM title |
| All orders | | unbounded: the sequence grows without bound | |

Cross-check of the 27 against textbook content (flavour-blind): gauge kinetic terms 3 plus theta_QCD = 4; fermion kinetic Q, u, d, L, e, nu_R = 6; gauge couplings of the fermions (Q: 3, u: 2, d: 2, L: 2, e: 1, nu_R: 0) = 10; Yukawas for u, d, e and the nu_R/seesaw = 4; Higgs sector 3. That reproduces the 4 + 6 + 10 + 3 + 4 split exactly. It is the same bookkeeping as QOU's, so it checks the arithmetic of the split, not independent completeness. Open point: whether the three Higgs rows H[(3);0,2,4] are the Higgs kinetic term, the mass term and the quartic, or something else, I did not establish. A textbook count has kinetic, mass and quartic as three terms, which would match if row 21 is the kinetic term (as the Lean constructor name `higgsCovariantKinetic` suggests).

## What "exhausted" can mean as a checkable statement

Each of these is a finite, decidable equality. Pick the level; a bare "exhausted" is not checkable because the all-orders count is infinite.

| Claim | Check | Count QOU would need |
|---|---|---|
| E4: every renormalisable gauge-invariant term | a Hilbert-series (Molien/Weyl) count at d <= 4 for the field content equals the catalogue | 27 classes (flat, one generation) |
| E5: plus d = 5 | the catalogue contains the Weinberg class | 28 classes |
| E6: plus all d = 6 | catalogue contains all 59 Warsaw classes | 27 + 1 + 59 = 87 classes, or 76 real parameters one generation |
| E6 flavoured | 2499 real parameters, three generations | |
| E-all | impossible as a finite count | |

Note the SM-36 theorem, as stated, is a statement about the catalogue O_QOU under G_local; its own text says "without importing textbook particle lists". It is therefore not a completeness statement against the SMEFT counts above, and the gap table records that no completeness theorem against a Hilbert series exists yet.

## Coverage of the SM-36 table (sources: `docs/coordination/owner-rulings.md` 2026-12-09, `gqou-multiindex-transfer-and-quantum-pressure-unification.md`, `/mnt/project-files/sm36-audit/lean-inventory.md`, `/mnt/project-files/sm-completeness-infra/gap-table.md`)

| Level | External count | In SM-36 | Covered | Comment |
|---|---|---|---|---|
| L4 classes | 27 | rows 1-27 | 27 / 27 | matches by the cross-check above; rows are labels plus counting in Lean (Lean inventory: no Lagrangian is defined for rows 1-27) |
| L5 | 1 | row 30 (Weinberg, jet form) | 1 / 1 as a class | row 30 isolates (LH)^2 as the unique Delta L != 0 d = 5 singlet by a finite decide |
| L6 | 59 | row 31 (Pati-Salam four-fermion) at most; row 32 is a three-body contact, not a Warsaw class | at most 1 / 59 (about 2 %) | the mapping of rows to Warsaw classes is not established, so 1 is an upper bound |
| Beyond SM | not an SM count | rows 28, 29, 32-35 | n/a | 6 further BSM rows plus row 30/31 make the 8 "active beyond-SM" rows; row 36 is a neutral kernel |
| L7+ | 30, 993, ... | none | 0 | |

So "the 36 terms" are not 36 of anything the SM enumerates: 27 are the renormalisable SM, 1 to 2 touch d = 5 or d = 6, and the rest are QOU additions. Against E6 the catalogue is incomplete by at least 58 of 59 classes. Against E4 and E5 the counts agree.

## What to do next (suggested, none done)

1. Fix the level the owner means by "exhausted" (E4, E5 or E6). My recommendation, as judgement: state E4 + E5 as the target (28 classes), since those are the only levels where a finite count is already matched.
2. Read the HLMM tables for n_f = 3 and for the B-violating and derivative-free counts, to replace the unverified rows.
3. Sibling threads on the Hilbert-series count and the term ledger should supply the Weyl-integration part; the Mathlib gap table says the non-abelian projection is the missing piece.
4. Map rows 28-36 to Warsaw classes explicitly, so the 1 / 59 bound becomes an exact number.
