# C9-Λ round 7: the core term and the scale (preregistration)

Date 2026-12-03. Owner, 23:09Z: *"Try chip away and derive."* Round 6
([findings](2026-12-03-c9-lambda-release-rule-findings.md), PR #11155) placed the
gap in the scale Λ or in the core term `2 ln q`. Issue #10846. Readings only;
nothing is wired.

## 1. Literature first

- **Pivot and quantum trace.** Andruskiewitsch–Natale, *From Hopf algebras to tensor
  categories* (`library/arxiv-1204.5807v1`, §2.7) and Kassel, *Quantum Groups*
  XIV.4.1 and XIV.6.4. In a ribbon Hopf algebra, the pivot ω = u v⁻¹ is grouplike
  and implements S² = Ad ω. The quantum trace of Rep H is `Tr(ω ·)`. For
  U_q(sl₂), S² = Ad K^{±1}. So the pivot is `K^{±1}` up to a central grouplike (±1),
  and on a strand of weight ±1 it acts as `q^{±1}`. The K-weight of a sector with u
  ups out of n strands is then `q^{u − (n−u)} = q^{2u − n}`. That is the corpus
  `kWeight`, fixed up to the sign choice `q ↔ q⁻¹`.
- **Wenzl 1988, eq. (3.1):** every Markov trace is multiplicative on split words (round 6).
- **KMS states** (Bratteli–Robinson II, §5.3): a Gibbs state `e^{−βH}/Z` is KMS at β. The
  inverse temperature is a parameter of the state; the algebra does not fix it.
  A scale therefore needs an anchor (round 2, `anchor_release_ratio`).

## 2. What these fix, before any number

- **K1 (core term).** Under a charge-resolved functional, the core weight
  difference p vs n (one up more) is `q²` per the pivot. The `2 ln q` is forced by
  the pivotal structure, up to the global sign `q ↔ q⁻¹`. It is not a free choice.
- **K2 (consistency).** A functional that resolves charge on the core must, to be
  one functional, resolve it on the lepton too. Then the core `q²` cancels against
  the lepton K-weights (`uniform_release_eq_lepton_ratio`), and the release is
  `Λ·ln(t_L/t_Ω)` (rule R2). The `2 ln q` survives only in the mixed rule R1.
  So the consistent single functional has **no** `2 ln q` term.
- **K3 (scale).** No held source fixes Λ. Candidate scales are the corpus ones:
  m_e (the CAL-1 unit itself), the ruled unit m_e/(−ln τ_e), 8G·m_e, E₀ order 0 and the E₀ tower.

## 3. Grid and predictions

Score {R1, R2} × {m_e, ruled unit, 8G·m_e, E₀ order 0}. Lean: the K-weight is the
unique weight that is multiplicative in (u, n) with one up strand weighted q and
one down strand weighted q⁻¹ (`kWeight_unique`).

- P1. R1 cells reproduce rounds 2–6 (ruled unit −63.10 %).
- P2. The R2 cell on Λ = m_e is near the target.
  **Disclosure:** this was seen while drafting. R2 needs Λ/m_e = Q_β/(m_e·1.5751)
  = 0.972, and Λ = m_e is a corpus scale (the CAL-1 arm of
  `qbeta_nine_strand_kms_amplitude_probe.py`). That arm had been scored only with
  R1 (−86 %). So this cell is post hoc. It is reported as a reading, not a
  derivation, and its selection risk is assessed (§4 of the findings: how many
  cells, how close).
- P3. No other cell is within 10 %.
- P4. Λ = m_e has no anchor-state derivation: `anchor_release_ratio` needs
  `L(Z_X) = −1`, a state of weight e^{−1}, which nothing in the corpus supplies.
