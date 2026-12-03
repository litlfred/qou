# Can 8G be derived? Findings (2026-12-03)

Preregistration: `2026-12-03-c9-lambda-8g-derivation-preregistration.md` (commit `60c316a65`,
pushed before the run). Probe: `computations/qbeta/qbeta_c9_lambda_8g_derivation_probe.py`, witness
`qbeta-c9-lambda-8g-derivation.witness.json` (60 dps, proton pin). All readings; nothing wired.

## 1. Answer

**`8G` is derived. `Λ = 8G·m_e` is not.**

- `8G = 7.32772…` is the hyperbolic volume of the Borromean-rings complement: two regular ideal
  octahedra, each of volume `8Л(π/4) = 4G` (Thurston §3.4 and §7; Garoufalidis–Lê Thm A.1 for the
  volume conjecture). `G` is Catalan's constant; the `8` is 2 octahedra × 4. This is a theorem of
  geometry, cited in the corpus; Lean holds only a 50-digit carrier and a Leibniz enclosure.
- The step that is not derived is setting the core's KMS energy scale equal to `m_e` times that
  volume. No principle tried in five rounds forces it, and the corpus's own volume-to-mass
  dictionary does not give it (§2).

## 2. Table

| id | reading | Λ/m_e | Q_β (MeV) | error |
|---|---|---:|---:|---:|
| P2a | dictionary, dressed: `m_e Vol(B₃)/ℏ_q²` | 746.418 | 79.595 | +10074 % |
| P2b | dictionary, undressed: `m_e Vol(B₃)` (= C9-Λ) | 7.32772 | 0.781399 | −0.119 % |
| P3 | volume-conjecture rate: `m_e Vol(B₃)/2π` | 1.16624 | 0.124364 | −84.1 % |

The corpus dictionary `m(K) = m_e Vol(K) ρ(K)/ℏ_q²` (the muon is `m_e Vol(4₁)/ℏ_q²`) puts the
volume over `ℏ_q²`. `Λ = m_e·8G` is that dictionary with the dressing dropped. Nothing in the corpus
says the dressing should be dropped for a KMS scale. The volume conjecture gives a growth rate
`Vol/2π` per colour, which is P3. In that language `Λ = m_e·Vol` would be the growth at colour
`2π`, which is not an integer colour.

## 3. P4: is there an anchor state with weight `exp(−1/8G)`?

The state would satisfy `m_e = −Λ ln Z_*`, so `Z_* = exp(−1/8G) = 0.872434`. The preregistered
family has 1520 values: convention-D Markov traces of every freely reduced `B₃` word of length ≤ 6,
`[a]_q/[b]_q` for `a, b ≤ 8`, and `q^{-k/2}` for `k ≤ 8`. Of these, 85 give distinct scales and 17
fall within a factor 2 of the needed `Λ/m_e`.

- **Hits inside the 8G window (±0.119 % on Λ): none.** At random the window would expect 0.03.
- Nearest: `tr_D(σ₁⁻⁴)` gives `Λ/m_e = 7.2557` (−1.10 %), then `tr_D(σ₁⁻⁶)` (−6.0 %), `q^{-3/2}`
  (−12.9 %).

So no natural state on record has the weight the 8G scale needs. The ruled electron state
`tr_D(σ₁σ₂σ₁) = 0.691166` is the one the corpus uses, and it gives the ruled unit 2.707 (§0 of the
anchor findings).

## 4. P5: how likely is −0.12 % by chance?

The window is ±0.1194 % on `Λ`, a log-width of 0.00239. With a log-uniform prior:

| menu | N | log range | P(at least one lands) |
|---|---:|---:|---:|
| scales actually compared (E₀ tower, E₀ order 0, m_e, 8G, ruled unit, dressed) | 6 | 6.62 | 0.22 % |
| corpus volumes × {½, 1, 2} (4₁, 5₂, 6₁, 6₂, 6₃, 7₄, Whitehead, Borromean) | 24 | 2.67 | 2.1 % |

The only hit in the volume menu is Borromean ×1, which is 8G itself. The probability is between
about 0.2 % and 2 %, depending on how many scales one counts as having been available. That is
small enough to be worth noting and too large to count as evidence. Two further facts weigh
against reading it as a sign of a law:

- **8G is not exact.** The miss is −0.119 %, which is −2459σ against CODATA.
- **The near-closure needs a second selection.** The unscored Schwinger dressing
  `(1 + α/2π)` brings it to −34 ppm (still about −70σ). Its own probability compounds with the first,
  and it is equally underived.

## 5. Preregistration check

All five predictions held. P1: cited. P2: dressed ×100 off; undressed is the selected form. P3:
−84 %. P4: no hit, expectation 0.03. P5: about 0.2–2 %, so the agreement alone is not evidence.

## 6. Status

C9-Λ stays as the owner left it: a labelled backup reading, unscored. The scored row is the ruled
electron unit (owner card 2026-12-03, option B). No class or row is added here. To promote 8G, one
would need a reason the KMS scale of the core is the undressed volume — for example a statement
in which the core's free energy per unit `ln q` is its hyperbolic volume. Nothing on record supplies
one.
