# Where u and d first become different in the γγ chain (bean qou-q1a4)

Date 2026-12-19. Thread "Find what fixes the CKM CP sign" (backlog pick-up).
Consolidation audit: no new number, no content change. It answers the
owner's question of 2026-11-15, *"dont we see u and d come into play as part
of chain from photons -> quarks/gluon condensate -> protons/neutrons? can we
track/derive that?"*, against the corpus as it stands on 2026-12-19, and lists
what is still open.

## Literature first

- That a pivotal (quantum) trace weights the two basis vectors of the gl₂
  fundamental by `K = diag(q, q⁻¹)`, and that this is what makes the Markov
  trace, is the standard Jimbo / Reshetikhin–Turaev construction (Jimbo 1986;
  Reshetikhin–Turaev 1990; Kassel, *Quantum Groups*, ch. XIV). Nothing below
  claims novelty for it.
- In QCD the physical n–p splitting is the sum of a quark-mass term
  (`m_d − m_u`) and an electromagnetic term of opposite sign (Borsanyi et al.,
  Science 347 (2015) 1452, arXiv:1406.4088). That is the comparison boundary;
  it enters no step of the table.
- Library holds no treatment of a u/d split arising from a weight-space
  restriction of a braid trace. Surface searched: `library/INDEX.md`, the
  bean, `docs/audits/2026-11-15-np-splitting-error-budget.md`, owner-rulings
  rows 2026-11-15 to 2026-12-18, and the Lean files named below.

## The chain, step by step

| step | are u and d distinguished? | by what | status |
|---|---|---|---|
| 1. γγ vertex `σ_g σ_{g+1}⁻¹` and the 6-letter core (`qou-ales`) | no | the word carries no flavour label; p and n are the same word `V³` | proved structure; `qou-ales` still `todo` |
| 2. 11-letter nucleon words | yes, in the 3-letter tail | tail letters come from the census (`qou-99qc`), and the scored element `nuc11_interleaved` fails reading-3 SDP confinement on `(2,1)` (owner ruling 2026-09-13) | **selected, not derived** |
| 3. Fibre `V = ℂ²` at level 2 (convention D = gl₂, Jimbo action) | **yes: first derived place** | flavour is the two weights of `V` (owner ruling 2026-12-05, "B: W is colour, flavour derived"); convention D forces `K = diag(q, q⁻¹)` as the only Markov orientation (`QOU.Confinement.OverStrandWeight.ptr_markov`, `ptr_other_not_scalar`; `HeckeTemperleyLieb/MarkovOrientationForced.lean`); restricted to the p and n weight spaces every braid word has equal plain trace, so n/p = `q^{∓2}` for every word (`QOU.BraidsAndKnots.NucleonWeightSpaceTraces.trace_word_eq`) | **derived** (magnitude of the weight ratio) |
| 4. Which weight is u | yes | owner ruling 2026-12-05: `d` and `e⁻` on `K = q`, dictionary `K = q^{−2T₃}`; justified by consistency with `def:beta-decay-skein` (β⁻ is a positive crossing; `QOU.QBeta.ChargedCurrentChiralitySelection.betaMinusProj_pos_eq_zero`), which gives `m_n > m_p` for `1 < q ≤ 23/20` (`QOU.Nuclear.NPSplittingSign.np_pos_of_positive_betaMinus`) | **ruled**, consistent with the β⁻ definition; not derived from the γγ chain |
| 5. MeV scale of the split | — | `(H_α)`: `α = m_e·8G` times `|ΔΦ|`; Lean class `ScaleHypothesis` with no instance (`observations/neutron-proton-mass-splitting.lean`) | **open conjecture** |

So the answer to the owner's question is: yes. On the γγ route the first
place u and d are distinguished by something derived is step 3, the pivotal
weight of the fibre `V`, and it gives the ratio `q^{∓2}` whatever the word.
The photon and core steps (1) carry no flavour. The nucleon-word tail (2)
does distinguish them, but by census selection. The orientation (4) is a
ruling, and the scale (5) is open.

## Two inconsistencies found

1. **The over/under reading is superseded but still stated as a reading.**
   `QOU/Confinement/OverStrandWeight.lean` (PR #7971) derives `u = e₁ = K = q`
   from "u passes over d at every crossing". The 2026-12-05 label switch puts
   `d` on `K = q`, and `def:down-quark` now says the quarks differ "by the
   strand weight, not by crossing orientation". The file's docstring already
   carries the ruling as a note; its lemmas (pure-swap iff the over strand is
   `e₁`) stand. Only the "Reading" paragraph is out of date. Not edited here
   (ask-owner rule).
2. **The n–p block still uses a crossing-type rule for flavour.**
   `def:neutron-proton-mass-splitting` evaluates `uu → σ`, `dd → σ⁻¹`,
   `ud → (σ+σ⁻¹)/2`. That is a flavour distinction by crossing orientation,
   which is what `def:down-quark` now says the quarks do *not* differ by. The
   bean records this rule as imported ("the imported rule dd → σ⁻¹"). The
   block's sign paragraph already uses the weight reading (step 3–4). Whether
   the traced-volume formula should be restated on weights, or kept as a
   second named route, is an owner call. Not edited here.

## What stays open

- `(H_α)`, the MeV scale (`ScaleHypothesis` has no instance).
- A derived reason for the orientation of step 4 that does not go through the
  definition of β⁻ (for example from the γγ core's charge).
- Deriving the nucleon-word tail (step 2) instead of selecting it
  (`qou-99qc`, `qou-ales`).

Bean qou-q1a4 stays open.
