# Preregistration: why the weak vertex factor has exponent 2 (bean qou-7kxf)

Written 2026-12-13 before any code here was run. Scope (a). Exact arithmetic, no measured value.

Background. `OneSidedVertexNormalisation.lean` carries two open readings of the two-vertex factor:
the product reading `(1+o)^-2` (class `OneSidedVertexNormalised 2`) and the composed-rapidity
reading `(1+d)^-1`, `d = o ⊕ o` (class `ComposedRapidityVertex`). They differ by exactly `1+o²`.
PR #14068: the connected part of a product of generators is the product of their departures,
with connected h-order = number of generators; the whole product has plain order 1.

Literature: Fermi contact amplitude from W exchange is G_F/√2 = g²/(8 M_W²): one coupling g per
vertex, two vertices (standard; Peskin–Schroeder ch. 20, Fermi 1934). Exponent = vertex count.

Claims tested.
C1 (Lean, generic). For a multiplicative functional χ (a ring hom, i.e. a one-dimensional
    representation such as the Gibbs/trivial channel T ↦ q), χ(D₁⋯D_k) = Π χ(D_j). So a per-vertex
    scalar factor f on each departure gives f^k on the connected part: the product reading.
C2 (Lean, generic). The fused vertex (both weights multiplied first, weight q², one departure)
    with per-vertex factor "symmetric average over right weight" gives f_fused·(1+o₁₂) = 1 with
    o₁₂ the odd part of q²: the composed reading. Product and fused readings differ by 1+o².
C3 (exact, H_3 and H_2). The ψ⁴ product W(0,1)·W(1,2) has connected order 2 and plain order 1
    (from PR #14068); the fused single vertex σ₀⁸ has order 1. So "two vertices" is the
    connected reading and "one vertex of doubled writhe" is the fused reading.
Verdict rule. If C1–C3 hold, record: exponent 2 = number of factors in the connected part,
    which follows once the per-vertex Gibbs factor is granted (still a hypothesis, Conditional).
    This does not derive the per-vertex factor itself. Report negatives as they come.
