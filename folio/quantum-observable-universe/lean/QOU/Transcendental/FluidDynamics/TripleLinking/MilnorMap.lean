import QOU.Transcendental.FluidDynamics.TripleLinking.LinkHomology
import QOU.Transcendental.FluidDynamics.TripleLinking.LinkInvariants

/-!
# Milnor's invariant of a three-component link exists and is unique

For a link `X, Y, Z` with linking numbers divisible by `d` there is one homomorphism of the loops of the complement of `X, Y` into the unitriangular
group, up to a function that vanishes at `Z`, whose first two entries are linking numbers (`isMilnor_iff`). Its last entry at `Z` is `-ζ(Z) / 2`, where `ζ`
is the integer of a loop.

-- Ref: J. Milnor, *Link groups*, §5; [dgkmsv2009] §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open BraidKnotOctonion.MilnorTriple
open scoped Quaternion

namespace QOU.TripleLinking

/-- The path of a closed curve in the complement. -/
noncomputable def pathOf {X Y : ℝ → S3} {a : Off X Y} {C : ℝ → S3} (h : BaseLoop X Y a C) : Path a a where
  toFun t := ⟨C t, h.off t⟩
  continuous_toFun := (h.per.cont.comp continuous_subtype_val).subtype_mk _
  source' := Subtype.ext h.base
  target' := Subtype.ext h.one

/-- **Every loop of the complement is homotopic to one that runs through a smooth closed curve.** -/
theorem exists_based_smooth {X Y : ℝ → S3} (h : CurvePair X Y) {a : Off X Y} (γ : Path a a) :
    ∃ (C : ℝ → S3) (hC : BaseLoop X Y a C), (ContDiff ℝ 1 fun s => (C s).v) ∧ γ.Homotopic (pathOf hC) := by
  have bl := baseLoop_pLoop γ
  obtain ⟨C, sC, pC, uC⟩ := bl.per.exists_smooth
  obtain ⟨ε, hε, hn⟩ := exists_near_htp h bl.per bl.off
  obtain ⟨n, n1⟩ := (uC (ε / 2) (half_pos hε)).exists
  let u : ℍ[ℝ] := qF (a : S3).v * star (qF (C n 0).v)
  have nq : ∀ x : S3, ‖qF x.v‖ = 1 := fun x => by rw [norm_qF, x.norm_v]
  have nu : ‖u‖ = 1 := by simp only [u]; rw [norm_mul, norm_star, nq, nq, one_mul]
  let C' : ℝ → S3 := fun s => ptS (u * qF (C n s).v) (by rw [norm_mul, nu, nq, one_mul])
  have sC' : ContDiff ℝ 1 fun s => (C' s).v := coL.contDiff.comp (contDiff_const.mul (qF.contDiff.comp (sC n)))
  have pC' : PerCurve C' := ⟨isEmbedding_v.continuous_iff.2 sC'.continuous, fun s => by simp only [C', (pC n).per]⟩
  have q0 : u * qF (C n 0).v = qF (a : S3).v := by simp only [u]; rw [mul_assoc, star_mul_self_of_norm (nq _), mul_one]
  have C0 : C' 0 = a := S3.ext (coL.symm.injective q0)
  have near : ∀ s, ‖(C' s).v - (pLoop γ s).v‖ ≤ ε := fun s => by
    have e1 : ‖u - 1‖ ≤ ε / 2 := by
      have : u - 1 = -(qF (C n 0).v - qF (a : S3).v) * star (qF (C n 0).v) := by
        simp only [u]; rw [neg_sub, sub_mul, mul_star_self_of_norm (nq _)]
      rw [this, norm_mul, norm_star, nq, mul_one, norm_neg, ← map_sub, norm_qF, ← bl.base]
      exact n1 0
    have e2 : qF ((C' s).v - (pLoop γ s).v) = (u - 1) * qF (C n s).v + qF ((C n s).v - (pLoop γ s).v) := by
      rw [map_sub, map_sub, qF_ptS]; noncomm_ring
    rw [← norm_qF, e2]
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul, nq, mul_one, norm_qF]
    linarith [n1 s]
  obtain ⟨H, cH, pH, oH, H0, H1, H2⟩ := hn C' pC' near
  have o' : ∀ s, C' s ∈ Off X Y := fun s => H1 s ▸ oH _
  refine ⟨C', ⟨pC', o', C0⟩, sC', ⟨⟨⟨⟨fun x => ⟨H (x.1, x.2), oH _⟩, ?_⟩, fun x => ?_, fun x => ?_⟩, fun t x hx => ?_⟩⟩⟩
  · exact (cH.comp ((continuous_subtype_val.comp continuous_fst).prodMk (continuous_subtype_val.comp continuous_snd))).subtype_mk _
  · refine Subtype.ext ((H0 _).trans ?_)
    rw [pLoop_eq _ x.2]; exact congrArg Subtype.val (γ.extend_extends' x)
  · exact Subtype.ext (H1 _)
  · have b1 : pLoop γ (x : ℝ) = a := by rcases hx with rfl | hx; exacts [bl.base, by rw [mem_singleton_iff.1 hx]; exact bl.one]
    have b2 : C' (x : ℝ) = a := by
      rcases hx with rfl | hx
      exacts [C0, by rw [mem_singleton_iff.1 hx]; exact (by simpa using pC'.per 0 : C' 1 = C' 0).trans C0]
    refine Subtype.ext ((H2 _ (b2.trans b1.symm) _).trans ?_)
    rw [pLoop_eq _ x.2]; exact congrArg Subtype.val (γ.extend_extends' x)

/-- The linking numbers and the integer `ζ` of the loops at `b`; `ζ` takes even values. -/
structure IsLoopInv (X Y : ℝ → S3) (r : ℤ) (D : (E3 → ℍ[ℝ]) → ℤ) (b : Off X Y) (P Q : PathHom (Off X Y) ℤ) (ζ : (ℝ → S3) → ℤ) : Prop where
  lk : IsLk X Y r P Q
  zeta : IsZeta X Y b r D ζ
  even : ∀ γ : Path b b, 2 ∣ ζ (pLoop γ)

lemma IsLoopInv.mul {X Y : ℝ → S3} {r : ℤ} {D : (E3 → ℍ[ℝ]) → ℤ} {b : Off X Y} {P Q : PathHom (Off X Y) ℤ} {ζ : (ℝ → S3) → ℤ} (lk : IsLk X Y r P Q)
    (h : IsZeta X Y b r D ζ) (γ γ' : Path b b) : 2 * r ∣ ζ (pLoop (γ.trans γ')) - (ζ (pLoop γ) + ζ (pLoop γ') - 2 * (Q.val γ * P.val γ')) :=
  (h.mul (baseLoop_pLoop γ) (baseLoop_pLoop γ') (baseLoop_pLoop _) (lk.degs γ) (lk.degs γ') (isConcat_pLoop γ γ')).2

/-- **The integer `ζ` is even** if it is divisible by `2r` on two meridians. -/
theorem IsLoopInv.of_zeta {D : (E3 → ℍ[ℝ]) → ℤ} {X Y : ℝ → S3} (h : KnotPair X Y) {r : ℤ} (hr : IsLink X Y r) {b : Off X Y}
    {P Q : PathHom (Off X Y) ℤ} (lk : IsLk X Y r P Q) {ζ : (ℝ → S3) → ℤ} (hζ : IsZeta X Y b r D ζ) {c c' : Path b b} (c1 : P.val c = 0) (c2 : Q.val c = 1)
    (c1' : P.val c' = 1) (c2' : Q.val c' = 0) (z1 : 2 * r ∣ ζ (pLoop c)) (z2 : 2 * r ∣ ζ (pLoop c')) : IsLoopInv X Y r D b P Q ζ := by
  haveI := pathConnected_off h
  have zm : ∀ {n : ℤ}, 2 * r ∣ n → ((n : ℤ) : ZMod 2) = 0 := fun hn => (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).2 ((Dvd.intro _ rfl).trans hn)
  obtain ⟨F, hF⟩ := exists_pathHom (b := b) (χ := fun γ => (ζ (pLoop γ) : ZMod 2))
    (fun γ γ' => by
      have := zm (IsLoopInv.mul lk hζ γ γ')
      push_cast at this
      rw [show (2 : ZMod 2) = 0 from rfl, zero_mul, sub_zero] at this
      exact sub_eq_zero.1 this)
    fun hh => by
      have := zm (hζ.htp (baseLoop_pLoop _) (baseLoop_pLoop _) (loopHtp_pLoop hh))
      push_cast at this
      exact sub_eq_zero.1 this
  obtain ⟨α, β, hc⟩ := exists_coeff h hr lk F
  have a0 : α = 0 := by have := hc _ c; rw [hF, zm z1, c1, c2] at this; simpa using this.symm
  have b0 : β = 0 := by have := hc _ c'; rw [hF, zm z2, c1', c2'] at this; simpa using this.symm
  refine ⟨lk, hζ, fun γ => (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).1 ?_⟩
  have := hc _ γ
  rw [hF, a0, b0, smul_zero, smul_zero, add_zero] at this
  exact this

/-- **The integer `ζ` exists and is even.** -/
theorem exists_isLoopInv {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {X Y : ℝ → S3} (h : KnotPair X Y) {r : ℤ} (hr : IsLink X Y r) (b : Off X Y)
    {P Q : PathHom (Off X Y) ℤ} (lk : IsLk X Y r P Q) : ∃ ζ, IsLoopInv X Y r D b P Q ζ := by
  obtain ⟨⟨c, c1, c2⟩, c', c1', c2'⟩ := exists_meridians h hr lk b
  have dx := lk.degs c
  have dy := lk.degs c'
  rw [c1, c2] at dx
  rw [c1', c2'] at dy
  obtain ⟨ζ, hζ, z1, z2⟩ := exists_zeta hD h.curves hr (baseLoop_pLoop c) dx (baseLoop_pLoop c') dy
  exact ⟨ζ, .of_zeta h hr lk hζ c1 c2 c1' c2' z1 z2⟩

lemma pLoop_pathOf {X Y : ℝ → S3} {a : Off X Y} {C : ℝ → S3} (h : BaseLoop X Y a C) : pLoop (pathOf h) = C := funext fun s => by
  have hs := fract_mem s
  show ((pathOf h).extend (Int.fract s)).1 = C s
  rw [eq_fract h.per.per s]
  exact congrArg Subtype.val ((pathOf h).extend_extends' ⟨_, hs⟩)

namespace Link3

lemma knotPair (L : Link3) : KnotPair L.X L.Y := ⟨L.hX, L.hY, L.hXY⟩

lemma baseLoop (L : Link3) : BaseLoop L.X L.Y (L.base : Off L.X L.Y).1 L.Z :=
  ⟨⟨isEmbedding_v.continuous_iff.2 L.hZ.smooth.continuous, L.hZ.periodic⟩, fun s => ⟨fun t => (L.hZX s t).symm, fun t => L.hYZ t s⟩, rfl⟩

/-- **Milnor's invariant is `-ζ(Z) / 2`.** It exists and is unique when the linking numbers vanish modulo `d`. -/
theorem isMilnor_iff {D : (E3 → ℍ[ℝ]) → ℤ} (L : Link3) {p q r : ℤ} (hL : L.HasLinking p q r) {d : ℕ} (dp : (d : ℤ) ∣ p) (dq : (d : ℤ) ∣ q)
    (dr : (d : ℤ) ∣ r) {P Q : PathHom (Off L.X L.Y) ℤ} {ζ : (ℝ → S3) → ℤ} (h : IsLoopInv L.X L.Y r D (L.base : Off L.X L.Y) P Q ζ) (m : ZMod d) :
    L.IsMilnor d m ↔ ∃ k : ℤ, ζ L.Z = -(2 * k) ∧ m = k := by
  let b : Off L.X L.Y := L.base
  have kp := L.knotPair
  have cX := closedCurve_of_smooth L.hX.smooth L.hX.periodic
  have cY := closedCurve_of_smooth L.hY.smooth L.hY.periodic
  have cZ := closedCurve_of_smooth L.hZ.smooth L.hZ.periodic
  have zm : ∀ {n : ℤ}, r ∣ n → ((n : ℤ) : ZMod d) = 0 := fun hn => (ZMod.intCast_zmod_eq_zero_iff_dvd _ d).2 (dr.trans hn)
  choose κ hκ using h.even
  let zP : Path b b := pathOf L.baseLoop
  have rZ : L.Runs zP L.Z := fun s => rfl
  have zz : ζ (pLoop zP) = ζ L.Z := congrArg ζ (pLoop_pathOf L.baseLoop)
  let φ : Path.Homotopic.Quotient b b → Magnus (ZMod d) := Quotient.lift (fun c => ⟨Q.val c, P.val c, -(κ c : ZMod d)⟩) fun c c' hc => by
    have hc : c.Homotopic c' := hc
    have e := h.zeta.htp (baseLoop_pLoop c) (baseLoop_pLoop c') (loopHtp_pLoop hc)
    rw [hκ, hκ, ← mul_sub] at e
    have := zm ((mul_dvd_mul_iff_left two_ne_zero).1 e)
    push_cast at this
    dsimp only
    rw [P.htp hc, Q.htp hc, sub_eq_zero.1 this]
  have φm : ∀ c c', φ (c.comp c') = φ c * φ c' := by
    rintro ⟨c⟩ ⟨c'⟩
    have e := IsLoopInv.mul h.lk h.zeta c c'
    rw [hκ, hκ, hκ, show 2 * κ (c.trans c') - (2 * κ c + 2 * κ c' - 2 * (Q.val c * P.val c')) = 2 * (κ (c.trans c') - (κ c + κ c' - Q.val c * P.val c')) by ring] at e
    have := zm ((mul_dvd_mul_iff_left two_ne_zero).1 e)
    push_cast at this
    show (⟨Q.val (c.trans c'), P.val (c.trans c'), -(κ (c.trans c') : ZMod d)⟩ : Magnus (ZMod d)) = ⟨Q.val c, P.val c, -(κ c : ZMod d)⟩ * ⟨Q.val c', P.val c', -(κ c' : ZMod d)⟩
    ext
    · simp [Q.trans]
    · simp [P.trans]
    · simp only [Magnus.mul_z]; linear_combination -this
  have φl : ∀ (c : Path b b) (γ : ℝ → S3), L.Runs c γ → S3.ClosedCurve 1 γ → ∀ k l : ℤ, IsLink γ L.X k → IsLink γ L.Y l → P.val c = l ∧ Q.val c = k :=
    fun c γ hc cγ k l hk hl => h.lk.of_link kp hL.2.2 c cγ (fun t => (hc t).symm) hl hk
  obtain ⟨eP, eQ⟩ := φl zP L.Z rZ cZ q p hL.2.1 (isLink_symm hL.1)
  have hz : ∀ c : Path b b, L.Runs c L.Z → c = zP := fun c hc => Path.ext (funext fun s => Subtype.ext (hc s))
  have dz : ∀ {n : ℤ}, (d : ℤ) ∣ n → ((n : ℤ) : ZMod d) = 0 := fun hn => (ZMod.intCast_zmod_eq_zero_iff_dvd _ d).2 hn
  have hm0 : L.IsMilnor d (-(κ zP : ZMod d)) := by
    refine ⟨φ, φm, fun c γ hc cγ k l hk hl => ?_, fun c hc => ?_⟩
    · obtain ⟨e1, e2⟩ := φl c γ hc cγ k l hk hl
      exact ⟨congrArg _ e2, congrArg _ e1⟩
    · rw [hz c hc]
      show (⟨Q.val zP, P.val zP, -(κ zP : ZMod d)⟩ : Magnus (ZMod d)) = _
      rw [eP, eQ, dz dp, dz dq]
  have uniq : ∀ m', L.IsMilnor d m' → m' = -(κ zP : ZMod d) := by
    rintro m' ⟨ψ, ψm, ψl, ψz⟩
    haveI := pathConnected_off kp
    have ab : ∀ c : Path b b, (ψ ⟦c⟧).a = Q.val c ∧ (ψ ⟦c⟧).b = P.val c := fun c => by
      obtain ⟨C, hC, sC, hh⟩ := exists_based_smooth kp.curves c
      have cC := closedCurve_of_smooth sC hC.per.per
      obtain ⟨l, hl⟩ := exists_isLink cC cY fun s _ t _ => ((hC.off s).2 t).symm
      obtain ⟨k, hk⟩ := exists_isLink cC cX fun s _ t _ => ((hC.off s).1 t).symm
      have rC : L.Runs (pathOf hC) C := fun s => rfl
      obtain ⟨e1, e2⟩ := φl _ C rC cC k l hk hl
      rw [show (⟦c⟧ : Path.Homotopic.Quotient b b) = ⟦pathOf hC⟧ from Quotient.sound hh, P.htp hh, Q.htp hh, e1, e2]
      exact ψl _ C rC cC k l hk hl
    obtain ⟨F, hF⟩ := exists_pathHom (b := b) (χ := fun c => (ψ ⟦c⟧).z - (φ ⟦c⟧).z)
      (fun c c' => by
        have e1 := congrArg Magnus.z (ψm ⟦c⟧ ⟦c'⟧)
        have e2 := congrArg Magnus.z (φm ⟦c⟧ ⟦c'⟧)
        rw [Magnus.mul_z, (ab c).1, (ab c').2] at e1
        rw [Magnus.mul_z] at e2
        have e3 : (φ ⟦c⟧).a = Q.val c := rfl
        have e4 : (φ ⟦c'⟧).b = P.val c' := rfl
        rw [e3, e4] at e2
        show (ψ (Path.Homotopic.Quotient.comp ⟦c⟧ ⟦c'⟧)).z - (φ (Path.Homotopic.Quotient.comp ⟦c⟧ ⟦c'⟧)).z = _
        rw [e1, e2]; ring)
      fun {c c'} hh => by
        dsimp only
        rw [show (⟦c⟧ : Path.Homotopic.Quotient b b) = ⟦c'⟧ from Quotient.sound hh]
    obtain ⟨α, β, hc⟩ := exists_coeff kp hL.2.2 h.lk F
    have := hc _ zP
    rw [hF, eP, eQ, ← Int.cast_smul_eq_zsmul (ZMod d), ← Int.cast_smul_eq_zsmul (ZMod d), dz dp, dz dq, zero_smul, zero_smul, add_zero, ψz zP rZ] at this
    exact sub_eq_zero.1 this
  constructor
  · intro hm
    refine ⟨-κ zP, by rw [← zz, hκ]; ring, by rw [uniq m hm]; push_cast; rfl⟩
  · rintro ⟨k, hk, rfl⟩
    rw [← zz, hκ] at hk
    rw [show k = -κ zP by linarith]
    push_cast; exact hm0

end Link3

end QOU.TripleLinking
