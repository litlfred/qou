import QOU.MassTheory.BridgeAAetherInstance
import QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm

/-!
# The nucleon weight-space braid matrices are the aether tower's monodromy, read in a TL fibre

Scratch (A5, option (b) of the Bridge A scout, 2026-12-18). Not in the repo.

`NucleonWeightSpaceTraces` writes the level-2 Jimbo braiding on the `(2,1)` and `(1,2)` weight
spaces of `(C²)^{⊗3}` as 3×3 matrices `A₁, A₂` and `B₁, B₂` (inverses `A₁Inv, …` in
`NucleonWeightSpaceTwoTerm`). `BridgeAAetherInstance` builds the aether tower
`TL_∞ = colim TL_{n+1}(q + q⁻¹)`, with the stable braid group acting by
`monodromyInf : B_∞ →* TL_∞ˣ`, `σᵢ ↦ gᵢ = q − eᵢ`.

Here:
* `ePfam`, `eNfam`: `eᵢ ↦ q − Aᵢ` and `eᵢ ↦ q − Bᵢ` satisfy the Temperley–Lieb relations at
  loop value `q + q⁻¹` (no `q ↦ −q` is needed: the Jimbo `Ř` already has eigenvalues `q, −q⁻¹`).
* `rhoP`, `rhoN : TL₃(q + q⁻¹) →ₐ[K] Mat₃(K)`: the two TL fibre representations.
* `rhoP_heckeGen`, `rhoN_heckeGen`, and the inverse versions: the aether's `gᵢ`, `gᵢ⁻¹` go to
  the nucleon's `Aᵢ`, `Aᵢ⁻¹` (resp. `Bᵢ`, `Bᵢ⁻¹`) **on the nose**.
* `nucleon_on_aether`: for every signed braid word `w` in `σ₀, σ₁`, there is one `x ∈ TL₃`
  with `lv 2 x = monodromyInf (w)` in `TL_∞`, `ρ_p x = w(A)` and `ρ_n x = w(B)`.
* `borromean_on_aether`: the case `w = (σ₀σ₁⁻¹)³`: `x` maps to `borromeanV3A`, `borromeanV3B`.

Scope: the matrices are read through level 2 of the tower (`TL₃`). `TL_∞` itself has no
3×3 representation extending these, and `lv 2` is not claimed injective, so the statement is
"one element of `TL₃` whose image in the aether is the monodromy and whose image in the fibre
is the Jimbo matrix" — the honest form of "`Aᵢ = ρ(monodromyInf σᵢ)`".

Ring-first: `K` a commutative ring, `q : Kˣ`; the nucleon files' `Ring.inverse q` is `↑q⁻¹`
(`Ring.inverse_unit`). No measured value.
-/

noncomputable section

namespace QOU.MassTheory.NucleonAetherLink

open Matrix
open QOU.MathlibExt.TemperleyLieb QOU.MassTheory.BridgeAP1FromAether
open QOU.MassTheory.BridgeAAetherInstance
open QOU.BraidsAndKnots.NucleonWeightSpaceTraces QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm

variable {K : Type*} [CommRing K] (q : Kˣ)

/-- `e₀ ↦ q − A₁` on the `(2,1)` weight space. -/
def eP0 : Matrix (Fin 3) (Fin 3) K := !![0, 0, 0; 0, (q : K), -1; 0, -1, ↑q⁻¹]
/-- `e₁ ↦ q − A₂` on the `(2,1)` weight space. -/
def eP1 : Matrix (Fin 3) (Fin 3) K := !![(q : K), -1, 0; -1, ↑q⁻¹, 0; 0, 0, 0]

/-- The TL family on `(2,1)`. On `(1,2)` the roles swap (`B₁ = A₂`, `B₂ = A₁` as matrices). -/
def ePfam : Fin 2 → Matrix (Fin 3) (Fin 3) K := ![eP0 q, eP1 q]
def eNfam : Fin 2 → Matrix (Fin 3) (Fin 3) K := ![eP1 q, eP0 q]

theorem ring_inverse_q : Ring.inverse (q : K) = ↑q⁻¹ := Ring.inverse_unit q

theorem eP0_sq : eP0 q * eP0 q = algebraMap K _ (δq q) * eP0 q := by
  have h := q.mul_inv
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [eP0, δq, Matrix.mul_apply, Fin.sum_univ_three, Matrix.algebraMap_matrix_apply] <;> grind

theorem eP1_sq : eP1 q * eP1 q = algebraMap K _ (δq q) * eP1 q := by
  have h := q.mul_inv
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [eP1, δq, Matrix.mul_apply, Fin.sum_univ_three, Matrix.algebraMap_matrix_apply] <;> grind

theorem eP010 : eP0 q * eP1 q * eP0 q = eP0 q := by
  have h := q.mul_inv
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [eP0, eP1, Matrix.mul_apply, Fin.sum_univ_three]

theorem eP101 : eP1 q * eP0 q * eP1 q = eP1 q := by
  have h := q.mul_inv
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [eP0, eP1, Matrix.mul_apply, Fin.sum_univ_three]

theorem fam_sq (f : Fin 2 → Matrix (Fin 3) (Fin 3) K) (hf : f = ePfam q ∨ f = eNfam q)
    (i : Fin 2) : f i * f i = algebraMap K _ (δq q) * f i := by
  rcases hf with rfl | rfl <;> fin_cases i <;>
    simp [ePfam, eNfam, eP0_sq, eP1_sq]

theorem fam_adj (f : Fin 2 → Matrix (Fin 3) (Fin 3) K) (hf : f = ePfam q ∨ f = eNfam q)
    (i j : Fin 2) (h : adjFin i j) : f i * f j * f i = f i := by
  rcases hf with rfl | rfl <;> fin_cases i <;> fin_cases j <;>
    first
    | exact absurd h (adjFin_irrefl _)
    | simp [ePfam, eNfam, eP010, eP101]

theorem fam_comm (f : Fin 2 → Matrix (Fin 3) (Fin 3) K) (i j : Fin 2) (h : ¬ adjFin i j) :
    f i * f j = f j * f i := by
  fin_cases i <;> fin_cases j
  · rfl
  · exact absurd (show adjFin (0 : Fin 2) 1 from Or.inl rfl) h
  · exact absurd (show adjFin (1 : Fin 2) 0 from Or.inr rfl) h
  · rfl

/-- **The TL fibre representation on the proton `(2,1)` weight space.** -/
def rhoP : TLFin K (δq q) 2 →ₐ[K] Matrix (Fin 3) (Fin 3) K :=
  lift K (δq q) _ (ePfam q) (fam_sq q _ (Or.inl rfl)) (fam_adj q _ (Or.inl rfl)) (fam_comm _)

/-- **The TL fibre representation on the neutron `(1,2)` weight space.** -/
def rhoN : TLFin K (δq q) 2 →ₐ[K] Matrix (Fin 3) (Fin 3) K :=
  lift K (δq q) _ (eNfam q) (fam_sq q _ (Or.inr rfl)) (fam_adj q _ (Or.inr rfl)) (fam_comm _)

/-- The nucleon generators, indexed by `Fin 2` (`0 ↦ σ₁`, `1 ↦ σ₂` in the nucleon files). -/
def Afam : Fin 2 → Matrix (Fin 3) (Fin 3) K := ![A₁ (q : K), A₂ (q : K)]
def AInvfam : Fin 2 → Matrix (Fin 3) (Fin 3) K := ![A₁Inv (q : K), A₂Inv (q : K)]
def Bfam : Fin 2 → Matrix (Fin 3) (Fin 3) K := ![B₁ (q : K), B₂ (q : K)]
def BInvfam : Fin 2 → Matrix (Fin 3) (Fin 3) K := ![B₁Inv (q : K), B₂Inv (q : K)]

theorem rhoP_heckeGen (i : Fin 2) : rhoP q (heckeGen (q : K) ↑q⁻¹ i) = Afam q i := by
  have h := q.mul_inv
  simp only [rhoP, heckeGen, map_sub, AlgHom.commutes, lift_e]
  fin_cases i <;> ext a b <;> fin_cases a <;> fin_cases b <;>
    simp [ePfam, Afam, eP0, eP1, A₁, A₂, Matrix.algebraMap_matrix_apply]

theorem rhoP_heckeGenInv (i : Fin 2) : rhoP q (heckeGenInv (q : K) ↑q⁻¹ i) = AInvfam q i := by
  have h := q.mul_inv
  simp only [rhoP, heckeGenInv, map_sub, AlgHom.commutes, lift_e]
  fin_cases i <;> ext a b <;> fin_cases a <;> fin_cases b <;>
    simp [ePfam, AInvfam, eP0, eP1, A₁Inv, A₂Inv,
      Matrix.algebraMap_matrix_apply]

theorem rhoN_heckeGen (i : Fin 2) : rhoN q (heckeGen (q : K) ↑q⁻¹ i) = Bfam q i := by
  have h := q.mul_inv
  simp only [rhoN, heckeGen, map_sub, AlgHom.commutes, lift_e]
  fin_cases i <;> ext a b <;> fin_cases a <;> fin_cases b <;>
    simp [eNfam, Bfam, eP0, eP1, B₁, B₂, Matrix.algebraMap_matrix_apply]

theorem rhoN_heckeGenInv (i : Fin 2) : rhoN q (heckeGenInv (q : K) ↑q⁻¹ i) = BInvfam q i := by
  have h := q.mul_inv
  simp only [rhoN, heckeGenInv, map_sub, AlgHom.commutes, lift_e]
  fin_cases i <;> ext a b <;> fin_cases a <;> fin_cases b <;>
    simp [eNfam, BInvfam, eP0, eP1, B₁Inv, B₂Inv,
      Matrix.algebraMap_matrix_apply]

/-! ## The aether side: the monodromy of `σ₀^{±1}, σ₁^{±1}` lives at level 2 -/

theorem monodromyInf_eq_gUnit (i : ℕ) : monodromyInf q (sInf i) = gUnit q i :=
  Units.ext (monodromyInf_s i)

theorem monodromyInf_s_lv (i : Fin 2) :
    (monodromyInf q (sInf i) : TLInf q) = lv q 2 (heckeGen (q : K) ↑q⁻¹ i) := by
  rw [monodromyInf_s, ← lv_heckeGen q i.val 2 i.isLt]

theorem monodromyInf_sinv_lv (i : Fin 2) :
    (monodromyInf q (sInf i)⁻¹ : TLInf q) = lv q 2 (heckeGenInv (q : K) ↑q⁻¹ i) := by
  rw [map_inv, monodromyInf_eq_gUnit]
  exact (lv_heckeGenInv q i.val 2 i.isLt).symm

/-! ## Signed braid words on three strands -/

/-- A signed letter `(i, true) = σᵢ`, `(i, false) = σᵢ⁻¹`, in each of the four readings. -/
def letterB : Fin 2 × Bool → BraidInf
  | (i, true) => sInf i
  | (i, false) => (sInf i)⁻¹
def letterT : Fin 2 × Bool → TLFin K (δq q) 2
  | (i, true) => heckeGen (q : K) ↑q⁻¹ i
  | (i, false) => heckeGenInv (q : K) ↑q⁻¹ i
def letterP : Fin 2 × Bool → Matrix (Fin 3) (Fin 3) K
  | (i, true) => Afam q i
  | (i, false) => AInvfam q i
def letterN : Fin 2 × Bool → Matrix (Fin 3) (Fin 3) K
  | (i, true) => Bfam q i
  | (i, false) => BInvfam q i

/-- **The nucleon matrices rest on the aether tower.** For every signed three-strand braid
word `w`, one `x ∈ TL₃(q + q⁻¹)` has image the aether monodromy `monodromyInf (w)` in `TL_∞`
and images the Jimbo products `w(A)`, `w(B)` on the `(2,1)`, `(1,2)` weight spaces. -/
theorem nucleon_on_aether (w : List (Fin 2 × Bool)) :
    ∃ x : TLFin K (δq q) 2,
      lv q 2 x = (monodromyInf q (w.map letterB).prod : TLInf q) ∧
      rhoP q x = (w.map (letterP q)).prod ∧ rhoN q x = (w.map (letterN q)).prod := by
  refine ⟨(w.map (letterT q)).prod, ?_, ?_, ?_⟩
  · induction w with
    | nil => simp
    | cons a w ih =>
      obtain ⟨i, b⟩ := a
      cases b <;>
        simp only [List.map_cons, List.prod_cons, map_mul, Units.val_mul, ih, letterB, letterT,
          monodromyInf_s_lv, monodromyInf_sinv_lv]
  · induction w with
    | nil => simp
    | cons a w ih =>
      obtain ⟨i, b⟩ := a
      cases b <;>
        simp only [List.map_cons, List.prod_cons, map_mul, ih, letterT, letterP,
          rhoP_heckeGen, rhoP_heckeGenInv]
  · induction w with
    | nil => simp
    | cons a w ih =>
      obtain ⟨i, b⟩ := a
      cases b <;>
        simp only [List.map_cons, List.prod_cons, map_mul, ih, letterT, letterN,
          rhoN_heckeGen, rhoN_heckeGenInv]

/-- The Borromean word `(σ₀ σ₁⁻¹)³`. -/
def borromeanWord : List (Fin 2 × Bool) :=
  [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)]

/-- **The n–p Borromean matrices are the aether's `(σ₀σ₁⁻¹)³`, read in the two fibres.** -/
theorem borromean_on_aether :
    ∃ x : TLFin K (δq q) 2,
      lv q 2 x = (monodromyInf q ((sInf 0 * (sInf 1)⁻¹) ^ 3) : TLInf q) ∧
      rhoP q x = borromeanV3A (q : K) ∧ rhoN q x = borromeanV3B (q : K) := by
  obtain ⟨x, h1, h2, h3⟩ := nucleon_on_aether q borromeanWord
  refine ⟨x, ?_, ?_, ?_⟩
  · rw [h1]; simp [borromeanWord, letterB, pow_succ, mul_assoc]
  · rw [h2]; simp [borromeanWord, letterP, Afam, AInvfam, borromeanV3A, borromeanVA, mul_assoc]
  · rw [h3]; simp [borromeanWord, letterN, Bfam, BInvfam, borromeanV3B, borromeanVB, mul_assoc]

end QOU.MassTheory.NucleonAetherLink
