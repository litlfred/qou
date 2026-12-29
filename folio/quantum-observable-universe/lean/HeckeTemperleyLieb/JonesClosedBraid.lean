import HeckeTemperleyLieb.SkeinInduction
import HeckeTemperleyLieb.SkeinModuleFree

/-!
# The Jones polynomial of closed braids over any commutative ring

Let `s` be a unit of a commutative ring `R`; it stands for `√t`. A function `V` on closed braids is a **Jones
polynomial at `s`** (`IsJones`) when

* `t⁻¹ V(L₊) − t V(L₋) = (√t − 1/√t) V(L₀)`,
* `V(unknot) = 1`,
* an unlinked strand multiplies `V` by `−(√t + 1/√t)`.

`existsUnique_isJones`: there is exactly one, for every `R` and every unit `s`. The third property follows from the first
two when `√t − 1/√t` is not a zero divisor (`isJones_of_skein`), so over `ℤ[√t, 1/√t]` the skein relation and the value at
the unknot are enough. At `t = 1` it does not follow and has to be asked for.

Existence is over the integers first. The HOMFLYPT polynomial at `a = 1/t` lives in the field of fractions of
`ℤ[√t, 1/√t]`; its value at the unknot is `1` and an unlinked strand multiplies it by an element of the ring, so by skein
induction every value is in the ring. This is the integrality in Jones 1985, Theorem 2; the skein relation is Theorem 12.

Cited result: s0273-0979-1985-15304-2#theorem:12 (closed-braid form)
-/

namespace QOU.LinkCarrier

open LaurentPolynomial

/-- A Jones polynomial on closed braids, at `√t = s`. -/
structure IsJones {R : Type*} [CommRing R] (s : Rˣ) (V : BraidClosure → R) : Prop where
  skein : ∀ (m : ℕ) (β γ : Braid m) (i : Fin m),
    (↑(s⁻¹ ^ 2) : R) * V (close ⟨m, β * σ i * γ⟩) - (↑(s ^ 2) : R) * V (close ⟨m, β * (σ i)⁻¹ * γ⟩)
      = ((s : R) - ↑s⁻¹) * V (close ⟨m, β * γ⟩)
  unknot : V unknot = 1
  stab : ∀ (m : ℕ) (b : Braid m),
    V (close ⟨m + 1, QOU.LinkCarrier.stab m b⟩) = -((s : R) + ↑s⁻¹) * V (close ⟨m, b⟩)

section
variable {R : Type*} [CommRing R] {s : Rˣ} {V W : BraidClosure → R}

theorem isSkein_iff_jones : IsSkein (s : R) ↑s⁻¹ (s⁻¹ ^ 2) V ↔ ∀ (m : ℕ) (β γ : Braid m) (i : Fin m),
    (↑(s⁻¹ ^ 2) : R) * V (close ⟨m, β * σ i * γ⟩) - (↑(s ^ 2) : R) * V (close ⟨m, β * (σ i)⁻¹ * γ⟩)
      = ((s : R) - ↑s⁻¹) * V (close ⟨m, β * γ⟩) := by
  simp only [IsSkein, Units.smul_def, smul_eq_mul, inv_pow, inv_inv]

theorem IsJones.isSkein (h : IsJones s V) : IsSkein (s : R) ↑s⁻¹ (s⁻¹ ^ 2) V := isSkein_iff_jones.2 h.skein

/-- **A Jones polynomial is determined by its three properties.** -/
theorem IsJones.unique (h : IsJones s V) (h' : IsJones s W) : V = W :=
  h.isSkein.eq_of_stab h'.isSkein (Units.mul_inv s) (h.unknot.trans h'.unknot.symm) h.stab h'.stab

/-- Where `√t − 1/√t` is not a zero divisor, the skein relation and the value at the unknot are enough. -/
theorem isJones_of_skein (hs : (s : R) - ↑s⁻¹ ∈ nonZeroDivisors R)
    (h : IsSkein (s : R) ↑s⁻¹ (s⁻¹ ^ 2) V) (h1 : V QOU.LinkCarrier.unknot = 1) : IsJones s V where
  skein := isSkein_iff_jones.1 h
  unknot := h1
  stab m b := by
    have e := h.stab b
    simp only [Units.smul_def, smul_eq_mul, inv_inv, Units.val_pow_eq_pow_val, ← inv_pow] at e
    refine (mul_cancel_left_mem_nonZeroDivisors hs).1 ?_
    rw [e]; ring

/-- The Jones polynomial is compatible with ring homomorphisms. -/
theorem IsJones.map (h : IsJones s V) {S : Type*} [CommRing S] (φ : R →+* S) :
    IsJones (Units.map φ.toMonoidHom s) (fun c => φ (V c)) where
  skein m β γ i := by
    have := congrArg φ (h.skein m β γ i)
    simp only [map_sub, _root_.map_mul, ← _root_.map_inv, ← _root_.map_pow, Units.coe_map] at this ⊢
    exact this
  unknot := by rw [h.unknot, map_one]
  stab m b := by
    have := congrArg φ (h.stab m b)
    simp only [map_neg, map_add, _root_.map_mul, ← _root_.map_inv, Units.coe_map] at this ⊢
    exact this

end

/-- The variable `√t` of `ℤ[√t, 1/√t]`, as a unit. -/
noncomputable def sqrtT : ℤ[T;T⁻¹]ˣ := ⟨T 1, T (-1), by rw [← T_add]; simp, by rw [← T_add]; simp⟩

theorem sqrtT_sub_inv_mem : (sqrtT : ℤ[T;T⁻¹]) - ↑sqrtT⁻¹ ∈ nonZeroDivisors ℤ[T;T⁻¹] := by
  refine mem_nonZeroDivisors_of_ne_zero fun h => ?_
  have h1 : (Finsupp.single (1 : ℤ) (1 : ℤ)) 1 = (Finsupp.single (-1 : ℤ) (1 : ℤ)) 1 :=
    congrArg (fun p : ℤ[T;T⁻¹] => p.coeff 1) (sub_eq_zero.1 h)
  rw [Finsupp.single_eq_same, Finsupp.single_eq_of_ne (by decide)] at h1
  exact one_ne_zero h1

/-- **The Jones polynomial of a closed braid has integer coefficients**: over `ℤ[√t, 1/√t]` there is one. -/
theorem exists_isJones_laurent : ∃ V : BraidClosure → ℤ[T;T⁻¹], IsJones sqrtT V := by
  let K := FractionRing ℤ[T;T⁻¹]
  let φ : ℤ[T;T⁻¹] →+* K := algebraMap _ _
  have hφ : Function.Injective φ := IsFractionRing.injective _ _
  let q : Kˣ := Units.map φ.toMonoidHom sqrtT
  have hz : (q : K) - ↑q⁻¹ ≠ 0 := fun h => nonZeroDivisors.ne_zero sqrtT_sub_inv_mem (hφ (by
    rw [map_zero, map_sub, ← h]; rfl))
  obtain ⟨P, hJ⟩ : ∃ P : BraidClosure → K, IsJones q P :=
    ⟨homflyAt (q : K) ↑q⁻¹ ((q : K) - ↑q⁻¹)⁻¹ (q⁻¹ ^ 2) (Units.mul_inv q) (mul_inv_cancel₀ hz),
      isJones_of_skein (mem_nonZeroDivisors_of_ne_zero hz) (homflyAt_isSkein _ _ _ _ _ _) (homflyAt_unknot _ _ _ _ _ _)⟩
  have hu (u : ℤ[T;T⁻¹]ˣ) {v : Kˣ} (h : Units.map φ.toMonoidHom u = v) : φ ↑u = ↑v := congrArg Units.val h
  have e1 : φ ↑sqrtT = ↑q := rfl
  have e2 : φ ↑sqrtT⁻¹ = ↑q⁻¹ := hu _ (map_inv _ _)
  have e3 : φ ↑(sqrtT ^ 2) = ↑(q ^ 2) := hu _ (map_pow _ _ _)
  have e4 : φ ↑(sqrtT⁻¹ ^ 2) = ↑(q⁻¹ ^ 2) := hu _ ((map_pow _ _ _).trans (by rw [map_inv]))
  have hS : IsSkein (sqrtT : ℤ[T;T⁻¹]) ↑sqrtT⁻¹ (sqrtT⁻¹ ^ 2) P := by
    intro m β γ i
    rw [Units.smul_def, Units.smul_def, Algebra.smul_def, Algebra.smul_def, Algebra.smul_def, ← inv_pow, inv_inv]
    change φ _ * _ - φ _ * _ = φ _ * _
    rw [map_sub, e1, e2, e3, e4]
    exact hJ.skein m β γ i
  have hmem (c : BraidClosure) : P c ∈ LinearMap.range (Algebra.linearMap ℤ[T;T⁻¹] K) := by
    refine hS.mem_of_stab (Units.mul_inv _) _ (LinearMap.mem_range.2 ⟨1, ?_⟩) (fun m b h => ?_) c
    · rw [hJ.unknot, Algebra.linearMap_apply, map_one]
    · obtain ⟨x, hx⟩ := h
      refine ⟨-((sqrtT : ℤ[T;T⁻¹]) + ↑sqrtT⁻¹) * x, ?_⟩
      change φ x = _ at hx
      change φ (-((sqrtT : ℤ[T;T⁻¹]) + ↑sqrtT⁻¹) * x) = _
      rw [map_mul, map_neg, map_add, e1, e2, hx]
      exact (hJ.stab m b).symm
  choose V hV using hmem
  change ∀ c, φ (V c) = P c at hV
  refine ⟨V, isJones_of_skein sqrtT_sub_inv_mem (isSkein_iff_jones.2 fun m β γ i => hφ ?_) (hφ ?_)⟩
  · rw [map_sub, _root_.map_mul, _root_.map_mul, _root_.map_mul, map_sub, e1, e2, e3, e4, hV, hV, hV]
    exact hJ.skein m β γ i
  · rw [hV, hJ.unknot, map_one]

/-- **Existence and uniqueness of the Jones polynomial of closed braids**, over every commutative ring and at every
unit `√t`.

Cited result: s0273-0979-1985-15304-2#theorem:12 -/
theorem existsUnique_isJones {R : Type*} [CommRing R] (s : Rˣ) : ∃! V : BraidClosure → R, IsJones s V := by
  obtain ⟨V, hV⟩ := exists_isJones_laurent
  have hs : Units.map (eval₂ (Int.castRingHom R) s).toMonoidHom sqrtT = s := by
    ext; simp [sqrtT]
  have h := hV.map (eval₂ (Int.castRingHom R) s)
  rw [hs] at h
  exact ⟨_, h, fun W hW => hW.unique h⟩

end QOU.LinkCarrier