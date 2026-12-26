import QOU.Transcendental.MathlibExt.QPochhammerTheta
import QOU.Transcendental.QCalculus.GaroufalidisWheelerSlashReal
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Topology.Basic

/-!
# QCalculus.GaroufalidisWheelerHypergeometric — the generalised q-hypergeometric equation is modular (Theorem 1.4)

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.4 (§1.4, pp. 6–7), eqs. (11)–(18);
-- proof §3, eqs. (111)–(139), pp. 24–29.

For `r = n + 1` the generalised q-hypergeometric equation (11) is
`(Π_{j=0}^{r−1} (1 − q⁻¹ b_j σ) − t Π_{j=1}^{r} (1 − a_j σ)) f = 0`, `b₀ = q`, `σ : t ↦ qt`.
Everything is a function of `(z, p, τ)` with `t = e(z)`, `q = e(τ)`, and the parameter vector
`p = (α, β) ∈ ℂ^{n+1} × ℂ^{n}`, `a_i = e(α_i)`, `b_{i+1} = e(β_i)`; the parameters are Jacobi
variables (`ã = e(α/τ)`, §3.3), so `γ` acts on `p` by `p ↦ p/(cτ + d)`.

**Defined explicitly here**: the basic hypergeometric series `_rφ_{r−1}` (12); the solutions
`f^{(q⁻¹b_j)}` (14) with the constants `B_j` (15) at `t = 0`, and `g^{(a_j⁻¹)}` (16) with `A_j`
(17) at `t = ∞`; the Wronskians `U`, `V` (13); the explicit monodromy matrix (18); the weights
`κ_U = (0, 1, …, 1)`, `κ_V = (0, …, 0)`. The slash operator, the cocycle (4) and Definition 1.1
come from `QCalculus.GaroufalidisWheelerSlash`.

**Readings of the extracted text.** (14): the lower parameters of the `j`-th solution are
`q b_i / b_j` for `i ≠ j` (with `b₀ = q`). (16), garbled in extraction as
`φ(qa_i/b; qa_i/a; …)`, is read as numerator parameters `q a_j / b_i` (`i = 0..r−1`), lower
parameters `q a_j / a_i` (`i ≠ j`), argument `q b₁⋯b_{r−1}/(a₁⋯a_r t)`. Both readings were checked
numerically for `r = 2` in `mpmath` at 60 digits, no floating point
(`computations/audits/gw_modular_qholonomic_checks.py`): each function solves (11) to relative
residual ≤ 3e-58, and the second column of `V⁻¹U` agrees with (18) to 2e-60. "Generic `a, b`" is read as: off a closed nowhere-dense set of parameters. The theorem's
remark about specialisations (coefficients of expansions at singular parameters) is not modelled.

**The statement.** `GWTheorem14`: the monodromy formula (18), the modular law (6) for every
`γ` with the stated weights, the equality `Ω_U = Ω_V`, and modularity (Def. 1.1, away from the
resonant `τ`; see `IsModularOffResonant`).
Cited result: modularqholonomicmodules#theorem:1.4

**Proved here.** `cocycles_eq_of_monodromy`: on the locus where the series converge at both
`(z, p, τ)` and its `γ`-image, (18) and (6) imply `Ω_{U,γ} = Ω_{V,γ}` — the paper's
argument (72), for every `r`. The modular law (6) for (18) is proved, for every `γ` and every
parameter vector, in `GaroufalidisWheelerHypergeometricModular`. The connection formula (18) itself
(the source cites it as [38, (4.5.2)]) is proved in `GaroufalidisWheelerHypergeometricConnection`, for
every `r` and at every point of both loci. The analytic continuation in `τ` and with it the whole of
`GWTheorem14`, for every `r` and with the empty exceptional set, is proved in
`GaroufalidisWheelerTheoremOneFour` (`theorem_one_four`).

§7c: the q-series are over `ℂ` with `|q| < 1` (`Im τ > 0`), as in the source.
-/

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometric

open MathlibExt.QPochhammerTheta QOU.QCalculus.GaroufalidisWheelerSlash Matrix

noncomputable section

variable {n : ℕ}

/-- The parameter space `ℂ^{n+1} × ℂ^{n}` of `(α, β)`. -/
abbrev Param (n : ℕ) := (Fin (n + 1) → ℂ) × (Fin n → ℂ)

/-- The finite q-Pochhammer symbol `(x; q)_k`. -/
def qPochFin (x q : ℂ) (k : ℕ) : ℂ := ∏ i ∈ Finset.range k, (1 - x * q ^ i)

/-- The basic hypergeometric series (12), with numerator parameters `A`, denominator parameters
`B` and the extra `(q; q)_k`: `Σ_k Π(A_i; q)_k / (Π(B_i; q)_k (q; q)_k) · t^k`. -/
def phi {m m' : ℕ} (A : Fin m → ℂ) (B : Fin m' → ℂ) (q t : ℂ) : ℂ :=
  ∑' k : ℕ, (∏ i, qPochFin (A i) q k) / ((∏ i, qPochFin (B i) q k) * qPochFin q q k) * t ^ k

/-- `a_i = e(α_i)`. -/
def a (p : Param n) (i : Fin (n + 1)) : ℂ := e (p.1 i)

/-- `b = (q, e(β₁), …, e(β_n))`. -/
def b (τ : ℂ) (p : Param n) : Fin (n + 1) → ℂ := Fin.cons (e τ) fun i => e (p.2 i)

/-- The constant `B_j` (15) (`B₀ = 1`). -/
def Bconst (j : Fin (n + 1)) (p : Param n) (τ : ℂ) : ℂ :=
  let q := e τ
  let bj := b τ p j
  if j = 0 then 1 else
    (∏ i, qPochInf (a p i) q * qPochInf (q * b τ p i / bj) q /
        (qPochInf (q * a p i / bj) q * qPochInf (b τ p i) q)) *
      qPochInf q q ^ 3 / jacobiTheta (q⁻¹ * bj) q

/-- The solution `f^{(q⁻¹b_j)}` at `t = 0` (14). -/
def fSol (j : Fin (n + 1)) (z : ℂ) (p : Param n) (τ : ℂ) : ℂ :=
  let q := e τ
  let bj := b τ p j
  Bconst j p τ * jacobiTheta (q⁻¹ * bj * e z) q / jacobiTheta (e z) q *
    phi (fun i => q * a p i / bj) (fun i => q * b τ p (j.succAbove i) / bj) q (e z)

/-- The constant `A_j` (17). -/
def Aconst (j : Fin (n + 1)) (p : Param n) (τ : ℂ) : ℂ :=
  let q := e τ
  let aj := a p j
  qPochInf q q ^ 2 / (jacobiTheta (q⁻¹ * aj) q * ∏ i : Fin n, qPochInf (a p (j.succAbove i) / aj) q) *
    ∏ i, qPochInf (a p i) q * qPochInf (b τ p i / aj) q / qPochInf (b τ p i) q

/-- The solution `g^{(a_j⁻¹)}` at `t = ∞` (16). -/
def gSol (j : Fin (n + 1)) (z : ℂ) (p : Param n) (τ : ℂ) : ℂ :=
  let q := e τ
  let aj := a p j
  Aconst j p τ * jacobiTheta (q⁻¹ * aj * e z) q / jacobiTheta (q⁻¹ * e z) q *
    phi (fun i => q * aj / b τ p i) (fun i => q * aj / a p (j.succAbove i)) q
      (q * (∏ i : Fin n, e (p.2 i)) / ((∏ i, a p i) * e z))

/-- The Wronskian `W(f₀, …, f_n)_{ij} = σ^i f_j`, with `σ : z ↦ z + τ`. -/
def wronskian (f : Fin (n + 1) → ℂ → Param n → ℂ → ℂ) (z : ℂ) (p : Param n) (τ : ℂ) :
    Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ :=
  Matrix.of fun i j => f j (z + (i : ℕ) * τ) p τ

/-- `U = W(f^{(1)}, f^{(q b₁⁻¹)}, …)` (13). -/
def U : ℂ → Param n → ℂ → Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ := wronskian fSol

/-- `V = W(g^{(a₁⁻¹)}, …, g^{(a_r⁻¹)})` (13). -/
def V : ℂ → Param n → ℂ → Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ := wronskian gSol

/-- The explicit monodromy matrix (18): first column `1`, entry `(i, j)` for `j ≥ 1` equal to
`(q;q)³_∞ θ(b_j t) θ(a_i t/b_j) θ(a_i) / (θ(t) θ(a_i t) θ(b_j) θ(a_i/b_j))`. -/
def Mexp (z : ℂ) (p : Param n) (τ : ℂ) : Matrix (Fin (n + 1)) (Fin (n + 1)) ℂ :=
  Matrix.of fun i j =>
    let q := e τ
    let t := e z
    if j = 0 then 1 else
      qPochInf q q ^ 3 * jacobiTheta (b τ p j * t) q * jacobiTheta (a p i / b τ p j * t) q *
          jacobiTheta (a p i) q /
        (jacobiTheta t q * jacobiTheta (a p i * t) q * jacobiTheta (b τ p j) q *
          jacobiTheta (a p i / b τ p j) q)

/-- The product of the denominators of (18), over the columns `j ≥ 1`. (Column `0` is `1` and has
no denominator; including `b₀ = q` would make the product `0`, since `θ(q; q) = 0`.) -/
def MexpDen (z : ℂ) (p : Param n) (τ : ℂ) : ℂ :=
  ∏ i, ∏ j : Fin n, jacobiTheta (e z) (e τ) * jacobiTheta (a p i * e z) (e τ) *
    jacobiTheta (b τ p j.succ) (e τ) * jacobiTheta (a p i / b τ p j.succ) (e τ)

/-- `κ_U = (0, 1, …, 1)`. -/
def kappaU : Fin (n + 1) → ℤ := fun i => if i = 0 then 0 else 1

/-- `κ_V = (0, …, 0)`. -/
def kappaV : Fin (n + 1) → ℤ := fun _ => 0

/-- Where `U` is given by its series: `Im τ > 0`, `|t| < 1` (so every row `qⁱt` is inside the
disk of convergence of (12)), the `θ(qⁱt)` denominators are nonzero, `U` invertible. -/
def ULocus (z : ℂ) (p : Param n) (τ : ℂ) : Prop :=
  0 < τ.im ∧ ‖e z‖ < 1 ∧ (∀ i : Fin (n + 1), jacobiTheta (e (z + (i : ℕ) * τ)) (e τ) ≠ 0) ∧
    IsUnit (U z p τ).det

/-- Where `V` is given by its series: `Im τ > 0`, every row's argument
`q b₁⋯b_n/(a₁⋯a_r qⁱt)` lies in the unit disk, the `θ(q^{i−1}t)` are nonzero, `V` invertible. -/
def VLocus (z : ℂ) (p : Param n) (τ : ℂ) : Prop :=
  0 < τ.im ∧
    (∀ i : Fin (n + 1),
      ‖e τ * (∏ k : Fin n, e (p.2 k)) / ((∏ k, a p k) * e (z + (i : ℕ) * τ))‖ < 1 ∧
      jacobiTheta ((e τ)⁻¹ * e (z + (i : ℕ) * τ)) (e τ) ≠ 0) ∧
    IsUnit (V z p τ).det

/-- The `γ`-image of `(z, p, τ)`. -/
def img (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) (z : ℂ) (p : Param n) (τ : ℂ) :
    ℂ × Param n × ℂ :=
  (z / jfac γ τ, (jfac γ τ)⁻¹ • p, actT γ τ)

/-- Both loci at `(z, p, τ)` and at its `γ`-image. -/
def BothLoci (γ : Matrix.SpecialLinearGroup (Fin 2) ℤ) (z : ℂ) (p : Param n) (τ : ℂ) : Prop :=
  ULocus z p τ ∧ VLocus z p τ ∧
    ULocus (img γ z p τ).1 (img γ z p τ).2.1 (img γ z p τ).2.2 ∧
    VLocus (img γ z p τ).1 (img γ z p τ).2.1 (img γ z p τ).2.2

/-- `x ∈ ℤ + ℤτ`. -/
def InLattice (x τ : ℂ) : Prop := ∃ m k : ℤ, x = m + k * τ

/-- The `τ` at which the parameters are resonant: one of `α_i`, `β_i`, `α_i − β_j`, or a
difference of two `α`s or two `β`s, lies in `ℤ + ℤτ`. -/
def Resonant (p : Param n) : Set ℂ :=
  {τ | (∃ i, InLattice (p.1 i) τ) ∨ (∃ i, InLattice (p.2 i) τ) ∨
    (∃ i j, InLattice (p.1 i - p.2 j) τ) ∨ (∃ i j, i ≠ j ∧ InLattice (p.1 i - p.1 j) τ) ∨
    ∃ i j, i ≠ j ∧ InLattice (p.2 i - p.2 j) τ}

/-- **Definition 1.1 with parameters**, for the cocycle of `U` and parameters outside
`Z`: it extends to `ℂ × C_γ`, with poles in `z` on finitely many lattice translates, away from the
resonant `τ`.

*Departure from the source.* Def. 1.1 allows poles in `z` only. With parameters the cocycle of
(11) also has poles in `τ`: for `r = 2`, `γ = S` and `α₁ = −1 − τ₀` with `Im τ₀ > 0`, the factor
`(a₁; q)_∞` of `B₁` vanishes at `τ₀` and its `S`-image does not, so `Ω_S` has a pole at `τ = τ₀` for
every `z` (confirmed numerically). Every `p` with `Im α₁ < 0` has such a `τ₀`, so no choice of
generic `p` avoids it.

*Half planes.* The cocycle that is extended is the one of the series with `|q| < 1`, so `F` is compared
with it on `Im τ > 0`. The source also evaluates its solutions for `|q| > 1`, by the convention
`(x; q⁻¹)_∞ = 1/(qx; q)_∞` of §3.2; that comparison on `Im τ < 0` is not part of this
statement. It is `modular_both`, in `GaroufalidisWheelerTheoremOneFourBothHalfPlanes.lean`. -/
def IsModularOffResonant (Z : Set (Param n)) : Prop :=
  ∀ γ, ∀ p ∉ Z, ∃ S : Finset ℂ, ∃ F : ℂ → ℂ → Fin (n + 1) → Fin (n + 1) → ℂ,
    (∀ z τ, BothLoci γ z p τ → τ ∉ Resonant p → z ∉ latticeTranslates S τ →
      ∀ i j, F z τ i j = cocycle kappaU U γ z p τ i j) ∧
    (∀ τ ∈ cutPlane γ, τ ∉ Resonant p → ∀ z, z ∉ latticeTranslates S τ → ∀ i j,
      AnalyticAt ℂ (fun x : ℂ × ℂ => F x.1 x.2 i j) (z, τ)) ∧
    ∀ τ ∈ cutPlane γ, τ ∉ Resonant p → ∀ i j, MeromorphicOn (fun z => F z τ i j) Set.univ

/-- **Theorem 1.4** (Garoufalidis–Wheeler): for generic parameters, the monodromy is (18),
it satisfies the modular law (6) with `κ_U = (0,1,…,1)`, `κ_V = 0` for every `γ ∈ SL(2, ℤ)`, the
two cocycles (4) coincide, and they are modular away from the resonant `τ`
(`IsModularOffResonant`, which says why Definition 1.1 cannot hold as printed).

Cited result: modularqholonomicmodules#theorem:1.4 -/
def GWTheorem14 (n : ℕ) : Prop :=
  ∃ Z : Set (Param n), IsClosed Z ∧ interior Z = ∅ ∧
    (∀ p ∉ Z, ∀ z τ, ULocus z p τ → VLocus z p τ → (V z p τ)⁻¹ * U z p τ = Mexp z p τ) ∧
    (∀ p ∉ Z, ∀ γ z τ, 0 < τ.im → MexpDen z p τ ≠ 0 →
      MexpDen (img γ z p τ).1 (img γ z p τ).2.1 (img γ z p τ).2.2 ≠ 0 →
      MonodromyLawAt kappaU kappaV Mexp γ z p τ) ∧
    (∀ p ∉ Z, ∀ γ z τ, BothLoci γ z p τ →
      cocycle kappaU U γ z p τ = cocycle kappaV V γ z p τ) ∧
    IsModularOffResonant Z

/-- `U = VM` from `V⁻¹U = M` and `V` invertible; then `M` is invertible when `U` is. -/
theorem U_eq_V_mul {z : ℂ} {p : Param n} {τ : ℂ} (hV : IsUnit (V z p τ).det)
    (h : (V z p τ)⁻¹ * U z p τ = Mexp z p τ) : U z p τ = V z p τ * Mexp z p τ := by
  rw [← h, ← Matrix.mul_assoc, mul_nonsing_inv _ hV, Matrix.one_mul]

/-- **The argument (72) for Theorem 1.4**: at a point where `U`, `V` are given by their series at
`(z, p, τ)` and at `γ(z, p, τ)`, the monodromy formula (18) at both points and the modular law
(6) at `(z, p, τ)` give `Ω_{U,γ} = Ω_{V,γ}`. -/
theorem cocycles_eq_of_monodromy {γ : Matrix.SpecialLinearGroup (Fin 2) ℤ} {z : ℂ}
    {p : Param n} {τ : ℂ} (hj : jfac γ τ ≠ 0) (hL : BothLoci γ z p τ)
    (hmono : ∀ (z' : ℂ) (p' : Param n) (τ' : ℂ), ULocus z' p' τ' → VLocus z' p' τ' →
      (V z' p' τ')⁻¹ * U z' p' τ' = Mexp z' p' τ')
    (hlaw : MonodromyLawAt kappaU kappaV Mexp γ z p τ) :
    cocycle kappaU U γ z p τ = cocycle kappaV V γ z p τ := by
  obtain ⟨hU0, hV0, hU1, hV1⟩ := hL
  have e0 := hmono _ _ _ hU0 hV0
  have e1 := hmono _ _ _ hU1 hV1
  refine cocycle_eq_of_monodromy_modular kappaU kappaV U V Mexp γ hj
    (U_eq_V_mul hV0.2.2 e0) (U_eq_V_mul hV1.2.2 e1) hlaw hV0.2.2 ?_
  rw [← e0, Matrix.det_mul, Matrix.det_nonsing_inv]
  exact (hV0.2.2.ringInverse).mul hU0.2.2.2

end

end QOU.QCalculus.GaroufalidisWheelerHypergeometric
