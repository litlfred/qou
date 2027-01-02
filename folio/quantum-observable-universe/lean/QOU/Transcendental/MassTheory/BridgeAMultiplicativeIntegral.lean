import QOU.Transcendental.MassTheory.KohnoWeightedClass
import QOU.Transcendental.LiftingDescent.AnalyticChenKZODE

/-!
# Bridge A: the weighted R-matrix trace is a limit of multiplicative integrals of KZ

Bridge A of the mass pipeline asks that the mass trace of a braid be the trace of a
**multiplicative (path-ordered, Chen) integral** of a flat connection along the braid. Two pieces
were on `main` and had not been joined:

* `QOU.Transcendental.LiftingDescent.AnalyticChenKZODE.tendsto_eulerOrderedProd_isFundSol`: for a
  continuous coefficient `X` on `[0,1]` in a complete normed algebra, the `N`-step time-ordered
  product `∏_{k=1}^{N} (1 + ∫_{(k-1)/N}^{k/N} X)` converges to the fundamental solution `U(1)` of
  `U' = X U`, `U(0) = 1` (Grönwall bound `O(1/N)`).
* `KZHolonomy.kzBraidRep`: the KZ holonomy representation, whose generator `σ_j` is
  `ρ(s_j) · T_j` with `T_j` the fundamental solution of the KZ transport equation along the
  half-turn `γ_j`; and `QOU.Mass.KohnoWeighted.siteWeight_trace_kz_eq_jimbo`, the site-weighted
  trace of the Hecke-factored KZ holonomy equals that of Jimbo's R-matrix action
  (the `n`-strand Drinfeld–Kohno comparison for `V = ℂ²`, every `n`, `q` not a root of unity;
  `QOU.Mass.KohnoAssembly.kz_conj_jimbo_complex`).

This file joins them.

## Results (sorry-free)

* `tendsto_eulerGen` — the generator `σ_j` of the KZ holonomy is the limit of
  `ρ(s_j) · ∏_{k=1}^{N} (1 + ∫_{(k-1)/N}^{k/N} X_j)`, `X_j(t) = ω_KZ(γ_j(t))(γ_j'(t))`.
* `tendsto_multInt` — for every signed braid word `ℓ`, the ordered product of those letter
  integrals (inverse letters inverted) converges to `kzBraidRep(β_ℓ)`. Every braid is such a
  word (`exists_list_eq` below), so this is the KZ holonomy of every braid, as a multiplicative
  integral.
* `tendsto_trace_multInt` — the same for `Tr(D · ⋯)`, any matrix `D`, when `A` is a matrix
  algebra.
* `tendsto_siteWeight_trace` — **Bridge A for `𝔤𝔩₂` fundamental.** For `q = e^{2πiκ}` not a root
  of unity, every site weight `w` and every signed word `ℓ`,
  `Tr(K^{⊗(m+1)} · Ř(x_ℓ)) = lim_N Tr(K^{⊗(m+1)} · ∏_{letters} (s · ρ(s_j) · E_N(j))^{±1})`,
  where `Ř(x_ℓ)` is Jimbo's R-matrix action on the Hecke word `x_ℓ` of `ℓ`, `s = e^{2πiκc}` the
  per-crossing scalar and `E_N(j)` the `N`-step multiplicative integral of the KZ connection along
  `γ_j`. The left side is algebraic (Laurent polynomials in `q` evaluated at `q`); the right side
  is the path-ordered integral.
* `heckeWord_eq` — the Hecke word `x_ℓ` is `skeinCoxAEquiv.symm (heckeRep β_ℓ)`, `β_ℓ` the Artin
  braid of `ℓ` (`artinWord`).
* `tendsto_massClass` — **Bridge A, braid-class form.** `massClass` of the class of `β_ℓ` is the
  limit of the normalised multiplicative-integral trace
  `strand^{m+1} · writhe^{wr(β_ℓ)} · (w_i^{m+1} · Tr(K^{⊗(m+1)} · ∏ (s · ρ(s_j) · E_N(j))^{±1}))`;
  `exists_tendsto_massClass` gives it for every braid `β : BraidGroupN m`.

## What this does not give

* It is the analytic (transcendental) form of Bridge A, so it lives under `QOU/Transcendental/`.
  The purely algebraic `h`-adic form over `TruncQ N = ℚ[X]/(X^N)` (`0` `ℝ`/`ℂ`, `0` ODEs, all `N`
  and all `m` strands, unconditionally instantiated at `N ≤ 5` via `ExplicitLevelFive`) is proved
  in `QOU.BraidsAndKnots.HAdicDrinfeld.Sl2HeckeAndMassTrace` (`hadic_braidTrace_eq_kz_and_hol`,
  `hadic_braidTrace_eq_kz_and_hol_level_le_five`; bean `qou-5ufw`).
* It says nothing about the corpus's own (Lagrangian) connection: that it is KZ is Bridge A2
  (beans `qou-d0qq`; the `FundamentalSolution` packaging does not pin the monodromy,
  `BridgeADeligneTrivialCover`).

-- Ref: [kohno1987] Kohno, Ann. Inst. Fourier 37 (1987), Thm 1.2.8 and Rem 1.3.14
-- Ref: [chen1977] K.-T. Chen, iterated path integrals (the ordered product is the Chen series)
-/

set_option autoImplicit false

noncomputable section

namespace QOU.Mass.BridgeAMultiplicativeIntegral

open Filter Topology Set
open _root_.KZHolonomy QOU.MathlibExt.Braid
open QOU.Torsion.ChenMultiplicativeIntegralBridge
open QOU.Transcendental.LiftingDescent.AnalyticChenKZODE

/-! ## The KZ holonomy as a multiplicative integral, any complete normed algebra -/

section General

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  [NormOneClass A]
variable (ρ : Equiv.Perm (Fin (m + 1)) →* A) (κ c : ℂ)

/-- The coefficient of the KZ transport equation along the half-turn `γ_j`. -/
def genCoeff (j : Fin m) (t : ℝ) : A := kzForm ρ κ c (genPath j t) (genPath' j t)

/-- The `N`-step multiplicative integral of the KZ connection along `γ_j`, times `ρ(s_j)`. -/
def eulerGen (N : ℕ) (j : Fin m) : A := ρ (adjSwap j) * eulerOrderedProd (genCoeff ρ κ c j) N

/-- The transport `T_j` is the limit of the multiplicative integrals along `γ_j`. -/
theorem tendsto_eulerOrderedProd_genFund (j : Fin m) :
    Tendsto (fun N => eulerOrderedProd (genCoeff ρ κ c j) N) atTop
      (𝓝 (genFund ρ κ c j 1)) :=
  tendsto_eulerOrderedProd_isFundSol (continuousOn_genCoeff ρ κ c j) (genFund_spec ρ κ c j)

/-- **The KZ braid generator is a multiplicative integral.** -/
theorem tendsto_eulerGen (j : Fin m) :
    Tendsto (fun N => eulerGen ρ κ c N j) atTop (𝓝 (kzBraidRep ρ κ c (σ j) : A)) := by
  rw [kzBraidRep_σ]
  exact tendsto_const_nhds.mul (tendsto_eulerOrderedProd_genFund ρ κ c j)

/-- A letter of a signed braid word: `(j, true)` is `σ_j`, `(j, false)` is `σ_j⁻¹`. -/
def letter (p : Fin m × Bool) : BraidGroup m := if p.2 then σ p.1 else (σ p.1)⁻¹

/-- The braid of a signed word. -/
def wordBraid (ℓ : List (Fin m × Bool)) : BraidGroup m := (ℓ.map letter).prod

/-- Every braid is the braid of a signed word. -/
theorem exists_list_eq (β : BraidGroup m) : ∃ ℓ : List (Fin m × Bool), wordBraid ℓ = β := by
  have hcl : β ∈ Subgroup.closure (Set.range (σ (n := m))) := by
    rw [show Subgroup.closure (Set.range (σ (n := m))) = ⊤ from PresentedGroup.closure_range_of _]
    exact Subgroup.mem_top β
  induction hcl using Subgroup.closure_induction with
  | mem x hx =>
      obtain ⟨j, rfl⟩ := hx
      exact ⟨[(j, true)], by simp [wordBraid, letter]⟩
  | one => exact ⟨[], by simp [wordBraid]⟩
  | mul x y _ _ hx hy =>
      obtain ⟨ℓ₁, rfl⟩ := hx
      obtain ⟨ℓ₂, rfl⟩ := hy
      exact ⟨ℓ₁ ++ ℓ₂, by simp [wordBraid]⟩
  | inv x _ hx =>
      obtain ⟨ℓ, rfl⟩ := hx
      refine ⟨(ℓ.map fun p => (p.1, !p.2)).reverse, ?_⟩
      simp only [wordBraid, List.map_reverse, List.map_map, List.prod_inv_reverse]
      congr 2
      refine List.map_congr_left fun p _ => ?_
      rcases p with ⟨j, _ | _⟩ <;> simp [letter]

/-- The letter integral: `eulerGen` for `σ_j`, its inverse for `σ_j⁻¹`. -/
def eulerLetter (N : ℕ) (p : Fin m × Bool) : A :=
  if p.2 then eulerGen ρ κ c N p.1 else Ring.inverse (eulerGen ρ κ c N p.1)

/-- The multiplicative integral of the KZ connection along a signed braid word. -/
def multInt (N : ℕ) (ℓ : List (Fin m × Bool)) : A := (ℓ.map (eulerLetter ρ κ c N)).prod

theorem tendsto_eulerLetter (p : Fin m × Bool) :
    Tendsto (fun N => eulerLetter ρ κ c N p) atTop (𝓝 (kzBraidRep ρ κ c (letter p) : A)) := by
  rcases p with ⟨j, _ | _⟩
  · simp only [eulerLetter, letter, Bool.false_eq_true, ↓reduceIte, map_inv]
    rw [← Ring.inverse_unit]
    exact (NormedRing.inverse_continuousAt (kzBraidRep ρ κ c (σ j))).tendsto.comp
      (tendsto_eulerGen ρ κ c j)
  · simpa only [eulerLetter, letter, ↓reduceIte] using tendsto_eulerGen ρ κ c j

/-- **The KZ holonomy of every braid word is the multiplicative integral along the word.** -/
theorem tendsto_multInt (ℓ : List (Fin m × Bool)) :
    Tendsto (fun N => multInt ρ κ c N ℓ) atTop (𝓝 (kzBraidRep ρ κ c (wordBraid ℓ) : A)) := by
  induction ℓ with
  | nil => simp [multInt, wordBraid]
  | cons p ℓ ih =>
      simp only [multInt, wordBraid, List.map_cons, List.prod_cons, map_mul, Units.val_mul]
      exact (tendsto_eulerLetter ρ κ c p).mul ih

end General

/-! ## Traces in a matrix algebra -/

section Matrix

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable {m : ℕ} {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
variable (ρ : Equiv.Perm (Fin (m + 1)) →* Matrix ι ι ℂ) (κ c : ℂ)

omit [DecidableEq ι] [Nonempty ι] in
theorem continuous_trace_mul (D : Matrix ι ι ℂ) :
    Continuous (fun X : Matrix ι ι ℂ => (D * X).trace) :=
  ((Matrix.traceLinearMap ι ℂ ℂ).comp (LinearMap.mulLeft ℂ D)).continuous_of_finiteDimensional

/-- **Weighted traces of the KZ holonomy are limits of weighted traces of multiplicative
integrals.** -/
theorem tendsto_trace_multInt (D : Matrix ι ι ℂ) (ℓ : List (Fin m × Bool)) :
    Tendsto (fun N => (D * multInt ρ κ c N ℓ).trace) atTop
      (𝓝 ((D * (kzBraidRep ρ κ c (wordBraid ℓ) : Matrix ι ι ℂ)).trace)) :=
  ((continuous_trace_mul D).tendsto _).comp (tendsto_multInt ρ κ c ℓ)

end Matrix

/-! ## Bridge A for `𝔤𝔩₂` fundamental: the weighted R-matrix trace as a multiplicative integral -/

section Jimbo

open QOU.Mass.KohnoAssembly QOU.SchurWeyl Complex

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable {m : ℕ} (c κ : ℂ)

/-- The permutation representation of `S_{m+1}` on `V^{⊗(m+1)}`, `V = ℂ²`. -/
abbrev perm2 (m : ℕ) :
    Equiv.Perm (Fin (m + 1)) →* Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ :=
  permRep (R := ℂ) (k := m + 1)

/-- The per-crossing scalar `s = e^{2πiκc}` of the Hecke factorisation of KZ. -/
def sKZ : ℂ := Complex.exp (2 * κ * (Real.pi * I) * c)

/-- A letter of a signed word in `H_{m+1}(q)`: `σ_j`, or `σ_j⁻¹ = σ_j − (q − q⁻¹)`. -/
def heckeLetter (p : Fin m × Bool) : Hecke ℂ (qC κ) (qC κ)⁻¹ m :=
  if p.2 then Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m p.1
  else Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m p.1 - (qC κ - (qC κ)⁻¹) • 1

/-- The Hecke word of a signed word. -/
def heckeWord (ℓ : List (Fin m × Bool)) : Hecke ℂ (qC κ) (qC κ)⁻¹ m :=
  (ℓ.map (heckeLetter κ)).prod

/-- The scaled letter integral `(s · ρ(s_j) · E_N(j))^{±1}` on `V^{⊗(m+1)}`, `V = ℂ²`. -/
def scaledLetter (N : ℕ) (p : Fin m × Bool) :
    Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ :=
  if p.2 then sKZ c κ • eulerGen (perm2 m) κ c N p.1
  else Ring.inverse (sKZ c κ • eulerGen (perm2 m) κ c N p.1)

/-- The multiplicative integral of the Hecke-normalised KZ connection along a signed word. -/
def scaledMultInt (N : ℕ) (ℓ : List (Fin m × Bool)) :
    Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ :=
  (ℓ.map (scaledLetter c κ N)).prod

theorem σ_mul_σinv (j : Fin m) :
    Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j * (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j - (qC κ - (qC κ)⁻¹) • 1)
      = 1 := by
  rw [mul_sub, Hecke.σ_quadratic_qou ℂ _ _ m (mul_inv_cancel₀ (qC_ne_zero κ)), mul_smul_comm,
    mul_one]
  abel

theorem σinv_mul_σ (j : Fin m) :
    (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j - (qC κ - (qC κ)⁻¹) • 1) * Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j
      = 1 := by
  rw [sub_mul, Hecke.σ_quadratic_qou ℂ _ _ m (mul_inv_cancel₀ (qC_ne_zero κ)), smul_mul_assoc,
    one_mul]
  abel

/-- The image under `kzHeckeC` of `σ_j`, as a unit. -/
def kzUnit (j : Fin m) : (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ where
  val := kzHeckeC m c κ (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j)
  inv := kzHeckeC m c κ (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j - (qC κ - (qC κ)⁻¹) • 1)
  val_inv := by rw [← map_mul, σ_mul_σinv, map_one]
  inv_val := by rw [← map_mul, σinv_mul_σ, map_one]

theorem kzUnit_val (j : Fin m) :
    (kzUnit c κ j : Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ) =
      sKZ c κ • ((kzBraidRep (perm2 m) κ c (σ j) : (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ) :
        Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ) :=
  kzHeckeC_σ c κ j

theorem tendsto_scaledLetter (p : Fin m × Bool) :
    Tendsto (fun N => scaledLetter c κ N p) atTop (𝓝 (kzHeckeC m c κ (heckeLetter κ p))) := by
  rcases p with ⟨j, _ | _⟩
  · have hinv : kzHeckeC m c κ (heckeLetter κ (j, false)) = Ring.inverse (kzUnit c κ j : Matrix _ _ ℂ) := by
      rw [Ring.inverse_unit]; rfl
    rw [hinv]
    have h := ((tendsto_eulerGen (perm2 m) κ c j).const_smul (sKZ c κ))
    rw [← kzUnit_val] at h
    exact (NormedRing.inverse_continuousAt (kzUnit c κ j)).tendsto.comp h
  · have h := ((tendsto_eulerGen (perm2 m) κ c j).const_smul (sKZ c κ))
    rw [← kzUnit_val] at h
    simp only [scaledLetter, heckeLetter, ↓reduceIte]; exact h

theorem tendsto_scaledMultInt (ℓ : List (Fin m × Bool)) :
    Tendsto (fun N => scaledMultInt c κ N ℓ) atTop (𝓝 (kzHeckeC m c κ (heckeWord κ ℓ))) := by
  induction ℓ with
  | nil => simp [scaledMultInt, heckeWord]
  | cons p ℓ ih =>
      simp only [scaledMultInt, heckeWord, List.map_cons, List.prod_cons, map_mul]
      exact (tendsto_scaledLetter c κ p).mul ih

/-- **Bridge A, `𝔤𝔩₂` fundamental, every number of strands.** For `q = e^{2πiκ}` not a root of
unity, every site weight `w` and every signed braid word `ℓ`, the site-weighted trace of Jimbo's
R-matrix action on the Hecke word of `ℓ` is the limit of the site-weighted traces of the
`N`-step multiplicative integrals of the (Hecke-normalised) KZ connection along `ℓ`. -/
theorem tendsto_siteWeight_trace (hκ : GenericParameter.NotRootOfUnity (qC κ))
    (w : Fin 2 → ℂ) (ℓ : List (Fin m × Bool)) :
    Tendsto (fun N => (QOU.IwahoriHecke.QuantumTrace.siteWeight w * scaledMultInt c κ N ℓ).trace)
      atTop (𝓝 ((QOU.IwahoriHecke.QuantumTrace.siteWeight w *
        jimboRep (qC κ) (qC_ne_zero κ) m (heckeWord κ ℓ)).trace)) := by
  have h := QOU.Mass.KohnoWeighted.siteWeight_trace_kz_eq_jimbo c κ hκ w (heckeWord κ ℓ)
  simp only [QOU.Mass.KohnoWeighted.kzEnd, QOU.Mass.KohnoWeighted.jimboEnd, AlgHom.comp_apply,
    AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe] at h
  erw [QOU.Mass.KohnoWeighted.trace_toEnd_mul, QOU.Mass.KohnoWeighted.trace_toEnd_mul] at h
  rw [← h]
  exact ((continuous_trace_mul _).tendsto _).comp (tendsto_scaledMultInt c κ ℓ)

end Jimbo

/-! ## The braid-class mass as a limit of multiplicative integrals -/

section MassClass

open QOU.Mass.KohnoAssembly QOU.SchurWeyl Complex
open QOU.IwahoriHecke.BraidGroup QOU.IwahoriHecke.Balanced QOU.IwahoriHecke.TensorEmbed
open QOU.IwahoriHecke.JonesNormalisation QOU.Torsion.MassTraceMarkovClass

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable {m : ℕ} (c κ : ℂ)

/-- A letter of a signed word in the Artin group `BraidGroupN m = Art(coxA m)`. -/
def artinLetter (p : Fin m × Bool) : BraidGroupN m :=
  if p.2 then braidGen (coxA m) p.1 else (braidGen (coxA m) p.1)⁻¹

/-- The Artin braid of a signed word. -/
def artinWord (ℓ : List (Fin m × Bool)) : BraidGroupN m := (ℓ.map artinLetter).prod

/-- Every braid in `BraidGroupN m` is the braid of a signed word. -/
theorem exists_artinWord (β : BraidGroupN m) : ∃ ℓ : List (Fin m × Bool), artinWord ℓ = β := by
  have hcl : β ∈ Subgroup.closure (Set.range (braidGen (coxA m))) := by
    rw [show Subgroup.closure (Set.range (braidGen (coxA m))) = ⊤ from
      PresentedGroup.closure_range_of _]
    exact Subgroup.mem_top β
  induction hcl using Subgroup.closure_induction with
  | mem x hx =>
      obtain ⟨j, rfl⟩ := hx
      exact ⟨[(j, true)], by simp [artinWord, artinLetter]⟩
  | one => exact ⟨[], by simp [artinWord]⟩
  | mul x y _ _ hx hy =>
      obtain ⟨ℓ₁, rfl⟩ := hx
      obtain ⟨ℓ₂, rfl⟩ := hy
      exact ⟨ℓ₁ ++ ℓ₂, by simp [artinWord]⟩
  | inv x _ hx =>
      obtain ⟨ℓ, rfl⟩ := hx
      refine ⟨(ℓ.map fun p => (p.1, !p.2)).reverse, ?_⟩
      simp only [artinWord, List.map_reverse, List.map_map, List.prod_inv_reverse]
      congr 2
      refine List.map_congr_left fun p _ => ?_
      rcases p with ⟨j, _ | _⟩ <;> simp [artinLetter]

/-- The Hecke image of a signed Artin word, read through `skeinCoxAEquiv`, is the Hecke word. -/
theorem skeinCoxAEquiv_heckeWord (ℓ : List (Fin m × Bool)) :
    JimboActionKernel.skeinCoxAEquiv (qC κ) (qC_ne_zero κ) m (heckeWord κ ℓ) =
      ((heckeRep (coxA m) (mul_inv_cancel₀ (qC_ne_zero κ)) coxA_symm (artinWord ℓ) :
        (BalancedHecke (coxA m) (qC κ))ˣ) : BalancedHecke (coxA m) (qC κ)) := by
  induction ℓ with
  | nil => simp [heckeWord, artinWord]
  | cons p ℓ ih =>
      simp only [heckeWord, artinWord, List.map_cons, List.prod_cons, map_mul,
        Units.val_mul] at ih ⊢
      rw [ih]
      congr 1
      rcases p with ⟨j, _ | _⟩
      · simp only [heckeLetter, artinLetter, Bool.false_eq_true, ↓reduceIte, map_sub, map_smul,
          map_one, JimboActionKernel.skeinCoxAEquiv_σ, map_inv]
        have hS : sigma (coxA m) (qC κ) (qC κ)⁻¹ j *
            ((((heckeRep (coxA m) (mul_inv_cancel₀ (qC_ne_zero κ)) coxA_symm
              (braidGen (coxA m) j))⁻¹ : (BalancedHecke (coxA m) (qC κ))ˣ)) :
              BalancedHecke (coxA m) (qC κ)) = 1 := by
          rw [← heckeRep_braidGen_val (coxA m) (mul_inv_cancel₀ (qC_ne_zero κ)) coxA_symm j,
            ← Units.val_mul, mul_inv_cancel, Units.val_one]
        have h := sigma_sub_inv (M := coxA m) (mul_inv_cancel₀ (qC_ne_zero κ)) j hS
        rw [Algebra.algebraMap_eq_smul_one] at h
        rw [← h]
        abel
      · simp only [heckeLetter, artinLetter, ↓reduceIte, JimboActionKernel.skeinCoxAEquiv_σ,
          heckeRep_braidGen_val]

theorem heckeWord_eq (ℓ : List (Fin m × Bool)) :
    heckeWord κ ℓ = (JimboActionKernel.skeinCoxAEquiv (qC κ) (qC_ne_zero κ) m).symm
      ((heckeRep (coxA m) (mul_inv_cancel₀ (qC_ne_zero κ)) coxA_symm (artinWord ℓ) :
        (BalancedHecke (coxA m) (qC κ))ˣ) : BalancedHecke (coxA m) (qC κ)) := by
  rw [← skeinCoxAEquiv_heckeWord, AlgEquiv.symm_apply_apply]

/-- **Bridge A on braid classes (`𝔤𝔩₂` fundamental, every number of strands).** For
`q = e^{2πiκ}` not a root of unity and the Jones weights `w = (1, q²)`, the mass of the class of
the braid of a signed word `ℓ` is the limit of the framing-corrected site-weighted traces of the
`N`-step multiplicative integrals of the Hecke-normalised KZ connection along `ℓ`. -/
theorem tendsto_massClass (hκ : GenericParameter.NotRootOfUnity (qC κ))
    (w : Fin 2 → ℂ) (wi : ℂ) (hw : (1 + qC κ ^ 2) * wi = 1) (h0 : w 0 = 1)
    (h1 : w 1 = qC κ ^ 2) (ℓ : List (Fin m × Bool)) :
    Tendsto (fun N =>
        ((strandFactor (qC κ) (qC κ)⁻¹ wi (mul_inv_cancel₀ (qC_ne_zero κ)) hw ^ (m + 1) : ℂˣ) : ℂ)
        * ((writheFactor (qC κ) (qC κ)⁻¹ (mul_inv_cancel₀ (qC_ne_zero κ))
            ^ braidWritheZ (artinWord ℓ) : ℂˣ) : ℂ)
        * (wi ^ (m + 1) * (QOU.IwahoriHecke.QuantumTrace.siteWeight w *
            scaledMultInt c κ N ℓ).trace))
      atTop
      (𝓝 (massClass (qC κ) (qC κ)⁻¹ wi (mul_inv_cancel₀ (qC_ne_zero κ)) w hw h0 h1
        (QOU.MathlibExt.MarkovMoves.classOf artinTower ⟨m, artinWord ℓ⟩))) := by
  rw [QOU.Mass.KohnoWeightedClass.massClass_kz c κ hκ w wi hw h0 h1, ← heckeWord_eq]
  simp only [QOU.Mass.KohnoWeighted.kzEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe,
    AlgHom.coe_coe]
  erw [QOU.Mass.KohnoWeighted.trace_toEnd_mul]
  refine tendsto_const_nhds.mul (tendsto_const_nhds.mul ?_)
  exact ((continuous_trace_mul _).tendsto _).comp (tendsto_scaledMultInt c κ ℓ)

/-- Every braid on `m + 1` strands is covered: its class mass is such a limit along some signed
word representing it. -/
theorem exists_tendsto_massClass (hκ : GenericParameter.NotRootOfUnity (qC κ))
    (w : Fin 2 → ℂ) (wi : ℂ) (hw : (1 + qC κ ^ 2) * wi = 1) (h0 : w 0 = 1)
    (h1 : w 1 = qC κ ^ 2) (β : BraidGroupN m) :
    ∃ ℓ : List (Fin m × Bool), artinWord ℓ = β ∧ Tendsto (fun N =>
        ((strandFactor (qC κ) (qC κ)⁻¹ wi (mul_inv_cancel₀ (qC_ne_zero κ)) hw ^ (m + 1) : ℂˣ) : ℂ)
        * ((writheFactor (qC κ) (qC κ)⁻¹ (mul_inv_cancel₀ (qC_ne_zero κ))
            ^ braidWritheZ β : ℂˣ) : ℂ)
        * (wi ^ (m + 1) * (QOU.IwahoriHecke.QuantumTrace.siteWeight w *
            scaledMultInt c κ N ℓ).trace))
      atTop
      (𝓝 (massClass (qC κ) (qC κ)⁻¹ wi (mul_inv_cancel₀ (qC_ne_zero κ)) w hw h0 h1
        (QOU.MathlibExt.MarkovMoves.classOf artinTower ⟨m, β⟩))) := by
  obtain ⟨ℓ, rfl⟩ := exists_artinWord β
  exact ⟨ℓ, rfl, tendsto_massClass c κ hκ w wi hw h0 h1 ℓ⟩

end MassClass

end QOU.Mass.BridgeAMultiplicativeIntegral
