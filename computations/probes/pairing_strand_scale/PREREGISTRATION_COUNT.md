# Preregistration 12: is dim_q(27) the Markov weight of the pair closure? (qou-r6r0; coordinator 2026-12-12 02:42Z)

Committed before running. Literature (comparison only, not verified from text): Ocneanu/Jones Markov weights on H_2(q); Reshetikhin-Turaev quantum trace tr_q(id_V) = dim_q V.
Question: the count in G*A = dim_q(27)*eps. A quantum trace of id on the channel is dim_q(27) (an unnormalised count). The corpus pair closure is the H_2(q) Markov weight at z_D,
normalised: y_(1,1) = q^2/(q^2+1)^2 = 0.2473, y_(2) = 1 - y_(1,1) = 0.7527 at q0 = 1.1099785827513808. Test whether normalised channel shares of 8x8 equal these weights.
Disclosure: a hand estimate gave 29.43/38.69 = 0.76 near y_(2) before this file; the other two ratios were not estimated.
Trials (exactly 3; dim_q at q0 from rep.witness.json; match = relative difference <= 2 %):
 M1: dim_q(27)/dim_q(8)^2 vs y_(2) and y_(1,1) (27 share of the whole 8x8).
 M2: dim_q(27)/(dim_q(1)+dim_q(8)+dim_q(27)) vs y_(2) (27 share of the symmetric part).
 M3: (dim_q(8)+dim_q(1))/(dim_q(1)+dim_q(8)+dim_q(27)) vs y_(1,1).
Predictions: M1 fails (about 0.43). M2 and M3 are one trial of two views (M3 = 1 - M2) so they agree or fail together; if M2 matches within 2 %, say it is a one-in-about-ten coincidence
at this trial count (the shapes of H_2(q) weights and sl3 channels live in different algebras: no map between them is derived), a Reading at most; no Conditional without a derived map.
