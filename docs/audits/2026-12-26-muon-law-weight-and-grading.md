# Why m_μ/m_e = Vol(4₁)/ħ_q², and is a q^k degree missing? (2026-12-26)

Owner questions, 2026-12-26: "Derive it, and work the proton side" (card); "Other scale factors? Something not accounted for on the q^k
filtration?". Nothing is wired and nothing is fitted. Notation: p = q⁻¹, ħ = 1 − p, V = Vol(4₁).

## Answer

1. **The law has a structural reading, on two premises.** If the ratio is a state count times a Bloch class, and the states are those of
   the vacuum ring at n = 2 (the quantum plane, one factor p per letter), then it is V/ħ². The premises are not derived.
2. **On those premises the law is exact.** The class is constant in q, so V cannot carry a power series. This says where the ~4·10⁻⁴
   perturbative terms of the 4₁ expansion would go: they are not part of the class. It leaves no −2.1·10⁻⁷ either.
3. **No low degree is missing.** Of the single changes tested, removing states with the lowest one among them costs at least ħ² ≈ 1 %,
   and shifts and heavier generators cost more. A cut that begins in degree k (a relation there) costs p^k, which is small enough only for
   k above 100. Nothing in the model has such a degree.
4. **So the gap is not inside this structure.** Either a premise is wrong, or the difference lies in what the law is compared with. This is
   not a proof that the law is only leading order: that would need a failure of a premise, and none was found.

## The two factors

**The class.** B(F) = ker(P(F) → Λ²F^×).

- Along a family, the volume varies by an alternating pairing of 1 − z with z. Alternating pairings factor through Λ², so they vanish
  on B(F). Lean: `deltaP_eq_zero_of_mem_blochGroup`, `volume_variation_eq_zero`. That dD is this pairing is the classical formula for
  the Bloch–Wigner function, cited and not formalised.
- Over k = ℚ(√−3), K₃^ind(k) ⊗ ℚ → K₃^ind(k(q)) ⊗ ℚ is an isomorphism, so up to torsion a class with coefficients in k(q) comes from k.
  By Borel, that group has rank 1. A readout "scalar × class" is therefore h(q)·V with one scalar h. Cited.
- The loop coefficients of the 4₁ expansion (the first is 11/(72√3)) are algebraic numbers, of weight 0, and V has weight 2. A readout
  valued in the Bloch group has no place for them. This is a statement about formal weights. It does not assert that V is transcendental.

**The count.** 1/ħ² = Σ (n + 1)pⁿ was already proved as a cone sum (`MuonConeBlochMass`). It is also the Hilbert series of the quantum
plane, for every q. Lean: `coneSeries_eq_quantumPlane`. V sits in degree 0, and m_e is the unit.

## The filtration table

Values from `computations/probes/muon_law_grading/probe.py`, preregistered. The last column compares with the −2.112·10⁻⁷ that the
CODATA 2022 comparison would need. It is context, and was not used to choose anything.

| Change to the count | Relative change of the law | Over needed | Lean bound |
|---|---:|---:|---|
| none (free, rank one) | 0 | 0 | |
| lowest state removed | −9.8·10⁻³ | 4.6·10⁴ | `removed_states_cost`: at least ħ² |
| shifted by one degree | −9.9·10⁻² or +1.1·10⁻¹ | 5·10⁵ | `shift_cost`, `unshift_cost`: at least ħ |
| generators in degrees 1 and 2 | −0.47 | 2.2·10⁶ | `weighted_generators_cost`: factor at least 1 + p |
| relation in degree 12 | −0.29 | 1.4·10⁶ | `relation_cost`: exactly p^k |
| relation in degree 100 | −2.9·10⁻⁵ | 139 | same |
| relation in degree 147 | −2.2·10⁻⁷ | 1.03 | same |

Degree 147 is the number that solves the equation. It is not a finding: some k always comes close, and no structure here has it.

## The state-integral route does not give the law

The other natural derivation takes the weight-2 part of the 4₁ expansion, V/log q, and differentiates in ħ. That gives V·q/(log q)², not
V/ħ². The two differ by +9.1·10⁻⁴, about ħ²/12 at leading order. So the exact pole in ħ comes from counting states, not from the
asymptotic expansion. This also settles the pole-convention question for this route: the double pole at 1 − q⁻¹ is the count with p per
letter, while the bar-even choice (q − 1)²/q is what the derivative produces.

## Predictions scored

P1–P4 and P6 held. **P5 failed.** It said that a shift down combined with removed states (H6) would show chance matches. Through degree 25
(67 million Hilbert functions, shifts of 1 to 3 degrees) there is no match, at the target or at eight displaced targets. The expected
number by chance is 0.06. H6 therefore stays unexcluded in general, but no small case of it matches.

The sizes for one missing state, one overall factor p and the state-integral route had been estimated by hand before the preregistration,
which says so.

## Literature

- Suslin, *K₃ of a field, and the Bloch group* (1991): B(F) and K₃^ind(F).
- Rudenko, *The strong Suslin reciprocity law*, arXiv:1511.00520, §4.2: K₃^ind(k)_ℚ → K₃^ind(k(t))_ℚ is an isomorphism, by localisation
  and A¹-homotopy invariance. This is the source used here for rigidity.
- Garoufalidis and Zagier, arXiv:2304.12545: Bloch groups and the Borel regulator for the invariants of 4₁.
- Not found: any source that derives a lepton mass ratio from either factor.

## Scope: the muon only

This is a reading of the muon's own connector, not a lepton law. PR 19764 (the proton-side thread) shows why it cannot be general. The
electron's ratio word is trivial, so its volume is 0 while its ratio is 1. The ruled tau word has one block, and with this pole order
one block gives a ratio of at most 746, against 3477.

## What is left

1. Derive the premise "state count × class" for the muon. This is the step on which the law rests.
2. Derive the lowest degree of the module: 0 for the muon, and 3 for the proton if its q⁻³ is the same kind of shift. The proton-side
   thread has that question.
3. Settle the experimental side: the needed correction rests on the muonium hyperfine theory
   (`2026-12-26-muon-nonperturbative-sectors.md`, PR 19748).
