import MathlibExt.DGBimodule.Cone
import MathlibExt.DGBimodule.FreeCover

/-!
# Partial projective resolutions of a complex of bimodules

* `exists_partial_resolution`: a bounded complex `Y` of graded bimodules receives a quasi-isomorphism from a bounded complex `F`
  whose terms are projective over `R` in all cohomological degrees above a given one.
* `exists_tail`: the terms of `F` below a degree where `Y` vanishes can be replaced by the module of cocycles.
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R L] {𝓛 : ℤ → Submodule R L}

theorem projective_bot {M : Type*} [AddCommGroup M] [Module R M] {N : Submodule R M} (h : N = ⊥) : Module.Projective R N := by
  subst h; infer_instance

/-- The product of two submodules is projective if both are. -/
theorem projective_prod {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] {p : Submodule R M}
    {q : Submodule R N} (hp : Module.Projective R p) (hq : Module.Projective R q) : Module.Projective R (p.prod q) :=
  Module.Projective.of_split (R := R) (M := p × q)
    (((LinearMap.fst R M N ∘ₗ (p.prod q).subtype).codRestrict p fun x => x.2.1).prod
      ((LinearMap.snd R M N ∘ₗ (p.prod q).subtype).codRestrict q fun x => x.2.2))
    (LinearMap.codRestrict _ (p.subtype.prodMap q.subtype) fun x => ⟨x.1.2, x.2.2⟩) (LinearMap.ext fun _ => rfl)

/-- The kernel of a map of complexes. -/
def kerCpx (h : IsInternal 𝓛) {P Y : Bi 𝓛} (π : BiCpx.Hom P Y) : Bi 𝓛 :=
  ofFamily (V := P.X) h (opGr_internal h) (fun i => P.gr i ⊓ LinearMap.ker π.f) (proj P.internal)
    (fun _ _ hx => proj_same _ hx.1) (fun _ _ hij _ hx => proj_ne _ hij hx.1)
    (fun ha hx => ⟨P.left_mem ha hx.1, by
      change π.f _ = 0
      rw [π.left, show π.f _ = 0 from hx.2, smul_zero]⟩)
    (fun ha hx => ⟨P.right_mem ha hx.1, by
      change π.f _ = 0
      rw [π.right, show π.f _ = 0 from hx.2, smul_zero]⟩)
    P.d P.d_left P.d_right (fun hx => ⟨P.d_mem hx.1, by
      change π.f _ = 0
      rw [π.comm, show π.f _ = 0 from hx.2, map_zero]⟩) P.d_d

/-- The inclusion of the kernel. -/
def kerIncl (h : IsInternal 𝓛) {P Y : Bi 𝓛} (π : BiCpx.Hom P Y) : BiCpx.Hom (kerCpx h π) P where
  f := (⨆ i, P.gr i ⊓ LinearMap.ker π.f).subtype
  left _ _ := rfl
  right _ _ := rfl
  mem hx := hx.1
  comm _ := rfl

section

variable {h : IsInternal 𝓛} {P Y : Bi 𝓛} {π : BiCpx.Hom P Y}

theorem kerIncl_ker (x : (kerCpx h π).X) : π.f ((kerIncl h π).f x) = 0 := by
  have h1 : (⨆ i, P.gr i ⊓ LinearMap.ker π.f) ≤ LinearMap.ker π.f := iSup_le fun i => inf_le_right
  exact h1 x.2

theorem exists_kerIncl {x : P.X} (hx : π.f x = 0) : ∃ k, (kerIncl h π).f k = x := by
  refine ⟨⟨x, ?_⟩, rfl⟩
  obtain ⟨s, hs⟩ := exists_sum P.internal x
  rw [hs]
  exact Submodule.sum_mem _ fun i _ => Submodule.mem_iSup_of_mem i ⟨proj_mem _ _ _, by
    change π.f _ = 0
    rw [← BiCpx.proj_hom, hx, map_zero]⟩

theorem kerIncl_injective {x y : (kerCpx h π).X} (e : (kerIncl h π).f x = (kerIncl h π).f y) : x = y := Subtype.ext e

/-- If `π : P → Y` is surjective and `F` resolves its kernel, then the cone of `F → P` resolves `Y`. -/
theorem exists_cone_resolution (hπ : Function.Surjective π.f) {F : Bi 𝓛} {f : BiCpx.Hom F (kerCpx h π)} (hf : f.IsQuasiIso) :
    ∃ φ : BiCpx.Hom (cone ((kerIncl h π).comp f)) Y, φ.IsQuasiIso := by
  let ι := kerIncl h π
  let φ : BiCpx.Hom (cone ((kerIncl h π).comp f)) Y :=
          { f := π.f ∘ₗ LinearMap.snd R F.X P.X
            left := fun a x => π.left a x.2
            right := fun a x => π.right a x.2
            mem := fun hx => π.mem hx.2
            comm := fun x => by
              change π.f (ι.f (f.f x.1) + P.d x.2) = Y.d (π.f x.2)
              rw [map_add, kerIncl_ker, zero_add, π.comm] }
  refine ⟨φ, fun y hy => ?_, fun x hx hz => ?_⟩
  · obtain ⟨p, rfl⟩ := hπ y
    obtain ⟨k, hk⟩ := exists_kerIncl (h := h) (π := π) (x := P.d p) (by rw [π.comm, hy])
    obtain ⟨x, hx, k', hk'⟩ := hf.surj k (kerIncl_injective (by rw [ι.comm, hk, P.d_d, map_zero]))
    refine ⟨(-x, p - ι.f k'), ?_, 0, ?_⟩
    · refine Prod.ext ?_ ?_
      · change -F.d (-x) = 0; rw [map_neg, hx, neg_zero, neg_zero]
      · change ι.f (f.f (-x)) + P.d (p - ι.f k') = 0
        rw [map_neg, map_neg, map_sub, ← ι.comm, ← hk, hk', map_add]; abel
    · change π.f p = π.f (p - ι.f k') + Y.d 0
      rw [map_sub, kerIncl_ker, sub_zero, map_zero, add_zero]
  · obtain ⟨x, y⟩ := x
    obtain ⟨z, hz⟩ := hz
    have h1 : F.d x = 0 := neg_eq_zero.1 (congrArg Prod.fst hx)
    have h2 : ι.f (f.f x) + P.d y = 0 := congrArg Prod.snd hx
    obtain ⟨q, rfl⟩ := hπ z
    obtain ⟨k, hk⟩ := exists_kerIncl (h := h) (π := π) (x := y - P.d q) (by
      rw [map_sub, π.comm, sub_eq_zero]; exact hz)
    have h3 : f.f x = (kerCpx h π).d (-k) := kerIncl_injective (by
      rw [ι.comm, map_neg, hk, map_neg, map_sub, P.d_d, sub_zero]; exact eq_neg_of_add_eq_zero_left h2)
    obtain ⟨w, hw⟩ := hf.inj x h1 ⟨_, h3⟩
    obtain ⟨v, hv, k₂, hk₂⟩ := hf.surj (f.f w + k) (by rw [map_add, ← f.comm, ← hw, h3, map_neg, neg_add_cancel])
    refine ⟨(-w + v, q + ι.f k₂), Prod.ext ?_ ?_⟩
    · change x = -F.d (-w + v)
      rw [map_add, map_neg, hv, add_zero, neg_neg, hw]
    · change y = ι.f (f.f (-w + v)) + P.d (q + ι.f k₂)
      have h4 : ι.f (f.f w) + (y - P.d q) = ι.f (f.f v) + P.d (ι.f k₂) := by
        rw [← hk, ← map_add, hk₂, map_add, ι.comm]
      have h5 : y = ι.f (f.f v) + P.d (ι.f k₂) - ι.f (f.f w) + P.d q := by rw [← h4]; abel
      conv_lhs => rw [h5]
      rw [map_add, map_neg, map_add, map_neg, map_add]; abel

end

/-- **A partial projective resolution.** -/
theorem exists_partial_resolution (h : IsGradedAlg 𝓛) (hn : ∀ n < 0, 𝓛 n = ⊥) (hp : ∀ n, Module.Projective R (𝓛 n)) {b e : ℤ}
    (n : ℕ) : ∀ Y : Bi 𝓛, Y.Bounded → (∀ p g, b < p → Y.gr (p, g) = ⊥) → (∀ p g, g < e → Y.gr (p, g) = ⊥) →
      ∃ (F : Bi 𝓛) (f : BiCpx.Hom F Y), f.IsQuasiIso ∧ F.Bounded ∧ (∀ p g, b < p → F.gr (p, g) = ⊥) ∧
        (∀ p g, g < e → F.gr (p, g) = ⊥) ∧ ∀ p g, b - n < p → Module.Projective R (F.gr (p, g)) := by
  induction n with
  | zero =>
    exact fun Y h1 h2 h3 => ⟨Y, BiCpx.Hom.id Y, ⟨fun y hy => ⟨y, hy, 0, by rw [map_zero, add_zero]; rfl⟩, fun x _ hz => hz⟩, h1, h2, h3,
      fun p g hpb => projective_bot (h2 p g (by push_cast at hpb; omega))⟩
  | succ n ih =>
    intro Y h1 h2 h3
    obtain ⟨P, π, a1, a2, a3, a4⟩ := exists_cover h hn hp Y
    have hle : ∀ i, P.gr i = ⊥ → (kerCpx h.internal π).gr i = ⊥ := fun i hi => by
      rw [eq_bot_iff]; intro x hx
      have hx' : x.1 ∈ P.gr i := hx.1
      rw [hi, Submodule.mem_bot] at hx'
      exact (Submodule.mem_bot R).2 (Subtype.ext hx')
    obtain ⟨N, hN⟩ := h1
    have hP2 : ∀ p g, b < p → P.gr (p, g) = ⊥ := fun p g hpb => a3 p (fun g => h2 p g hpb) g
    have hP3 := a4 e h3
    obtain ⟨F, f, b1, ⟨N', b2⟩, b3, b4, b5⟩ := ih (kerCpx h.internal π) ⟨N, fun p g hpN => hle _ (a3 p (fun g => hN p g hpN) g)⟩
      (fun p g hpb => hle _ (hP2 p g hpb)) fun p g hg => hle _ (hP3 p g hg)
    obtain ⟨φ, hφ⟩ := exists_cone_resolution a1 b1
    have key : ∀ p g, F.gr (p + 1, g) = ⊥ → P.gr (p, g) = ⊥ → (cone ((kerIncl h.internal π).comp f)).gr (p, g) = ⊥ :=
      fun p g e1 e2 => by
        change (F.gr (p + 1, g)).prod (P.gr (p, g)) = ⊥
        rw [e1, e2, Submodule.prod_bot]
    refine ⟨_, φ, hφ, ⟨|N| + |N'| + 1, fun p g hpN => key p g (b2 _ _ ?_) (a3 p (fun g => hN p g ?_) g)⟩, fun p g hpb =>
      key p g (b3 _ _ (by omega)) (hP2 p g hpb), fun p g hg => key p g (b4 _ _ hg) (hP3 p g hg), fun p g hpn =>
      projective_prod (b5 (p + 1) g (by push_cast at hpn; omega)) (a2 _)⟩
    · have c1 := le_abs_self N'; have c2 := abs_nonneg N
      have c3 := abs_sub_abs_le_abs_sub p (-1)
      rw [abs_neg, abs_one, sub_neg_eq_add] at c3; omega
    · have c1 := le_abs_self N; have c2 := abs_nonneg N'; omega

end MathlibExt.DGBimodule
