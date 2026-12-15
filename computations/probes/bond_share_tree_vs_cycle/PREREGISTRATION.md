# Preregistration: bond weight on a tree bond versus a cycle-closing bond (bond-share conjecture)

Date: 2026-12-15. Written and committed before the probe first runs.
Target: `conj:bond-share-is-contact-count` (bean qou-iqgk).

## Question

The conjecture says every bond carries one share, whatever the degrees of its two
nucleons. The corpus does not define "share" from the trace. This probe tests the
one reading the trace does define: the factor by which a bond letter multiplies the
Ocneanu (vacuum-ring) Markov trace,

    factor(x, L) = tr(x · L) / tr(x).

## Setup (exact, no measured values, no float)

- Iwahori–Hecke algebra H_n over Q(q, z), basis T_w (w in S_n), relation
  g_i² = (q − q⁻¹) g_i + 1; g_i⁻¹ = g_i − (q − q⁻¹).
- Ocneanu trace: tr(1) = 1, tr(a g_{n-1} b) = z tr(a b) for a, b in H_{n-1}.
  q and z are independent symbols (generic), then the specialisation z = q³/(q² + 1)
  the corpus uses, as a second check.

## Hypotheses and predictions

H1 (tree bond, any attachment). For every basis element x and every basis element v
of H_3, tr(x · v⁻¹ g_3 v) = z · tr(x) in H_4, and the same with g_3⁻¹ and factor
z − (q − q⁻¹). Special cases: the letters L_j = c_j g_j c_j⁻¹,
c_j = g_3 g_2 … g_{j+1}, j = 1, 2, 3, which bond a fresh strand 4 to old strand j
(so to a nucleon of any degree). Prediction: holds identically (it should follow from
the trace property and the Markov rule).

H2 (cycle-closing bond). In H_3 take the path word x = g_1 g_2 (bonds 1–2, 2–3) and
the closing letters C ∈ {g_1, g_2, g_1⁻¹ g_2 g_1, g_2 g_1 g_2⁻¹}. Prediction: for at
least one closing letter tr(x C) / tr(x) − z is not identically zero, both for generic
z and at z = q³/(q² + 1). Also the double bond x = g_1, C = g_1:
ratio = (q − q⁻¹) + 1/z, which equals z only at z ∈ {q, −q⁻¹}.

## Decision rule

- H1 passes for all 72 (x, v) pairs in both signs: the forest statement goes to Lean
  as a theorem (ring-first, any Markov trace).
- H2: every closing letter whose ratio is identically z is reported as such. A single
  letter with ratio ≠ z is a counterexample to "degree independence" for the trace
  reading on cycles; it is not a statement about the scored binding share.

## What this probe cannot decide

The scored row's share is a classical budget weight, not a trace factor; this probe
says nothing about s = 1/2 versus s = 1/4. That is the port-budget question, handled
in Lean as a consistency lemma, not here.

## Amendment 1 (2026-12-15, before the run): cycles of length k = 3, 4, 5

Written and committed before `probe_cycles.py` first runs.

Path on strands 1..k: x_k = g_1 g_2 … g_{k−1} (bonds i–(i+1)). Two closing letters:

- D_k = g_1 (second bond on strands 1–2, a 2-cycle in the multigraph);
- C_k = c g_1 c⁻¹ with c = g_{k−1} … g_2, the crossing of strand 1 with strand k (the k-cycle).

Predictions.

- P-D (derived by hand from the trace property and the quadratic relation):
  tr(x_k D_k)/tr(x_k) − z = (1 + (q − q⁻¹) z − z²)/z = −(z − q)(z + q⁻¹)/z for every k.
- P-C: for k = 3, 4, 5, tr(x_k C_k)/tr(x_k) − z is not identically zero, and its numerator
  is divisible by (z − q)(qz + 1).
- Exploratory, no predicted direction: the size of the C_k defect at the corpus value
  z = q³/(q² + 1), evaluated at the exact test point q = 2 (a test point, not a measured
  value), as k grows. If it shrinks toward 0, a restatement "degree independence holds up to
  a defect that vanishes with cycle length" becomes a candidate to put on a card; if not, not.
