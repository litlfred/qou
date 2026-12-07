# F12k pre-registration: an object-valued mass in K₀(Rep U_q(sl₂)), and the classification of its states

Written 2026-12-01, before any computation. Owner, verbatim: *"and mass functor should take
vlaues in su_2q or so?"* and *"this is like eigenvalues for a multidim mass functopr that
collapses in archimedian?"*. Rules: formalise first (#10604); no new choices; any choice
encountered is reported as a choice.

Formulation: M(W) ∈ K₀(Rep U_q(sl₂)) ⊗ R, expanded over the irreducible classes [V_k] (the
colour slots k). A scalar mass is φ(M(W)) for a state φ, i.e. an additive map with φ[V₀] = 1.
Clebsch–Gordan: [V₁][V_k] = [V_{k+1}] + [V_{k−1}].

Claims, with tests fixed now. Lean comes first; numerics only afterwards.
- S1 (multiplicative states). A state that respects the K₀ product is determined by
  δ = φ[V₁], with φ[V_k] = [k+1]_δ (Chebyshev). FORCED by multiplicativity alone, given δ.
- S2 (pivotal / ribbon). The pivotal (quantum) dimension is δ = q + q⁻¹, giving
  φ[V_k] = (q^{k+1} − q^{−(k+1)})/(q − q⁻¹) = qdim V_k. Its normalised form on End(V₁^{⊗k}) is
  the Markov value τ(P_k) = [k+1]/[2]^k.
- S3 (q = 1). δ = 2 gives φ[V_k] = k + 1, the classical dimension (S2 at q = 1).
- S4 (Frobenius / symmetrising). τ₀ lives on each H_n, not on K₀. It is forced by the
  symmetrising-form axiom τ(T_w) = δ_{w,1}, and gives 1/P_{S_n}(q²) on the symmetric sector
  (F12h, F12i). Test whether it is multiplicative on K₀; expected: it is not a ring state.
- S5 (coincidence at q = 1, as the lead asked). Test whether τ₀ and the dimension state agree
  at q = 1. Expected: qdim → classical dim coincide, but τ₀ → the regular trace of S_n, which
  differs from the normalised dimension state (n = 2: 1/2 vs 3/4). If so, "they coincide at
  q = 1" is REFUTED for τ₀ and holds only for qdim versus classical dim.
