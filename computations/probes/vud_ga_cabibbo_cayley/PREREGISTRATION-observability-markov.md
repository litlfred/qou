# Preregistration addendum 2: does observability (fibre rank n = 2) force the tracial state?

Written 2026-12-18, before any computation or Lean for this question. Owner ruling 2026-12-18
18:47Z (Carl): a sixth axiom, observability: the vacuum ring R<tau(V)>/(tau(coev)) is
Noetherian, equivalent to fibre rank n = 2. No measured value is used anywhere in this addendum,
and no option is chosen by closeness to data.

## Question

Step 5 (PREREGISTRATION-selection-rule.md) found that tr f2 = [3]/[2]^2 is selected only by
the full tracial (Markov) state on three strands, not by the nucleon's (2,1) block (weight 1/2).
Under n = 2, H_3 factors through TL_3 (the (1,1,1) block dies). Is the Markov trace with loop
value delta = [2] then the unique normalised trace on TL_3 compatible with the Markov property,
i.e. with the vacuum-ring (closure) trace tau, so that the choice of state is forced?

## Claims fixed now (each is proved or refuted; nothing is tuned)

M1 (uniqueness). Over any commutative ring with delta a unit: a linear functional t on TL_3(delta)
   that is a trace (t(xy) = t(yx) on the basis words 1, U1, U2, U1U2, U2U1), normalised
   (t(1) = 1) and Markov (t(x U2) = delta^-1 t(x) for x in TL_2; only x = 1 is an independent
   condition) equals the Jones trace t(U_i) = delta^-1, t(U1U2) = t(U2U1) = delta^-2. Hence
   [2]^2 t(f2) = [3]. Expected: TRUE (Jones 1983/1987); recorded to say exactly which premises carry it.
M2 (the family without Markov). Without the Markov condition the normalised traces form a
   one-parameter family a chi_(3) + b chi_(2,1), a + 2b = 1. Markov is the single condition
   a = (delta^2 - 2) b.
M3 (nucleon block). The nucleon block state chi_(2,1)/2 is a trace on TL_3; it is Markov iff
   delta^2 = 2. Under n = 2 at generic q it is therefore NOT compatible with tau.
M4 (role of n = 2). On H_3 the normalised Markov traces form the Ocneanu z-family; n = 2 fixes z
   (z [2] = q^2) and kills the (1,1,1) block. This is already proved on main
   (FibreDimensionForcesTL.lean, MarkovTraceTLUniqueness.lean); here it is only cited.
L1 (open lead). The current-inserted loop of WeakCurrentInsertedTrace.lean, read as a state on
   TL_3, phi_J(x) = Tr_{W_p}(K^3 EF x)/Tr_{W_p}(K^3 EF), with U_i = q - R_i on (C^2)^{x3}.
   Evaluate phi_J(f2 on strands 1,2), phi_J(f2 on strands 2,3), and test whether phi_J is Markov.
   Also the full-space version Tr_{V^3}(K^3 EF x)/Tr_{V^3}(K^3 EF).
L2 (control). A single-strand insertion 1 (x) 1 (x) EF with the quantum trace K^3, evaluated on
   f2 (x) 1 (strands 1,2 the spectators).

## Reading rule, fixed now

- "Observability forces the state" is POSITIVE iff M1 holds and M3 shows the nucleon block state
  is not Markov: then, among traces compatible with tau, the state is unique and tr f2 follows.
  The verdict must also say what is NOT forced: that the axial matrix element is evaluated in a
  tau-compatible (Markov) state at all, rather than in a block state.
- L1 "equals the tracial state on the spectator pair" iff phi_J(f2) = [3]/[2]^2 identically in q
  (either pair) AND phi_J is Markov. Agreement at q = 1 only does not count.
- L2 is a control: it is expected to give [3]/[2]^2 because it factorises; it is not counted as
  a derivation of the loop.
