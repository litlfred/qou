import QOU.PreTranscription.T2BorromeanHeisenbergMilnor
import Mathlib.GroupTheory.Abelianization.Defs
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Tactic.Group
import Mathlib.Tactic.FinCases

/-!
# N26: `γ₂F₂/γ₃F₂ ≅ ℤ`, the length-6 census, and the sign of `μ̄(123)`

This file removes the census and the quoted Witt count from the Borromean step of N26.

* **Part D (rank 1).** The Heisenberg map `f2ToHeis : F₂ → Heis(ℤ)` has kernel exactly
  `γ₃F₂ = lowerCentralSeries F₂ 2` (`f2ToHeis_ker_eq`). The inverse direction is a
  homomorphism `Heis → F₂/γ₃F₂`, `(x,y,z) ↦ c^z b^y a^x`, built from the class-two identity
  `a^x b^y = c^{xy} b^y a^x` with `c = ⁅a,b⁆` central. The central coordinate is then a
  surjective homomorphism `γ₂F₂ → ℤ` with kernel `γ₃F₂` (`gamma2_mod_gamma3`), so
  `γ₂F₂/γ₃F₂ ≅ ℤ`, rank 1. This is the `n = 2`, degree-2 case of Witt's formula
  (Magnus–Karrass–Solitar §5.7), now proved rather than quoted.
* **Part E (census).** Among the `4⁶ = 4096` words of length 6, exactly 16 are freely reduced,
  pure and of zero pairwise linking: the four chiral cubes and the twelve relator rotations
  (`length_six_census`, kernel `decide`). Exactly the four cubes have `μ̄ ≠ 0`.
* **Part F (sign).** Milnor's `μ̄(123)` in the form of Mellor–Melvin (AGT 3 (2003) 557–568,
  §1): the coefficient of `h₁h₂` in the Magnus expansion of the longitude `l₃`, written in the
  preferred meridians, i.e. `ε₁₂(l₃)`. A Wirtinger state machine (`wirtRun`) reads a braid word
  top to bottom and propagates arc labels in `F₃`, recording each strand's longitude.
  Conventions (stated, not chosen to fit):
  strands oriented in reading order; `σᵢ` is a positive crossing, so the strand entering at
  slot `i+1` passes over; meridians right-handed, so passing under an arc `g` at a crossing of
  sign `ε` contributes `g^ε` to the longitude and the under-arc label becomes `g^{-ε} a g^{ε}`.
  The longitude convention is calibrated by linking numbers: `σ₀²` gives exponent sum `+1`
  (`wirt_lk_calibration`), matching `lk = c₀₁/2 = 1`.
  Result: `milnorBar w = ε₁₂(l₃(w))` on every zero-linking pure word of length `≤ 6`
  (`milnorBar_eq_milnor_le_six`) and on the length-8 commutator `[A₁₂, A₂₃]`; so the
  overall sign of `z/4` is `+1` against Milnor's `μ̄(123)`, `cubeA = (σ₀σ₁⁻¹)³` has
  `μ̄(123) = -1`. Reversing every strand orientation reverses the word and flips the sign
  (`cube_conj_s0` / `cubes_milnorBar` in the parent file), as `μ̄(ijk)` must.

Scope of Part F: the equality is checked word by word, not proved as an identity of
homomorphisms on `P₃`; both sides are invariants, so this fixes the sign but does not by
itself prove the Wirtinger reading is a homomorphism.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2BorromeanLowerCentralRank

open QOU.PreTranscription.T2BorromeanHeisenbergMilnor

/-- The free group on two generators. -/
abbrev F2 := FreeGroup (Fin 2)

/-! ## Part D: the kernel of `F₂ → Heis` is `γ₃F₂` -/

/-- `γ₂F₂ = ⁅F₂, F₂⁆`. This is Mathlib's `lowerCentralSeries F₂ 1` by definition
(`lowerCentralSeries_one`); spelled out so the file stays inside the cached olean cone. -/
abbrev gamma2 : Subgroup F2 := commutator F2

/-- `γ₃F₂ = ⁅γ₂F₂, F₂⁆`, Mathlib's `lowerCentralSeries F₂ 2` by definition. -/
abbrev gamma3 : Subgroup F2 := ⁅gamma2, ⊤⁆

/-- Projection `Heis → ℤ` onto the `x` coordinate (abelian target). -/
def projX : Heis →* Multiplicative ℤ where
  toFun g := Multiplicative.ofAdd g.x
  map_one' := rfl
  map_mul' g h := by simp [← ofAdd_add]

/-- Projection `Heis → ℤ` onto the `y` coordinate (abelian target). -/
def projY : Heis →* Multiplicative ℤ where
  toFun g := Multiplicative.ofAdd g.y
  map_one' := rfl
  map_mul' g h := by simp [← ofAdd_add]

/-- `γ₂F₂` maps into the centre `{(0,0,z)}` of `Heis`. -/
theorem f2ToHeis_xy_of_mem_gamma2 {w : F2} (hw : w ∈ gamma2) :
    (f2ToHeis w).x = 0 ∧ (f2ToHeis w).y = 0 := by
  have hx := Abelianization.commutator_subset_ker (projX.comp f2ToHeis) hw
  have hy := Abelianization.commutator_subset_ker (projY.comp f2ToHeis) hw
  rw [MonoidHom.mem_ker] at hx hy
  exact ⟨by simpa [projX] using hx, by simpa [projY] using hy⟩

/-- `γ₃F₂ ⊆ ker`: `Heis` has class two. -/
theorem gamma3_le_ker : gamma3 ≤ f2ToHeis.ker := by
  rw [Subgroup.commutator_le]
  intro g hg h _
  rw [MonoidHom.mem_ker, map_commutatorElement, commutatorElement_def, Heis.commutator_eq]
  obtain ⟨hx, hy⟩ := f2ToHeis_xy_of_mem_gamma2 hg
  ext <;> simp [hx, hy]

section Quotient

/-- `F₂/γ₃F₂`. -/
abbrev Q := F2 ⧸ gamma3

/-- The quotient map. -/
abbrev piQ : F2 →* Q := QuotientGroup.mk' (gamma3)

/-- Images of the generators and their commutator (kept opaque to `group`). -/
def qa : Q := piQ (FreeGroup.of 0)
def qb : Q := piQ (FreeGroup.of 1)
def qc : Q := ⁅qa, qb⁆

theorem comm_mem_gamma2 : ⁅(FreeGroup.of 0 : F2), (FreeGroup.of 1 : F2)⁆ ∈ gamma2 :=
  Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)

/-- `c = ⁅a,b⁆` is central in `F₂/γ₃F₂`. -/
theorem qc_central (g : Q) : qc * g = g * qc := by
  obtain ⟨g', rfl⟩ := QuotientGroup.mk'_surjective gamma3 g
  rw [← commutatorElement_eq_one_iff_mul_comm]
  have hmem : ⁅⁅(FreeGroup.of 0 : F2), (FreeGroup.of 1 : F2)⁆, g'⁆ ∈ gamma3 :=
    Subgroup.commutator_mem_commutator comm_mem_gamma2 (Subgroup.mem_top g')
  have h1 : piQ ⁅⁅(FreeGroup.of 0 : F2), (FreeGroup.of 1 : F2)⁆, g'⁆ = 1 :=
    (QuotientGroup.eq_one_iff _).mpr hmem
  simpa [map_commutatorElement, qc, qa, qb] using h1

theorem qc_zpow_central (k : ℤ) (g : Q) : qc ^ k * g = g * qc ^ k :=
  (Commute.zpow_left (qc_central g) k)

/-- Pull a central power one step left in a right-associated product. -/
theorem swapc (k : ℤ) (g h : Q) : g * (qc ^ k * h) = qc ^ k * (g * h) := by
  rw [← mul_assoc, ← qc_zpow_central, mul_assoc]

/-- `a b^y = c^y b^y a`. -/
theorem qa_mul_qb_zpow (y : ℤ) : qa * qb ^ y = qc ^ y * qb ^ y * qa := by
  have hconj : qa * qb * qa⁻¹ = qc * qb := by
    simp only [qc, commutatorElement_def]; group
  have hcb : Commute qc qb := qc_central qb
  have h : qa * qb ^ y * qa⁻¹ = qc ^ y * qb ^ y := by
    rw [← conj_zpow, hconj, hcb.mul_zpow]
  calc qa * qb ^ y = qa * qb ^ y * qa⁻¹ * qa := by group
    _ = qc ^ y * qb ^ y * qa := by rw [h]

/-- `a⁻¹ b^y = c^{-y} b^y a⁻¹`. -/
theorem qa_inv_mul_qb_zpow (y : ℤ) : qa⁻¹ * qb ^ y = qc ^ (-y) * qb ^ y * qa⁻¹ := by
  have h := qa_mul_qb_zpow y
  have h2 : qa⁻¹ * (qc ^ y * qb ^ y * qa) = qc ^ y * (qa⁻¹ * qb ^ y * qa) := by
    simp only [mul_assoc]; exact swapc _ _ _
  have h3 : qb ^ y = qc ^ y * (qa⁻¹ * qb ^ y * qa) := by
    rw [← h2, ← h]; group
  calc qa⁻¹ * qb ^ y = qc ^ (-y) * (qc ^ y * (qa⁻¹ * qb ^ y * qa)) * qa⁻¹ := by group
    _ = qc ^ (-y) * qb ^ y * qa⁻¹ := by rw [← h3]

/-- The class-two identity `a^x b^y = c^{xy} b^y a^x`. -/
theorem qa_zpow_mul_qb_zpow (x y : ℤ) : qa ^ x * qb ^ y = qc ^ (x * y) * qb ^ y * qa ^ x := by
  induction x using Int.induction_on with
  | zero => simp
  | succ n ih =>
    calc qa ^ ((n : ℤ) + 1) * qb ^ y = qa ^ (n : ℤ) * (qa * qb ^ y) := by group
      _ = qa ^ (n : ℤ) * (qc ^ y * qb ^ y * qa) := by rw [qa_mul_qb_zpow]
      _ = qc ^ y * (qa ^ (n : ℤ) * qb ^ y) * qa := by simp only [mul_assoc]; exact swapc _ _ _
      _ = qc ^ y * (qc ^ ((n : ℤ) * y) * qb ^ y * qa ^ (n : ℤ)) * qa := by rw [ih]
      _ = qc ^ (((n : ℤ) + 1) * y) * qb ^ y * qa ^ ((n : ℤ) + 1) := by group
  | pred n ih =>
    calc qa ^ (-(n : ℤ) - 1) * qb ^ y = qa ^ (-(n : ℤ)) * (qa⁻¹ * qb ^ y) := by group
      _ = qa ^ (-(n : ℤ)) * (qc ^ (-y) * qb ^ y * qa⁻¹) := by rw [qa_inv_mul_qb_zpow]
      _ = qc ^ (-y) * (qa ^ (-(n : ℤ)) * qb ^ y) * qa⁻¹ := by
          simp only [mul_assoc]; exact swapc _ _ _
      _ = qc ^ (-y) * (qc ^ (-(n : ℤ) * y) * qb ^ y * qa ^ (-(n : ℤ))) * qa⁻¹ := by rw [ih]
      _ = qc ^ ((-(n : ℤ) - 1) * y) * qb ^ y * qa ^ (-(n : ℤ) - 1) := by group

/-- The section `Heis → F₂/γ₃F₂`, `(x,y,z) ↦ c^z b^y a^x`, as a homomorphism. -/
def heisToQ : Heis →* Q where
  toFun g := qc ^ g.z * qb ^ g.y * qa ^ g.x
  map_one' := by simp
  map_mul' g h := by
    simp only [Heis.mul_x, Heis.mul_y, Heis.mul_z]
    symm
    calc qc ^ g.z * qb ^ g.y * qa ^ g.x * (qc ^ h.z * qb ^ h.y * qa ^ h.x)
        = qc ^ g.z * (qc ^ h.z * (qb ^ g.y * ((qa ^ g.x * qb ^ h.y) * qa ^ h.x))) := by
          simp only [mul_assoc]; rw [swapc h.z (qa ^ g.x), swapc h.z (qb ^ g.y)]
      _ = qc ^ g.z * (qc ^ h.z * (qb ^ g.y *
            ((qc ^ (g.x * h.y) * qb ^ h.y * qa ^ g.x) * qa ^ h.x))) := by
          rw [qa_zpow_mul_qb_zpow]
      _ = qc ^ g.z * (qc ^ h.z * (qc ^ (g.x * h.y) *
            (qb ^ g.y * (qb ^ h.y * (qa ^ g.x * qa ^ h.x))))) := by
          simp only [mul_assoc]; rw [swapc (g.x * h.y) (qb ^ g.y)]
      _ = qc ^ (g.z + h.z + g.x * h.y) * qb ^ (g.y + h.y) * qa ^ (g.x + h.x) := by group

/-- The section composed with `f2ToHeis` is the quotient map. -/
theorem heisToQ_comp : heisToQ.comp f2ToHeis = piQ := by
  apply FreeGroup.ext_hom
  intro i
  fin_cases i <;> simp [heisToQ, f2ToHeis, genHeis, qa, qb]

end Quotient

/-- **The kernel of the Heisenberg map is `γ₃F₂`** (`F₂/γ₃F₂ ≅ Heis(ℤ)`). -/
theorem f2ToHeis_ker_eq : f2ToHeis.ker = gamma3 := by
  refine le_antisymm (fun w hw => ?_) gamma3_le_ker
  rw [MonoidHom.mem_ker] at hw
  have h := congrArg (fun φ : F2 →* Q => φ w) heisToQ_comp
  simp only [MonoidHom.comp_apply, hw, map_one] at h
  exact (QuotientGroup.eq_one_iff w).mp h.symm

/-- The central coordinate on `γ₂F₂` as a homomorphism to `ℤ`. -/
def zOnGamma2 : gamma2 →* Multiplicative ℤ where
  toFun w := Multiplicative.ofAdd (f2ToHeis w).z
  map_one' := by simp
  map_mul' u v := by
    have hu := (f2ToHeis_xy_of_mem_gamma2 u.2).1
    simp [hu, ← ofAdd_add]

theorem zOnGamma2_ker :
    zOnGamma2.ker = (gamma3).subgroupOf (gamma2) := by
  ext w
  rw [MonoidHom.mem_ker, Subgroup.mem_subgroupOf, ← f2ToHeis_ker_eq, MonoidHom.mem_ker]
  obtain ⟨hx, hy⟩ := f2ToHeis_xy_of_mem_gamma2 w.2
  constructor
  · intro h
    ext
    · exact hx
    · exact hy
    · simpa [zOnGamma2] using h
  · intro h
    simp [zOnGamma2, h]

/-- `⁅a,b⁆` as an element of `γ₂F₂`. -/
def commGamma2 : gamma2 := ⟨_, comm_mem_gamma2⟩

theorem zOnGamma2_comm : zOnGamma2 commGamma2 = Multiplicative.ofAdd 1 := by
  have h := f2ToHeis_commutator
  simp only [zOnGamma2, commGamma2, MonoidHom.coe_mk, OneHom.coe_mk, commutatorElement_def]
  rw [h]

theorem zOnGamma2_surjective : Function.Surjective zOnGamma2 := by
  intro m
  refine ⟨commGamma2 ^ (Multiplicative.toAdd m), ?_⟩
  rw [map_zpow, zOnGamma2_comm, ← ofAdd_zsmul, smul_eq_mul, mul_one]
  rfl

/-- **Rank one.** `γ₂F₂/γ₃F₂ ≅ ℤ`, by the central Heisenberg coordinate. -/
noncomputable def gamma2_mod_gamma3 :
    gamma2 ⧸ (gamma3).subgroupOf (gamma2)
      ≃* Multiplicative ℤ :=
  (QuotientGroup.quotientMulEquivOfEq zOnGamma2_ker.symm).trans
    (QuotientGroup.quotientKerEquivOfSurjective zOnGamma2 zOnGamma2_surjective)

/-! ## Part E: the 16 zero-linking reduced words of length 6 -/

/-- No adjacent inverse pair. -/
def freelyReduced : List B3Letter → Bool
  | a :: b :: w => (b != a.inv) && freelyReduced (b :: w)
  | _ => true

/-- Pure, zero pairwise linking (as a `Bool`). -/
def pureZeroLinkB (w : List B3Letter) : Bool :=
  let s := run init w
  s.perm == .p012 && s.c01 == 0 && s.c02 == 0 && s.c12 == 0

/-- **Census.** The freely reduced, pure, zero-linking words of length 6 are exactly the four
chiral cubes followed by the twelve relator rotations, as a set (list up to permutation). -/
theorem length_six_census :
    ((allWords 6).filter (fun w => freelyReduced w && pureZeroLinkB w)).Perm
      ([cubeA, cubeB, cubeC, cubeD] ++ relatorRotations) := by
  decide +kernel

/-- Among them, `μ̄ ≠ 0` exactly on the four cubes. -/
theorem length_six_nonzero_milnor :
    ((allWords 6).filter (fun w => freelyReduced w && pureZeroLinkB w && milnorZ w != 0)).Perm
      [cubeA, cubeB, cubeC, cubeD] := by
  decide +kernel

/-! ## Part F: the sign of `z/4` against Milnor's `μ̄(123)` -/

/-- The free group on the three top meridians `x₀, x₁, x₂`. -/
abbrev F3 := FreeGroup (Fin 3)

/-- Wirtinger state: arc label at each slot, strand at each slot, longitude of each strand. -/
structure WState where
  l0 : F3
  l1 : F3
  l2 : F3
  perm : Perm3
  lam0 : F3
  lam1 : F3
  lam2 : F3

/-- Start: top arcs labelled by the meridians, empty longitudes. -/
def wInit : WState :=
  ⟨.of 0, .of 1, .of 2, .p012, 1, 1, 1⟩

/-- Strand (0, 1 or 2) at a slot of a permutation. -/
def permSlot : Perm3 → Fin 3 → Fin 3
  | .p012, i => i
  | .p102, 0 => 1 | .p102, 1 => 0 | .p102, 2 => 2
  | .p021, 0 => 0 | .p021, 1 => 2 | .p021, 2 => 1
  | .p120, 0 => 1 | .p120, 1 => 2 | .p120, 2 => 0
  | .p201, 0 => 2 | .p201, 1 => 0 | .p201, 2 => 1
  | .p210, 0 => 2 | .p210, 1 => 1 | .p210, 2 => 0

/-- Append `g` to the longitude of strand `s`. -/
def WState.addLam (st : WState) (s : Fin 3) (g : F3) : WState :=
  match s with
  | 0 => { st with lam0 := st.lam0 * g }
  | 1 => { st with lam1 := st.lam1 * g }
  | 2 => { st with lam2 := st.lam2 * g }

/-- Crossing at slots `(p, p+1)` with sign `e`; positive: the right strand passes over.
Under-arc `a` with over-arc label `g` and crossing sign `ε` becomes `g^{-ε} a g^{ε}`, and the
under strand's longitude gains `g^{ε}`. -/
def crossing (L R : F3) (e : ℤ) : F3 × F3 × F3 :=
  -- returns (new left label, new right label, longitude letter for the under strand)
  if e = 1 then (R, R⁻¹ * L * R, R) else (L * R * L⁻¹, L, L⁻¹)

def WState.step (st : WState) (a : B3Letter) : WState :=
  let e := a.sgn
  if a.gen = false then
    let (nl, nr, g) := crossing st.l0 st.l1 e
    let under : Fin 3 := if e = 1 then permSlot st.perm 0 else permSlot st.perm 1
    { (st.addLam under g) with l0 := nl, l1 := nr, perm := st.perm.swap false }
  else
    let (nl, nr, g) := crossing st.l1 st.l2 e
    let under : Fin 3 := if e = 1 then permSlot st.perm 1 else permSlot st.perm 2
    { (st.addLam under g) with l1 := nl, l2 := nr, perm := st.perm.swap true }

def wirtRun (w : List B3Letter) : WState := w.foldl WState.step wInit

/-- Forget the third meridian: `x₀ ↦ a`, `x₁ ↦ b`, `x₂ ↦ 1` (a ring map on Magnus series). -/
def drop2 : F3 →* F2 :=
  FreeGroup.lift (fun i => if h : (i : ℕ) < 2 then FreeGroup.of ⟨i, h⟩ else 1)

/-- Milnor's `μ(123)` (Mellor–Melvin form): `ε₁₂` of the longitude of strand 3, i.e. the
`h₁h₂` Magnus coefficient, which is the `z` coordinate of the Heisenberg image. -/
def milnor123 (w : List B3Letter) : ℤ := (f2ToHeis (drop2 (wirtRun w).lam2)).z

/-- Exponent sum of a meridian in a longitude (the linking number). -/
def expSum3 (i : Fin 3) (g : F3) : ℤ :=
  Multiplicative.toAdd (FreeGroup.lift (fun j => if j = i then Multiplicative.ofAdd (1 : ℤ)
    else 1) g)

/-- Linking calibration: for `σ₀²` the longitude of strand 0 has exponent sum `+1` in `x₁`,
matching `lk(0,1) = c₀₁/2 = 1`; likewise `σ₁²` for strands 1, 2. -/
theorem wirt_lk_calibration :
    expSum3 1 (wirtRun [.s0, .s0]).lam0 = 1 ∧ expSum3 0 (wirtRun [.s0, .s0]).lam1 = 1 ∧
    expSum3 2 (wirtRun [.s1, .s1]).lam1 = 1 ∧ expSum3 1 (wirtRun [.s1, .s1]).lam2 = 1 := by
  decide +kernel

/-- **Sign.** On every pure zero-linking word of length `≤ 6`, `z/4 = μ̄(123)`. -/
theorem milnorBar_eq_milnor_le_six :
    ∀ n ∈ [0, 2, 4, 6], (allWords n).all
      (fun w => !pureZeroLinkB w || milnorBar w == milnor123 w) = true := by
  decide +kernel

/-- The length-8 commutator `[A₁₂, A₂₃]` and the four cubes, explicitly. -/
theorem milnor123_values :
    milnor123 [.s0, .s0, .s1, .s1, .s0Inv, .s0Inv, .s1Inv, .s1Inv] = -1 ∧
    milnorBar [.s0, .s0, .s1, .s1, .s0Inv, .s0Inv, .s1Inv, .s1Inv] = -1 ∧
    milnor123 cubeA = -1 ∧ milnor123 cubeB = -1 ∧ milnor123 cubeC = 1 ∧
    milnor123 cubeD = 1 := by
  decide +kernel

end QOU.PreTranscription.T2BorromeanLowerCentralRank

open QOU.PreTranscription.T2BorromeanLowerCentralRank in
#print axioms f2ToHeis_ker_eq
open QOU.PreTranscription.T2BorromeanLowerCentralRank in
#print axioms gamma2_mod_gamma3
open QOU.PreTranscription.T2BorromeanLowerCentralRank in
#print axioms length_six_census
open QOU.PreTranscription.T2BorromeanLowerCentralRank in
#print axioms milnorBar_eq_milnor_le_six
open QOU.PreTranscription.T2BorromeanLowerCentralRank in
#print axioms milnor123_values
