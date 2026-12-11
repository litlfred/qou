/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.MassTheory.BridgeADeligneGauge
import QOU.Core.KohnoAssembly

/-!
# Bridge A over a differential ring: same form, conjugate monodromy

**Algebraic part, moved out of `QOU.Transcendental.MassTheory.BridgeAStokesAlgebraic`**
(per-theorem strangler, `skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old
name and namespace; the transcendental module imports this one and keeps the Lagrangian and KZ
residues over `ℂ` and the comparison with the analytic KZ holonomy. These statements were already
over commutative rings; they move unchanged.

* `NoNewConstants`, `exists_cst_of_der_zero`: over a differential ring with no new constants, a
  horizontal matrix is constant.
* `der_ratio_eq_zero`, `monodromy_conj_of_same_form`, `monodromy_conj_of_eq_form`: two
  fundamental solutions of one connection form have monodromies conjugate by one constant
  invertible matrix.
* `algArnold`, `algArnold_congr`: the algebraic Arnold form with constant residues depends only on
  the off-diagonal residues.
* `lagResid`, `kzResidAlg`, `lagResid_eq_kzResidAlg`, `algArnold_lag_eq_kz`,
  `lagrangian_gauge_to_KZ_algebraic`: the Lagrangian pair residue `α + β·ρ(s_ab)` is the algebraic
  KZ residue `2κ(ρ(s_ab) − c)` at `κ = β/2`, `c = −α/β`, so the two algebraic Arnold forms agree
  and the gauge between them is the identity. Restated from `End((ℂ²)^{⊗(m+1)})`, `α β : ℂ`,
  `β ≠ 0`, to matrices over any commutative ring `K` with `2` and `β` units; `β/2` and `−α/β` are
  `β · Ring.inverse 2` and `−α · Ring.inverse β`.

No `sorry`, no axiom, no empirical input.
-/

set_option linter.unusedSectionVars false

namespace QOU.Mass.BridgeAStokesAlgebraic

open QOU.Mass.BridgeADeligneGauge

/-! ## Same form, conjugate monodromy -/

section General

variable {S : Type*} [CommRing S] {n : Type*} [Fintype n] [DecidableEq n]
variable {ι : Type*} {D : ι → Derivation ℤ S S}
variable {K : Type*} [CommRing K] [Algebra K S]
variable {Γ : Type*} [Monoid Γ] [MulSemiringAction Γ S]

/-- **No new constants**: an element of `S` killed by every derivation comes from `K`. The
defining property of a Picard–Vessiot ring over a field of constants `K`. -/
def NoNewConstants (D : ι → Derivation ℤ S S) (K : Type*) [CommRing K] [Algebra K S] : Prop :=
  ∀ s : S, (∀ j, D j s = 0) → ∃ c : K, algebraMap K S c = s

/-- A matrix over `S` killed entrywise by every `D_j` is a constant matrix. -/
theorem exists_cst_of_der_zero (hconst : NoNewConstants D K) {X : Matrix n n S}
    (hX : ∀ j, X.map (D j) = 0) : ∃ C : Matrix n n K, cst C = X := by
  have h : ∀ i k, ∃ c : K, algebraMap K S c = X i k := fun i k =>
    hconst (X i k) fun j => by simpa using congrFun (congrFun (hX j) i) k
  exact ⟨Matrix.of fun i k => (h i k).choose, by ext i k; exact (h i k).choose_spec⟩

/-- `Φ₂⁻¹ Φ₁` is horizontal for two fundamental solutions of the same form. -/
theorem der_ratio_eq_zero {ω : ι → Matrix n n S}
    (F₁ F₂ : FundamentalSolution (Γ := Γ) (K := K) D ω) (j : ι) :
    (F₂.Φinv * F₁.Φ).map (D j) = 0 := by
  rw [map_mul_der, horiz_inv F₂ j, F₁.horiz j, Matrix.neg_mul, Matrix.mul_assoc,
    neg_add_cancel]

/-- **Same form ⇒ conjugate monodromy.** Two fundamental solutions of one connection form, over
a differential ring with no new constants, have monodromies conjugate by one constant invertible
matrix: `M₂(γ) C = C M₁(γ)` for every `γ`. -/
theorem monodromy_conj_of_same_form
    (hΓK : ∀ (γ : Γ) (c : K), γ • algebraMap K S c = algebraMap K S c)
    (hinj : Function.Injective (algebraMap K S)) (hconst : NoNewConstants D K)
    {ω : ι → Matrix n n S} (F₁ F₂ : FundamentalSolution (Γ := Γ) (K := K) D ω) :
    ∃ C Cinv : Matrix n n K, C * Cinv = 1 ∧ Cinv * C = 1 ∧
      ∀ γ, F₂.M γ * C = C * F₁.M γ := by
  obtain ⟨C, hC⟩ := exists_cst_of_der_zero hconst (der_ratio_eq_zero F₁ F₂)
  obtain ⟨Cinv, hCinv⟩ := exists_cst_of_der_zero hconst (der_ratio_eq_zero F₂ F₁)
  have hmul : ∀ A B : Matrix n n K, (cst (S := S) (A * B)) = cst A * cst B := fun A B =>
    Matrix.map_mul (f := algebraMap K S)
  have hcinj : Function.Injective (cst (S := S) (n := n) (K := K)) := fun A B h => by
    ext i k; exact hinj (congrFun (congrFun h i) k)
  have hone : cst (S := S) (1 : Matrix n n K) = 1 := Matrix.map_one _ (map_zero _) (map_one _)
  refine ⟨C, Cinv, hcinj ?_, hcinj ?_, fun γ => hcinj ?_⟩
  · rw [hmul, hC, hCinv, hone, Matrix.mul_assoc, ← Matrix.mul_assoc F₁.Φ, F₁.mul_inv,
      Matrix.one_mul, F₂.inv_mul]
  · rw [hmul, hC, hCinv, hone, Matrix.mul_assoc, ← Matrix.mul_assoc F₂.Φ, F₂.mul_inv,
      Matrix.one_mul, F₁.inv_mul]
  · -- `cst M₂ · actM(Φ₂⁻¹) = Φ₂⁻¹`, and `actM` fixes constant matrices.
    have hfix : actM γ (cst (S := S) C) = cst C := by ext i k; simp [actM, cst, hΓK]
    have hinv : cst (F₂.M γ) * actM γ F₂.Φinv = F₂.Φinv := by
      have h := congrArg (F₂.Φinv * ·) (deck_inv F₂ γ)
      simp only [Matrix.mul_one, ← Matrix.mul_assoc, F₂.inv_mul, Matrix.one_mul] at h
      exact h
    rw [hmul, hmul, hC]
    calc cst (F₂.M γ) * (F₂.Φinv * F₁.Φ)
        = cst (F₂.M γ) * actM γ (F₂.Φinv * F₁.Φ) := by rw [← hC, hfix]
      _ = cst (F₂.M γ) * actM γ F₂.Φinv * actM γ F₁.Φ := by rw [actM_mul, Matrix.mul_assoc]
      _ = F₂.Φinv * F₁.Φ * cst (F₁.M γ) := by rw [hinv, F₁.deck γ, Matrix.mul_assoc]

/-- `monodromy_conj_of_same_form` for two forms proved equal. -/
theorem monodromy_conj_of_eq_form
    (hΓK : ∀ (γ : Γ) (c : K), γ • algebraMap K S c = algebraMap K S c)
    (hinj : Function.Injective (algebraMap K S)) (hconst : NoNewConstants D K)
    {ω₁ ω₂ : ι → Matrix n n S} (hω : ω₁ = ω₂)
    (F₁ : FundamentalSolution (Γ := Γ) (K := K) D ω₁)
    (F₂ : FundamentalSolution (Γ := Γ) (K := K) D ω₂) :
    ∃ C Cinv : Matrix n n K, C * Cinv = 1 ∧ Cinv * C = 1 ∧
      ∀ γ, F₂.M γ * C = C * F₁.M γ := by
  subst hω
  exact monodromy_conj_of_same_form hΓK hinj hconst F₁ F₂

end General

/-! ## The algebraic `n`-body form is the algebraic KZ form -/

section Forms

variable {S : Type*} [CommRing S] {N : ℕ} {n : Type*} [Fintype n] [DecidableEq n]
variable {K : Type*} [CommRing K] [Algebra K S]

/-- P2, algebraically: the Arnold form with constant residues `M`,
`ω_M(j) = Σ_{b ≠ j} w_jb · M_jb`, where `w_jb ∈ S` stands for `(z_j − z_b)⁻¹`. -/
def algArnold (w : Fin N → Fin N → S) (M : Fin N → Fin N → Matrix n n K) (j : Fin N) :
    Matrix n n S :=
  ∑ b ∈ Finset.univ.erase j, w j b • cst (M j b)

/-- The Arnold form depends only on the off-diagonal residues. -/
theorem algArnold_congr (w : Fin N → Fin N → S) {M M' : Fin N → Fin N → Matrix n n K}
    (h : ∀ a b, a ≠ b → M a b = M' a b) : algArnold w M = algArnold w M' := by
  funext j
  refine Finset.sum_congr rfl fun b hb => ?_
  rw [h j b (Finset.ne_of_mem_erase hb).symm]

end Forms

/-! ## The Lagrangian residue is the KZ residue -/

section Lagrangian

open QOU.Mass.KohnoAssembly

variable {m : ℕ} {K : Type*} [CommRing K]

/-- P3: the Lagrangian pair residue `α + β·ρ(s_ab)` on `V^{⊗(m+1)}`, `V = K²`. -/
def lagResid (α β : K) (a b : Fin (m + 1)) :
    Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) K :=
  α • (1 : Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) K) + β • permRep (Equiv.swap a b)

/-- The algebraic KZ residue `2κ (ρ(s_ab) − c)`: `∂_j` of `κ Σ_{a,b} log(z_a − z_b)(ρ(s_ab) − c)`. -/
def kzResidAlg (κ c : K) (a b : Fin (m + 1)) :
    Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) K :=
  (2 * κ) • (permRep (Equiv.swap a b) -
    c • (1 : Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) K))

/-- The Lagrangian residue is the KZ residue at `κ = β/2`, `c = −α/β`, over a commutative ring in
which `2` and `β` are units. -/
theorem lagResid_eq_kzResidAlg {α β : K} (h2 : IsUnit (2 : K)) (hβ : IsUnit β)
    (a b : Fin (m + 1)) :
    lagResid (m := m) α β a b =
      kzResidAlg (β * Ring.inverse 2) (-α * Ring.inverse β) a b := by
  have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  have eβ : β * Ring.inverse β = 1 := Ring.mul_inverse_cancel _ hβ
  unfold lagResid kzResidAlg
  have c1 : -(2 * (β * Ring.inverse 2) * (-α * Ring.inverse β)) = α := by
    linear_combination (α * β * Ring.inverse β) * e2 + α * eβ
  have c2 : 2 * (β * Ring.inverse 2) = β := by linear_combination β * e2
  rw [smul_sub, smul_smul, sub_eq_add_neg, ← neg_smul, c1, c2]
  exact add_comm _ _

variable {S : Type*} [CommRing S] [Algebra K S]

/-- **The algebraic `n`-body form of `𝒟_∇` is the algebraic KZ form** (P2 + P3, `2`, `β` units). -/
theorem algArnold_lag_eq_kz {α β : K} (h2 : IsUnit (2 : K)) (hβ : IsUnit β)
    (w : Fin (m + 1) → Fin (m + 1) → S) :
    algArnold w (lagResid (m := m) α β) =
      algArnold w (kzResidAlg (β * Ring.inverse 2) (-α * Ring.inverse β)) :=
  algArnold_congr w fun a b _ => lagResid_eq_kzResidAlg h2 hβ a b

/-- **The algebraic gauge from the Lagrangian form to KZ is the identity.** Once P2 and P3 are
read in the differential ring, the two forms coincide (`algArnold_lag_eq_kz`), so `g = 1`
satisfies `∂_j g = ω_L j · g − g · ω_KZ j`. No monodromy input and no Deligne full faithfulness
are used. -/
theorem lagrangian_gauge_to_KZ_algebraic {D : Fin (m + 1) → Derivation ℤ S S} {α β : K}
    (h2 : IsUnit (2 : K)) (hβ : IsUnit β) (R : Type*) [CommRing R] [Algebra R S]
    (w : Fin (m + 1) → Fin (m + 1) → S) :
    ∃ g gInv : Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) R,
      g * gInv = 1 ∧ gInv * g = 1 ∧
      ∀ j, (g.map (algebraMap R S)).map (D j)
        = algArnold w (lagResid α β) j * g.map (algebraMap R S)
          - g.map (algebraMap R S) *
            algArnold w (kzResidAlg (β * Ring.inverse 2) (-α * Ring.inverse β)) j := by
  refine ⟨1, 1, Matrix.mul_one 1, Matrix.mul_one 1, fun j => ?_⟩
  rw [Matrix.map_one _ (map_zero _) (map_one _), map_one_der, Matrix.mul_one, Matrix.one_mul,
    algArnold_lag_eq_kz h2 hβ w, sub_self]

end Lagrangian

end QOU.Mass.BridgeAStokesAlgebraic
