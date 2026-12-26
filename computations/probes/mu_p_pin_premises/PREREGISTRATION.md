# Muon-proton q0 gap: which premise fails? (written 2026-12-23, before the probe in this directory first ran)

Thread "Explain the muon and proton q0 gap". Diagnostic only: no candidate correction is proposed, nothing is chosen
by its residual, nothing is wired, q0 is not re-pinned. CODATA 2022 enters on the comparison side only.

Premises that together give the 11.614 ppb gap:
P1 muon relation mu = Vol(4_1)/hbar_q^2 exact; P2 the same carrier in the proton law, coefficient exactly 2;
P3 F_Bor = |tr_M(V^3)| [3]_q!/q^3; P4 constant exactly 12; P5 one common q; P6 no electromagnetic term in the proton law.

## Known before running (disclosed)
Gap 11.614 ppb; c = 11.99955224 at the muon pin; adjacent insertion gives 0.2201 keV (plain weight) and 0.0901 keV
(derived weight) of the 0.2288 keV needed; the ruled all-pairs insertion is 0; Form C alpha is -0.024 ppb at the
one-term pin. So parts A and D re-measure known numbers in one place. Parts B and C are new.

## A. P6: the electromagnetic term
Re-solve the proton pin with (i) the ruled all-pairs insertion and derived weight, (ii) adjacent, derived weight,
(iii) adjacent, plain weight. Report the remaining gap to the muon pin and the Form C alpha residual.
Prediction A1: (i) equals the one-term pin exactly. A2: (ii) leaves more than half of the gap.

## B. P4: which constants survive if P1, P2, P3, P5, P6 are kept
c(mu, pi) = 2 F_Bor(q_mu) mu - pi, with sigma from CODATA (mu dominates; q_mu moves with mu).
List the smallest-denominator rational in the 1, 2 and 3 sigma windows.
Prediction B1: 12 is more than 9 sigma out. B2: every rational in the 3 sigma window has denominator > 1000.

## C. Is the integer 12 evidence for the law at all? (look-elsewhere)
Family, fixed now. At q = q_mu (P1 exact): F = a * |tr_M(w)| * M * q^k and C = F*mu - pi, with
a in {1/3, 1/2, 2/3, 1, 3/2, 2, 3, 4, 6};
w in {1, V, V^2, V^3, V^4, V^5, (s1 s2)^3, s1 s2 s1, s1^4 s2^-1}, V = s1 s2^-1, canonical trace z = q^3/(q^2+1);
M in {1, [2], [3], [2][3], [2]^2, [3]^2} (balanced); k = -6..6. 9*9*6*13 = 6318 members, equal values counted once.
Near member: |C| <= 20 (about 1 % of pi; the first near-match in the history was 0.65 %).
Hit: distance from C to the nearest integer <= that of the published law. Expected hits under chance = 2*d*N_near.
Reading fixed now: expected >= 0.1, chance is not excluded at 10:1 and the gap may have no derived cause;
expected < 0.1, the integer is evidence within this family (the family is itself a post hoc choice).
Prediction C1: 10 <= N_near <= 100, no hit besides the published value.

## D. P1 against P5: three values of q0
q from m_p/m_e (one-term), from m_mu/m_e, and from 1/alpha (Form C), each with its CODATA sigma.
Prediction D1: proton and alpha agree within 1 sigma; the muon differs from both by more than 9 sigma.
Caveat fixed now: Form C has chosen pieces, so D is Conditional, not an independent proof.
