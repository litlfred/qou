# Deriving the muon premise: candidates (2026-12-26)

Owner card, 2026-12-26: "Open it, then attack the premise". The premise is that the muon mass is a state count times a Bloch class. Follows
`2026-12-26-muon-law-weight-and-grading.md`. Notation: p = q⁻¹, ħ = 1 − p, A = the vacuum ring, R = its trivial module.

## Candidates, written before any proof

- **C1. Resolution.** Let the mass be additive on exact sequences of graded modules, and let one more vacuum letter multiply it by p. The
  exact resolution 0 → A(−2) → A(−1)² → A → R → 0 then fixes m(A) from m(R).
- **C2. Many-body count.** The vacuum letters form a gas, so the class is deformed along with the count: the n-th term of the
  dilogarithm sees pⁿ. This is the quantum dilogarithm, already scored on 2026-12-07 and 2026-12-15.
- **C3. The paper's own mass** (def:mass-identity) of the muon word.

To decide by proof only. No numerical comparison is made, so there is no probe.

## Answer

**The factor 1/ħ² is derived from C1. The factor Vol(4₁) is not derived, and C3 rules out the paper's own mass as its source.**

### C1 holds: the double pole is the resolution of the vacuum ring

Cut the resolution at the ideal K of positive degree. Additivity gives m(A) = m(K) + m(R) and 2p·m(A) = p²·m(A) + m(K). So

  (1 − p)² · m(A) = m(R).

That is the muon premise with m(R) = m_e·(class of 4₁). No infinite sum is taken. Lean, `QOU/MassTheory/MuonPoleFromVacuumRing.lean`:
`pole_of_resolution`, `muonBlochRelation_of_resolution`, and `pole_of_quantumPlane` for every additive mass of state counts. Exactness of
the resolution was already proved (`QuantumPlane.koszul`). The step from that exact sequence to the two identities between classes is the
usual definition of a Grothendieck group, and is a hypothesis of the general theorem. On state counts it is proved.

**Positivity picks two letters.** On n letters the factor is 1 − np + p². For n ≥ 3 and p² + 1 ≤ 3p it is negative or zero, so the
undressed and the dressed state cannot both have positive mass (`no_positive_mass`). At n = 2 they always have the same sign
(`positive_iff_of_two`). The exponent 2 is therefore the one the model allows, given n ≥ 2. This agrees with the growth argument that already
selects n = 2 (`gkFinite_iff_eq_two`).

### C2 fails the hypothesis

In a gas, a letter acts on the n-th term of the dilogarithm by pⁿ. No single weight p then describes one more letter, so C2 is not a mass
in the sense of C1. The two are different premises. This argument is not formalised.

### C3 is ruled out as a source of the volume

The ring mass of the muon word, relative to the electron, is at most 1 for q ≥ 1 (`ringRatio_le_one`), and no mode at level one gives V/ħ² for
any V > 1 (`level_one_ne_cal2`). Both were already proved. The volume is thus a second kind of mass, which def:mass-identity does not
supply.

## What the premise has become

| Part | Status |
|---|---|
| mass additive on exact sequences | hypothesis; every graded trace has it |
| one more letter multiplies the mass by p | hypothesis, the reading of q as the weight of a letter |
| factor 1/ħ² | **proved** from the two above, for a freely dressed state |
| the muon is the free module, lowest state in degree 0 | open |
| the undressed state has mass m_e·Vol(4₁), with coefficient exactly 1 | open; this is where the physics is |

Additivity under gluing tetrahedra would make the undressed mass a constant times the volume, but it would not fix the constant. A constant
other than 1 cannot be excluded here, and it may not be chosen from the measured gap.

**On the gap.** The derivation is exact, so it leaves no correction. It moves the question to the last two rows.

## Literature

- Manin, *Quantum groups and noncommutative geometry* (1988); Polishchuk and Positselski, *Quadratic algebras* (2005), ch. 2: the resolution
  and the Hilbert series identity.
- Zhang, *Non-Noetherian regular rings of dimension 2*, Proc. AMS 126 (1998): the vacuum ring on n letters has 1 − nt + t².
- Suslin (1991) and Neumann (2004): the Bloch class of 4₁.
- Not found: a source that applies a Grothendieck-group argument to a lepton mass.
