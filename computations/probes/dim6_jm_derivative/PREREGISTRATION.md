# Preregistration: Jucys-Murphy element as the derivative (D) word

Written 2026-12-13 before any code in this directory was run. Bean `qou-wlkl` (follow-on to `qou-ase8`).
Scope (a): exact arithmetic over Z[h], no measured value, nothing wired, no Derived claim.
Definitions (H_n over Z[h], T_i^2 = 1 + h T_i, sections, departure, connected part, leading
symbol) are those of `computations/probes/dim6_h_order/PREREGISTRATION.md`, reused unchanged.

## Reading under test

D (covariant derivative) word = multiplicative Jucys-Murphy element
J_m = T_{m-1} ... T_2 T_1 T_1 T_2 ... T_{m-1}  (Jucys 1974, Murphy 1981, Dipper-James 1987).
Its classical image is the identity permutation, so its section is 1 and D(J_m) = J_m - 1.
The additive JM element sum_{i<m} (i m) is the S_n analogue of momentum (Okounkov-Vershik 1996:
it generates the Gelfand-Tsetlin subalgebra and acts by box contents). This is a Reading.

## Claims tested (pass/fail fixed now)

1. ord(J_m) = 1 for m = 2..5, and the h^1 coefficient of J_m - 1 equals sum_{i<m} (i m)
   exactly in Z[S_n]. (Expected from the induction J_{m+1} - 1 = T_m^2 - 1 + h T_m X T_m.)
2. Products, connected order and claim1 of the earlier probe (val_h(C) >= sum ord, equality
   iff the product of leading symbols is nonzero). Products, all reported, none selected:
   - H^4 D^2: H-word T_i^8 on two disjoint strand pairs, times J_m J_m' for every placement
     m, m' in {2..4} on H_4 (strand pairs (1,2) and (3,4)), and the ordering H H D D and D H D H.
   - psi^2 H^2 D: W-word T_i^4 (psi pair), H-word T_j^8, J_m, every placement on H_4.
   Prediction: connected order = number of factors (4 for H^4D^2, 3 for psi^2H^2D) unless a
   cross-block zero divisor occurs; any zero or any order above the factor count is reported.
3. Whether J_m commutes with the other factors (J_m is central in H_{m}; J_m commutes with
   H_{m-1}). Reported per product; no claim is made that commuting matters for the order.

## Not claimed

No statement that EFT dimension equals h-order. No coefficient. The Yukawa word (sigma - sigma^-1)
is owned by thread "Settle weak carrier and EM exponent" and is not tested here.
