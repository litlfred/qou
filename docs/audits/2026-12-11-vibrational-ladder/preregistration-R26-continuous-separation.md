# Preregistration R26: continuous separation through the covalent-channel ratio
Carl tap 21:09Z "Keep going: continuous separation". Written before any R26 number is computed.
Corpus anchor (rem:h2-bond-length-interpretation): the covalent eigenvalue ratio lambda+/|lambda-| = q^2 sets the
effective bond length; ratio 1 = zero length (atoms coincide); ratio -> infinity = no covalent bond (separated atoms).
Construction (fixed now): continuous parameter t >= 0, covalent (inter-atomic p-e) crossing with eigenvalue ratio q0^(2t):
HA_t = q0^t - q0^(-t), production coefficients (c, d) = (1, -HA_t) in place of (1, -HA); everything else exactly as
computations/h2-molecular-binding.py (dressed intra-atomic crossings, pp/ee (1, 0), z = q^3/(q^2+1), Phi_1 = sum ln|V_i|).
t = 1 reproduces production. Energy E(t) = min over the 24 orderings of Phi_1(t) (LP ground state, as R6a), in units of
the production scale; binding B(t) = 2 Phi_1(H) - E(t)... sign as production (bound if E(t) < 2 Phi_1(H)).
Checks and tests:
 (L) limits: E(t) -> 2 Phi_1(H) (separated atoms) as t -> infinity; the corpus map requires it. If not: FAIL, no Delta.
 (T0) an interior minimum of E(t) exists at some t_e > 0.
 (T1) if both hold: Delta = k r_e^2/(2 D), D = 2 Phi_1(H) - E(t_e), k = d^2E/dr^2 at r_e, for two length readings
      (r1) r = t, (r2) r = q0^(2t) - 1 (both vanish at ratio 1); compare to 1.994, pass < 10 %.
Disclosure: R6 found production Phi_1 flat over orderings at t = 1; I have not evaluated any t != 1.
