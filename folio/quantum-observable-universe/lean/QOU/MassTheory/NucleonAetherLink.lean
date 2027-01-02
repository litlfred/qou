import QOU.MassTheory.BridgeAAetherInstance
import QOU.BraidsAndKnots.NucleonWeightSpaceEnd
import QOU.MassTheory.TensorPowerCompression

/-!
# The nucleon weight-space braid operators are the aether tower's monodromy, read in a TL fibre

Every operator is an endomorphism of `K³ = Fin 3 → K`; no coordinate array enters
(owner card 2026-12-20, "Restate as Module.End").

`NucleonWeightSpaceEnd` writes the level-2 Jimbo braiding on the `(2,1)` and `(1,2)` weight
spaces of `(C²)^{⊗3}` as the crossing operators `R₁, R₂` and their inverses: the proton reads
`σ₁ ↦ R₁, σ₂ ↦ R₂`, the neutron `σ₁ ↦ R₂, σ₂ ↦ R₁`. In the standard basis these are the arrays
`A₁, A₂, B₁, B₂` of `NucleonWeightSpaceTraces` (`NucleonWeightSpaceTwoTerm.toLin'_A₁`, …,
`toLin'_borromeanV3A`, `toLin'_borromeanV3B`). `BridgeAAetherInstance` builds the aether tower
`TL_∞ = colim TL_{n+1}(q + q⁻¹)`, with the stable braid group acting by
`monodromyInf : B_∞ →* TL_∞ˣ`, `σᵢ ↦ gᵢ = q − eᵢ`.

Here:
* `ePfam`, `eNfam`: `eᵢ ↦ q − Aᵢ` and `eᵢ ↦ q − Bᵢ` satisfy the Temperley–Lieb relations at
  loop value `q + q⁻¹` (no `q ↦ −q` is needed: the Jimbo `Ř` already has eigenvalues `q, −q⁻¹`).
* `rhoP`, `rhoN : TL₃(q + q⁻¹) →ₐ[K] End_K(K³)`: the two TL fibre representations.
* `Afam_eq_compress`, `Bfam_eq_compress`, and the inverse versions: the crossing operators are the
  braid generators of `V^{⊗3}` restricted to the span of the proton and neutron words.
* `rhoP_heckeGen`, `rhoN_heckeGen`, and the inverse versions: the aether's `gᵢ`, `gᵢ⁻¹` go to
  the nucleon's `Aᵢ`, `Aᵢ⁻¹` (resp. `Bᵢ`, `Bᵢ⁻¹`) **on the nose**.
* `nucleon_on_aether`: for every signed braid word `w` in `σ₀, σ₁`, there is one `x ∈ TL₃`
  with `lv 2 x = monodromyInf (w)` in `TL_∞`, `ρ_p x = w(A)` and `ρ_n x = w(B)`.
* `borromean_on_aether`: the case `w = (σ₀σ₁⁻¹)³`: `x` maps to `borromeanP`, `borromeanN`.

Scope: the operators are read through level 2 of the tower (`TL₃`). `TL_∞` itself has no
3×3 representation extending these, and `lv 2` is not claimed injective, so the statement is
"one element of `TL₃` whose image in the aether is the monodromy and whose image in the fibre
is the Jimbo operator", the honest form of "`Aᵢ = ρ(monodromyInf σᵢ)`".

Ring-first: `K` a commutative ring, `q : Kˣ`. No measured value.
-/

noncomputable section

namespace QOU.MassTheory.NucleonAetherLink

open QOU.MathlibExt.TemperleyLieb QOU.MassTheory.BridgeAP1FromAether
open QOU.MassTheory.BridgeAAetherInstance
open QOU.BraidsAndKnots.NucleonWeightSpaceEnd

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "π" => LinearMap.proj (R := K) (φ := fun _ : Fin 3 => K)

/-- `e₀ ↦ q − A₁` on the `(2,1)` weight space: `v ↦ (0, q v₁ − v₂, −v₁ + q⁻¹ v₂)`. -/
def eP0 : Module.End K (Fin 3 → K) := LinearMap.pi ![0, (q : K) • π 1 - π 2, ↑q⁻¹ • π 2 - π 1]
/-- `e₁ ↦ q − A₂` on the `(2,1)` weight space: `v ↦ (q v₀ − v₁, −v₀ + q⁻¹ v₁, 0)`. -/
def eP1 : Module.End K (Fin 3 → K) := LinearMap.pi ![(q : K) • π 0 - π 1, ↑q⁻¹ • π 1 - π 0, 0]

/-- The proton and neutron families of TL generators. -/
def ePfam : Fin 2 → Module.End K (Fin 3 → K) := ![eP0 q, eP1 q]
def eNfam : Fin 2 → Module.End K (Fin 3 → K) := ![eP1 q, eP0 q]

theorem eP0_sq : eP0 q * eP0 q = algebraMap K _ (δq q) * eP0 q := by
  have h := q.mul_inv
  end_eval <;> simp [eP0, δq, Module.algebraMap_end_apply, Units.smul_def] <;> grind

theorem eP1_sq : eP1 q * eP1 q = algebraMap K _ (δq q) * eP1 q := by
  have h := q.mul_inv
  end_eval <;> simp [eP1, δq, Module.algebraMap_end_apply, Units.smul_def] <;> grind

theorem eP010 : eP0 q * eP1 q * eP0 q = eP0 q := by
  have h := q.mul_inv
  end_eval <;> simp [eP0, eP1, Units.smul_def] <;> grind

theorem eP101 : eP1 q * eP0 q * eP1 q = eP1 q := by
  have h := q.mul_inv
  end_eval <;> simp [eP0, eP1, Units.smul_def] <;> grind

theorem fam_sq (f : Fin 2 → Module.End K (Fin 3 → K)) (hf : f = ePfam q ∨ f = eNfam q)
    (i : Fin 2) : f i * f i = algebraMap K _ (δq q) * f i := by
  rcases hf with rfl | rfl <;> fin_cases i <;>
    simp [ePfam, eNfam, eP0_sq, eP1_sq]

theorem fam_adj (f : Fin 2 → Module.End K (Fin 3 → K)) (hf : f = ePfam q ∨ f = eNfam q)
    (i j : Fin 2) (h : adjFin i j) : f i * f j * f i = f i := by
  rcases hf with rfl | rfl <;> fin_cases i <;> fin_cases j <;>
    first
    | exact absurd h (adjFin_irrefl _)
    | simp [ePfam, eNfam, eP010, eP101]

theorem fam_comm (f : Fin 2 → Module.End K (Fin 3 → K)) (i j : Fin 2) (h : ¬ adjFin i j) :
    f i * f j = f j * f i := by
  fin_cases i <;> fin_cases j
  · rfl
  · exact absurd (show adjFin (0 : Fin 2) 1 from Or.inl rfl) h
  · exact absurd (show adjFin (1 : Fin 2) 0 from Or.inr rfl) h
  · rfl

/-- **The TL fibre representation on the proton `(2,1)` weight space.** -/
def rhoP : TLFin K (δq q) 2 →ₐ[K] Module.End K (Fin 3 → K) :=
  lift K (δq q) _ (ePfam q) (fam_sq q _ (Or.inl rfl)) (fam_adj q _ (Or.inl rfl)) (fam_comm _)

/-- **The TL fibre representation on the neutron `(1,2)` weight space.** -/
def rhoN : TLFin K (δq q) 2 →ₐ[K] Module.End K (Fin 3 → K) :=
  lift K (δq q) _ (eNfam q) (fam_sq q _ (Or.inr rfl)) (fam_adj q _ (Or.inr rfl)) (fam_comm _)

/-- The nucleon crossing operators of `NucleonWeightSpaceEnd` (`0 ↦ σ₁`, `1 ↦ σ₂`): the proton
reads `(R₁, R₂)`, the neutron `(R₂, R₁)`. -/
def Afam : Fin 2 → Module.End K (Fin 3 → K) := ![R₁ q, R₂ q]
def AInvfam : Fin 2 → Module.End K (Fin 3 → K) := ![R₁Inv q, R₂Inv q]
def Bfam : Fin 2 → Module.End K (Fin 3 → K) := ![R₂ q, R₁ q]
def BInvfam : Fin 2 → Module.End K (Fin 3 → K) := ![R₂Inv q, R₁Inv q]

section TensorPower

open QOU.MassTheory.FlipSymmetryAtOne QOU.MassTheory.FlipSymmetryFirstOrder
open QOU.MassTheory.TensorPowerCompression

/-- The proton words `uud, udu, duu` of `V^{⊗3}` (`false = u`, `true = d`). -/
def protonWords : Fin 3 → St 3 :=
  ![![false, false, true], ![false, true, false], ![true, false, false]]

/-- The neutron words `udd, dud, ddu` of `V^{⊗3}`. -/
def neutronWords : Fin 3 → St 3 :=
  ![![false, true, true], ![true, false, true], ![true, true, false]]

theorem protonWords_injective : Function.Injective protonWords := by decide
theorem neutronWords_injective : Function.Injective neutronWords := by decide

/-- The generator `σ_{i+1}` of the braid group on `V^{⊗3}`, on strands `i, i + 1`. -/
def sigma3 (i : Fin 2) : Module.End K (St 3 → K) :=
  genEnd (q : K) ((q : K) - ↑q⁻¹) i.castSucc i.succ

/-- The proton operators are the braid generators of `V^{⊗3}` restricted to the span of
`uud, udu, duu`. -/
theorem Afam_eq_compress (i : Fin 2) : Afam q i = compress protonWords (sigma3 q i) := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [sigma3, compress_genEnd_apply protonWords_injective (![![0, 2, 1], ![1, 0, 2]] i)
    (by revert i; decide)]
  fin_cases i <;> fin_cases a <;> simp [Afam, R₁, R₂, protonWords] <;> ring

/-- The neutron operators are the braid generators of `V^{⊗3}` restricted to the span of
`udd, dud, ddu`. -/
theorem Bfam_eq_compress (i : Fin 2) : Bfam q i = compress neutronWords (sigma3 q i) := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [sigma3, compress_genEnd_apply neutronWords_injective (![![1, 0, 2], ![0, 2, 1]] i)
    (by revert i; decide)]
  fin_cases i <;> fin_cases a <;> simp [Bfam, R₁, R₂, neutronWords] <;> ring

theorem AInvfam_eq_compress (i : Fin 2) : AInvfam q i =
    compress protonWords (sigma3 q i - ((q : K) - ↑q⁻¹) • 1) := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [sigma3, compress_invLetter_apply protonWords_injective (![![0, 2, 1], ![1, 0, 2]] i)
    (by revert i; decide)]
  fin_cases i <;> fin_cases a <;> simp [AInvfam, R₁Inv, R₂Inv, protonWords] <;> ring

theorem BInvfam_eq_compress (i : Fin 2) : BInvfam q i =
    compress neutronWords (sigma3 q i - ((q : K) - ↑q⁻¹) • 1) := by
  refine LinearMap.ext fun v => funext fun a => ?_
  rw [sigma3, compress_invLetter_apply neutronWords_injective (![![1, 0, 2], ![0, 2, 1]] i)
    (by revert i; decide)]
  fin_cases i <;> fin_cases a <;> simp [BInvfam, R₁Inv, R₂Inv, neutronWords] <;> ring

end TensorPower

theorem rhoP_heckeGen (i : Fin 2) : rhoP q (heckeGen (q : K) ↑q⁻¹ i) = Afam q i := by
  have h := q.mul_inv
  simp only [rhoP, heckeGen, map_sub, AlgHom.commutes, lift_e]
  fin_cases i <;> end_eval <;>
    simp [ePfam, Afam, R₁, R₂, eP0, eP1, Module.algebraMap_end_apply,
      Units.smul_def] <;> ring

theorem rhoP_heckeGenInv (i : Fin 2) : rhoP q (heckeGenInv (q : K) ↑q⁻¹ i) = AInvfam q i := by
  have h := q.mul_inv
  simp only [rhoP, heckeGenInv, map_sub, AlgHom.commutes, lift_e]
  fin_cases i <;> end_eval <;>
    simp [ePfam, AInvfam, R₁Inv, R₂Inv, eP0, eP1, Module.algebraMap_end_apply,
      Units.smul_def] <;> ring

theorem rhoN_heckeGen (i : Fin 2) : rhoN q (heckeGen (q : K) ↑q⁻¹ i) = Bfam q i := by
  have h := q.mul_inv
  simp only [rhoN, heckeGen, map_sub, AlgHom.commutes, lift_e]
  fin_cases i <;> end_eval <;>
    simp [eNfam, Bfam, R₁, R₂, eP0, eP1, Module.algebraMap_end_apply,
      Units.smul_def] <;> ring

theorem rhoN_heckeGenInv (i : Fin 2) : rhoN q (heckeGenInv (q : K) ↑q⁻¹ i) = BInvfam q i := by
  have h := q.mul_inv
  simp only [rhoN, heckeGenInv, map_sub, AlgHom.commutes, lift_e]
  fin_cases i <;> end_eval <;>
    simp [eNfam, BInvfam, R₁Inv, R₂Inv, eP0, eP1, Module.algebraMap_end_apply,
      Units.smul_def] <;> ring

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
def letterP : Fin 2 × Bool → Module.End K (Fin 3 → K)
  | (i, true) => Afam q i
  | (i, false) => AInvfam q i
def letterN : Fin 2 × Bool → Module.End K (Fin 3 → K)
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
    | nil => first | (simp only [List.map_nil, List.prod_nil, map_one, Units.val_one]; done) | (rw [List.map_nil, List.prod_nil, List.map_nil, List.prod_nil, map_one, map_one, Units.val_one]) | simp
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

theorem borromeanWord_P :
    (borromeanWord.map (letterP q)).prod = borromeanP q := by
  simp [borromeanWord, letterP, Afam, AInvfam, borromeanP, mul_assoc]

theorem borromeanWord_N :
    (borromeanWord.map (letterN q)).prod = borromeanN q := by
  simp [borromeanWord, letterN, Bfam, BInvfam, borromeanN, mul_assoc]

/-- **The n–p Borromean matrices are the aether's `(σ₀σ₁⁻¹)³`, read in the two fibres.** -/
theorem borromean_on_aether :
    ∃ x : TLFin K (δq q) 2,
      lv q 2 x = (monodromyInf q ((sInf 0 * (sInf 1)⁻¹) ^ 3) : TLInf q) ∧
      rhoP q x = borromeanP q ∧ rhoN q x = borromeanN q := by
  obtain ⟨x, h1, h2, h3⟩ := nucleon_on_aether q borromeanWord
  refine ⟨x, ?_, h2.trans (borromeanWord_P q), h3.trans (borromeanWord_N q)⟩
  rw [h1]; simp [borromeanWord, letterB, pow_succ, mul_assoc]

end QOU.MassTheory.NucleonAetherLink
