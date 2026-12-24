# Preregistration: the q-tetrahedron fold chain and its ribbon trace

Written 2026-12-03 19:55Z, before the probe `computations/knots/qtet_fold_ribbon_probe.py` ran.

## Rule Q (deterministic hinge choice, fixed in advance)
1. Start with q-tetrahedron T_0, orientation eps_0 = +1.
2. Fold t (t = 0, 1, 2, ...): glue T_{t+1} to T_t on the face opposite T_t's OLDEST vertex
   (vertex labels t, t+1, t+2, t+3; drop t), by a ROTATION (an even relabelling of Fin 4).
   By `QOU.QTetrahedron.Chirality.rotation_glue_mirror`, eps_{t+1} = -eps_t, so eps_t = (-1)^t:
   each new tetrahedron is the mirror of the previous one (the q-amphichiral pair, iterated).
3. The shared faces F_t = {t+1, t+2, t+3} form a zigzag triangle strip (the ribbon). Consecutive
   shared faces meet along the hinge h_t = {t+2, t+3}; the hinges are the strip's interior edges
   (Model B crossings). Hinge h_t leans to side t mod 2 of the strip.
4. Readout (a chosen dictionary, NOT derived; it is the conjecture-class content):
   hinge h_t -> letter sigma_{t mod 2}^{eps_t}. So k folds give the length-k prefix of
   sigma0 sigma1^-1 sigma0 sigma1^-1 ..., on n = 2 strands if k = 1 and n = 3 otherwise.
   Up/down the tower: sigma0 lives in H_2 inside H_3; each sigma1^{-1} after a sigma0 is a level-3
   letter. sigma0 sigma1^-1 is the Markov stabilisation of sigma0.

## Predictions (even k = 2m unless stated)
P1. k=1 unknot (det 1); k=2 unknot (det 1, stabilisation of sigma0); k=3 Hopf link (det 2, 2 comps).
P2. k=4 figure-eight (det 5, 1 comp); k=6 Borromean rings (det 16, 3 comps); k=8 det 45, 1 comp;
    k=10 det 121, 1 comp. General: det(k=2m) = L_{2m} - 2 (Lucas), components 3 if 3 | m else 1.
P3. Every even-k word is amphichiral as a word: mirror(w) = rotate_1(flip(w)), flip: sigma_i -> sigma_{1-i}.
P4. Even k, m >= 2: all Goeritz signs of the Tait graph are equal (alternating diagram), and the core
    is the unsigned wheel W_m (W_2 = triangle with one doubled edge), so |det| = spanning trees of core.
P5. |det reduced Goeritz| = |Delta(-1)| (reduced Burau, independent route) for every k = 1..12.

Odd k >= 5 have no prediction; they are reported as found. Any failure is reported, not tuned.
