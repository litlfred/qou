# The Gibbs state as the vertex state: exact U_q(sl2) test, Haar equality, K versus K^2

**Date:** 2026-12-06 · Scope (a). Nothing wired, nothing Derived, no scorecard change. No measured value enters any statement below.
Preregistration: `computations/probes/gibbs_vertex_state/PREREGISTRATION.md` (committed before the run). Probe and exact output: same directory (sympy, symbolic q).
Lean: `folio/quantum-observable-universe/lean/QOU/Nuclear/GibbsVertexState.lean` (lean-direct exit 0, no `sorry`, axioms propext/Classical.choice/Quot.sound only).

## Answer to the question first
Assume as a Conditional hypothesis H_G that the vertex state is the Gibbs state of K = q^H (weights p+ = q/[2], p- = 1/(q[2]) on V = C^2, product state on V^{(x)n}).
Then **eigenvalues and invariant vectors do not change at all**: the braiding eigenvalues (q three times, -1/q once), the Casimir and Jucys-Murphy spectra and the singlet invariant vector (0, 1, -1/q, 0) are built from the algebra and do not know the state. What H_G changes is **expectation values**: the weight of each isotypic block becomes a quantum-dimension fraction (singlet 1/[2]^2, triplet [3]/[2]^2, in general m_j [2j+1]/[2]^n, summing to 1 exactly), instead of the classical (2j+1)m_j/2^n. Two things come out that are forced inside the mathematics: (1) **the Gibbs weight is the only diagonal weight for which the partial trace of the braiding on the second leg is a scalar (the Markov property), and that scalar is q^3/(q^2+1) = z_D**, the corpus's convention-D Markov parameter; K^2, K^-1, the uniform state and a generic weight all fail. (2) **The exponent 2 is not forced by H_G alone**: it is the number of legs, and appears only if the vertex sits on the extremal vector of V (x) V. A vertex on the singlet gets 1/(1-o^2), not (1+o)^-2.

## Results (all exact; decoys behave as preregistered)
| Prediction | Result |
|---|---|
| P1 eigenvalues / Casimir / JM spectra state-independent | confirmed (Ř eigenvalues {q^3, -1/q}; Casimir two values; JM on V^3: J2 in {q^2, q^-2}, J3 in {q^-2, q^2, q^4}) |
| P2 invariant vector state-independent, unique on V(x)V | confirmed, dim 1, (0, 1, -1/q, 0) |
| P3 block weights | Gibbs: singlet q^2/(q^2+1)^2 = 1/[2]^2 and triplet [3]/[2]^2 (matches). Uniform 1/4, 3/4; K^2, K^-1 (equal to Gibbs on this block because of the symmetry q <-> 1/q of this projector), diag(2,1) 2/9: differ. Sum rule sum_j m_j [2j+1] = [2]^n exact for n <= 8. Note K^-1 coincides with K on the singlet probability; it is separated by P4. |
| P4 Markov partial trace | scalar **only** for D = K (with Ř): value q^3/(q^2+1) = q^2/[2] = z_D. Generic D = diag(a,b): scalar iff a = b q^2. Uniform, K^2, K^-1, diag(2,1): not scalar. With Ř^-1 the scalar is 1/(q^3+q). |
| P5 KMS on End(V) | exact: the KMS relations for flow Ad K have a one-dimensional solution space, spanned by Tr(K .); flow Ad K^2 gives Tr(K^2 .). Lean `kms_forces_gibbs`. |
| P6 exponent | extremal vector of N legs: uniform/Gibbs = (1+o)^-N (N = 1..4 exact); singlet: 1/(1-o^2); zero-weight triplet vector: (q^2+1)^2/(4q^2). |
| Extra | Expectation of the first Jucys-Murphy element J2 on V^3: Gibbs (q^4+1)/(q^2+1) vs uniform (3q^4+1)/(4q^2): a state-dependent mean, same spectrum. |

## Haar equality (Lean, `haar_eq_gibbs`)
Carey-Rennie-Tong (0802.0317) Prop. 1 and eq. (2): h(a*a)+h(b*b) = 1 and h(b*b)(1+Q^2) = 1 (the second is their cited relation, used as hypothesis, not rederived). Lean proves, over any field with q*qi = 1, q+qi != 0: with Q = qi, h(b*b) = gibbsUp q qi = q/(q+qi) and h(a*a) = gibbsDown. So Haar weights at Q equal Gibbs weights at q = 1/Q, and `gibbs_swap` shows q <-> 1/q exchanges the two. Not proved: that the Haar state on the whole C*-algebra SU_q(2) is the unique KMS state (only spin 1/2 is covered; the full statement needs Woronowicz / Klimyk-Schmuedgen, not in the uploads).

## K versus K^2: the convention fixed
Chosen: **K = q^H with H = diag(1,-1), so K E K^-1 = q^2 E; the Gibbs state is Tr(K .)/[2]; modular flow Ad K^{it}.** Reasons, all internal: (i) with the corpus Hecke normalisation (Ř eigenvalues q, -1/q) the Markov property of P4 holds for D = K and fails for K^2 (exact decoy), and its scalar is z_D; (ii) the KMS relation on End(V) for Ad K gives weight ratio q^2, equal to the Haar ratio; (iii) the Haar weights {1/(1+Q^2), Q^2/(1+Q^2)} are the same ratio. Kaad-Senior write the modular twist as k^2 (reported by the proton-12 thread; I did not re-open their text). If their generator is k = q^{H/2} (spin-1/2 weights q^{+-1/2}) then k^2 = our K and there is no discrepancy; if their k = q^H then their twist is K^2 and corresponds to a different flow, which would break the Markov property for this Ř. Which holds is a **normalisation check on their text** (not run). Everything in this audit and the Lean file uses the K above.

## What is derived, what is hypothesis
Derived (math only): the table above; the Gibbs weight is forced by KMS for flow Ad K and by the Markov property; z_D = q p+ follows from H_G plus the Hecke braiding. Conditional (class, no instance): `VertexOnExtremalLegs N`, with theorem `vertexOnExtremalLegs_iff`: it is exactly the OneSidedVertexNormalised-N scaling. The dictionary hypotheses are: (D1) the weak vertex amplitude sits on the extremal vector of V^{(x)N}; (D2) N = 2; (D3) the scored value is the uniform-state value.
H_G alone gives none of D1-D3.

## What is missing and what would push it
1. **D1/D2 (the dictionary).** Why the weak vertex lives on the extremal vector of two legs. A second process with N one-sided vertices (two-neutrino double beta decay would be N = 4) scored the same way separates leg count from d^2. No such process is scored in the corpus.
2. **D3.** Why the scored value is the uniform-state value; this is where the "symmetric average" enters and is independent of the algebra.
3. **Markov vs fused vertex.** The Markov scalar z_D arises from the braiding Ř on V (x) V with one leg traced out. Whether the physical vertex is that traced braiding or a fused (triplet projected) vertex is not decided; the fused vertex would use block weights [3]/[2]^2.
4. **EM vertex.** The Gibbs argument is symmetric in left/right only if p+ = p-; whether the EM vertex carries a handed weight is not settled (PR 12534 found strong writhe 0).
5. **Full Haar/KMS uniqueness on SU_q(2)** and the normalisation of k in Kaad-Senior. Uploads needed: Woronowicz (Twisted SU(2) group, 1987), Klimyk-Schmuedgen (Quantum groups and their representations, Ch. 4), Neshveyev-Tuset (Compact quantum groups and their representation categories) for uniqueness of the KMS state; the Kaad-Senior text already uploaded for k.
6. Not done: Lean for the Markov scalar as an actual partial trace (only the scalar identities are proved: `markov_scalar_entries`, `markov_scalar_eq`); the 4x4 Hecke relation is proved. "Higgs" in the request is read as dictation for **Hecke** (best guess; the Hecke relation is proved).

## Addendum: the two-leg premise (owner, 2026-12-06 17:01Z) and the EM vertex
Premise W2 (Conditional): the weak vertex is a 2-dimensional representation, so it sits on two doublet legs. Lean: class `TwoDoubletLegs b1 b2` (no instance) with `twoDoublet_up_up_iff` (= `VertexOnExtremalLegs 2`), `twoDoublet_down_down_iff` (same at q <-> 1/q), `twoDoublet_mixed_iff` (4 Q_total = Q_scored (q+qi)^2). lean-direct exit 0, no sorry.
**What it settles and what it does not.** The uniform/Gibbs ratio is multiplicative over legs, so with two legs the factor depends only on the leg states: both up (1+o)^-2, both down (1-o)^-2, mixed (any m = 0 vector including the singlet) 1/(1-o^2). W2 closes D2 (two legs) but not D1 (which leg states). The exponent 2 of the one-sided column is the both-up choice.
**New observations (labelled comparison, outside any proof; o = tanh ln q at the proton pin = 0.10396):** (1+o)^-2 = 0.82052 (the scored column); 1/(1-o^2) = 1.01093; (1-o)^-2 = 1.24551.
1. **Tension, not contradiction.** A U_q-invariant coupling of two doublets (the singlet) is bar-even and gives 1/(1-o^2), a +1.1 % move in the wrong direction. The scored column needs a state that is not U_q-invariant (the highest-weight vector), i.e. a handed vertex. So "the vertex is a doublet pair" plus "the vertex is invariant" gives no handed factor; handedness is an extra premise (D1).
2. **Twin direction.** Under this same dictionary (Q_total x Gibbs weight = Q_scored x uniform weight) the left-handed twin is (1-o)^-2 = 1.2455, not the multiplier (1-o)^2 = 0.8029 listed as a backup in PR 12419. The two differ by inversion; the backup is the same word in the opposite dictionary direction (Gibbs over uniform), so it is not the left-handed twin of this column. Flag only; no scorecard change.
3. **EM vertex.** A photon couples to charge, which is a U_q-invariant (weight-0, q-symmetric) pairing of a leg with its dual; by the table such a vertex lies in the mixed sector and carries no handed factor, only the bar-even 1/(1-o^2) if the uniform-to-Gibbs replacement applied at all. This agrees with PR 12534 (EM vertex has no handed factor) and is a reading, not a derivation: the EM insertion on a conjugate pair (leg and dual) has weights p+ and p-, not two doublets, which is exactly the mixed case.
Open: D1 (why highest weight), D3 (why the replacement), and a second scored process with N one-sided legs.
