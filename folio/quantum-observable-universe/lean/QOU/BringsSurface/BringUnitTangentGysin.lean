import QOU.BringsSurface.BringMapChain
import Mathlib.Data.ZMod.QuotientGroup
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Tactic.Abel

/-!
# The unit tangent bundle of Bring's surface: `H₁(T¹B; ℤ) ≅ ℤ⁸ ⊕ ℤ/6` from the Gysin sequence

Owner ruling 2026-12-11 ("Formalise now"), block
`prop:complexified-cartan-modular-double-hitchin`. The earlier module took
`BringUnitTangentH1 := (Fin 8 → ℤ) × ZMod 6` as a definition, so the isomorphism of item 2 was
built into the type. Here the group `H = H₁(T¹B; ℤ)` is arbitrary: all that is assumed is the
tail of the Gysin sequence of the circle bundle `S¹ → T¹B → B`,

  `H₁(S¹) = ℤ  --i-->  H  --p-->  H₁(B) = ℤ⁸  --> 0`,

exact at `H` and `ℤ⁸`, with `ker i` the multiples of the Euler number `|χ(B)| = 6`. These inputs
are the cited topology (Gysin sequence of an oriented circle bundle; the Euler class of `T¹B`
is `χ(B)`; `H₁(B) ≅ ℤ^{2g}`). From them we prove `H ≃+ ℤ⁸ × ℤ/6` (`gysin_split`): the free
quotient splits, and the fibre class has order exactly `6`. The `6` is the Euler characteristic
of the map computed in `BringMapChain.bring_chi`. Items 1, 3 and 4 of the block are proved in
`ComplexifiedCartanModularDoubleHitchinBridge` (not imported here).

-/

namespace QOU.BringsSurface.UnitTangentGysin

open QOU.BringsSurface.BringMapChain CombinatorialMapEuler

/-- **The split Gysin sequence.** If `ℤ --i--> H --p--> ℤ⁸ --> 0` is exact and `i n = 0` exactly
when `6 ∣ n`, then `H ≃+ ℤ⁸ × ℤ/6`. -/
theorem gysin_split {H : Type*} [AddCommGroup H] (i : ℤ →+ H) (p : H →+ (Fin 8 → ℤ))
    (hp : Function.Surjective p) (hex : ∀ h, p h = 0 ↔ ∃ n, i n = h)
    (hker : ∀ n, i n = 0 ↔ (6 : ℤ) ∣ n) :
    Nonempty (H ≃+ (Fin 8 → ℤ) × ZMod 6) := by
  -- a section of `p` on the basis vectors
  choose e he using fun j : Fin 8 => hp (Pi.single j 1)
  let s : (Fin 8 → ℤ) →+ H :=
    { toFun := fun v => ∑ j, v j • e j
      map_zero' := by simp
      map_add' := fun v w => by simp [add_smul, Finset.sum_add_distrib] }
  have hps : ∀ v, p (s v) = v := by
    intro v
    show p (∑ j, v j • e j) = v
    rw [map_sum]
    simp only [map_zsmul, he]
    ext k
    simp [Finset.sum_apply, Pi.single_apply]
  have hpi : ∀ n, p (i n) = 0 := fun n => (hex _).2 ⟨n, rfl⟩
  -- the fibre map descends to `ℤ/6`
  let ib : ZMod 6 →+ H := ZMod.lift 6 ⟨i, by
    have := (hker 6).2 (dvd_refl _); simpa using this⟩
  have hib : ∀ n : ℤ, ib (n : ZMod 6) = i n := fun n => ZMod.lift_coe 6 _ n
  let Φ : (Fin 8 → ℤ) × ZMod 6 →+ H :=
    { toFun := fun x => s x.1 + ib x.2
      map_zero' := by simp
      map_add' := fun x y => by simp only [Prod.fst_add, Prod.snd_add, map_add]; abel }
  have hinj : Function.Injective Φ := by
    rw [injective_iff_map_eq_zero]
    rintro ⟨v, a⟩ h
    change s v + ib a = 0 at h
    obtain ⟨n, rfl⟩ := ZMod.intCast_surjective a
    rw [hib] at h
    have hv : v = 0 := by
      have := congrArg p h
      rwa [map_add, hps, hpi, add_zero, map_zero] at this
    subst hv
    have h0 : i n = 0 := by simpa [s] using h
    have h6 := (hker n).1 h0
    refine Prod.ext rfl ?_
    show (n : ZMod 6) = 0
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd n 6).2 (by exact_mod_cast h6)
  have hsurj : Function.Surjective Φ := by
    intro h
    obtain ⟨n, hn⟩ := (hex (h - s (p h))).1 (by rw [map_sub, hps, sub_self])
    refine ⟨(p h, (n : ZMod 6)), ?_⟩
    show s (p h) + ib n = h
    rw [hib, hn]; abel
  exact ⟨(AddEquiv.ofBijective Φ ⟨hinj, hsurj⟩).symm⟩

/-- The model group satisfies the hypotheses, so the hypotheses are consistent. -/
theorem gysin_hypotheses_consistent :
    ∃ (i : ℤ →+ (Fin 8 → ℤ) × ZMod 6) (p : (Fin 8 → ℤ) × ZMod 6 →+ (Fin 8 → ℤ)),
      Function.Surjective p ∧ (∀ h, p h = 0 ↔ ∃ n, i n = h) ∧ (∀ n, i n = 0 ↔ (6 : ℤ) ∣ n) := by
  refine ⟨(AddMonoidHom.inr _ _).comp (Int.castAddHom (ZMod 6)), AddMonoidHom.fst _ _,
    fun v => ⟨(v, 0), rfl⟩,
    ?_, ?_⟩
  · rintro ⟨v, t⟩
    constructor
    · intro hv
      obtain ⟨n, rfl⟩ := ZMod.intCast_surjective t
      exact ⟨n, Prod.ext (by simpa using hv.symm) rfl⟩
    · rintro ⟨n, hn⟩
      rw [← hn]; rfl
  · intro n
    show ((0 : Fin 8 → ℤ), ((n : ZMod 6))) = 0 ↔ _
    rw [Prod.mk_eq_zero]
    simp [ZMod.intCast_zmod_eq_zero_iff_dvd]

/-! ## Item 2 of the block -/

/-- **Item 2: `H₁(T¹B; ℤ) ≅ ℤ⁸ ⊕ ℤ/6`.** The map has `120` darts (the index of the surface
group in `Δ⁺(2,4,5)`) and Euler characteristic `−6`, so the torsion order `−χ = 2g − 2` is `6`
and the free rank `2 − χ = 8`; for any group `H` sitting in the Gysin sequence
`ℤ → H → ℤ⁸ → 0` with fibre class of order `−χ = 6`, `H ≃+ ℤ⁸ × ℤ/6`. -/
theorem bring_unit_tangent_h1 :
    Fintype.card Dart = 120 ∧
    ((numCycles σ : ℤ) - numCycles α + numCycles (σ * α) = -6) ∧
    (2 * 4 - 2 : ℤ) = -((numCycles σ : ℤ) - numCycles α + numCycles (σ * α)) ∧
    (2 - ((numCycles σ : ℤ) - numCycles α + numCycles (σ * α)) = 8) ∧
    ∀ {H : Type} [AddCommGroup H] (i : ℤ →+ H) (p : H →+ (Fin 8 → ℤ)),
      Function.Surjective p → (∀ h, p h = 0 ↔ ∃ n, i n = h) →
      (∀ n, i n = 0 ↔ (6 : ℤ) ∣ n) → Nonempty (H ≃+ (Fin 8 → ℤ) × ZMod 6) := by
  refine ⟨?_, bring_chi, by rw [bring_chi]; norm_num, by rw [bring_chi]; norm_num,
    fun i p hp hex hker => gysin_split i p hp hex hker⟩
  rw [Fintype.card_perm, Fintype.card_fin]; rfl

end QOU.BringsSurface.UnitTangentGysin
