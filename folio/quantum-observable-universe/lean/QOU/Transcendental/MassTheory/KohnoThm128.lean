import QOU.Transcendental.MassTheory.KohnoAssemblyGL
import QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Algebra.Lie.Subalgebra
import Mathlib.LinearAlgebra.Matrix.Kronecker
import QOU.Core.KohnoThm128Algebra
import QOU.Core.KohnoThm128Tq
import QOU.Core.KohnoAssemblyGL
import BraidKnotOctonion.TensorEmbeddingGL

/-!
# Kohno, Theorem 1.2.8: KZ monodromy is Jimbo's R-matrix representation

-- Ref: [kohno1987] T. Kohno, *Monodromy representations of braid groups and Yang–Baxter
--   equations*, Ann. Inst. Fourier 37 (1987) 139–160, Thm 1.2.8 and (1.2.7), (1.2.9), p. 145–146
--   (`library/kohno1987-aif/sections/sec-003-11-construction-of-connections.md` l. 110–186;
--   proof §1.3, l. 187–358).

## The theorem

`𝔤` non-exceptional simple, `ρ : 𝔤 → End W` its vector representation, `Ω` the Casimir,
`ω = λ Σ_{a<b} (ρ⊗ρ)(Ω)_{ab} dlog(z_a − z_b)` on the configuration space. The monodromy gives
`θ : B_n → End(W^{⊗n}) ⊗ ℂ{λ}`, and it is equivalent (conjugate by a `P(λ)` analytic near
`λ = 0`) to `σ_i ↦ (scalar) · 1 ⊗ … ⊗ T(q) ⊗ … ⊗ 1`, `T(q) = lim_{x→∞} x^{-d} Ř(x, q)`
(Jimbo's trigonometric R-matrix; `d = 1` in type A, `2` otherwise), `T(q)` on factors `i, i+1`.
The representation commutes with the diagonal action of `U_q(𝔤)`. For `𝔤 = sl(m)`, `T(q)` is
(1.2.9) and the representation factors through the Iwahori–Hecke algebra.

## Type A, over the corpus definitions

The KZ representation is `KZHolonomy.kzBraidRep (permRepN) κ c` on `(ℂ^d)^{⊗(N+1)}`
(`MatN d N`), with `kzForm = κ Σ_{a,b} (P_ab − c) dlog(z_a − z_b) = 2κ Σ_{a<b} …`. For
`𝔤 = sl(d)` and the trace-form Casimir, `(ρ⊗ρ)(Ω) = P − 1/d`, so `c = 1/d` and `λ = 2κ`.

* `kohnoT` — `T(q)` of (1.2.9),
  `Σ_α E_αα ⊗ E_αα + q Σ_{α≠β} E_αβ ⊗ E_βα + (1 − q²) Σ_{α>β} E_αα ⊗ E_ββ`.
* `KohnoTypeA d N` — **the conjugacy clause**: there are `ε > 0` and an analytic family `U(κ)`,
  invertible on `|κ| < ε`, with `U(κ) θ_κ(σ_j) = e^{2πiκ(1−1/d)} T_{j,j+1}(e^{−2πiκ}) U(κ)` for
  all `j`. The scalar and `q` are derived here in the corpus normalisation (see below).
* `KohnoUqTypeA d N` — **the `U_q` clause**: `T_{j,j+1}(q)` commutes with the multi-diagonal
  action `Δ^{(n)}(e_i), Δ^{(n)}(f_i), Δ^{(n)}(K_i)` of `U_q(sl_d)`, Kohno's coproduct
  `Δ(X) = X ⊗ q^{−h/2} + q^{h/2} ⊗ X`, `Δ(q^{h/2}) = q^{h/2} ⊗ q^{h/2}`.
* The Hecke factorisation is already proved in the corpus for every `N` and generic `κ`
  (`KohnoAssemblyGL.kzHeckeN`), and so is the pointwise conjugacy for every `κ` with
  `e^{2πiκ}` not a root of unity (`KohnoAssemblyGL.kz_conj_jimboN_complex_σ`, conjugate to
  Jimbo's `Ř(q)` in the corpus normalisation). What `KohnoTypeA` adds is Kohno's form: one
  conjugator **analytic in the coupling on a whole disc around `0`**, roots of unity included.

**Proved** (here, in the `KohnoThm128/` chain and in `QOU.Core.KohnoThm128Algebra`).
* `kohnoT_eq_rCheckN` — `T(q) = q · Ř^{rev}(q⁻¹)`, where `Ř` is the corpus's Jimbo `gl_d`
  matrix (`TensorEmbedGL.rCheckN`) with the order of `Fin d` reversed: this checks the reading of
  (1.2.9) against the corpus convention, and gives `kohnoT_sq`, the Hecke relation
  `T² = (1 − q²)T + q²`, and `kohnoT_one`, `T(1) = flip`.
* `kohnoTypeA_two` — **the two-strand case (`n = 2`) of `KohnoTypeA`, for every `d`**, with the
  explicit analytic conjugator `U = 1 + P'P` (`P` the flip, `P' = (2T − (1−q²))/(1+q²)`). This
  replaces the triage's suggestion to reuse `KohnoTwoPoint`: that file proves the `sl₂`,
  `n = 2` exchange identity, but for its own ODE on a `Fin 4` basis, not for `kzBraidRep`;
  `KZTwoStrandHecke.kzBraidRep_two_σ` computes `kzBraidRep` itself, so the proof here builds on
  that instead and covers every `d`.
* `kohnoTypeA` (`KohnoThm128/KohnoTypeAAll`) — **`KohnoTypeA d N` for every `d` and every number of
  strands**, with the conjugator `R Σ_w Ř(T_w) θ_κ(T_{w⁻¹})`, `R` the reversal of the basis.

## Types B, C, D, over a foundation

`JimboVectorData` carries `𝔤 ⊆ gl(W)` as the Lie algebra of a non-degenerate symmetric or
skew form (`so` or `sp`, with the small-rank coincidences excluded), a basis and its trace-dual
basis (so the Casimir `(ρ⊗ρ)(Ω) = Σ_a X_a ⊗ Y_a` is a *definition*), Jimbo's `Ř(x, q)` as a
polynomial of degree `≤ 2` in `x` satisfying the spectral Yang–Baxter equation, `T(q)` its
`x²`-coefficient, `T(1) = flip`, and Chevalley-type generators `e_i, f_i, h_i` generating `𝔤`.
Mathlib has none of Jimbo's matrices or `U_q(𝔤)`. `KohnoBCD` states the theorem relative to it.
The KZ transport along the half-turns is the solution of an explicit linear ODE, quantified over
all solutions (they exist and are unique; not re-proved here).

## Readings and source notes

* **OCR (illegible in the source text held).** The scalar prefactor, `ν`, and the exact `q` in
  terms of `λ` are illegible. In type A they are *derived* here in the corpus normalisation: the
  two-strand computation forces `q = e^{−2πiκ}` and the scalar `e^{2πiκ(1−1/d)}`
  (`kohnoTypeA_two`), i.e. `q = e^{−πiλ}` and scalar `q^{−(d−1)/d}` in Kohno's `λ`. In types
  B, C, D the trace-form normalisation is not checked against the PDF, so `KohnoBCD` quantifies
  over the constant `a` in `q = e^{aκ}` and over an analytic scalar with value `1` at `0`.
* **(1.2.9).** The placement of the `(1 − q²)` term (`α > β` vs `α < β`) is illegible; `α > β` is
  the reading under which `T(q)` commutes with Kohno's coproduct as printed (checked numerically
  for `d = 2, 3` before writing `KohnoUqTypeA`); with `α < β` it commutes with the opposite
  coproduct instead. Both satisfy the braid relation.
* The triage's `evidence_location` correction (`elsewhere` → `both`) stands.

## Base ring (§7c)

`ℂ`: the coupling, the monodromy and the analytic conjugator are complex in the source.
## Where the proofs live

Archimedean step: T2 `qK_zero`. The abstract two-strand intertwiner (`invol`, `invol_sq`,
`intertwine`) is in `QOU.Core.KohnoThm128Algebra`. Kohno's `T(q)` with its coordinate
lemmas (`kohnoT`, `K0`–`K2`, `kohnoT_lin`, `rev2`, `kohnoT_eq_rCheckN`, `kohnoT_sq`, `kohnoT_one`,
`siteProd`, `multiDiag`, `cartanK`, `Tsite`, `Tsite_lin`) is in `QOU.Core.KohnoThm128Tq`
(owner card 2026-12-22). The remaining five analytic statements are
one per module in the `KohnoThm128/` chain, ending at `kohnoTypeA_two`; import
`QOU.Transcendental.MassTheory.KohnoThm128.KohnoTypeATwo` for all of them.
-/

namespace QOU.Mass.KohnoThm128

section Tq

open Matrix
open QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssemblyGL

variable {d : ℕ}

/-! ## Kohno's `T(q)` for `sl(d)`, eq. (1.2.9) -/

/-- `T(q) = Σ_α E_αα ⊗ E_αα + q Σ_{α≠β} E_αβ ⊗ E_βα + (1 − q²) Σ_{α>β} E_αα ⊗ E_ββ`: the
standard-basis table of the basis-free `kohnoTEnd` of `QOU.Core.KohnoThm128Tq`. -/
def kohnoT (q : ℂ) := LinearMap.toMatrix' (kohnoTEnd (R := ℂ) (ι := Fin d) q)

/-- The three constant tables of `T(q) = K₀ + q K₁ + (1 − q²) K₂`. -/
def K0 := LinearMap.toMatrix' (K0End (R := ℂ) (ι := Fin d))
def K1 := LinearMap.toMatrix' (K1End (R := ℂ) (ι := Fin d))
def K2 := LinearMap.toMatrix' (K2End (R := ℂ) (ι := Fin d))

theorem kohnoT_lin (q : ℂ) : kohnoT (d := d) q = K0 + q • K1 + (1 - q ^ 2) • K2 := by
  simp only [kohnoT, K0, K1, K2, kohnoTEnd_lin, map_add, map_smul]

/-- The entries of `T(q)`, eq. (1.2.9). -/
theorem kohnoT_apply (q : ℂ) (a b : Fin d × Fin d) :
    kohnoT q a b = (if a = b ∧ a.1 = a.2 then 1 else 0) +
      (if a.1 ≠ a.2 ∧ b = (a.2, a.1) then q else 0) +
        (if a = b ∧ a.2 < a.1 then 1 - q ^ 2 else 0) := by
  rw [kohnoT, LinearMap.toMatrix'_apply, kohnoTEnd_apply]
  obtain ⟨x, y⟩ := a
  rcases lt_trichotomy x y with h | rfl | h
  · simp [h.ne, not_lt.mpr h.le, Pi.single_apply, eq_comm]
  · simp [Pi.single_apply, eq_comm]
  · simp [h.ne', h, Pi.single_apply, eq_comm]

/-- Reversal of the order of `Fin d`, on both tensor factors. -/
def rev2 : Fin d × Fin d ≃ Fin d × Fin d := Equiv.prodCongr Fin.revPerm Fin.revPerm

/-- **(1.2.9) against the corpus's Jimbo matrix.** `T(q) = q · Ř^{rev}(q⁻¹)`. -/
theorem kohnoT_eq_rCheckN {q : ℂ} (hq : q ≠ 0) :
    kohnoT (d := d) q = q • (rCheckN (d := d) q⁻¹ q).submatrix rev2 rev2 := by
  ext ⟨a1, a2⟩ ⟨b1, b2⟩
  simp only [kohnoT_apply, smul_apply, submatrix_apply, rCheckN_apply, rev2,
    Equiv.prodCongr_apply, Prod.map, Fin.revPerm_apply, Prod.mk.injEq, Fin.rev_inj,
    Fin.rev_lt_rev, smul_eq_mul, ne_eq]
  by_cases hab : a1 = b1 ∧ a2 = b2
  · obtain ⟨rfl, rfl⟩ := hab
    rcases lt_trichotomy a1 a2 with h | rfl | h
    · simp [h.ne, not_lt.mpr h.le]
    · simp [hq]
    · simp [h.ne', h, mul_sub, hq]; ring
  · by_cases hc : a1 = b2 ∧ a2 = b1
    · obtain ⟨rfl, rfl⟩ := hc
      have hne : a1 ≠ a2 := fun h => hab ⟨h, h.symm⟩
      simp [hne, hne.symm]
    · have hc' : ¬ (b1 = a2 ∧ b2 = a1) := fun h => hc ⟨h.2.symm, h.1.symm⟩
      rw [if_neg (show ¬((a1 = b1 ∧ a2 = b2) ∧ a1 = a2) from fun h => hab h.1),
        if_neg (show ¬(¬a1 = a2 ∧ b1 = a2 ∧ b2 = a1) from fun h => hc' h.2),
        if_neg (show ¬((a1 = b1 ∧ a2 = b2) ∧ a2 < a1) from fun h => hab h.1), if_neg hab,
        if_neg hc]
      simp

/-- `T(q)` is the standard-basis table of the basis-free `kohnoTEnd`. -/
theorem toLin'_kohnoT (q : ℂ) : toLin' (kohnoT (d := d) q) = kohnoTEnd q :=
  toLin'_toMatrix' _

/-- **The Hecke relation** `T² = (1 − q²) T + q²`, for every `q`: the basis-free
`kohnoTEnd_sq` read in the standard basis. -/
theorem kohnoT_sq (q : ℂ) :
    kohnoT (d := d) q * kohnoT q = (1 - q ^ 2) • kohnoT q + q ^ 2 • 1 := by
  apply Matrix.toLin'.injective
  rw [toLin'_mul, map_add, map_smul, map_smul, toLin'_one, toLin'_kohnoT, ← Module.End.mul_eq_comp]
  exact kohnoTEnd_sq q

/-- `T(1)` is the flip, i.e. the corpus's `Ř(1)`. -/
theorem kohnoT_one : kohnoT (d := d) 1 = rCheckN 1 1 := by
  rw [kohnoT_eq_rCheckN one_ne_zero, inv_one, one_smul]
  ext ⟨a1, a2⟩ ⟨b1, b2⟩
  simp only [submatrix_apply, rCheckN_one_apply, rev2, Equiv.prodCongr_apply, Prod.map,
    Fin.revPerm_apply, Prod.mk.injEq, Fin.rev_inj]

/-! ## The `U_q(sl_d)` diagonal action -/

/-- The tensor product `A_0 ⊗ ⋯ ⊗ A_{n−1}` on `(ℂ^d)^{⊗n}`. -/
def siteProd {n : ℕ} (A : Fin n → Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin n → Fin d) (Fin n → Fin d) ℂ :=
  Matrix.of fun a b => ∏ k, A k (a k) (b k)

/-- Kohno's multi-diagonal map, `Δ^{(n)}(X) = Σ_k K ⊗ ⋯ ⊗ K ⊗ X ⊗ K⁻¹ ⊗ ⋯ ⊗ K⁻¹`
(`X` at site `k`), from `Δ(X) = X ⊗ K⁻¹ + K ⊗ X`, `K = q^{h/2}`. -/
noncomputable def multiDiag {n : ℕ} (K Kinv X : Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin n → Fin d) (Fin n → Fin d) ℂ :=
  ∑ k : Fin n, siteProd fun l => if l < k then K else if l = k then X else Kinv

/-- `q^{h_i/2} = diag(s^{h_i})`, `s² = q`, `h_i = E_ii − E_{i+1,i+1}`. -/
noncomputable def cartanK (s : ℂ) (i : Fin d) (hi : (i : ℕ) + 1 < d) : Matrix (Fin d) (Fin d) ℂ :=
  Matrix.diagonal fun a => if a = i then s else if (a : ℕ) = i + 1 then s⁻¹ else 1

/-- `T(q)` on the sites `j, j+1` of `(ℂ^d)^{⊗(N+1)}`. -/
def Tsite (N : ℕ) (j : Fin N) (q : ℂ) :
    Matrix (Fin (N + 1) → Fin d) (Fin (N + 1) → Fin d) ℂ :=
  embedPair j.castSucc j.succ (kohnoT (d := d) q)

lemma Tsite_lin (q : ℂ) :
    Tsite (d := d) 1 0 q = embedPair (0 : Fin 1).castSucc (0 : Fin 1).succ K0 +
      q • embedPair (0 : Fin 1).castSucc (0 : Fin 1).succ K1 +
      (1 - q ^ 2) • embedPair (0 : Fin 1).castSucc (0 : Fin 1).succ K2 := by
  rw [Tsite, kohnoT_lin, embedPair_add, embedPair_add, embedPair_smul, embedPair_smul]

end Tq

open Matrix Complex Set
open QOU.IwahoriHecke.TensorEmbedGL
open _root_.KZHolonomy QOU.Mass.KohnoAssemblyGL QOU.MathlibExt.Braid
open QOU.Mass.KZTwoStrandHecke (eP eM)

variable {d : ℕ}

/-- **Kohno, Thm 1.2.8, `U_q` clause, type A.** `T_{j,j+1}(q)` commutes with
`Δ^{(n)}(e_i)`, `Δ^{(n)}(f_i)`, `Δ^{(n)}(q^{h_i/2})` on `(ℂ^d)^{⊗(N+1)}`, `e_i = E_{i,i+1}`,
`f_i = E_{i+1,i}`, for every `q = s² ≠ 0`.

Cited result: kohno1987-aif#theorem:1.2.8 -/
def KohnoUqTypeA (d N : ℕ) : Prop :=
  ∀ s : ℂ, s ≠ 0 → ∀ (i : Fin d) (hi : (i : ℕ) + 1 < d) (j : Fin N),
    let T := embedPair (n := N + 1) j.castSucc j.succ (kohnoT (d := d) (s ^ 2))
    let K := cartanK s i hi
    let Ki := cartanK s⁻¹ i hi
    let i1 : Fin d := ⟨i + 1, hi⟩
    Commute T (multiDiag K Ki (Matrix.single i i1 1)) ∧
      Commute T (multiDiag K Ki (Matrix.single i1 i 1)) ∧
      Commute T (siteProd fun _ => K)

/-! ## The conjugacy clause, type A -/

-- The `ℓ^∞` operator norm on the matrices of this file and of its `KohnoThm128/` chain:
-- scoped to the namespace, so the chain modules see it and importers do not.
attribute [scoped instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- `q = e^{−2πiκ}`. -/
noncomputable def qK (κ : ℂ) : ℂ := Complex.exp (-(2 * κ * (Real.pi * I)))

/-- The scalar `e^{2πiκ(1 − 1/d)}`. -/
noncomputable def scal (d : ℕ) (κ : ℂ) : ℂ :=
  Complex.exp (2 * κ * (Real.pi * I) * (1 - 1 / (d : ℂ)))

/-- **Kohno, Thm 1.2.8, conjugacy clause, type A (`𝔤 = sl(d)`, vector representation).**
There are `ε > 0` and `U : ℂ → End((ℂ^d)^{⊗(N+1)})`, analytic and invertible on `|κ| < ε`, with
`U(κ) θ_κ(σ_j) = e^{2πiκ(1−1/d)} T_{j,j+1}(e^{−2πiκ}) U(κ)` for every `j`, where `θ_κ` is the KZ
holonomy representation with the `sl(d)` residues `P_ab − 1/d`.

Cited result: kohno1987-aif#theorem:1.2.8 -/
def KohnoTypeA (d N : ℕ) : Prop :=
  ∃ ε > 0, ∃ U : ℂ → MatN d N, AnalyticOnNhd ℂ U (Metric.ball 0 ε) ∧
    ∀ κ ∈ Metric.ball (0 : ℂ) ε, IsUnit (U κ) ∧ ∀ j : Fin N,
      U κ * ((kzBraidRep (permRepN (R := ℂ) (d := d) (k := N + 1)) κ (1 / (d : ℂ)) (σ j) :
          (MatN d N)ˣ) : MatN d N) =
        (scal d κ • Tsite N j (qK κ)) * U κ

/-- Theorem 1.2.8 in type A, as stated: the conjugacy clause and the `U_q` clause.

Cited result: kohno1987-aif#theorem:1.2.8 -/
def KohnoThm128TypeA (d N : ℕ) : Prop := KohnoTypeA d N ∧ KohnoUqTypeA d N

/-! ## The two-strand case, proved -/

lemma qK_zero : qK 0 = 1 := by simp [qK]

/-- The conjugator `U(κ) = 1 + P'(κ) P` for two strands. -/
noncomputable def U2 (d : ℕ) (κ : ℂ) : MatN d 1 :=
  1 + invol (qK κ) (Tsite (d := d) 1 0 (qK κ)) *
    (permRepN (R := ℂ) (d := d) (k := 2) (adjSwap (0 : Fin 1)))

/-! ## Types B, C, D, over a foundation -/

/-- **Jimbo's vector-representation data for a classical Lie algebra of type B, C or D**
(foundation; Mathlib has no Jimbo R-matrices and no `U_q(𝔤)`):
* `𝔤 = {X : Xᵀ J + J X = 0}` for a non-degenerate form `J` with `Jᵀ = ε J`: `so` (`ε = 1`,
  `dim W ≥ 5`) or `sp` (`ε = −1`, `dim W ≥ 4`), excluding `so(3) ≅ sl₂`, `so(4)` (not simple);
* a basis `X` of `𝔤` and its dual `Y` under `tr(XY)`, so `(ρ⊗ρ)(Ω) = Σ_a X_a ⊗ Y_a`;
* Jimbo's `Ř(x, q) = Σ_{k ≤ 2} x^k R_k(q)` (degree `d = 2`), satisfying the spectral braid
  (Yang–Baxter) relation on `W^{⊗3}`; `T(q) = R_2(q) = lim x^{-2} Ř(x, q)`, with `T(1)` the flip;
* generators `e_i, f_i` of `𝔤` with weights `h_i` (`K_i = diag(s^{h_i})` in `U_q`, `s² = q`).
The statement `KohnoBCD` is relative to any instance. -/
structure JimboVectorData where
  m : ℕ
  J : Matrix (Fin m) (Fin m) ℂ
  J_unit : IsUnit J
  ε : ℂ
  J_sym : Jᵀ = ε • J
  type_cond : (ε = 1 ∧ 5 ≤ m) ∨ (ε = -1 ∧ 4 ≤ m)
  r : ℕ
  X : Fin r → Matrix (Fin m) (Fin m) ℂ
  Y : Fin r → Matrix (Fin m) (Fin m) ℂ
  X_mem : ∀ a, (X a)ᵀ * J + J * X a = 0
  Y_mem : ∀ a, (Y a)ᵀ * J + J * Y a = 0
  X_basis : LinearIndependent ℂ X ∧
    ∀ Z : Matrix (Fin m) (Fin m) ℂ, Zᵀ * J + J * Z = 0 → Z ∈ Submodule.span ℂ (Set.range X)
  dual : ∀ a b, trace (X a * Y b) = if a = b then 1 else 0
  R : Fin 3 → ℂ → Matrix ((Fin m) × (Fin m)) ((Fin m) × (Fin m)) ℂ
  ybe : ∀ x y q : ℂ,
    let Rs := fun z => ∑ k : Fin 3, z ^ (k : ℕ) • R k q
    embedPair (n := 3) 0 1 (Rs x) * embedPair 1 2 (Rs (x * y)) * embedPair 0 1 (Rs y) =
      embedPair 1 2 (Rs y) * embedPair 0 1 (Rs (x * y)) * embedPair 1 2 (Rs x)
  T_one : R 2 1 = Matrix.of fun a b => if a = (b.2, b.1) then 1 else 0
  rk : ℕ
  e : Fin rk → Matrix (Fin m) (Fin m) ℂ
  f : Fin rk → Matrix (Fin m) (Fin m) ℂ
  h : Fin rk → (Fin m) → ℤ
  ef_bracket : ∀ i, e i * f i - f i * e i = Matrix.diagonal fun a => (h i a : ℂ)
  ef_generate : ∀ Z : Matrix (Fin m) (Fin m) ℂ, Zᵀ * J + J * Z = 0 →
    Z ∈ Algebra.adjoin ℂ (Set.range e ∪ Set.range f)


namespace JimboVectorData

variable (D : JimboVectorData)

/-- The Casimir `(ρ⊗ρ)(Ω) = Σ_a X_a ⊗ Y_a` (trace form). -/
noncomputable def casimir : Matrix ((Fin D.m) × (Fin D.m)) ((Fin D.m) × (Fin D.m)) ℂ :=
  ∑ a, Matrix.kroneckerMap (· * ·) (D.X a) (D.Y a)

/-- `T(q)`. -/
def T (q : ℂ) : Matrix ((Fin D.m) × (Fin D.m)) ((Fin D.m) × (Fin D.m)) ℂ := D.R 2 q

end JimboVectorData

/-- The KZ coefficient along the half-turn `γ_j`:
`κ Σ_{a,b} (γ'_a − γ'_b)/(γ_a − γ_b) Ω_{ab}` at time `t`. -/
noncomputable def kzCoeffG (D : JimboVectorData) {N : ℕ} (κ : ℂ) (j : Fin N) (t : ℝ) :
    Matrix (Fin (N + 1) → (Fin D.m)) (Fin (N + 1) → (Fin D.m)) ℂ :=
  ∑ a, ∑ b, if a = b then 0 else
    (κ * (genPath' j t a - genPath' j t b) / (genPath j t a - genPath j t b)) •
      embedPair a b D.casimir

/-- The place permutation of the sites `j, j+1` on `W^{⊗(N+1)}`. -/
def flipSite (D : JimboVectorData) {N : ℕ} (j : Fin N) :
    Matrix (Fin (N + 1) → (Fin D.m)) (Fin (N + 1) → (Fin D.m)) ℂ :=
  Matrix.of fun a b => if b = a ∘ adjSwap j then 1 else 0

/-- **Kohno, Thm 1.2.8, types B, C, D**, relative to the Jimbo data `D`: for every family of
KZ transports `Usol κ j` along the half-turns (`Usol' = ω Usol`, `Usol(0) = 1`), the generator
images `θ_κ(σ_j) = P_{j,j+1} Usol κ j 1` are simultaneously conjugate, by one `U(κ)` analytic and
invertible near `κ = 0`, to `s(κ) T_{j,j+1}(e^{aκ})`, for some constant `a ≠ 0` and an analytic
scalar `s` with `s(0) = 1`; and `T_{j,j+1}(q)` commutes with the multi-diagonal action of the
`U_q(𝔤)` generators. Readings: module docstring.

Cited result: kohno1987-aif#theorem:1.2.8 -/
def KohnoBCD (D : JimboVectorData) (N : ℕ) : Prop :=
  (∀ Usol : ℂ → Fin N → ℝ → Matrix (Fin (N + 1) → (Fin D.m)) (Fin (N + 1) → (Fin D.m)) ℂ,
    (∀ κ j, Usol κ j 0 = 1 ∧
      ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt (Usol κ j) (kzCoeffG D κ j t * Usol κ j t) t) →
    ∃ a : ℂ, a ≠ 0 ∧ ∃ ε > 0, ∃ (s : ℂ → ℂ) (U : ℂ → Matrix (Fin (N + 1) → (Fin D.m))
        (Fin (N + 1) → (Fin D.m)) ℂ),
      AnalyticOnNhd ℂ s (Metric.ball 0 ε) ∧ s 0 = 1 ∧
      AnalyticOnNhd ℂ U (Metric.ball 0 ε) ∧
      ∀ κ ∈ Metric.ball (0 : ℂ) ε, IsUnit (U κ) ∧ ∀ j : Fin N,
        U κ * (flipSite D j * Usol κ j 1) =
          (s κ • embedPair j.castSucc j.succ (D.T (Complex.exp (a * κ)))) * U κ) ∧
  (∀ (q σ : ℂ), σ ^ 2 = q → σ ≠ 0 → ∀ (i : Fin D.rk) (j : Fin N),
    let K := Matrix.diagonal fun x => σ ^ (D.h i x)
    let Ki := Matrix.diagonal fun x => σ⁻¹ ^ (D.h i x)
    let Tj := embedPair (n := N + 1) j.castSucc j.succ (D.T q)
    let site := fun (Z : Matrix (Fin D.m) (Fin D.m) ℂ) (k : Fin (N + 1)) =>
      (Matrix.of fun (a b : Fin (N + 1) → (Fin D.m)) =>
        ∏ l, (if l < k then K else if l = k then Z else Ki) (a l) (b l))
    Commute Tj (∑ k, site (D.e i) k) ∧ Commute Tj (∑ k, site (D.f i) k) ∧
      Commute Tj (Matrix.of fun (a b : Fin (N + 1) → (Fin D.m)) => ∏ l, K (a l) (b l)))

end QOU.Mass.KohnoThm128
