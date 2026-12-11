# PRE-REGISTRATION: colour A₂ follow-ups (two traces; Weyl group S₃ on the vertex)

Date 2026-12-07. Branch `claude/colour-a2-followups-mflmwf`. Issue #12650; follows PR #12664
(`computations/probes/colour_w_a2_spider/RESULT.md`). Owner card tap 06:47Z "Do all of these".
Committed before the probe is written; results go to `RESULT.md`.

## 0. Literature and prior state

- PR #12664: the Levi object W = V ⊕ det⁻¹ carries a faithful monoidal A₂ web subcategory; its
  circle is [3]_q only with the pivotal diag(q², 1, q⁻²) = q^{U(1) charge}·K_{sl₂}.
- Grading twists of a pivotal structure (Etingof–Gelaki–Nikshych–Ostrik, *Tensor categories*,
  §4.7): two pivotal structures differ by a monoidal automorphism of the identity functor, i.e. a
  character of the universal grading group.
- Jimbo (1986) and Kassel, *Quantum Groups*, GTM 155, ch. VIII, XVII: the gl_N R-matrix on
  span(e_i⊗e_j, e_j⊗e_i), i ≠ j, has eigenvalues q and −q⁻¹; a braiding in Rep U_q(gl₂) between V
  and a one-dimensional object is a scaled flip, eigenvalues ±s.
- Lusztig, *Introduction to quantum groups* (1993), ch. 39: at generic q the Weyl group acts on
  U_q(g)-modules only through the braid group operators T_i, with T_i² ≠ 1.
- Bean `qou-mdod`: does the S₃ deck group of the Bring cover realise W(SU(3)) = S₃?

## 1. Revision of the audit's prediction before computing

The audit of PR #12664 (§4) predicted "no" for: *does a Markov trace exist that is convention D
on V^⊗n and the z₃ pivotal on W?* On reflection, before any computation: the z₃ pivotal restricted
to V is (q·λ) K_{sl₂}, so on V^⊗n the pivotal trace is (qλ)^n times the convention-D trace and
the *normalised* Markov trace and its Markov parameter are unchanged. The prediction is therefore
revised to **yes on the V-tower**, and the obstruction is predicted to move to the braiding (T2).

## 2. Tests

**T1 (two traces on the V-tower).** For n ≤ 4, H_n(q) acting on V^⊗n by the sl₂ Ř-matrix.
Compute the normalised trace τ_n(x) = tr(g^{⊗n} x)/tr(g^{⊗n}) for g = K and g = qλK
(λ a free symbol) on a basis of H_n, and the Markov ratios τ_{n+1}(x σ_n)/τ_n(x).
Prediction: identical for all x, all n ≤ 4.

**T2 (is the colour W a Hecke strand in the aether?).** In Rep U_q(gl₂), W = V ⊕ L, L = det⁻¹,
with braiding c = (U(1) bicharacter x^{mn}) · (sl₂ braiding). Compute the eigenvalues of c_{W,W}
on W⊗W with x free. Prediction: for generic q no value of x gives at most two eigenvalues, so
H_n(q) does not act on W^⊗n through the aether's braiding; it does with the gl₃ Jimbo braiding,
which is not a braiding of Rep U_q(gl₂).

**T3 (Weyl group S₃ on the A₂ vertex).** Let v₃ be the q-antisymmetriser in (ℂ³)^⊗3 (the A₂
source vertex) and let S₃ permute e₁, e₂, e₃. Prediction: σ·v₃ = sgn(σ)·v₃ only at q² = 1;
for generic q only the identity fixes the line of v₃. Also: the Lusztig operators T₁, T₂ on
ℂ³ satisfy the braid relation and T_i² ≠ ±1 (so they generate B₃ not S₃) at generic q, while
T_i² acts on the weight spaces of ℂ³ by scalars in {±1, ±q^k} that we record exactly.

## 3. Verdict rules

- T1 passes if all differences vanish identically in ℚ(q, λ).
- T2 passes (as a negative for the aether braiding) if the eliminant forces q² = 1 or a
  degenerate x for ≤ 2 eigenvalues.
- T3: report exactly; any S₃ realisation of W(A₂) on the q-vertex is a selection.
- Nothing is wired. Any change to N34 goes to an owner card.
