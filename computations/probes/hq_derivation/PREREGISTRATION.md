# Preregistration: derivation attempt for conj:hilbert-series-vertex-weight (written BEFORE any probe run)

Date 2026-12-06. Scope (a)/(b) as stated per item. Exact sympy / Fraction only, no floats, no measured value anywhere.
Status of every outcome: at most Conditional, never Derived. PR 12419, the N-table and the scorecards are not touched.
No target value (F_req, AME, CODATA, PDG) is read or compared. The neutron thread's fixed null set N = 12 is not
enlarged here: nothing in this document is scanned against any observable. If any thread later scans an item below it
must add it to its own null set (items marked [new candidate]).

Disclosure: H_q is a post-hoc candidate relative to the neutron thread (see H_PREREGISTRATION.md section 0). This file
does not change that.

## Part 1. Which step is axiom-level?
Axiom inputs allowed: Hecke relation (s-q)(s+1/q)=0; Wedderburn H_n(q)=sum_lambda M_{f^lambda}; Schur-Weyl with
<=2 rows <-> U_q(sl2) spin n/2, dim_q=[n+1]; the 2-row truncation (column of height 2 is the trivial q-determinant).
Predictions:
 P1.1 The one-row blocks (n) (f=1, sigma=q) have q-dimension [n+1], and the Pieri rule with det=1 forces
      [2] d_n = d_{n+1} + d_{n-1}; hence sum d_n t^n = 1/(1-[2]t+t^2). Exact, all n checked to 20.
 P1.2 The t^2 coefficient (the o^2 term of 1+h+o^2) equals qdim(Lambda^2 V), and is 1 exactly because of the 2-row
      truncation. With qdim(Lambda^2 V)=c the series is 1/(1-[2]t+c t^2).
 P1.3 The FULL Schur-Weyl series (all strands, multiplicities f^lambda) is sum_n [2]^n t^n = 1/(1-[2]t), which at
      t=-o, [2]o=h is 1/(1+h) with NO o^2 term; the two are related by the Catalan substitution u=t C(t^2):
      1/(1-[2]t) = C(t^2) * sum_m [m+1] (t C(t^2))^m. Checked as exact series to order 16.
 P1.4 The Hecke-generator eigenvalues (q,-1/q) give a DIFFERENT Molien series 1/(1-h t-t^2) (complete symmetric
      functions of the sigma-eigenvalues); it equals the K-weight series at s=q/j, t=j u, j^2=-1.
      [new candidate, call it H_sigma; decoy for H_q]
 P1.5 NOT axiom-level (predicted): (i) that the vertex weight is a graded character at all, (ii) that t=-o with
      o=tanh(ln q), (iii) that the coefficient sequence is the one-row sequence rather than the TL/Catalan one.
      These three are the real gap.

## Part 2. FGL / bar / braid covariance of H_q (exact)
 P2.1 [n+1]_{1/q}=[n+1]_q and [n+1]_{-q}=(-1)^n [n+1]_q, hence H_{-q}(o)=H_q(-o) and H_{1/q}(o)=H_q(o) as series.
 P2.2 o(1/q)=-o(q), o(-q)=o(q). So at evaluation o=tanh, the bar involution acts on H_q as q->-q, which FIXES o.
      Prediction: H_q is NOT a function of o alone (H(q)!=H(-q) at equal o when h!=0); (1+o)^-2 is.
 P2.3 H_q is not a character of G_m (H_{qq'} != H_q H_q' at o''=o+o'); (1+o)^-2 is not either (H3 of
      H_PREREGISTRATION already). Neither is selected by FGL invariance.
 P2.4 H_q(o) H_q(-o) is bar-even; the left twin H_L=1/(1-h+o^2)=H_q(-o) at evaluation.
 P2.5 Braid relation: no braid-move (Reidemeister II/III, Markov) acts on H_q because it is a number attached to q,
      not to a word; the only braid-side datum is the pair of sigma-eigenvalues, which give H_sigma not H_q. Predicted
      negative: Hecke relation alone does not give H_q.
 Decoys that must FAIL: (a) coefficients n+1 kept at q != 1, (b) [n+1]_{q^2}, (c) H_sigma used as if it were H_q.

## Part 3. Averaging rule R_k(W) = (avg/W)^k, structural only
 Candidates for W: W1 = H_q-based (W = 1/H_q... stated per item below), W2 = (1+o)^-2 based. Tests (no data):
 S-a  R_k(W)=1 at o=0 (symmetric point). S-b  bar-covariance: R(W_L)=bar R(W_R) and product R_L R_R bar-even.
 S-c  composition: does R compose under the hyperbolic law o+o'? Prediction: (1+o)^k composes only up to the
      Mobius correction 1/(1+oo'); H_q does not compose at all.
 S-d  classical limit q->1 agrees; first difference of ln H_q and ln (1+o)^-2 at lambda^3 (already in H_out.txt).
 Fail rule: any prediction false is reported as false.
