import QOU.EightfoldWay.FureyMinimalLeftIdeal
import Mathlib.LinearAlgebra.Basis.Bilinear
import QOU.StandardModel.ColourBridge
import QOU.Core.OctonionSU3RankSix

set_option maxHeartbeats 8000000

/-!
# QOU.Eightfold.FureyIdealTowerTest — the ideal `S_u`, its `su(3)` structure, and the
# forced-embedding test against the tower's chirality / flavour data

Bean `qou-s4xb` (epic `qou-8lxd`), stream 15. Continues `FureyMinimalLeftIdeal`.

## Part A — the minimal left ideal (Furey thesis §6.6)

Over a generic `[Field K] [CharZero K]` with `i * i = −1`:

* `vacProj` — the operator `ωω† = α₁α₂α₃α₃†α₂†α₁†` (`αⱼ = βⱼ/2`), with
  `vacProj x = φ(x) • Ω`, `φ(x) = (x₀ − i x₁)/2`, `φ(Ω) = 1` (`vacProj_apply`,
  `vacProj_idem`): a rank-one idempotent.
* `Su` — the left ideal `{X ∈ End_K(𝕆_K) : X ∘ ωω† = X} = End_K(𝕆_K) · ωω†` (a left ideal:
  `Su_left_ideal`); `Su ≃ₗ 𝕆_K` by `X ↦ X Ω` (`SuEquiv`), so **`dim_K S_u = 8`**
  (`finrank_Su`), and it is **minimal**: every nonzero `X ∈ S_u` generates it
  (`Su_minimal`).
* `fock_linearIndependent` — Furey's eight states `αᵢ†…ωω†` (6.19) form a basis.
* `Sd`, the conjugate ideal of `ω†ω`, is the Galois image `i ↦ −i` (part 1,
  `omegaD_omega_apply`).

## Part B — the `su(3)` decomposition `1 ⊕ 3 ⊕ 3̄ ⊕ 1`

The corpus colour algebra `su3 stdIm ⊂ Der𝕆` (ℚ-derivations fixing `e₁`) acts on `𝕆_K` by
base change (`extD`), still by derivations (`extD_leibniz`). Under `S_u ≃ 𝕆_K` the induced
action on the ideal is this one (left multiplication by `[D, ·]` with `D Ω = 0`). Proven:

* levels 0 and 3 (`ν = Ω`, `e⁺ = fock 7`) are killed (`extD_su3_kills_fock0/7`);
* level 1 (`L(e₁) = +i` on `Im`) and level 2 (`L(e₁) = −i` on `Im`) are preserved
  (`extD_su3_mem_levelSpace`), and contain the Fock vectors 1–3 resp. 4–6;
* the su(3)-INVARIANT vectors are exactly `span(Ω, e⁺)` (`su3_invariant_iff`) — so the two
  singlets are levels 0 and 3, and levels 1, 2 carry no invariant vector;
* levels 1 and 2 are exchanged by the Galois substitution `i ↦ −i` (definitional:
  `levelSpace (−i) s = levelSpace i (−s)`), the `3 ↔ 3̄` exchange.

* each level is spanned by its three Fock vectors (`level1_decomp`, `level2_decomp`) and is
  IRREDUCIBLE: a nonzero `su(3)`-stable subspace meeting it contains the whole level
  (`level1_irreducible`, `level2_irreducible`), via the weight argument `triplet_core` with
  five explicit members of `su3 e₁` (`octDer 6, 7, 10, 11` and the Fock action table
  `octDer_fock_action`).

## Part C — the forced-embedding test (the stream-15 question)

Tower side (corpus, not re-proved here): the quark state is the `h¹` part of one Hecke
letter, a SCALAR multiple of `1` (`QuarkState.quarkState_eq`); chirality is the eigenline
pair `P±` of the letter, with grading `J = P₊ − P₋`, `J² = 1`
(`OneSidedWeakVertex.grading_sq`); flavour `σ ↔ σ⁻¹` FIXES both eigenlines (chirality-blind).
The tower carries no action of the octonionic `su3 e₁` (its colour is the separate level-3
`gl₃` Schur–Weyl; stream 6c bridges the two).

The only forcing structures on `S_u ≅ 𝕆_K` compatible with that are: `su(3)`-equivariance
with the tower side trivial, and a `ℤ/2`-grading to intertwine `J` with. The one `ℤ/2`
grading `S_u` carries canonically is `G := i·L(e₁)`, and part 1's `Le_fock` shows
**`G = (−1)^N`** (`G_fock`). Results:

* `colourBlind_lands_in_singlets` — ANY `su(3)`-equivariant `K`-linear map from colour-blind
  data lands in `span(ν, e⁺)`: it can never reach the quark levels 1, 2.
* `forced_chirality_embedding` — if it also intertwines `J` with `G`, then the `J = +1`
  line goes into `K·ν` and the `J = −1` line into `K·e⁺`: **unique up to one scalar per
  line**, and the opposite root `−i` (which negates `G`, `G_neg_root`) swaps the two. This
  is outcome (b) for chirality alone — and its image is LEPTONIC.
* `flavour_obstruction` — Furey's `S_u ↔ S_d` exchange carries the `G = +1` vacuum to the
  `G = −1` vacuum (`G_vacD`), so NO `G`-commuting (= chirality-blind) operator realises it.
  The tower flavour flip is chirality-blind; Furey's ideal flip is chirality-odd.

**Verdict: (c).** No map from the tower data into `S_u`, `S_d` is forced by structure both
sides carry and reaches the quark states. The extra choices needed, exactly:
1. a colour index on the tower quark state — a `K`-linear identification of a tower colour
   triplet with level 1 (or 2) of `S_u`, intertwining the tower `gl₃` with `su3 e₁` (the
   stream-6c bridge); without it every equivariant map lands in the lepton singlets;
2. which of level 1 / level 2 is "the" triplet, which here is the same bit as the root
   `i` vs `−i` (Galois), i.e. not fixed by any tower structure;
3. for flavour, a map that is `G`-ODD; since the tower flip is `J`-even, matching it to
   `S_u ↔ S_d` forces abandoning `J ↦ G`, i.e. a chirality identification that is not
   the forced one.

Base ring (§7c): generic `[Field K] [CharZero K]` with `i * i = −1`; minimal instance
`ℚ(i)`. No `ℝ`, no `ℂ`, no floats.
-/

namespace QOU.Eightfold.FureyIdeal

open QOU.MathlibExt.OctonionDerivations QOU.MathlibExt.DerivationRankNullity Module

section Field

variable {K : Type*} [Field K] [CharZero K] {i : K}

/-! ## A. The ideal -/

/-- Left multiplication as a `K`-linear map. -/
def lmul (u : Fin 8 → K) : (Fin 8 → K) →ₗ[K] (Fin 8 → K) where
  toFun := omul u
  map_add' := omul_add_right u
  map_smul' c v := omul_smul_right u c v

@[simp] theorem lmul_apply (u v : Fin 8 → K) : lmul u v = omul u v := rfl

variable (i) in
/-- The vacuum functional `φ(x) = (x₀ − i x₁)/2`. -/
def phi : (Fin 8 → K) →ₗ[K] K :=
  (2 : K)⁻¹ • (LinearMap.proj 0 - i • LinearMap.proj 1)

theorem phi_apply (x : Fin 8 → K) : phi i x = (x 0 - i * x 1) / 2 := by
  simp [phi]; ring

theorem phi_vac (hi : i * i = -1) : phi i (vac i) = 1 := by
  rw [phi_apply]; simp [vac]; rw [hi]; norm_num

variable (i) in
/-- **`ωω†`** as an operator: `α₁α₂α₃α₃†α₂†α₁†` with `αⱼ = βⱼ/2`. -/
noncomputable def vacProj : Module.End K (Fin 8 → K) :=
  ((64 : K)⁻¹) • (lmul (beta i 0) ∘ₗ lmul (beta i 1) ∘ₗ lmul (beta i 2) ∘ₗ
    lmul (betaD i 2) ∘ₗ lmul (betaD i 1) ∘ₗ lmul (betaD i 0))

theorem vacProj_apply (hi : i * i = -1) (x : Fin 8 → K) :
    vacProj i x = phi i x • vac i := by
  have h := omega_omegaD_apply hi x
  simp only [Bm_eq, Bd_eq] at h
  simp only [vacProj, LinearMap.smul_apply, LinearMap.comp_apply, lmul_apply, h, smul_smul,
    phi_apply]
  congr 1
  ring

theorem vacProj_idem (hi : i * i = -1) : vacProj i ∘ₗ vacProj i = vacProj i := by
  refine LinearMap.ext fun x => ?_
  rw [LinearMap.comp_apply, vacProj_apply hi x, map_smul, vacProj_apply hi (vac i), phi_vac hi,
    one_smul]

variable (i) in
/-- **Furey's minimal left ideal** `S_u = End_K(𝕆_K)·ωω†`, as `{X : X ∘ ωω† = X}`. -/
noncomputable def Su : Submodule K (Module.End K (Fin 8 → K)) where
  carrier := {X | X ∘ₗ vacProj i = X}
  add_mem' {X Y} hX hY := by
    simp only [Set.mem_setOf_eq] at *; rw [LinearMap.add_comp, hX, hY]
  zero_mem' := by simp
  smul_mem' c X hX := by
    simp only [Set.mem_setOf_eq] at *; rw [LinearMap.smul_comp, hX]

theorem mem_Su {X : Module.End K (Fin 8 → K)} : X ∈ Su i ↔ X ∘ₗ vacProj i = X := Iff.rfl

/-- `S_u` is a left ideal. -/
theorem Su_left_ideal {X : Module.End K (Fin 8 → K)} (hX : X ∈ Su i)
    (Y : Module.End K (Fin 8 → K)) : Y * X ∈ Su i := by
  rw [mem_Su] at *
  rw [Module.End.mul_eq_comp, LinearMap.comp_assoc, hX]

theorem vacProj_mem_Su (hi : i * i = -1) : vacProj i ∈ Su i := vacProj_idem hi

/-- Every element of `S_u` is determined by its value on the vacuum. -/
theorem mem_Su_apply (hi : i * i = -1) {X : Module.End K (Fin 8 → K)} (hX : X ∈ Su i)
    (x : Fin 8 → K) : X x = phi i x • X (vac i) := by
  have := LinearMap.congr_fun hX x
  rw [LinearMap.comp_apply, vacProj_apply hi, map_smul] at this
  exact this.symm

variable (i) in
/-- Evaluation at the vacuum, `S_u → 𝕆_K`. -/
noncomputable def evalVac : Su i →ₗ[K] (Fin 8 → K) where
  toFun X := X.1 (vac i)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- **`S_u ≅ 𝕆_K`** as `K`-spaces (`X ↦ X Ω`, inverse `v ↦ φ(·) v`). -/
noncomputable def SuEquiv (hi : i * i = -1) : Su i ≃ₗ[K] (Fin 8 → K) :=
  LinearEquiv.ofLinear (evalVac i)
    { toFun := fun v => ⟨LinearMap.smulRight (phi i) v, by
        rw [mem_Su]; refine LinearMap.ext fun x => ?_
        simp [vacProj_apply hi, phi_vac hi]⟩
      map_add' := fun v w => by apply Subtype.ext; refine LinearMap.ext fun x => ?_; simp
      map_smul' := fun c v => by
        apply Subtype.ext; refine LinearMap.ext fun x => ?_; simp; exact smul_comm _ _ _ }
    (by refine LinearMap.ext fun v => ?_; simp [evalVac, phi_vac hi])
    (by
      refine LinearMap.ext fun X => ?_
      apply Subtype.ext; refine LinearMap.ext fun x => ?_
      simp [evalVac, mem_Su_apply hi X.2 x])

/-- **`dim_K S_u = 8`** — "eight-complex-dimensional" (Furey, before (6.19)). -/
theorem finrank_Su (hi : i * i = -1) : finrank K (Su i) = 8 := by
  rw [(SuEquiv hi).finrank_eq]; simp

/-- **Minimality**: every nonzero element of `S_u` generates `S_u` as a left ideal. -/
theorem Su_minimal (hi : i * i = -1) {X Y : Module.End K (Fin 8 → K)} (hX : X ∈ Su i)
    (hY : Y ∈ Su i) (hX0 : X ≠ 0) : ∃ T : Module.End K (Fin 8 → K), T * X = Y := by
  have hv : X (vac i) ≠ 0 := by
    intro h; apply hX0; refine LinearMap.ext fun x => ?_; simp [mem_Su_apply hi hX x, h]
  obtain ⟨m, hm⟩ := Function.ne_iff.mp hv
  refine ⟨LinearMap.smulRight ((X (vac i) m)⁻¹ • LinearMap.proj m) (Y (vac i)), ?_⟩
  refine LinearMap.ext fun x => ?_
  rw [Module.End.mul_apply, mem_Su_apply hi hX x, mem_Su_apply hi hY x]
  simp only [map_smul, LinearMap.smulRight_apply, LinearMap.smul_apply, LinearMap.proj_apply,
    smul_eq_mul, smul_smul]
  congr 1
  have hm' : X (vac i) m ≠ 0 := hm
  rw [inv_mul_cancel₀ hm', mul_one]

/-- **Furey's eight states are a basis** of `𝕆_K` (hence, via `SuEquiv`, of `S_u`). -/
theorem fock_linearIndependent (hi : i * i = -1) : LinearIndependent K (fock i) := by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  have e : ∀ m : Fin 8, (∑ k, g k • fock i k) m = 0 := fun m => by rw [hg]; rfl
  have e0 := e 0; have e1 := e 1; have e2 := e 2; have e3 := e 3
  have e4 := e 4; have e5 := e 5; have e6 := e 6; have e7 := e 7
  simp [Fin.sum_univ_eight, fock] at e0 e1 e2 e3 e4 e5 e6 e7
  have two : (2 : K) ≠ 0 := two_ne_zero
  have h7 : (16 : K) * g 7 = 0 := by linear_combination i * e0 - e1 + 8 * g 7 * hi
  have h5 : (8 : K) * g 5 = 0 := by linear_combination e2 - i * e4 + 4 * g 5 * hi
  have h6 : (8 : K) * g 6 = 0 := by linear_combination e3 - i * e7 + 4 * g 6 * hi
  have h4 : (8 : K) * g 4 = 0 := by linear_combination e5 - i * e6 + 4 * g 4 * hi
  have g7 : g 7 = 0 := (mul_eq_zero.mp h7).resolve_left (by norm_num)
  have g5 : g 5 = 0 := (mul_eq_zero.mp h5).resolve_left (by norm_num)
  have g6 : g 6 = 0 := (mul_eq_zero.mp h6).resolve_left (by norm_num)
  have g4 : g 4 = 0 := (mul_eq_zero.mp h4).resolve_left (by norm_num)
  have g0 : g 0 = 0 := by linear_combination e0 + 8 * i * g7
  have g2 : (2 : K) * g 2 = 0 := by linear_combination e4 - 4 * i * g5
  have g3 : (2 : K) * g 3 = 0 := by linear_combination e7 - 4 * i * g6
  have g1 : (2 : K) * g 1 = 0 := by linear_combination e6 - 4 * i * g4
  intro k
  fin_cases k
  · exact g0
  · exact (mul_eq_zero.mp g1).resolve_left two
  · exact (mul_eq_zero.mp g2).resolve_left two
  · exact (mul_eq_zero.mp g3).resolve_left two
  · exact g4
  · exact g5
  · exact g6
  · exact g7

/-! ## B. The `su(3)` action -/

/-- Base change of a ℚ-linear endomorphism of `𝕆_ℚ` to `𝕆_K`. -/
noncomputable def extD (D : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) : (Fin 8 → K) →ₗ[K] (Fin 8 → K) :=
  Matrix.mulVecLin ((LinearMap.toMatrix' D).map (algebraMap ℚ K))

theorem extD_map (D : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) (u : Fin 8 → ℚ) :
    extD D ((algebraMap ℚ K) ∘ u) = (algebraMap ℚ K) ∘ D u := by
  funext k
  simp only [extD, Matrix.mulVecLin_apply, Function.comp_apply]
  rw [← RingHom.map_mulVec, LinearMap.toMatrix'_mulVec]

theorem map_single (j : Fin 8) :
    (algebraMap ℚ K) ∘ (Pi.single j 1 : Fin 8 → ℚ) = Pi.single j 1 := by
  funext k; by_cases h : k = j <;> simp [Pi.single_apply, h]

/-- The octonion product as a `K`-bilinear map. -/
def omulₗ : (Fin 8 → K) →ₗ[K] (Fin 8 → K) →ₗ[K] (Fin 8 → K) :=
  LinearMap.mk₂ K omul omul_add_left omul_smul_left omul_add_right
    (fun c m n => omul_smul_right m c n)

/-- **Base change preserves the Leibniz rule.** -/
theorem extD_leibniz {D : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)} (hD : D ∈ Der𝕆)
    (u v : Fin 8 → K) :
    extD D (omul u v) = omul (extD D u) v + omul u (extD D v) := by
  have hleib : ∀ x y : Fin 8 → ℚ, D (octMul x y) = octMul (D x) y + octMul x (D y) := by
    intro x y; simpa using mem_ker_leibnizDefect_iff.mp hD x y
  have key : (omulₗ (K := K)).compr₂ (extD D) =
      (omulₗ (K := K)).comp (extD D) + (omulₗ (K := K)).compl₂ (extD D) := by
    refine LinearMap.ext_basis (Pi.basisFun K (Fin 8)) (Pi.basisFun K (Fin 8)) fun a b => ?_
    simp only [Pi.basisFun_apply, LinearMap.compr₂_apply, LinearMap.add_apply,
      LinearMap.comp_apply, LinearMap.compl₂_apply]
    simp only [omulₗ, LinearMap.mk₂_apply]
    rw [← map_single (K := K) a, ← map_single (K := K) b, omul_map, extD_map, extD_map,
      extD_map, omul_map, omul_map, hleib]
    funext k; simp
  have := LinearMap.congr_fun₂ key u v
  simpa [omulₗ] using this

/-- `stdIm` base-changes to `eOne`. -/
theorem map_stdIm : (algebraMap ℚ K) ∘ stdIm = (eOne : Fin 8 → K) := by
  funext k; fin_cases k <;> simp [stdIm, eOne]

theorem extD_one {D : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)} (hD : D ∈ Der𝕆) :
    extD D (Pi.single 0 1 : Fin 8 → K) = 0 := by
  rw [← map_single, extD_map, derivation_annihilates_one hD]; funext k; simp

theorem extD_eOne {D : Der𝕆} (hD : D ∈ su3 stdIm) : extD D.1 (eOne : Fin 8 → K) = 0 := by
  rw [← map_stdIm, extD_map, mem_su3_iff.mp hD]; funext k; simp

/-- **The colour algebra commutes with the `e₁`-complex structure** on `𝕆_K`. -/
theorem extD_comm_Le {D : Der𝕆} (hD : D ∈ su3 stdIm) (x : Fin 8 → K) :
    extD D.1 (omul eOne x) = omul eOne (extD D.1 x) := by
  rw [extD_leibniz D.2, extD_eOne hD]
  have : omul (0 : Fin 8 → K) x = 0 := by funext k; fin_cases k <;> simp [omul]
  rw [this, zero_add]

theorem vac_decomp : (vac i : Fin 8 → K) = Pi.single 0 1 + i • eOne := by
  funext k; fin_cases k <;> simp [vac, eOne]

theorem fock7_decomp : (fock i 7 : Fin 8 → K) = (-8 * i) • (Pi.single 0 1 : Fin 8 → K) + (-8 : K) • eOne := by
  funext k; fin_cases k <;> simp [fock, eOne]

/-- **Singlets**: `su(3)` kills `ν = Ω` (level 0). -/
theorem extD_su3_kills_fock0 {D : Der𝕆} (hD : D ∈ su3 stdIm) :
    extD D.1 (fock i 0 : Fin 8 → K) = 0 := by
  rw [fock_zero, vac_decomp, map_add, map_smul, extD_one D.2, extD_eOne hD]; simp

/-- **Singlets**: `su(3)` kills `e⁺` (level 3). -/
theorem extD_su3_kills_fock7 {D : Der𝕆} (hD : D ∈ su3 stdIm) :
    extD D.1 (fock i 7 : Fin 8 → K) = 0 := by
  rw [fock7_decomp, map_add, map_smul, map_smul, extD_one D.2, extD_eOne hD]; simp

/-- A derivation has no `e₀`-component on an imaginary unit (ℚ-side). -/
theorem der_comp0 {D : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)} (hD : D ∈ Der𝕆) (m : Fin 8)
    (hm : m ≠ 0) : D (Pi.single m 1) 0 = 0 := by
  have hleib := mem_ker_leibnizDefect_iff.mp hD (Pi.single m 1) (Pi.single m 1)
  simp only [octMulₗ_apply] at hleib
  have h1 := derivation_annihilates_one hD
  have hsq : octMul (Pi.single m 1) (Pi.single m 1) = -(Pi.single 0 1 : Fin 8 → ℚ) := by
    funext k; fin_cases m <;> fin_cases k <;> simp [octMul] <;> exact absurd rfl hm
  rw [hsq, map_neg, h1, neg_zero] at hleib
  have hc := congrFun hleib m
  set y := D (Pi.single m 1) with hy
  clear_value y
  fin_cases m
  · exact absurd rfl hm
  all_goals (simp [octMul] at hc; linarith)

/-- A derivation fixing `e₁` has no `e₁`-component on `e_m`, `m ≥ 2` (ℚ-side). -/
theorem der_comp1 {D : Der𝕆} (hD : D ∈ su3 stdIm) (m : Fin 8) (hm0 : m ≠ 0) (hm1 : m ≠ 1) :
    D.1 (Pi.single m 1) 1 = 0 := by
  have hl1 := mem_ker_leibnizDefect_iff.mp D.2 stdIm (Pi.single m 1)
  have hl2 := mem_ker_leibnizDefect_iff.mp D.2 (Pi.single m 1) stdIm
  simp only [octMulₗ_apply] at hl1 hl2
  have he : D.1 stdIm = 0 := mem_su3_iff.mp hD
  have hanti : octMul stdIm (Pi.single m 1) + octMul (Pi.single m 1) stdIm = 0 := by
    funext k; fin_cases m <;> fin_cases k <;> simp [octMul, stdIm] <;>
      first | exact absurd rfl hm0 | exact absurd rfl hm1
  have h := congrArg D.1 hanti
  rw [map_add, hl1, hl2, he, map_zero] at h
  have hc := congrFun h 0
  set y := D.1 (Pi.single m 1) with hy
  clear_value y
  fin_cases m
  · exact absurd rfl hm0
  · exact absurd rfl hm1
  all_goals (simp [octMul, stdIm] at hc; linarith)

theorem toMatrix'_entry (D : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) (r m : Fin 8) :
    LinearMap.toMatrix' D r m = D (Pi.single m 1) r := by
  rw [LinearMap.toMatrix'_apply]
  have e : (fun j' => if j' = m then (1 : ℚ) else 0) = Pi.single m 1 := by
    funext j'
    by_cases h : j' = m
    · subst h; simp
    · simp [Pi.single_apply, h]
  rw [e]

/-- The level subspaces of the imaginary part: `L(e₁) = s` on `Im 𝕆 ∩ span(e₂..e₇)`. -/
def levelSpace (s : K) : Set (Fin 8 → K) := {x | x 0 = 0 ∧ x 1 = 0 ∧ omul eOne x = s • x}

theorem fock_mem_level1 (hi : i * i = -1) (k : Fin 8) (hk : k = 1 ∨ k = 2 ∨ k = 3) :
    fock i k ∈ levelSpace i := by
  refine ⟨?_, ?_, ?_⟩
  · rcases hk with rfl | rfl | rfl <;> simp [fock]
  · rcases hk with rfl | rfl | rfl <;> simp [fock]
  · rw [Le_fock hi]; rcases hk with rfl | rfl | rfl <;> simp [level]

theorem fock_mem_level2 (hi : i * i = -1) (k : Fin 8) (hk : k = 4 ∨ k = 5 ∨ k = 6) :
    fock i k ∈ levelSpace (-i) := by
  refine ⟨?_, ?_, ?_⟩
  · rcases hk with rfl | rfl | rfl <;> simp [fock]
  · rcases hk with rfl | rfl | rfl <;> simp [fock]
  · rw [Le_fock hi]; rcases hk with rfl | rfl | rfl <;> simp [level, pow_succ, neg_smul]

/-- On a vector with `x₀ = x₁ = 0`, the base-changed colour derivation keeps `x₀ = x₁ = 0`. -/
theorem extD_su3_imag {D : Der𝕆} (hD : D ∈ su3 stdIm) {x : Fin 8 → K} (h0 : x 0 = 0)
    (h1 : x 1 = 0) : extD D.1 x 0 = 0 ∧ extD D.1 x 1 = 0 := by
  have c0 : ∀ m : Fin 8, m ≠ 0 → LinearMap.toMatrix' D.1 0 m = 0 := fun m hm => by
    rw [toMatrix'_entry]; exact der_comp0 D.2 m hm
  have c1 : ∀ m : Fin 8, m ≠ 0 → m ≠ 1 → LinearMap.toMatrix' D.1 1 m = 0 := fun m h0 h1 => by
    rw [toMatrix'_entry]; exact der_comp1 hD m h0 h1
  have hD0 : LinearMap.toMatrix' D.1 0 0 = 0 := by
    rw [toMatrix'_entry, derivation_annihilates_one D.2]; rfl
  constructor
  · simp only [extD, Matrix.mulVecLin_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_eight,
      Matrix.map_apply]
    rw [h0, h1, c0 2 (by decide), c0 3 (by decide), c0 4 (by decide), c0 5 (by decide),
      c0 6 (by decide), c0 7 (by decide)]
    simp
  · simp only [extD, Matrix.mulVecLin_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_eight,
      Matrix.map_apply]
    rw [h0, h1, c1 2 (by decide) (by decide), c1 3 (by decide) (by decide),
      c1 4 (by decide) (by decide), c1 5 (by decide) (by decide), c1 6 (by decide) (by decide),
      c1 7 (by decide) (by decide)]
    simp

/-- **`su(3)` preserves each level space** (levels 1 and 2 are `levelSpace i`,
`levelSpace (−i)`). -/
theorem extD_su3_mem_levelSpace {D : Der𝕆} (hD : D ∈ su3 stdIm) (s : K) {x : Fin 8 → K}
    (hx : x ∈ levelSpace s) : extD D.1 x ∈ levelSpace s := by
  obtain ⟨h0, h1, hL⟩ := hx
  obtain ⟨c0, c1⟩ := extD_su3_imag hD h0 h1
  refine ⟨c0, c1, ?_⟩
  rw [← extD_comm_Le hD, hL, map_smul]

/-! Two explicit members of `su3 e₁`, from the corpus 𝔤₂ basis. -/

theorem octDer6_mem : octDer 6 ∈ su3 stdIm := by
  rw [mem_su3_iff]; funext k
  fin_cases k <;> simp [octDer, octDerMat, stdIm, Matrix.mulVec, dotProduct, Fin.sum_univ_eight]

theorem octDer9_mem : octDer 9 ∈ su3 stdIm := by
  rw [mem_su3_iff]; funext k
  fin_cases k <;> simp [octDer, octDerMat, stdIm, Matrix.mulVec, dotProduct, Fin.sum_univ_eight]

theorem extD_octDer (k : Fin 14) :
    extD (K := K) (octDer k).1 = Matrix.mulVecLin ((octDerMat k).map (algebraMap ℚ K)) := by
  simp only [extD, octDer]
  rw [show Matrix.mulVecLin (octDerMat k) = Matrix.toLin' (octDerMat k) from rfl,
    LinearMap.toMatrix'_toLin']

/-- **The `su(3)`-invariant vectors are exactly `span(e₀, e₁)` = `span(ν, e⁺)`.** -/
theorem su3_invariant_iff (x : Fin 8 → K) :
    (∀ D : Der𝕆, D ∈ su3 stdIm → extD D.1 x = 0) ↔
      ∀ m : Fin 8, m ≠ 0 → m ≠ 1 → x m = 0 := by
  constructor
  · intro h
    have h6 := h _ octDer6_mem
    have h9 := h _ octDer9_mem
    rw [extD_octDer] at h6 h9
    have a := fun k => congrFun h6 k
    have b := fun k => congrFun h9 k
    have a2 := a 2; have a4 := a 4; have a5 := a 5; have a6 := a 6
    have b2 := b 2; have b3 := b 3; have b4 := b 4; have b7 := b 7
    simp [octDerMat, Matrix.mulVec, dotProduct, Fin.sum_univ_eight] at a2 a4 a5 a6 b2 b3 b4 b7
    clear h h6 h9 a b
    intro m hm0 hm1
    fin_cases m
    · exact absurd rfl hm0
    · exact absurd rfl hm1
    all_goals (first | exact a2 | exact a4 | exact a5 | exact a6 | exact b2 | exact b4)
  · intro h D hD
    have hx : x = x 0 • (Pi.single 0 1 : Fin 8 → K) + x 1 • eOne := by
      funext m
      fin_cases m <;> simp [eOne] <;> exact h _ (by decide) (by decide)
    rw [hx, map_add, map_smul, map_smul, extD_one D.2, extD_eOne hD]; simp

/-! ### B′. Irreducibility of the two triplets

Each level space is spanned by its three Fock vectors (`level1_decomp`, `level2_decomp`), and
every nonzero `su(3)`-stable subspace of it contains all three (`level1_irreducible`,
`level2_irreducible`). The argument is the classical weight argument written out with five
explicit members of `su3 e₁` from the corpus `𝔤₂` basis: two Cartan elements (`octDer 7`,
`octDer 10`) act diagonally with eigenvalues `0, ±i`, so `x + H(H x)` projects onto a single
weight line; two root elements (`octDer 6`, `octDer 11`) then move between the three lines. -/

/-- **Abstract weight argument.** Let `W` be stable under `H₁ H₂ E F`, where the `Hⱼ` square to
`−1` or vanish on the lines `u₁ u₂ u₃` as stated and `E`, `F` connect `u₁ ↔ u₂ ↔ u₃`. Then any
nonzero `a u₁ + b u₂ + c u₃ ∈ W` forces `u₁, u₂, u₃ ∈ W`. -/
theorem triplet_core {V : Type*} [AddCommGroup V] [Module K V] (W : Submodule K V)
    (H₁ H₂ E F : V →ₗ[K] V) (hH₁ : ∀ w ∈ W, H₁ w ∈ W) (hH₂ : ∀ w ∈ W, H₂ w ∈ W)
    (hE : ∀ w ∈ W, E w ∈ W) (hF : ∀ w ∈ W, F w ∈ W) (u₁ u₂ u₃ : V)
    (h11 : H₁ (H₁ u₁) = -u₁) (h12 : H₁ (H₁ u₂) = -u₂) (h13 : H₁ u₃ = 0)
    (h21 : H₂ u₁ = 0) (h22 : H₂ (H₂ u₂) = -u₂) (h23 : H₂ (H₂ u₃) = -u₃)
    (hE1 : E u₁ = -u₂) (hE2 : E u₂ = u₁) (hF2 : F u₂ = u₃) (hF3 : F u₃ = -u₂)
    (a b c : K) (hx : a • u₁ + b • u₂ + c • u₃ ∈ W) (h0 : a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) :
    u₁ ∈ W ∧ u₂ ∈ W ∧ u₃ ∈ W := by
  set x := a • u₁ + b • u₂ + c • u₃ with hxdef
  have hc : c • u₃ ∈ W := by
    have e : x + H₁ (H₁ x) = c • u₃ := by
      simp only [hxdef, map_add, map_smul, h11, h12, h13, map_zero, smul_zero, add_zero]
      module
    rw [← e]; exact W.add_mem hx (hH₁ _ (hH₁ _ hx))
  have ha : a • u₁ ∈ W := by
    have e : x + H₂ (H₂ x) = a • u₁ := by
      simp only [hxdef, map_add, map_smul, h21, h22, h23, map_zero, smul_zero, zero_add]
      module
    rw [← e]; exact W.add_mem hx (hH₂ _ (hH₂ _ hx))
  have hb : b • u₂ ∈ W := by
    have e : x - a • u₁ - c • u₃ = b • u₂ := by rw [hxdef]; module
    rw [← e]; exact W.sub_mem (W.sub_mem hx ha) hc
  have from2 : u₂ ∈ W → u₁ ∈ W ∧ u₂ ∈ W ∧ u₃ ∈ W := fun h2 =>
    ⟨hE2 ▸ hE _ h2, h2, hF2 ▸ hF _ h2⟩
  rcases h0 with h | h | h
  · have h1 : u₁ ∈ W := (W.smul_mem_iff h).mp ha
    apply from2
    have := W.neg_mem (hE _ h1); rwa [hE1, neg_neg] at this
  · exact from2 ((W.smul_mem_iff h).mp hb)
  · have h3 : u₃ ∈ W := (W.smul_mem_iff h).mp hc
    apply from2
    have := W.neg_mem (hF _ h3); rwa [hF3, neg_neg] at this

theorem octDer7_mem : octDer 7 ∈ su3 stdIm := by
  rw [mem_su3_iff]; funext k
  fin_cases k <;> simp [octDer, octDerMat, stdIm, Matrix.mulVec, dotProduct, Fin.sum_univ_eight]

theorem octDer10_mem : octDer 10 ∈ su3 stdIm := by
  rw [mem_su3_iff]; funext k
  fin_cases k <;> simp [octDer, octDerMat, stdIm, Matrix.mulVec, dotProduct, Fin.sum_univ_eight]

theorem octDer11_mem : octDer 11 ∈ su3 stdIm := by
  rw [mem_su3_iff]; funext k
  fin_cases k <;> simp [octDer, octDerMat, stdIm, Matrix.mulVec, dotProduct, Fin.sum_univ_eight]

/-- The action of the five chosen colour derivations on the six quark Fock vectors. -/
theorem octDer_fock_action (hi : i * i = -1) :
    extD (K := K) (octDer 7).1 (fock i 1) = i • fock i 1 ∧
    extD (K := K) (octDer 7).1 (fock i 2) = (-i) • fock i 2 ∧
    extD (K := K) (octDer 7).1 (fock i 3) = 0 ∧
    extD (K := K) (octDer 10).1 (fock i 1) = 0 ∧
    extD (K := K) (octDer 10).1 (fock i 2) = (-i) • fock i 2 ∧
    extD (K := K) (octDer 10).1 (fock i 3) = i • fock i 3 ∧
    extD (K := K) (octDer 6).1 (fock i 1) = -fock i 2 ∧
    extD (K := K) (octDer 6).1 (fock i 2) = fock i 1 ∧
    extD (K := K) (octDer 11).1 (fock i 2) = fock i 3 ∧
    extD (K := K) (octDer 11).1 (fock i 3) = -fock i 2 ∧
    extD (K := K) (octDer 7).1 (fock i 4) = (-i) • fock i 4 ∧
    extD (K := K) (octDer 7).1 (fock i 5) = i • fock i 5 ∧
    extD (K := K) (octDer 7).1 (fock i 6) = 0 ∧
    extD (K := K) (octDer 10).1 (fock i 4) = 0 ∧
    extD (K := K) (octDer 10).1 (fock i 5) = i • fock i 5 ∧
    extD (K := K) (octDer 10).1 (fock i 6) = (-i) • fock i 6 ∧
    extD (K := K) (octDer 6).1 (fock i 4) = -fock i 5 ∧
    extD (K := K) (octDer 6).1 (fock i 5) = fock i 4 ∧
    extD (K := K) (octDer 11).1 (fock i 5) = fock i 6 ∧
    extD (K := K) (octDer 11).1 (fock i 6) = -fock i 5 := by
  have h2 : i ^ 2 = -1 := by rw [sq]; exact hi
  simp only [extD_octDer]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    funext m <;> fin_cases m <;>
    simp [octDerMat, Matrix.mulVec, dotProduct, Fin.sum_univ_eight, fock] <;>
    (try ring_nf) <;> (try simp only [h2]) <;> (try ring_nf)

theorem sq_smul_self (hi : i * i = -1) (s : K) (hs : s = i ∨ s = -i) (v : Fin 8 → K) :
    s • s • v = -v := by
  rw [smul_smul]
  have : s * s = -1 := by rcases hs with rfl | rfl <;> simp [hi]
  rw [this, neg_one_smul]

/-- **Level 1 is spanned by `d̄ʳ, d̄ᵍ, d̄ᵇ`** (Fock vectors 1–3). -/
theorem level1_decomp (hi : i * i = -1) {x : Fin 8 → K} (hx : x ∈ levelSpace i) :
    x = (x 6 / 2) • fock i 1 + (x 4 / 2) • fock i 2 + (x 7 / 2) • fock i 3 := by
  obtain ⟨h0, h1, hL⟩ := hx
  have e2 := congrFun hL 2; have e3 := congrFun hL 3; have e5 := congrFun hL 5
  simp [omul, eOne] at e2 e3 e5
  have r2 : x 2 = i * x 4 := by linear_combination i * e2 + x 2 * hi
  have r3 : x 3 = i * x 7 := by linear_combination i * e3 + x 3 * hi
  have r5 : x 5 = i * x 6 := by linear_combination i * e5 + x 5 * hi
  funext m
  fin_cases m <;> simp [fock, h0, h1] <;>
    first | ring1 | linear_combination r2 | linear_combination r3 | linear_combination r5

/-- **Level 2 is spanned by `uʳ, uᵍ, uᵇ`** (Fock vectors 4–6). -/
theorem level2_decomp (hi : i * i = -1) {x : Fin 8 → K} (hx : x ∈ levelSpace (-i)) :
    x = (x 5 / 4) • fock i 4 + (x 2 / 4) • fock i 5 + (x 3 / 4) • fock i 6 := by
  obtain ⟨h0, h1, hL⟩ := hx
  have e4 := congrFun hL 4; have e6 := congrFun hL 6; have e7 := congrFun hL 7
  simp [omul, eOne] at e4 e6 e7
  have r4 : x 4 = i * x 2 := by linear_combination (-i) * e4 + x 4 * hi
  have r6 : x 6 = i * x 5 := by linear_combination (-i) * e6 + x 6 * hi
  have r7 : x 7 = i * x 3 := by linear_combination (-i) * e7 + x 7 * hi
  funext m
  fin_cases m <;> simp [fock, h0, h1] <;>
    first | ring1 | linear_combination r4 | linear_combination r6 | linear_combination r7

/-- An `su(3)`-stable subspace, as a hypothesis. -/
def Su3Stable (W : Submodule K (Fin 8 → K)) : Prop :=
  ∀ D : Der𝕆, D ∈ su3 stdIm → ∀ w ∈ W, extD D.1 w ∈ W

/-- **The triplet `3` (level 1) is irreducible**: every `su(3)`-stable subspace containing a
nonzero vector of level 1 contains all of `d̄ʳ, d̄ᵍ, d̄ᵇ`, hence (`level1_decomp`) the whole
level. -/
theorem level1_irreducible (hi : i * i = -1) (W : Submodule K (Fin 8 → K)) (hW : Su3Stable W)
    {x : Fin 8 → K} (hxW : x ∈ W) (hxL : x ∈ levelSpace i) (hx0 : x ≠ 0) :
    fock i 1 ∈ W ∧ fock i 2 ∈ W ∧ fock i 3 ∈ W := by
  obtain ⟨a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, -⟩ := octDer_fock_action (K := K) hi
  have hd := level1_decomp hi hxL
  refine triplet_core W _ _ _ _ (hW _ octDer7_mem) (hW _ octDer10_mem) (hW _ octDer6_mem)
    (hW _ octDer11_mem) _ _ _ ?_ ?_ a3 a4 ?_ ?_ a7 a8 a9 a10 (x 6 / 2) (x 4 / 2) (x 7 / 2) (by rw [← hd]; exact hxW) ?_
  · rw [a1, map_smul, a1]; exact sq_smul_self hi _ (Or.inl rfl) _
  · rw [a2, map_smul, a2]; exact sq_smul_self hi _ (Or.inr rfl) _
  · rw [a5, map_smul, a5]; exact sq_smul_self hi _ (Or.inr rfl) _
  · rw [a6, map_smul, a6]; exact sq_smul_self hi _ (Or.inl rfl) _
  · by_contra h
    push_neg at h
    apply hx0
    rw [hd, h.1, h.2.1, h.2.2]; simp

/-- **The triplet `3̄` (level 2) is irreducible**, likewise, for `uʳ, uᵍ, uᵇ`. -/
theorem level2_irreducible (hi : i * i = -1) (W : Submodule K (Fin 8 → K)) (hW : Su3Stable W)
    {x : Fin 8 → K} (hxW : x ∈ W) (hxL : x ∈ levelSpace (-i)) (hx0 : x ≠ 0) :
    fock i 4 ∈ W ∧ fock i 5 ∈ W ∧ fock i 6 ∈ W := by
  obtain ⟨-, -, -, -, -, -, -, -, -, -, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10⟩ :=
    octDer_fock_action (K := K) hi
  have hd := level2_decomp hi hxL
  refine triplet_core W _ _ _ _ (hW _ octDer7_mem) (hW _ octDer10_mem) (hW _ octDer6_mem)
    (hW _ octDer11_mem) _ _ _ ?_ ?_ a3 a4 ?_ ?_ a7 a8 a9 a10 (x 5 / 4) (x 2 / 4) (x 3 / 4) (by rw [← hd]; exact hxW) ?_
  · rw [a1, map_smul, a1]; exact sq_smul_self hi _ (Or.inr rfl) _
  · rw [a2, map_smul, a2]; exact sq_smul_self hi _ (Or.inl rfl) _
  · rw [a5, map_smul, a5]; exact sq_smul_self hi _ (Or.inl rfl) _
  · rw [a6, map_smul, a6]; exact sq_smul_self hi _ (Or.inr rfl) _
  · by_contra h
    push_neg at h
    apply hx0
    rw [hd, h.1, h.2.1, h.2.2]; simp

/-! ## C. The forced-embedding test -/

variable (i) in
/-- The canonical `ℤ/2`-grading of `S_u ≅ 𝕆_K`: `G = i · L(e₁)`. -/
def G (x : Fin 8 → K) : Fin 8 → K := i • omul eOne x

theorem G_sq (hi : i * i = -1) (x : Fin 8 → K) : G i (G i x) = x := by
  funext k; fin_cases k <;> simp [G, omul, eOne] <;> linear_combination (-(x _)) * hi

/-- **`G = (−1)^N`** on Furey's eight states. -/
theorem G_fock (hi : i * i = -1) (k : Fin 8) :
    G i (fock i k) = ((-1 : K) ^ level k) • fock i k := by
  rw [G, Le_fock hi, smul_smul]
  congr 1
  rw [pow_succ]; linear_combination (-((-1 : K) ^ level k)) * hi

/-- The opposite root negates the grading (Galois). -/
theorem G_neg_root (x : Fin 8 → K) : G (-i) x = -G i x := by simp [G]

theorem G_smul (c : K) (x : Fin 8 → K) : G i (c • x) = c • G i x := by
  simp only [G, omul_smul_right, smul_smul, mul_comm]

/-- The `S_d` vacuum `Ω' = vac(−i)` is `G`-ODD, while the `S_u` vacuum is `G`-even. -/
theorem G_vacD (hi : i * i = -1) : G i (vacD i) = -vacD i := by
  funext k; fin_cases k <;> simp [G, vacD, vac, omul, eOne] <;> linear_combination hi

/-- **Colour-blind data can only land in the lepton singlets.** Any `K`-linear map from a
module with trivial `su(3)` action that is `su(3)`-equivariant takes values in
`span(ν, e⁺)`, i.e. has zero quark-level (1, 2) components. -/
theorem colourBlind_lands_in_singlets {M : Type*} [AddCommGroup M] [Module K M]
    (f : M →ₗ[K] (Fin 8 → K)) (hcol : ∀ D : Der𝕆, D ∈ su3 stdIm → ∀ m, extD D.1 (f m) = 0)
    (m : M) : ∀ k : Fin 8, k ≠ 0 → k ≠ 1 → f m k = 0 :=
  (su3_invariant_iff (f m)).mp fun D hD => hcol D hD m

/-- **Forced chirality embedding — unique up to a scalar per line.** If such an `f` also
intertwines a tower grading `J` with `G`, the `J = +1` line goes into `K·ν` and the `J = −1`
line into `K·e⁺`. -/
theorem forced_chirality_embedding (hi : i * i = -1) {M : Type*} [AddCommGroup M] [Module K M]
    (J : M →ₗ[K] M) (f : M →ₗ[K] (Fin 8 → K))
    (hcol : ∀ D : Der𝕆, D ∈ su3 stdIm → ∀ m, extD D.1 (f m) = 0)
    (hJ : ∀ m, f (J m) = G i (f m)) (m : M) :
    (J m = m → ∃ c : K, f m = c • fock i 0) ∧ (J m = -m → ∃ c : K, f m = c • fock i 7) := by
  have hs := colourBlind_lands_in_singlets f hcol m
  set x := f m with hxdef
  have hx : x = x 0 • (Pi.single 0 1 : Fin 8 → K) + x 1 • eOne := by
    funext k
    fin_cases k <;> simp [eOne] <;> exact hs _ (by decide) (by decide)
  have hG : G i x = (-(i * x 1)) • (Pi.single 0 1 : Fin 8 → K) + (i * x 0) • eOne := by
    conv_lhs => rw [hx]
    funext k; fin_cases k <;> simp [G, omul, eOne] <;> ring
  constructor
  · intro hJm
    have hfix : G i x = x := by rw [← hJ, hJm]
    have e0 := congrFun hfix 0
    rw [hG] at e0; simp [eOne] at e0
    refine ⟨x 0, ?_⟩
    rw [hx]; funext k; fin_cases k <;> simp [fock, eOne]
    first | linear_combination i * e0 + x 1 * hi | linear_combination -(i * e0 + x 1 * hi) |
      linear_combination (-i) * e0 - x 1 * hi | linear_combination i * e0 - x 1 * hi
  · intro hJm
    have hneg : G i x = -x := by rw [← hJ, hJm, map_neg]
    have e0 := congrFun hneg 0
    rw [hG] at e0; simp [eOne] at e0
    refine ⟨-(x 1) / 8, ?_⟩
    rw [hx]; funext k; fin_cases k <;> simp [fock, eOne]
    all_goals first
      | ring1
      | linear_combination e0
      | linear_combination -e0
      | linear_combination (norm := ring1) e0 - x 1 * i * mul_inv_cancel₀ (by norm_num : (8 : K) ≠ 0)
      | linear_combination (norm := ring1) -e0 - x 1 * i * mul_inv_cancel₀ (by norm_num : (8 : K) ≠ 0)
      | linear_combination (norm := ring1) e0 + x 1 * i * mul_inv_cancel₀ (by norm_num : (8 : K) ≠ 0)
      | linear_combination (norm := ring1) -e0 + x 1 * i * mul_inv_cancel₀ (by norm_num : (8 : K) ≠ 0)

/-- **Flavour obstruction.** No chirality-blind (`G`-commuting) operator carries the `S_u`
vacuum onto a nonzero multiple of the `S_d` vacuum: Furey's `S_u ↔ S_d` exchange is `G`-odd,
whereas the tower flavour flip `σ ↔ σ⁻¹` fixes both eigenlines (is `J`-even). -/
theorem flavour_obstruction (hi : i * i = -1) (T : (Fin 8 → K) →ₗ[K] (Fin 8 → K))
    (hT : ∀ x, T (G i x) = G i (T x)) (c : K) (h : T (vac i) = c • vacD i) : c = 0 := by
  have hv : G i (vac i) = vac i := by
    have := G_fock hi 0; simpa [level, fock_zero] using this
  have h1 : G i (T (vac i)) = T (vac i) := by rw [← hT, hv]
  rw [h, G_smul, G_vacD hi] at h1
  have h2 := congrFun h1 0
  simp [vacD, vac] at h2
  first
    | exact h2
    | (have h3 : (2 : K) * c = 0 := by linear_combination -h2
       exact (mul_eq_zero.mp h3).resolve_left two_ne_zero)
    | (have h3 : (2 : K) * c = 0 := by linear_combination h2
       exact (mul_eq_zero.mp h3).resolve_left two_ne_zero)

/-- **The tower's chirality selector cannot see the root `i`.** The left line is selected
by `|eigenvalue| > 1` (`LeftLineDefinition`), which needs an ORDERED field, and an ordered
field has no square root of `−1`. So tower data lives over an ordered subfield, is fixed by
`i ↦ −i`, while `G` changes sign (`G_neg_root`): no tower structure breaks the swap. -/
theorem no_sqrt_neg_one_of_ordered {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]
    (j : F) : j * j ≠ -1 := by
  intro h
  have := mul_self_nonneg j
  rw [h] at this
  linarith

/-! ## The colour triplet `K³` and the colour bridge (bean `qou-z4wf`)

The triplet kernel `tripK` of a derivation in `su3 e₁` is its matrix on the level-1 basis
`f₁, f₂, f₃`. It defines `psi`, the action of `su3 e₁` on `K³`: `ℚ`-linear, bracket-preserving,
injective and traceless. The `K`-Lie span of its image contains the four Chevalley vectors, so the
octonion colour algebra instantiates `JimboColour.ColourBridgeQ` (`colourBridgeQ_octonion`). -/

open QOU.StandardModel.JimboColour

theorem extD_comp (A B : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) :
    extD (K := K) (A ∘ₗ B) = extD A ∘ₗ extD B := by
  apply LinearMap.pi_ext'
  intro j
  apply LinearMap.ext_ring
  simp only [LinearMap.comp_apply, LinearMap.coe_single]
  rw [← map_single (K := K) j, extD_map, extD_map, extD_map]
  rfl

theorem extD_add (A B : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) :
    extD (K := K) (A + B) = extD A + extD B := by
  apply LinearMap.pi_ext'
  intro j
  apply LinearMap.ext_ring
  simp only [LinearMap.comp_apply, LinearMap.coe_single, LinearMap.add_apply]
  rw [← map_single (K := K) j, extD_map, extD_map, extD_map]
  funext k; simp

theorem extD_smul (r : ℚ) (A : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) :
    extD (K := K) (r • A) = (r : K) • extD A := by
  apply LinearMap.pi_ext'
  intro j
  apply LinearMap.ext_ring
  simp only [LinearMap.comp_apply, LinearMap.coe_single, LinearMap.smul_apply]
  rw [← map_single (K := K) j, extD_map, extD_map]
  funext k; simp


/-- The colour triplet's Fock indices `1, 2, 3` (level 1). -/
def tIdx : Fin 3 → Fin 8 := ![1, 2, 3]

/-- Coordinates on level 1 in the basis `fock 1, fock 2, fock 3` (`level1_decomp`). -/
def tCoord (x : Fin 8 → K) : Fin 3 → K := ![x 6 / 2, x 4 / 2, x 7 / 2]

variable (i) in
/-- The triplet kernel of a ℚ-linear endomorphism: column `b` is the level-1 coordinate
vector of `extD A (fock (b+1))`. -/
noncomputable def tripK (A : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) (a b : Fin 3) : K :=
  tCoord (extD A (fock i (tIdx b))) a

theorem tCoord_fock (a b : Fin 3) :
    tCoord (fock i (tIdx b) : Fin 8 → K) a = if a = b then 1 else 0 := by
  fin_cases a <;> fin_cases b <;> simp [tCoord, fock, tIdx]

theorem extD_fock_expand (hi : i * i = -1) {D : Der𝕆} (hD : D ∈ su3 stdIm) (b : Fin 3) :
    extD D.1 (fock i (tIdx b) : Fin 8 → K) = ∑ a, tripK i D.1 a b • fock i (tIdx a) := by
  have hmem := extD_su3_mem_levelSpace (K := K) hD i
    (fock_mem_level1 hi (tIdx b) (by fin_cases b <;> simp [tIdx]))
  rw [level1_decomp hi hmem]
  simp [Fin.sum_univ_three, tripK, tCoord, tIdx]

theorem tripK_comp (hi : i * i = -1) (A : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) {D : Der𝕆}
    (hD : D ∈ su3 stdIm) (a b : Fin 3) :
    tripK i (A ∘ₗ D.1) a b = ∑ c, tripK i A a c * tripK i D.1 c b := by
  unfold tripK
  rw [extD_comp, LinearMap.comp_apply, extD_fock_expand hi hD b]
  simp only [map_sum, map_smul]
  simp only [tCoord, Fin.sum_univ_three]
  fin_cases a <;> simp [tripK, tCoord, tIdx, fock] <;> ring

/-- Real and imaginary partners in the triplet: `L(e₁) e_{pP b} = e_{pQ b}`. -/
def pP : Fin 3 → Fin 8 := ![5, 2, 3]
def pQ : Fin 3 → Fin 8 := ![6, 4, 7]

omit [CharZero K] in
theorem fock_tIdx_eq (b : Fin 3) :
    (fock i (tIdx b) : Fin 8 → K) =
      (2 * i) • (Pi.single (pP b) (1 : K) : Fin 8 → K) + (2 : K) • (Pi.single (pQ b) (1 : K) : Fin 8 → K) := by
  funext k; fin_cases b <;> fin_cases k <;> simp [fock, tIdx, pP, pQ]

/-- **The triplet kernel in ℚ-coordinates**: `tripK A a b = i·A_{pQ a, pP b} + A_{pQ a, pQ b}`. -/
theorem tripK_eq (A : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) (a b : Fin 3) :
    tripK i A a b =
      i * (A (Pi.single (pP b) 1) (pQ a) : K) + (A (Pi.single (pQ b) 1) (pQ a) : K) := by
  unfold tripK
  rw [fock_tIdx_eq, map_add, map_smul, map_smul, ← map_single (K := K) (pP b),
    ← map_single (K := K) (pQ b), extD_map, extD_map]
  fin_cases a <;> simp [tCoord, pQ] <;> ring

theorem tripK_add (A B : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) (a b : Fin 3) :
    tripK i (A + B) a b = tripK i A a b + tripK i B a b := by
  simp only [tripK_eq, LinearMap.add_apply, Pi.add_apply, Rat.cast_add]; ring

theorem tripK_sub (A B : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) (a b : Fin 3) :
    tripK i (A - B) a b = tripK i A a b - tripK i B a b := by
  simp only [tripK_eq, LinearMap.sub_apply, Pi.sub_apply, Rat.cast_sub]; ring

theorem tripK_smul (r : ℚ) (A : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)) (a b : Fin 3) :
    tripK i (r • A) a b = (r : K) * tripK i A a b := by
  simp only [tripK_eq, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, Rat.cast_mul]; ring

/-- **The triplet kernel is a Lie homomorphism** on the colour algebra. -/
theorem tripK_bracket (hi : i * i = -1) {D D' : Der𝕆} (hD : D ∈ su3 stdIm)
    (hD' : D' ∈ su3 stdIm) (a b : Fin 3) :
    tripK i (bracketDer D D').1 a b =
      ∑ c, tripK i D.1 a c * tripK i D'.1 c b - ∑ c, tripK i D'.1 a c * tripK i D.1 c b := by
  rw [bracketDer_coe, tripK_sub, tripK_comp hi _ hD', tripK_comp hi _ hD]

/-- `1` and `i` are independent over `ℚ`. -/
theorem rat_pair_eq_zero (hi : i * i = -1) (r s : ℚ) (h : i * (r : K) + (s : K) = 0) :
    r = 0 ∧ s = 0 := by
  by_cases hr : r = 0
  · subst hr; simp at h; exact ⟨rfl, h⟩
  · exfalso
    have hrK : (r : K) ≠ 0 := by exact_mod_cast hr
    have hiq : i = ((-s / r : ℚ) : K) := by
      push_cast; rw [eq_div_iff hrK]; linear_combination h
    have hsq : ((-s / r) * (-s / r) : ℚ) = -1 := by
      have : (((-s / r) * (-s / r) : ℚ) : K) = ((-1 : ℚ) : K) := by
        rw [Rat.cast_mul, ← hiq, hi]; simp
      exact_mod_cast this
    nlinarith [mul_self_nonneg (-s / r)]

/-- A derivation has no `e_m`-component on `e_m`, `m ≠ 0` (ℚ-side). -/
theorem der_compSelf {D : (Fin 8 → ℚ) →ₗ[ℚ] (Fin 8 → ℚ)} (hD : D ∈ Der𝕆) (m : Fin 8)
    (hm : m ≠ 0) : D (Pi.single m 1) m = 0 := by
  have hleib := mem_ker_leibnizDefect_iff.mp hD (Pi.single m 1) (Pi.single m 1)
  simp only [octMulₗ_apply] at hleib
  have h1 := derivation_annihilates_one hD
  have hsq : octMul (Pi.single m 1) (Pi.single m 1) = -(Pi.single 0 1 : Fin 8 → ℚ) := by
    funext k; fin_cases m <;> fin_cases k <;> simp [octMul] <;> exact absurd rfl hm
  rw [hsq, map_neg, h1, neg_zero] at hleib
  have hc := congrFun hleib 0
  set y := D (Pi.single m 1) with hy
  clear_value y
  fin_cases m
  · exact absurd rfl hm
  all_goals (simp [octMul] at hc; first | exact (show y 1 = 0 by linarith) | exact (show y 2 = 0 by linarith) | exact (show y 3 = 0 by linarith) | exact (show y 4 = 0 by linarith) | exact (show y 5 = 0 by linarith) | exact (show y 6 = 0 by linarith) | exact (show y 7 = 0 by linarith))

/-- **The colour algebra is unimodular on the triplet** (ℚ-side): the Leibniz rule on
`e₂ · e₃ = e₅`, read in the `e₆` component, gives `D_{42} + D_{73} + D_{65} = 0`. -/
theorem der_su3_trace {D : Der𝕆} (hD : D ∈ su3 stdIm) :
    D.1 (Pi.single 2 1) 4 + D.1 (Pi.single 3 1) 7 + D.1 (Pi.single 5 1) 6 = 0 := by
  have hl := mem_ker_leibnizDefect_iff.mp D.2 (Pi.single 2 1) (Pi.single 3 1)
  simp only [octMulₗ_apply] at hl
  have he : octMul (Pi.single 2 1) (Pi.single 3 1) = (Pi.single 5 1 : Fin 8 → ℚ) := by
    funext k; fin_cases k <;> simp [octMul]
  rw [he] at hl
  have hc := congrFun hl 6
  have a0 := der_comp0 D.2 2 (by decide); have b0 := der_comp0 D.2 3 (by decide)
  have a1 := der_comp1 hD 2 (by decide) (by decide)
  have b1 := der_comp1 hD 3 (by decide) (by decide)
  simp [octMul] at hc
  linarith

/-- **The triplet kernel of a colour derivation is traceless.** -/
theorem tripK_trace {D : Der𝕆} (hD : D ∈ su3 stdIm) : ∑ a, tripK i D.1 a a = 0 := by
  simp only [Fin.sum_univ_three, tripK_eq]
  have ht := der_su3_trace hD
  have h4 := der_compSelf D.2 4 (by decide)
  have h6 := der_compSelf D.2 6 (by decide)
  have h7 := der_compSelf D.2 7 (by decide)
  show i * (D.1 (Pi.single 5 1) 6 : K) + (D.1 (Pi.single 6 1) 6 : K) +
      (i * (D.1 (Pi.single 2 1) 4 : K) + (D.1 (Pi.single 4 1) 4 : K)) +
      (i * (D.1 (Pi.single 3 1) 7 : K) + (D.1 (Pi.single 7 1) 7 : K)) = 0
  rw [h4, h6, h7]
  have htK : ((D.1 (Pi.single 2 1) 4 + D.1 (Pi.single 3 1) 7 + D.1 (Pi.single 5 1) 6 : ℚ) : K)
      = 0 := by rw [ht]; simp
  push_cast at htK
  linear_combination i * htK

theorem Le_single_pP (b : Fin 3) : Le (Pi.single (pP b) 1) = Pi.single (pQ b) 1 := by
  funext k; fin_cases b <;> fin_cases k <;> simp [Le, stdIm, octMul, pP, pQ]

theorem Le_apply_pQ (z : Fin 8 → ℚ) (a : Fin 3) : Le z (pQ a) = z (pP a) := by
  fin_cases a <;> simp [Le, stdIm, octMul, pP, pQ]

theorem Le_apply_pP (z : Fin 8 → ℚ) (a : Fin 3) : Le z (pP a) = -z (pQ a) := by
  fin_cases a <;> simp [Le, stdIm, octMul, pP, pQ]

theorem vec_eq_zero_of {y : Fin 8 → ℚ} (h0 : y 0 = 0) (h1 : y 1 = 0)
    (hP : ∀ a, y (pP a) = 0) (hQ : ∀ a, y (pQ a) = 0) : y = 0 := by
  funext k
  fin_cases k
  · exact h0
  · exact h1
  · exact hP 1
  · exact hP 2
  · exact hQ 1
  · exact hP 0
  · exact hQ 0
  · exact hQ 2

/-- **Faithfulness**: a colour derivation with vanishing triplet kernel is zero. -/
theorem eq_zero_of_tripK (hi : i * i = -1) {D : Der𝕆} (hD : D ∈ su3 stdIm)
    (h : ∀ a b, tripK i D.1 a b = 0) : D = 0 := by
  have hPQ : ∀ a b, D.1 (Pi.single (pP b) 1) (pQ a) = 0 ∧
      D.1 (Pi.single (pQ b) 1) (pQ a) = 0 := fun a b =>
    rat_pair_eq_zero hi _ _ (by rw [← tripK_eq]; exact h a b)
  have hcomm : ∀ b, D.1 (Pi.single (pQ b) 1) = Le (D.1 (Pi.single (pP b) 1)) := fun b => by
    rw [← Le_single_pP]
    exact LinearMap.congr_fun (su3_comp_Le_eq_Le_comp hD) _
  have hne0 : ∀ a, pP a ≠ 0 ∧ pP a ≠ 1 := fun a => by fin_cases a <;> decide
  have hP : ∀ b, D.1 (Pi.single (pP b) 1) = 0 := fun b =>
    vec_eq_zero_of (der_comp0 D.2 _ (hne0 b).1) (der_comp1 hD _ (hne0 b).1 (hne0 b).2)
      (fun a => by rw [← Le_apply_pQ (D.1 (Pi.single (pP b) 1)) a, ← hcomm]; exact (hPQ a b).2) (fun a => (hPQ a b).1)
  have hQ : ∀ b, D.1 (Pi.single (pQ b) 1) = 0 := fun b => by rw [hcomm, hP, map_zero]
  have hone : D.1 (Pi.single 1 1) = 0 := by
    have : (Pi.single 1 1 : Fin 8 → ℚ) = stdIm := by funext k; fin_cases k <;> simp [stdIm]
    rw [this]; exact mem_su3_iff.mp hD
  apply Subtype.ext
  show D.1 = 0
  apply LinearMap.pi_ext'
  intro j
  apply LinearMap.ext_ring
  simp only [LinearMap.comp_apply, LinearMap.coe_single, LinearMap.zero_comp,
    LinearMap.zero_apply]
  fin_cases j
  · exact derivation_annihilates_one D.2
  · exact hone
  · exact hP 1
  · exact hP 2
  · exact hQ 1
  · exact hP 0
  · exact hQ 0
  · exact hQ 2

variable (i) in
/-- The triplet action of the colour stabilizer on `K³`. -/
noncomputable def psi (D : ↥(su3 stdIm)) : Module.End K (Fin 3 → K) := kerEnd (tripK i D.1.1)

theorem psi_bracket (hi : i * i = -1) (D D' : ↥(su3 stdIm)) :
    psi i ⟨bracketDer D.1 D'.1, bracketDer_mem_su3 D.2 D'.2⟩ = ⁅psi i D, psi i D'⁆ := by
  unfold psi
  rw [kerEnd_lie]
  congr 1
  funext a b
  exact tripK_bracket hi D.2 D'.2 a b

theorem psi_add (D D' : ↥(su3 stdIm)) : psi i (D + D') = psi i D + psi i D' := by
  unfold psi
  rw [kerEnd_add]
  congr 1
  funext a b
  exact tripK_add _ _ a b

theorem psi_smul (r : ℚ) (D : ↥(su3 stdIm)) : psi i (r • D) = (r : K) • psi i D := by
  unfold psi
  rw [kerEnd_smul]
  congr 1
  funext a b
  exact tripK_smul r _ a b

theorem psi_injective (hi : i * i = -1) : Function.Injective (psi i) := by
  intro D D' h
  have hk := kerEnd_injective h
  have h0 := eq_zero_of_tripK hi (D - D').2 (fun a b => by
    show tripK i (D.1.1 - D'.1.1) a b = 0
    rw [tripK_sub, congrFun (congrFun hk a) b, sub_self])
  exact sub_eq_zero.mp (Subtype.ext h0)

theorem psi_mem_slEnd (D : ↥(su3 stdIm)) : psi i D ∈ slEnd K := by
  show LinearMap.trace K (Fin 3 → K) (kerEnd (tripK i D.1.1)) = 0
  rw [trace_kerEnd]
  exact tripK_trace D.2

variable (i) in
/-- The `K`-Lie span of the triplet action. -/
noncomputable def colourSpan : LieSubalgebra K (Module.End K (Fin 3 → K)) :=
  LieSubalgebra.lieSpan K _ (Set.range (psi i))

theorem psi_mem_colourSpan (D : ↥(su3 stdIm)) : psi i D ∈ colourSpan i :=
  LieSubalgebra.subset_lieSpan ⟨D, rfl⟩

theorem colourSpan_le_slEnd : colourSpan i ≤ slEnd K := by
  rw [colourSpan, LieSubalgebra.lieSpan_le]
  rintro _ ⟨D, rfl⟩
  exact psi_mem_slEnd D

theorem tripK7 (hi : i * i = -1) : tripK i (octDer 7).1 = dgK ![i, -i, 0] := by
  obtain ⟨h1, h2, h3, -⟩ := octDer_fock_action (K := K) hi
  funext a b
  fin_cases b
  · show tCoord (extD (octDer 7).1 (fock i 1)) a = _
    rw [h1]; fin_cases a <;> simp [tCoord, fock, dgK] <;> ring
  · show tCoord (extD (octDer 7).1 (fock i 2)) a = _
    rw [h2]; fin_cases a <;> simp [tCoord, fock, dgK] <;> ring
  · show tCoord (extD (octDer 7).1 (fock i 3)) a = _
    rw [h3]; fin_cases a <;> simp [tCoord, dgK]

theorem tripK10 (hi : i * i = -1) : tripK i (octDer 10).1 = dgK ![0, -i, i] := by
  obtain ⟨-, -, -, h1, h2, h3, -⟩ := octDer_fock_action (K := K) hi
  funext a b
  fin_cases b
  · show tCoord (extD (octDer 10).1 (fock i 1)) a = _
    rw [h1]; fin_cases a <;> simp [tCoord, dgK]
  · show tCoord (extD (octDer 10).1 (fock i 2)) a = _
    rw [h2]; fin_cases a <;> simp [tCoord, fock, dgK] <;> ring
  · show tCoord (extD (octDer 10).1 (fock i 3)) a = _
    rw [h3]; fin_cases a <;> simp [tCoord, fock, dgK] <;> ring

theorem tripK6_col (hi : i * i = -1) (a : Fin 3) :
    tripK i (octDer 6).1 a 0 = ![0, -1, 0] a ∧ tripK i (octDer 6).1 a 1 = ![1, 0, 0] a := by
  obtain ⟨-, -, -, -, -, -, h1, h2, -⟩ := octDer_fock_action (K := K) hi
  constructor
  · show tCoord (extD (octDer 6).1 (fock i 1)) a = _
    rw [h1]; fin_cases a <;> simp [tCoord, fock]
  · show tCoord (extD (octDer 6).1 (fock i 2)) a = _
    rw [h2]; fin_cases a <;> simp [tCoord, fock]

theorem tripK11_col (hi : i * i = -1) (a : Fin 3) :
    tripK i (octDer 11).1 a 1 = ![0, 0, 1] a ∧ tripK i (octDer 11).1 a 2 = ![0, -1, 0] a := by
  obtain ⟨-, -, -, -, -, -, -, -, h1, h2, -⟩ := octDer_fock_action (K := K) hi
  constructor
  · show tCoord (extD (octDer 11).1 (fock i 2)) a = _
    rw [h1]; fin_cases a <;> simp [tCoord, fock]
  · show tCoord (extD (octDer 11).1 (fock i 3)) a = _
    rw [h2]; fin_cases a <;> simp [tCoord, fock]

theorem i_pow (hi : i * i = -1) : i ^ 2 = -1 ∧ i ^ 3 = -i ∧ i ^ 4 = 1 ∧ i ^ 5 = i := by
  have h2 : i ^ 2 = -1 := by rw [sq]; exact hi
  refine ⟨h2, ?_, ?_, ?_⟩
  · rw [pow_succ, h2]; ring
  · rw [show (4 : ℕ) = 2 * 2 from rfl, pow_mul, h2]; ring
  · rw [show (5 : ℕ) = 2 * 2 + 1 from rfl, pow_succ, pow_mul, h2]; ring

theorem chevE0_mem (hi : i * i = -1) : chevE 0 ∈ colourSpan i := by
  obtain ⟨h2, h3, h4, h5⟩ := i_pow hi
  have hA : kerEnd (dgK ![i, -i, 0]) ∈ colourSpan i := by
    rw [← tripK7 hi]; exact psi_mem_colourSpan ⟨octDer 7, octDer7_mem⟩
  have hY : kerEnd (tripK i (octDer 6).1) ∈ colourSpan i :=
    psi_mem_colourSpan ⟨octDer 6, octDer6_mem⟩
  have := kerEnd_poly_mem _ _ _ hA hY (2 * i / 24) (1 / 24) (2 * i / 24) (1 / 24)
  show kerEnd (eK 0) ∈ _
  convert this using 2
  funext a b
  have hc := tripK6_col (K := K) hi a
  obtain ⟨hc0, hc1⟩ := hc
  fin_cases a <;> fin_cases b <;> (try simp at hc0 hc1) <;>
    first
    | (simp [eK, hc0, hc1]; done)
    | (simp [eK, hc0, hc1]; ring_nf; done)
    | (simp [eK, hc0, hc1]; ring_nf; simp [h2, h3, h4, h5]; done)
    | (simp [eK, hc0, hc1]; ring_nf; simp [h2, h3, h4, h5]; ring_nf; done)

theorem chevF0_mem (hi : i * i = -1) : chevF 0 ∈ colourSpan i := by
  obtain ⟨h2, h3, h4, h5⟩ := i_pow hi
  have hA : kerEnd (dgK ![i, -i, 0]) ∈ colourSpan i := by
    rw [← tripK7 hi]; exact psi_mem_colourSpan ⟨octDer 7, octDer7_mem⟩
  have hY : kerEnd (tripK i (octDer 6).1) ∈ colourSpan i :=
    psi_mem_colourSpan ⟨octDer 6, octDer6_mem⟩
  have := kerEnd_poly_mem _ _ _ hA hY (2 * i / 24) (-1 / 24) (2 * i / 24) (-1 / 24)
  show kerEnd (fK 0) ∈ _
  convert this using 2
  funext a b
  obtain ⟨hc0, hc1⟩ := tripK6_col (K := K) hi a
  fin_cases a <;> fin_cases b <;> (try simp at hc0 hc1) <;>
    first
    | (simp [eK, fK, hc0, hc1]; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; simp [h2, h3, h4, h5]; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; simp [h2, h3, h4, h5]; ring_nf; done)

theorem chevE1_mem (hi : i * i = -1) : chevE 1 ∈ colourSpan i := by
  obtain ⟨h2, h3, h4, h5⟩ := i_pow hi
  have hA : kerEnd (dgK ![0, -i, i]) ∈ colourSpan i := by
    rw [← tripK10 hi]; exact psi_mem_colourSpan ⟨octDer 10, octDer10_mem⟩
  have hY : kerEnd (tripK i (octDer 11).1) ∈ colourSpan i :=
    psi_mem_colourSpan ⟨octDer 11, octDer11_mem⟩
  have := kerEnd_poly_mem _ _ _ hA hY (2 * i / 24) (-1 / 24) (2 * i / 24) (-1 / 24)
  show kerEnd (eK 1) ∈ _
  convert this using 2
  funext a b
  obtain ⟨hc0, hc1⟩ := tripK11_col (K := K) hi a
  fin_cases a <;> fin_cases b <;> (try simp at hc0 hc1) <;>
    first
    | (simp [eK, fK, hc0, hc1]; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; simp [h2, h3, h4, h5]; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; simp [h2, h3, h4, h5]; ring_nf; done)

theorem chevF1_mem (hi : i * i = -1) : chevF 1 ∈ colourSpan i := by
  obtain ⟨h2, h3, h4, h5⟩ := i_pow hi
  have hA : kerEnd (dgK ![0, -i, i]) ∈ colourSpan i := by
    rw [← tripK10 hi]; exact psi_mem_colourSpan ⟨octDer 10, octDer10_mem⟩
  have hY : kerEnd (tripK i (octDer 11).1) ∈ colourSpan i :=
    psi_mem_colourSpan ⟨octDer 11, octDer11_mem⟩
  have := kerEnd_poly_mem _ _ _ hA hY (2 * i / 24) (1 / 24) (2 * i / 24) (1 / 24)
  show kerEnd (fK 1) ∈ _
  convert this using 2
  funext a b
  obtain ⟨hc0, hc1⟩ := tripK11_col (K := K) hi a
  fin_cases a <;> fin_cases b <;> (try simp at hc0 hc1) <;>
    first
    | (simp [eK, fK, hc0, hc1]; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; simp [h2, h3, h4, h5]; done)
    | (simp [eK, fK, hc0, hc1]; ring_nf; simp [h2, h3, h4, h5]; ring_nf; done)

/-- The octonion colour triplet is a colour bridge. -/
instance colourBridgeQ_octonion [Fact (i * i = -1)] : ColourBridgeQ K (colourSpan i) :=
  ⟨⟨(colourSpan i).incl, fun _ _ h => Subtype.ext h, fun j => by
    have hi : i * i = -1 := Fact.out
    fin_cases j
    · exact ⟨⟨⟨_, chevE0_mem hi⟩, rfl⟩, ⟨⟨_, chevF0_mem hi⟩, rfl⟩⟩
    · exact ⟨⟨⟨_, chevE1_mem hi⟩, rfl⟩, ⟨⟨_, chevF1_mem hi⟩, rfl⟩⟩⟩⟩

/-- **The colour span is all of `sl₃(K)`.** -/
theorem colourSpan_eq_slEnd (hi : i * i = -1) : colourSpan i = slEnd K :=
  le_antisymm colourSpan_le_slEnd (slEnd_le_of_chev _
    (fun j => by fin_cases j; exacts [chevE0_mem hi, chevE1_mem hi])
    (fun j => by fin_cases j; exacts [chevF0_mem hi, chevF1_mem hi]))

/-- `sl₃(K)` has dimension `8`. -/
theorem finrank_slEnd :
    Module.finrank K (slEnd K).toSubmodule = 8 := by
  have hsurj : Function.Surjective (LinearMap.trace K (Fin 3 → K)) := by
    intro c
    refine ⟨(c / 3) • LinearMap.id, ?_⟩
    rw [map_smul, LinearMap.trace_id]
    simp
  have hker : (slEnd K).toSubmodule = LinearMap.ker (LinearMap.trace K (Fin 3 → K)) := by
    ext f; rfl
  have h := LinearMap.finrank_range_add_finrank_ker (LinearMap.trace K (Fin 3 → K))
  rw [LinearMap.range_eq_top.mpr hsurj, finrank_top, Module.finrank_self,
    Module.finrank_linearMap, Module.finrank_fin_fun] at h
  norm_num at h
  rw [hker]
  exact Nat.add_left_cancel (h.trans (by norm_num : (9 : ℕ) = 1 + 8))

theorem psi_sum {ι : Type*} (s : Finset ι) (f : ι → ↥(su3 stdIm)) :
    psi i (∑ k ∈ s, f k) = ∑ k ∈ s, psi i (f k) :=
  map_sum (AddMonoidHom.mk' (psi i) psi_add) f s

/-- **The `K`-extension of the triplet action is faithful.** The images of a `ℚ`-basis of `su3 e₁`
are `K`-linearly independent, so `K ⊗ su3 e₁ ≅ sl₃(K)`. -/
theorem psi_basis_linearIndependent (hi : i * i = -1) {ι : Type*} [Fintype ι]
    (b : Module.Basis ι ℚ ↥(su3 stdIm)) : LinearIndependent K (fun k => psi i (b k)) := by
  set P := Submodule.span K (Set.range (fun k => psi i (b k))) with hP
  have hrange : ∀ D, psi i D ∈ P := by
    intro D
    rw [← b.sum_repr D, psi_sum]
    refine Submodule.sum_mem _ fun k _ => ?_
    rw [psi_smul]
    exact P.smul_mem _ (Submodule.subset_span ⟨k, rfl⟩)
  let PL : LieSubalgebra K (Module.End K (Fin 3 → K)) :=
    { P with
      lie_mem' := by
        intro x y hx hy
        induction hx using Submodule.span_induction with
        | mem x hx =>
          induction hy using Submodule.span_induction with
          | mem y hy =>
            obtain ⟨k, rfl⟩ := hx; obtain ⟨l, rfl⟩ := hy
            rw [← psi_bracket hi]; exact hrange _
          | zero => simp
          | add y z _ _ h1 h2 => rw [lie_add]; exact P.add_mem h1 h2
          | smul c y _ h => rw [lie_smul]; exact P.smul_mem c h
        | zero => simp
        | add x z _ _ h1 h2 => rw [add_lie]; exact P.add_mem h1 h2
        | smul c x _ h => rw [smul_lie]; exact P.smul_mem c h }
  have hle : slEnd K ≤ PL := by
    rw [← colourSpan_eq_slEnd hi, colourSpan, LieSubalgebra.lieSpan_le]
    rintro _ ⟨D, rfl⟩; exact hrange D
  have hge : P ≤ (slEnd K).toSubmodule := by
    rw [hP, Submodule.span_le]
    rintro _ ⟨k, rfl⟩; exact psi_mem_slEnd _
  have hPeq : P = (slEnd K).toSubmodule := le_antisymm hge (fun x hx => hle hx)
  have h8 : Module.finrank ℚ ↥(su3 stdIm) = 8 := by
    have : stdIm = (Pi.single 1 1 : Fin 8 → ℚ) := by funext k; fin_cases k <;> simp [stdIm]
    rw [this]; exact finrank_su3_e1
  rw [linearIndependent_iff_card_eq_finrank_span, Set.finrank, ← hP, hPeq, finrank_slEnd,
    ← Module.finrank_eq_card_basis b, h8]

/-- **The matching with the tower triplet is unique up to a scalar.** An endomorphism of `K³`
commuting with the whole colour action `psi i` is a scalar: the centraliser of the action is a Lie
subalgebra containing `colourSpan i`, hence the Chevalley vectors, so Schur's lemma
(`eq_smul_one_of_commute_chev`) applies. -/
theorem eq_smul_one_of_commute_psi (hi : i * i = -1) (A : Module.End K (Fin 3 → K))
    (h : ∀ D, A ∘ₗ psi i D = psi i D ∘ₗ A) : A = A (Pi.single 0 1) 0 • 1 := by
  let S : LieSubalgebra K (Module.End K (Fin 3 → K)) :=
    { carrier := {x | A ∘ₗ x = x ∘ₗ A}
      add_mem' := fun {x y} hx hy => by
        simp only [Set.mem_setOf_eq] at *
        rw [LinearMap.comp_add, LinearMap.add_comp, hx, hy]
      zero_mem' := by simp
      smul_mem' := fun c x hx => by
        simp only [Set.mem_setOf_eq] at *
        rw [LinearMap.comp_smul, LinearMap.smul_comp, hx]
      lie_mem' := fun {x y} hx hy => by
        simp only [Set.mem_setOf_eq] at *
        have hxy : A ∘ₗ (x ∘ₗ y) = (x ∘ₗ y) ∘ₗ A := by
          rw [← LinearMap.comp_assoc, hx, LinearMap.comp_assoc, hy, LinearMap.comp_assoc]
        have hyx : A ∘ₗ (y ∘ₗ x) = (y ∘ₗ x) ∘ₗ A := by
          rw [← LinearMap.comp_assoc, hy, LinearMap.comp_assoc, hx, LinearMap.comp_assoc]
        rw [Ring.lie_def, Module.End.mul_eq_comp, Module.End.mul_eq_comp, LinearMap.comp_sub,
          LinearMap.sub_comp, hxy, hyx] }
  have hle : colourSpan i ≤ S := by
    rw [colourSpan, LieSubalgebra.lieSpan_le]
    rintro _ ⟨D, rfl⟩
    exact h D
  refine eq_smul_one_of_commute_chev A (fun j => ?_) (fun j => ?_)
  · exact hle (by fin_cases j; exacts [chevE0_mem hi, chevE1_mem hi])
  · exact hle (by fin_cases j; exacts [chevF0_mem hi, chevF1_mem hi])

/-- **The triplets for `i` and `-i` are inequivalent (3 versus 3̄).** A linear map intertwining the
actions `psi i` and `psi (-i)` on the two Cartan derivations `octDer 7`, `octDer 10` is zero: their
joint eigenvalues `(i,0), (-i,-i), (0,i)` and `(-i,0), (i,i), (0,-i)` never agree. -/
theorem intertwine_conj_eq_zero (hi : i * i = -1) (A : Module.End K (Fin 3 → K))
    (h7 : A ∘ₗ psi i ⟨octDer 7, octDer7_mem⟩ = psi (-i) ⟨octDer 7, octDer7_mem⟩ ∘ₗ A)
    (h10 : A ∘ₗ psi i ⟨octDer 10, octDer10_mem⟩ = psi (-i) ⟨octDer 10, octDer10_mem⟩ ∘ₗ A) :
    A = 0 := by
  have hi' : -i * -i = -1 := by rw [neg_mul_neg]; exact hi
  have hi0 : i ≠ 0 := by rintro rfl; simp at hi
  have hneg : -i - i ≠ 0 := fun h => hi0 (by linear_combination -h / 2)
  have hA := eq_kerEnd_self A
  set k : Fin 3 → Fin 3 → K := fun a b => A (Pi.single b 1) a with hk
  have key : ∀ l m : Fin 3 → Fin 3 → K, A ∘ₗ kerEnd l = kerEnd m ∘ₗ A →
      ∀ a b, kerMul k l a b = kerMul m k a b := by
    intro l m hlm a b
    rw [hA, kerEnd_comp, kerEnd_comp] at hlm
    exact congrFun (congrFun (kerEnd_injective hlm) a) b
  have e7 := key _ _ (by have := h7; simp only [psi, tripK7 hi, tripK7 hi'] at this; exact this)
  have e10 := key _ _ (by have := h10; simp only [psi, tripK10 hi, tripK10 hi'] at this; exact this)
  have hz : ∀ a b, k a b = 0 := by
    intro a b
    have u := e7 a b
    have v := e10 a b
    simp [kerMul, dgK] at u v
    have u' : k a b * (![i, -i, 0] b - ![-i, i, 0] a) = 0 := by rw [mul_sub, u]; ring
    have v' : k a b * (![0, -i, i] b - ![0, i, -i] a) = 0 := by rw [mul_sub, v]; ring
    fin_cases a <;> fin_cases b <;> simp [hi0, hneg] at u' v' ⊢ <;> first | exact u' | exact v'
  rw [hA]; ext v c; simp [kerEnd_apply, hz]
/-- Furey's level-2 Fock indices `4, 5, 6`: the up-quark triplet (charge `2/3`), arXiv:1611.09182 §6.8. -/
def t2Idx : Fin 3 → Fin 8 := ![4, 5, 6]

/-- **The `-i` level-1 triplet is the `+i` level-2 triplet.** Each level-1 Fock vector built
with `-i` is `-i/2` times the level-2 Fock vector built with `i`. -/
theorem fock_neg_tIdx (hi : i * i = -1) (b : Fin 3) :
    (fock (-i) (tIdx b) : Fin 8 → K) = (-i / 2) • fock i (t2Idx b) := by
  funext m
  fin_cases b <;> fin_cases m <;> simp [fock, tIdx, t2Idx] <;> ring_nf <;> simp [sq, hi]

/-- **`psi (-i)` is the colour action on Furey's up-quark triplet.** In the basis
`fock i 4, fock i 5, fock i 6` of level 2, `su3 e₁` acts by the kernel `tripK (-i)`. With
`intertwine_conj_eq_zero`, the level-1 (anti-down) and level-2 (up) triplets are inequivalent:
3̄ versus 3. -/
theorem extD_level2_expand (hi : i * i = -1) {D : Der𝕆} (hD : D ∈ su3 stdIm) (b : Fin 3) :
    extD D.1 (fock i (t2Idx b) : Fin 8 → K) =
      ∑ a, tripK (-i) D.1 a b • fock i (t2Idx a) := by
  have hi' : -i * -i = -1 := by rw [neg_mul_neg]; exact hi
  have hc : (-i / 2 : K) ≠ 0 := by
    have : i ≠ 0 := by rintro rfl; simp at hi
    simpa [neg_div, div_eq_zero_iff] using this
  have h := extD_fock_expand (i := -i) hi' hD b
  simp only [fock_neg_tIdx hi, map_smul, smul_comm (tripK (-i) D.1 _ b) (-i / 2 : K),
    ← Finset.smul_sum] at h
  exact smul_right_injective _ hc h
/-- **The octonion colour algebra on the three-strand state space (`colour_three_strand`).**
Bean `qou-z4wf`. `D ↦ lie3End (psi i D)`, the action of `su3 e₁` on `(K³)^{⊗3}` by
`x ⊗ 1 ⊗ 1 + 1 ⊗ x ⊗ 1 + 1 ⊗ 1 ⊗ x`, is injective and bracket-preserving, and every image commutes
with both strand crossings `Ř₁`, `Ř₂` of the tower at `q = 1`. At generic `q` the commuting
operators are the iterated Jimbo coproducts (`jimbo_three_strand_commutes`), whose `q = 1` face this
is (`qDelta2_classical`). -/
theorem colour_three_strand (hi : i * i = -1) :
    Function.Injective (fun D : ↥(su3 stdIm) => lie3End (psi i D)) ∧
    (∀ D D' : ↥(su3 stdIm), lie3End (psi i ⟨bracketDer D.1 D'.1, bracketDer_mem_su3 D.2 D'.2⟩) =
      ⁅lie3End (psi i D), lie3End (psi i D')⁆) ∧
    ∀ D : ↥(su3 stdIm), rc1End 1 1 ∘ₗ lie3End (psi i D) = lie3End (psi i D) ∘ₗ rc1End 1 1 ∧
      rc2End 1 1 ∘ₗ lie3End (psi i D) = lie3End (psi i D) ∘ₗ rc2End 1 1 := by
  refine ⟨fun D D' h => psi_injective hi (lie3End_injective ?_ h), fun D D' => ?_,
    fun D => lie3End_commutes_of_mem_slEnd (psi_mem_slEnd D)⟩
  · intro r hr
    exact (mul_eq_zero.mp hr).resolve_left three_ne_zero
  · rw [psi_bracket hi, LieHom.map_lie]

/-- **The rank-3 case of the restated colour conjecture.** On a pure colour strand `K³`
(no fibre gauge operators), the octonion colour algebra acts on `(K³)^{⊗3}` by an injective
Lie map commuting with both crossings `Ř₁`, `Ř₂` at `q = 1`. -/
theorem colourCrossingGauge_rank_three (hi : i * i = -1) :
    CrossingGaugeCompatible K (colourSpan i) (Fin 3 × Fin 3 × Fin 3 → K)
      (rc1End 1 1) (rc2End 1 1) (Empty.elim : Empty → Module.End K _) := by
  refine ⟨lie3End.comp (colourSpan i).incl, ?_, fun x => ?_⟩
  · intro x y h
    have h3 : ∀ r : K, (3 : K) * r = 0 → r = 0 :=
      fun r hr => (mul_eq_zero.mp hr).resolve_left three_ne_zero
    exact Subtype.ext (lie3End_injective h3 h)
  · obtain ⟨h1, h2⟩ := lie3End_commutes_of_mem_slEnd (colourSpan_le_slEnd x.2)
    exact ⟨h1, h2, fun e => e.elim⟩

end Field

end QOU.Eightfold.FureyIdeal
