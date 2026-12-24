import MathlibExt.DGBimodule.OneSided
import Mathlib.Algebra.Order.Ring.GeomSum

/-!
# Central elements on a dualizing complex, up to homotopy

`I` is a bounded complex with injective terms over `S`, and `T` is `RHom_S (I, I)`.

* `pow_eq_zero_of_cohomology`: an element of `T` that acts as zero on the cohomology of `I` is nilpotent.
* `exists_divide`: if `z ∈ S` and `t ∈ T` are central of the same degree and act in the same way on the cohomology of `I`,
  then `z` is homotopic to an element `b` of `T` that divides a power of `t`.
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

section

variable {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T} {I : BiCpx 𝒮 𝒯}

/-- A map that is linear over `S`, as an `S`-linear map. -/
def IsMap.toS {T₁ : Type u} [Ring T₁] [Algebra R T₁] {𝒯₁ : G → Submodule R T₁} {X : BiCpx 𝒮 𝒯₁} {φ : X.X →ₗ[R] I.X}
    {m : ℤ} {g : G} (h : IsMap X I φ m g) : X.X →ₗ[S] I.X :=
  { toFun := φ, map_add' := map_add φ, map_smul' := h.left }

/-- The first part of duality, for `R`-linear maps. -/
theorem BiCpx.DualLeft.exists_right (h : I.DualLeft) {m : ℤ} {g : G} {φ : I.X →ₗ[R] I.X} (hφ : IsMap I I φ m g)
    (hd : ∀ x, I.d (φ x) = (eps m : R) • φ (I.d x)) : ∃ b ∈ 𝒯 g, (m ≠ 0 → b = 0) ∧ ∃ ψ : I.X →ₗ[R] I.X,
      IsMap I I ψ (m - 1) g ∧ ∀ x, φ x = b • x + (I.d (ψ x) + (eps m : R) • ψ (I.d x)) := by
  have he : ∀ x : I.X, m.negOnePow • x = (eps m : R) • x := fun x => by
    rw [eps, Int.cast_smul_eq_zsmul]; rfl
  obtain ⟨b, hb, hm, ψ, h1, h2⟩ := h.surj m g hφ.toS hφ.deg fun x => by rw [he]; exact hd x
  exact ⟨b, hb, hm, ψ.restrictScalars R, ⟨map_smul ψ, h1⟩, fun x => by rw [← he]; exact h2 x⟩

/-- The second part of duality, for `R`-linear maps. -/
theorem BiCpx.DualLeft.eq_zero (h : I.DualLeft) {g : G} {b : T} (hb : b ∈ 𝒯 g) {ψ : I.X →ₗ[R] I.X}
    (hψ : IsMap I I ψ (-1) g) (hd : ∀ x, b • x = I.d (ψ x) + ψ (I.d x)) : b = 0 :=
  h.inj g b hb ⟨hψ.toS, hψ.deg, hd⟩

/-- An element that acts as zero on the cohomology is nilpotent. -/
theorem pow_eq_zero_of_cohomology (hS : IsInternal 𝒮) (hT : IsGradedAlg 𝒯) (hI : I.InjectiveLeft) (hb : I.Bounded)
    (hdual : I.DualLeft) {g : G} {e : T} (he : e ∈ 𝒯 g) (h : ∀ x, I.d x = 0 → ∃ w, e • x = I.d w) : ∃ k : ℕ, e ^ k = 0 := by
  obtain ⟨n, hn⟩ := hb
  have hpow : ∀ k : ℕ, e ^ k ∈ 𝒯 (k • g) := fun k => by
    induction k with
    | zero => rw [pow_zero, zero_smul]; exact hT.one_mem
    | succ k ih => rw [pow_succ, succ_nsmul]; exact hT.mul_mem ih he
  let E : I.X →ₗ[R] I.X := Algebra.lsmul R R I.X e
  have hE : IsMap I I E 0 g := IsMap.right_mul he
  have key : ∀ k : ℕ, ∃ f ψ : I.X →ₗ[R] I.X, IsMap I I f 0 (k • g) ∧ IsMap I I ψ (-1) (k • g) ∧
      (∀ x, I.d (f x) = f (I.d x)) ∧ (∀ (p : ℤ) (l : G), p < -n + k → ∀ x ∈ I.gr (p, l), f x = 0) ∧
      ∀ x, e ^ k • x = f x + (I.d (ψ x) + ψ (I.d x)) := by
    intro k
    induction k with
    | zero =>
      refine ⟨LinearMap.id, 0, ⟨fun _ _ => rfl, fun p l x hx => by rw [add_zero, zero_smul, add_zero]; exact hx⟩,
        IsMap.zero _ _ _ _, fun _ => rfl, fun p l hp x hx => ?_, fun x => by simp⟩
      rw [hn p l (by push_cast at hp; rw [lt_abs]; omega), Submodule.mem_bot] at hx
      rw [hx, map_zero]
    | succ k ih =>
      obtain ⟨f, ψ, a1, a2, a3, a4, a5⟩ := ih
      set q : ℤ := -n + k with hq
      have hc : ∀ p, IsMap I I (cohProj I p) 0 0 := fun p => ⟨cohProj_left hS p, fun r l x hx => by
        rw [add_zero, add_zero]; exact cohProj_mem hx⟩
      have hg : g + k • g = (k + 1) • g := by rw [succ_nsmul, add_comm]
      have hcE : ∀ p x, cohProj I p (e • x) = e • cohProj I p x := fun p x => cohProj_left (X := I.swap) hT.internal p e x
      obtain ⟨η, c1, c2⟩ := exists_extend (g := (k + 1) • g) hS hI
        ((a1.comp hE (zero_add _) hg).comp (hc q) (zero_add _) (zero_add _)) fun x hx => by
          have hx' : I.d (cohProj I q x) = 0 := by
            have := cohProj_d (q + 1) x
            rw [hx, map_zero, add_sub_cancel_right] at this; exact this.symm
          obtain ⟨w, hw⟩ := h _ hx'
          have h3 : e • cohProj I q x = I.d (cohProj I (q - 1) w) := by
            rw [← cohProj_d, ← hw, hcE, cohProj_cohProj, if_pos rfl]
          change f (e • cohProj I q x) = 0
          rw [h3, ← a3]
          refine Eq.trans (congrArg I.d ?_) (map_zero I.d)
          exact LinearMap.congr_fun (hom_ext I.internal (f := f ∘ₗ cohProj I (q - 1)) (g := 0) fun i y hy => by
            rw [LinearMap.comp_apply, LinearMap.zero_apply]
            by_cases hi : i.1 = q - 1
            · rw [cohProj_same (g := i.2) (by rw [← hi]; exact hy)]; exact a4 i.1 i.2 (by omega) y hy
            · rw [cohProj_ne hi (g := i.2) hy, map_zero]) w
      rw [zero_sub] at c1
      let ξ : I.X →ₗ[R] I.X := η ∘ₗ cohProj I (q + 1)
      have hξ : IsMap I I ξ (-1) ((k + 1) • g) := c1.comp (hc _) (zero_add _) (zero_add _)
      refine ⟨f ∘ₗ E - (I.d ∘ₗ ξ + ξ ∘ₗ I.d), ψ ∘ₗ E + ξ, (a1.comp hE (zero_add _) hg).sub
        (((IsMap.d I).comp hξ (by ring) (add_zero _)).add (hξ.comp (IsMap.d I) (by ring) (zero_add _))),
        (a2.comp hE (zero_add _) hg).add hξ, fun x => ?_, fun p l hp x hx => ?_, fun x => ?_⟩
      · change I.d (f (e • x) - (I.d (ξ x) + ξ (I.d x))) = f (e • I.d x) - (I.d (ξ (I.d x)) + ξ (I.d (I.d x)))
        rw [map_sub, map_add, I.d_d, I.d_d, a3, I.d_right, map_zero, zero_add, add_zero]
      · change f (e • x) - (I.d (η (cohProj I (q + 1) x)) + η (cohProj I (q + 1) (I.d x))) = 0
        push_cast at hp
        rw [cohProj_ne (p := q + 1) (q := p) (by omega) hx, map_zero, map_zero, zero_add]
        by_cases hpq : p = q
        · rw [cohProj_same (g := l) (by rw [← hpq]; exact I.d_mem hx), c2, sub_eq_zero]
          change f (e • x) = f (e • cohProj I q x)
          rw [cohProj_same (g := l) (by rw [← hpq]; exact hx)]
        · rw [cohProj_ne (p := q + 1) (q := p + 1) (by omega) (I.d_mem hx), map_zero, sub_zero]
          exact a4 p _ (by omega) _ (I.right_mem he hx)
      · change e ^ (k + 1) • x = f (e • x) - (I.d (ξ x) + ξ (I.d x)) + (I.d (ψ (e • x) + ξ x) + (ψ (e • I.d x) + ξ (I.d x)))
        rw [pow_succ, mul_smul, a5, map_add, I.d_right]; abel
  obtain ⟨f, ψ, a1, a2, a3, a4, a5⟩ := key (2 * n + 1).toNat
  refine ⟨_, hdual.eq_zero (hpow (2 * n + 1).toNat) a2 fun x => ?_⟩
  have : f x = 0 := LinearMap.congr_fun (hom_ext I.internal (f := f) (g := 0) fun i x hx => by
    by_cases hi : i.1 ≤ n
    · exact a4 i.1 i.2 (by omega) x hx
    · have hx : x ∈ I.gr (i.1, i.2) := hx
      rw [hn _ _ (by rw [lt_abs]; omega), Submodule.mem_bot] at hx
      rw [hx, map_zero, map_zero]) x
  rw [a5, this, zero_add]

end

variable {R S T : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] {𝒮 : ℤ → Submodule R S}
  {𝒯 : ℤ → Submodule R T} {I : BiCpx 𝒮 𝒯}

/-- If `t` and `b` are homogeneous of the same degree and commute with everything, and `t - b` is nilpotent, then `b` divides
a power of `t`. -/
theorem exists_pow_eq_mul (hT : IsGradedAlg 𝒯) {n : ℕ} {t b : T} (ht : t ∈ 𝒯 n) (htc : ∀ a : T, t * a = a * t)
    (hbn : b ∈ 𝒯 n) (hbc : ∀ a : T, b * a = a * b) {k : ℕ} (hk : (t - b) ^ k = 0) :
    ∃ r : ℕ, ∃ w ∈ 𝒯 (r * n : ℕ), t ^ (r + 1) = w * b := by
  have hk1 : (t - b) ^ (k + 1) = 0 := by rw [pow_succ, hk, zero_mul]
  obtain ⟨c, hc⟩ := Commute.sub_dvd_pow_sub_pow (x := t) (y := t - b) (htc _) (k + 1)
  rw [hk1, sub_zero, sub_sub_cancel] at hc
  have htp : t ^ (k + 1) ∈ 𝒯 ((n : ℤ) + (k * n : ℕ)) := by
    have : ∀ j : ℕ, t ^ j ∈ 𝒯 (j * n : ℕ) := fun j => by
      induction j with
      | zero => rw [pow_zero, zero_mul]; exact hT.one_mem
      | succ j ih =>
        rw [pow_succ, show (((j + 1) * n : ℕ) : ℤ) = (j * n : ℕ) + n by push_cast; ring]
        exact hT.mul_mem ih ht
    have h4 := this (k + 1)
    rwa [show (((k + 1) * n : ℕ) : ℤ) = n + (k * n : ℕ) by push_cast; ring] at h4
  refine ⟨k, proj hT.internal (k * n : ℕ) c, proj_mem _ _ _, ?_⟩
  have h5 : ∀ c : T, proj hT.internal ((n : ℤ) + (k * n : ℕ)) (b * c) = b * proj hT.internal (k * n : ℕ) c := fun c => by
    refine LinearMap.congr_fun (hom_ext hT.internal (f := proj hT.internal ((n : ℤ) + (k * n : ℕ)) ∘ₗ LinearMap.mulLeft R b)
      (g := LinearMap.mulLeft R b ∘ₗ proj hT.internal (k * n : ℕ)) fun i x hx => ?_) c
    change proj hT.internal _ (b * x) = b * proj hT.internal _ x
    by_cases hi : i = (k * n : ℕ)
    · subst hi; rw [proj_same _ hx, proj_same _ (hT.mul_mem hbn hx)]
    · rw [proj_ne _ hi hx, mul_zero]; exact proj_ne _ (fun e => hi (add_left_cancel e)) (hT.mul_mem hbn hx)
  rw [← hbc, ← h5, ← hc, proj_same _ htp]

/-- **`z` is homotopic to an element of `T` that divides a power of `t`, and `t` divides a power of it.** -/
theorem exists_divide' (hS : IsInternal 𝒮) (hT : IsGradedAlg 𝒯) (hI : I.InjectiveLeft) (hb : I.Bounded)
    (hdual : I.DualLeft) {n : ℕ} {z : S} {t : T} (hz : z ∈ 𝒮 n) (hzc : ∀ a : S, z * a = a * z) (ht : t ∈ 𝒯 n)
    (htc : ∀ a : T, t * a = a * t) (h : Same I z t) :
    ∃ b ∈ 𝒯 n, (∀ a : T, b * a = a * b) ∧ (∃ ψ : I.X →ₗ[R] I.X, IsMap I I ψ (-1) n ∧
      ∀ x, z • x = b • x + (I.d (ψ x) + ψ (I.d x))) ∧ (∃ r : ℕ, ∃ w ∈ 𝒯 (r * n : ℕ), t ^ (r + 1) = w * b) ∧
      ∃ r : ℕ, ∃ w ∈ 𝒯 (r * n : ℕ), b ^ (r + 1) = w * t := by
  obtain ⟨b, hbn, ψ, h1, h2, h3⟩ := exists_right hdual hz hzc
  have h3 : ∀ x, b • x = z • x - (I.d (ψ x) + ψ (I.d x)) := fun x => by
    rw [← h3, diff_apply]; abel
  have hbc : ∀ a : T, b * a = a * b := fun a => by
    refine induction hT.internal (p := fun a => b * a = a * b) (by simp only [mul_zero, zero_mul])
      (fun x y hx hy => by simp only [mul_add, add_mul, hx, hy]) (fun k a ha => ?_) a
    refine sub_eq_zero.1 ?_
    refine hdual.eq_zero (g := n + k) (sub_mem (hT.mul_mem hbn ha) (by rw [add_comm]; exact hT.mul_mem ha hbn))
      (ψ := Algebra.lsmul R R I.X a ∘ₗ ψ - ψ ∘ₗ Algebra.lsmul R R I.X a) (IsMap.sub
        ((IsMap.right_mul ha).comp ⟨h1, h2⟩ (by ring) rfl) (IsMap.comp ⟨h1, h2⟩ (IsMap.right_mul ha) (by ring) (add_comm _ _)))
      fun x => ?_
    change (b * a - a * b) • x = I.d (a • ψ x - ψ (a • x)) + (a • ψ (I.d x) - ψ (a • I.d x))
    rw [sub_smul, mul_smul, mul_smul, h3, h3 x, smul_sub, ← smul_comm z a x, I.d_right, map_sub, I.d_right, smul_add]
    abel
  obtain ⟨k, hk⟩ := pow_eq_zero_of_cohomology hS hT hI hb hdual (sub_mem ht hbn) fun x hx => by
    obtain ⟨w, hw⟩ := h x hx
    refine ⟨ψ x - w, ?_⟩
    rw [map_sub, ← hw, diff_apply, sub_smul, h3, hx, map_zero, add_zero]; abel
  refine ⟨b, hbn, hbc, ⟨ψ, ⟨h1, h2⟩, fun x => by rw [h3]; abel⟩, exists_pow_eq_mul hT ht htc hbn hbc hk,
    exists_pow_eq_mul hT hbn hbc ht htc (k := k) ?_⟩
  rw [← neg_sub, neg_pow, hk, mul_zero]

theorem exists_divide (hS : IsInternal 𝒮) (hT : IsGradedAlg 𝒯) (hI : I.InjectiveLeft) (hb : I.Bounded)
    (hdual : I.DualLeft) {n : ℕ} {z : S} {t : T} (hz : z ∈ 𝒮 n) (hzc : ∀ a : S, z * a = a * z) (ht : t ∈ 𝒯 n)
    (htc : ∀ a : T, t * a = a * t) (h : Same I z t) :
    ∃ b ∈ 𝒯 n, (∀ a : T, b * a = a * b) ∧ (∃ ψ : I.X →ₗ[R] I.X, IsMap I I ψ (-1) n ∧
      ∀ x, z • x = b • x + (I.d (ψ x) + ψ (I.d x))) ∧ ∃ r : ℕ, ∃ w ∈ 𝒯 (r * n : ℕ), t ^ (r + 1) = w * b := by
  obtain ⟨b, h1, h2, h3, h4, -⟩ := exists_divide' hS hT hI hb hdual hz hzc ht htc h
  exact ⟨b, h1, h2, h3, h4⟩

end MathlibExt.DGBimodule
