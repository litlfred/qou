# Preregistration: S5 stabiliser action on the zero mode of each odd spin structure on Bring

Written 2026-12-29 before the probe runs. Owner, 2026-12-29: "keep going. try derive".

## Question
For each odd theta characteristic θ = O(D) of Bring's curve (tritangent plane ℓ, ℓ|C = 2D), how does
its stabiliser H ⊂ S5 act on the zero mode H⁰(θ)?

## Method (exact)
- Bring: Σx = Σx² = Σx³ = 0 in P⁴. Adjunction plus Poincaré residue: H⁰(K) = (linear forms) ⊗ sign.
- If g·ℓ = λ(g)ℓ, then g acts on the differential ω_ℓ by χ(g) = sign(g)·λ(g).
- θ = O(D) carries the canonical H-linearisation (D is H-invariant). A spin lift is O(D) ⊗ ψ with
  ψ² = χ⁻¹; H then acts on the zero mode s_D by ψ.
- So: H acts on the zero mode by a genuine character iff χ is a square in Hom(H, C*). Otherwise the
  action is only by a double cover of H (an element of order 2 acts with order 4: spinorial).
- Planes are found inside eigenspaces of the stabiliser subgroups (order 6 and order 2) on linear
  forms; tritangency is tested exactly (the 6 points of ℓ ∩ C coalesce in pairs).

## Predictions
- P1: exactly 120 tritangent planes, in S5 orbits of sizes 20, 20, 20, 60 with stabilisers of
  orders 6, 6, 6, 2 (matches prop:bring-theta-characteristic-orbits). If this fails, the method is
  wrong and no χ is reported.
- P2: no prediction about χ or about which orbits are spinorial.
