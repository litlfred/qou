import Mathlib.Topology.Instances.AddCircle.Real
import QOU.Transcendental.Observations.MappingTorusHomeomorph

/-!
# SimplexGluing: a mapping torus is straightened by an isotopy

* `OffTracks F P`: the product of `Y` and the circle, without the tracks on which the isotopy `F` moves the points of `P`.
* `exists_straight_bundle`: let `F` be an isotopy of `Y` that starts at the identity and whose end `F 1` takes `P` to itself. Then the mapping torus of the
  inverse of `F 1` on the complement of `P` is `OffTracks F P`.

For the plane and three points `P` this says that the bundle of a braid is the complement of the closed braid in a solid torus.

Archimedean step: T3 `exists_straight_bundle`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

open QOU.Observations.MappingTori

/-- The product of `Y` and the circle, without the tracks of the points of `P`. -/
abbrev OffTracks {Y : Type*} (F : ℝ → Y ≃ Y) (P : Y → Prop) : Type _ :=
  {p : Y × UnitAddCircle // ∀ c, P c → ∀ t ∈ Icc (0 : ℝ) 1, p ≠ (F t c, (t : UnitAddCircle))}

/-- **A mapping torus is straightened by an isotopy.** -/
theorem exists_straight_bundle {Y : Type*} [TopologicalSpace Y] {F : ℝ → Y ≃ Y} {P : Y → Prop} (cF : Continuous fun p : ℝ × Y => F p.1 p.2)
    (cF' : Continuous fun p : ℝ × Y => (F p.1).symm p.2) (h0 : ∀ t ≤ 0, F t = Equiv.refl _) (h1 : ∀ t, 1 ≤ t → F t = F 1)
    (hP : ∀ z, P (F 1 z) ↔ P z) (T : {z // ¬P z} ≃ₜ {z // ¬P z}) (hT : ∀ z, F 1 (T z).1 = z.1) :
    ∃ Φ : MappingTorus T (fun t : ℝ => t + 1) ≃ₜ OffTracks F P, ∀ z, ∀ t ∈ Icc (0 : ℝ) 1,
      (Φ (MappingTorus.mk _ _ (z, t))).1 = (F t z.1, (t : UnitAddCircle)) := by
  -- The isotopy goes on for all times.
  let S : Equiv.Perm Y := F 1
  let G : ℝ → Y ≃ Y := fun t => (S ^ ⌊t⌋ : Equiv.Perm Y).trans (F (Int.fract t))
  have hloc : ∀ (k : ℤ) (t : ℝ), (k : ℝ) - 1 < t → t < k + 1 → G t = ((S ^ (k - 1) : Equiv.Perm Y).trans (F (t - k + 1))).trans (F (t - k)) := by
    intro k t ht ht'
    rcases lt_or_ge t k with h | h
    · have hf : ⌊t⌋ = k - 1 := Int.floor_eq_iff.2 ⟨by push_cast; linarith, by push_cast; linarith⟩
      have hr : Int.fract t = t - k + 1 := by rw [Int.fract, hf]; push_cast; ring
      change (S ^ ⌊t⌋ : Equiv.Perm Y).trans (F (Int.fract t)) = _
      rw [hf, hr, h0 (t - k) (by linarith)]; rfl
    · have hf : ⌊t⌋ = k := Int.floor_eq_iff.2 ⟨h, ht'⟩
      have hr : Int.fract t = t - k := by rw [Int.fract, hf]
      change (S ^ ⌊t⌋ : Equiv.Perm Y).trans (F (Int.fract t)) = _
      rw [hf, hr, h1 (t - k + 1) (by linarith)]
      refine congrArg (fun e : Y ≃ Y => e.trans (F (t - k))) ?_
      change S ^ k = S * S ^ (k - 1)
      rw [← zpow_one_add, add_sub_cancel]
  have cS : ∀ k : ℤ, Continuous (S ^ k : Equiv.Perm Y) := by
    have c1 : Continuous S := cF.comp (continuous_const.prodMk continuous_id)
    have c2 : Continuous (S⁻¹ : Equiv.Perm Y) := cF'.comp (continuous_const.prodMk continuous_id)
    have cn : ∀ (E : Equiv.Perm Y), Continuous E → ∀ n : ℕ, Continuous (E ^ n : Equiv.Perm Y) := fun E hE n => by
      rw [Equiv.Perm.coe_pow]; exact hE.iterate n
    intro k
    cases k with
    | ofNat n => rw [Int.ofNat_eq_natCast, zpow_natCast]; exact cn S c1 n
    | negSucc n => rw [zpow_negSucc, ← inv_pow]; exact cn _ c2 _
  have near : ∀ t : ℝ, ∃ k : ℤ, (k : ℝ) - 1 < t ∧ t < k + 1 := fun t => ⟨⌊t⌋, by linarith [Int.floor_le t], Int.lt_floor_add_one t⟩
  have ev : ∀ (k : ℤ) (p : ℝ × Y), (k : ℝ) - 1 < p.1 → p.1 < k + 1 → ∀ᶠ q : ℝ × Y in 𝓝 p, (k : ℝ) - 1 < q.1 ∧ q.1 < k + 1 := fun k p h h' =>
    (continuous_fst.continuousAt.eventually (lt_mem_nhds h)).and (continuous_fst.continuousAt.eventually (gt_mem_nhds h'))
  have cG : Continuous fun p : ℝ × Y => G p.1 p.2 := continuous_iff_continuousAt.2 fun p => by
    obtain ⟨k, hk, hk'⟩ := near p.1
    have e1 : Continuous fun q : ℝ × Y => q.1 - k := continuous_fst.sub continuous_const
    have e2 : Continuous fun q : ℝ × Y => q.1 - k + 1 := e1.add continuous_const
    have : Continuous fun q : ℝ × Y => F (q.1 - k) (F (q.1 - k + 1) ((S ^ (k - 1) : Equiv.Perm Y) q.2)) :=
      cF.comp (e1.prodMk (cF.comp (e2.prodMk ((cS _).comp continuous_snd))))
    refine this.continuousAt.congr ?_
    filter_upwards [ev k p hk hk'] with q hq
    rw [hloc k q.1 hq.1 hq.2]; rfl
  have cG' : Continuous fun p : ℝ × Y => (G p.1).symm p.2 := continuous_iff_continuousAt.2 fun p => by
    obtain ⟨k, hk, hk'⟩ := near p.1
    have e1 : Continuous fun q : ℝ × Y => q.1 - k := continuous_fst.sub continuous_const
    have e2 : Continuous fun q : ℝ × Y => q.1 - k + 1 := e1.add continuous_const
    have : Continuous fun q : ℝ × Y => (S ^ (k - 1) : Equiv.Perm Y).symm ((F (q.1 - k + 1)).symm ((F (q.1 - k)).symm q.2)) := by
      have cs : Continuous (S ^ (k - 1) : Equiv.Perm Y).symm := by
        change Continuous ((S ^ (k - 1))⁻¹ : Equiv.Perm Y)
        rw [← zpow_neg]; exact cS _
      exact cs.comp (cF'.comp (e2.prodMk (cF'.comp (e1.prodMk continuous_snd))))
    refine this.continuousAt.congr ?_
    filter_upwards [ev k p hk hk'] with q hq
    rw [hloc k q.1 hq.1 hq.2]; rfl
  have Gstep : ∀ (t : ℝ) (k : ℤ) (z : Y), G (t + k) z = G t ((S ^ k : Equiv.Perm Y) z) := fun t k z => by
    change F (Int.fract (t + k)) ((S ^ ⌊t + k⌋ : Equiv.Perm Y) z) = F (Int.fract t) ((S ^ ⌊t⌋ : Equiv.Perm Y) ((S ^ k : Equiv.Perm Y) z))
    rw [Int.fract_add_intCast, Int.floor_add_intCast, zpow_add]; rfl
  have GI : ∀ t ∈ Icc (0 : ℝ) 1, G t = F t := fun t ⟨ht, ht'⟩ => by
    rcases ht'.lt_or_eq with h | rfl
    · change (S ^ ⌊t⌋ : Equiv.Perm Y).trans (F (Int.fract t)) = _
      rw [Int.floor_eq_zero_iff.2 ⟨ht, h⟩, Int.fract_eq_self.2 ⟨ht, h⟩]; rfl
    · change (S ^ ⌊(1 : ℝ)⌋ : Equiv.Perm Y).trans (F (Int.fract 1)) = _
      rw [Int.floor_one, Int.fract_one, h0 0 le_rfl, zpow_one]; rfl
  have hPS : ∀ (k : ℤ) z, P ((S ^ k : Equiv.Perm Y) z) ↔ P z := by
    have hn : ∀ (n : ℕ) z, P ((S ^ n : Equiv.Perm Y) z) ↔ P z := fun n => by
      induction n with
      | zero => exact fun _ => Iff.rfl
      | succ n ih => exact fun z => by rw [pow_succ', Equiv.Perm.mul_apply]; exact (hP _).trans (ih z)
    intro k z
    cases k with
    | ofNat n => exact hn n z
    | negSucc n =>
      rw [zpow_negSucc]
      refine (hn (n + 1) _).symm.trans ?_
      rw [Equiv.Perm.inv_def, Equiv.apply_symm_apply]
  have circ : ∀ t s : ℝ, (t : UnitAddCircle) = s ↔ ∃ k : ℤ, t = s + k := fun t s => by
    rw [← sub_eq_zero, ← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff]
    refine exists_congr fun k => ?_
    rw [zsmul_eq_mul, mul_one]
    constructor <;> intro h <;> linarith
  -- The points off the tracks.
  have off : ∀ (y : Y) (t : ℝ), (∀ c, P c → ∀ s ∈ Icc (0 : ℝ) 1, (y, (t : UnitAddCircle)) ≠ (F s c, (s : UnitAddCircle))) ↔ ¬P ((G t).symm y) := by
    intro y t
    constructor
    · intro h hp
      exact h _ ((hPS ⌊t⌋ _).2 hp) (Int.fract t) ⟨Int.fract_nonneg t, (Int.fract_lt_one t).le⟩ (Prod.ext ((G t).apply_symm_apply y).symm
        ((circ _ _).2 ⟨⌊t⌋, (Int.fract_add_floor t).symm⟩))
    · rintro h c hc s hs e
      obtain ⟨h1, h2⟩ := Prod.mk.inj e
      obtain ⟨k, rfl⟩ := (circ _ _).1 h2
      refine h ((hPS k _).1 ?_)
      have : G s ((S ^ k : Equiv.Perm Y) ((G (s + k)).symm y)) = G s c := by
        rw [← Gstep, Equiv.apply_symm_apply, h1, GI s hs]
      rw [(G s).injective this]; exact hc
  let φ : {z // ¬P z} × ℝ → OffTracks F P := fun x => ⟨(G x.2 x.1.1, (x.2 : UnitAddCircle)), (off _ _).2 (by
    rw [Equiv.symm_apply_apply]; exact x.1.2)⟩
  have cφ : Continuous φ := ((cG.comp (continuous_snd.prodMk (continuous_subtype_val.comp continuous_fst))).prodMk
    ((AddCircle.continuous_mk' 1).comp continuous_snd)).subtype_mk _
  have oφ : IsOpenMap φ := by
    intro W hW
    obtain ⟨W', hW', rfl⟩ := (IsInducing.subtypeVal.prodMap (IsInducing.id (X := ℝ))).isOpen_iff.1 hW
    have o1 : IsOpen {p : Y × ℝ | ((G p.2).symm p.1, p.2) ∈ W'} :=
      hW'.preimage ((cG'.comp (continuous_snd.prodMk continuous_fst)).prodMk continuous_snd)
    have o2 := (IsOpenMap.id.prodMap (QuotientAddGroup.isOpenMap_coe (G := ℝ) (N := AddSubgroup.zmultiples (1 : ℝ)))) _ o1
    have : φ '' (Prod.map Subtype.val id ⁻¹' W') = Subtype.val ⁻¹' (Prod.map id ((↑) : ℝ → UnitAddCircle) ''
        {p : Y × ℝ | ((G p.2).symm p.1, p.2) ∈ W'}) := by
      ext c
      constructor
      · rintro ⟨x, hx, rfl⟩
        refine ⟨(G x.2 x.1.1, x.2), ?_, rfl⟩
        change ((G x.2).symm (G x.2 x.1.1), x.2) ∈ W'
        rw [Equiv.symm_apply_apply]; exact hx
      · rintro ⟨⟨y, t⟩, hy, e⟩
        have hc := c.2
        rw [← e] at hc
        refine ⟨(⟨(G t).symm y, (off y t).1 hc⟩, t), hy, Subtype.ext ?_⟩
        rw [← e]
        exact Prod.ext ((G t).apply_symm_apply y) rfl
    exact (congrArg IsOpen this).mpr (o2.preimage continuous_subtype_val)
  have hφ : ∀ x y, MappingTorusRel T (fun t : ℝ => t + 1) x y → φ x = φ y := by
    rintro ⟨z, t⟩ y rfl
    refine Subtype.ext (Prod.ext ?_ ((circ _ _).2 ⟨-1, by push_cast; ring⟩))
    have := Gstep t 1 (T z).1
    rw [Int.cast_one, zpow_one] at this
    exact ((congrArg (G t) (hT z)).symm.trans this.symm)
  let Φ₀ : MappingTorus T (fun t : ℝ => t + 1) → OffTracks F P := Quot.lift φ hφ
  have up : ∀ (n : ℕ) (z z' : {z // ¬P z}) (t : ℝ), z.1 = (S ^ n : Equiv.Perm Y) z'.1 →
      MappingTorus.mk T (fun t : ℝ => t + 1) (z, t) = MappingTorus.mk _ _ (z', t + n) := by
    intro n
    induction n with
    | zero => intro z z' t e; rw [show z = z' from Subtype.ext e, Nat.cast_zero, add_zero]
    | succ n ih =>
      intro z z' t e
      have e' : (T.symm z').1 = S z'.1 := by rw [← hT, T.apply_symm_apply]
      rw [ih z (T.symm z') t (by rw [e, e', pow_succ, Equiv.Perm.mul_apply]), MappingTorus.mk_glue, T.apply_symm_apply, Nat.cast_succ, add_assoc]
  have iΦ : Function.Injective Φ₀ := by
    intro a b h
    obtain ⟨⟨z, t⟩, rfl⟩ := Quot.exists_rep a
    obtain ⟨⟨z', t'⟩, rfl⟩ := Quot.exists_rep b
    obtain ⟨h1, h2⟩ := Prod.mk.inj (congrArg Subtype.val h : (G t z.1, (t : UnitAddCircle)) = (G t' z'.1, (t' : UnitAddCircle)))
    obtain ⟨k, hk⟩ := (circ t t').1 h2
    rw [hk, Gstep] at h1
    have h1 := (G t').injective h1
    obtain ⟨n, rfl | rfl⟩ := k.eq_nat_or_neg
    · have := up n z' z t' (by rw [← h1, zpow_natCast])
      rw [hk]; push_cast; exact this.symm
    · have := up n z z' t (by rw [← h1, zpow_neg, zpow_natCast, Equiv.Perm.inv_def, Equiv.apply_symm_apply])
      rw [show t' = t + n by rw [hk]; push_cast; ring]; exact this
  have sΦ : Function.Surjective Φ₀ := by
    rintro ⟨⟨y, c⟩, hc⟩
    obtain ⟨t, rfl⟩ := QuotientAddGroup.mk_surjective c
    exact ⟨Quot.mk _ (⟨(G t).symm y, (off y t).1 hc⟩, t), Subtype.ext (Prod.ext ((G t).apply_symm_apply y) rfl)⟩
  have oΦ : IsOpenMap Φ₀ := fun W hW => by
    have : Φ₀ '' W = φ '' (Quot.mk _ ⁻¹' W) := by
      ext c
      constructor
      · rintro ⟨x, hx, rfl⟩
        obtain ⟨x, rfl⟩ := Quot.exists_rep x
        exact ⟨x, hx, rfl⟩
      · rintro ⟨x, hx, rfl⟩
        exact ⟨_, hx, rfl⟩
    rw [this]
    exact oφ _ (hW.preimage continuous_quot_mk)
  exact ⟨(Equiv.ofBijective Φ₀ ⟨iΦ, sΦ⟩).toHomeomorphOfContinuousOpen (continuous_quot_lift _ cφ) oΦ, fun z t ht =>
    Prod.ext (congrArg (fun e : Y ≃ Y => e z.1) (GI t ht)) rfl⟩

end QOU.Core.SimplexGluing
