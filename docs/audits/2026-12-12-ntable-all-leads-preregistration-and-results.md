# N-table leads: preregistration and first results (2026-12-12)

Scope (a) throughout: a failed or unfinished test constrains the route, it excludes nothing.
Owner request: "try all the N table leads". Lean for N30/N13 is owned by the GS thread (PR 13853).

## Preregistered claims and outcomes

| Lead | Preregistered claim | Outcome |
|---|---|---|
| N32 odd/even under reversed braiding | sigma -> sigma^-1 is an algebra isomorphism H_n(q) -> H_n(q^-1); the Markov parameter z_N = q^N/[N]_q then satisfies z_N(q^-1) = q^(-2N) z_N(q) | **Holds numerically** (N=2,3 at q0, agreement 1e-16). So the antiparticle (mirror word at q^-1) has the same trace as the particle word up to the factor q^(-2N) per added strand, a framing factor. N32 is a restatement of the framing normalisation of the trace, not an independent choice, but only if the mass uses the framing-corrected trace; that normalisation is itself the open convention. Not a derivation of duals. |
| N46 Groebner/Tor growth | normal words bound growth of the Hecke piece from above | **Not run.** Hecke algebras H_n are finite-dimensional, so this bounds a Hecke piece, not growth of tau(A). Needs a statement of what tau(A) is as a graded algebra first. |
| N43 normalisation | h^2 = q^-2 (q^2-1)^2 selects between q^-2(q-1) and (q-1) | **Negative.** Ratio h^2/(q-1) = q^-2 (q-1)(q+1)^2, not q^-2. |
| N24 positivity | Markov-trace positivity (Jones-Wenzl unitarity, real q>0) gives the sign of the tower term | **Not run.** Needs the literature statement (Wenzl 1988) checked against the definition of M(W); positivity gives a sign of a trace, not obviously of M(W) <= 0. |
| N30 twist q^(-16/3) | ring-free meson-singlet twist (mono_on_singlet, twist_unit) | **Lean pending in GS thread**; scalar q^(-16/3) not proved. |
| N13 Markov via mono_pair_commute | pure-braid commutation gives the Markov step | **Lean pending in GS thread.** |
| N34 | colour rank-3 datum | Unchanged: z_3 reading (PR 13842); rank 3 stays a datum. |

## Method note
The z-transformation was computed with plain floats at q0 = 1.1099785827513808; it is an identity (z_N = q^N (q-q^-1)/(q^N-q^-N)), so the check is only a sanity test.

## Update 17:30Z: what the new results do to the leads
* Kink lemma, positive half (PR 13853, T0KinkLemma: ptrRight_braiding_eq_twist, ptrRight_stabilise_twist, sorry-free): the closure of a positive crossing inserts theta. Rows that cited a curl-is-twist hypothesis for positive crossings (N13 premise; the framing readings of the retired N8/N2/N29) no longer need CurlIsTwist for that half. The negative curl (inverse crossing gives theta^-1) is still open, so N32's mirror statement stays conditional on it.
* Framed trace as a Conditional column (PR 13873): the compute rerun for the factor q^(-N e) lives there; this PR carries only the analysis. No register row changes.
* N30: Schur gives only a scalar twist. The value q^(8/3) for the sl3 colour fundamental needs an sl3 Casimir, not the sl2 theta_even. Unchanged: not derived.
* N46, N24, N34: still unrun; each needs a definition or literature check first (see table above).
