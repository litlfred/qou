# The Type-B pole counterterm in the muon pin: disconnected trace and look-elsewhere (2026-12-14)

Thread "Prove the muon Higgs pole split". Subject: clause 2 of
[`conj:type-b-higgs-pole-split`](../../folio/quantum-observable-universe/observations/type-b-higgs-pole-split-conjecture.md),
the per-quark counterterm δk = −(1/3)·tr_M(P₁)·8G that replaces 12 by 12 − δk in the proton pin.
Preregistration and scripts: [`computations/probes/muon_type_b_pole_audit/`](../../computations/probes/muon_type_b_pole_audit/)
(`PREREG.md`, written before T1 and T2 ran; `hecke.py`, exact sympy H₄(q); output `t2.out.txt`. The T2 comparison script re-solves the transcendental pin numerically, so it stays outside the exact-compute scope at `/mnt/project-files/muon-type-b-pole-2026-12-14/t2.py`).
Lean: `trM4_poleSplitP₁_factorizes` in
[`QOU/Nuclear/TypeBHiggsPoleSplit.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/TypeBHiggsPoleSplit.lean).
Nothing is wired and no number moves. CODATA 2022 enters only the comparison in T2.

## Literature

- Jones 1987 (Ann. Math. 126) and Ocneanu: the Markov trace on the Hecke algebras gives the
  HOMFLY-PT polynomial, which is multiplicative under connected sum. Two braids that share one
  strand close to the connected sum of their closures.
- Corpus: `docs/audits/2026-12-07-muon-relation-quantum-volume.md` (the target δk = 4.4776 × 10⁻⁴,
  `two_pin_offset_target`, and the quantum-volume and energy-readout tests);
  `docs/audits/2026-12-06-muon-identity-correction-scope-a-negative.md`; bean `qou-694w` (the 12 is
  fitted, ruling 2026-11-18); PR 13260 (where the counterterm was introduced).

## Result

**T1, the trace is disconnected (proved).** For every x in ⟨T₀⟩ and every T_w in ⟨T₁, T₂⟩,
tr_M(x·T_w) = tr_M(x)·tr_M(T_w) in H₄(q) at generic z (12 of 12 cases, exact). For the pole
operator, over any commutative ring and generic z:

    tr_M(V³) = 1 + h⁴(z² − hz − 1),   tr_M(D₁) = 1 + hz,
    tr_M(P₁) = (tr_M V³ − 1)(tr_M D₁ − 1) = h⁵ z (z² − hz − 1).

The pole D₁ = σ₀² sits on strands 0, 1 and the core V³ on strands 1, 2, 3. The closure of P₁'s
trace is the product of a Borromean excess and a Hopf excess: the Markov trace sees no coupling
between the boundary pole and the core.

**T2, look-elsewhere (prediction held).** The 1σ window (CODATA 2022) is ±10.5 % in δk around
4.4776 × 10⁻⁴. A family of 432 equally plain readings (six nonzero readouts of P₁ from the witness,
eight simple fractions, nine scales including 1, 12, Vol(4₁), 8G and F_Bor) gives **13 hits within
1σ**, 12 besides the published one (for example χ₂₁₁(P₁)/3, χ₃₁(P₁)/6, tr_M(P₁)·F_Bor/2). The
published counterterm was introduced on 2026-12-08, the day after the target was published, with
no preregistration.

## Reading

1. Clause 2 corrects the pin's 12, which is fitted. A derived correction to a fitted constant
   derives nothing until the constant is derived; the coherent target is one q-object Ω(q) with
   Ω(1) = 12 whose value at q₀ is 12 − δk, with no chosen fraction or scale.
2. By T1, tr_M(P₁) is a product of two one-body excesses. A derivation of clause 2 would have to
   say why a disconnected product enters the pin.
3. By T2, the within-1σ match does not single out the published reading.

The row `m_mu_type_b` stays Conditional on the conjecture. The algebra of
`prop:type-b-higgs-pole-split` is unaffected. Clause 1 (strong n–p) is not examined here.

## The second lead (a quantum volume with vanishing first-order term)

Covered by the 2026-12-07 audit: Q_S (first-order term zero in t) sits at +2.6 × 10⁻⁴, the energy
readout E₁ at +1.3 × 10⁻⁴, and E₂…E₅ converge to Vol(4₁) like a Richardson extrapolation. The gap
needs Vol(4₁)(1 − 1.6469 × 10⁻⁶) ≈ Vol·(1 − 1.74 ħ_q⁶), an order-6 effect with no known structural
source. No new probe was run.

## Scope

(a) for the published reading: not derived, and its agreement is not evidence. Not a refutation of
a Type-B contribution to the pin.
