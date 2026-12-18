---
# tqcp
$schema: bean/1.0.0
title: 'GAP: θ_QCD framing route — <10⁻¹⁰ smallness residual + ColorSectorCPEven instance (needs SU(3) 3×3 writhe cancellation)'
status: completed
type: task
priority: normal
tags:
    - sm-26
    - reorg-2026-10-04
    - 8f-colour
created_at: 2026-08-02T00:00:00Z
updated_at: 2026-12-16T22:45:49Z
parent: qou-8lxd
blocked_by:
    - qou-ni4b
---

Framing-phase route to the strong-CP angle θ_QCD
(branch `claude/theta-qcd-framing-phase-2026-08-02`,
`folio/quantum-observable-universe/appendix-standard-model/theta-qcd-framing-cp.lean`,
audit `docs/audits/2026-08-02-theta-qcd-framing-phase-cp-route.md`).

PROVED sorry-free: bar-symmetry (CP-even) ∧ pure-phase ⟹ Θ²=1 ⟹ θ∈{0,π}
(`framingPhase_eq_pm_one`); q-power framing phases are automatically pure
phases (`purePhase_qpow`); CP-even(qⁿ) ⟺ q^{2n}=1 (`cpEven_qpow_iff`, at real
q₀>1 ⟹ n=0 ⟹ θ=0).

TWO OPEN PIECES (this bean):

1. **ColorSectorCPEven instance.** Whether the QCD colour-sector TOTAL framing
   phase is CP-even is undischarged (content-bearing class, no instance). A
   single T(2,9) gluon knot has writhe 9≠0 (maximally chiral). An instance
   needs a colour-singlet writhe cancellation over the 9=3×3 tube structure
   (three tubes ↔ anti-tubes, total writhe 0), which requires the OPEN SU(3)
   colour sector. Do NOT supply an axiom/class asserting θ=0 (anti-laundering).

2. **Smallness residual.** Even granting (1), {0,π} (or θ=0 at real q₀) is a
   DISCRETE prediction, not the observed |θ_QCD|<10⁻¹⁰ smallness. Deriving the
   small nonzero residual (or an exact-zero + its correction) is open.

Next honest step: derive the SU(3) colour-singlet projection and check whether
it forces the summed writhe over the three tubes to zero (⟹ instance of the
class ⟹ θ∈{0,π}). Gated on the open SU(3) sector.

## 🔥 Roast (2026-09-03, qou-bsu0)

(i) Needs an instance of `ColorSectorCPEven` — a colour-singlet writhe cancellation over the 9 = 3×3 tubes, since one T(2,9) gluon knot has writhe 9 — after which θ ∈ {0, π} follows (`framingPhase_eq_pm_one`, `ThetaQcdFramingCp.lean`, sorry-free); and, separately, the smallness |θ| < 10⁻¹⁰, which {0, π} does not address.
(ii) Excluded: nothing beyond the discrete ceiling; no route to smallness is even proposed anywhere in the corpus.
(iii) Trap: supplying `instance : ColorSectorCPEven` by fiat (anti-laundering); reading θ = 0 at real q₀ (`cpEven_qpow_iff` forces n = 0) as a solution of strong CP — it is the hypothesis restated; an axion-like field added by hand.
(iv) Next: derive the SU(3) colour-singlet projection and check whether it forces the summed writhe to zero (`qou-ni4b`). Not near-term.
(v) Forecast: one algebraic step done, no foothold on smallness; the hardest open problem in this sector.
Tower status [reading: qou-ggdk]: ORDER-ZERO-ONLY — the framing phase q^{w·c} is a per-crossing datum; the bar involution is fibre-level (Habiro), so CP-evenness is naturally a bar-parity statement about the full colour-sector Markov trace over all partitions — not formulated.

## Progress update 2026-11-16 (PR #8139, `0435e799b9eb320f989c979717153b33245cefc1`)

Upgraded the strong-CP framing route from `ORDER-ZERO-ONLY` to the full-tower 3-strand Wedderburn Markov trace $\Theta_{\mathrm{tower}}(w; q) = \sum_{\lambda \vdash 3} y_\lambda(q)\chi_\lambda(T_w; q)$ in `folio/quantum-observable-universe/lean/QOU/StandardModel/ThreeStrandColourTowerCP.lean` (wired into `QOU.lean`, `0` `sorry`, `0` custom axioms) and verified at 50 dps in `computations/probes/three_strand_colour_tower_cp_probe.py`:
- `SingletTubeConfig`, `mirrorConfig`, `totalWrithe_mirror_eq_self_iff`, `totalWrithe_eq_zero_of_balanced`, `mirrorConfig_eq_self_of_balanced`: proves that a $3$-tube + $3$-antitube configuration has bar-symmetric total writhe iff $\sum_{a=1}^3 (w_a + \bar{w}_a) = 0$.
- `contentSum3_transpose`, `towerChiralMoment_eq`, `towerChiralMoment_eq_zero_iff`: across $\lambda \in \{(3), (2,1), (1^3)\}$, the Young content sums $(+3, 0, -3)$ satisfy $c_{\lambda'} = -c_\lambda$ and factor the full-tower chiral moment as $3w(y_{(3)} - y_{(1^3)})$, which vanishes for $y_{(3)} \ne y_{(1^3)}$ iff $w = 0$.
- `cpEvenSingletWitness_of_balanced` & `balancedT29Singlet_cpEven` vs `gluonT29_not_cpEven` & `gluonT29_qpow_ne_one`: discharges the division-free CP-even framing witness conditionally on any balanced $3 \times \bar{3}$ singlet tube configuration without supplying a fake unconditional `ColorSectorCPEven` instance by fiat. The $|\theta_{\mathrm{QCD}}| < 10^{-10}$ smallness residual remains open; kept `in-progress`.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-04 — CP-even step now conditional only on Λ³W ≅ 𝟙 (PR #11305)
`QOU/StandardModel/ColourSingletFramingPhase.lean` (0 sorry, standard axioms). Full twist on the H₃(q) Specht modules is q⁶ / 1 / q⁻⁶ (explicit seminormal check for (2,1)). Ribbon axiom + θ_𝟙 = id + Λ³W ≅ 𝟙 fix the three-strand normalisation ν = q⁶, giving framing phases decuplet q¹², octet q⁶, singlet 1. `colorSectorCPEvenOfSinglet` builds `ColorSectorCPEven` from the computed singlet twist (θ = 0, not π, at every q), replacing the assumed mirror pair; octet and decuplet are not CP-even at real q > 0, q ≠ 1. Tier standard. Still open: the colour object W on the Hecke space (qou-ni4b), smallness |θ| < 10⁻¹⁰, confinement (qou-1jqd), multi-baryon singlets (A,A,A) (bean qou-c3kt).

## 2026-12-04 later — framing θ is exactly 0 on every singlet (PR #11305, head 9c6698b907e)
`twist_eq_id_of_iso_unit`: θ_X = id for every X ≅ 𝟙, so the colour framing phase is 1 on the whole singlet sector, all baryon numbers, all q; no residual at any order in h. The smallness question becomes θ̄ = θ + arg det M: the framing part is 0, the rest is the quark-mass phase (lead in the gap map §3b; blocked on quark words). Confinement leads handed to the confinement sibling.

## 2026-12-16 — Closed in PR #15273 (main @ 3d60f559bc8e)
Stage-`T2` `[CommRing R]` Lean formalisation (`0 sorryAx`), 85-dps `mpmath` witness (`selected = "none"`, `fitted_parameters = 0`), and 6-part audit report merged onto `main` in PR `#15273` under owner Option-1 approval.
