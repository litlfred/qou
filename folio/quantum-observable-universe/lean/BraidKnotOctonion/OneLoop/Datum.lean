import BraidKnotOctonion.OneLoop.HigherLoops

/-!
# The Neumann–Zagier datum of an ideal triangulation

Let `T` be an ideal triangulation of an oriented manifold with one cusp, by `n` tetrahedra, and
choose a quad type `q`, an edge `I₀` and a closed curve `L` in the link of the cusp. The numbers
`G`, `G'`, `G''` say how often the edges with the parameters `z`, `z'`, `z''` of a tetrahedron are
glued to an edge of `T`, or are passed by the curve. The **Neumann–Zagier datum** is `(z, A, B)`,
where `A = G - G'` and `B = G'' - G'` with the row of the curve in the place of the row of `I₀`,
and `z` solves the gluing equations. The enhanced datum also has a combinatorial flattening `f`.
The vector `ν` is `2 - ∑ G'` for an edge and `- ∑ G'` for the curve.

* `solves_iff`: the shapes solve the equations of all edges and of the curve exactly when
  `z ^ A · z'' ^ B = (-1) ^ ν`, equation (2.12) of the source.
* `isFlattening_iff`: integers `f, f', f''` with `f + f' + f'' = 1` are a flattening exactly when
  `A f + B f'' = ν`, equation (2.11) of the source.
* `nzNu_eq`: the vector `ν` of the higher-loop invariants does not depend on the flattening.
* `oneLoop_eq`: the one-loop invariant is `½ det (A Δ_{z''} + B Δ_z⁻¹) z^{f''} z''^{-f}`.

The two equivalences are one statement about a commutative group (`equations_iff`). The shapes are
units of any commutative ring.

-- Ref: [dimofte-garoufalidis-2013] arXiv:1202.6268, Definitions 1.1, 1.2 and 2.1
-/

set_option autoImplicit false

namespace OneLoop

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing Finset

variable {n : ℕ} (T : Triangulation n) {R : Type*} [CommRing R]

/-- `A = G - G'`, with the row of the curve in the place of the row of the edge `I₀`. -/
def datumA (q : Fin n → Fin 3) (I₀ : Fin n) (L : Loop T.gluing) (I i : Fin n) : ℤ :=
  row T I₀ L I (i, q i) - row T I₀ L I (i, q i + 1)

/-- `B = G'' - G'`, with the row of the curve in the place of the row of the edge `I₀`. -/
def datumB (q : Fin n → Fin 3) (I₀ : Fin n) (L : Loop T.gluing) (I i : Fin n) : ℤ :=
  row T I₀ L I (i, q i + 2) - row T I₀ L I (i, q i + 1)

/-- `ν = 2 - ∑ G'` for an edge, and `ν = - ∑ G'` for the curve. -/
def datumNu (q : Fin n → Fin 3) (I₀ : Fin n) (L : Loop T.gluing) (I : Fin n) : ℤ :=
  (if I = I₀ then 0 else 2) - ∑ i, row T I₀ L I (i, q i + 1)

/-- **The Neumann–Zagier datum** `(z, A, B)`: the shapes `x (i, q i) = z i` and their companions
`z' = 1 / (1 - z)`, `z'' = 1 - 1 / z` solve the gluing equations of all edges and of the curve. -/
structure IsDatum (L : Loop T.gluing) (x : Fin n × Fin 3 → Rˣ) : Prop where
  shape : IsShape x
  edge : ∀ I, Solves x (edgeRow T I)
  curve : Solves x (curveRow T L)

theorem prod_three {G : Type*} [CommGroup G] (g : Fin 3 → G) (q : Fin 3) :
    ∏ c, g c = g q * g (q + 1) * g (q + 2) := by
  rw [Fin.prod_univ_three]
  fin_cases q
  · rfl
  · exact mul_rotate _ _ _
  · exact (mul_rotate _ _ _).symm

section Group

theorem prod_zpow_sum {ι G : Type*} [CommGroup G] (s : Finset ι) (g : ι → ℤ) (a : G) :
    ∏ i ∈ s, a ^ g i = a ^ ∑ i ∈ s, g i :=
  (map_sum ((zmultiplesHom (Additive G)) (Additive.ofMul a)) g s).symm

variable {G : Type*} [CommGroup G] {y : Fin n × Fin 3 → G} {t : G}

/-- Elimination of the second parameter of each tetrahedron, when the product of the three
parameters is `t`. -/
theorem prod_eliminate (hy : ∀ i, ∏ c, y (i, c) = t) (q : Fin n → Fin 3) (H : Fin n × Fin 3 → ℤ) :
    ∏ p, y p ^ H p = (∏ i, y (i, q i) ^ (H (i, q i) - H (i, q i + 1)) *
      y (i, q i + 2) ^ (H (i, q i + 2) - H (i, q i + 1))) * t ^ ∑ i, H (i, q i + 1) := by
  rw [← prod_zpow_sum, ← prod_mul_distrib, Fintype.prod_prod_type]
  refine prod_congr rfl fun i _ => ?_
  rw [prod_three _ (q i), ← hy i, prod_three _ (q i), mul_zpow, mul_zpow, zpow_sub, zpow_sub]
  generalize y (i, q i) ^ H (i, q i) = a
  generalize y (i, q i) ^ H (i, q i + 1) = b
  generalize y (i, q i + 1) ^ H (i, q i + 1) = c
  generalize y (i, q i + 2) ^ H (i, q i + 2) = d
  generalize y (i, q i + 2) ^ H (i, q i + 1) = e
  rw [show a * b⁻¹ * (d * e⁻¹) * (b * c * e) = a * c * d * (b * b⁻¹) * (e * e⁻¹) by
    simp only [mul_comm, mul_left_comm, mul_assoc]]
  simp

/-- The product of the left sides of the equations of all edges. -/
theorem prod_edges (hy : ∀ i, ∏ c, y (i, c) = t) :
    ∏ I, ∏ p, y p ^ edgeRow T I p = ∏ _I : Fin n, t ^ (2 : ℤ) := by
  rw [prod_comm]
  rw [prod_congr rfl fun p _ => (prod_zpow_sum univ (fun I => edgeRow T I p) (y p)).trans
    (congrArg _ (sum_edgeRow T p)), Fintype.prod_prod_type]
  exact prod_congr rfl fun i _ => by rw [prod_zpow, hy]

/-- **The equations with `A`, `B` and `ν`.** Let the product of the three parameters of every
tetrahedron be `t`. The equations "the product at every edge is `t²`, and the product along the
curve is `1`" are equivalent to `y ^ A · y'' ^ B = t ^ ν`.

**Why.** Eliminating `y'` turns the equation of a row into the equation of `A`, `B` and `ν` for this
row. The equation of the edge `I₀` is left out, but the product of the equations of all edges
always holds, since every tetrahedron has two edges of each type. -/
theorem equations_iff (hy : ∀ i, ∏ c, y (i, c) = t) (q : Fin n → Fin 3) (I₀ : Fin n)
    (L : Loop T.gluing) :
    ((∀ I, ∏ p, y p ^ edgeRow T I p = t ^ (2 : ℤ)) ∧ ∏ p, y p ^ curveRow T L p = 1) ↔
      ∀ I, ∏ i, y (i, q i) ^ datumA T q I₀ L I i * y (i, q i + 2) ^ datumB T q I₀ L I i =
        t ^ datumNu T q I₀ L I := by
  have key : ∀ I, (∏ i, y (i, q i) ^ datumA T q I₀ L I i * y (i, q i + 2) ^ datumB T q I₀ L I i =
      t ^ datumNu T q I₀ L I) ↔
        ∏ p, y p ^ row T I₀ L I p = t ^ (if I = I₀ then 0 else 2 : ℤ) := fun I => by
    rw [prod_eliminate hy q, datumNu, zpow_sub, eq_mul_inv_iff_mul_eq]
    rfl
  simp only [key]
  constructor
  · rintro ⟨he, hc⟩ I
    by_cases h : I = I₀
    · simpa [row, h] using hc
    · simpa [row, h] using he I
  · intro h
    have hne : ∀ I, I ≠ I₀ → ∏ p, y p ^ edgeRow T I p = t ^ (2 : ℤ) := fun I hI => by
      simpa [row, hI] using h I
    refine ⟨fun I => ?_, by simpa [row] using h I₀⟩
    by_cases hI : I = I₀
    · subst hI
      have hp := prod_edges T hy
      rw [← mul_prod_erase univ _ (mem_univ I), ← mul_prod_erase univ (fun _ => t ^ (2 : ℤ))
        (mem_univ I), prod_congr rfl fun J hJ => hne J (ne_of_mem_erase hJ)] at hp
      exact mul_right_cancel hp
    · exact hne I hI

end Group

/-- The three shape parameters of a tetrahedron have the product `-1`. -/
theorem IsShape.prod_eq {x : Fin n × Fin 3 → Rˣ} (hx : IsShape x) (i : Fin n) :
    ∏ c, x (i, c) = -1 := by
  have h0 := hx i 0
  have h1 := hx i 1
  simp only [zero_add, Fin.isValue, show (1 : Fin 3) + 1 = 2 from rfl] at h0 h1
  refine Units.ext ?_
  simp only [Fin.prod_univ_three, Units.val_mul, Units.val_neg, Units.val_one]
  linear_combination -(x (i, 2) : R) * h0 - h1

/-- **The gluing equations in the form `z ^ A · z'' ^ B = (-1) ^ ν`.** Let `z`, `z'`, `z''` be shape
parameters. They form a Neumann–Zagier datum, so that they solve the equations of all edges and of
the curve, exactly when `∏ᵢ zᵢ ^ A_{Ii} z''ᵢ ^ B_{Ii} = (-1) ^ ν_I` for every row `I`. This holds
for every quad type and for every edge that is left out.

Cited result: arxiv-1202.6268v2#definition:1.1 -/
-- Ref: [dimofte-garoufalidis-2013] Definition 1.1, equations (2.7), (2.8) and (2.12)
theorem isDatum_iff {x : Fin n × Fin 3 → Rˣ} (hx : IsShape x) (q : Fin n → Fin 3) (I₀ : Fin n)
    (L : Loop T.gluing) :
    IsDatum T L x ↔
      ∀ I, ∏ i, x (i, q i) ^ datumA T q I₀ L I i * x (i, q i + 2) ^ datumB T q I₀ L I i =
        (-1) ^ datumNu T q I₀ L I := by
  rw [← equations_iff T hx.prod_eq q I₀ L]
  have h2 : (-1 : Rˣ) ^ (2 : ℤ) = 1 := Even.neg_one_zpow even_two
  rw [h2]
  exact ⟨fun h => ⟨h.edge, h.curve⟩, fun h => ⟨hx, h.1, h.2⟩⟩

/-- **A combinatorial flattening is an integral solution of `A f + B f'' = ν`.** Integers
`f, f', f''` for each tetrahedron are a flattening for the curve `L` exactly when
`f + f' + f'' = 1` for each tetrahedron, and `∑ᵢ A_{Ii} fᵢ + B_{Ii} f''ᵢ = ν_I` for every row `I`.

Cited result: arxiv-1202.6268v2#definition:2.1 -/
-- Ref: [dimofte-garoufalidis-2013] Definition 2.1, equations (2.10a), (2.10b) and (2.11)
theorem isFlattening_iff (f : Fin n × Fin 3 → ℤ) (q : Fin n → Fin 3) (I₀ : Fin n)
    (L : Loop T.gluing) :
    IsFlattening T L f ↔ (∀ i, ∑ c, f (i, c) = 1) ∧
      ∀ I, ∑ i, (datumA T q I₀ L I i * f (i, q i) + datumB T q I₀ L I i * f (i, q i + 2)) =
        datumNu T q I₀ L I := by
  have key : (∀ i, ∑ c, f (i, c) = 1) →
      (((∀ I, ∑ p, edgeRow T I p * f p = 2) ∧ ∑ p, curveRow T L p * f p = 0) ↔
        ∀ I, ∑ i, (datumA T q I₀ L I i * f (i, q i) + datumB T q I₀ L I i * f (i, q i + 2)) =
          datumNu T q I₀ L I) := fun h => by
    have e := equations_iff T (y := fun p => Multiplicative.ofAdd (f p))
      (t := Multiplicative.ofAdd 1) (fun i => by rw [← ofAdd_sum, h i]) q I₀ L
    simpa only [← ofAdd_zsmul, ← ofAdd_add, ← ofAdd_sum, ← ofAdd_zero, smul_eq_mul, mul_one,
      Multiplicative.ofAdd.injective.eq_iff] using e
  exact ⟨fun h => ⟨h.tet, (key h.tet).1 ⟨h.edge, h.curve⟩⟩,
    fun h => ⟨h.1, ((key h.1).2 h.2).1, ((key h.1).2 h.2).2⟩⟩

/-- For the four choices `c`, the vector `A f + B f''` of the higher-loop invariants is `ν` in the
form `2 - ∑ G'` or `- ∑ G'`, so it does not depend on the flattening. -/
theorem nzNu_eq (c : Choice T) (I : Fin n) : nzNu T c I = datumNu T c.quad c.omitted c.loop I :=
  ((isFlattening_iff T c.flat c.quad c.omitted c.loop).1 c.isFlattening).2 I

/-- **The one-loop invariant in the form of the source**,
`τ = ½ det (A Δ_{z''} + B Δ_z⁻¹) z^{f''} z''^{-f}`. The determinant is the value of the volume form
of `Rⁿ` on the rows.

Cited result: arxiv-1202.6268v2#definition:1.2 -/
-- Ref: [dimofte-garoufalidis-2013] Definition 1.2, equation (1.8)
theorem oneLoop_eq [Invertible (2 : R)] (x : Fin n × Fin 3 → Rˣ) (c : Choice T) :
    oneLoop T x c = ⅟2 * ((Pi.basisFun R (Fin n)).det (fun I i =>
      (nzA T c I i : R) * x (i, c.quad i + 2) +
        (nzB T c I i : R) * ((x (i, c.quad i))⁻¹ : Rˣ)) *
      (∏ i, x (i, c.quad i) ^ c.flat (i, c.quad i + 2) *
        x (i, c.quad i + 2) ^ (-c.flat (i, c.quad i)) : Rˣ)) :=
  rfl

end OneLoop
