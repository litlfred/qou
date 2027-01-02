# One gear or two: which space does the book give to matter around a charge line?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value, no
number for α.

Lead (owner, via swarm manager #2): "need D^4 was also a Li_3 or so". Question: around a closed charge line
with holonomy x, does log det give Σ xⁿ/(n[n]) (one gear, Li₂ shape) or Σ xⁿ/(n[n]²) (two gears, Li₃
shape)? The number of gears is the number of planes in which matter can turn. Derive it from the book.

## 1. Rules

*Ordering: these rules and the derivation were committed together (89e6460f6df), not in separate commits.*

- **R1.** Use only the space the book gives to matter or to the vacuum, with page and label. Do not choose a
  dimension.
- **R2.** The charge-line holonomy x enters a winding-n sector as xⁿ, and the sector counts
  tr(Tⁿ)/n for the transport T along the line. So log det(1 − xT) = −Σ xⁿ tr(Tⁿ)/n. T must be an operator of
  the book. If it is not on a page, say that the choice of T is mine.
- **R3.** Count the factors of [n] in tr(Tⁿ). Report the shape with its power of q and its constant.
- **R4.** If the book leaves the dimension open, say so; a "no answer" is a result.

## 2. The space the book gives

- The vacuum ring is the **quantum plane** `O_q` with two letters u, v, uv = q·vu
  (`vacuum-quantum-plane-intro`, `def:quantum-plane-covariant-action`). As a space, it is a q-deformation
  of ℂ², real dimension 4. The sphere P(V) is its projective quotient and carries no dilatation.
- Its grading automorphism is the Wess–Zumino dilatation Λ: u ↦ q²u, v ↦ q²v, acting on degree k as q^{2k}
  (`q-casimir-from-dilatation`). It rotates both letters at once.
- `q-laplacian-heat-dimension` counts on Vac(V) ⊗ Vac(V̄) (four letters). It finds growth dimension 4,
  heat-trace dimension 4 at q = 1 and 0 at every q > 1, and says in so many words: *"Which of these notions,
  if either, gives the dimension of the gauge field is not decided here; that dimension remains a
  choice."*

## 3. Derivation

Take T = Λ⁻¹ (**my choice** of transport: the book's grading automorphism, with its inverse so that the
series converges for q > 1). The degree-k part of a ring with ℓ letters has rank C(k + ℓ − 1, ℓ − 1), so

  tr(Λ^{−n}) = Σ_k C(k + ℓ − 1, ℓ − 1) q^{−2nk} = (1 − q^{−2n})^{−ℓ},

and 1 − q^{−2n} = q^{−n}(q − q⁻¹)[n], with the balanced [n]. Hence

  log det(1 − xΛ⁻¹) = −(q − q⁻¹)^{−ℓ} Σ_n (q^ℓ x)ⁿ / (n [n]^ℓ).

- **One letter** (ℓ = 1, the ring K[u]): Σ xⁿ/(n[n]), one gear, the Li₂ shape.
- **The quantum plane** (ℓ = 2, the book's vacuum ring): **Σ xⁿ/(n[n]²), two gears, the Li₃ shape**, with x
  replaced by q²x and an overall factor (q − q⁻¹)^{−2}.
- **Vac(V) ⊗ Vac(V̄)** (ℓ = 4, the ring of `q-laplacian-heat-dimension`), if Λ acts on all four letters:
  [n]⁴, four gears. If x acts on V and x⁻¹ on V̄, the result is the sum of two ℓ = 2 series, in x and in
  x⁻¹.

So **the number of gears is the number of letters that the transport rotates**, not the number of
independent rotations: Λ is a single U(1), yet it gives [n]² on the plane because the plane has two
letters.

## 4. Answer

- On the book's vacuum ring, the quantum plane, the count is two gears: the Li₃ shape Σ xⁿ/(n[n]²). This is
  the "D⁴" of the lead. The quantum plane *is* ℂ², real dimension 4, and the sphere is its quotient, so
  "one plane" and "D⁴" are not two different candidates here.
- This needs one choice of mine: the transport along the charge line is the grading automorphism Λ⁻¹. No
  page identifies the charge-line transport with Λ.
- For the paired ring Vac(V) ⊗ Vac(V̄), the count depends on how x acts on V̄: four gears, or two series of
  two gears. The book itself leaves the dimension of the gauge field a choice.
- No operator D of the matter with a charge line is on a page, so log det D² itself is not computed here.
  What is computed is log det(1 − xT) for the book's grading automorphism.
