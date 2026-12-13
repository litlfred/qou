# CAL-1/2/3 and the three gauge-force scales: literature first

Date: 2026-12-13. Bean: qou-jpyb (related qou-mr0u). Thread "Derive weak-mixing running period".
Owner, 13:58Z: *"CAL 123 should be pretty directly associated to alpha_i's..."*; 13:59Z *"go"*.
Status of the owner's idea here: an intuition seed, not a premise. Nothing is wired.

## 1. What the corpus does now

Source: `introduction/intro-sm-26-parameters.md`, rows 11, 16, 22.

| coupling | route today | calibration it leans on |
|---|---|---|
| alpha_EM (gives alpha_1, alpha_2 with sin^2) | Bring-Schwinger fixed point at q0 | CAL-2, through q0 |
| alpha_2 (via sin^2 theta_W) | 3/8 at M_U (identification, ruled 2026-12-13) then running | CAL-2 through q0; M_U not derived |
| alpha_3 = alpha_s | Lambda^(3) = (q0^2+2) m_p/[3]^2, then upward running | CAL-2 (m_p and q0), not CAL-3 |

All three ride on CAL-2. CAL-3 does not enter the strong coupling.

## 2. A dimensional obstacle and how the literature gets around it

The couplings are dimensionless and CAL-1 is a unit, so CAL_i <-> alpha_i cannot hold as a
direct equality. Dimensional transmutation turns each coupling into a scale Lambda_i, and
the map can be stated between the calibrations and those scales.

## 3. Literature

- **Lattice QCD sets the strong-coupling scale from the pion weak decay.** The ALPHA
  collaboration's three-flavour Lambda parameter, and from it alpha_s(M_Z), uses the
  pion and kaon decay constants f_pi, f_K as the physical scale (Bruno et al., Phys. Rev.
  Lett. 119 (2017) 102001, arXiv:1706.03821). f_pi is what the pion decay width
  (canonical CAL-3, D_pi) measures:
  Gamma(pi -> mu nu) = G_F^2 |V_ud|^2 f_pi^2 m_pi m_mu^2 (1 - m_mu^2/m_pi^2)^2 / (8 pi).
  So the owner's pairing CAL-3 <-> alpha_3 is the standard scale-setting in QCD, provided
  CAL-3 is read as the decay width (through f_pi) and not as the mass m_pi.
- **m_pi alone cannot set alpha_s.** The pion is a pseudo-Goldstone boson; by
  Gell-Mann-Oakes-Renner (1968) m_pi^2 is proportional to the light-quark masses and
  vanishes in the chiral limit while Lambda_QCD stays fixed. So Lambda_QCD/m_pi is not a
  QCD invariant. In the chiral limit f_pi stays finite and scales with Lambda_QCD. This
  is a structural exclusion (scope b, invariant: chiral symmetry) of the proxy m_pi as
  the scale, not of CAL-3.
- **CAL-2 (D_beta) carries G_F**, i.e. alpha_2/M_W^2: the weak scale. Textbook.
- **CAL-1 (m_e) with alpha_EM** sets the atomic (Rydberg) scale; no gauge-unification
  meaning is known to us. This leg is the weakest.

## 4. What is missing for a test

A test of "CAL-3 sets alpha_s" with no fitting needs:

1. f_pi extracted from D_pi; this needs G_F, |V_ud|, m_mu. The corpus has m_mu derived,
   while v_weak (so G_F) and V_ud are Conditional.
2. **A framework-derived Lambda^(3)/f_pi.** The corpus has none. Its f_pi values are a
   menu (`f_pi = hbar_q m_p`, `f_pi = m_p/[9]_q`) in
   `computations/nuclear/deuteron_triton_coupled_tensor_probe.py`; a ratio chosen from
   that menu would be selection. Importing the lattice ratio would be an external
   computation.

So no probe is run yet: the deciding input (item 2) does not exist, and a run now could
only select. Next honest step: derive Lambda/f_pi (or f_pi/m_p) in the framework, then
preregister the comparison against the current m_p route, reporting both arms.
