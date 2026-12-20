import FothLeitner2003.RankClassification
import Mathlib.Algebra.Quaternion
import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

/-!
# §5 Theorem 5.7 of [fothleitner2003] fails for `n = 3` (erratum E5.3)

Theorem 5.7 says the tetraplectic leaves of the Bruhat quatrisson structure `ℵ` on
`Σ\Sp(n)` are the Bruhat cells. A leaf through a point `x` is tangent to the image of
`ℵ^♯ : ⋀³T*ₓ → Tₓ`, so the theorem implies that **the rank of `ℵ` at a point of the cell
of `w` is the dimension `4ℓ(w)` of that cell.** This file shows that this fails at `n = 3`.

**The model.** `ℵ` is the descent of `κ(h) = L_{h*}Λ − R_{h*}Λ` along `Sp(n) → Σ\Sp(n)`,
`Σ` the diagonal subgroup (Proposition 5.1). Translating `T_{Σh}(Σ\Sp(n))` to
`𝔰𝔭_n / 𝔰` by `h` (where `𝔰`, the diagonal matrices, is the Lie algebra of `Σ`),
`ℵ(Σh)` becomes the image of `Ad_h Λ − Λ` in `⋀⁴(𝔰𝔭_n/𝔰)`. For `n = 3` the quotient
`𝔰𝔭_3/𝔰` is identified with `K¹²` by the quaternion entries in positions `(1,2)`, `(1,3)`,
`(2,3)` (coordinates `0–3`, `4–7`, `8–11`), and `Λ` is the sum of the three volume
elements of these blocks, `Λ = Σ_{p<q} E^{pq} ∧ S_i^{pq} ∧ S_j^{pq} ∧ S_k^{pq}`.

**The point.** `h = f_{1,2}(A)`, `A` the real rotation with entries `c, s`
(`c² + s² = 1`, so `h⁻¹ = hᵀ`). For `s ≠ 0` the point `Σh` lies in the 4-dimensional
Bruhat cell of the transposition `(1 2)`.

* `phi` is `X ↦ (h X hᵀ mod 𝔰)` in these coordinates; `phi_eq_conj` checks it against the
  product of quaternion matrices. It fixes the `(1,2)` real direction, scales its three imaginary
  directions by `c² − s²`, and rotates the `(1,3)` and `(2,3)` blocks into each other.
* `aleph c s` is `Ad_h Λ − Λ` projected, built from `phi`.
* `rank_aleph_eq_twelve`: over any field, the rank is `12`, the whole tangent space,
  as soon as two explicit polynomials in `c, s` do not vanish; in an ordered field this is
  `c s ≠ 0` (`rank_aleph_eq_twelve_of_ordered`).

So at `θ ∉ (π/2)ℤ` the leaf through `Σ f_{1,2}(A)` is open, not the 4-dimensional cell.

Erratum pair (process `paper-erratum-formalisation`): `theorem_5_7_as_printed` (the rank
consequence of the printed theorem, `sorry` with `-- Ref:`) and `theorem_5_7_false`
(its negation, proved at `c = 3/5`, `s = 4/5`).

Status: **erratum E5.3, adjudicated by the author 2026-12-19** (option "Erratum E5.3 with
Lean pair"). Bean `qou-skf0`.
-/

namespace FothLeitner2003.LeavesErratum

open CliffordAlgebra Quaternion

variable {K : Type*} [Field K]

/- Aliases for the contraction identities, stated before the local notation `ιE` below
(that notation makes `ι` a token prefix, which breaks parsing of `cl_ι` names). -/
alias clIotaMul := FothLeitner2003.RankClassification.cl_ι_mul
alias clIota := FothLeitner2003.RankClassification.cl_ι

/-- The model of `𝔰𝔭_3/𝔰`. -/
abbrev V (K : Type*) := Fin 12 → K

/-- Standard basis vector. -/
def e (i : Fin 12) : V K := Pi.single i 1

/-- Coordinate covector. -/
def ec (i : Fin 12) : Module.Dual K (V K) := LinearMap.proj i

/-! ### `Ad_h` on `𝔰𝔭_3 / 𝔰`, from quaternion matrices -/

/-- `h = f_{1,2}(A)` for the real rotation `A` with entries `c, s`. -/
def h (c s : K) : Matrix (Fin 3) (Fin 3) ℍ[K] :=
  !![(c : ℍ[K]), -(s : ℍ[K]), 0; (s : ℍ[K]), (c : ℍ[K]), 0; 0, 0, 1]

/-- The element of `𝔰𝔭_3` with off-diagonal quaternion entries `u, w, z` in positions
`(1,2)`, `(1,3)`, `(2,3)` and zero diagonal: entry `u` at `(p,q)` and `-ū` at `(q,p)`. -/
def X (u w z : ℍ[K]) : Matrix (Fin 3) (Fin 3) ℍ[K] :=
  !![0, u, w; -star u, 0, z; -star w, -star z, 0]

lemma conj01 (c s : K) (u w z : ℍ[K]) :
    (h c s * X u w z * (h c s).transpose) 0 1 = (c ^ 2 : K) • u + (s ^ 2 : K) • star u := by
  simp only [Matrix.mul_apply, Fin.sum_univ_three, h, X, Matrix.transpose_apply]
  simp
  ext <;> simp <;> ring

lemma conj02 (c s : K) (u w z : ℍ[K]) :
    (h c s * X u w z * (h c s).transpose) 0 2 = c • w - s • z := by
  simp only [Matrix.mul_apply, Fin.sum_univ_three, h, X, Matrix.transpose_apply]
  simp
  ext <;> simp <;> ring

lemma conj12 (c s : K) (u w z : ℍ[K]) :
    (h c s * X u w z * (h c s).transpose) 1 2 = s • w + c • z := by
  simp only [Matrix.mul_apply, Fin.sum_univ_three, h, X, Matrix.transpose_apply]
  simp
  ext <;> simp

/-- The quaternion with components `a, b, c, d`. -/
def quat (a b c d : K) : ℍ[K] := ⟨a, b, c, d⟩

/-- Coordinates of a matrix modulo the diagonal: its `(1,2)`, `(1,3)`, `(2,3)` entries. -/
def coords (Y : Matrix (Fin 3) (Fin 3) ℍ[K]) : V K :=
  ![(Y 0 1).re, (Y 0 1).imI, (Y 0 1).imJ, (Y 0 1).imK,
    (Y 0 2).re, (Y 0 2).imI, (Y 0 2).imJ, (Y 0 2).imK,
    (Y 1 2).re, (Y 1 2).imI, (Y 1 2).imJ, (Y 1 2).imK]

/-- `Ad_h` on `𝔰𝔭_3/𝔰`, written in coordinates. `phi_eq_conj` checks it against
`v ↦ h X(v) hᵀ mod 𝔰` computed with quaternion matrices. -/
def phi (c s : K) (v : V K) : V K :=
  ![(c ^ 2 + s ^ 2) * v 0, (c ^ 2 - s ^ 2) * v 1, (c ^ 2 - s ^ 2) * v 2,
    (c ^ 2 - s ^ 2) * v 3,
    c * v 4 - s * v 8, c * v 5 - s * v 9, c * v 6 - s * v 10, c * v 7 - s * v 11,
    s * v 4 + c * v 8, s * v 5 + c * v 9, s * v 6 + c * v 10, s * v 7 + c * v 11]

/-- `phi` is the adjoint action of `h` on `𝔰𝔭_3/𝔰`. -/
theorem phi_eq_conj (c s : K) (v : V K) :
    phi c s v = coords (h c s * X (quat (v 0) (v 1) (v 2) (v 3)) (quat (v 4) (v 5) (v 6) (v 7))
      (quat (v 8) (v 9) (v 10) (v 11)) * (h c s).transpose) := by
  rw [coords, conj01, conj02, conj12]
  funext j; fin_cases j <;> simp [phi, quat] <;> ring

local macro "phi_simp" : tactic =>
  `(tactic| (funext j; fin_cases j <;> simp [phi, e, Pi.single_apply]))

lemma phi_e0 (c s : K) : phi c s (e 0) = (c ^ 2 + s ^ 2) • e 0 := by phi_simp
lemma phi_e1 (c s : K) : phi c s (e 1) = (c ^ 2 - s ^ 2) • e 1 := by phi_simp
lemma phi_e2 (c s : K) : phi c s (e 2) = (c ^ 2 - s ^ 2) • e 2 := by phi_simp
lemma phi_e3 (c s : K) : phi c s (e 3) = (c ^ 2 - s ^ 2) • e 3 := by phi_simp
lemma phi_e4 (c s : K) : phi c s (e 4) = c • e 4 + s • e 8 := by phi_simp
lemma phi_e5 (c s : K) : phi c s (e 5) = c • e 5 + s • e 9 := by phi_simp
lemma phi_e6 (c s : K) : phi c s (e 6) = c • e 6 + s • e 10 := by phi_simp
lemma phi_e7 (c s : K) : phi c s (e 7) = c • e 7 + s • e 11 := by phi_simp
lemma phi_e8 (c s : K) : phi c s (e 8) = (-s) • e 4 + c • e 8 := by phi_simp
lemma phi_e9 (c s : K) : phi c s (e 9) = (-s) • e 5 + c • e 9 := by phi_simp
lemma phi_e10 (c s : K) : phi c s (e 10) = (-s) • e 6 + c • e 10 := by phi_simp
lemma phi_e11 (c s : K) : phi c s (e 11) = (-s) • e 7 + c • e 11 := by phi_simp

/-! ### The 4-vector `ℵ(Σh)` -/

local notation "ιE" => ExteriorAlgebra.ι K
local notation "Λ" => ExteriorAlgebra K (V K)

/-- `a ∧ b ∧ c ∧ d`. -/
def w4 (a b c d : V K) : Λ := ιE a * (ιE b * (ιE c * ιE d))

/-- The volume element `e_i ∧ e_j ∧ e_k ∧ e_l`, pushed forward by `f`. -/
def vol (f : V K → V K) (i j k l : Fin 12) : Λ := w4 (f (e i)) (f (e j)) (f (e k)) (f (e l))

/-- `ℵ(Σ f_{1,2}(A)) = Ad_h Λ − Λ mod 𝔰`, with `Λ = Σ_{p<q} ω_{pq}`. -/
def aleph (c s : K) : Λ :=
  (vol (phi c s) 0 1 2 3 + vol (phi c s) 4 5 6 7 + vol (phi c s) 8 9 10 11) -
    (vol id 0 1 2 3 + vol id 4 5 6 7 + vol id 8 9 10 11)

/-- The three volume elements of `Ad_h Λ` and of `Λ`, written out. -/
lemma aleph_eq (c s : K) : aleph c s =
    (w4 ((c ^ 2 + s ^ 2) • e 0) ((c ^ 2 - s ^ 2) • e 1) ((c ^ 2 - s ^ 2) • e 2)
        ((c ^ 2 - s ^ 2) • e 3) +
      w4 (c • e 4 + s • e 8) (c • e 5 + s • e 9) (c • e 6 + s • e 10) (c • e 7 + s • e 11) +
      w4 ((-s) • e 4 + c • e 8) ((-s) • e 5 + c • e 9) ((-s) • e 6 + c • e 10)
        ((-s) • e 7 + c • e 11)) -
    (w4 (e 0) (e 1) (e 2) (e 3) + w4 (e 4) (e 5) (e 6) (e 7) + w4 (e 8) (e 9) (e 10) (e 11)) := by
  simp only [aleph, vol, id]
  rw [phi_e0, phi_e1, phi_e2, phi_e3, phi_e4, phi_e5, phi_e6, phi_e7, phi_e8, phi_e9,
    phi_e10, phi_e11]

/-! ### Contractions -/

/-- The `3 × 3` determinant `det (α, β, γ)(x, y, z)`. -/
def det3 (α β γ : Module.Dual K (V K)) (x y z : V K) : K :=
  α x * (β y * γ z - β z * γ y) - α y * (β x * γ z - β z * γ x) + α z * (β x * γ y - β y * γ x)

lemma ec_e (i j : Fin 12) : ec i (e j : V K) = if j = i then 1 else 0 := by
  simp [ec, e, Pi.single_apply, eq_comm]

/-- Three contractions of a decomposable 4-vector. -/
theorem contr_w4 (α β γ : Module.Dual K (V K)) (a b c d : V K) :
    RankClassification.contrVec (w4 a b c d) α β γ =
      det3 α β γ a b c • d - det3 α β γ a b d • c + det3 α β γ a c d • b -
        det3 α β γ b c d • a := by
  have hι : ∀ v : V K, ExteriorAlgebra.ιInv (ιE v) = v := ExteriorAlgebra.ι_leftInverse
  simp only [RankClassification.contrVec, w4, clIotaMul, clIota, map_sub, map_smul,
    Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one, smul_sub, mul_sub, hι]
  simp only [det3, smul_smul]
  module

lemma contrVec_add (x y : Λ) (α β γ : Module.Dual K (V K)) :
    RankClassification.contrVec (x + y) α β γ =
      RankClassification.contrVec x α β γ + RankClassification.contrVec y α β γ := by
  simp [RankClassification.contrVec, map_add]

lemma contrVec_sub (x y : Λ) (α β γ : Module.Dual K (V K)) :
    RankClassification.contrVec (x - y) α β γ =
      RankClassification.contrVec x α β γ - RankClassification.contrVec y α β γ := by
  simp [RankClassification.contrVec, map_sub]

local macro "contr_simp" : tactic =>
  `(tactic| (rw [aleph_eq]
             simp only [contrVec_sub, contrVec_add, contr_w4]
             simp (config := { decide := true }) only [det3, map_add, map_smul, map_neg,
               ec_e, ite_true, ite_false, smul_eq_mul, mul_one, mul_zero, zero_mul, one_mul,
               add_zero, zero_add, sub_zero, zero_sub, neg_zero]
             module))

/-- `P = 1 - c⁴ - s⁴`, `Q = c s (s² - c²)`, `L = (c²+s²)(c²−s²)³ − 1`. -/
def P (c s : K) : K := 1 - c ^ 4 - s ^ 4
def Q (c s : K) : K := c * s * (s ^ 2 - c ^ 2)
def L (c s : K) : K := (c ^ 2 + s ^ 2) * (c ^ 2 - s ^ 2) ^ 3 - 1

lemma cA0 (c s : K) : RankClassification.contrVec (aleph c s) (ec 5) (ec 6) (ec 7) =
    P c s • e 4 + Q c s • e 8 := by simp only [P, Q]; contr_simp
lemma cB0 (c s : K) : RankClassification.contrVec (aleph c s) (ec 9) (ec 10) (ec 11) =
    (-Q c s) • e 4 + P c s • e 8 := by simp only [P, Q]; contr_simp
lemma cA1 (c s : K) : RankClassification.contrVec (aleph c s) (ec 4) (ec 6) (ec 7) =
    (-P c s) • e 5 + (-Q c s) • e 9 := by simp only [P, Q]; contr_simp
lemma cB1 (c s : K) : RankClassification.contrVec (aleph c s) (ec 8) (ec 10) (ec 11) =
    Q c s • e 5 + (-P c s) • e 9 := by simp only [P, Q]; contr_simp
lemma cA2 (c s : K) : RankClassification.contrVec (aleph c s) (ec 4) (ec 5) (ec 7) =
    P c s • e 6 + Q c s • e 10 := by simp only [P, Q]; contr_simp
lemma cB2 (c s : K) : RankClassification.contrVec (aleph c s) (ec 8) (ec 9) (ec 11) =
    (-Q c s) • e 6 + P c s • e 10 := by simp only [P, Q]; contr_simp
lemma cA3 (c s : K) : RankClassification.contrVec (aleph c s) (ec 4) (ec 5) (ec 6) =
    (-P c s) • e 7 + (-Q c s) • e 11 := by simp only [P, Q]; contr_simp
lemma cB3 (c s : K) : RankClassification.contrVec (aleph c s) (ec 8) (ec 9) (ec 10) =
    Q c s • e 7 + (-P c s) • e 11 := by simp only [P, Q]; contr_simp
lemma cW0 (c s : K) : RankClassification.contrVec (aleph c s) (ec 1) (ec 2) (ec 3) =
    (-L c s) • e 0 := by simp only [L]; contr_simp
lemma cW1 (c s : K) : RankClassification.contrVec (aleph c s) (ec 0) (ec 2) (ec 3) =
    L c s • e 1 := by simp only [L]; contr_simp
lemma cW2 (c s : K) : RankClassification.contrVec (aleph c s) (ec 0) (ec 1) (ec 3) =
    (-L c s) • e 2 := by simp only [L]; contr_simp
lemma cW3 (c s : K) : RankClassification.contrVec (aleph c s) (ec 0) (ec 1) (ec 2) =
    L c s • e 3 := by simp only [L]; contr_simp

/-! ### The rank is 12 -/

/-- If `u₁ = p a + q b` and `u₂ = -q a + p b` lie in `S` and `p² + q² ≠ 0`, so do `a, b`. -/
lemma pair_mem (S : Submodule K (V K)) (p q : K) (hpq : p ^ 2 + q ^ 2 ≠ 0) (a b : V K)
    (h1 : p • a + q • b ∈ S) (h2 : (-q) • a + p • b ∈ S) : a ∈ S ∧ b ∈ S := by
  have ha : a = (p ^ 2 + q ^ 2)⁻¹ • (p • (p • a + q • b) - q • ((-q) • a + p • b)) := by
    have : p • (p • a + q • b) - q • ((-q) • a + p • b) = (p ^ 2 + q ^ 2) • a := by module
    rw [this, smul_smul, inv_mul_cancel₀ hpq, one_smul]
  have hb : b = (p ^ 2 + q ^ 2)⁻¹ • (q • (p • a + q • b) + p • ((-q) • a + p • b)) := by
    have : q • (p • a + q • b) + p • ((-q) • a + p • b) = (p ^ 2 + q ^ 2) • b := by module
    rw [this, smul_smul, inv_mul_cancel₀ hpq, one_smul]
  constructor
  · rw [ha]; exact S.smul_mem _ (S.sub_mem (S.smul_mem _ h1) (S.smul_mem _ h2))
  · rw [hb]; exact S.smul_mem _ (S.add_mem (S.smul_mem _ h1) (S.smul_mem _ h2))

/-- **The rank of `ℵ` at `Σ f_{1,2}(A)` is `12`** whenever `P² + Q² ≠ 0` and `L ≠ 0`. -/
theorem rank_aleph_eq_twelve (c s : K) (hPQ : P c s ^ 2 + Q c s ^ 2 ≠ 0) (hL : L c s ≠ 0) :
    RankClassification.rank (aleph c s) = 12 := by
  set S := RankClassification.contrSpan (aleph c s) with hS
  have mem : ∀ α β γ, RankClassification.contrVec (aleph c s) α β γ ∈ S :=
    fun α β γ => Submodule.subset_span ⟨(α, β, γ), rfl⟩
  have hneg : ∀ (r : K) (v : V K), (-r) • v ∈ S → r • v ∈ S := fun r v h => by
    simpa using S.neg_mem h
  have hunit : ∀ (r : K) (v : V K), r ≠ 0 → r • v ∈ S → v ∈ S := fun r v hr h => by
    simpa [smul_smul, inv_mul_cancel₀ hr] using S.smul_mem r⁻¹ h
  have hPQ' : (-P c s) ^ 2 + (-Q c s) ^ 2 ≠ 0 := by simpa using hPQ
  have hPQ'' : P c s ^ 2 + (-Q c s) ^ 2 ≠ 0 := by simpa using hPQ
  have h0 := hunit _ _ (neg_ne_zero.mpr hL) (cW0 c s ▸ mem _ _ _)
  have h1 := hunit _ _ hL (cW1 c s ▸ mem _ _ _)
  have h2 := hunit _ _ (neg_ne_zero.mpr hL) (cW2 c s ▸ mem _ _ _)
  have h3 := hunit _ _ hL (cW3 c s ▸ mem _ _ _)
  obtain ⟨h4, h8⟩ := pair_mem S (P c s) (Q c s) hPQ _ _ (cA0 c s ▸ mem _ _ _)
    (cB0 c s ▸ mem _ _ _)
  obtain ⟨h5, h9⟩ := pair_mem S (-P c s) (-Q c s) hPQ' _ _ (cA1 c s ▸ mem _ _ _)
    (by have := mem (ec 8) (ec 10) (ec 11); rw [cB1] at this; simpa using this)
  obtain ⟨h6, h10⟩ := pair_mem S (P c s) (Q c s) hPQ _ _ (cA2 c s ▸ mem _ _ _)
    (cB2 c s ▸ mem _ _ _)
  obtain ⟨h7, h11⟩ := pair_mem S (-P c s) (-Q c s) hPQ' _ _ (cA3 c s ▸ mem _ _ _)
    (by have := mem (ec 8) (ec 9) (ec 10); rw [cB3] at this; simpa using this)
  have htop : S = ⊤ := by
    rw [eq_top_iff, ← (Pi.basisFun K (Fin 12)).span_eq, Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    have hb : ∀ i, (Pi.basisFun K (Fin 12)) i = e i := fun i => by simp [e]
    rw [hb]
    fin_cases i
    exacts [h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11]
  show Module.finrank K S = 12
  rw [htop, finrank_top, Module.finrank_fin_fun]

/-- In an ordered field with `c² + s² = 1`, the rank is `12` exactly off the Weyl points
`c s = 0`. -/
theorem rank_aleph_eq_twelve_of_ordered {F : Type*} [Field F] [LinearOrder F]
    [IsStrictOrderedRing F] (c s : F) (hcs : c ^ 2 + s ^ 2 = 1) (hc : c ≠ 0) (hs : s ≠ 0) :
    RankClassification.rank (aleph c s) = 12 := by
  have hP : P c s = 2 * c ^ 2 * s ^ 2 := by
    simp only [P]; linear_combination (-(c ^ 2 + s ^ 2) - 1) * hcs
  have hPpos : 0 < P c s := by rw [hP]; positivity
  apply rank_aleph_eq_twelve
  · nlinarith [sq_nonneg (Q c s), pow_pos hPpos 2]
  · have hd : c ^ 2 - s ^ 2 = 1 - 2 * s ^ 2 := by linear_combination hcs
    have hs2 : 0 < s ^ 2 := by positivity
    have hc2 : 0 < c ^ 2 := by positivity
    have hlt : c ^ 2 - s ^ 2 < 1 := by linarith
    have hgt : -1 < c ^ 2 - s ^ 2 := by linarith
    simp only [L, hcs, one_mul]
    intro h0
    have h3 : (c ^ 2 - s ^ 2) ^ 3 < 1 := by
      rcases le_or_gt 0 (c ^ 2 - s ^ 2) with hd0 | hd0
      · calc (c ^ 2 - s ^ 2) ^ 3 ≤ (c ^ 2 - s ^ 2) ^ 1 :=
              pow_le_pow_of_le_one hd0 hlt.le (by norm_num)
          _ < 1 := by simpa using hlt
      · have : (c ^ 2 - s ^ 2) ^ 3 < 0 := Odd.pow_neg (by decide) hd0
        linarith
    linarith

/-! ### Erratum E5.3: the printed theorem and its correction -/

/-- **Theorem 5.7 of [fothleitner2003], as printed**, read through the rank of `ℵ`: at a
point `Σ f_{1,2}(A)` of the 4-dimensional Bruhat cell of `(1 2)` in `Σ\Sp(3)`
(`c² + s² = 1`, `s ≠ 0`), the leaf is the cell, so `ℵ` has rank `4`.

Erratum: E5.3 (as printed). False: `theorem_5_7_false`. -/
theorem theorem_5_7_as_printed (c s : ℝ) (_hcs : c ^ 2 + s ^ 2 = 1) (_hs : s ≠ 0) :
    RankClassification.rank (aleph c s) = 4 := by
  -- Ref: [fothleitner2003] Theorem 5.7
  -- Erratum: E5.3 (as printed). The statement is false; see `theorem_5_7_false`.
  sorry

/-- **Theorem 5.7, corrected.** The printed statement fails for `n = 3`: at
`c = 3/5`, `s = 4/5` the point lies in the cell of `(1 2)` and `ℵ` has rank `12`.

Erratum: E5.3 (corrected). Refutes `theorem_5_7_as_printed`. -/
theorem theorem_5_7_false :
    ¬ ∀ c s : ℝ, c ^ 2 + s ^ 2 = 1 → s ≠ 0 → RankClassification.rank (aleph c s) = 4 := by
  intro h
  have h12 := rank_aleph_eq_twelve_of_ordered (3 / 5 : ℝ) (4 / 5) (by norm_num) (by norm_num)
    (by norm_num)
  have h4 := h (3 / 5) (4 / 5) (by norm_num) (by norm_num)
  omega

end FothLeitner2003.LeavesErratum
