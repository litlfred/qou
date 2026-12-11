# Preregistration R22: read the QOU depth as the corpus does (D0, not De)
Carl tap 20:52Z "Derive the H-H depth better". Written before any R22 number is computed.

Finding (corpus, molecular-construction/kutzelnigg-hybridization-and-zero-fit-lvap-comparison.md):
E_cov,0 = 2 E_Ry/([3]_q0 + 3) = 4.50243 eV is compared there with the experimental D0(H2) = 4.478 eV, i.e. the corpus
reads it as the dissociation energy from the ground level. R14-R20 used it as the Morse well depth De. That is a
reading error in this thread, not a new parameter. Corrected reading (Selected; follows the corpus's own comparison):
  E_cov,0 = D0(H2) = De - ZPE(H2), ZPE = omega/2 - omega x/4 (Morse, exact), solved self-consistently for De.
Born-Oppenheimer: De is mass-independent; D2 uses the same De with its own mu.
Frames (both reported, neither chosen by miss):
  (A) R20 frame: a = 1/a0 (Herring-Flicker), omega = sqrt(2 De/mu), omega x = 1/(2 mu) (E_h, a0 units).
  (B) R15 frame: omega from the Wang curvature (H2 4205.86 cm^-1, D2 scaled by mu^-1/2), x = omega/(4 De).
Tests, pass < 10 % unless stated (data: Komasa 2011 levels, ladder.py):
  (i) nu1 = E1 - E0, H2 and D2;  (ii) omega x vs -D2(0)/2, H2 and D2 (frame B only; frame A is depth-free);
  (iii) D0(D2) predicted = De - ZPE(D2) vs Komasa 36748.36 cm^-1 (D0(H2) is the input identity, not a test);
  (iv) VQD spread (R19 rule, < 0.10), H2 and D2.
Information: De, depth n = 1/x - 2, omega_e x_e/B_e still unavailable in frame A.
Disclosure: I know the textbook De(H2) of about 4.75 eV and that 4.50 eV plus a ZPE of about 0.27 eV lands near it, so
(i) and (iv) are expected to improve; treat them as contaminated. (iii) has not been estimated.
