# RESULT: colour A₂ follow-ups

Preregistration `PREREGISTRATION.md` (commit 5e6e1e85e). Probe `followups_probe.py`, output `probe.out.json`.
Exact over ℚ(s, λ, x) with q = s²; no floating point. All three preregistered predictions held,
including the revision in §1 made before computing.

## T1. Two traces on the V-tower: compatible

For n = 2, 3, 4 the normalised traces τ_n(x) = tr(g^⊗n x)/tr(g^⊗n) for g = K (convention D)
and g = qλK (the z₃ pivotal restricted to V, λ free) agree on every basis element of H_n(q)
acting on V^⊗n, and both Markov ratios are the single value q³/(q² + 1) = z_D.
So the z₃ pivotal on the Levi colour object W = V ⊕ det⁻¹ **restricts to convention D on the
V-tower**. The audit's earlier "no" (PR #12664, §4) was wrong; it was corrected in the
preregistration before this run. The trace is not the obstruction.

## T2. The colour object is not a Hecke strand of the aether

In Rep U_q(gl₂) with braiding (U(1) bicharacter x^{mn}) × (sl₂ braiding, either R or R₂₁⁻¹),
c_{W,W} has eigenvalues {x s, −x s⁻³} on V⊗V, ±x⁻² on V⊗L ⊕ L⊗V and x⁴ on L⊗L.
At most two distinct eigenvalues forces (s − 1)(s + 1)(s² + 1) = 0, i.e. **q² = 1**, for every x
(Gröbner bases in `probe.out.json`). So for generic q the aether's own braiding does not make
W^⊗n a Hecke module, and H_n(q) reaches W^⊗n only through the gl₃ Jimbo braiding, which is not
a braiding of the aether category. **This is now the obstruction**, not the pivotal structure.

## T3. Weyl group S₃ on the A₂ vertex

- Every non-identity permutation of e₁, e₂, e₃ moves the line of the q-antisymmetriser v₃;
  the line is kept only when (s − 1)(s + 1)(s² + 1) = 0, i.e. q² = 1.
- Lusztig's operators T''_{i,1} (Lusztig 1993, 5.2.1) on ℂ³ satisfy the braid relation, act on
  (ℂ³)^⊗3 through the coproduct, and fix v₃ exactly. But T_i² = diag(−q, −q, 1) on ℂ³, so they
  generate the braid group B₃, not S₃, for generic q.
- So W(A₂) = S₃ acts on the q-deformed colour vertex only through B₃. A deck group S₃ (bean
  `qou-mdod`, Bring cover) would have to act through the quotient B₃ → S₃, which is not a
  symmetry of the q-vertex. Reading only; the Bring cover itself was not computed here.

## Consequence for N34

The Levi colour object W = V ⊕ det⁻¹ carries the A₂ webs (PR #12664) and a pivotal structure
compatible with convention D on the V-tower (T1). What it lacks is a Hecke braiding from the
aether (T2). Any restatement of N34 as "the Levi W" must therefore add the gl₃ braiding as part
of the datum. That is the owner card.
