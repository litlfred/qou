# S3 (three generations premise) and S6 (V-A) closure attempt, 2026-12-13

Scope (a) record. No content block, Lean file or number changes. Beans: qou-x4qm, qou-xtcl, qou-gen3 (S3); qou-hlx7, qou-h0zz (S6). Register: `sm-closure/2026-12-12-sm-gap-register.md` rows S3, S6.

## Ownership checked first

PR 13467 (branch `claude/null-homology-premise-2026-12-11`, `ColourSingletNullHomology.lean`) is owned by an outside project thread (opened for Carl). This work does not touch it and does not duplicate its Lean. It only adds an isotypic probe on top of its stated result.

## Literature first

Library grep (`library/*/summary.json`, `INDEX.md`) for chiral fermion, V-A, Georgi, anomaly, weak interaction returned no ingested source on the Standard Model fermion representation. External prior art, recalled and not ingested (arxiv.org is blocked here, so unverified against the text): Baez and Huerta, "The Algebra of Grand Unified Theories" (the fermion content as 5-bar plus 10 of SU(5), which is the Georgi-Glashow slot assignment the PR uses); Georgi and Glashow 1974. Nothing recalled derives the left-only coupling from braid or Hecke data. Ingestion of Baez-Huerta is a follow-up that needs the arxiv allowlist.

## S3: what the colour-singlet reduction leaves

Preregistered before running: P1 trivial S3 multiplicity in (W tensor sgn) restricted to S3 is 0; P2 the restriction to S3 x S2 is std(x)1 + sgn(x)1 + sgn(x)sgn; P3 consequence below.

Measured (`computations/probes/sm_closure/s3_colour_isotypic_h1_probe.py`, exact integers, 120-element S5):

- P1 holds: trivial multiplicity 0. This reproduces PR 13467 independently by characters.
- P2 as written FAILED on one label. I had std(x)1; the correct term is std(x)sgn2 (the permutation module of the weak pair contributes a sign on the weak S2 once twisted by sgn of S5). Corrected decomposition, verified: (std colour, sgn weak) + (sgn colour, sgn weak) + (sgn colour, trivial weak), dimensions 2+1+1.
- P3 consequence: H^1(Sigma_4) of the standard type has no colour-trivial summand at all. So "lepton component is null-homologous" is not an extra physical premise once "colour singlet" means S3-invariant: it is the statement that every colour-invariant class is zero. It is automatic, and also uninformative: H^1 carries no generation information in the lepton sector. The three-generation count therefore cannot come from H^1 of Sigma_4; it has to come from the even-ladder argument (prop:three-generations-even-ladder) with the T(2,n), odd n at most 7 constraint.

What remains a premise is exactly the slot assignment (leptons sit on the weak pair, quarks carry the colour triple). That is the conditional definition `StrandSlotSeparatesGen1`. It is tied to axiom 5 (weak doublet rank 2) and N34 (colour rank 3), which are framework choices. Tier: S3 stays Conditional; this record narrows what it is conditional on and adds no instance.

## S6: what is and is not derivable

No new mathematics. Established by earlier work (beans qou-hlx7, qou-h0zz): the one-sided vertices W_L = q^-1 J and W_R = q J are forced given the chosen eigenline (not a letter); the flip sigma to sigma^-1 swaps them; an equivariant cone-point assignment cannot select the bit (`ConePointChiralityBit.lean`); only the orientation of q (which crossing carries weight q) carries it. The only relative, convention-free statement is: with one global bit, flip sends the left-handed particle vertex to the right-handed antiparticle vertex. A per-fermion bit would add four free bits (u, d, e, nu) and is what the register calls a missing braid word per chiral fermion. The absolute bit stays a convention (scope b inside the algebra). The basepoint orbit idea is not tested here: no preregistered observable distinguishes the two orbits without an input from outside the algebra.

## Options for the owner (nothing is applied)

1. Keep S3 and S6 as Conditional and record the P3 consequence in the generation block (recommended, judgement): it costs a remark, risks nothing numeric, commits to treating generations as not seen by H^1.
2. Drop the null-homology premise from the generation proposition's hypotheses, since it is automatic given the slot assignment: smaller hypothesis list, but changes a proposition and waits on PR 13467.
3. Leave as is: this audit stays a record.

Default if unanswered: option 3.

## Addendum: input from the flavour-texture thread (PR 14089, bean qou-osvc), reported, not re-run here

S5 acts on H^0(K) of Bring's curve as V4 tensor sign. Restricted to A5 it stays irreducible of dimension 4, so there is no 3-dimensional generation summand and no golden-ratio route. A 3-dimensional summand (the octahedral 3') appears only after choosing a point stabiliser S4, where H^0(K) = sign + 3'. Probe on their branch: `computations/standard_model/flavour_residual_symmetry_bring_probe.py`. With the S3 finding above, any generation basis (S4, bean qou-pj82) needs a named premise choosing that S4. This note was meant for the qou-pj82 bean; the beans push conflicted repeatedly, so it is recorded here.
