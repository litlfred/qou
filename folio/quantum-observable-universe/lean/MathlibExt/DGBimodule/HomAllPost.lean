import MathlibExt.DGBimodule.HomAll
import MathlibExt.DGBimodule.Contraction
import MathlibExt.DGBimodule.Cone

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Complexes of linear maps

`N` is a bounded complex with a homotopy `s` such that, on each part of `N`, the map `π = 1 - d s - s d` factors through a
projective module over the base ring `R`.

* `homAll_exact`: then `Hom (N, Y)` is exact for every exact `Y`.
* `homAllPost_isQuasiIso`: hence a quasi-isomorphism `Y → Y'` induces a quasi-isomorphism `Hom (N, Y) → Hom (N, Y')`.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R L : Type u} {G : Type v} [CommRing R] [Ring L] [Algebra R L] [AddCommGroup G] [DecidableEq G]
  {𝓛 : G → Submodule R L} {N Y Y' : Bi 𝓛} (hL : IsInternal 𝓛)

theorem ha_cocycle {m : ℤ} {g : G} {φ : (homAll N Y hL).X} (h : φ ∈ (homAll N Y hL).gr (m, g)) :
    (homAll N Y hL).d φ = 0 ↔ ∀ n, Y.d (haVal φ n) = (eps m : R) • haVal φ (N.d n) := by
  constructor
  · intro h0 x
    have := hlD_deg (haVal_bideg hL h) x
    rw [← haVal_d, h0, map_zero] at this
    exact sub_eq_zero.1 this.symm
  · intro h0
    exact haVal_injective hL (LinearMap.ext fun x => (hlD_deg (haVal_bideg hL h) x).trans
      ((sub_eq_zero.2 (h0 x)).trans (by rw [map_zero]; rfl)))

theorem ha_coboundary {m : ℤ} {g : G} {φ : (homAll N Y hL).X} (h : φ ∈ (homAll N Y hL).gr (m, g)) :
    (∃ w, φ = (homAll N Y hL).d w) ↔ ∃ ψ : N.X →ₗ[R] Y.X, Bideg (X := N) (Y := Y) ψ (m - 1) g ∧
      ∀ x, haVal φ x = Y.d (ψ x) + (eps m : R) • ψ (N.d x) := by
  constructor
  · intro hw
    obtain ⟨w, hw', rfl⟩ := BiCpx.exists_homogeneous h hw
    refine ⟨haVal w, haVal_bideg hL hw', fun x => ?_⟩
    have := hlD_deg (haVal_bideg hL hw') x
    rw [eps_pred, neg_smul, sub_neg_eq_add] at this
    exact this
  · rintro ⟨ψ, a, c⟩
    refine ⟨haMk hL (i := (m - 1, g)) ψ a, haVal_injective hL (LinearMap.ext fun x => (c x).trans ?_)⟩
    have := hlD_deg a x
    rw [eps_pred, neg_smul, sub_neg_eq_add] at this
    exact this.symm

/-- Composition with a map of the second complex. -/
def homAllPost (N : Bi 𝓛) (f : BiCpx.Hom Y Y') : BiCpx.Hom (homAll N Y hL) (homAll N Y' hL) where
  f := (show HAX N Y →ₗ[R] HAX N Y' from LinearMap.llcomp R N.X Y.X Y'.X f.f).restrict fun φ hφ => by
    refine Submodule.iSup_induction (haGr N Y)
      (motive := fun φ => (LinearMap.llcomp R N.X Y.X Y'.X f.f φ : HAX N Y') ∈ ⨆ i, haGr N Y' i)
      hφ (fun i φ h => ?_) (by simp only [map_zero]; exact zero_mem _) fun φ ψ h h' => by
        simp only [map_add]; exact add_mem h h'
    exact Submodule.mem_iSup_of_mem i fun p l x hx => f.mem (h _ _ _ hx)
  left a φ := Subtype.ext (LinearMap.ext fun x => f.left a _)
  right a φ := rfl
  mem {i φ} h := fun p l x hx => f.mem (h _ _ _ hx)
  comm φ := Subtype.ext (LinearMap.ext fun x => by
    change f.f (Y.d (haVal φ x) - Y.sgn (haVal φ (N.sgn (N.d x)))) =
      Y'.d (f.f (haVal φ x)) - Y'.sgn (f.f (haVal φ (N.sgn (N.d x))))
    rw [map_sub, hom_sgn, f.comm])

theorem homAllPost_val (f : BiCpx.Hom Y Y') (φ : (homAll N Y hL).X) (n : N.X) :
    haVal ((homAllPost hL N f).f φ) n = f.f (haVal φ n) := rfl

/-- A cocycle of `Hom (N, Y)` is cohomologous to its composition with `π`. -/
theorem ha_pi {s : N.X →ₗ[R] N.X} (hs : ∀ (p : ℤ) (g : G), ∀ x ∈ N.gr (p, g), s x ∈ N.gr (p - 1, g)) {m : ℤ} {g : G}
    {φ : N.X →ₗ[R] Y.X} (h : Bideg (X := N) (Y := Y) φ m g) (hd : ∀ n, Y.d (φ n) = (eps m : R) • φ (N.d n)) :
    ∃ χ : N.X →ₗ[R] Y.X, Bideg (X := N) (Y := Y) χ (m - 1) g ∧
      ∀ n, φ n = φ (hpi N s n) + (Y.d (χ n) + (eps m : R) • χ (N.d n)) := by
  refine ⟨(eps m : R) • φ ∘ₗ s, Bideg.smul _ (Bideg.comp (Y := N) h (fun p l x hx => ?_) (show -1 + m = m - 1 by ring) (zero_add g)), fun n => ?_⟩
  · rw [add_zero]; exact hs p l x hx
  · change φ n = φ (hpi N s n) + (Y.d ((eps m : R) • φ (s n)) + (eps m : R) • (eps m : R) • φ (s (N.d n)))
    rw [map_smul, hd, eps_sq, eps_sq, ← map_add, ← map_add, ← eq_hpi]

/-- On each part of `N` the map `π = 1 - d s - s d` factors through a projective module. -/
def FactorsProj (N : Bi 𝓛) (s : N.X →ₗ[R] N.X) : Prop := ∀ i, ∃ (Q : Type u) (_ : AddCommGroup Q) (_ : Module R Q)
  (α : N.X →ₗ[R] Q) (β : Q →ₗ[R] N.X), Module.Projective R Q ∧ (∀ q, β q ∈ N.gr i) ∧ ∀ x ∈ N.gr i, hpi N s x = β (α x)

/-- **`Hom (N, Y)` is exact** if `Y` is exact. -/
theorem homAll_exact {s : N.X →ₗ[R] N.X} (hs : ∀ (p : ℤ) (g : G), ∀ x ∈ N.gr (p, g), s x ∈ N.gr (p - 1, g))
    (hb : N.Bounded) (hπ : FactorsProj N s) (hY : Y.Exact) : (homAll N Y hL).Exact := by
  obtain ⟨M, hM⟩ := hb
  rintro ⟨m, g⟩
  -- induction on the largest degree in which the cocycle is not zero
  have key : ∀ (n : ℕ), ∀ φ ∈ (homAll N Y hL).gr (m, g), (homAll N Y hL).d φ = 0 →
      (∀ (p : ℤ) (l : G), n - M ≤ p → ∀ x ∈ N.gr (p, l), haVal φ x = 0) → ∃ w, φ = (homAll N Y hL).d w := by
    intro n
    induction n with
    | zero =>
      intro φ hφ hd h0
      refine ⟨0, haVal_injective hL (hom_ext N.internal fun i x hx => ?_)⟩
      rw [map_zero, map_zero, LinearMap.zero_apply]
      obtain hi | hi := le_or_gt (-M) i.1
      · exact h0 i.1 i.2 (by push_cast; omega) x hx
      · have hx : x ∈ N.gr (i.1, i.2) := hx
        rw [hM i.1 i.2 (lt_abs.2 (Or.inr (by omega))), Submodule.mem_bot] at hx
        rw [hx, map_zero]
    | succ n ih =>
      intro φ hφ hd h0
      have hφ' := haVal_bideg hL hφ
      have hc := (ha_cocycle (m := m) (g := g) hL hφ).1 hd
      obtain ⟨χ, c1, c2⟩ := ha_pi hs hφ' hc
      have hl : ∀ l : G, ∃ η : N.X →ₗ[R] Y.X, (∀ x, η x ∈ Y.gr (n - M + (m - 1), l + g)) ∧
          ∀ x ∈ N.gr (n - M, l), Y.d (η x) = haVal φ (hpi N s x) := fun l => by
        obtain ⟨Q, _, _, α, β, hQ, hβ, hαβ⟩ := hπ (n - M, l)
        let D : Y.gr (n - M + (m - 1), l + g) →ₗ[R] Y.X := Y.d ∘ₗ Submodule.subtype _
        have hr : ∀ q, haVal φ (β q) ∈ LinearMap.range D := fun q => by
          have h1 := hφ' _ _ _ (hβ q)
          have h2 : Y.d (haVal φ (β q)) = 0 := by
            rw [hc, h0 (n - M + 1) l (by push_cast; omega) _ (N.d_mem (hβ q)), smul_zero]
          obtain ⟨w, hw, e⟩ := BiCpx.exists_homogeneous h1 (hY _ _ h1 h2)
          rw [show (n : ℤ) - M + m - 1 = n - M + (m - 1) by ring] at hw
          exact ⟨⟨w, hw⟩, e.symm⟩
        obtain ⟨σ, hσ⟩ := Module.projective_lifting_property D.rangeRestrict ((haVal φ ∘ₗ β).codRestrict _ hr)
          D.surjective_rangeRestrict
        refine ⟨Submodule.subtype _ ∘ₗ σ ∘ₗ α, fun x => (σ (α x)).2, fun x hx => ?_⟩
        rw [hαβ x hx]
        exact congrArg Subtype.val (LinearMap.congr_fun hσ (α x))
      choose η e1 e2 using hl
      let η' : N.X →ₗ[R] Y.X := glue N.internal fun i => if i.1 = n - M then η i.2 ∘ₗ (N.gr i).subtype else 0
      have hη1 : ∀ l, ∀ x ∈ N.gr (n - M, l), η' x = η l x := fun l x hx => by
        refine (glue_apply N.internal _ hx).trans ?_
        rw [if_pos rfl]; rfl
      have hη0 : ∀ p l, p ≠ n - M → ∀ x ∈ N.gr (p, l), η' x = 0 := fun p l hp x hx => by
        refine (glue_apply N.internal _ hx).trans ?_
        rw [if_neg hp]; rfl
      have hηd : Bideg (X := N) (Y := Y) η' (m - 1) g := fun p l x hx => by
        by_cases hp : p = n - M
        · subst hp; rw [hη1 l x hx]; exact e1 l x
        · rw [hη0 p l hp x hx]; exact zero_mem _
      let w := haMk hL (i := (m - 1, g)) (χ + η') (Bideg.add c1 hηd)
      have hw : (homAll N Y hL).d w ∈ (homAll N Y hL).gr (m, g) :=
        (homAll N Y hL).d_mem' (sub_add_cancel m 1) (haMk_mem hL _)
      have hwv : ∀ x, haVal ((homAll N Y hL).d w) x = Y.d (χ x + η' x) + (eps m : R) • (χ (N.d x) + η' (N.d x)) := fun x => by
        have := hlD_deg (Bideg.add c1 hηd) x
        rw [eps_pred, neg_smul, sub_neg_eq_add] at this
        exact this
      obtain ⟨w', hw'⟩ := ih (φ - (homAll N Y hL).d w) (sub_mem hφ hw) (by rw [map_sub, hd, BiCpx.d_d, sub_zero])
        fun p l hp x hx => by
          have h1 : η' (N.d x) = 0 := hη0 (p + 1) l (by omega) _ (N.d_mem hx)
          have h2 : Y.d (η' x) = haVal φ (hpi N s x) := by
            by_cases hp' : p = n - M
            · subst hp'; rw [hη1 l x hx, e2 l x hx]
            · rw [hη0 p l hp' x hx, map_zero, h0 p l (by push_cast; omega) _ (hpi_mem hs hx)]
          rw [map_sub, LinearMap.sub_apply, hwv, h1, map_add, h2, add_zero]
          conv_lhs => rw [c2 x]
          abel1
      exact ⟨w + w', by rw [map_add, ← hw']; abel1⟩
  intro φ hφ hd
  refine key (2 * M + 1).toNat φ hφ hd fun p l hp x hx => ?_
  rw [hM p l (lt_of_lt_of_le (by omega : M < p) (le_abs_self p)), Submodule.mem_bot] at hx
  rw [hx, map_zero]

/-- **`Hom (N, -)` preserves quasi-isomorphisms.** -/
theorem homAllPost_isQuasiIso {s : N.X →ₗ[R] N.X} (hs : ∀ (p : ℤ) (g : G), ∀ x ∈ N.gr (p, g), s x ∈ N.gr (p - 1, g))
    (hb : N.Bounded) (hπ : FactorsProj N s) {f : BiCpx.Hom Y Y'} (hf : f.IsQuasiIso) :
    (homAllPost hL N f).IsQuasiIso := by
  have hex : (homAll N (cone f) hL).Exact := homAll_exact hL hs hb hπ (cone_exact hf)
  refine BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i φ hφ hd => ?_) fun i φ hφ hd hz => ?_
  · obtain ⟨m, g⟩ := i
    have hφ' := haVal_bideg hL hφ
    have hc := (ha_cocycle hL hφ).1 hd
    let ψ : N.X →ₗ[R] (cone f).X := (LinearMap.inr R Y.X Y'.X) ∘ₗ haVal φ
    have hψ : Bideg (X := N) (Y := cone f) ψ m g := fun p l x hx => ⟨zero_mem _, hφ' p l x hx⟩
    have h1 := haMk_mem hL (i := (m, g)) hψ
    obtain ⟨χ, c1, c2⟩ := (ha_coboundary hL h1).1 (hex _ _ h1 ((ha_cocycle hL h1).2 fun n => by
      change (cone f).d (0, haVal φ n) = (eps m : R) • ((0, haVal φ (N.d n)) : Y.X × Y'.X)
      rw [cone_d, map_zero, map_zero, neg_zero, zero_add, hc, Prod.smul_mk, smul_zero]))
    let a : N.X →ₗ[R] Y.X := LinearMap.fst R Y.X Y'.X ∘ₗ χ
    let b : N.X →ₗ[R] Y'.X := LinearMap.snd R Y.X Y'.X ∘ₗ χ
    have ha : Bideg (X := N) (Y := Y) a m g := fun p l x hx => by
      have : a x ∈ Y.gr (p + (m - 1) + 1, l + g) := (c1 p l x hx).1
      rwa [show p + (m - 1) + 1 = p + m by ring] at this
    have e1 : ∀ n, (0 : Y.X) = -Y.d (a n) + (eps m : R) • a (N.d n) := fun n => congrArg Prod.fst (c2 n)
    have e2 : ∀ n, haVal φ n = f.f (a n) + Y'.d (b n) + (eps m : R) • b (N.d n) := fun n => congrArg Prod.snd (c2 n)
    have h2 := haMk_mem hL (i := (m, g)) ha
    refine ⟨haMk hL a ha, (ha_cocycle hL h2).2 fun n => (neg_add_eq_zero.1 (e1 n).symm), ?_⟩
    obtain ⟨w, hw⟩ := (ha_coboundary hL (sub_mem hφ ((homAllPost hL N f).mem h2))).2 ⟨b, fun p l x hx => (c1 p l x hx).2, fun n => by
      rw [map_sub, LinearMap.sub_apply, homAllPost_val, e2 n]
      change f.f (a n) + _ + _ - f.f (a n) = _
      abel1⟩
    exact ⟨w, sub_eq_iff_eq_add'.1 hw⟩
  · obtain ⟨m, g⟩ := i
    have hφ' := haVal_bideg hL hφ
    have hc := (ha_cocycle hL hφ).1 hd
    obtain ⟨ω, d1, d2⟩ := (ha_coboundary hL ((homAllPost hL N f).mem hφ)).1 hz
    let ψ : N.X →ₗ[R] (cone f).X := (haVal φ).prod (-ω)
    have hψ : Bideg (X := N) (Y := cone f) ψ (m - 1) g := fun p l x hx => ⟨by
      change haVal φ x ∈ Y.gr (p + (m - 1) + 1, l + g)
      rw [show p + (m - 1) + 1 = p + m by ring]; exact hφ' p l x hx, neg_mem (d1 p l x hx)⟩
    have h1 := haMk_mem hL (i := (m - 1, g)) hψ
    obtain ⟨χ, c1, c2⟩ := (ha_coboundary hL h1).1 (hex _ _ h1 ((ha_cocycle hL h1).2 fun n => by
      change (cone f).d (haVal φ n, -ω n) = (eps (m - 1) : R) • ((haVal φ (N.d n), -ω (N.d n)) : Y.X × Y'.X)
      have h3 : f.f (haVal φ n) = _ := d2 n
      rw [cone_d, hc, h3, eps_pred, Prod.smul_mk, neg_smul, neg_smul, smul_neg, map_neg]
      exact Prod.ext rfl (by dsimp only; abel1)))
    refine (ha_coboundary hL hφ).2 ⟨-(LinearMap.fst R Y.X Y'.X ∘ₗ χ), fun p l x hx => neg_mem ?_, fun n => ?_⟩
    · have : (χ x).1 ∈ Y.gr (p + (m - 1 - 1) + 1, l + g) := (c1 p l x hx).1
      rwa [show p + (m - 1 - 1) + 1 = p + (m - 1) by ring] at this
    · have : haVal φ n = -Y.d (χ n).1 + (eps (m - 1) : R) • (χ (N.d n)).1 := congrArg Prod.fst (c2 n)
      rw [this, eps_pred, neg_smul]
      change _ = Y.d (-(χ n).1) + (eps m : R) • (-(χ (N.d n)).1)
      rw [map_neg, smul_neg]

end MathlibExt.DGBimodule
