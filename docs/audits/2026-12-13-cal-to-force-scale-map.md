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

## 5. Formal-group-law reading of f_pi and Lambda_QCD (owner 14:02Z, preregistered)

Preregistration: `computations/probes/PREREGISTRATION_fgl_fpi_lambda_qcd.md`. Probe:
`computations/probes/fgl_fpi_lambda_qcd_probe.py`. Reading R-fpi: f_pi = unit x c(q0),
c a formal-group coordinate of q0. Five coordinates x two units = 10 rows; comparison
f_pi ~ 92.2 MeV (physical), F ~ 86 MeV (chiral limit).

| c(q0) | value | unit m_p: f_pi (gap vs 92.2) | unit m_pi | Lambda3_corpus/f_pi |
|---|---|---|---|---|
| hbar_q = 1 - 1/q (multiplicative law) | 0.099080 | 92.97 MeV (+0.83 %) | 13.8 MeV (-85 %) | 3.521 |
| o = tanh ln q (hyperbolic law) | 0.103963 | 97.55 MeV (+5.8 %) | 14.5 MeV | 3.356 |
| ln q (common logarithm) | 0.104340 | 97.90 MeV (+6.2 %) | 14.6 MeV | 3.344 |
| s = 1 - 1/q^2 | 0.188345 | 176.7 MeV (+92 %) | 26.3 MeV | 1.852 |
| h = q - 1/q (not a group coordinate) | 0.209060 | 196.2 MeV (+113 %) | 29.2 MeV | 1.669 |

Lattice comparison: Lambda^(3) (ALPHA, about 341 MeV) / 92.2 = 3.70; corpus
Lambda^(3) = 327.34 MeV.

Reading, all scope (a):
- **f_pi / m_p = hbar_q** (the multiplicative formal-group coordinate of q0) lands
  within 0.83 % of the physical f_pi. It is the best of 10 rows, so a look-elsewhere
  factor of about 10 applies, and the corpus already used this value as a menu arm. It is
  a **near-match of a reading, not Derived**. One more caution: a parameter-free q0
  quantity has no reason to track the physical f_pi (with quark-mass effects) rather
  than the chiral-limit F, which it misses by 8 %.
- With the m_pi unit every coordinate misses by more than 60 %, consistent with GMOR
  (m_pi is not a QCD scale).
- **Lambda/f_pi:** corpus Lambda^(3) over the hbar_q m_p row is 3.52, against about 3.70
  from lattice: 5 % low, mostly because the corpus Lambda^(3) is 4 % below ALPHA.
- **What it would mean for the CAL map.** If f_pi = hbar_q m_p, f_pi is fixed by CAL-2
  (m_p and q0). The pion width D_pi = G_F^2 |V_ud|^2 f_pi^2 m_pi m_mu^2 (...)/8pi would
  then carry its strong scale from CAL-2, and CAL-3's independent content would sit in
  m_pi (the quark-mass / chiral-breaking scale) and G_F, not in f_pi. This cuts against a
  clean "CAL-3 <-> alpha_3" pairing; reported as found.
- Literature for the group-law view of running: Bogoliubov and Shirkov (1955-56), where
  the renormalization group is the functional equation of a one-parameter group on the
  invariant charge; its logarithm is integral dg/beta(g) = ln mu. One-loop running is the
  law 1/F = 1/x + 1/y on the coupling. No literature identifies f_pi with a formal-group
  coordinate of a deformation parameter that we found.

Nothing selected or wired.
