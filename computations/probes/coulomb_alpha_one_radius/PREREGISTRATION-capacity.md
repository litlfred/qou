# Preregistration addendum 3: a radius from the electrical capacity of the packed cluster

Date 2026-12-04, before code. Asked via the owner's pasted analysis: *"compute the exact … discrete Green's function
capacity C_cap(G_A) on the A-vertex q-weighted tetrahedral/FCC contact graph, normalized to the single-cell q₀² anchor"*.

## Definition (fixed now)

G = infinite FCC lattice (integer (x,y,z), x+y+z even), unit conductance on the 12 nearest-neighbour bonds. For a cluster
S of A sites, Cap(S) is the current that flows to infinity when the potential is 1 on S and goes to 0 at infinity. It is
computed in a ball of radius L (Dirichlet 0 outside), and the finite-ball bias is removed with the continuum
concentric-sphere identity 1/Cap_∞ = 1/Cap_L + 1/(4πσL), where σ = 2 is the FCC network conductivity in these units
(derived: σ_xx = (1/2)Σ e_x² / V_site = 4/2). L = 24 and L = 32; both are reported.
Clusters: (i) the site-centred FCC ball (addendum 1); (ii) the packing thread's greedy max-contact growth (rule fixed
there before any c was seen).

**q-weighting.** A uniform conductance g (for example any q-power on every bond) scales every Cap by g, and it cancels in
every ratio below. The corpus defines no non-uniform q-weighting on nucleon contacts, so unit conductance is the only
parameter-free choice. Recorded, not chosen.

Length laws (comparison only; nothing wired):
* **Ka (one-cell anchor):** R(A) = q₀²·λ̄_π·Cap(A)/Cap(1).
* **Kb (³H anchor, not blind):** R(A) = q₀²·3^{1/3}·λ̄_π·Cap(A)/Cap(3).

## Disclosure and predictions

Before the code I estimated, with the continuum ball (Cap ≈ 8πR, R = (3A/2π)^{1/3}) and the FCC Watson value
G(0) = 1.344661/12: Cap(A)/Cap(1) ≈ 2.2·A^{1/3} at large A, and Cap(3)/Cap(1) ≈ 2.0. So:
* **Q1:** under both anchors, c(A) = R/(λ̄_π A^{1/3}) **rises** with A from A = 3 to A = 234, the opposite of the decrease
  1.24 → 0.94 → 0.81–0.85 that the data need. The analysis's "Kron reduction contracts the radius" fails in direction.
* **Q2:** Ka gives c(234) > 2; Kb gives c(234) > 1.5.
* **Q3:** the L = 24 and L = 32 corrected capacities agree within 1 %.
If Q1 fails (c falls), the law is scored on the mirror pairs and the heavy α emitters as in addendum 1.
