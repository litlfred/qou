import BraidKnotOctonion.BMWReduction
import HeckeTemperleyLieb.BraidHeckeFactor

/-!
# The BMW relations on `n` strands from three strands

* `exists_conj_pair`: in the braid group, every adjacent pair `(σ_i, σ_{i+1})` is conjugate to
  `(σ_0, σ_1)`, by one element.
* `isBMWRep_of_three`: let `θ` be a representation of the braid group on `n` strands by units of an
  algebra `A`, and let `f : A → B` be an injective homomorphism such that the pair
  `(f θ(σ_0), f θ(σ_1))` is conjugate in `B` to the image of a pair `(t₀, t₁)` that satisfies the
  BMW relations on three strands. Then `θ` satisfies the BMW relations on `n` strands, with
  `e_i = (z r)⁻¹ (1 + z θ(σ_i) - θ(σ_i)²)`.
-/

namespace QOU.KohnoBCD

open QOU.MathlibExt.Braid QOU.Mass.BraidHeckeFactor

/-- In the braid group every adjacent pair of generators is conjugate to the first pair. -/
theorem exists_conj_pair {n : ℕ} : ∀ (i : ℕ) (h : i + 1 < n), ∃ g : BraidGroup n,
    σ ⟨i, by omega⟩ = g * σ ⟨0, by omega⟩ * g⁻¹ ∧ σ ⟨i + 1, h⟩ = g * σ ⟨1, by omega⟩ * g⁻¹
  | 0, h => ⟨1, by simp, by simp⟩
  | i + 1, h => by
    obtain ⟨g, h0, h1⟩ := exists_conj_pair i (by omega : i + 1 < n)
    have b1 := σ_braid_rel (m := n) ⟨i, by omega⟩ (by simp only; omega)
    have b2 := σ_braid_rel (m := n) ⟨i + 1, by omega⟩ h
    have c := σ_comm_rel (m := n) ⟨i, by omega⟩ ⟨i + 2, h⟩ le_rfl
    set a := (σ ⟨i, by omega⟩ : BraidGroup n)
    set b := (σ ⟨i + 1, by omega⟩ : BraidGroup n)
    set d := (σ ⟨i + 2, h⟩ : BraidGroup n)
    have e1 : a * b * d * a = b * (a * b * d) := by
      rw [mul_assoc (a * b), ← c, ← mul_assoc, b1]; simp only [mul_assoc]
    have e2 : a * b * d * b = d * (a * b * d) := by
      calc a * b * d * b = a * (b * d * b) := by simp only [mul_assoc]
        _ = a * d * (b * d) := by rw [b2]; simp only [mul_assoc]
        _ = _ := by rw [c]; simp only [mul_assoc]
    refine ⟨a * b * d * g, ?_, ?_⟩
    · exact (eq_mul_inv_of_mul_eq e1.symm).trans ((congrArg (a * b * d * · * _) h0).trans
        (by simp only [mul_assoc, mul_inv_rev]))
    · exact (eq_mul_inv_of_mul_eq e2.symm).trans ((congrArg (a * b * d * · * _) h1).trans
        (by simp only [mul_assoc, mul_inv_rev]))

section Transport

variable {K A B C : Type*} [CommRing K] [Ring A] [Algebra K A] [Ring B] [Algebra K B] [Ring C]
  [Algebra K C] {z r r' δ : K}

/-- Conjugation by a unit. -/
def conjHom (K : Type*) {B : Type*} [CommRing K] [Ring B] [Algebra K B] (D : Bˣ) : B →ₐ[K] B where
  toFun x := D * x * (D⁻¹ : Bˣ)
  map_one' := by rw [mul_one, Units.mul_inv]
  map_mul' x y := by simp only [mul_assoc, Units.inv_mul_cancel_left]
  map_zero' := by rw [mul_zero, zero_mul]
  map_add' x y := by rw [mul_add, add_mul]
  commutes' c := by
    show (D : B) * algebraMap K B c * _ = _
    rw [← Algebra.commutes, mul_assoc, Units.mul_inv, mul_one]

lemma conjHom_apply (D : Bˣ) (x : B) : conjHom K D x = D * x * (D⁻¹ : Bˣ) := rfl

/-- The relations hold for the images under a homomorphism. -/
lemma ThreeStrand.map {t₁ t₂ e₁ e₂ : A} (h : ThreeStrand z r r' δ t₁ t₂ e₁ e₂) (f : A →ₐ[K] B) :
    ThreeStrand z r r' δ (f t₁) (f t₂) (f e₁) (f e₂) := by
  constructor
  · exact h.rr'
  · exact h.loop
  · simpa using congrArg f h.braid
  · simpa using congrArg f h.skein₁
  · simpa using congrArg f h.skein₂
  · simpa using congrArg f h.te₁
  · simpa using congrArg f h.te₂
  · simpa using congrArg f h.et₁
  · simpa using congrArg f h.et₂
  · simpa using congrArg f h.ee₁
  · simpa using congrArg f h.ee₂
  · simpa using congrArg f h.slide₁
  · simpa using congrArg f h.slide₂

/-- The relations hold if they hold for the images under an injective homomorphism. -/
lemma ThreeStrand.of_map {t₁ t₂ e₁ e₂ : A} {f : A →ₐ[K] B} (hf : Function.Injective f)
    (h : ThreeStrand z r r' δ (f t₁) (f t₂) (f e₁) (f e₂)) : ThreeStrand z r r' δ t₁ t₂ e₁ e₂ := by
  constructor
  · exact h.rr'
  · exact h.loop
  · exact hf (by simpa using h.braid)
  · exact hf (by simpa using h.skein₁)
  · exact hf (by simpa using h.skein₂)
  · exact hf (by simpa using h.te₁)
  · exact hf (by simpa using h.te₂)
  · exact hf (by simpa using h.et₁)
  · exact hf (by simpa using h.et₂)
  · exact hf (by simpa using h.ee₁)
  · exact hf (by simpa using h.ee₂)
  · exact hf (by simpa using h.slide₁)
  · exact hf (by simpa using h.slide₂)

/-- **The relations on `n + 1` strands follow from three strands.** Let `θ` be a representation of
the braid group by units of `A`, and `e_i` with `z r e_i = 1 + z θ(σ_i) - θ(σ_i)²`. Let `(t₀, t₁)`
be a pair in an algebra `C` that satisfies the relations. If, after an injective homomorphism `f`,
the first pair of generators is conjugate to the image of `(t₀, t₁)`, then `θ` satisfies the BMW
relations. -/
theorem isBMWRep_of_three {n : ℕ} (hn : 1 < n) (hu : IsUnit (z * r)) (θ : BraidGroup n →* Aˣ)
    {e : Fin n → A}
    (he : ∀ i, (z * r) • e i = 1 + z • (θ (σ i) : A) - (θ (σ i) : A) * θ (σ i))
    {t₀ t₁ e₀ e₁ : C} (h : ThreeStrand z r r' δ t₀ t₁ e₀ e₁) (hc : e₀ * t₁ * e₀ = r' • e₀)
    (hl : e₀ * e₁ * e₀ = e₀) (f : A →ₐ[K] B) (hf : Function.Injective f) (g : C →ₐ[K] B) (D : Bˣ)
    (h0 : f (θ (σ ⟨0, by omega⟩)) = D * g t₀ * (D⁻¹ : Bˣ))
    (h1 : f (θ (σ ⟨1, hn⟩)) = D * g t₁ * (D⁻¹ : Bˣ)) :
    IsBMWRep n z r r' δ (fun i => (θ (σ i) : A)) e := by
  obtain ⟨u, hu⟩ := hu
  have hv : (↑u⁻¹ : K) * (z * r) = 1 := by rw [← hu, Units.inv_mul]
  -- the pair `(σ_i, σ_{i+1})` is the image of `(t₀, t₁)`
  have key (i : ℕ) (hi : i + 1 < n) : ∃ ψ : C →ₐ[K] B, ψ t₀ = f (θ (σ ⟨i, by omega⟩)) ∧
      ψ t₁ = f (θ (σ ⟨i + 1, hi⟩)) ∧ ψ e₀ = f (e ⟨i, by omega⟩) ∧ ψ e₁ = f (e ⟨i + 1, hi⟩) := by
    obtain ⟨b, hb0, hb1⟩ := exists_conj_pair i hi
    let ψ : C →ₐ[K] B := (conjHom K (Units.map (f : A →* B) (θ b) * D)).comp g
    have hψ (x : C) (s : BraidGroup n) (hs : f (θ s) = D * g x * (D⁻¹ : Bˣ)) :
        ψ x = f (θ (b * s * b⁻¹)) := by
      show ((Units.map (f : A →* B) (θ b) * D : Bˣ) : B) * g x * _ = _
      have e1 : f (θ (b * s * b⁻¹)) = f (θ b) * f (θ s) * f ((θ b)⁻¹ : Aˣ) := by
        rw [map_mul, map_mul, map_inv, Units.val_mul, Units.val_mul, map_mul, map_mul]
      have e2 : ((Units.map (f : A →* B) (θ b))⁻¹ : Bˣ) = f ((θ b)⁻¹ : Aˣ) := rfl
      rw [e1, hs, mul_inv_rev, Units.val_mul, Units.val_mul, e2]
      simp only [mul_assoc, Units.coe_map, MonoidHom.coe_coe]
    have p0 : ψ t₀ = f (θ (σ ⟨i, by omega⟩)) := by rw [hψ _ _ h0, hb0]
    have p1 : ψ t₁ = f (θ (σ ⟨i + 1, hi⟩)) := by rw [hψ _ _ h1, hb1]
    have pe {t e' : C} {j : Fin n} (hs : t * t = 1 + z • t - (z * r) • e')
        (hp : ψ t = f (θ (σ j))) : ψ e' = f (e j) := by
      have q1 : e' = (↑u⁻¹ : K) • (1 + z • t - t * t) := by
        rw [hs, sub_sub_cancel, smul_smul, hv, one_smul]
      have q2 : e j = (↑u⁻¹ : K) • (1 + z • (θ (σ j) : A) - (θ (σ j) : A) * θ (σ j)) := by
        rw [← he, smul_smul, hv, one_smul]
      rw [q1, q2]
      simp only [map_smul, map_sub, map_add, map_mul, map_one, hp]
    exact ⟨ψ, p0, p1, pe h.skein₁ p0, pe h.skein₂ p1⟩
  have adj (i : ℕ) (hi : i + 1 < n) : ThreeStrand z r r' δ (θ (σ ⟨i, by omega⟩) : A)
      (θ (σ ⟨i + 1, hi⟩)) (e ⟨i, by omega⟩) (e ⟨i + 1, hi⟩) := by
    obtain ⟨ψ, p0, p1, p2, p3⟩ := key i hi
    have h2 := h.map ψ
    rw [p0, p1, p2, p3] at h2
    exact h2.of_map hf
  have single (i : Fin n) : (θ (σ i) : A) * θ (σ i) = 1 + z • (θ (σ i) : A) - (z * r) • e i ∧
      (θ (σ i) : A) * e i = r • e i ∧ e i * θ (σ i) = r • e i ∧ e i * e i = δ • e i := by
    obtain ⟨i, hi⟩ := i
    by_cases h' : i + 1 < n
    · have a := adj i h'
      exact ⟨a.skein₁, a.te₁, a.et₁, a.ee₁⟩
    · obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
      have a := adj j hi
      exact ⟨a.skein₂, a.te₂, a.et₂, a.ee₂⟩
  refine IsBMWRep.of_adjacent ⟨u, hu⟩ (fun i => (single i).1) (fun i => (single i).2.1)
    (fun i => (single i).2.2.1) (fun i => (single i).2.2.2) (fun i j hij => ?_) ?_
  · exact congrArg Units.val ((map_mul θ _ _).symm.trans
      ((congrArg θ (σ_comm_rel i j hij)).trans (map_mul θ _ _)))
  · rintro ⟨i, hi'⟩ ⟨j, hj⟩ hij
    obtain rfl : i + 1 = j := hij
    obtain ⟨ψ, p0, p1, p2, p3⟩ := key i hj
    refine ⟨adj i hj, hf ?_, hf ?_⟩
    · rw [map_mul, map_mul, map_smul, ← p2, ← p1, ← map_mul, ← map_mul, hc, map_smul]
    · rw [map_mul, map_mul, ← p2, ← p3, ← map_mul, ← map_mul, hl]

end Transport

end QOU.KohnoBCD
