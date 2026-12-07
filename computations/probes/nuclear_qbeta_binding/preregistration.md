# Preregistration: nuclear Q_β from binding pieces already on main (³H, ¹⁴C)

Written 2026-12-03 before the probe `nuclear_qbeta_binding_pieces_probe.py` was run.
Frame (exact, from PR #10900): Q(A,Z) = Q_n − ΔB, ΔB = B(A,Z) − B(A,Z+1).

## What is assembled (no new constant, nothing chosen here)

Model ΔB = ΔE_C − Δ_twist, with

* ΔE_C = E_C(Z+1, A) − E_C(Z, A) from `coulomb_energy.mirror_displacement_mev`
  (derived q-Hankel shape for A ≤ 4, imported uniform ball for A ≥ 5, unit λ̄_π = CAL-3,
  A^{1/3} under hypotheses H1/H2, cell radius c = 1 **selected**, α_EM derived but
  conditional on the Witten-κ Gram `sorry`).
* Δ_twist = κ·[T(T+1)_parent − T(T+1)_daughter] on the lowest block T = |T_z|,
  κ = 2α ln q₀, α = 8G·m_e (the q-CLT proxy scale, **not derived for this channel**;
  that the nuclear word contains the full twist is gap G5, open). Sign from
  `twoRow_barSymTwist_strictMono` + log law: larger T binds less.
* Charge symmetry of the strong part (`hcs : χpp = χnn`) is **assumed**; no CSB term.
* Q_n from the 9-strand row (conditional on C9-F, C9-H, C9-Λ) and from the measured
  Q_n, both reported, so the binding part is separated.

## Expectations (written before computing)

* E1 ³H: the twist does not act (mirror pair, both T = 1/2, Δ[T(T+1)] = 0), so
  ΔB_model = ΔE_C = 0.948 MeV (already on record, cell-radius audit) and Q(³H) < 0:
  the model makes tritium stable. Binding share of the error > 99 %.
* E2 ¹⁴C: ΔE_C(7,6;14) lands in 2.6–3.4 MeV; Δ_twist = 2κ ≈ 1.56 MeV is short of the
  2.31 MeV T=1/T=0 comparison by 25–40 %; so ΔB_model ≈ 1.2–1.8 MeV against 0.626,
  and Q(¹⁴C) is negative (wrong sign; ¹⁴C stable in the model).
* E3 For Q(¹⁴C) to land within 15 % with the Coulomb term as is, the twist coefficient
  must be within ~2 % of a value κ* ≈ 1.15–1.5 MeV per unit T(T+1). κ* is reported as a
  diagnostic only and is NOT adopted.
* E4 None of the pieces that landed 2026-11-29 … 12-03 (face-gluing cap #10891,
  K₃/K₄ loop routing #10804, quantum pressure #10906, g_A q-CG #10904, energy bridge
  #10895, n–p kernel #10923) changes ΔB for either decay, because each is either
  isospin-blind under `hcs` or acts on Q_n / rates only.

Comparison values (AME2020, ENSDF analog at 2312.80 keV) appear only in the printed
comparison and never as inputs.
