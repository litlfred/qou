import HeckeTemperleyLieb.HeckeH4Characters
import HeckeTemperleyLieb.HeckeH4BlockMap22
import HeckeTemperleyLieb.HeckeH4BlockMap31
import HeckeTemperleyLieb.HeckeH4BlockMap211
import Mathlib.Data.Matrix.Basic
import Mathlib.Tactic

/-!
# QOU.Machinery.HeckeH4WedderburnCoord — the 24×24 coordinate matrix of the rank-4 Wedderburn map

Wedderburn tranche **W3 (part 1 of 3)** (bean `qou-308a`; design provenance:
the H₄ Wedderburn design doc §4, session scratchpad
`h4_wedderburn_iso/design.md`): the matrix-literal layer of the inverse side
of $H_4(q) \cong K \times K \times M_2(K) \times M_3(K) \times M_3(K)$.

* `coordM` — the 24×24 coordinate matrix $A$ of the assembled map
  $(\chi_+, \chi_-, \rho_{22}, \rho_{31}, \rho_{211})$ on the subscript NF
  basis (rows `chi_plus, chi_minus, rho22_{00..11}, rho31_{00..22},
  rho211_{00..22}`, columns the 24 basis words), authored per-row
  (`coordMRow0 … coordMRow23`) in atom-separated form — only `q⁻¹`,
  `(q ^ 2 + 1)⁻¹`, `(q ^ 4 + q ^ 2 + 1)⁻¹`, `(q ^ 4 + 1)⁻¹` powers;
* `coordMInv` — its symbolic inverse $A^{-1}$ (sympy, 24×24 inversion over
  $\mathbb{Q}(q)$, from
  `computations/h4_wedderburn/hecke-h4-wedderburn-seminormal.data.json`).
  **Nothing is trusted from the computation** — the product identities are
  proved entry-by-entry in `HeckeH4WedderburnMul*.lean`;
* `wvec` / `homVec` — the stacked component vector and the stacked
  coordinates of the assembled map;
* `wedderburnInvV₄` — the inverse coordinate map, *defined* as the matrix
  action `(coordMInv q).mulVec (wvec …)`;
* `homVec_eq_mulVec` — the glue identifying the assembled map's stacked
  coordinates with `(coordM q).mulVec v` (24 coordinate goals, each closed
  by `ring` after unfolding — both sides are the same $A$-row applied to `v`).

HONESTY (STRICT, §"Axiomatization is NOT a Proof"): every lemma is
discharged by computation — no axiom, no `sorry`, no conditional class, no
`native_decide`; the sympy cofactors are *payloads*, re-verified by Lean's
`linear_combination` kernel check.

Base ring (§7c): any commutative ring, with `Ring.inverse`; no
archimedean construct.

-- Ref: [wenzl1988] https://doi.org/10.1007/BF01239526
-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/

namespace QOU.Machinery.H4

set_option maxRecDepth 8000
set_option maxHeartbeats 1600000

variable {K : Type*} [CommRing K]

/-- Expansion of a `Fin 24` sum into numeral-indexed components — the
    index normal form every per-entry goal below uses (the
    `Fin.sum_univ_succ` towers do not match numeral atoms). -/
theorem sum_univ_24 {M : Type*} [AddCommMonoid M] (f : Fin 24 → M) :
    ∑ i, f i = f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 + f 8 + f 9 + f 10 + f 11 + f 12 + f 13 + f 14 + f 15 + f 16 + f 17 + f 18 + f 19 + f 20 + f 21 + f 22 + f 23 := by
  simp [Fin.sum_univ_succ, add_assoc]

/-- Row 0 of the coordinate matrix $A$. -/
noncomputable def coordMRow0 (q : K) : Fin 24 → K :=
  ![1,
    q,
    q,
    q ^ 2,
    q ^ 2,
    q ^ 3,
    q,
    q ^ 2,
    q ^ 2,
    q ^ 2,
    q ^ 3,
    q ^ 3,
    q ^ 3,
    q ^ 3,
    q ^ 3,
    q ^ 4,
    q ^ 4,
    q ^ 4,
    q ^ 4,
    q ^ 4,
    q ^ 5,
    q ^ 5,
    q ^ 5,
    q ^ 6]

/-- Row 1 of the coordinate matrix $A$. -/
noncomputable def coordMRow1 (q : K) : Fin 24 → K :=
  ![1,
    -(Ring.inverse q),
    -(Ring.inverse q),
    (Ring.inverse q) ^ 2,
    (Ring.inverse q) ^ 2,
    -(Ring.inverse q) ^ 3,
    -(Ring.inverse q),
    (Ring.inverse q) ^ 2,
    (Ring.inverse q) ^ 2,
    (Ring.inverse q) ^ 2,
    -(Ring.inverse q) ^ 3,
    -(Ring.inverse q) ^ 3,
    -(Ring.inverse q) ^ 3,
    -(Ring.inverse q) ^ 3,
    -(Ring.inverse q) ^ 3,
    (Ring.inverse q) ^ 4,
    (Ring.inverse q) ^ 4,
    (Ring.inverse q) ^ 4,
    (Ring.inverse q) ^ 4,
    (Ring.inverse q) ^ 4,
    -(Ring.inverse q) ^ 5,
    -(Ring.inverse q) ^ 5,
    -(Ring.inverse q) ^ 5,
    (Ring.inverse q) ^ 6]

/-- Row 2 of the coordinate matrix $A$. -/
noncomputable def coordMRow2 (q : K) : Fin 24 → K :=
  ![1,
    q,
    -(Ring.inverse (q ^ 2 + 1))*(Ring.inverse q),
    -(Ring.inverse (q ^ 2 + 1)),
    -(Ring.inverse (q ^ 2 + 1)),
    -q*(Ring.inverse (q ^ 2 + 1)),
    q,
    -(Ring.inverse (q ^ 2 + 1)),
    q ^ 2,
    -(Ring.inverse (q ^ 2 + 1)),
    -q*(Ring.inverse (q ^ 2 + 1)),
    -q*(Ring.inverse (q ^ 2 + 1)),
    -q*(Ring.inverse (q ^ 2 + 1)),
    -q*(Ring.inverse (q ^ 2 + 1)),
    -q*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    (Ring.inverse q) ^ 2,
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    (Ring.inverse q),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)),
    (Ring.inverse q),
    1]

/-- Row 3 of the coordinate matrix $A$. -/
noncomputable def coordMRow3 (q : K) : Fin 24 → K :=
  ![0,
    0,
    1,
    -(Ring.inverse q),
    q,
    -1,
    0,
    -(Ring.inverse q),
    0,
    q,
    -1,
    (Ring.inverse q) ^ 2,
    -1,
    q ^ 2,
    -1,
    (Ring.inverse q),
    -q,
    0,
    (Ring.inverse q),
    -q,
    0,
    1,
    0,
    0]

/-- Row 4 of the coordinate matrix $A$. -/
noncomputable def coordMRow4 (q : K) : Fin 24 → K :=
  ![0,
    0,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2 + (Ring.inverse (q ^ 2 + 1)) ^ 2,
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) - q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) - (Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2 - (Ring.inverse (q ^ 2 + 1)) ^ 2,
    0,
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    0,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) - q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) - (Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2 - (Ring.inverse (q ^ 2 + 1)) ^ 2,
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2 - (Ring.inverse (q ^ 2 + 1)) ^ 2,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2 + q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2 + (Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2 - (Ring.inverse (q ^ 2 + 1)) ^ 2,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2 - q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2 - q*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) + q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) + (Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q),
    0,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2 - q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2 - q*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) + q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) + (Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q),
    0,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2 + (Ring.inverse (q ^ 2 + 1)) ^ 2,
    0,
    0]

/-- Row 5 of the coordinate matrix $A$. -/
noncomputable def coordMRow5 (q : K) : Fin 24 → K :=
  ![1,
    -(Ring.inverse q),
    q ^ 3*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    q*(Ring.inverse (q ^ 2 + 1)),
    -(Ring.inverse q),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    (Ring.inverse q) ^ 2,
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    q*(Ring.inverse (q ^ 2 + 1)),
    q*(Ring.inverse (q ^ 2 + 1)),
    q*(Ring.inverse (q ^ 2 + 1)),
    q*(Ring.inverse (q ^ 2 + 1)),
    q*(Ring.inverse (q ^ 2 + 1)),
    -(Ring.inverse (q ^ 2 + 1)),
    -(Ring.inverse (q ^ 2 + 1)),
    q ^ 2,
    -(Ring.inverse (q ^ 2 + 1)),
    -(Ring.inverse (q ^ 2 + 1)),
    -q,
    (Ring.inverse (q ^ 2 + 1))*(Ring.inverse q),
    -q,
    1]

/-- Row 6 of the coordinate matrix $A$. -/
noncomputable def coordMRow6 (q : K) : Fin 24 → K :=
  ![1,
    q,
    q,
    q ^ 2,
    q ^ 2,
    q ^ 3,
    -(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q),
    -(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1))]

/-- Row 7 of the coordinate matrix $A$. -/
noncomputable def coordMRow7 (q : K) : Fin 24 → K :=
  ![0,
    0,
    0,
    0,
    0,
    0,
    1,
    q,
    q,
    -(Ring.inverse (q ^ 2 + 1))*(Ring.inverse q),
    q ^ 2,
    q ^ 2,
    -(Ring.inverse (q ^ 2 + 1)),
    -(Ring.inverse (q ^ 2 + 1)),
    -(Ring.inverse (q ^ 2 + 1)),
    q ^ 3,
    -q*(Ring.inverse (q ^ 2 + 1)),
    -q*(Ring.inverse (q ^ 2 + 1)),
    -q*(Ring.inverse (q ^ 2 + 1)),
    -q*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1))]

/-- Row 8 of the coordinate matrix $A$. -/
noncomputable def coordMRow8 (q : K) : Fin 24 → K :=
  ![0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    q,
    q,
    -(Ring.inverse q),
    0,
    q ^ 2,
    q ^ 2,
    -1,
    -1,
    q ^ 3,
    -q,
    -q,
    -q ^ 2]

/-- Row 9 of the coordinate matrix $A$. -/
noncomputable def coordMRow9 (q : K) : Fin 24 → K :=
  ![0,
    0,
    0,
    0,
    0,
    0,
    q ^ 8*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + (Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) - q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) - q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) - (Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q),
    q ^ 9*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 7*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 9*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 7*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - (Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - (Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - (Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 10*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 8*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 10*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 8*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 7*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 7*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 7*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 7*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 11*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 9*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 7*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 8*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 8*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 8*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 9*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 7*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2]

/-- Row 10 of the coordinate matrix $A$. -/
noncomputable def coordMRow10 (q : K) : Fin 24 → K :=
  ![1,
    q,
    -(Ring.inverse (q ^ 2 + 1))*(Ring.inverse q),
    -(Ring.inverse (q ^ 2 + 1)),
    -(Ring.inverse (q ^ 2 + 1)),
    -q*(Ring.inverse (q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + q ^ 5*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + 2*q ^ 3*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + q*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 8*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + q ^ 6*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + 2*q ^ 4*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + q ^ 2*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) - (Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 8*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + q ^ 6*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + 2*q ^ 4*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + q ^ 2*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) - q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 9*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + q ^ 7*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + 2*q ^ 5*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + q ^ 3*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) - q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) - q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))]

/-- Row 11 of the coordinate matrix $A$. -/
noncomputable def coordMRow11 (q : K) : Fin 24 → K :=
  ![0,
    0,
    1,
    -(Ring.inverse q),
    q,
    -1,
    0,
    q,
    0,
    q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 2,
    -1,
    q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q,
    q ^ 7*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) - q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) - q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))]

/-- Row 12 of the coordinate matrix $A$. -/
noncomputable def coordMRow12 (q : K) : Fin 24 → K :=
  ![0,
    0,
    0,
    0,
    0,
    0,
    0,
    q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + (Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    0,
    0,
    -q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) - (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q),
    q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    0,
    0,
    -q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) - (Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) - (Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    0,
    -q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) - q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) - q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 7*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) - q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))]

/-- Row 13 of the coordinate matrix $A$. -/
noncomputable def coordMRow13 (q : K) : Fin 24 → K :=
  ![0,
    0,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2 + (Ring.inverse (q ^ 2 + 1)) ^ 2,
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) - q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) - (Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2 - (Ring.inverse (q ^ 2 + 1)) ^ 2,
    0,
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    0,
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2 - (Ring.inverse (q ^ 2 + 1)) ^ 2,
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2 - q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2 - q*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)),
    q ^ 3*(Ring.inverse (q ^ 2 + 1))]

/-- Row 14 of the coordinate matrix $A$. -/
noncomputable def coordMRow14 (q : K) : Fin 24 → K :=
  ![1,
    -(Ring.inverse q),
    q ^ 3*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    q*(Ring.inverse (q ^ 2 + 1)),
    q,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)),
    -1,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)),
    q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)),
    0,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)),
    q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    0,
    q ^ 3*(Ring.inverse (q ^ 2 + 1)),
    0,
    0]

/-- Row 15 of the coordinate matrix $A$. -/
noncomputable def coordMRow15 (q : K) : Fin 24 → K :=
  ![1,
    q,
    -(Ring.inverse (q ^ 2 + 1))*(Ring.inverse q),
    -(Ring.inverse (q ^ 2 + 1)),
    -(Ring.inverse (q ^ 2 + 1)),
    -q*(Ring.inverse (q ^ 2 + 1)),
    -(Ring.inverse q),
    (Ring.inverse (q ^ 2 + 1))*(Ring.inverse q) ^ 2,
    -1,
    (Ring.inverse (q ^ 2 + 1))*(Ring.inverse q) ^ 2,
    (Ring.inverse (q ^ 2 + 1))*(Ring.inverse q),
    (Ring.inverse (q ^ 2 + 1))*(Ring.inverse q),
    -(Ring.inverse (q ^ 2 + 1))*(Ring.inverse q) ^ 3,
    (Ring.inverse (q ^ 2 + 1))*(Ring.inverse q),
    (Ring.inverse (q ^ 2 + 1))*(Ring.inverse q),
    (Ring.inverse (q ^ 2 + 1)),
    -(Ring.inverse (q ^ 2 + 1))*(Ring.inverse q) ^ 2,
    0,
    -(Ring.inverse (q ^ 2 + 1))*(Ring.inverse q) ^ 2,
    (Ring.inverse (q ^ 2 + 1)),
    0,
    -(Ring.inverse (q ^ 2 + 1))*(Ring.inverse q),
    0,
    0]

/-- Row 16 of the coordinate matrix $A$. -/
noncomputable def coordMRow16 (q : K) : Fin 24 → K :=
  ![0,
    0,
    1,
    -(Ring.inverse q),
    q,
    -1,
    0,
    -(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q),
    0,
    -(Ring.inverse q),
    -(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2,
    (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2,
    -1,
    (Ring.inverse q) ^ 2,
    (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q),
    (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q),
    q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) + (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q),
    -(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 3,
    (Ring.inverse q),
    q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + (Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2,
    -q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2 - (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2,
    -q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) - (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q)]

/-- Row 17 of the coordinate matrix $A$. -/
noncomputable def coordMRow17 (q : K) : Fin 24 → K :=
  ![0,
    0,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
    0,
    q,
    -(Ring.inverse q),
    -(Ring.inverse q),
    0,
    0,
    -1,
    -1,
    (Ring.inverse q) ^ 2,
    (Ring.inverse q) ^ 2,
    0,
    (Ring.inverse q),
    (Ring.inverse q),
    -(Ring.inverse q) ^ 3,
    -(Ring.inverse q) ^ 2]

/-- Row 18 of the coordinate matrix $A$. -/
noncomputable def coordMRow18 (q : K) : Fin 24 → K :=
  ![0,
    0,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2 + (Ring.inverse (q ^ 2 + 1)) ^ 2,
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2 + q*(Ring.inverse (q ^ 2 + 1)) ^ 2,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) - q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) - (Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2 - (Ring.inverse (q ^ 2 + 1)) ^ 2,
    0,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) - q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) - (Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q),
    0,
    -(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2 + q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2 + (Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2 - (Ring.inverse (q ^ 2 + 1)) ^ 2,
    (Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2,
    (Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2,
    -(Ring.inverse (q ^ 2 + 1)) ^ 2,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) + q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) + (Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q),
    -(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 3,
    (Ring.inverse (q ^ 2 + 1))*(Ring.inverse q),
    (Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q),
    (Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q),
    -(Ring.inverse (q ^ 2 + 1))*(Ring.inverse q) ^ 2,
    -(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2,
    (Ring.inverse (q ^ 2 + 1)),
    -(Ring.inverse (q ^ 2 + 1))*(Ring.inverse q)]

/-- Row 19 of the coordinate matrix $A$. -/
noncomputable def coordMRow19 (q : K) : Fin 24 → K :=
  ![1,
    -(Ring.inverse q),
    q ^ 3*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    q*(Ring.inverse (q ^ 2 + 1)),
    -(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2,
    -q ^ 2*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) - 2*q ^ 4*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) - q ^ 2*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) - (Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q),
    q*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 6*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2 + 2*q ^ 4*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2 + q ^ 2*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2 + (Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2,
    -q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) - (Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 6*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2 + 2*q ^ 4*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2 + q ^ 2*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2 + (Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2,
    -(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) + (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 3 - 2*q ^ 4*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 3 - q ^ 2*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 3 - (Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 3,
    q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) + (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q),
    -q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2 - (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2]

/-- Row 20 of the coordinate matrix $A$. -/
noncomputable def coordMRow20 (q : K) : Fin 24 → K :=
  ![0,
    0,
    0,
    0,
    0,
    0,
    1,
    q ^ 3*(Ring.inverse (q ^ 2 + 1)),
    -(Ring.inverse q),
    -(Ring.inverse q),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)),
    (Ring.inverse q) ^ 2,
    (Ring.inverse q) ^ 2,
    q*(Ring.inverse (q ^ 2 + 1)),
    q*(Ring.inverse (q ^ 2 + 1)),
    q*(Ring.inverse (q ^ 2 + 1)),
    q*(Ring.inverse (q ^ 2 + 1)),
    -(Ring.inverse q) ^ 3,
    -(Ring.inverse (q ^ 2 + 1)),
    -(Ring.inverse (q ^ 2 + 1)),
    -(Ring.inverse (q ^ 2 + 1)),
    (Ring.inverse (q ^ 2 + 1))*(Ring.inverse q)]

/-- Row 21 of the coordinate matrix $A$. -/
noncomputable def coordMRow21 (q : K) : Fin 24 → K :=
  ![0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + (Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    0,
    0,
    -q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) - (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q),
    -q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) - (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q),
    q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) + q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    0,
    q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2 + (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2,
    q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2 + (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2,
    -q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) - (Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) - (Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 3 - (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 3,
    q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) + (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q),
    q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) + (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q),
    -q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2 - (Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse q) ^ 2]

/-- Row 22 of the coordinate matrix $A$. -/
noncomputable def coordMRow22 (q : K) : Fin 24 → K :=
  ![0,
    0,
    0,
    0,
    0,
    0,
    q ^ 8*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + 2*q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + (Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 8*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) - 2*q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) - 2*q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) - 2*q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) - (Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q),
    -q ^ 8*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) - 2*q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) - 2*q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) - 2*q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) - (Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q),
    q ^ 9*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q ^ 7*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 8*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2 + 2*q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2 + 2*q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2 + 2*q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2 + (Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2,
    q ^ 8*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2 + 2*q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2 + 2*q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2 + 2*q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2 + (Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 2,
    -q ^ 8*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 8*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 8*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 8*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 3 - 2*q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 3 - 2*q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 3 - 2*q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 3 - (Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) ^ 3,
    q ^ 7*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 7*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 7*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 7*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 + q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - (Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - (Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2 - (Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) + q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) + q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q) + (Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2*(Ring.inverse q)]

/-- Row 23 of the coordinate matrix $A$. -/
noncomputable def coordMRow23 (q : K) : Fin 24 → K :=
  ![1,
    -(Ring.inverse q),
    -(Ring.inverse q),
    (Ring.inverse q) ^ 2,
    (Ring.inverse q) ^ 2,
    -(Ring.inverse q) ^ 3,
    q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -(Ring.inverse (q ^ 4 + q ^ 2 + 1))]

/-- The 24×24 coordinate matrix $A$ of the assembled Wedderburn map. -/
noncomputable def coordM (q : K) : Matrix (Fin 24) (Fin 24) K :=
  Matrix.of ![coordMRow0 q, coordMRow1 q, coordMRow2 q, coordMRow3 q, coordMRow4 q, coordMRow5 q, coordMRow6 q, coordMRow7 q, coordMRow8 q, coordMRow9 q, coordMRow10 q, coordMRow11 q, coordMRow12 q, coordMRow13 q, coordMRow14 q, coordMRow15 q, coordMRow16 q, coordMRow17 q, coordMRow18 q, coordMRow19 q, coordMRow20 q, coordMRow21 q, coordMRow22 q, coordMRow23 q]

/-- Row 0 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow0 (q : K) : Fin 24 → K :=
  ![(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 12*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    0,
    0,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))]

/-- Row 1 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow1 (q : K) : Fin 24 → K :=
  ![q*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 11*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    0,
    0,
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    -q*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))]

/-- Row 2 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow2 (q : K) : Fin 24 → K :=
  ![q*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 11*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 4,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    -q*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) + q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) + q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    0,
    q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 10*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) + q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) + q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    0,
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))]

/-- Row 3 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow3 (q : K) : Fin 24 → K :=
  ![q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 10*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 4,
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) - q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) - q*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    0,
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) - q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) - q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    0,
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))]

/-- Row 4 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow4 (q : K) : Fin 24 → K :=
  ![q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 10*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 4,
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) + q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) + q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    0,
    -q*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 11*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) + q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) + q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    0,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))]

/-- Row 5 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow5 (q : K) : Fin 24 → K :=
  ![q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 4,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) - q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) - q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    0,
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 10*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) - q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) - q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    0,
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1))]

/-- Row 6 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow6 (q : K) : Fin 24 → K :=
  ![q*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 11*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    0,
    0,
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    0,
    q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 6*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    0,
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 11*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- Row 7 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow7 (q : K) : Fin 24 → K :=
  ![q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 10*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 4,
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    0,
    -q*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) + q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) + q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 9*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    0,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 10*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- Row 8 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow8 (q : K) : Fin 24 → K :=
  ![q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 10*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    0,
    0,
    q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    0,
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    0,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    0,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 10*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- Row 9 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow9 (q : K) : Fin 24 → K :=
  ![q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 10*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 4,
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    0,
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) - q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) - q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    0,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 10*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- Row 10 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow10 (q : K) : Fin 24 → K :=
  ![q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 4,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    0,
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) + q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) + q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    -q*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    0,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- Row 11 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow11 (q : K) : Fin 24 → K :=
  ![q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 4,
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    0,
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) - q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) - q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    0,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- Row 12 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow12 (q : K) : Fin 24 → K :=
  ![q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 4,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + 2*q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 11*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) - 2*q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) - q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) - q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- Row 13 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow13 (q : K) : Fin 24 → K :=
  ![q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 4,
    q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    0,
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 10*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) - q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) - q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    0,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- Row 14 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow14 (q : K) : Fin 24 → K :=
  ![q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 4,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    0,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) + q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) + q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    0,
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 4*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- Row 15 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow15 (q : K) : Fin 24 → K :=
  ![q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 4,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    0,
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) - q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) - q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    0,
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- Row 16 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow16 (q : K) : Fin 24 → K :=
  ![q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 4,
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 10*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + 2*q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 10*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + 2*q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- Row 17 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow17 (q : K) : Fin 24 → K :=
  ![q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    0,
    0,
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- Row 18 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow18 (q : K) : Fin 24 → K :=
  ![q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 4,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 10*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + 2*q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 10*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + 2*q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- Row 19 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow19 (q : K) : Fin 24 → K :=
  ![q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 4,
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 2*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    0,
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) + q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)) + q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    0,
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- Row 20 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow20 (q : K) : Fin 24 → K :=
  ![q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    0,
    0,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- Row 21 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow21 (q : K) : Fin 24 → K :=
  ![q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 4,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 11*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + 2*q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) + q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 8*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 4*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 9*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) - 2*q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) - q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)) - q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- Row 22 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow22 (q : K) : Fin 24 → K :=
  ![q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    0,
    0,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 3*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 6*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    q ^ 7*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- Row 23 of the symbolic inverse $A^{-1}$ (verified in
    `HeckeH4WedderburnMul*.lean`). -/
noncomputable def coordMInvRow23 (q : K) : Fin 24 → K :=
  ![q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    0,
    0,
    q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    0,
    0,
    -q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    -q ^ 5*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1))*(Ring.inverse (q ^ 4 + q ^ 2 + 1)) ^ 2,
    -q ^ 4*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + 1)),
    q ^ 5*(Ring.inverse (q ^ 2 + 1)) ^ 3*(Ring.inverse (q ^ 4 + 1)),
    -q ^ 6*(Ring.inverse (q ^ 2 + 1)) ^ 2*(Ring.inverse (q ^ 4 + q ^ 2 + 1))*(Ring.inverse (q ^ 4 + 1))]

/-- The symbolic inverse $A^{-1}$ (sympy; **verified by Lean** via the
    entry-by-entry product identities of `HeckeH4WedderburnMul*.lean` —
    nothing is trusted from the computation). -/
noncomputable def coordMInv (q : K) : Matrix (Fin 24) (Fin 24) K :=
  Matrix.of ![coordMInvRow0 q, coordMInvRow1 q, coordMInvRow2 q, coordMInvRow3 q, coordMInvRow4 q, coordMInvRow5 q, coordMInvRow6 q, coordMInvRow7 q, coordMInvRow8 q, coordMInvRow9 q, coordMInvRow10 q, coordMInvRow11 q, coordMInvRow12 q, coordMInvRow13 q, coordMInvRow14 q, coordMInvRow15 q, coordMInvRow16 q, coordMInvRow17 q, coordMInvRow18 q, coordMInvRow19 q, coordMInvRow20 q, coordMInvRow21 q, coordMInvRow22 q, coordMInvRow23 q]

/-- The stacked component vector of the Wedderburn target
    $(s, t, M_2, M_{31}, M_{211})$, in the row order of `coordM`. -/
def wvec (s t : K) (M2 : Matrix (Fin 2) (Fin 2) K)
    (M31 M211 : Matrix (Fin 3) (Fin 3) K) : Fin 24 → K :=
  ![s, t, M2 0 0, M2 0 1, M2 1 0, M2 1 1, M31 0 0, M31 0 1, M31 0 2, M31 1 0, M31 1 1, M31 1 2, M31 2 0, M31 2 1, M31 2 2, M211 0 0, M211 0 1, M211 0 2, M211 1 0, M211 1 1, M211 1 2, M211 2 0, M211 2 1, M211 2 2]

/-- The stacked coordinates of the assembled Wedderburn map
    $(\chi_+, \chi_-, \rho_{22}, \rho_{31}, \rho_{211})$ applied to `v`. -/
noncomputable def homVec (q : K) (v : Fin 24 → K) : Fin 24 → K :=
  wvec (chiNF₄ q v) (chiNF₄ (-(Ring.inverse q)) v) (blockOf22 q v) (blockOf31 q v)
    (blockOf211 q v)

/-- The inverse coordinate map, **defined** as the matrix action of the
    symbolic inverse on the stacked component vector; the left/right
    inverse identities are proved in `HeckeH4WedderburnInv.lean`. -/
noncomputable def wedderburnInvV₄ (q s t : K) (M2 : Matrix (Fin 2) (Fin 2) K)
    (M31 M211 : Matrix (Fin 3) (Fin 3) K) : Fin 24 → K :=
  (coordMInv q).mulVec (wvec s t M2 M31 M211)

/-- Definitional glue (`rfl`): the inverse formulas are the `coordMInv`
    action on the stacked component vector. -/
theorem wedderburnInvV₄_eq_mulVec (q s t : K) (M2 : Matrix (Fin 2) (Fin 2) K)
    (M31 M211 : Matrix (Fin 3) (Fin 3) K) :
    wedderburnInvV₄ q s t M2 M31 M211
      = (coordMInv q).mulVec (wvec s t M2 M31 M211) := rfl

set_option maxHeartbeats 12800000 in
/-- **The stacked coordinates of the assembled map are the matrix action of
    `coordM` (sorry-free)** — 24 coordinate goals, each closed by `ring`
    after unfolding: both sides are the same $A$-row applied to `v`. -/
theorem homVec_eq_mulVec (q : K) (v : Fin 24 → K) :
    homVec q v = (coordM q).mulVec v := by
  funext i
  fin_cases i
  · show chiNF₄ q v = (coordM q).mulVec v 0
    simp only [homVec, wvec, chiNF₄, coordM, coordMRow0,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show chiNF₄ (-(Ring.inverse q)) v = (coordM q).mulVec v 1
    simp only [homVec, wvec, chiNF₄, coordM, coordMRow1,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf22 q v 0 0 = (coordM q).mulVec v 2
    simp only [homVec, wvec, blockOf22, coordM, coordMRow2,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf22 q v 0 1 = (coordM q).mulVec v 3
    simp only [homVec, wvec, blockOf22, coordM, coordMRow3,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf22 q v 1 0 = (coordM q).mulVec v 4
    simp only [homVec, wvec, blockOf22, coordM, coordMRow4,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf22 q v 1 1 = (coordM q).mulVec v 5
    simp only [homVec, wvec, blockOf22, coordM, coordMRow5,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf31 q v 0 0 = (coordM q).mulVec v 6
    simp only [homVec, wvec, blockOf31, coordM, coordMRow6,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf31 q v 0 1 = (coordM q).mulVec v 7
    simp only [homVec, wvec, blockOf31, coordM, coordMRow7,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf31 q v 0 2 = (coordM q).mulVec v 8
    simp only [homVec, wvec, blockOf31, coordM, coordMRow8,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf31 q v 1 0 = (coordM q).mulVec v 9
    simp only [homVec, wvec, blockOf31, coordM, coordMRow9,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf31 q v 1 1 = (coordM q).mulVec v 10
    simp only [homVec, wvec, blockOf31, coordM, coordMRow10,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf31 q v 1 2 = (coordM q).mulVec v 11
    simp only [homVec, wvec, blockOf31, coordM, coordMRow11,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf31 q v 2 0 = (coordM q).mulVec v 12
    simp only [homVec, wvec, blockOf31, coordM, coordMRow12,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf31 q v 2 1 = (coordM q).mulVec v 13
    simp only [homVec, wvec, blockOf31, coordM, coordMRow13,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf31 q v 2 2 = (coordM q).mulVec v 14
    simp only [homVec, wvec, blockOf31, coordM, coordMRow14,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf211 q v 0 0 = (coordM q).mulVec v 15
    simp only [homVec, wvec, blockOf211, coordM, coordMRow15,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf211 q v 0 1 = (coordM q).mulVec v 16
    simp only [homVec, wvec, blockOf211, coordM, coordMRow16,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf211 q v 0 2 = (coordM q).mulVec v 17
    simp only [homVec, wvec, blockOf211, coordM, coordMRow17,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf211 q v 1 0 = (coordM q).mulVec v 18
    simp only [homVec, wvec, blockOf211, coordM, coordMRow18,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf211 q v 1 1 = (coordM q).mulVec v 19
    simp only [homVec, wvec, blockOf211, coordM, coordMRow19,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf211 q v 1 2 = (coordM q).mulVec v 20
    simp only [homVec, wvec, blockOf211, coordM, coordMRow20,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf211 q v 2 0 = (coordM q).mulVec v 21
    simp only [homVec, wvec, blockOf211, coordM, coordMRow21,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf211 q v 2 1 = (coordM q).mulVec v 22
    simp only [homVec, wvec, blockOf211, coordM, coordMRow22,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring
  · show blockOf211 q v 2 2 = (coordM q).mulVec v 23
    simp only [homVec, wvec, blockOf211, coordM, coordMRow23,
      Matrix.mulVec, dotProduct, sum_univ_24, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val', Matrix.cons_val, Fin.isValue]
    ring

end QOU.Machinery.H4
