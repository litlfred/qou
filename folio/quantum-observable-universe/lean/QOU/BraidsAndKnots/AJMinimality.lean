import QOU.BraidsAndKnots.AJTorusAnnihilation

/-!
# QOU.Machinery.AJMinimality — the order-three operator of the figure eight knot

Two facts about the homogenised order-3 operator `ajHomElement` that kills the coloured Jones function
of `4₁`, over any commutative ring `K` with a unit parameter `q`:

* `hc3_ne_zero`: its `L³` coefficient `hc3 = −feRhs·feCoeff₂` is nonzero wherever `feRhs` and `feCoeff₂`
  are, so it has order exactly 3 at generic `q`.
* `figureEight_not_homogAnnihilator`: the triple `(feCoeff₀, feCoeff₁, feCoeff₂)` of the inhomogeneous
  order-2 recurrence is not a homogeneous recurrence.

That no homogeneous recurrence of order at most two holds is
`QOU.BraidsAndKnots.FigureEightJones.eq_zero_of_order_two` (`StrongAJFigureEightTheorem.lean`), for
coefficients in `k[t^{±1}][M^{±1}]`. The restriction on the coefficients is needed. With arbitrary
functions `ℤ → K` as coefficients the statement is false: `c₀(N) = J(N+1)`, `c₁(N) = -J(N)`, `c₂ = 0`
is a homogeneous recurrence.

  -- Ref: [nguyen-tran-2021] Theorem 1;
  --      QOU.Machinery.AJTorusAnnihilation.ajHomElement_annihilates
-/

noncomputable section

namespace QOU.Machinery.AJMinimality

open _root_.QuantumTorus
open QOU.Machinery.QuantumTorusAJ
open QOU.Machinery.AJTorusAnnihilation
open QOU.BraidKnot.AJFigureEight

variable {K : Type*} [CommRing K]

/-! ### 1. Order-exactness: the `L³` leading coefficient of `Â_hom` is nonzero -/

/-- The `L³` coefficient of the homogenised order-3 operator, evaluated at a
    nonnegative colour, is `−(feRhs·feCoeff₂)`. -/
theorem hc3_eq (q : K) (M : ℕ) :
    hc3 q (M : ℤ) = -(feRhs q (q ^ M) * feCoeff 2 q (q ^ (M + 1))) := by
  have hM0 : ((M : ℤ)).toNat = M := by omega
  have hM1 : ((M : ℤ) + 1).toNat = M + 1 := by omega
  simp only [hc3, bFn, aFn]
  rw [hM0, hM1]

/-- **`Â_hom` is genuinely order 3 — order-exactness (sorry-free).**  Wherever
    `feRhs` and the top figure-eight coefficient `feCoeff₂` are nonzero (the
    generic-`q` condition), the `L³` coefficient `hc3` of the homogenised
    operator is nonzero.  So `ajHomElement` is not a disguised order-≤2 operator;
    its `topDeg` is exactly 3, the reference degree the `minimality` field is
    stated against.  This is a NECESSARY ingredient of minimality, not the whole
    of it. -/
theorem hc3_ne_zero [IsDomain K] {q : K} (M : ℕ)
    (hb : feRhs q (q ^ M) ≠ 0) (ha2 : feCoeff 2 q (q ^ (M + 1)) ≠ 0) :
    hc3 q (M : ℤ) ≠ 0 := by
  rw [hc3_eq]
  exact neg_ne_zero.mpr (mul_ne_zero hb ha2)

/-- `hc3` is literally the `L³` coefficient of the torus element `ajHomElement`
    (`coeffAt … 3 = hc3`).  Combined with `hc3_ne_zero`, this witnesses
    `topDeg (ajHomElement q) = 3` at generic `q`. -/
theorem coeffAt_ajHomElement_three (q : K) :
    coeffAt (ajHomElement q) 3 = hc3 q := by
  funext N
  simp only [ajHomElement, homElement, coeffAt_add, coeffAt_monomial, Pi.add_apply]
  norm_num

/-! ### 2. The homogeneous-annihilator predicate and the order-2 obstruction -/

/-- An order-≤2 **homogeneous** annihilator of the `4₁` tower: coefficient
    functions `c₀,c₁,c₂ : ℤ→K` with
    `c₀(N)·J(N) + c₁(N)·J(N+1) + c₂(N)·J(N+2) = 0` at every colour. -/
def IsHomogAnnihilator (q : K) (c0 c1 c2 : ℤ → K) : Prop :=
  ∀ N : ℤ, c0 N * J41 q N + c1 N * J41 q (N + 1) + c2 N * J41 q (N + 2) = 0

/-- **Order-2 obstruction (sorry-free).**  The order-2 figure-eight coefficient
    triple `(feCoeff₀, feCoeff₁, feCoeff₂)` is **not** a homogeneous annihilator:
    at any colour `M` where `feRhs q (q^M) ≠ 0` it sends the tower to
    `feRhs ≠ 0`, not `0`.  So the naive order-2 candidate — whose homogenisation
    is `Â_hom` — fails.  All triples with coefficients in `k[t^{±1}][M^{±1}]` are
    ruled out by `FigureEightJones.eq_zero_of_order_two`. -/
theorem figureEight_not_homogAnnihilator {q : K} {M : ℕ}
    (hq : IsUnit q) (hb : feRhs q (q ^ M) ≠ 0) :
    ¬ IsHomogAnnihilator q (aFn q 0) (aFn q 1) (aFn q 2) := by
  intro h
  have hM := h (M : ℤ)
  have hact : act2 (ggmElement (aFn q 0) (aFn q 1) (aFn q 2)) (J41 q) (M : ℤ)
      = feRhs q (q ^ M) := act2_ggmElement_inhom hq M
  rw [act2_ggmElement] at hact
  simp only [add_zero] at hact hM
  rw [hM] at hact
  exact hb hact.symm

end QOU.Machinery.AJMinimality
