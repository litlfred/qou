import MathlibExt.Electrical.CitedStarTriangle
import Mathlib.Algebra.Tropical.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The triad of 3D R (Kuniba–Okado), its crystal limit, and the electrical (star–triangle) map

Kuniba–Okado (arXiv:1208.1586, §2.5, Table 1) give three solutions of the tetrahedron equation
that are limits of one another: the quantum 3D R (eq. (2.20)), the combinatorial one (its value
at `q = 0`, eq. (2.32), tetrahedron equation (2.41)), and the birational one (eq. (2.42), the
unipotent braid move (2.43), functional tetrahedron equation (2.45)). The combinatorial R is the
`(min,+)` tropicalisation ("ultradiscretisation") of the birational one.

This file proves, with no physical input:

1. **Birational R** `(x₁,x₂,x₃) ↦ (x₁x₂/S, S, x₂x₃/S)`, `S = x₁ + x₃` (KO (2.42), written with
   inputs `(x₁,x₂,x₃) = (c,b,a)`): it is the unique solution of the unipotent braid move
   `G₁(c)G₂(b)G₁(a) = G₂(ã)G₁(b̃)G₂(c̃)` in `SL₃` (KO (2.43), `unipotent_braid_move`), and it is an
   involution (`birR_involutive`).
2. **Tropicalisation.** In Mathlib's tropical semiring `MinTropical ℤ` (`+` is `min`, `·` is `+`),
   the same formula is the combinatorial R
   `(i,j,k) ↦ (i+j−min(i,k), min(i,k), j+k−min(i,k))` (`birR_trop`). That map is an involution
   (`combR_involutive`), conserves the two weights `i+j`, `j+k` (`combR_weight`) and satisfies the
   set-theoretic tetrahedron equation in KO's form (2.41)/(2.45) on all of `ℤ⁶`
   (`combR_tetrahedron`).
3. **Bridge to the electrical (star–triangle) map.** The Kashaev–Korepanov–Sergeev electric map
   (`Cited.kksR`, the Lam–Pylyavskyy electrical braid move, which the corpus links to Kennelly's
   Y–Δ) has `D = x₁ + x₃ + x₁x₂x₃` where the birational R has `S = x₁ + x₃`. On non-negative
   tropical data the cubic term never wins the minimum, so the tropical electric map *is* the
   combinatorial R (`kks_trop_eq_combR`). Chain of identities, each proved here or in the corpus:
   Kennelly Y–Δ → LP electrical braid (`lp_braid_params_eq_kks_reverse`) → KKS electric map →
   (tropicalise, data `≥ 0`) → KO combinatorial 3D R → (KOY γ = Φ at `q = 0`, the probe
   `computations/probes/ko_3d_r/a2_pbw_transition_q0.py`) the A₂ PBW change of Lusztig data on
   `B(∞)`.
4. The crystal-versus-`q = 1` reading of the ILP's single-strand constraint is in
   `QOU/MassTheory/ReadingThreeCrystalSign.lean` (it builds on the corpus `cheb`, which lives on
   the `QOU` side of the import boundary).

## Cited results and their status here

| claim node | statement | status |
|---|---|---|
| `arxiv-1208.1586v4#equation:2.42` | birational 3D R | defined (`birR`), involution proved |
| `arxiv-1208.1586v4#equation:2.43` | `G_i(a)G_j(b)G_i(c) = G_j(ã)G_i(b̃)G_j(c̃)` | proved for `(i,j) = (1,2)` (`unipotent_braid_move`) |
| `arxiv-1208.1586v4#equation:2.32` | `Φ|_{q=0}` combinatorial R | defined (`combR`, KO's `R = Φ P₁₃`), tropicalisation of (2.42) proved (`birR_trop`); KO's printed third entry `a+b−min(b,c)` is read as `a+b−min(a,c)` (weight conservation forces it, `combR_weight`) |
| `arxiv-1208.1586v4#equation:2.41` | tetrahedron equation of the combinatorial R | proved on `ℤ⁶` (`combR_tetrahedron`) |
| `arxiv-1208.1586v4#equation:2.40` | tetrahedron equation of the quantum R (2.20) | statement `KOQuantumTetrahedron` below; proved over every commutative ring with a unit `q` in `QuantumRClosedForm` (`QuantumR.quantumTetrahedron`, matrix elements (2.20) by `QuantumR.col_apply`) |
| `arxiv-1208.1586v4#theorem:2.3` | the quantum R is the unique solution of the intertwining relation (2.15), with matrix elements (2.19), (2.20) | proved in `QuantumRIntertwiner` (`QuantumR.theorem_2_3`) over every commutative ring in which no `qⁿ − 1`, `n ≥ 1`, is a zero divisor |
| `arxiv-1302.6298v3#theorem:5` | γ = Φ (PBW transition = intertwiner) | statement `KOYGammaEqPhi` below; the A₂ case, with `Φ` given by (2.20), is proved in `QuantumRSymmetry` (`QuantumR.koy_gamma_eq_phi`). For the types `A` to `G` the intertwiner exists, is unique, and has the matrix `γ`: `existsUnique_phi`, `gamma_eq_phi` in `MathlibExt/QuantumCoordinate/GammaPhi.lean`, over a commutative ring in which `q − q⁻¹` and the quantum integers are units; types `C₂` and `G₂` with explicit labels in `QuantumCoordinate/GammaPhiC2.lean` and `QuantumCoordinate/GammaPhiG2.lean` |

## References

* A. Kuniba, M. Okado, *Tetrahedron and 3D reflection equations from quantized algebra of
  functions*, J. Phys. A 45 (2012) 465206, arXiv:1208.1586, §2.4–2.5. [kuniba-okado2012]
* A. Kuniba, M. Okado, Y. Yamada, *A common structure in PBW bases of the nilpotent subalgebra of
  U_q(g) and quantized algebra of functions*, SIGMA 9 (2013) 049, arXiv:1302.6298, Thm 5.
  [kuniba-okado-yamada2013]
* R. M. Kashaev, I. G. Korepanov, S. M. Sergeev, *Functional tetrahedron equation*, Theor. Math.
  Phys. 117 (1998). [kashaev-korepanov-sergeev1998]
* G. Lusztig, *Canonical bases arising from quantized enveloping algebras*, J. AMS 3 (1990),
  §2 (the piecewise-linear change of Lusztig data for `A₂`).
-/

namespace MathlibExt.Tetrahedron.KunibaOkado

/-! ## 1. The birational 3D R (KO (2.42), (2.43)) -/

/-- KO's birational 3D R, eq. (2.42), with inputs `(x₁,x₂,x₃) = (c,b,a)`:
`(x₁,x₂,x₃) ↦ (x₁x₂/S, S, x₂x₃/S)`, `S = x₁ + x₃`. Stated for any type with `+`, `·`, `/`, so
that it can be read both in a field and in the tropical semiring.
Ref: [kuniba-okado2012] eq. (2.42), §2.5, p. 11. Cited result: arxiv-1208.1586v4#equation:2.42 -/
def birR {S : Type*} [Add S] [Mul S] [Div S] (x : S × S × S) : S × S × S :=
  (x.1 * x.2.1 / (x.1 + x.2.2), x.1 + x.2.2, x.2.1 * x.2.2 / (x.1 + x.2.2))

/-- KO's birational 3D R over any commutative ring via `Ring.inverse` (agrees with `birR` on every
field). -/
noncomputable def birRR {K : Type*} [CommRing K] (x : K × K × K) : K × K × K :=
  (x.1 * x.2.1 * Ring.inverse (x.1 + x.2.2), x.1 + x.2.2, x.2.1 * x.2.2 * Ring.inverse (x.1 + x.2.2))

section CommRing

variable {K : Type*} [CommRing K]

/-- **KO: `R⁻¹ = R`.** The birational 3D R is an involution wherever `x₁ + x₃` and `x₂` are units.
Cited result: arxiv-1208.1586v4#equation:2.42 -/
theorem birR_involutive (x₁ x₂ x₃ : K) (hS : IsUnit (x₁ + x₃)) (h₂ : IsUnit x₂) :
    birRR (birRR (x₁, x₂, x₃)) = (x₁, x₂, x₃) := by
  have eS := Ring.mul_inverse_cancel _ hS
  have e2 := Ring.mul_inverse_cancel _ h₂
  have hsum : x₁ * x₂ * Ring.inverse (x₁ + x₃) + x₂ * x₃ * Ring.inverse (x₁ + x₃) = x₂ := by
    linear_combination x₂ * eS
  simp only [birRR, hsum, Prod.mk.injEq]
  refine ⟨?_, trivial, ?_⟩
  · linear_combination x₁ * eS + x₁ * Ring.inverse (x₁ + x₃) * (x₁ + x₃) * e2
  · linear_combination x₃ * eS + x₃ * Ring.inverse (x₁ + x₃) * (x₁ + x₃) * e2

/-- The unipotent generator `G₁(x) = 1 + x E₁₂` of `SL₃`. -/
def G₁ (x : K) : Matrix (Fin 3) (Fin 3) K := !![1, x, 0; 0, 1, 0; 0, 0, 1]

/-- The unipotent generator `G₂(x) = 1 + x E₂₃` of `SL₃`. -/
def G₂ (x : K) : Matrix (Fin 3) (Fin 3) K := !![1, 0, 0; 0, 1, x; 0, 0, 1]

/-- **KO eq. (2.43), `(i,j) = (1,2)`.** With `(ã, b̃, c̃) = birRR (c, b, a)`,
`G₁(a) G₂(b) G₁(c) = G₂(ã) G₁(b̃) G₂(c̃)`: the birational R is the braid move of the unipotent
subgroup over any commutative ring with `c + a` a unit.
Cited result: arxiv-1208.1586v4#equation:2.43 -/
theorem unipotent_braid_move (a b c : K) (hS : IsUnit (c + a)) :
    G₁ a * G₂ b * G₁ c
      = G₂ (birRR (c, b, a)).1 * G₁ (birRR (c, b, a)).2.1 * G₂ (birRR (c, b, a)).2.2 := by
  have eS := Ring.mul_inverse_cancel _ hS
  simp only [birRR, G₁, G₂]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_three]
  all_goals first
    | ring1
    | linear_combination (-a * b) * eS
    | linear_combination (-b) * eS

/-- **Uniqueness in (2.43).** If `G₁(a)G₂(b)G₁(c) = G₂(u)G₁(v)G₂(w)` then `(u,v,w)` is the
birational R of `(c,b,a)` over any commutative ring with `c + a` a unit.
Cited result: arxiv-1208.1586v4#equation:2.43 -/
theorem unipotent_braid_move_unique (a b c u v w : K) (hS : IsUnit (c + a))
    (h : G₁ a * G₂ b * G₁ c = G₂ u * G₁ v * G₂ w) : (u, v, w) = birRR (c, b, a) := by
  have eS := Ring.mul_inverse_cancel _ hS
  have h01 := congrFun (congrFun h 0) 1
  have h02 := congrFun (congrFun h 0) 2
  have h12 := congrFun (congrFun h 1) 2
  simp [G₁, G₂, Matrix.mul_apply, Fin.sum_univ_three] at h01 h02 h12
  have hv : v = c + a := h01.symm
  subst hv
  have hw' : w * (c + a) = b * a := by linear_combination -h02
  have hw : w = b * a * Ring.inverse (c + a) := by
    linear_combination Ring.inverse (c + a) * hw' - w * eS
  have hu' : u * (c + a) = c * b := by linear_combination -(c + a) * h12 - hw'
  have hu : u = c * b * Ring.inverse (c + a) := by
    linear_combination Ring.inverse (c + a) * hu' - u * eS
  simp [birRR, hu, hw]

end CommRing

/-! ## 2. The combinatorial R and its tetrahedron equation (KO (2.32), (2.41)) -/

/-- KO's combinatorial 3D R, `Φ|_{q=0}` (2.32) composed with `P₁₃`:
`(i,j,k) ↦ (i+j−min(i,k), min(i,k), j+k−min(i,k))`. This is the `q = 0` support of the quantum
R (2.20) (`ko_3d_r_closed_form.py`, check C2). Cited result: arxiv-1208.1586v4#equation:2.32 -/
def combR (x : ℤ × ℤ × ℤ) : ℤ × ℤ × ℤ :=
  (x.1 + x.2.1 - min x.1 x.2.2, min x.1 x.2.2, x.2.1 + x.2.2 - min x.1 x.2.2)

/-- **Weight conservation.** `combR` keeps `i + j` and `j + k` (the two `A₂` weights of a
Lusztig datum). Cited result: arxiv-1208.1586v4#equation:2.32 -/
theorem combR_weight (i j k : ℤ) :
    (combR (i, j, k)).1 + (combR (i, j, k)).2.1 = i + j ∧
      (combR (i, j, k)).2.1 + (combR (i, j, k)).2.2 = j + k := by
  simp only [combR]; omega

/-- **The combinatorial R is an involution.** -/
theorem combR_involutive (x : ℤ × ℤ × ℤ) : combR (combR x) = x := by
  obtain ⟨i, j, k⟩ := x
  simp only [combR, Prod.mk.injEq]
  omega

/-- `combR` on the slots `p, r, s` of a 6-array. -/
def R6 (p r s : Fin 6) (x : Fin 6 → ℤ) : Fin 6 → ℤ :=
  let y := combR (x p, x r, x s)
  Function.update (Function.update (Function.update x p y.1) r y.2.1) s y.2.2

/-- **KO (2.41): the combinatorial tetrahedron equation**
`R₃₅₆ R₂₄₆ R₁₄₅ R₁₂₃ = R₁₂₃ R₁₄₅ R₂₄₆ R₃₅₆` on all of `ℤ⁶` (slots `0..5` for `1..6`; the
rightmost factor acts first). Cited result: arxiv-1208.1586v4#equation:2.41 -/
theorem combR_tetrahedron (x : Fin 6 → ℤ) :
    R6 2 4 5 (R6 1 3 5 (R6 0 3 4 (R6 0 1 2 x)))
      = R6 0 1 2 (R6 0 3 4 (R6 1 3 5 (R6 2 4 5 x))) := by
  funext t
  fin_cases t <;> simp [R6, combR, Function.update] <;> omega

/-! ## 3. Tropicalisation: birational R → combinatorial R; electric map → combinatorial R -/

open MinTropical

/-- **KO §2.5: the combinatorial R is the ultradiscretisation of the birational R.** Read in the
tropical semiring `MinTropical ℤ` (`untrop (x + y) = min`, `untrop (x * y) = +`,
`untrop (x / y) = −`), the formula `birR` is `combR`.
Cited result: arxiv-1208.1586v4#equation:2.32 -/
theorem birR_trop (i j k : ℤ) :
    birR (trop i, trop j, trop k)
      = (trop (combR (i, j, k)).1, trop (combR (i, j, k)).2.1, trop (combR (i, j, k)).2.2) := by
  simp only [birR, combR, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> apply MinTropical.untrop_injective <;>
    (try simp [MinTropical.untrop_add, MinTropical.untrop_mul, MinTropical.untrop_div])

/-- The Kashaev–Korepanov–Sergeev electric map, eq. (7), for any `+, ·, /` (same formula as the
corpus `Cited.kksR`). Cited result: arxiv-solv-int-9801015v1#equation:7 -/
def kksGen {S : Type*} [Add S] [Mul S] [Div S] (x : S × S × S) : S × S × S :=
  (x.1 * x.2.1 / (x.1 + x.2.2 + x.1 * x.2.1 * x.2.2), x.1 + x.2.2 + x.1 * x.2.1 * x.2.2,
    x.2.1 * x.2.2 / (x.1 + x.2.2 + x.1 * x.2.1 * x.2.2))

/-- Over any commutative ring with division matching `Ring.inverse`, `kksGen` is `Cited.kksR`. -/
theorem kksGen_eq_kksR {K : Type*} [CommRing K] [Div K]
    (hdiv : ∀ a b : K, a / b = a * Ring.inverse b) (x : K × K × K) :
    kksGen x = MathlibExt.Electrical.Cited.kksR x := by
  simp only [kksGen, MathlibExt.Electrical.Cited.kksR, hdiv]

/-- **Bridge: the tropical electric map is the combinatorial 3D R on non-negative data.**
The cubic term `x₁x₂x₃` of the KKS denominator tropicalises to `i + j + k`, which never beats
`min(i,k)` when `i, j, k ≥ 0`; so the star–triangle (electrical) move and KO's combinatorial R
have the same crystal limit. -/
theorem kks_trop_eq_combR (i j k : ℤ) (hi : 0 ≤ i) (hj : 0 ≤ j) (_hk : 0 ≤ k) :
    kksGen (trop i, trop j, trop k)
      = (trop (combR (i, j, k)).1, trop (combR (i, j, k)).2.1, trop (combR (i, j, k)).2.2) := by
  simp only [kksGen, combR, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> apply MinTropical.untrop_injective <;>
    (try simp [MinTropical.untrop_add, MinTropical.untrop_mul, MinTropical.untrop_div]) <;> omega

/-! ## 4. The quantum statements (proved in `QuantumRClosedForm` and `QuantumRSymmetry`) -/

/-- **KO eq. (2.40)**, the tetrahedron equation of the quantum 3D R (2.20), stated for a family
of operators `R` on `V^{⊗6}` presented by slot actions `Rslot p r s`. Proved for the operators with
the matrix elements (2.20) in `QuantumR.quantumTetrahedron`.
Ref: [kuniba-okado2012] eq. (2.40), Thm 2.3. Cited result: arxiv-1208.1586v4#equation:2.40 -/
def KOQuantumTetrahedron {W : Type*} (Rslot : Fin 6 → Fin 6 → Fin 6 → W → W) : Prop :=
  ∀ w, Rslot 2 4 5 (Rslot 1 3 5 (Rslot 0 3 4 (Rslot 0 1 2 w)))
    = Rslot 0 1 2 (Rslot 0 3 4 (Rslot 1 3 5 (Rslot 2 4 5 w)))

/-- The combinatorial R satisfies the slot form of KO's tetrahedron equation (instance of the
hypothesis shape, proved). -/
theorem combR_KOQuantumTetrahedron_shape : KOQuantumTetrahedron R6 := combR_tetrahedron

/-- **KOY Thm 5 (γ = Φ)**, the statement: the PBW transition matrix `γ` between two
reduced words of `w₀` equals the matrix of the intertwiner `Φ`, entrywise, under a stated
index identification `ι`. The `A₂` instance, with `Φ` given by (2.20), is proved in
`QuantumR.koy_gamma_eq_phi`. For all types `A` to `G` see `MathlibExt/QuantumCoordinate/GammaPhi.lean`; there the labels of the
two words have different types, so the statement does not use this definition.
Ref: [kuniba-okado-yamada2013] Thm 5. Cited result: arxiv-1302.6298v3#theorem:5 -/
def KOYGammaEqPhi {I C : Type*} (γ Φ : I → I → C) (ι : I → I) : Prop :=
  ∀ A B, γ A B = Φ (ι A) B

end MathlibExt.Tetrahedron.KunibaOkado
