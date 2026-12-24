import MathlibExt.DGBimodule.HomAll
import MathlibExt.DGBimodule.Contraction

/-!
# Complexes of linear maps over a field

* `homAllPost_isQuasiIso`: over a field a quasi-isomorphism `Y → Y'` induces a quasi-isomorphism
  `Hom (N, Y) → Hom (N, Y')`.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

section Ring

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

end Ring

variable {k L : Type u} {G : Type v} [Field k] [Ring L] [Algebra k L] [AddCommGroup G] [DecidableEq G]
  {𝓛 : G → Submodule k L}

/-- Homogeneous linear maps that choose a representative of the class of every cocycle. -/
theorem exists_rep {S T : Type u} [Ring S] [Algebra k S] [Ring T] [Algebra k T] {𝒮 : G → Submodule k S}
    {𝒯 : G → Submodule k T} {Y Y' : BiCpx 𝒮 𝒯} {f : BiCpx.Hom Y Y'} (hf : f.IsQuasiIso) : ∃ (a : Y'.X →ₗ[k] Y.X) (b : Y'.X →ₗ[k] Y'.X),
    (∀ i, ∀ y ∈ Y'.gr i, a y ∈ Y.gr i) ∧ (∀ (p : ℤ) (g : G), ∀ y ∈ Y'.gr (p, g), b y ∈ Y'.gr (p - 1, g)) ∧
      (∀ y, Y.d (a y) = 0) ∧ ∀ y, Y'.d y = 0 → y = f.f (a y) + Y'.d (b y) := by
  have h : ∀ i : ℤ × G, ∃ (a : Y'.X →ₗ[k] Y.X) (b : Y'.X →ₗ[k] Y'.X), (∀ y, a y ∈ Y.gr i) ∧ (∀ y, b y ∈ Y'.gr (i.1 - 1, i.2)) ∧
      (∀ y, Y.d (a y) = 0) ∧ ∀ y ∈ Y'.gr i, Y'.d y = 0 → y = f.f (a y) + Y'.d (b y) := fun i => by
    let Z : Submodule k Y.X := Y.gr i ⊓ LinearMap.ker Y.d
    let D : (Z × Y'.gr (i.1 - 1, i.2)) →ₗ[k] Y'.X := (f.f ∘ₗ Z.subtype).coprod (Y'.d ∘ₗ Submodule.subtype _)
    obtain ⟨σ, hσ⟩ := D.rangeRestrict.exists_rightInverse_of_surjective D.range_rangeRestrict
    obtain ⟨e, he⟩ := σ.exists_extend
    refine ⟨Z.subtype ∘ₗ LinearMap.fst _ _ _ ∘ₗ e, Submodule.subtype _ ∘ₗ LinearMap.snd _ _ _ ∘ₗ e, fun y => (e y).1.2.1,
      fun y => (e y).2.2, fun y => (e y).1.2.2, fun y hy hd => ?_⟩
    obtain ⟨x, hx, hxd, z, hz, e1⟩ := hf.surj_homogeneous (p := i.1) (g := i.2) hy hd
    have h1 : y ∈ LinearMap.range D := ⟨(⟨x, hx, hxd⟩, ⟨z, hz⟩), e1.symm⟩
    have h2 : e y = σ ⟨y, h1⟩ := LinearMap.congr_fun he ⟨y, h1⟩
    have h3 : D (e y) = y := by
      rw [h2]; exact congrArg Subtype.val (LinearMap.congr_fun hσ ⟨y, h1⟩)
    exact h3.symm
  choose a b h1 h2 h3 h4 using h
  let a' : Y'.X →ₗ[k] Y.X := glue Y'.internal fun i => a i ∘ₗ (Y'.gr i).subtype
  let b' : Y'.X →ₗ[k] Y'.X := glue Y'.internal fun i => b i ∘ₗ (Y'.gr i).subtype
  have ha : ∀ i, ∀ y ∈ Y'.gr i, a' y = a i y := fun i y hy => glue_apply Y'.internal _ hy
  have hb : ∀ i, ∀ y ∈ Y'.gr i, b' y = b i y := fun i y hy => glue_apply Y'.internal _ hy
  refine ⟨a', b', fun i y hy => by rw [ha i y hy]; exact h1 i y, fun p g y hy => by rw [hb _ y hy]; exact h2 (p, g) y,
    fun y => ?_, fun y hy => ?_⟩
  · exact LinearMap.congr_fun (hom_ext Y'.internal (f := Y.d ∘ₗ a') (g := 0) fun i y hy => by
      rw [LinearMap.comp_apply, ha i y hy]; exact h3 i y) y
  · refine eq_of_sub_eq_zero (eq_zero_of_proj Y'.internal fun i => ?_)
    have h5 : ∀ y, a' (proj Y'.internal i y) = proj Y.internal i (a' y) := fun y =>
      LinearMap.congr_fun (hom_ext Y'.internal (f := a' ∘ₗ proj Y'.internal i) (g := proj Y.internal i ∘ₗ a') fun j y hy => by
        have := h1 j y
        rw [← ha j y hy] at this
        rw [LinearMap.comp_apply, LinearMap.comp_apply]
        by_cases hij : j = i
        · subst hij; rw [proj_same _ hy, proj_same _ this]
        · rw [proj_ne _ hij hy, proj_ne _ hij this, map_zero]) y
    have h6 : ∀ y, b' (proj Y'.internal i y) = proj Y'.internal (i.1 - 1, i.2) (b' y) := fun y =>
      LinearMap.congr_fun (hom_ext Y'.internal (f := b' ∘ₗ proj Y'.internal i) (g := proj Y'.internal (i.1 - 1, i.2) ∘ₗ b')
        fun j y hy => by
        have := h2 j y
        rw [← hb j y hy] at this
        rw [LinearMap.comp_apply, LinearMap.comp_apply]
        by_cases hij : j = i
        · subst hij; rw [proj_same _ hy, proj_same _ this]
        · rw [proj_ne _ hij hy, proj_ne _ (fun e => hij ?_) this, map_zero]
          rw [Prod.ext_iff] at e
          exact Prod.ext (by have : j.1 - 1 = i.1 - 1 := e.1; omega) e.2) y
    have h7 := h4 i _ (proj_mem Y'.internal i y) (BiCpx.proj_cocycle hy i)
    rw [← ha i _ (proj_mem Y'.internal i y), ← hb i _ (proj_mem Y'.internal i y), h5, h6] at h7
    rw [map_sub, map_add, BiCpx.proj_hom, BiCpx.proj_d (p := i.1) (g := i.2), sub_eq_zero]
    exact h7

variable {N Y Y' : Bi 𝓛} (hL : IsInternal 𝓛)

/-- A cocycle of `Hom (N, Y)` is cohomologous to its composition with `π`. -/
theorem ha_pi {s : N.X →ₗ[k] N.X} (hs : ∀ (p : ℤ) (g : G), ∀ x ∈ N.gr (p, g), s x ∈ N.gr (p - 1, g)) {m : ℤ} {g : G}
    {φ : N.X →ₗ[k] Y.X} (h : Bideg (X := N) (Y := Y) φ m g) (hd : ∀ n, Y.d (φ n) = (eps m : k) • φ (N.d n)) :
    ∃ χ : N.X →ₗ[k] Y.X, Bideg (X := N) (Y := Y) χ (m - 1) g ∧
      ∀ n, φ n = φ (hpi N s n) + (Y.d (χ n) + (eps m : k) • χ (N.d n)) := by
  refine ⟨(eps m : k) • φ ∘ₗ s, Bideg.smul _ (Bideg.comp (Y := N) h (fun p l x hx => ?_) (show -1 + m = m - 1 by ring) (zero_add g)), fun n => ?_⟩
  · rw [add_zero]; exact hs p l x hx
  · change φ n = φ (hpi N s n) + (Y.d ((eps m : k) • φ (s n)) + (eps m : k) • (eps m : k) • φ (s (N.d n)))
    rw [map_smul, hd, eps_sq, eps_sq, ← map_add, ← map_add, ← eq_hpi]

/-- **Over a field `Hom (N, -)` preserves quasi-isomorphisms.** -/
theorem homAllPost_isQuasiIso (N : Bi 𝓛) {f : BiCpx.Hom Y Y'} (hf : f.IsQuasiIso) : (homAllPost hL N f).IsQuasiIso := by
  obtain ⟨s, -, hs, h1, h2, -⟩ := exists_contraction N
  refine BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i φ hφ hd => ?_) fun i φ hφ hd hz => ?_
  · obtain ⟨a, b, a1, b1, a2, ab⟩ := exists_rep hf
    have hφ' := haVal_bideg hL hφ
    have hc := (ha_cocycle (m := i.1) (g := i.2) hL hφ).1 hd
    obtain ⟨χ, c1, c2⟩ := ha_pi hs hφ' hc
    have hπ : ∀ p l, ∀ n ∈ N.gr (p, l), hpi N s n ∈ N.gr (p, l) := fun p l n hn => hpi_mem hs hn
    have h3 : Bideg (X := N) (Y := Y) (a ∘ₗ haVal φ ∘ₗ hpi N s) i.1 i.2 := fun p l n hn => a1 _ _ (hφ' _ _ _ (hπ _ _ _ hn))
    have h4 := haMk_mem hL h3
    refine ⟨haMk hL _ h3, (ha_cocycle (m := i.1) (g := i.2) hL h4).2 fun n => ?_, ?_⟩
    · change Y.d (a _) = (eps i.1 : k) • a (haVal φ (hpi N s (N.d n)))
      rw [a2, h2, map_zero, map_zero, smul_zero]
    · obtain ⟨w, hw⟩ := (ha_coboundary (m := i.1) (g := i.2) hL (sub_mem hφ ((homAllPost hL N f).mem h4))).2
        ⟨χ + b ∘ₗ haVal φ ∘ₗ hpi N s, Bideg.add c1 fun p l n hn => by
          have := b1 _ _ _ (hφ' _ _ _ (hπ _ _ _ hn))
          rwa [show p + i.1 - 1 = p + (i.1 - 1) by ring] at this, fun n => by
          rw [map_sub, LinearMap.sub_apply, homAllPost_val]
          change haVal φ n - f.f (a (haVal φ (hpi N s n))) = Y'.d (χ n + b (haVal φ (hpi N s n))) +
            (eps i.1 : k) • (χ (N.d n) + b (haVal φ (hpi N s (N.d n))))
          have h5 := ab (haVal φ (hpi N s n)) (by rw [hc, h1, map_zero, smul_zero])
          rw [h2, map_zero, map_zero, add_zero, map_add, sub_eq_iff_eq_add', ← add_assoc, add_comm (Y'.d (χ n)), ← add_assoc,
            ← h5, add_assoc]
          exact c2 n⟩
      exact ⟨w, sub_eq_iff_eq_add'.1 hw⟩
  · obtain ⟨t, ht1, ht2⟩ := exists_section Y
    have hφ' := haVal_bideg hL hφ
    have hc := (ha_cocycle (m := i.1) (g := i.2) hL hφ).1 hd
    obtain ⟨χ, c1, c2⟩ := ha_pi hs hφ' hc
    obtain ⟨χ', d1, d2⟩ := (ha_coboundary (m := i.1) (g := i.2) hL ((homAllPost hL N f).mem hφ)).1 hz
    refine (ha_coboundary (m := i.1) (g := i.2) hL hφ).2 ⟨χ + t ∘ₗ haVal φ ∘ₗ hpi N s, Bideg.add c1 fun p l n hn => by
      have := ht1 _ _ _ (hφ' _ _ _ (hpi_mem hs hn))
      rwa [show p + i.1 - 1 = p + (i.1 - 1) by ring] at this, fun n => ?_⟩
    change haVal φ n = Y.d (χ n + t (haVal φ (hpi N s n))) + (eps i.1 : k) • (χ (N.d n) + t (haVal φ (hpi N s (N.d n))))
    obtain ⟨w, hw⟩ := hf.inj (haVal φ (hpi N s n)) (by rw [hc, h1, map_zero, smul_zero]) ⟨χ' (hpi N s n), by
      have := d2 (hpi N s n)
      rwa [h1, map_zero, smul_zero, add_zero] at this⟩
    have h5 : Y.d (t (haVal φ (hpi N s n))) = haVal φ (hpi N s n) := by rw [hw, ht2]
    rw [h2, map_zero, map_zero, add_zero, map_add, h5, add_comm (Y.d (χ n)), add_assoc]
    exact c2 n

end MathlibExt.DGBimodule
