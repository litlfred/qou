# N26 tail: the kernel of F₂ → Heis is γ₃, and the sign of z/4 is Milnor's

Issue #16018. Gap ranking 2026-12-19, rank 1, Lean half. Owner card 2026-12-19 15:45Z:
*"Open PR and fix the sign"*.

## What was open

`T2BorromeanHeisenbergMilnor` reads the Borromean invariant off the centre of the integer
Heisenberg group. The 2026-12-19 N-table audit (§N26) lists what it still lacked:

- rank γ₂F₂/γ₃F₂ = 1 was Witt's formula, quoted and not formalised;
- the overall sign of z/4 against Milnor's μ̄(123) was not checked.

## Literature

- Milnor, *Isotopy of links* (1957). Definition: μ(i₁…i_k j) is the coefficient of
  X_{i₁}…X_{i_k} in the Magnus expansion (x_i ↦ 1 + X_i) of the longitude λ_j, written in
  meridians.
- Magnus–Karrass–Solitar, *Combinatorial Group Theory*, §5.7: free nilpotent quotients; for two
  generators F/γ₃F is the integer Heisenberg group.
- Wirtinger presentation and reading longitudes off a diagram: Rolfsen, *Knots and Links*, §3.D.

## What is proved (Lean, `T2BorromeanHeisenbergInjective.lean`, sorry-free)

1. **Kernel.** `ker_f2ToHeis : f2ToHeis.ker = gamma3`, where γ₃ = [[F₂, F₂], F₂]. The proof is
   direct: modulo γ₃ the commutator c = [a, b] is central (`commute_comm_mod_gamma3`), and every
   word equals the normal form b^y a^x c^z of its Heisenberg image (`mk_eq_nf`, by induction on
   the word, using a b^y = c^y b^y a). The reverse inclusion holds because Heis has class 2.
2. **Rank one.** `mk_eq_comm_zpow`: modulo γ₃, a word with zero exponent sums is c^z, with z the
   centre coordinate. So γ₂/γ₃ is infinite cyclic on [a, b]. This proves the count that Witt's
   formula gives for two generators in degree two, rather than quoting it.
3. **Sign.** `wirtingerMu` computes Milnor's μ(123) from the Wirtinger presentation of the closed
   braid. `wirtingerMu_eq_milnorBar` (`decide`) shows it equals `milnorBar = milnorZ / 4` on the
   four chiral cubes and on [A₁₂, A₂₃]. Two calibrations are proved alongside it:
   - `wirtinger_linking_calibration`: σ₀² has linking number +1;
   - `wirtinger_cyclic_cubeA`: μ(123) = μ(231) = μ(312) on the cube.

   Axioms: `propext` for the sign theorems; `propext`, `Classical.choice` and `Quot.sound` for
   the kernel.

## Conventions the sign depends on

- The word is read left to right, top to bottom, and every strand is oriented in that direction.
- σᵢ is a positive crossing. Its over strand moves from slot i+1 to slot i.
- Meridians follow the right-hand rule.
- At a crossing of sign e with over-arc label a, the label x of the under strand becomes
  a^(−e) x a^e, and the longitude of the under strand records a^e.

The derivation of these rules, from a small meridian circle slid past the crossing, is written
out in the probe header.

The linking calibration fixes the meridian sign relative to the crossing sign. It does not fix
one thing: if every strand's orientation is reversed, all linking numbers are unchanged but
μ(123) is negated. So the result is **z/4 = +μ̄(123) for strands oriented in reading
direction**, and −μ̄(123) for the opposite orientation.

## Exact check beyond the cubes

`computations/probes/n26_wirtinger_milnor_sign_check.py` uses exact integers only. It ports the
`milnorZ` state machine and runs both computations on every word of length ≤ 10:

- 31,901 words are zero-linking pure braids;
- 3,408 of them have μ ≠ 0;
- there are 0 mismatches between 4·μ(123) and `milnorZ`;
- the probe also asserts cyclic symmetry and antisymmetry on every word.

The probe was not preregistered. It checks a convention and computes no physical number.

## What this changes

The N26 statement no longer needs Witt quoted, and its sign is fixed with the orientation stated
above. The census of the length-6 words is not touched here; the compute half of rank 1 belongs
to another thread. No content block and no numbers change.
