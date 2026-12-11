# Preregistration R14: universal binding-energy relation (UBER) shape + derived scale (written ~20:40Z)
Literature (Carl tapped "Ingest all four, then R14"): Ferrante, Smith & Rose, PRL 50, 1385 (1983) and Rose, Smith &
Ferrante, PRB 28, 1835 (1983): binding curves of diatomics, metals and adhesion collapse onto one curve
E*(a*) = -(1 + a* + 0.05 a*^3) e^{-a*}, a* = (r - r_e)/l, l = sqrt(D/k) (form as stated in Rose et al. PRB 29, 2963 (1984); to be checked against the PDF).
Universality fixes the SHAPE in units of l. The molecule-specific number is r_e/l, i.e. the Sutherland number
Delta = k r_e^2/(2D) = (r_e/l)^2/2. Dunham read-off of the UBER form: omega_e x_e/B_e = 0.57708 (r_e/l)^2
(Rydberg part alone, without the 0.05 term: (11/24)(r_e/l)^2).
Inputs, none fitted: D from QOU (E_cov,0 = 4.50243 eV for H-H, Conditional); k and r_e from R12 Wang (zeta minimised,
on QOU a0 and E_h). Status: Selected combination.
- R14a UBER form with the 0.05 term; R14b Rydberg (no 0.05 term). Both reported.
Observable: omega_e x_e/B_e for H2 (1.994), pass < 10 %.
Disclosure: while reading the UBER paper I evaluated R14a in my head before writing this file (about 2.35). Both variants are reported regardless.
Also reported: the same with Wang's own D_e in place of QOU's D (information only).
