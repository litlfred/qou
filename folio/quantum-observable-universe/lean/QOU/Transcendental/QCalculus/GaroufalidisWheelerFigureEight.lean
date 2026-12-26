import QOU.Transcendental.MathlibExt.QPochhammerTheta
import QOU.Transcendental.QCalculus.GaroufalidisWheelerSlashReal
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-!
# QCalculus.GaroufalidisWheelerFigureEight — the `4₁` q-difference module (Theorem 1.7)

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.7 (§1.5, pp. 9–10); the solutions
-- §5.1, eqs. (195)–(209), pp. 37–40; the monodromy §5.2, eqs. (210)–(211), pp. 40–41.

The equation (28) is `tq f(qt) + (1 − 2t) f(t) + tq⁻¹ f(q⁻¹t) = 0`. Everything is a function of
`(z, u, τ)` with `t = e(z)`, `λ = e(u)`, `q = e(τ)`, fractional powers `q^a := e(aτ)`, and
`θ(x; q) = Σ (−1)^k q^{k(k+1)/2} x^k` (`MathlibExt.QPochhammerTheta.jacobiTheta`, eq. (46)).

**Defined explicitly here** (nothing about them is postulated):

* `fMinus1` (201), `g00`, `g01` (209), with `E₁(q) = 1 − 4 Σ qʲ/(1 − qʲ)` and
  `θ'(x; q) = Σ k (−1)^k q^{k(k+1)/2} x^k` (50);
* the `½`-q-Borel transform `Bser` (203) on `|ξ| < 1`, and its continuation `Bcont` to all `ξ` by
  the functional equation (204) — literally the paper's "using the functional equation we
  analytically extend": `Bfuel n` applies (204) `n` times and uses the series once `|ξ| < 1`,
  and `Bcont ξ` is the (eventually constant) limit in `n`;
* `f1` (205), the `q`-Laplace resummation `Σ_n (−1)ⁿ q^{n(n+1)/4} λⁿ B(q^{n/2} λ t)` times
  `θ(t; q)/((q; q)²_∞ θ(λ; q^{1/2}))`;
* the Wronskians `U = W(f⁽¹⁾, f⁽⁻¹⁾)`, `V = W(g^{(0,0)}, g^{(0,1)})` (29), with `σ : z ↦ z + τ`;
* the monodromy `M = [[−1, 0], [M₂₁, 1]]` with `M₂₁` the theta quotient (31);
* `Av(M)` and `Av(U) = V · Av(M)` (33).

**Named hypotheses.** `GWTheorem17a` (the monodromy formula (30)–(31) and the three modular laws
(32)) and `GWTheorem17b` (the averaged cocycles coincide, are modular, and are independent of
`λ`). Cited result: modularqholonomicmodules#theorem:1.7. The clauses about `M` and `Av(M)` are
proved in `GaroufalidisWheelerFigureEightModular`, and the formula `V⁻¹ U = M` in
`GaroufalidisWheelerConnection`, so part (a) is proved (`GWTheorem17a_holds`); the modularity of
the cocycle of `V` is proved with the state integral in `GaroufalidisWheelerStateTheorem`, which
gives part (b) (`gwTheorem17b`) and the whole theorem (`gwTheorem17`).

**Proved here.**

* `M21_add_two`, `monodromyLaw_T2`: the `T²` clause of (32), for every `(z, u, τ)` — under
  `τ ↦ τ + 2` the four denominator factors `θ(±tλq^{±1/4})` are permuted and nothing else moves.
* `cocycle_eq_of_GW17a`: on the three generators `T², STS, TST` of the index-3 subgroup, (30)
  and (32) give `Ω_{U,γ} = Ω_{V,γ}` (the paper's (72), via
  `GaroufalidisWheelerSlash.cocycle_eq_of_monodromy_modular`).
* `cocycle_avU_indep_of_GW17b`: `Ω_{Av(U)}` is independent of `λ` (because `Ω_V` is).

**Source errors found, and the corrections used** (checked numerically at sample points in
`mpmath` at 60 significant digits, no floating point:
`computations/audits/gw_modular_qholonomic_checks.py`; every residual below is ≤ 1e-60 against
values of size `O(1)`. These are checks of the paper's own equations against each other, not
proofs; the PDF could not be consulted, so 1 and 2 may be extraction artefacts):

1. *(204), as extracted*, reads `(1 − q^{1/2}ξ²)B(ξ) + 2ξ B(q^{1/2}ξ) − B(qξ) = 0`. The
   recursion that (28) and (202)–(203) actually imply is
   `(1 − q^{1/2}ξ²)B(ξ) + 2q^{1/2}ξ B(q^{1/2}ξ) − B(qξ) = 0` (the series (203) violates the
   printed form at `O(1)` and satisfies the corrected one to 3e-61; the printed form is off by 1.1). Used: the corrected form.
2. *Sign of (201) versus (211).* With (201) as printed (`(−1)^k`) and (209) as printed,
   `f⁽⁻¹⁾ = −g^{(0,1)}`, so `M₂₂ = −1`, contradicting (211) and (30). The paper's own (200) has
   `α_k ∝ (−1)^{k+1}`, and its derivation (210) gives `f⁽⁻¹⁾ = −g^{(0,1)}` for the printed (201).
   Used: `(−1)^{k+1}` in (201) (consistent with (200)), which makes (211) and (30) hold. With
   this, `f⁽¹⁾ = −g^{(0,0)} + M₂₁ g^{(0,1)}` holds (to 1e-60 at three points) with `M₂₁` as printed in (31).
3. *The weights in (29)/(32).* Under the slash conventions (69)–(70) and `Δ = diag((cτ+d)^κ)`,
   `Δ_{γ,κ}(M|_κ γ) = M` with `κ = (1, 0)` forces `M₂₁(γ·) = (cτ+d) M₂₁`; numerically, at
   `γ = STS` and `γ = TST`, `M₂₁(γ·) = (cτ+d)^{−1} M₂₁` instead (ratio equal to `1/(cτ+d)` to
   3e-61, and off from `cτ+d` by 1.7), which is also what §5.2 says (`M₂₁ |_{−1} γ = M₂₁`, stabiliser `⟨T², TST⟩`). The
   weights consistent with §5.2 and with the numerics are `κ = (0, 1)` (`g^{(0,1)}` carries the
   `θ'/θ` term of weight 1, (52)). Used: `κ = (0, 1)`; the source's `(1, 0)` is kept as
   `kappaSource` for reference.

**Readings.** The Jacobi parameter `λ = e(u)` transforms like `z` (`u ↦ u/(cτ+d)`), the paper's
convention (§2.4, §3.3). The state-integral clause of (b) ("elementary functions times the
integrals (34)") is not stated: the paper defers the integrals' definition to [31] and the
"elementary functions" are not specified, so there is no precise statement to formalise.

## Errata (departures from the source)

Every place this file departs from the printed source is listed here, and is marked
`-- Erratum (x)` at the declaration that uses it.
**Status of every entry: unconfirmed reading.** The owner ruled on 2026-11-29 that these are
flagged as unconfirmed until the source PDF is checked. A statement here that rests on an
entry is the source's result *under that reading*, not the result as printed.

(a) *Eq. (204), the middle coefficient* (source error 1 above). Printed: `2ξ B(q^{1/2}ξ)`.
Used: `2q^{1/2}ξ B(q^{1/2}ξ)`. Used in `Bfuel`, hence `Bcont` and `f1`.

(b) *Eq. (201), the sign* (source error 2). Printed: `(−1)^k`. Used: `(−1)^{k+1}`, as in the
paper's (200). Used in `fMinus1`, hence `U`, `M` and the monodromy law (30)–(31).

(c) *The weights in (29)/(32)* (source error 3). Printed: `κ = (1, 0)`. Used: `κ = (0, 1)`, as
§5.2 implies. Used in `kappa`; the printed value is kept as `kappaSource`.

## Provenance

Source: Garoufalidis–Wheeler, *Modular q-holonomic modules*, from the extracted text held at
`library/modularqholonomicmodules/sections/`. The PDF was not consulted, so (a) and (b) may be
extraction artefacts rather than misprints. The checks are numerical (mpmath, 60 digits, no
floating point) in `computations/audits/gw_modular_qholonomic_checks.py`; they test the paper's
equations against each other and are not proofs. Added 2026-11-29.

§7c: all functions are complex-valued in `(z, u, τ) ∈ ℂ³` with `Im τ > 0`, as in the source.
-/

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open MathlibExt.QPochhammerTheta QOU.QCalculus.GaroufalidisWheelerSlash Matrix Filter

noncomputable section

/-! ## Elementary q-objects -/

/-- The finite q-Pochhammer symbol `(x; q)_k = Π_{i<k} (1 − x qⁱ)`. -/
def qPochFin (x q : ℂ) (k : ℕ) : ℂ := ∏ i ∈ Finset.range k, (1 - x * q ^ i)

/-- `Σ_{ℓ=0}^k 1/((q;q)_ℓ (q;q)_{k−ℓ})`. -/
def cCoef (q : ℂ) (k : ℕ) : ℂ :=
  ∑ l ∈ Finset.range (k + 1), 1 / (qPochFin q q l * qPochFin q q (k - l))

/-- `E₁(q) = 1 − 4 Σ_{j ≥ 1} qʲ/(1 − qʲ)`. -/
def E1 (q : ℂ) : ℂ := 1 - 4 * ∑' j : ℕ, q ^ (j + 1) / (1 - q ^ (j + 1))

/-- `θ'(x; q) = Σ_k k (−1)^k q^{k(k+1)/2} x^k` (eq. (50)). -/
def thetaPrime (x q : ℂ) : ℂ := ∑' k : ℤ, (k : ℂ) * jacobiThetaTerm x q k

/-- `Σ_{j=1}^k (1 + qʲ)/(1 − qʲ)`. -/
def harm (q : ℂ) (k : ℕ) : ℂ := ∑ j ∈ Finset.Icc 1 k, (1 + q ^ j) / (1 - q ^ j)

/-! ## The solutions at `t = 0` and `t = ∞` -/

-- Erratum (b): sign `(−1)^(k+1)`, not the printed `(−1)^k` of (201).
/-- `f⁽⁻¹⁾(t; q) = (q;q)²_∞ θ(q⁻¹t; q)⁻¹ Σ_k (−1)^{k+1} q^{k(k+1)/2} c_k(q) t^k`, eq. (201) with
the sign of (200) (see source error 2). -/
def fMinus1 (z τ : ℂ) : ℂ :=
  qPochInf (e τ) (e τ) ^ 2 / jacobiTheta ((e τ)⁻¹ * e z) (e τ) *
    ∑' k : ℕ, (-1) ^ (k + 1) * e τ ^ (k * (k + 1) / 2) * cCoef (e τ) k * e z ^ k

/-- `g^{(0,0)}(t; q) = Σ_k (−1)^k q^{k(k+1)/2}/(q;q)_k² · t^{−1−k}`, eq. (209). -/
def g00 (z τ : ℂ) : ℂ :=
  ∑' k : ℕ, (-1) ^ k * e τ ^ (k * (k + 1) / 2) / qPochFin (e τ) (e τ) k ^ 2 * (e z)⁻¹ ^ (k + 1)

/-- `g^{(0,1)}(t; q)`, eq. (209). -/
def g01 (z τ : ℂ) : ℂ :=
  ∑' k : ℕ, (E1 (e τ) / 2 - 1 / 2 - thetaPrime (e z)⁻¹ (e τ) / jacobiTheta (e z)⁻¹ (e τ) +
      harm (e τ) k) *
    ((-1) ^ k * e τ ^ (k * (k + 1) / 2) / qPochFin (e τ) (e τ) k ^ 2 * (e z)⁻¹ ^ (k + 1))

/-- Coefficients of the `½`-q-Borel transform (203):
`Σ_{ℓ=0}^k (−1)^k q^{k(k+1)/4 + ℓ² − ℓk}/((q;q)_ℓ (q;q)_{k−ℓ})`. -/
def Bcoef (τ : ℂ) (k : ℕ) : ℂ :=
  ∑ l ∈ Finset.range (k + 1),
    (-1) ^ k * e (τ * ((k : ℂ) * (k + 1) / 4 + (l : ℂ) ^ 2 - l * k)) /
      (qPochFin (e τ) (e τ) l * qPochFin (e τ) (e τ) (k - l))

/-- The series (203), convergent for `|ξ| < |q|^{−1/4}`. -/
def Bser (τ ξ : ℂ) : ℂ := ∑' k : ℕ, Bcoef τ k * ξ ^ k

-- Erratum (a): coefficient `2q^{1/2}ξ`, not the printed `2ξ` of (204).
/-- `n` applications of the functional equation (204) (corrected, source error 1), solved for
`B(ξ)`: `B(ξ) = (B(qξ) − 2q^{1/2}ξ B(q^{1/2}ξ))/(1 − q^{1/2}ξ²)`, falling back to the series
(203) once `|ξ| < 1`. -/
def Bfuel (τ : ℂ) : ℕ → ℂ → ℂ
  | 0, ξ => Bser τ ξ
  | n + 1, ξ =>
    if ‖ξ‖ < 1 then Bser τ ξ
    else (Bfuel τ n (e τ * ξ) - 2 * e (τ / 2) * ξ * Bfuel τ n (e (τ / 2) * ξ)) /
      (1 - e (τ / 2) * ξ ^ 2)

/-- The continuation of `B_{1/2} f̂⁽¹⁾` to `ℂ` (away from its poles `±q^{−1/4−ℕ/2}`): the limit of
`Bfuel n ξ`, which is constant once every leaf of the recursion lies in the unit disk. -/
def Bcont (τ ξ : ℂ) : ℂ := limUnder atTop fun n => Bfuel τ n ξ

/-- The `n`-th term of the Laplace sum in (205). -/
def laplaceTerm (z u τ : ℂ) (n : ℤ) : ℂ :=
  (-1) ^ n * e (τ * ((n : ℂ) * (n + 1) / 4)) * e u ^ n *
    Bcont τ (e (n * τ / 2) * e u * e z)

/-- `f⁽¹⁾(t, λ; q) = θ(t; q)/((q;q)²_∞ θ(λ; q^{1/2})) Σ_n (−1)ⁿ q^{n(n+1)/4} λⁿ B(q^{n/2}λt)`,
eq. (205). -/
def f1 (z u τ : ℂ) : ℂ :=
  jacobiTheta (e z) (e τ) / (qPochInf (e τ) (e τ) ^ 2 * jacobiTheta (e u) (e (τ / 2))) *
    ∑' n : ℤ, laplaceTerm z u τ n

/-! ## Fundamental matrices and monodromy -/

/-- `U(t, λ, q) = W(f⁽¹⁾, f⁽⁻¹⁾)`; the second row is the shift `σ : t ↦ qt`, i.e. `z ↦ z + τ`. -/
def U (z u τ : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![f1 z u τ, fMinus1 z τ; f1 (z + τ) u τ, fMinus1 (z + τ) τ]

/-- `V(t, q) = W(g^{(0,0)}, g^{(0,1)})` (independent of `λ`). -/
def V (z _u τ : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![g00 z τ, g01 z τ; g00 (z + τ) τ, g01 (z + τ) τ]

/-- The numerator of (31): `θ(qt)θ(tλ)θ(tλq^{−1/2})θ(tλ²q^{−1/2})`. -/
def M21Num (z u τ : ℂ) : ℂ :=
  jacobiTheta (e τ * e z) (e τ) * jacobiTheta (e z * e u) (e τ) *
    jacobiTheta (e z * e u * e (-τ / 2)) (e τ) *
    jacobiTheta (e z * e u ^ 2 * e (-τ / 2)) (e τ)

/-- The denominator of (31):
`θ(tλq^{1/4})θ(−tλq^{1/4})θ(tλq^{−1/4})θ(−tλq^{−1/4})θ(q⁻¹λ)θ(q^{−3/2}λ)`. -/
def M21Den (z u τ : ℂ) : ℂ :=
  jacobiTheta (e z * e u * e (τ / 4)) (e τ) * jacobiTheta (-(e z * e u * e (τ / 4))) (e τ) *
    jacobiTheta (e z * e u * e (-τ / 4)) (e τ) *
    jacobiTheta (-(e z * e u * e (-τ / 4))) (e τ) *
    jacobiTheta (e (-τ) * e u) (e τ) * jacobiTheta (e (-3 * τ / 2) * e u) (e τ)

/-- `M₂₁(t, λ, q)`, eq. (31). -/
def M21 (z u τ : ℂ) : ℂ := M21Num z u τ / M21Den z u τ

/-- The monodromy matrix (30): `[[−1, 0], [M₂₁, 1]]`. -/
def Mmat (z u τ : ℂ) : Matrix (Fin 2) (Fin 2) ℂ := !![-1, 0; M21 z u τ, 1]

-- Erratum (c): weights `κ = (0, 1)`, not the printed `(1, 0)` (kept as `kappaSource`).
/-- The weights consistent with §5.2 (source error 3). -/
def kappa : Fin 2 → ℤ := ![0, 1]

/-- The weights as printed in (29). -/
def kappaSource : Fin 2 → ℤ := ![1, 0]

/-! ## The elements of `SL(2, ℤ)` -/

/-- `S = [[0, −1], [1, 0]]`. -/
def S : Matrix.SpecialLinearGroup (Fin 2) ℤ :=
  ⟨!![0, -1; 1, 0], by simp [Matrix.det_fin_two]⟩

/-- `T = [[1, 1], [0, 1]]`. -/
def T : Matrix.SpecialLinearGroup (Fin 2) ℤ :=
  ⟨!![1, 1; 0, 1], by simp [Matrix.det_fin_two]⟩

/-- `T² = [[1, 2], [0, 1]]`. -/
def T2 : Matrix.SpecialLinearGroup (Fin 2) ℤ :=
  ⟨!![1, 2; 0, 1], by simp [Matrix.det_fin_two]⟩

/-! ## The statement -/

/-- Where the explicit formulas for `U` and `V` are valid at `(z, u, τ)`: `Im τ > 0`, `t` and
`qt` avoid the poles (zeros of the denominators of (31), which contain every pole of the
`q`-Borel continuation, and zeros of `θ(t⁻¹)`), the Laplace sums converge, `V` is invertible. -/
def Valid (z u τ : ℂ) : Prop :=
  0 < τ.im ∧ M21Den z u τ ≠ 0 ∧ M21Den (z + τ) u τ ≠ 0 ∧
    jacobiTheta (e z)⁻¹ (e τ) ≠ 0 ∧ jacobiTheta (e (z + τ))⁻¹ (e τ) ≠ 0 ∧
    jacobiTheta (e u) (e (τ / 2)) ≠ 0 ∧
    Summable (laplaceTerm z u τ) ∧ Summable (laplaceTerm (z + τ) u τ) ∧ IsUnit (V z u τ).det

/-- The `γ`-image of `(z, u, τ)`, as a triple. -/
def img (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) (z u τ : ℂ) : ℂ × ℂ × ℂ :=
  (z / jfac γ τ, (jfac γ τ)⁻¹ • u, actT γ τ)

/-- **Theorem 1.7(a)**: the monodromy formula (30)–(31) on the validity locus, and the modular
laws (32) for `γ ∈ {T², STS, TST}` (weights `κ = (0, 1)`) wherever (31) is defined at both
points. Cited result: modularqholonomicmodules#theorem:1.7 -/
def GWTheorem17a : Prop :=
  (∀ z u τ, Valid z u τ → (V z u τ)⁻¹ * U z u τ = Mmat z u τ) ∧
  ∀ γ ∈ ({T2, S * T * S, T * S * T} : Set (Matrix.SpecialLinearGroup (Fin 2) ℤ)),
    ∀ z u τ, 0 < τ.im → M21Den z u τ ≠ 0 →
      M21Den (img γ z u τ).1 (img γ z u τ).2.1 (img γ z u τ).2.2 ≠ 0 →
      MonodromyLawAt kappa kappa (P := ℂ) Mmat γ z u τ

/-- `Av(M) = ⅓(M + Δ_T M|T + Δ_S M|S)` (33). -/
def AvM (z u τ : ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  (1 / 3 : ℂ) • (Mmat z u τ + Delta kappa T τ * slash kappa T (P := ℂ) Mmat z u τ +
    Delta kappa S τ * slash kappa S (P := ℂ) Mmat z u τ)

/-- `Av(U) = V · Av(M)` (33). -/
def AvU (z u τ : ℂ) : Matrix (Fin 2) (Fin 2) ℂ := V z u τ * AvM z u τ

/-- Where `V` is given by its series at a point and is invertible. -/
def VValid (z τ : ℂ) : Prop :=
  0 < τ.im ∧ jacobiTheta (e z)⁻¹ (e τ) ≠ 0 ∧ jacobiTheta (e (z + τ))⁻¹ (e τ) ≠ 0 ∧
    IsUnit (V z 0 τ).det

/-- Validity for the cocycle at `γ`: `V` valid at both points, `Av(U)` invertible, and `M` defined
at the points the averaging uses. -/
def CocycleValid (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) (z u τ : ℂ) : Prop :=
  VValid z τ ∧ VValid (img γ z u τ).1 (img γ z u τ).2.2 ∧ IsUnit (AvU z u τ).det ∧
    ∀ δ ∈ ({1, T, S} : Set (Matrix.SpecialLinearGroup (Fin 2) ℤ)),
      M21Den (img δ z u τ).1 (img δ z u τ).2.1 (img δ z u τ).2.2 ≠ 0 ∧
      M21Den (img δ (img γ z u τ).1 (img γ z u τ).2.1 (img γ z u τ).2.2).1
        (img δ (img γ z u τ).1 (img γ z u τ).2.1 (img γ z u τ).2.2).2.1
        (img δ (img γ z u τ).1 (img γ z u τ).2.1 (img γ z u τ).2.2).2.2 ≠ 0

/-- **Theorem 1.7(b)**: the cocycles of `Av(U)` and `V` are equal (on the validity locus), modular
(Definition 1.1), and independent of `λ`. Cited result: modularqholonomicmodules#theorem:1.7 -/
def GWTheorem17b : Prop :=
  (∀ γ z u τ, CocycleValid γ z u τ →
      cocycle kappa (P := ℂ) AvU γ z u τ = cocycle kappa (P := ℂ) V γ z u τ) ∧
  IsModular (cocycle kappa (P := ℂ) AvU) CocycleValid ∧
  IsModular (cocycle kappa (P := ℂ) V) fun γ z u τ =>
    VValid z τ ∧ VValid (img γ z u τ).1 (img γ z u τ).2.2

/-- **Theorem 1.7** of Garoufalidis–Wheeler. Cited result: modularqholonomicmodules#theorem:1.7 -/
def GWTheorem17 : Prop := GWTheorem17a ∧ GWTheorem17b

/-! ## Proved consequences -/

theorem e_add_int (x : ℂ) (n : ℤ) : e (x + n) = e x := by rw [e_add, e_int, mul_one]

/-- `M₂₁` is invariant under `τ ↦ τ + 2`. -/
theorem M21_add_two (z u τ : ℂ) : M21 z u (τ + 2) = M21 z u τ := by
  have hq : e (τ + 2) = e τ := by exact_mod_cast e_add_int τ 2
  have h2 : e (-(τ + 2) / 2) = e (-τ / 2) := by
    rw [show -(τ + 2) / 2 = -τ / 2 + ((-1 : ℤ) : ℂ) by push_cast; ring, e_add_int]
  have h4 : e ((τ + 2) / 4) = -e (τ / 4) := by
    rw [show (τ + 2) / 4 = τ / 4 + 1 / 2 by ring, e_add, e_half, mul_neg_one]
  have h4' : e (-(τ + 2) / 4) = -e (-τ / 4) := by
    rw [show -(τ + 2) / 4 = -τ / 4 + ((-1 : ℤ) : ℂ) + 1 / 2 by push_cast; ring, e_add,
      e_add_int, e_half, mul_neg_one]
  have h1 : e (-(τ + 2)) = e (-τ) := by
    rw [show -(τ + 2) = -τ + ((-2 : ℤ) : ℂ) by push_cast; ring, e_add_int]
  have h32 : e (-3 * (τ + 2) / 2) = e (-3 * τ / 2) := by
    rw [show -3 * (τ + 2) / 2 = -3 * τ / 2 + ((-3 : ℤ) : ℂ) by push_cast; ring, e_add_int]
  simp only [M21, M21Num, M21Den, hq, h2, h4, h4', h1, h32]
  set a := e z * e u
  rw [show a * -e (τ / 4) = -(a * e (τ / 4)) by ring, neg_neg,
    show a * -e (-τ / 4) = -(a * e (-τ / 4)) by ring, neg_neg]
  ring

theorem jfac_T2 (τ : ℂ) : jfac T2 τ = 1 := by simp [jfac, T2]

theorem actT_T2 (τ : ℂ) : actT T2 τ = τ + 2 := by simp [actT, nfac, jfac, T2]

/-- **The `T²` clause of (32)**, for every `(z, u, τ)`. -/
theorem monodromyLaw_T2 (z u τ : ℂ) : MonodromyLawAt kappa kappa (P := ℂ) Mmat T2 z u τ := by
  unfold MonodromyLawAt Delta slash
  rw [jfac_T2, actT_T2]
  simp only [one_zpow, div_one, inv_one, one_smul, diagonal_one, Matrix.mul_one, Matrix.one_mul]
  simp only [Mmat, M21_add_two]

/-- `U = V M` from `V⁻¹ U = M` when `V` is invertible. -/
theorem U_eq_V_mul {z u τ : ℂ} (hV : IsUnit (V z u τ).det)
    (h : (V z u τ)⁻¹ * U z u τ = Mmat z u τ) : U z u τ = V z u τ * Mmat z u τ := by
  rw [← h, ← Matrix.mul_assoc, mul_nonsing_inv _ hV, Matrix.one_mul]

theorem det_Mmat (z u τ : ℂ) : (Mmat z u τ).det = -1 := by
  simp [Mmat, Matrix.det_fin_two]

/-- **Equality of the cocycles on `Γ'`** from Theorem 1.7(a): for `γ ∈ {T², STS, TST}`, at a
point where the formulas are valid at `(z, u, τ)` and at `γ(z, u, τ)`, `Ω_{U,γ} = Ω_{V,γ}`. -/
theorem cocycle_eq_of_GW17a (h : GWTheorem17a) {γ : Matrix.SpecialLinearGroup (Fin 2) ℤ}
    (hγ : γ ∈ ({T2, S * T * S, T * S * T} : Set (Matrix.SpecialLinearGroup (Fin 2) ℤ)))
    {z u τ : ℂ} (hj : jfac γ τ ≠ 0) (hv : Valid z u τ)
    (hv' : Valid (img γ z u τ).1 (img γ z u τ).2.1 (img γ z u τ).2.2) :
    cocycle kappa (P := ℂ) U γ z u τ = cocycle kappa (P := ℂ) V γ z u τ := by
  have hU := U_eq_V_mul hv.2.2.2.2.2.2.2.2 (h.1 z u τ hv)
  have hU' := U_eq_V_mul hv'.2.2.2.2.2.2.2.2 (h.1 _ _ _ hv')
  have hlaw := h.2 γ hγ z u τ hv.1 hv.2.1 hv'.2.1
  refine cocycle_eq_of_monodromy_modular kappa kappa U V Mmat γ hj hU hU' hlaw
    hv.2.2.2.2.2.2.2.2 ?_
  rw [det_Mmat]; exact isUnit_one.neg

/-- Under Theorem 1.7(b), `Ω_{Av(U)}` does not depend on `λ`: at two values `u, u'` where the
formulas are valid, the cocycles agree (because `Ω_V` does not involve `λ`). -/
theorem cocycle_avU_indep_of_GW17b (h : GWTheorem17b) {γ : Matrix.SpecialLinearGroup (Fin 2) ℤ}
    {z u u' τ : ℂ} (hv : CocycleValid γ z u τ) (hv' : CocycleValid γ z u' τ) :
    cocycle kappa (P := ℂ) AvU γ z u τ = cocycle kappa (P := ℂ) AvU γ z u' τ := by
  rw [h.1 γ z u τ hv, h.1 γ z u' τ hv']
  simp [cocycle, slash, V]

end

end QOU.QCalculus.GaroufalidisWheelerFigureEight
