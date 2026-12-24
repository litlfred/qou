import MathlibExt.DGBimodule.DualizingOne

/-!
# Duality does not depend on the injective resolution

Let `I` and `J` be bounded complexes with injective terms over `S`, isomorphic in the derived category of bimodules. There is
a quasi-isomorphism `f : I → J` that is linear over `S`, and linear over `T` up to homotopy (`exists_comparison`). It follows
that `T = RHom_S (I, I)` implies `T = RHom_S (J, J)` (`BiCpx.DualLeft.of_qiso`).
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R S T A : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {s : S} {πS : S →ₐ[R] A} {I J : BiCpx 𝒮 𝒯}

/-- A quasi-isomorphism that is linear over `S`, and linear over `T` up to homotopy. -/
structure IsComparison (Z J : BiCpx 𝒮 𝒯) (f : Z.X →ₗ[R] J.X) : Prop where
  map : IsMap Z J f 0 0
  comm : ∀ x, J.d (f x) = f (Z.d x)
  surj : ∀ y, J.d y = 0 → ∃ x, Z.d x = 0 ∧ ∃ z, y = f x + J.d z
  inj : ∀ x, Z.d x = 0 → (∃ z, f x = J.d z) → ∃ w, x = Z.d w
  right : ∀ (g : ℤ), ∀ b ∈ 𝒯 g, ∃ l : Z.X →ₗ[R] J.X, IsMap Z J l (-1) g ∧ ∀ x, f (b • x) - b • f x = J.d (l x) + l (Z.d x)

theorem exists_comparison (hS : IsInternal 𝒮) (hJ : J.InjectiveLeft) (hb : J.Bounded) (h : BiCpx.QIso I J) :
    ∃ f, IsComparison I J f := by
  refine (h.iff (p := fun Z => ∃ f, IsComparison Z J f) fun Z Z' ρ hρ => ⟨?_, ?_⟩).2
    ⟨LinearMap.id, ⟨fun _ _ => rfl, fun p l x hx => by rw [add_zero, add_zero]; exact hx⟩, fun _ => rfl,
      fun y hy => ⟨y, hy, 0, by rw [map_zero, add_zero]; rfl⟩, fun _ _ h => h, fun g b _ => ⟨0, IsMap.zero _ _ _ _, fun x => by
        rw [LinearMap.id_apply, LinearMap.id_apply, sub_self]; simp⟩⟩
  · rintro ⟨f, h1, h2, h3, h4, h5⟩
    obtain ⟨f', a1, a2, χ, a3, a4⟩ := extend_cocycle (J := J) hS hJ hb hρ h1 fun x => by rw [eps_zero, one_smul, h2]
    simp only [eps_zero, one_smul] at a2 a4
    rw [zero_sub] at a3
    have hcoh : ∀ x, Z.d x = 0 → f x = f' (ρ.f x) + J.d (χ x) := fun x hx => by rw [a4, hx, map_zero, add_zero]
    refine ⟨f', a1, a2, fun y hy => ?_, fun x hx => ?_, fun g b hb' => ?_⟩
    · obtain ⟨x, hx, z, rfl⟩ := h3 y hy
      exact ⟨ρ.f x, by rw [← ρ.comm, hx, map_zero], χ x + z, by rw [hcoh x hx, map_add, add_assoc]⟩
    · rintro ⟨z, hz⟩
      obtain ⟨x, hx', w, rfl⟩ := hρ.surj x hx
      obtain ⟨v, rfl⟩ := h4 x hx' ⟨z - f' w + χ x, by
        rw [hcoh x hx', map_add, map_sub, ← hz, map_add, a2]; abel⟩
      exact ⟨ρ.f v + w, by rw [ρ.comm, map_add]⟩
    · obtain ⟨l, l1, l2⟩ := h5 g b hb'
      have m1 : IsMap Z' J (f' ∘ₗ Algebra.lsmul R R Z'.X b - Algebra.lsmul R R J.X b ∘ₗ f') 0 g :=
        (a1.comp (IsMap.right_mul hb') (zero_add _) (add_zero _)).sub
          ((IsMap.right_mul hb').comp a1 (zero_add _) (zero_add _))
      obtain ⟨ψ, c1, c2⟩ := inj_homotopic (J := J) hS hJ hb hρ (m := 0) m1 (fun x => by
          change J.d (f' (b • x) - b • f' x) = (eps 0 : R) • (f' (b • Z'.d x) - b • f' (Z'.d x))
          rw [eps_zero, one_smul, map_sub, a2, J.d_right, a2, Z'.d_right])
        (χ := l - (χ ∘ₗ Algebra.lsmul R R Z.X b - Algebra.lsmul R R J.X b ∘ₗ χ))
        (by
          rw [zero_sub]
          exact l1.sub ((a3.comp (IsMap.right_mul hb') (zero_add _) (add_zero _)).sub
            ((IsMap.right_mul hb').comp a3 (add_zero _) (zero_add _)))) fun x => by
          change f' (b • ρ.f x) - b • f' (ρ.f x) = J.d (l x - (χ (b • x) - b • χ x)) +
            (eps 0 : R) • (l (Z.d x) - (χ (b • Z.d x) - b • χ (Z.d x)))
          have e1 := l2 x
          rw [a4, a4, ρ.right, Z.d_right, smul_add, smul_add] at e1
          rw [eps_zero, one_smul, map_sub, map_sub, J.d_right]
          have e2 : f' (b • ρ.f x) - b • f' (ρ.f x) = J.d (l x) + l (Z.d x) - (J.d (χ (b • x)) + χ (b • Z.d x) -
            (b • J.d (χ x) + b • χ (Z.d x))) := by rw [← e1]; abel
          rw [e2]; abel
      rw [zero_sub] at c1
      refine ⟨ψ, c1, fun x => ?_⟩
      have := c2 x
      rw [eps_zero, one_smul] at this
      exact this
  · rintro ⟨f, h1, h2, h3, h4, h5⟩
    refine ⟨f ∘ₗ ρ.f, h1.comp (IsMap.hom ρ) (zero_add _) (zero_add _), fun x => ?_, fun y hy => ?_, fun x hx => ?_,
      fun g b hb' => ?_⟩
    · rw [LinearMap.comp_apply, h2, ← ρ.comm]; rfl
    · obtain ⟨x, hx, z, rfl⟩ := h3 y hy
      obtain ⟨x, hx', w, rfl⟩ := hρ.surj x hx
      exact ⟨x, hx', f w + z, by rw [map_add, map_add, h2, add_assoc]; rfl⟩
    · rintro ⟨z, hz⟩
      exact hρ.inj x hx (h4 _ (by rw [← ρ.comm, hx, map_zero]) ⟨z, hz⟩)
    · obtain ⟨l, l1, l2⟩ := h5 g b hb'
      refine ⟨l ∘ₗ ρ.f, l1.comp (IsMap.hom ρ) (zero_add _) (zero_add _), fun x => ?_⟩
      have := l2 (ρ.f x)
      rw [← ρ.right, ← ρ.comm] at this
      exact this

/-- **Duality does not depend on the injective resolution.** -/
theorem BiCpx.DualLeft.of_qiso (hS : IsPointOne 𝒮 s πS) (hI : I.InjectiveLeft) (hbI : I.Bounded) (hJ : J.InjectiveLeft)
    (hbJ : J.Bounded) (h : BiCpx.QIso I J) (hd : I.DualLeft) : J.DualLeft := by
  have hSi := hS.graded.internal
  obtain ⟨f, h1, h2, h3, h4, h5⟩ := exists_comparison hSi hJ hbJ h
  let F : BiCpx.Hom (I.viaS hS) (J.viaS hS) :=
    { f := f, left := h1.left, right := fun b x => h1.left (aev s b) x
      mem := fun {i x} hx => by have := h1.deg i.1 i.2 x hx; rwa [add_zero, add_zero] at this
      comm := fun x => (h2 x).symm }
  have hF : F.IsQuasiIso := ⟨h3, h4⟩
  have hid : ∀ Z : BiCpx 𝒮 𝒯, IsMap Z Z LinearMap.id 0 0 := fun Z =>
    ⟨fun _ _ => rfl, fun p l x hx => by rw [add_zero, add_zero]; exact hx⟩
  obtain ⟨g', a1', a2, χ', a3', a4⟩ := extend_cocycle (J := I) (ρ := F) hSi hI hbI hF (φ := LinearMap.id) (m := 0) (g := 0)
    ⟨(hid I).left, (hid I).deg⟩ fun x => by rw [eps_zero, one_smul]; rfl
  let g : J.X →ₗ[R] I.X := g'
  let χ : I.X →ₗ[R] I.X := χ'
  have a1 : IsMap J I g 0 0 := ⟨a1'.left, a1'.deg⟩
  have a3 : IsMap I I χ (-1) 0 := by have := a3'; rw [zero_sub] at this; exact ⟨this.left, this.deg⟩
  have a2 : ∀ y, I.d (g y) = g (J.d y) := fun y => by have := a2 y; rwa [eps_zero, one_smul] at this
  have a4 : ∀ x, x = g (f x) + (I.d (χ x) + χ (I.d x)) := fun x => by
    have := a4 x; rwa [eps_zero, one_smul] at this
  have c0 : IsMap J J (LinearMap.id - f ∘ₗ g) 0 0 := (hid J).sub (h1.comp a1 (zero_add _) (zero_add _))
  obtain ⟨k', c1', c2'⟩ := inj_homotopic (J := J) (ρ := F) hSi hJ hbJ hF (m := 0) (g := 0) (φ := LinearMap.id - f ∘ₗ g)
    ⟨c0.left, c0.deg⟩ (fun (x : J.X) => by
      change J.d (x - f (g x)) = (eps 0 : R) • (J.d x - f (g (J.d x)))
      rw [eps_zero, one_smul, map_sub, h2, a2]) (χ := f ∘ₗ χ)
    (by have := h1.comp a3 (add_zero _) (zero_add _); rw [zero_sub]; exact ⟨this.left, this.deg⟩) fun (x : I.X) => by
      change f x - f (g (f x)) = J.d (f (χ x)) + (eps 0 : R) • f (χ (I.d x))
      rw [eps_zero, one_smul, h2, ← map_add, ← map_sub]
      exact congrArg f (sub_eq_iff_eq_add'.2 (a4 x))
  let k : J.X →ₗ[R] J.X := k'
  have c1 : IsMap J J k (-1) 0 := by have := c1'; rw [zero_sub] at this; exact ⟨this.left, this.deg⟩
  have c2 : ∀ y, y - f (g y) = J.d (k y) + k (J.d y) := fun y => by
    have := c2' y; rw [eps_zero, one_smul] at this; exact this
  have heps : ∀ (m : ℤ) (x : J.X), m.negOnePow • x = (eps m : R) • x := fun m x => negOnePow_smul m x
  refine ⟨fun m g₀ φ hφ hφd => ?_, fun g₀ b hb hψ => ?_⟩
  · let φR : J.X →ₗ[R] J.X := φ.restrictScalars R
    have hφR : IsMap J J φR m g₀ := ⟨map_smul φ, hφ⟩
    have hφd' : ∀ x, J.d (φR x) = (eps m : R) • φR (J.d x) := fun x => by rw [← heps]; exact hφd x
    obtain ⟨b, hb, hm, η, e1, e2⟩ := hd.exists_right (φ := g ∘ₗ φR ∘ₗ f)
      (a1.comp (hφR.comp h1 (zero_add _) (zero_add _)) (add_zero _) (add_zero _)) fun x => by
        change I.d (g (φR (f x))) = (eps m : R) • g (φR (f (I.d x)))
        rw [a2, hφd', map_smul, h2]
    obtain ⟨l, l1, l2, l3⟩ : ∃ l : I.X →ₗ[R] J.X, IsMap I J l (m - 1) g₀ ∧ (∀ x, b • f x = (eps m : R) • b • f x) ∧
        ∀ x, f (b • x) - b • f x = J.d (l x) + (eps m : R) • l (I.d x) := by
      by_cases h0 : m = 0
      · subst h0
        obtain ⟨l, l1, l2⟩ := h5 g₀ b hb
        exact ⟨l, by rwa [zero_sub], fun x => by rw [eps_zero, one_smul], fun x => by rw [eps_zero, one_smul, l2]⟩
      · exact ⟨0, IsMap.zero _ _ _ _, fun x => by rw [hm h0, zero_smul, smul_zero], fun x => by rw [hm h0]; simp⟩
    have hbm : IsMap J J (Algebra.lsmul R R J.X b) m g₀ := by
      by_cases h0 : m = 0
      · subst h0; exact IsMap.right_mul hb
      · have : Algebra.lsmul R R J.X b = 0 := LinearMap.ext fun x => by
          change b • x = 0
          rw [hm h0, zero_smul]
        rw [this]; exact IsMap.zero _ _ _ _
    have hbe : ∀ y : J.X, b • y = (eps m : R) • b • y := fun y => by
      by_cases h0 : m = 0
      · rw [h0, eps_zero, one_smul]
      · rw [hm h0, zero_smul, smul_zero]
    have d0 := hφR.sub hbm
    have d1 := ((c1.comp (hφR.comp h1 (zero_add _) (zero_add _)) (show m + -1 = m - 1 by ring) (add_zero _)).add
      (h1.comp e1 (add_zero _) (add_zero _))).add l1
    obtain ⟨ψ, p1, p2⟩ := inj_homotopic (J := J) (ρ := F) hSi hJ hbJ hF (m := m) (g := g₀)
      (φ := φR - Algebra.lsmul R R J.X b) ⟨d0.left, d0.deg⟩ (fun (x : J.X) => by
        change J.d (φR x - b • x) = (eps m : R) • (φR (J.d x) - b • J.d x)
        rw [map_sub, hφd', J.d_right, smul_sub, ← hbe])
      (χ := k ∘ₗ φR ∘ₗ f + f ∘ₗ η + l) ⟨d1.left, d1.deg⟩ fun (x : I.X) => by
        change φR (f x) - b • f x = J.d (k (φR (f x)) + f (η x) + l x) +
          (eps m : R) • (k (φR (f (I.d x))) + f (η (I.d x)) + l (I.d x))
        have q1 := c2 (φR (f x))
        have q2 : g (φR (f x)) = _ := e2 x
        rw [hφd', k.map_smul, h2, q2, map_add, map_add, f.map_smul, ← h2] at q1
        have q3 := l3 x
        have q4 : φR (f x) = J.d (k (φR (f x))) + (eps m : R) • k (φR (f (I.d x))) +
            (f (b • x) + (J.d (f (η x)) + (eps m : R) • f (η (I.d x)))) := by rw [← q1]; abel
        have q5 : f (b • x) = b • f x + (J.d (l x) + (eps m : R) • l (I.d x)) := by rw [← q3]; abel
        rw [map_add, map_add, smul_add, smul_add]
        conv_lhs => rw [q4, q5]
        abel
    refine ⟨b, hb, hm, ⟨⟨ψ, map_add ψ⟩, p1.left⟩, p1.deg, fun x => ?_⟩
    rw [heps]
    exact sub_eq_iff_eq_add'.1 (p2 x)
  · obtain ⟨ψ, p1, p2⟩ := hψ
    let ψR : J.X →ₗ[R] J.X := ψ.restrictScalars R
    have hψR : IsMap J J ψR (-1) g₀ := ⟨map_smul ψ, p1⟩
    obtain ⟨l, l1, l2⟩ := h5 g₀ b hb
    have m1 := ((a1.comp (hψR.comp h1 (zero_add _) (zero_add _)) (add_zero _) (add_zero _)).add
      (a1.comp l1 (add_zero _) (add_zero _))).add (a3.comp (IsMap.right_mul hb) (zero_add _) (add_zero _))
    refine hd.eq_zero hb m1 fun x => ?_
    change b • x = I.d (g (ψR (f x)) + g (l x) + χ (b • x)) + (g (ψR (f (I.d x))) + g (l (I.d x)) + χ (b • I.d x))
    have q1 := a4 (b • x)
    have q2 : f (b • x) = b • f x + (J.d (l x) + l (I.d x)) := by rw [← l2]; abel
    have q3 : b • f x = J.d (ψR (f x)) + ψR (J.d (f x)) := p2 (f x)
    rw [q2, q3, h2, map_add, map_add, map_add, ← a2, ← a2, I.d_right] at q1
    rw [map_add, map_add]
    conv_lhs => rw [q1]
    abel

end MathlibExt.DGBimodule
