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
  (`vacuum-quantum-plane-intro`, `def:quantum-plane-covariant-action`). Its two letters are the holomorphic
  coordinates of a q-deformed ℂ²; its growth dimension is 2 (see §4). The sphere P(V) is its projective quotient and carries no dilatation.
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
- **Vac(V) ⊗ Vac(V̄)** (ℓ = 4, the ring of `q-laplacian-heat-dimension`): traces on a tensor product
  multiply, so it gives [n]⁴, four gears. A sum of two ℓ = 2 series belongs instead to the direct sum
  Vac(V) ⊕ Vac(V̄), a particle and its antiparticle counted as two separate fields. (Corrected after the
  checker; an earlier version said "sum" for the tensor product.)

So **the number of gears is the number of letters that the transport rotates**, not the number of
independent rotations: Λ is a single U(1), yet it gives [n]² on the plane because the plane has two
letters.

## 4. Answer

- On the book's two-letter ring, the quantum plane, the count is two gears: **this gives the Li₃ shape
  Σ xⁿ/(n[n]²) of the lead; the fourth power of D is not its source.** A fourth power of an operator adds
  no gear, only a factor 4 in front (#22858). The two-letter ring is the ring of holomorphic functions,
  with growth dimension 2. All functions on a space of real dimension 4 need the conjugate letters too:
  that is the four-letter ring Vac(V) ⊗ Vac(V̄), with four gears, for which the book's page finds growth
  dimension 4. So two gears belong to the two-letter ring, and real dimension 4 to four gears.
- **Three choices of mine, all named:**
  1. the transport along the charge line is the grading automorphism Λ⁻¹; no page identifies the two;
  2. **what carries the charge.** The formula gives every state one factor x, whatever its degree: one
     charged particle whose place is in the plane. If instead the letters u, v carry the charge, degree k
     gets x^k and tr Tⁿ = (1 − xⁿq^{−2n})^{−ℓ}. Then x sits inside the gears, and the sum no longer has the
     shape xⁿ/(n[n]²). With the charge on the letters, particle and antiparticle on the product ring give
     (1 − xⁿq^{−2n})^{−2}(1 − x^{−n}q^{−2n})^{−2}, again a product;
  3. **convergence.** After x ↦ q²x the terms behave like xⁿ/n, because of the state k = 0, on which the
     transport is 1. So the series needs |x| < 1 and diverges at x = 1, exactly where the charge would be
     read off. With the clock q^{−2(k+1)} of #22858 the factor q² goes away and x = 1 is allowed. That
     shift is one more choice.
- The book itself leaves the dimension of the gauge field a choice.
- No operator D of the matter with a charge line is on a page, so log det D² itself is not computed here.
  What is computed is log det(1 − xT) for the book's grading automorphism.

## 5. Addendum (session_01EucfRqUgHj8WssG2gQj3in, #22858): the book's turn is not Λ

The book does define one turn: `def:categorical-time`, the time operator T, q^{a(a+2)/2} on the label a
(`prop:twist-symmetric-power`, `prop:super-time-square`). With T⁻¹ in place of Λ⁻¹ (the minus sign is needed: for q > 1 the sum with T⁺ⁿ diverges), the quantum
plane gives tr T^{−n} = Σ_a (a + 1) q^{−n a(a+2)/2}: a theta-like sum, with no exact gears. It gives one gear only in the
limit q → 1 (their result; the form of the sum is checked by hand here, the limit is not). My rule R2
asked for an operator of the book as the transport. The book fixes what one turn is, T. So the two gears of §3 need
Λ⁻¹ in place of the book's turn. Whether a closed line makes one turn each time it closes is a further
premise in either case (checker; #22858 has the same correction open).
