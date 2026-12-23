import QOU.Transcendental.MathlibExt.LinkVolume.IdealLowerBound
import QOU.Transcendental.HyperbolicVolume.Ideal.IVolShape
import QOU.Core.HyperbolicVolume.ParabolicColours

/-!
# The simplicial volume of the Borromean block is at least `8 G / v₃`

Archimedean step: T3 borromean_le_linkVol

The nucleon block is the braid `(σ₀ σ₁⁻¹)³`, whose closure is the Borromean rings. The vectors of
`ParabolicColours` give a parabolic representation of its group over the Gaussian integers. The 24
ideal tetrahedra at the crossings have total signed volume `8 G`, with `G` Catalan's constant: this
is the hyperbolic volume of the complement of the Borromean rings. So `8 G ≤ v₃ · linkVol`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LinkVolume

open MathlibExt.LinkVolumeClass MathlibExt.BraidBlocks MathlibExt.CrossingChains
  QOU.HyperbolicVolume MathlibExt.GateChains
open BlochWignerLobachevsky IdealTetrahedronConcavity QOU.Archimedean.FiveTermProof
open ClausenFunctionMathlibFiller (Catalan_constant)

/-- The Borromean block: the braid `(σ₀ σ₁⁻¹)³` on three strands. -/
def borromean : Block := ⟨2, borWord, by simp [Valid, borWord]⟩

/-- The point at infinity of a vector over the Gaussian integers. -/
def pt (v : Vec GaussianInt) : Option ℂ :=
  if v.b = 0 then none else some (GaussianInt.toComplex v.a / GaussianInt.toComplex v.b)

/-- Matrices over the Gaussian integers as complex matrices. -/
abbrev toSL : SLtwo GaussianInt →* SL2 := mapSL GaussianInt.toComplex

theorem pt_smul (g : SLtwo GaussianInt) {v : Vec GaussianInt} (hv : v ≠ ⟨0, 0⟩) :
    pt (g • v) = smulB (toSL g) (pt v) := by
  have h0 : ∀ z : GaussianInt, GaussianInt.toComplex z = 0 ↔ z = 0 :=
    fun z => GaussianInt.toComplex_eq_zero
  by_cases hb : v.b = 0
  · have ha : v.a ≠ 0 := fun h => hv (Vec.ext h hb)
    rw [pt, pt, if_pos hb, smulB_none, smul_a, smul_b, hb]
    simp only [mul_zero, add_zero, toSL, mapSL, MonoidHom.coe_mk, OneHom.coe_mk, ent_mkSL, e10_ofE,
      e00_ofE, h0, mul_eq_zero, ha, or_false, map_mul]
    split_ifs with h
    · rfl
    · rw [mul_div_mul_right _ _ (by rwa [Ne, h0])]
  · have hb' : GaussianInt.toComplex v.b ≠ 0 := by rwa [Ne, h0]
    rw [pt, pt, if_neg hb, smulB_some, smul_a, smul_b]
    simp only [toSL, mapSL, MonoidHom.coe_mk, OneHom.coe_mk, ent_mkSL, e10_ofE, e00_ofE, e01_ofE,
      e11_ofE]
    have h1 : GaussianInt.toComplex (Mat2.e10 (ent g)) * (GaussianInt.toComplex v.a /
        GaussianInt.toComplex v.b) + GaussianInt.toComplex (Mat2.e11 (ent g))
        = GaussianInt.toComplex (Mat2.e10 (ent g) * v.a + Mat2.e11 (ent g) * v.b)
          / GaussianInt.toComplex v.b := by
      rw [map_add, map_mul, map_mul]; field_simp
    have h2 : GaussianInt.toComplex (Mat2.e00 (ent g)) * (GaussianInt.toComplex v.a /
        GaussianInt.toComplex v.b) + GaussianInt.toComplex (Mat2.e01 (ent g))
        = GaussianInt.toComplex (Mat2.e00 (ent g) * v.a + Mat2.e01 (ent g) * v.b)
          / GaussianInt.toComplex v.b := by
      rw [map_add, map_mul, map_mul]; field_simp
    rw [h1, h2]
    simp only [div_eq_zero_iff, hb', or_false, h0]
    split_ifs with h
    · rfl
    · rw [div_div_div_cancel_right₀ hb']

/-- Proportional vectors give the same point. -/
theorem pt_eq {u v : Vec GaussianInt} (hu : u ≠ ⟨0, 0⟩) (hv : v ≠ ⟨0, 0⟩) (h : dt u v = 0) :
    pt u = pt v := by
  have h' : u.a * v.b = u.b * v.a := sub_eq_zero.1 h
  by_cases hub : u.b = 0
  · have ha : u.a ≠ 0 := fun h => hu (Vec.ext h hub)
    rw [hub, zero_mul] at h'
    rw [pt, pt, if_pos hub, if_pos ((mul_eq_zero.1 h').resolve_left ha)]
  · have hvb : v.b ≠ 0 := by
      intro hvb
      rw [hvb, mul_zero] at h'
      exact hv (Vec.ext ((mul_eq_zero.1 h'.symm).resolve_left hub) hvb)
    rw [pt, pt, if_neg hub, if_neg hvb, Option.some_inj, div_eq_div_iff (by rwa [Ne, GaussianInt.toComplex_eq_zero])
      (by rwa [Ne, GaussianInt.toComplex_eq_zero]), ← map_mul, ← map_mul, h', mul_comm]

/-- The volume of a simplex in the list of `borromean_cells`. -/
theorem iVol_of_good {p u v w : Vec GaussianInt} (h : Good p u v w) (hu : u ≠ ⟨0, 0⟩)
    (hv : v ≠ ⟨0, 0⟩) (hw : w ≠ ⟨0, 0⟩) :
    iVol ![pt p, pt u, pt v, pt w] = chi u v w * Catalan_constant := by
  obtain ⟨rfl, ⟨h0, h⟩ | ⟨bu, bv, bw, huv, h⟩⟩ := h
  · have hp : (⟨1, 0⟩ : Vec GaussianInt) ≠ ⟨0, 0⟩ := by decide
    have key : ¬ Function.Injective ![pt ⟨1, 0⟩, pt u, pt v, pt w] := by
      intro hi
      rcases h with h | h | h | h | h | h
      · exact absurd (hi (a₁ := 0) (a₂ := 1) (pt_eq hp hu h)) (by decide)
      · exact absurd (hi (a₁ := 0) (a₂ := 2) (pt_eq hp hv h)) (by decide)
      · exact absurd (hi (a₁ := 0) (a₂ := 3) (pt_eq hp hw h)) (by decide)
      · exact absurd (hi (a₁ := 1) (a₂ := 2) (pt_eq hu hv h)) (by decide)
      · exact absurd (hi (a₁ := 1) (a₂ := 3) (pt_eq hu hw h)) (by decide)
      · exact absurd (hi (a₁ := 2) (a₂ := 3) (pt_eq hv hw h)) (by decide)
    rw [(iVol_symmetry _).1 key, h0]; simp
  · have nz : ∀ {z : GaussianInt}, z ≠ 0 → GaussianInt.toComplex z ≠ 0 :=
      fun h => by rwa [Ne, GaussianInt.toComplex_eq_zero]
    have hi : ∀ e : ℤ, GaussianInt.toComplex ⟨0, e⟩ = e * Complex.I := fun e => by
      simp [GaussianInt.toComplex_def]
    have hbu := nz bu; have hbv := nz bv; have hbw := nz bw
    have e : pt ⟨1, 0⟩ = none := by simp [pt]
    rw [e, pt, pt, pt, if_neg bu, if_neg bv, if_neg bw]
    set a := GaussianInt.toComplex u.a / GaussianInt.toComplex u.b with ha
    set b := GaussianInt.toComplex v.a / GaussianInt.toComplex v.b with hb
    set c := GaussianInt.toComplex w.a / GaussianInt.toComplex w.b with hc
    have hab : a ≠ b := by
      intro h
      rw [ha, hb, div_eq_div_iff hbu hbv, ← map_mul, ← map_mul,
        GaussianInt.toComplex_inj] at h
      apply huv
      rw [dt]; linear_combination -h
    have hN : GaussianInt.toComplex (shN u v w) = (c - a) *
        (GaussianInt.toComplex u.b * GaussianInt.toComplex v.b * GaussianInt.toComplex w.b) := by
      rw [ha, hc, shN, dt]; simp only [map_mul, map_sub]; field_simp
    have hD : GaussianInt.toComplex (shD u v w) = (b - a) *
        (GaussianInt.toComplex u.b * GaussianInt.toComplex v.b * GaussianInt.toComplex w.b) := by
      rw [ha, hb, shD, dt]; simp only [map_mul, map_sub]; field_simp
    have hne := mul_ne_zero (mul_ne_zero hbu hbv) hbw
    obtain ⟨h1, h2, h3⟩ := iVol_infty_shape (w := c) hab
    have hchi : chi u v w = 0 ∨ chi u v w = 1 ∨ chi u v w = -1 := by
      rw [chi]; split_ifs <;> simp
    rcases h with ⟨hc0, h⟩ | ⟨h0, h⟩
    · have h' := congrArg GaussianInt.toComplex h
      rw [map_mul, hi, hN, hD, ← mul_assoc (_ * Complex.I)] at h'
      have h'' := mul_right_cancel₀ hne h'
      rcases hchi with hχ | hχ | hχ <;> rw [hχ] at h'' ⊢
      · exact absurd hχ hc0
      · rw [h1 (by rw [h'']; push_cast; ring)]; simp
      · rw [h2 (by rw [h'']; push_cast; ring)]; simp
    · have h' := congrArg GaussianInt.toComplex h
      rw [map_neg, hN, hD, ← neg_mul] at h'
      rw [h3 (mul_right_cancel₀ hne h'), h0]; simp

/-- The matrix of a vector, as a point of the set of all elements of `SL₂(ℂ)`. -/
def matPt (v : Vec GaussianInt) : (full SL2).Pts := ⟨toSL (par v), trivial⟩

theorem borVec_ne (k : ℕ) : borVec k ≠ ⟨0, 0⟩ := by
  rw [borVec]; split_ifs <;> decide

/-- **The Borromean block.** The sum of the signed volumes of the ideal tetrahedra at its crossings is
`8 G`, for a parabolic representation of its group, and so `8 G ≤ v₃ · linkVol`. -/
theorem borromean_le_linkVol : (∃ (ρ : LinkGroup borromean.N borromean.w →* SL2)
      (f : (mer borromean.N borromean.w).Pts → Option ℂ),
      (∀ k, ρ (x borromean.N borromean.w k) = toSL (par (borVec k))) ∧
      (∀ g y, f (g • y) = smulB (ρ g) (f y)) ∧ (∀ y, smulB (ρ y.1) (f y) = f y) ∧
      repVol borromean f = 8 * Catalan_constant) ∧
    8 * Catalan_constant ≤ blochD ωReg * linkVol borromean := by
  letI : MulAction SL2 (Option ℂ) :=
    { smul := smulB, one_smul := smulB_one, mul_smul := smulB_mul }
  -- the representation
  have hcl : ∀ k ≤ 2, actW SL2 borWord (matPt ∘ borVec) k = (matPt ∘ borVec) k := by
    intro k hk
    have h1 : matPt ∘ actW (SLtwo GaussianInt) borWord borVec = actW SL2 borWord (matPt ∘ borVec) :=
      comp_actW matPt toSL (fun g v => Subtype.ext (by
        show toSL (par (g • v)) = toSL g * toSL (par v) * (toSL g)⁻¹
        rw [par_smul, map_mul, map_mul, map_inv])) (fun _ => rfl) borWord borVec
    rw [← h1]
    exact Subtype.ext (congrArg toSL (borromean_closed k hk))
  obtain ⟨ρ, hρ⟩ := exists_hom borromean.valid hcl
  have hx : ∀ k, ρ (x borromean.N borromean.w k) = toSL (par (borVec k)) := by
    intro k
    have h1 : x borromean.N borromean.w k = x borromean.N borromean.w (min k 2) := by
      simp [x, fcol, borromean]
    have h2 : borVec (min k 2) = borVec k := by
      rcases Nat.lt_or_ge k 2 with h | h
      · rw [min_eq_left h.le]
      · rw [min_eq_right h]
        simp only [borVec]
        rw [if_neg (by omega : ¬ k = 0), if_neg (by omega : ¬ k = 1)]; rfl
    rw [h1, ← h2]; exact hρ _ (min_le_right _ _)
  have hpar : ∀ k, (Mat2.e00 (ent (ρ (x borromean.N borromean.w k)))
        + Mat2.e11 (ent (ρ (x borromean.N borromean.w k)))) ^ 2 = 4 ∧
      ¬ (Mat2.e01 (ent (ρ (x borromean.N borromean.w k))) = 0 ∧
        Mat2.e10 (ent (ρ (x borromean.N borromean.w k))) = 0) := by
    intro k
    rw [hx]
    simp only [toSL, mapSL, MonoidHom.coe_mk, OneHom.coe_mk, ent_mkSL, e10_ofE, e00_ofE, e01_ofE,
      e11_ofE, par, GaussianInt.toComplex_eq_zero]
    refine ⟨?_, fun h => borVec_ne k (Vec.ext (mul_self_eq_zero.1 h.1)
      (mul_self_eq_zero.1 (neg_eq_zero.1 h.2)))⟩
    rw [← map_add, show (1 - (borVec k).a * (borVec k).b + (1 + (borVec k).a * (borVec k).b))
      = (2 : GaussianInt) by ring, map_ofNat]
    norm_num
  obtain ⟨f, ⟨hf, heq, hle⟩, -⟩ := repVol_le_linkVol borromean ρ hpar
  -- the two colourings have the same picture
  have hsame : ∀ k, Same ρ toSL f pt (fun v => v ≠ ⟨0, 0⟩) (col borromean.N borromean.w k)
      (borVec k) := by
    intro k
    refine ⟨?_, hx k, borVec_ne k⟩
    have h1 : smulB (toSL (par (borVec k))) (pt (borVec k)) = pt (borVec k) := by
      rw [← pt_smul _ (borVec_ne k)]
      exact congrArg pt (Colours.μ_fix (G := SLtwo GaussianInt) (borVec k))
    have h2 := hf (col borromean.N borromean.w k)
    rw [show (col borromean.N borromean.w k).1 = x borromean.N borromean.w k from rfl, hx] at h2
    rw [← hx] at h1 h2
    exact (existsUnique_smulB_eq_self _ (hpar k).1 (hpar k).2).unique h2 h1
  have hpush := push_vol_eq (R := ℝ) (H := SL2) (V := fun v => v ≠ (⟨0, 0⟩ : Vec GaussianInt))
    (ρ := ρ) (ρ' := toSL) (f := f) (f' := pt) heq
    (fun g v hv => ⟨smul_ne_zero g hv, pt_smul g hv⟩) (hsame 0).1 (hsame 0).1 (borVec_ne 0)
    borWord hsame
  have hF : ∀ {Y : Type} (h : Y → Option ℂ) (c : OrbitChains.C ℝ Y 4),
      Finsupp.linearCombination ℝ (fun s : Fin 4 → Y => iVol (h ∘ s)) c
        = Finsupp.linearCombination ℝ iVol (OrbitChains.push ℝ h 4 c) := by
    intro Y h c
    rw [OrbitChains.push, Finsupp.lmapDomain_apply, Finsupp.linearCombination_mapDomain]; rfl
  have hval : repVol borromean f = 8 * Catalan_constant := by
    rw [repVol, hF, volChain]
    refine (congrArg _ hpush).trans ?_
    rw [← hF, pairing_vol]
    have hne : ∀ t ∈ cells (SLtwo GaussianInt) (borVec 0) (borVec 0) borVec borWord,
        t.2.2.1 ≠ ⟨0, 0⟩ ∧ t.2.2.2.1 ≠ ⟨0, 0⟩ ∧ t.2.2.2.2 ≠ ⟨0, 0⟩ := by decide +kernel
    rw [List.map_congr_left (g := fun t => ((t.1 * chi t.2.2.1 t.2.2.2.1 t.2.2.2.2 : ℤ) : ℝ)
      * Catalan_constant) fun t ht => ?_]
    · rw [List.sum_map_mul_right]
      congr 1
      have := congrArg (Int.cast : ℤ → ℝ) borromean_cells.2
      rw [Int.cast_list_sum, List.map_map] at this
      exact this.trans (by norm_num)
    · obtain ⟨h1, h2, h3⟩ := hne t ht
      have := iVol_of_good (borromean_cells.1 t ht) h1 h2 h3
      have e : pt ∘ ![t.2.1, t.2.2.1, t.2.2.2.1, t.2.2.2.2]
          = ![pt t.2.1, pt t.2.2.1, pt t.2.2.2.1, pt t.2.2.2.2] := by
        funext j; fin_cases j <;> rfl
      rw [e, this]; push_cast; ring
  exact ⟨⟨ρ, f, hx, heq, hf, hval⟩, (hval.symm.le.trans (le_abs_self _)).trans hle⟩

end MathlibExt.LinkVolume
