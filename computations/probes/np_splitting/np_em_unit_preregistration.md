# Pre-registration: an energy unit for the n–p Coulomb term

Date: 2026-12-03. Issue #10910. Written and committed **before** `np_em_unit_probe.py` exists.

## Question

The n–p Coulomb readouts in the corpus are dimensionless (`𝒦` of
`docs/audits/2026-12-03-typeb-boundary-pair-kernel.md`, the static charge-pair sum, the V³
all-pairs trace Δt_raw). Turning one into MeV needs an energy unit. Is there a unit that the model
fixes, without choosing it by how close the answer lands?

## Criterion (fixed now, before any value is computed)

A Coulomb pair energy has the form α_EM · ħc / r times a dimensionless charge factor. In the model
every length is ħ/(m c) for some model mass m. **Criterion C:** r must be a length carried by the
object the charged pairs live in. For the intra-nucleon term that object is the nucleon word
(Borromean V³), whose only length is its reduced Compton length λ̄_N = ħ/(m_N c). So the unit is
U_C = α_EM · m_N, with m_N = m_e · (m_N/m_e)_model (CAL-1 times a model ratio).

What C does not supply: the dimensionless factor ⟨λ̄_N / r⟩, i.e. how the charge separation inside
the nucleon compares with λ̄_N. That must come from the readout.

## Predictions

1. **C picks one unit.** U_C = α_EM^FormB · m_p(model) ≈ 6.85 MeV. The other corpus units (m_e,
   m_e/ℏ_q², E₀, m_e/|ln τ_e|) are not the nucleon's own length and fail C; m_e is the electron's.
2. **C does not fix the answer.** Multiplying U_C by the corpus's dimensionless n–p charge factors
   (static Σ Q_aQ_b = −1/3; the type-A JM kernel on V³, halved so it reduces to the static sum;
   the three pole states; Δt_raw on V³) gives values spread over at least a factor 3, roughly
   −0.7 to −2.4 MeV. The spread is the missing form factor, not the unit.
3. **No distance in the trace.** None of these factors is a 1/r form factor: the trace has no
   distance decay (`computations/probes/no_distance_decay_in_the_trace_probe.py`). So the term
   stays scope (a) after the unit is fixed.
4. **Pin caveat.** At the proton pin m_p/m_e is the input that fixes q₀, so m_p there equals the
   CODATA value by construction. At the muon pin m_p is derived (F_Bor route). The two differ by
   ppb, far below the spread in prediction 2.
5. **No selection.** The Cottingham estimate (−0.76 ± 0.30 MeV) is an empirical model, not a
   measurement of the EM piece. It is shown only as a post-hoc comparison. A readout that lands
   near it is not thereby chosen.

## What would change the verdict

- A corpus object that supplies ⟨λ̄_N/r⟩ (a distance-carrying readout) would turn C into a
  parameter-free n–p EM number.
- If the corpus already fixes a different unit for intra-nucleon terms by a stated principle,
  C is a duplicate and prediction 1 fails.
