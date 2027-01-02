---
# qou-flv1
$schema: bean/1.0.0
title: 'States of a strand are its characters; flavour F from the one-generation axiom S1'
status: in-progress
type: task
priority: high
tags:
    - axioms
    - standard-model
    - lean
created_at: 2027-01-01T15:45:00Z
updated_at: 2027-01-01T15:45:00Z
parent: qou-x2v3
---

**Asked by** the owner, 2027-01-01, verbatim, in order: "what does F have to do with V,W,L?"; "F is a character of V?"; "like states allowed on a fundatmental strand are the characters (working in QOU)"; "and does Furey axiom force F?"; "formalize and lean prove all".

**Already settled, do not reopen.** Nuclear and weak isospin "should be different in model" (ruling 2026-12-27). No new strand (taps of 2026-12-29, bean qou-f2dd): no elementary strand contains both right-handed quarks, because L crosses it by one scalar. Crossing direction of F locked to that of colour if one exchange rule acts on all quarks (QOU/StandardModel/N71FlavourDoubletAndCrossingLock.lean, prop:sm-bond-from-colour).

**To prove in Lean.**
1. Over a domain (say which condition is used), q^2 - 1 not zero: every character of O_q(SL_k) is diagonal, with k entries of product 1. All k >= 2. At q = 1 it fails (example). Corpus: the remark on the classical limit (meqou-annexes, appendix-surreals/classical-limit-stpart.md) says it for k = 2.
2. Weight decomposition of the fundamental strand: its k basis states are the k characters; the crossing keeps the total character and can exchange the two strands' characters, and for two lines it cannot.
3. From S1: in Lambda^even(W_x + V_y), with 3x + 2y = 0, the pieces with j = 1 weak strands carry V, those with j = 0 and 2 are the lines 1 and L^(2y). With f = T_3 for j = 1 and f = (j - 1)/2 for j = 0, 2: Y + T_3 = f + (B - L)/2 on all six pieces. Checked by hand arithmetic on all six.
4. On Lambda(V): E = a1* a2*, F = a2 a1 and H = N - 1 form an sl2 that commutes with the weak sl2; the left pair is (2,1), the right pair (1,2). Checked with 4 x 4 integer matrices at q = 1.
5. It is not a morphism of the model: Hom(1, L^(2y)) = 0 unless L^(2y) is trivial, and [N, E] = 2E.
6. At q != 1: does a U_q'(sl2) on Lambda_q(V), commuting with U_q(sl2), exist, and for which q'? State what is forced and what stays chosen. If it fails, prove the failure.

**Then** page text for the owner: the proposition, a remark marked as a reading ("the definite states of a fundamental strand are its characters"), and wording for N71 and def:nuclear-isospin. No new definition. Nothing lands before the owner has read it.

**Generality (owner, 2027-01-01, verbatim): "pull back all you can to QOU/inpput datum to a QOU.... so SM is just an instance".** State everything for a general datum: independent fundamental strands Y_i of degrees k_i, lines L_a, integer charges. The Standard Model is one instance file: degrees (2, 3), one line, 3x + 2y = 0. Each special result says which number it uses (2, 3 or 2 + 3 = 5). Page text: the general proposition in meqou-foundations, the SM case a corollary that links to it. Worker: session_01EucfRnEmnZw1188mv9C5Em.

## 2027-01-02: how an up and a down quark cross (entered by swarm manager #2)

Owner, verbatim: "prbably first, keep open. may be average according to characters (which may be trivial in this case but not general QOU models... investigate)"; and "quarks, protons etc all need to follow generic QOU model rules that are then applied to SM". Working answer: by sigma, like two equal quarks. Not a ruling.

Result of session_01EucfRnEmnZw1188mv9C5Em (note character-average-of-a-crossing in litlfred/qou#22783, with the checker): for two strands the average according to characters is sigma itself in every QOU; from three like strands on it is a number for each shape; in the nucleon that number is (q - 1/q)/2 for every pair of quarks, so proton and neutron agree and the order of the quarks does not matter. The averaged letter of proton-neutron pairs, (sigma + 1/sigma)/2 = [2]/2 times a flip, does not come out of any reading tried: it stays a named choice and is not derived.

### 2027-01-02, 10:36Z: corrections and the confinement level (swarm manager #2)

- Correction after the checker's reading (litlfred/qou#22783, head bd5aea8d75): (sigma + 1/sigma)/2 IS an average, over the mirror symmetry (q to 1/q, sigma to its inverse); the named choice is to use it at proton-neutron pairs and not at equal pairs. On two strands the average according to characters returns whatever is put in, so it does not decide between the options; the first option rests on N71 and on up and down being two states of one strand.
- Owner, verbatim: "So the average can stay only as a named exception for nuclei.---> can it happen at the GS confinement level?   before that we need to do all the ocmbinat choices of combining input/output strands as the replacement for average... we did something like this ialready" and "and if confined within a leval (e.g. nucleon, molecule, brick) then you can just do simple average b/c you dont need to worry abuot strand interaction below the confinemnet levle... they are autmoatically averages". Being worked out by session_01EucfRnEmnZw1188mv9C5Em: inside a body with End = scalars every process is its average; with a free label (nucleon: isospin) the result is a + bS. Earlier work: computations/probes/input_alignment_averaging, docs/audits/2026-12-27-contact-between-nucleons.md.

## 2027-01-02 11:05Z, swarm manager #2 (qou-sw31)

Averages inside a body (#22783, draft, head ca3bee6d88; checker reading asked, not done): author reports Lean for every number of strands over a commutative ring (SumOverJoinings: joinings_strand, joinings_sq, joinings_volume, joinings_mul_other; ConfinedBodyAverage.inner_value_is_trace), no sorry, QOU.lean not built as a whole. Page text drafted in docs/plans/2027-01-02-page-text-averages-inside-a-body.md: one general proposition, one nucleon remark. Goes on an owner card after the checker. The statement holds for colour, not for the proton/neutron label.
With spin left out the first body neutral in the label is one proton and one neutron (isospin 0); argument only, not in Lean.
Proton-neutron letter: the owner answered the card with another message, so NOT decided; the average stays as a named exception. Do not ask the same card again.
