# Preregistration: scale factors and q^k gradings in the muon and proton laws

Bean `qou-6gf9`. Owner, 2026-12-26 10:53Z: *"Other scale factors? Something not accounted for on the q^k filtration?"*
Written before `probe.py`. Laws: `m_mu/m_e = M`, `m_p/m_e = 2(M F_Bor - 6)`, `M = Vol(4_1)/hbar^2`.

1. **One grading power.** For each slot (`M` in the muon law, `F_Bor`, the 6) find the exponent `k` for which `q^k` closes the gap.
   A derived grading has `k` an integer, or a half-integer in the square-root variable. Prediction: every `|k| < 10^-3`, so none is a grading.
2. **A shared scale.** Multiply both ratios by one unknown `lambda` (an error in the electron unit). The ratio `m_p/m_mu` does not see it, so it
   fixes `q` alone. Find that `q`, the `lambda` it implies, and the distance to the alpha pin (Form C). Prediction: far from alpha.
3. **Joint gradings.** `M -> M q^a`, `F_Bor -> F_Bor q^b`, `6 -> 6 q^c`, all half-integers with `|.| <= 6`. Count the triples whose two pins meet within
   3 sigma, and compare with the number expected by chance. Prediction: no hit that also meets alpha.
4. **Writhe.** Compare `k = -3` in `F_Bor` with the difference of writhes between each word and the electron word. No number is scored.
5. **Fractional trace weights.** The word is trivial on the two one-dimensional blocks of the three-strand Hecke algebra, so a trace moves the 6 only
   through its weight on the two-dimensional block. Find the weight needed, and the weights that positive Markov traces allow. Prediction (derived by hand
   first): positivity forces a whole-number rank N, so the weight is 0 or at least 1/2.
