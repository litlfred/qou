import HeckeTemperleyLieb.TLLoopWeightCoboundary
import HeckeTemperleyLieb.TLThroughStrands
import MathlibExt.CellDeformation

/-!
# The loop-weight cocycle and the cells

`TL_n(δ + ε)` over the dual numbers is the first-order deformation of `TL_n(δ)` with the loop-weight cocycle `Φ_δ`. This file takes
a natural family of endomorphisms of the Temperley–Lieb category over the dual numbers, which acts on `u` strands by the scalar
`c u` up to fewer strands, and shows (`family_scalars`): if `Φ_δ` is a coboundary on a block, then `c` has the same value in all
cells that the block meets.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLLoopWeightCells

open CategoryTheory RTL RTL.Assoc TrivSqZeroExt _root_.MathlibExt
open QOU.HeckeTemperleyLieb.TLLoopWeightCocycle QOU.HeckeTemperleyLieb.TLRect

universe u

variable {K : Type u} [CommRing K] {δ : K}

/-- The loop-weight cochain on the algebra `End(n)`, in which `x * y` is `y` followed by `x`. -/
noncomputable def phiEnd (δ : K) (n : ℕ) : End (obj δ n) →ₗ[K] End (obj δ n) →ₗ[K] End (obj δ n) :=
  LinearMap.mk₂ K (fun x y => End.of (Phi δ (n := n) (m := n) (k := n) y.asHom x.asHom : obj δ n ⟶ obj δ n))
    (fun x x' y => End.ext <| by
      funext e
      change ∑ a, ∑ b, y.asHom a * (x.asHom b + x'.asHom b) * _ =
        (∑ a, ∑ b, y.asHom a * x.asHom b * _) + ∑ a, ∑ b, y.asHom a * x'.asHom b * _
      simp only [mul_add, add_mul, Finset.sum_add_distrib])
    (fun c x y => End.ext <| by
      funext e
      change ∑ a, ∑ b, y.asHom a * (c * x.asHom b) * _ = c * ∑ a, ∑ b, y.asHom a * x.asHom b * _
      simp only [Finset.mul_sum]
      exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring)
    (fun x y y' => End.ext <| by
      funext e
      change ∑ a, ∑ b, (y.asHom a + y'.asHom a) * x.asHom b * _ =
        (∑ a, ∑ b, y.asHom a * x.asHom b * _) + ∑ a, ∑ b, y'.asHom a * x.asHom b * _
      simp only [add_mul, Finset.sum_add_distrib])
    (fun c x y => End.ext <| by
      funext e
      change ∑ a, ∑ b, (c * y.asHom a) * x.asHom b * _ = c * ∑ a, ∑ b, y.asHom a * x.asHom b * _
      simp only [Finset.mul_sum]
      exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring)

theorem phiEnd_apply {n : ℕ} (x y : End (obj δ n)) :
    phiEnd δ n x y = End.of (Phi δ (n := n) (m := n) (k := n) y.asHom x.asHom : obj δ n ⟶ obj δ n) := rfl

/-- The cocycle identity in `End(n)`. -/
theorem phiEnd_cocycle {n : ℕ} (x y z : End (obj δ n)) :
    x * phiEnd δ n y z + phiEnd δ n x (y * z) = phiEnd δ n x y * z + phiEnd δ n (x * y) z :=
  End.ext (phi_cocycle δ (n := n) (m := n) (k := n) (l := n) z.asHom y.asHom x.asHom)

/-- The loop-weight cochain of two morphisms goes through the middle object, if `δ` is a unit. -/
theorem Phi_mem_thr (hδ : IsUnit δ) {u n s m : ℕ} (hs : s < u) (f : obj δ n ⟶ obj δ s) (g : obj δ s ⟶ obj δ m) :
    (Phi δ f g : obj δ n ⟶ obj δ m) ∈ thr u (obj δ n) (obj δ m) := by
  have h : (Phi δ f g : obj δ n ⟶ obj δ m) =
      ∑ a, ∑ b, (f a * g b) • ((fun e => coefD δ a b e : TLDiagram n m → K) : obj δ n ⟶ obj δ m) := by
    funext e
    rw [hom_sum_apply]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [hom_sum_apply]
    rfl
  rw [h]
  refine Submodule.sum_mem _ fun a _ => Submodule.sum_mem _ fun b _ => Submodule.smul_mem _ _ ?_
  rcases hab : a.comp b with _ | ⟨e', L⟩
  · have : ((fun e => coefD δ a b e : TLDiagram n m → K) : obj δ n ⟶ obj δ m) = 0 := by
      funext e; simp only [coefD, hab]; rfl
    rw [this]; exact zero_mem _
  · obtain ⟨v, hv⟩ := hδ
    have h1 := dg_comp (δ := δ) hab
    have h2 : dg (δ := δ) e' = ((v⁻¹ : Kˣ) : K) ^ L • (dg a ≫ dg b) := by
      rw [h1, smul_smul, ← mul_pow, ← hv, Units.inv_mul, one_pow, one_smul]
    have : ((fun e => coefD δ a b e : TLDiagram n m → K) : obj δ n ⟶ obj δ m) =
        ((L : K) * δ ^ (L - 1)) • dg (δ := δ) e' := by
      funext e
      change coefD δ a b e = (L : K) * δ ^ (L - 1) * (if e = e' then 1 else 0)
      simp only [coefD, hab, mul_ite, mul_one, mul_zero, eq_comm]
    rw [this, h2]
    exact Submodule.smul_mem _ _ (Submodule.smul_mem _ _ (mem_thr hs _ _))

/-- `F0` and `F1` as maps of morphisms. -/
abbrev G0 {n m : ℕ} (f : obj (δε δ) n ⟶ obj (δε δ) m) : obj δ n ⟶ obj δ m := F0 f
/-- The `ε`-part. -/
abbrev G1 {n m : ℕ} (f : obj (δε δ) n ⟶ obj (δε δ) m) : obj δ n ⟶ obj δ m := F1 f

theorem G0_comp {n m k : ℕ} (f : obj (δε δ) n ⟶ obj (δε δ) m) (g : obj (δε δ) m ⟶ obj (δε δ) k) :
    G0 (f ≫ g) = G0 f ≫ G0 g := F0_compLin δ f g

theorem G1_comp {n m k : ℕ} (f : obj (δε δ) n ⟶ obj (δε δ) m) (g : obj (δε δ) m ⟶ obj (δε δ) k) :
    G1 (f ≫ g) = G0 f ≫ G1 g + G1 f ≫ G0 g + Phi δ (G0 f) (G0 g) := F1_compLin δ f g

theorem G0_id (n : ℕ) : G0 (𝟙 (obj (δε δ) n)) = 𝟙 (obj δ n) := by
  funext d
  change fst (if d = TLDiagram.id n then 1 else 0) = if d = TLDiagram.id n then 1 else 0
  split_ifs <;> simp

theorem G0_smul (c : DualNumber K) {n m : ℕ} (f : obj (δε δ) n ⟶ obj (δε δ) m) : G0 (c • f) = fst c • G0 f :=
  funext fun d => fst_mul c (f d)

theorem G1_smul (c : DualNumber K) {n m : ℕ} (f : obj (δε δ) n ⟶ obj (δε δ) m) :
    G1 (c • f) = fst c • G1 f + snd c • G0 f := funext fun d => by
  change snd (c * f d) = fst c * snd (f d) + snd c * fst (f d)
  rw [snd_mul]
  simp only [smul_eq_mul, MulOpposite.smul_eq_mul_unop, MulOpposite.unop_op]

theorem G_mem_thr (hδ : IsUnit δ) {u n m : ℕ} {x : obj (δε δ) n ⟶ obj (δε δ) m} (hx : x ∈ thr u (obj (δε δ) n) (obj (δε δ) m)) :
    G0 x ∈ thr u (obj δ n) (obj δ m) ∧ G1 x ∈ thr u (obj δ n) (obj δ m) := by
  induction hx using Submodule.span_induction with
  | mem x h =>
    obtain ⟨s, hs, f, g, rfl⟩ := h
    rw [G0_comp, G1_comp]
    exact ⟨mem_thr hs _ _, add_mem (add_mem (mem_thr hs _ _) (mem_thr hs _ _)) (Phi_mem_thr hδ hs _ _)⟩
  | zero =>
    have h0 : G0 (0 : obj (δε δ) n ⟶ obj (δε δ) m) = 0 := funext fun _ => fst_zero
    have h1 : G1 (0 : obj (δε δ) n ⟶ obj (δε δ) m) = 0 := funext fun _ => snd_zero
    rw [h0, h1]
    exact ⟨zero_mem _, zero_mem _⟩
  | add x y _ _ h1 h2 =>
    have h0 : G0 (x + y) = G0 x + G0 y := funext fun d => fst_add (x d) (y d)
    have h1' : G1 (x + y) = G1 x + G1 y := funext fun d => snd_add (x d) (y d)
    rw [h0, h1']
    exact ⟨add_mem h1.1 h2.1, add_mem h1.2 h2.2⟩
  | smul c x _ h =>
    rw [G0_smul, G1_smul]
    exact ⟨Submodule.smul_mem _ _ h.1, add_mem (Submodule.smul_mem _ _ h.2) (Submodule.smul_mem _ _ h.1)⟩

theorem isUnit_δε (hδ : IsUnit δ) : IsUnit (δε δ) := by
  rw [TrivSqZeroExt.isUnit_iff_isUnit_fst]
  simpa using hδ

/-- The loop-weight cochain preserves the ideals. -/
theorem phiEnd_mem_thr (hδ : IsUnit δ) {n u : ℕ} {x y : End (obj δ n)} (hy : y ∈ thrEnd u n) :
    phiEnd δ n x y ∈ thrEnd u n := by
  suffices h : ∀ y : obj δ n ⟶ obj δ n, y ∈ thr u (obj δ n) (obj δ n) →
      (phiEnd δ n x (End.of y)).asHom ∈ thr u (obj δ n) (obj δ n) from h y.asHom hy
  intro y hy
  induction hy using Submodule.span_induction with
  | mem y h =>
    obtain ⟨s, hs, f, g, rfl⟩ := h
    have h := phi_cocycle δ (n := n) (m := s) (k := n) (l := n) f g x.asHom
    have e : (phiEnd δ n x (End.of (f ≫ g))).asHom =
        f ≫ (Phi δ g x.asHom : obj δ s ⟶ obj δ n) + (Phi δ f (g ≫ x.asHom : obj δ s ⟶ obj δ n) : obj δ n ⟶ obj δ n)
        - (Phi δ f g : obj δ n ⟶ obj δ n) ≫ x.asHom := eq_sub_of_add_eq (by rw [add_comm]; exact h)
    rw [e]
    exact sub_mem (add_mem (mem_thr hs _ _) (Phi_mem_thr hδ hs _ _)) (thr_comp_mem (Phi_mem_thr hδ hs _ _) _)
  | zero =>
    rw [show (phiEnd δ n x (End.of 0)).asHom = 0 from congrArg End.asHom (map_zero (phiEnd δ n x))]
    exact zero_mem _
  | add y z _ _ h1 h2 =>
    rw [show (phiEnd δ n x (End.of (y + z))).asHom = (phiEnd δ n x (End.of y)).asHom + (phiEnd δ n x (End.of z)).asHom from
      congrArg End.asHom (map_add (phiEnd δ n x) (End.of y) (End.of z))]
    exact add_mem h1 h2
  | smul c y _ h =>
    rw [show (phiEnd δ n x (End.of (c • y))).asHom = c • (phiEnd δ n x (End.of y)).asHom from
      congrArg End.asHom (map_smul (phiEnd δ n x) c (End.of y))]
    exact Submodule.smul_mem _ c h

/-- Compatible pairs through `u` strands over the dual numbers and over `K`. -/
theorem exists_pairs (hδ : IsUnit δ) (n : ℕ) : ∃ (a : ∀ u, obj (δε δ) n ⟶ obj (δε δ) u) (b : ∀ u, obj (δε δ) u ⟶ obj (δε δ) n),
    ∀ u, (u ≤ n ∧ G0 (b u) ≫ G0 (a u) = 𝟙 _) ∨ (G0 (a u) = 0 ∧ G0 (b u) = 0 ∧ (n < u ∨ ∀ x : obj δ n ⟶ obj δ u, x = 0)) := by
  choose a b h using exists_pair (isUnit_δε hδ) n
  refine ⟨a, b, fun u => ?_⟩
  rcases h u with ⟨hu, h⟩ | ⟨ha, hb, h⟩
  · exact Or.inl ⟨hu, by rw [← G0_comp, h, G0_id]⟩
  · refine Or.inr ⟨by rw [ha]; exact funext fun _ => fst_zero, by rw [hb]; exact funext fun _ => fst_zero, h.imp_right fun h x => ?_⟩
    have := congrArg G0 (h (lift x))
    exact (F0_lift x).symm.trans (this.trans (funext fun _ => fst_zero))

/-- **A natural family has one scalar on a block.** Let `Φ_δ` be a coboundary on the block of the primitive central idempotent `β`
of `End(n)`. Let `ζ` be a natural family of endomorphisms over the dual numbers with loop value `δ + ε`, and let `ζ` act on `u`
strands by `c u`, up to morphisms through fewer strands. Then `c u = c t` for all cells `u`, `t` that the block meets. -/
theorem family_scalars (hK : IsField K) (hδ : IsUnit δ) {n : ℕ} {a : ∀ u, obj (δε δ) n ⟶ obj (δε δ) u}
    {b : ∀ u, obj (δε δ) u ⟶ obj (δε δ) n}
    (hab : ∀ u, (u ≤ n ∧ G0 (b u) ≫ G0 (a u) = 𝟙 _) ∨
      (G0 (a u) = 0 ∧ G0 (b u) = 0 ∧ (n < u ∨ ∀ x : obj δ n ⟶ obj δ u, x = 0)))
    {β : End (obj δ n)} (hβ : ∀ x, β * x = x * β) (h2 : β * β = β)
    (hprim : ∀ g : End (obj δ n), (∀ x, g * x = x * g) → g * g = g → β * g = g → g = 0 ∨ g = β)
    {ψ : End (obj δ n) →ₗ[K] End (obj δ n)} (hψ : IsPrimitiveOn β (phiEnd δ n) ψ)
    (ζ : ∀ m : ℕ, obj (δε δ) m ⟶ obj (δε δ) m) {c : ℕ → DualNumber K}
    (hζ : ∀ {m k : ℕ} (f : obj (δε δ) m ⟶ obj (δε δ) k), ζ m ≫ f = f ≫ ζ k)
    (hc : ∀ m, ζ m - c m • 𝟙 _ ∈ thr m (obj (δε δ) m) (obj (δε δ) m)) {u t : ℕ}
    (hu : (cellChainOf n (fun u => G0 (a u)) (fun u => G0 (b u)) hab).Meets β u)
    (ht : (cellChainOf n (fun u => G0 (a u)) (fun u => G0 (b u)) hab).Meets β t) : c u = c t := by
  haveI : Module.Finite K (End (obj δ n)) := Module.Finite.equiv (M := TLDiagram n n → K) (End.linearEquiv (R := K) (X := obj δ n)).symm
  -- the action on the idempotents
  have hE : ∀ v, ζ n ≫ a v ≫ b v - c v • (a v ≫ b v) ∈ thr v (obj (δε δ) n) (obj (δε δ) n) := fun v => by
    have := comp_mem_thr (a v) (thr_comp_mem (hc v) (b v))
    rw [Preadditive.sub_comp, Preadditive.comp_sub, Linear.smul_comp, Linear.comp_smul, Category.id_comp, ← Category.assoc,
      ← hζ, Category.assoc] at this
    exact this
  have hG := fun v => G_mem_thr hδ (hE v)
  have h0 : ∀ v, G0 (ζ n) ≫ G0 (a v) ≫ G0 (b v) - fst (c v) • (G0 (a v) ≫ G0 (b v)) ∈ thr v (obj δ n) (obj δ n) := fun v => by
    have h := (hG v).1
    have e : G0 (ζ n ≫ a v ≫ b v - c v • (a v ≫ b v)) = G0 (ζ n ≫ a v ≫ b v) - G0 (c v • (a v ≫ b v)) :=
      funext fun d => fst_sub _ _
    rwa [e, G0_smul, G0_comp, G0_comp] at h
  have h1 : ∀ v, G0 (ζ n) ≫ G1 (a v ≫ b v) + G1 (ζ n) ≫ G0 (a v) ≫ G0 (b v) + Phi δ (G0 (ζ n)) (G0 (a v) ≫ G0 (b v)) -
      fst (c v) • G1 (a v ≫ b v) - snd (c v) • (G0 (a v) ≫ G0 (b v)) ∈ thr v (obj δ n) (obj δ n) := fun v => by
    have h := (hG v).2
    have e : G1 (ζ n ≫ a v ≫ b v - c v • (a v ≫ b v)) = G1 (ζ n ≫ a v ≫ b v) - G1 (c v • (a v ≫ b v)) :=
      funext fun d => snd_sub _ _
    rw [e, G1_smul, G1_comp, G0_comp, ← sub_sub] at h
    exact h
  -- the family is central
  let z₀ : End (obj δ n) := End.of (G0 (ζ n))
  let z₁ : End (obj δ n) := End.of (G1 (ζ n))
  have hz : ∀ x : End (obj δ n), z₀ * x = x * z₀ := fun x => by
    have h := congrArg G0 (hζ (lift x.asHom : obj (δε δ) n ⟶ obj (δε δ) n))
    rw [G0_comp, G0_comp, show G0 (lift x.asHom : obj (δε δ) n ⟶ obj (δε δ) n) = x.asHom from F0_lift x.asHom] at h
    exact End.ext h.symm
  have hz' : ∀ x : End (obj δ n), x * z₁ + phiEnd δ n x z₀ = z₁ * x + phiEnd δ n z₀ x := fun x => by
    have h := congrArg G1 (hζ (lift x.asHom : obj (δε δ) n ⟶ obj (δε δ) n))
    rw [G1_comp, G1_comp, show G0 (lift x.asHom : obj (δε δ) n ⟶ obj (δε δ) n) = x.asHom from F0_lift x.asHom,
      show G1 (lift x.asHom : obj (δε δ) n ⟶ obj (δε δ) n) = 0 from F1_lift x.asHom, Limits.comp_zero, Limits.zero_comp, zero_add,
      add_zero] at h
    exact End.ext h
  have key := (cellChainOf n (fun u => G0 (a u)) (fun u => G0 (b u)) hab).scalars_eq hK hβ h2 hprim (P := phiEnd δ n)
    phiEnd_cocycle (fun v x _ y hy => phiEnd_mem_thr hδ hy) hψ hz hz' (e₁ := fun v => End.of (G1 (a v ≫ b v))) (c₀ := fun v => fst (c v))
    (c₁ := fun v => snd (c v)) h0 h1 hu ht
  exact TrivSqZeroExt.ext key.1 key.2

end QOU.HeckeTemperleyLieb.TLLoopWeightCells
