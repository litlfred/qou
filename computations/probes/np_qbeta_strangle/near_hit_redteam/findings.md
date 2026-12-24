# Near-hit red team: free-neutron Q_β rows (issue #11257)

Probe: `near_hit_redteam_probe.py` → `.out.txt` (mpmath 60 dps, proton q₀). Preregistration: `preregistration.md` (written before the probe); all five preregistered expectations held. Labels below are the red team's judgement, not rulings. Nothing in ACCURACY.md, Lean or content was edited.

## (a) 9-strand backup Λ = 8G·m_e → 0.781399236 MeV (−1194.28 ppm): Selected

8G = Vol(Borromean) is derived; setting Λ = m_e·8G is a choice, and the 2026-12-02 audit §6 records that the route was found after the target was known. The row already says "selected among corpus scales".

Look-elsewhere chance (log-uniform spread of each menu) of some candidate landing this close by luck:

| menu | size | chance |
|---|---:|---:|
| scales compared at the time | 9 | 1.0 % |
| 6 scales × 3 rules × C9-H × observable | 61 | 1.6 % |
| corpus volumes | 24 | 2.1 % |
| last two together | 85 | 2.3 % |

In every menu the only hit is 8G itself.

## (b) Weyl-balanced G_q^sinh → 0.781560106 MeV (−988.65 ppm): Selected, not Conditional

- The row equals row (a) × 1.000206, so all but 206 ppm of its agreement comes from the same 8G scale. That scale is "not scored" in (a) and scored here.
- The normaliser is chosen: of the four the bar-parity condition allows, the scored one ranks 2nd by residual; sinh τ gives +0.037 %.
- In the same PR #10880 the audit and the witness call this arm an "Unscored diagnostic". The commit order inside that PR cannot be recovered (shallow clone, rebased commits).
- The Lean class is self-assuming (`QOU/Nuclear/NineStrandConditionalDischarge.lean:1472–1473`):

      class WeylBalancedFiniteQDilogScale … (Λ Gq_sinh me : K) : Prop where
        scale_eq : Λ = 8 * Gq_sinh * me

  `Gq_sinh` is a free variable with no Lean definition, so the class constrains nothing, and no theorem takes it as a hypothesis. This fails AGENTS.md §3b-cond item 5 (the class carries the conclusion, not hypotheses). Bean `qou-c8oh` already flagged the same.

## Identity check

Both rows satisfy Δm_np = Q_β + m_e exactly. Row (b)'s m_n is built on the measured m_p, so its "−0.82 ppm" is the Q_β error divided by m_n, not an independent result.

## (c) ³H 15-strand mirror row (−4.23 %): Reading

Its "Coulomb" term is the measured AME split B(³H) − B(³He). The error is row (b)'s −773 eV × 42.08 (−4.160 %) plus a −0.072 % atomic-electron term, so the row carries no independent ³H information. Its Lean theorem statements contain the measured literals 76375/100000 and 1859/100000, which conflicts with the no-measured-values-in-proofs rule.

## What would discharge each

- (a), (b): a principle that forces Λ = m_e·8G (11 rounds found none, audits 2026-12-03/04 c9-lambda), plus a definition of G_q^sinh and a premise-level bar-odd argument (qou-c8oh).
- (c): a derived mirror Coulomb split (qou-fiiz, qou-mbfv), and removal of the measured literals from the theorem statements.
