# M_tower F12k: the mass as an element of K₀(Rep U_q(sl₂)); "which trace" becomes "which state", with its forcing axiom

2026-12-01. Owner, verbatim: *"and mass functor should take vlaues in su_2q or so?"* and
*"this is like eigenvalues for a multidim mass functopr that collapses in archimedian?"*.
Formalised first (#10604). Pre-registered in `computations/probes/mtower/f12k_preregistration.md`.
Lean: `f12k_k0_states.lean`, lean-direct exit 0, standard axioms only, no sorry. No new choice is
made; the choices that exist are named below. Coordinated with F3c, which takes Koide and the
Schur–Weyl dictionary.

## Formulation

M(W) ∈ K₀(Rep U_q(sl₂)) ⊗ R = ⊕_k R·[V_k]. Its components are the colour slots k (the
"eigenvalues" of the owner's multidimensional mass). A scalar mass is φ(M(W)) for a state φ,
an additive map with φ[V₀] = 1. The archimedean collapse is the passage from the K₀-valued
mass to one scalar by a choice of state.

## Classification by forcing axiom

| state | where it lives | forcing axiom | value on [V_k] or the symmetric sector | Lean |
|---|---|---|---|---|
| multiplicative (ring) state | K₀ | respects Clebsch–Gordan [V₁][V_{k+1}] = [V_{k+2}] + [V_k] | [k+1]_δ, δ = φ[V₁]: **forced** by δ alone | `multiplicative_state_forced` |
| quantum dimension | K₀ | multiplicative + pivotal (δ = q + q⁻¹) | (q^{k+1} − q^{−(k+1)})/(q − q⁻¹) | `qdim_bridge` |
| Markov / closed-link trace | End(V₁^{⊗k}) | the quantum dimension, normalised by δ^k (Markov property, z_D) | τ(P_k) = [k+1]/[2]^k | F12c, F12h `trz_e_D` |
| classical dimension | K₀ | multiplicative + δ = 2 (q = 1) | k + 1 | `classical_dim` |
| Frobenius / Plancherel τ₀ (= Molien) | each H_n, not K₀ | symmetrising form τ(T_w) = δ_{w,1} | 1/P_{S_k}(q²) on the symmetric sector; Molien m_λ in general | F12h `trz_e_eq_iff`, F12i |

So the open choices in the tower are exactly **which state**, plus **which axiom** that state
obeys:
- the mass and binding use the pivotal multiplicative state, normalised (Markov, z_D);
- the colour slot uses the symmetrising (Frobenius) state τ₀, which by F12i is the ruled
  Molien measure;
- the q = 1 open-strand / Koide reading uses the classical dimension.

τ₀ is not a ring state on K₀. It is a trace on each Hecke algebra H_n, so it cannot arise as
φ of the K₀-valued mass. It belongs to the n-strand algebra, not to the representation ring.

## "They coincide at q = 1": only partly true

- **Holds:** quantum dimension → classical dimension (δ: [2] → 2; `classical_dim`).
- **FAILS for τ₀:** at q = 1, τ₀ is the regular trace of S_n. On H₂ its symmetric value is
  1/2, against the normalised dimension value qdim V₂/qdim(V₁)² = 3/4
  (`q_one_states_differ`). So the Frobenius state and the dimension states are distinct even
  classically. "Which trace" is not a q-deformation artefact.

## What this does and does not settle

It settles the formulation: one su_q(2)-valued (K₀-valued) mass, several states, each with a
named axiom. It does not choose a state; that remains the owner's call, and the existing
rulings (convention D for mass and binding, Molien for colour) already make two different
choices. Not formalised: the general-n Frobenius = Molien identity (checked for n ≤ 7 in
F12i).
