---
# qou-bcdrlsnx
$schema: bean/1.0.0
title: Drain the analysis counters added by the Bost-Connes and type III_1 proofs
status: in-progress
type: task
priority: high
created_at: 2026-12-23T05:05:36Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-ifwe
---

Drain the real-analysis counters that the Bost-Connes, Kohno and type III_1 proofs add (issue #17946, branch claude/project-thread-7qhxct).

Expected growth against main at bf165c071f: `transcendental-per-theorem` about +590 (`QOU/Transcendental/MathlibExt/BostConnes` 464, `TypeThree` 79, `Tauberian` 25, `HeckeTemperleyLieb/KZHolonomy/BraidRep.lean` 23), and `coev-routing` +3 (`smoothSum`, `gibbs`, `partition`, which are infinite sums). The exact numbers go here when the ratchet has run on the final head.

Owner ruling 2026-12-19: "Not permanent admit on strangulations. Need to fix once others land."

Drain:
- [ ] Restate the algebraic parts over a generic ring and move them out of `Transcendental`: the Hecke relations and monomials, roots of unity and waves, the sieve sums, the bookkeeping of `Toeplitz.lean`.
- [ ] `TypeThree/Transport.lean`: state `Eig`, `IsProj`, `Indep`, `IsPair` for a `*`-algebra with a positive functional; only the last estimate needs `exp`.
- [ ] `KZHolonomy/BraidRep.lean`: replace the real binders by a generic field where the statement allows it.
- [ ] Run `--shrink` on both baselines.
- [ ] What is left concerns Hilbert spaces, real temperatures and strip functions, which the theorem itself speaks of. List it with reasons and ask the owner about it on a card. Do not write a permanent exception without that answer.


## 2026-12-23, backlog lane 2 (evening)

2026-12-23: measured against main at 9d6d81c4fc: transcendental-per-theorem +566 or slightly more (BostConnes 464, TypeThree 77, Tauberian 25; three files are listed without a number), coev-routing +3. KZHolonomy/BraidRep.lean is NOT changed by the branch and does not count: drop that item from the list above.


## 2026-12-23, backlog lane 2 (evening)

2026-12-23: measured against main at 9d6d81c4fc: transcendental-per-theorem +566 or slightly more (BostConnes 464, TypeThree 77, Tauberian 25; three files are listed without a number), coev-routing +3. KZHolonomy/BraidRep.lean is NOT changed by the branch and does not count: drop that item from the list above.


## 2026-12-23, backlog lane 2 (evening)

2026-12-23: per-declaration reading of the count (audit script on BostConnes, Tauberian, TypeThree): 532 archimedean theorems (statement about norms, real exponents, limits or operators), 69 algebraic, 15 with an algebraic statement and an analytic proof. So moving to Core drains at most about 84; the metric keeps counting the 532, which is the part to put to the owner. Largest algebraic groups: Roots.lean 18 (rt_*, isIntegral_rt, exists_embedding), Weighted.lean 7, Torus.lean 5, KMS.lean 3, LowTemperature.lean 3, Sieve.lean 3, Embeddings.lean 3, TypeThree/Theorem5.lean 5. Do this after the pull request lands.


## 2026-12-23, backlog lane 2 (evening)

2026-12-23: the counters of the next two sets drain here as well: RealNumbers.lean 20, ConwaySurrealField.lean 6 (surreals, #18015), NewtonShell.lean 9, HeliumHartree.lean 14 (helium, #18026). Total with Bost-Connes, type III and the Tauberian file: 615, measured with strangler-ratchet-diff on lane2-surreal.


## 2026-12-23, backlog lane 2 (evening)

2026-12-23 09:05Z (lane 2). Ring rule applied to the Bost-Connes files, commit 6ab05306a2 on lane2-ringpass (bundle ringpass.bundle in the project files, not yet pushed, no PR). Over a commutative ring now: universal property of the cyclotomic ring (RootSystem), periodic functions and the sieve identity (PeriodicFunctions), the Fourier transform on Q/Z (Fourier), and Prop. 18, basis and presentation of the Hecke algebra (HeckeRing). The complex and rational files are special cases of these. All 27 dependent files compile. The measured growth of the analysis counter for the batch on issue #18158 is +197 in 13 files (the card said about 210). Still open here: the drain itself.


## 2026-12-23, backlog lane 2 (evening)

2026-12-23 09:25Z (lane 2). The owner approved the four sets of issue #18158 (card tap 09:11:47Z, DR-1854); the branch is ready (lane2-next, kesten.bundle in the project files) and waits for PR 18038 to merge. The ring pass is issue #18184, read and passed by another thread, on its own card; measured ratchet: no growth beyond the +197 of #18158.

## 2026-12-25 17:5xZ partial claim
Thread "Prove the n = 2 Koszul dual ranks" takes BostConnes/Enveloping.lean only. It restates the algebraic GNS pre-form (pair, form, lmul, preForm, act and their lemmas) over a commutative star-ordered ring in MathlibExt, on branch claude/gns-preform-ring-2026-12-25. The original branch claude/project-thread-7qhxct has been idle since 2026-12-24 07:21Z. Every other item of this bean stays open.

## 2026-12-25 Enveloping part done
Done on branch claude/gns-preform-ring-2026-12-25 (ca61e3ab8b). MathlibExt/GNSPreForm now holds the GNS pre-form over a commutative ring with an involution. BostConnes/Enveloping per-theorem debt went from 46 to 19, and the baseline is lowered. All 15 ratchets are clean against main. A PR awaits the owner's tap. The rest of this bean is untouched.
