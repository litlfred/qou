# Preregistration: q-deformed operator GMO for flavour orders with s between u and d

Written 2026-12-19 ~12:05Z, before any run. Thread "Finish eightfold SU(3) and GMO".

## Question
Gap map (docs/audits/2026-12-04-eightfold-flavour-s1-gap-map.md §5) records the signs of
GMO/(Ξ−N) and (Σ⁰−Λ)/(Ξ−N) of the weighted Jucys–Murphy operator for the orders u<d<s and
s<u<d, both time orientations, and says the orders with s between u and d "need the
non-simple-root U_q(sl3) coproduct and were not run". This probe runs them.

## Method (fixed before running)
- Space (C³)^{⊗3}, Jimbo braiding in index order, Murphy L1=1, L2=σ1², L3=σ2σ1²σ2 (forward,
  χ=true) and L2=σ1⁻², L3=σ2⁻¹σ1⁻²σ2⁻¹ (reversed, χ=false); M_w = Σ_k D_k L_k.
- Octet projector P_oct = 1 − P_sym − P_anti from the Hecke sums (as octet_gmo_operator_probe.py).
- Isospin: the root sl₂ of U_q(sl₃) for the root joining u and d. When u, d are adjacent it is
  the simple-root U_q(sl₂); when s sits between them it is E_θ = E₁E₂ − c E₂E₁,
  F_θ = F₂F₁ − c′ F₁F₂, K_θ = K₁K₂, acting through the U_q(sl₃) coproduct, with c, c′ ∈ {q, q⁻¹}
  chosen by the identity [E_θ, F_θ] = (K_θ − K_θ⁻¹)/(q − q⁻¹) on V^{⊗3} (an algebra check, no data).
  Isospin projectors are Casimir eigenprojectors of that sl₂.
- Mass of a state = tr(Q M_w)/tr(Q). Isospin-symmetric weights w_u = w_d = a, w_s = b.
- Orders run: u<s<d and d<s<u, both orientations. Control: u<d<s through the same root-sl₂
  code must reproduce the merged closed forms (MurphyOctetQDeformedGmo.lean:
  gmo/(Ξ−N) and Σ⁰−Λ) exactly; if it does not, the probe is broken and no result is reported.

## Outcomes (all reported, none selected)
- (A) For a middle order, the lock "GMO > 0 ⇔ Λ > Σ⁰" of signs_of_orientation fails.
- (B) The lock holds for the middle orders too.
- (C) The root-sl₂ Casimir does not commute with the braiding or the octet projector: method fails.
No order or orientation is chosen by comparison with data. PDG octet masses (N 938.92,
Σ 1193.15, Ξ 1318.29, Λ 1115.68 MeV) enter only in a final comparison line. q₀ (proton pin
1.1099785827513808) enters only for display.
