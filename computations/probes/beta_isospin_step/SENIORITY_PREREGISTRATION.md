# Preregistration: seniority pair bonus from the corpus shells and the j = 0 bond quantum (bean qou-r6r0)

Written 2026-12-05 ~09:35Z, before `seniority_pairing_probe.py` ran. Owner card 2026-12-05 "Seniority with corpus shells".

Known targets beforehand (not a blind test): pair bonus P ≈ 1.16–1.22 MeV for A > 56, 2.12 for 17–56
(pairing_remainder_probe.py).

**Rule.** Seniority in a degenerate shell (Racah 1943): one coherent like pair gains GΩ, so the pair bonus is P = GΩ
(odd-even Δ = GΩ/2).
* Ω: pair states of the open corpus oscillator shell of that species, Ω_F = (N_F + 1)(N_F + 2)/2
  (`ClosedShellOscillatorIdentity.lean`), with N_F the shell holding the last nucleon.
* G: the pair-state matrix element of the like-bond j = 0 channel. The two-body interaction is g_e = j0 · ce on every
  like edge e (j0 = b_pair(1 − w_like/pn) = 0.4828 MeV, ce = production edge cap), and pair amplitudes are spread
  uniformly over that species' sites in the production placement. This gives G_τ = 2 Σ_{e ∈ ττ} g_e / n_τ², where τ is p or n
  and n_τ is Z or N.
* Predicted P for a transition = mean of P_p and P_n over the parent and daughter.

**Prediction.** By the earlier estimate (Σ ce ≈ 3A/2 over all edges, Ω ≈ 15 at A = 100) P comes out at about 0.1–0.2 MeV,
roughly an order of magnitude below the target. Expected outcome: negative, unless the like-edge sums differ a lot from
that estimate. No constant is adjusted afterwards.
