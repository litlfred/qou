# Named choices N13 and N12+N15: attack vectors and results

Date 2026-12-05. Group "states and electroweak". Builds on the register
(`folio/quantum-observable-universe/introduction/intro-named-choices.md`) and the consolidation
audit; the earlier survey (PR 11927, `2026-12-05-named-choices-attack-vectors.md`) found N13 reduces
to the layer choice, N15 is forced for the V1 factor only, and N12 is not fixed by the spectrum.
This note adds one derivation, one scope-(a) quantification and one structural observation.
Probe: `computations/audits/n13_n15_strand_removal_state_probe.py`
(output `2026-12-05-n13-n12-n15-probe-output.txt`). Lean:
`folio/quantum-observable-universe/lean/QOU/MassTheory/StrandRemovalForcesQuantumTrace.lean`
(lean-direct exit 0, sorry-free).

## Literature first

Markov traces on Hecke towers: Ocneanu and Jones (1987), Wenzl (1988: extremal traces are
Thoma-type, one parameter z gives the Markov ones). Quantum trace and its Markov property from
Schur's lemma: Reshetikhin–Turaev (1990), Turaev (1994), Kassel (1995). Trace-preserving
conditional expectations on towers: Umegaki, Pimsner–Popa, Goodman–de la Harpe–Jones. The
corpus already holds the identification of the Markov trace at z = q^3/(q^2+1) with the quantum
trace (`categorical-trace-is-the-markov-trace`, `markov-trace-frobenius-selection`). I found no
published source for T(2,4), T(2,6), T(2,8) as W, Z, H; N12 has no literature to lean on.

## N13 — exact assertion and result

**Assertion.** The centre state of the mass channel is the family tau_n = Tr_q(K^{⊗n} · ) / [2]^n,
equivalently the Ocneanu–Jones trace at z = q^3/(q^2+1).

**New result (Derived, given two hypotheses).** Take
(A1) strand removal is an End(V^n)-bimodule expectation, i.e. the removed strand is a spectator;
on End(V^{n+1}) = End(V^n) ⊗ End(V) these are exactly id ⊗ psi, psi(y) = Tr(A y);
(A2) the expectation sends the braid algebra TL_{n+1} into TL_n (the tower stays a tower of
Hecke/TL algebras).
At n = 1, A2 says (id ⊗ psi)(e) is a scalar. Solving: **A is diagonal with a22 = q^2 a11, so
psi ∝ Tr(K^{-1} · )**, the quantum trace. Iterating gives tau_n above, and the three Markov
equations hold at z = q^3/(q^2+1) (checked symbolically at n = 3).
**The classical trace is excluded**: A = 1 satisfies A2 iff q^2 = 1. With the classical trace
the Markov equation tau(sigma_1 sigma_2) = z tau(sigma_1) fails by
-(q^2-1)^2/(16 q^2) (probe). So "which layer" is not a free label: the classical layer is not a
Hecke-tower state under bimodular strand removal for any q^2 ≠ 1.
Lean: `strandRemoval_scalar_iff`, `classical_trace_scalar_iff`.

**What is still assumed.** A1 and A2 are hypotheses, not derived. A1 is locality at the tensor
layer, End(V^{n+1}) = End(V^n) ⊗ End(V); on the abstract Hecke algebra the bimodule condition is
over H_n only and leaves the Thoma family. The n > 1 closure of A2 follows from equivariance
(not Lean-checked here). **Classification: Reading narrowed to Conditional: N13 follows from
locality of strand removal at the tensor layer plus closure of the braid algebra.** Whether to
retire N13 as a row or restate it as "A1, A2" is the owner's call; I have not edited the register.

**Dirac / duality attack.** Not carried out. The quantum trace is the Ad-invariant functional of
U_q(sl2) (unique per block, `End(V_j) = ⊕ V_{2l}` has one trivial summand); a Dirac-operator
route would have to explain why the heat-kernel state is Ad-invariant, which A1+A2 already do.
No new input found there.

## N15 — exact assertion and result

**Assertion.** The tree's trace on End(V1⊗V3⊗V5⊗V7) is scaled by 1/dim V1.
**Result (scope (a), measured).** The earlier survey shows ½ is forced for a unital tracial state
on the V1 factor. The tree uses classical normalisation (Tr/2) on V1 and quantum traces [4][6][8]
on the other factors. By the N13 result above, a consistent categorical state on V1 is Tr_q/[2],
not Tr/2. Reading the same scale categorically replaces ½ by 1/[2]_q: the tree changes by the
factor 2/[2]_q = 0.994581091, i.e. **-5.42e6 ppb** (-0.54 %), at the recorded proton q0
(tree 262.1001638 to 260.6798669). The −29.37 ppb agreement quoted in the conjecture is
therefore hostage to the classical-versus-categorical layer on V1, the same layer N13 fixes.
This is reported as a diagnostic; I do not select the form that fits (anti-fit rule).
**Classification: not derived; blocked on N13's layer.** Missing input: a principle saying why
one factor is read classically.

## N12 — exact assertion and result

**Assertion.** W, Z, H correspond to T(2,4), T(2,6), T(2,8), with H the A_+ (bar-even) sector.
**Result (negative, scope (a)).** The proved constraints are symmetric under relabelling W/Z;
the register fixes it with the mass ordering, which is an empirical input and may not enter a
formal statement. A new observation: the bar-odd fraction tanh(2kλ) of sigma^{2k} is
0.3947, 0.5553, 0.6830 for k = 2, 3, 4 (probe), monotone in k, so a rule "H is the most bar-even
carrier" would select T(2,4), opposite to the register. The register's H is a slot σ5^8 hosting
both H and B, so this is not a contradiction, but it shows the sector rule is not read off the
two-strand block. **Classification: Reading; missing input: a non-empirical rule assigning the
three even-twist links to the three sectors.** Not carried out: spectral-parameter duality and
the Dirac operator on SU_q(2) as a source of the sector grading (no computation attempted).

## Where the tower, Gröbner, electrical, invariant, integration results are used

| Choice | Tower / AF (Bratteli, Markov) | Gröbner / Shirshov / S-polynomial | Polynomials, invariants | Electrical network / Kirchhoff | Integration |
|---|---|---|---|---|---|
| N13 | used: H_n ⊂ H_{n+1}, expectation id ⊗ psi, Markov equations | used: TL normal form decides E(e_2); survey lists GS/HeckeChainNormalForm | Jones/Ocneanu weights [n-2k+1]/[2]^n | survey lists GS/ElectricalTL (star-triangle = R3) | quantum trace = Ad-invariant functional (Haar-type invariance), not exploited further |
| N15 | factor normalisation on a tensor product of fibres | none found | quantum dimensions [4][6][8] | none found | none |
| N12 | none | none | torus-link genera; bar-odd fraction tanh(2kλ) | none | none |

## Cross-group and next steps

1. Owner: accept N13 as "A1 + A2" (restate the row) or keep it a named choice. No file other
   than this note, the probe and the Lean file was changed.
2. N15 and the conjecture's −29.37 ppb depend on the layer on V1; an owner decision is needed
   before the electroweak row is re-scored.
3. Next attack on N12: compute the sector grading from the Dirac operator spectrum on SU_q(2)
   and test whether it separates k = 2, 3, 4 without the mass ordering.

## Addendum: repeating the N13 argument in the other areas

The N13 argument has two steps: (i) locality makes strand removal `id ⊗ ψ`; (ii) closure of the
braid algebra makes `ψ` the unique Ad-invariant functional, because `End(V_j) = ⊕_{l=0}^{2j} V_{2l}`
is multiplicity-free with one trivial summand.

**Transfer to N15 (Derived, scope: shape only).** Step (ii) holds for every factor. Probe check:
for `dim V = 2…8`, requiring `(id ⊗ ψ)(e)` scalar on `V_j ⊗ V_j` forces `ψ ∝ Tr(q^{-2m} ·)`, the
quantum trace of `V_j`, for each spin (exact, sympy). So `[4][6][8]` on V3, V5, V7 is forced by the
same argument that forces `Tr_q` on V1. The tree's mixed form, classical `Tr/2` on V1 and `Tr_q` on
the rest, is therefore the one place the two rules disagree. What the argument leaves free is
only an overall constant `c` (covariance fixes the shape, not the scale). The real N15 is: why is
that constant `1/2` rather than `1/[2]_q` or `1`. Tracial uniqueness on `M₂(ℂ)` gives `Tr/2` but
`Tr_q/[2]` is not tracial on `End(V1)`; only one of "tracial on End(V1)" and "covariant" can hold
for the V1 factor, and the N13 result says the tower needs covariant.

**Transfer to N12 (negative, with a free dictionary).** Step (ii) gives a sector grading for
every carrier at once: `End(V_{2k-1})` contains the trivial summand (scalar, `A_+`) and the adjoint
`V_2` (vector triplet, `A_-`) exactly once, for k = 2, 3, 4 alike. So the scalar/vector split comes
free, and it cannot distinguish the three links; the labelling stays open.

**Reverse and other groups.** Locality-plus-closure leaving a unique covariant functional could be
tried on other choices that name a state or weight; I have not run it there. The sibling threads
may want it for their choices.
