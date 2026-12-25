import QOU.BraidsAndKnots.BraidVolume.Words

/-!
# An invariant of closed braids that is linear on a Hecke algebra

Let `φ` be a homomorphism from the braid group on `n ≥ 3` strands to the units of an algebra `A` in
which each generator satisfies a quadratic relation `s² = a s + b` with `b` invertible, for example the
Hecke algebra `H_n(q)`. Let `ν` be an invariant of closed braids with values in a module, zero on the
unlinks. If a linear map `f` on `A` satisfies `f (φ β) = ν (closure of β)` for all braids `β` on `n`
strands, then `ν` is zero on **every** closed three-braid (`closed_three_eq_zero`).

**Why.** Multiplying by the last generator before `f` is applied turns `f` into such a map for one
strand less, because of stabilisation. For three strands, the image of the braid group lies in the span
of `1, s, t, st, ts, sts`. The first five close to unlinks. The closure of `sts` is that of `s²t`, and
the quadratic relation writes `s²t` through `st` and `t`. So `f` is zero on the span.

The base ring is any commutative ring, and the coefficients `a`, `b` can depend on the generator.
-/

set_option autoImplicit false

namespace QOU.LinkCarrier

theorem close_mul_comm {m : ℕ} (a b : Braid m) : close ⟨m, a * b⟩ = close ⟨m, b * a⟩ := by
  have := Quot.sound (MarkovStep.conj m a (b * a))
  rwa [mul_assoc, mul_assoc, mul_inv_cancel, mul_one] at this

theorem close_stab_mul_last {m : ℕ} (b : Braid m) :
    close ⟨m + 1, stab m b * σlast m⟩ = close ⟨m, b⟩ := Quot.sound (MarkovStep.stabPos m b)

variable {R A M : Type*} [CommRing R] [Ring A] [Algebra R A] [AddCommGroup M] [Module R M]

/-- Each generator satisfies a quadratic relation with invertible constant term. -/
def Quadratic (R : Type*) {A : Type*} [CommRing R] [Ring A] [Algebra R A] {m : ℕ}
    (φ : Braid m →* Aˣ) : Prop :=
  ∀ i, ∃ (a : R) (b : Rˣ), (φ (σ i) : A) * φ (σ i) = a • (φ (σ i) : A) + (b : R) • 1

/-- The six words. -/
def six (s t : A) : Set A := {1, s, t, s * t, t * s, s * t * s}

/-- The span of the six words is closed under right multiplication by the two generators. -/
theorem six_mul {s t : A} {a b c d : R} (hs : s * s = a • s + b • 1) (ht : t * t = c • t + d • 1)
    (hb : s * t * s = t * s * t) {x : A} (hx : x ∈ Submodule.span R (six s t)) :
    x * s ∈ Submodule.span R (six s t) ∧ x * t ∈ Submodule.span R (six s t) := by
  have m1 : (1 : A) ∈ Submodule.span R (six s t) := Submodule.subset_span (by simp [six])
  have ms : s ∈ Submodule.span R (six s t) := Submodule.subset_span (by simp [six])
  have mt : t ∈ Submodule.span R (six s t) := Submodule.subset_span (by simp [six])
  have mst : s * t ∈ Submodule.span R (six s t) := Submodule.subset_span (by simp [six])
  have mts : t * s ∈ Submodule.span R (six s t) := Submodule.subset_span (by simp [six])
  have m3 : s * t * s ∈ Submodule.span R (six s t) := Submodule.subset_span (by simp [six])
  have two : ∀ (r r' : R) {y z : A}, y ∈ Submodule.span R (six s t) →
      z ∈ Submodule.span R (six s t) → r • y + r' • z ∈ Submodule.span R (six s t) :=
    fun r r' _ _ hy hz => Submodule.add_mem _ (Submodule.smul_mem _ _ hy) (Submodule.smul_mem _ _ hz)
  have es : ∀ y : A, y * s * s = a • (y * s) + b • y := fun y => by
    rw [mul_assoc, hs, mul_add, mul_smul_comm, mul_smul_comm, mul_one]
  have et : ∀ y : A, y * t * t = c • (y * t) + d • y := fun y => by
    rw [mul_assoc, ht, mul_add, mul_smul_comm, mul_smul_comm, mul_one]
  have e3 : s * t * s * t = a • (s * t * s) + b • (t * s) := by
    rw [mul_assoc s t s, mul_assoc s (t * s) t, ← hb, ← mul_assoc, ← mul_assoc, hs, add_mul, add_mul,
      smul_mul_assoc, smul_mul_assoc, smul_mul_assoc, smul_mul_assoc, one_mul, mul_assoc s t s]
  induction hx using Submodule.span_induction with
  | zero => simp
  | add x y _ _ hx hy =>
    exact ⟨by rw [add_mul]; exact Submodule.add_mem _ hx.1 hy.1,
      by rw [add_mul]; exact Submodule.add_mem _ hx.2 hy.2⟩
  | smul r x _ hx =>
    exact ⟨by rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ hx.1,
      by rw [smul_mul_assoc]; exact Submodule.smul_mem _ _ hx.2⟩
  | mem x hx =>
    simp only [six, Set.mem_insert_iff, Set.mem_singleton_iff] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl
    · exact ⟨by rwa [one_mul], by rwa [one_mul]⟩
    · exact ⟨by rw [hs]; exact two _ _ ms m1, mst⟩
    · exact ⟨mts, by rw [ht]; exact two _ _ mt m1⟩
    · exact ⟨m3, by rw [et]; exact two _ _ mst ms⟩
    · exact ⟨by rw [es]; exact two _ _ mts mt, by rw [← hb]; exact m3⟩
    · exact ⟨by rw [es]; exact two _ _ m3 mst, by rw [e3]; exact two _ _ m3 mts⟩

/-- The image of the three-strand braid group lies in the span of the six words. -/
theorem mem_span_six {φ : Braid 2 →* Aˣ} (hφ : Quadratic R φ) (β : Braid 2) :
    (φ β : A) ∈ Submodule.span R (six (φ (σ 0) : A) (φ (σ 1))) := by
  obtain ⟨a, b, hs⟩ := hφ 0
  obtain ⟨c, d, ht⟩ := hφ 1
  have hb : (φ (σ 0) : A) * φ (σ 1) * φ (σ 0) = φ (σ 1) * φ (σ 0) * φ (σ 1) := by
    rw [← Units.val_mul, ← Units.val_mul, ← Units.val_mul, ← Units.val_mul, ← map_mul, ← map_mul,
      ← map_mul, ← map_mul, σ_braid 0 1 rfl]
  have inv : ∀ (u : Aˣ) (r : R) (v : Rˣ), (u : A) * u = r • (u : A) + (v : R) • 1 → ∀ x : A,
      x * (u⁻¹ : Aˣ) = ((v⁻¹ : Rˣ) : R) • (x * u - r • x) := fun u r v h x => by
    have h1 : (v : R) • (x * (u⁻¹ : Aˣ)) = x * u - r • x := by
      have h2 : x * (u⁻¹ : Aˣ) * ((u : A) * u) = x * u := by
        rw [← mul_assoc, Units.inv_mul_cancel_right]
      rw [h, mul_add, mul_smul_comm, mul_smul_comm, mul_one, Units.inv_mul_cancel_right] at h2
      rw [← h2]; abel
    rw [← h1, smul_smul, Units.inv_mul, one_smul]
  have main : ∀ x ∈ Submodule.span R (six (φ (σ 0) : A) (φ (σ 1))),
      x * φ β ∈ Submodule.span R (six (φ (σ 0) : A) (φ (σ 1))) := by
    induction β using PresentedGroup.induction_on with
    | _ y =>
      induction y using FreeGroup.induction_on with
      | one => intro x hx; rw [map_one, map_one, Units.val_one, mul_one]; exact hx
      | of i =>
        intro x hx
        fin_cases i
        · exact (six_mul hs ht hb hx).1
        · exact (six_mul hs ht hb hx).2
      | inv_of i h =>
        intro x hx
        rw [map_inv, map_inv]
        fin_cases i
        · change x * ((φ (σ 0))⁻¹ : Aˣ) ∈ _
          rw [inv _ a b hs]
          exact Submodule.smul_mem _ _ (Submodule.sub_mem _ (h x hx) (Submodule.smul_mem _ _ hx))
        · change x * ((φ (σ 1))⁻¹ : Aˣ) ∈ _
          rw [inv _ c d ht]
          exact Submodule.smul_mem _ _ (Submodule.sub_mem _ (h x hx) (Submodule.smul_mem _ _ hx))
      | mul y z hy hz =>
        intro x hx
        rw [map_mul, map_mul, Units.val_mul, ← mul_assoc]
        exact hz _ (hy x hx)
  simpa using main 1 (Submodule.subset_span (by simp [six]))

/-- **An invariant of closed braids that vanishes on the unlinks and is linear on the image of the braid
group on `k + 3` strands vanishes on every closed three-braid.** -/
theorem closed_three_eq_zero (ν : BraidClosure → M) (h0 : ∀ m, ν (close ⟨m, 1⟩) = 0) (k : ℕ)
    (φ : Braid (2 + k) →* Aˣ) (hφ : Quadratic R φ) (f : A →ₗ[R] M)
    (hf : ∀ β, f (φ β) = ν (close ⟨2 + k, β⟩)) (β : Braid 2) : ν (close ⟨2, β⟩) = 0 := by
  induction k generalizing f with
  | succ k ih =>
    refine ih (φ.comp (stab (2 + k))) (fun i => ?_)
      (f ∘ₗ LinearMap.mulRight R (φ (σlast (2 + k)) : A)) fun β => ?_
    · obtain ⟨a, b, h⟩ := hφ (Fin.castSucc i)
      have e : φ (stab (2 + k) (σ i)) = φ (σ (Fin.castSucc i)) := congrArg φ (stab_σ _ i)
      have h' : ∀ u : Aˣ, u = φ (σ (Fin.castSucc i)) →
          (u : A) * u = a • (u : A) + (b : R) • 1 := by rintro _ rfl; exact h
      exact ⟨a, b, h' _ e⟩
    · rw [LinearMap.comp_apply, LinearMap.mulRight_apply, MonoidHom.comp_apply, ← Units.val_mul,
        ← map_mul]
      exact (hf _).trans (congrArg ν (close_stab_mul_last β))
  | zero =>
    have hf' : ∀ β : Braid 2, f (φ β) = ν (close ⟨2, β⟩) := hf
    obtain ⟨a, b, hs⟩ := hφ (0 : Fin 2)
    have c1 : ∀ m, close ⟨m + 1, σlast m⟩ = close ⟨m, 1⟩ := fun m => by
      rw [← close_stab_mul_last (1 : Braid m), map_one, one_mul]
    have ct : close ⟨2, σ 1⟩ = close ⟨1, 1⟩ := c1 1
    have cs : close ⟨2, σ 0⟩ = close ⟨2, σ 1⟩ := by
      have h2 : (σ 0 : Braid 2) = (σ 1 * σ 0) * σ 1 * (σ 1 * σ 0)⁻¹ := by
        have := σ_braid (m := 2) 0 1 rfl
        rw [eq_mul_inv_iff_mul_eq, ← this, mul_assoc]
      rw [h2]
      exact Quot.sound (MarkovStep.conj 2 _ _)
    have cst : close ⟨2, σ 0 * σ 1⟩ = close ⟨0, 1⟩ := by
      have h := close_stab_mul_last (m := 1) (σ 0)
      rw [stab_σ] at h
      exact h.trans (c1 0)
    have v : ∀ x : Braid 2, ∀ m, close ⟨2, x⟩ = close ⟨m, 1⟩ → f (φ x) = 0 := fun x m h => by
      rw [hf', h, h0]
    have e3 : f (φ (σ 0 * σ 1 * σ 0)) = 0 := by
      rw [hf', close_mul_comm, ← hf', ← mul_assoc, map_mul, map_mul, Units.val_mul, Units.val_mul, hs,
        add_mul, smul_mul_assoc, smul_mul_assoc, one_mul, map_add, map_smul, map_smul,
        ← Units.val_mul, ← map_mul, v _ 0 cst, v _ 1 ct, smul_zero, smul_zero, add_zero]
    have hker : Submodule.span R (six (φ (σ 0) : A) (φ (σ 1))) ≤ LinearMap.ker f := by
      rw [Submodule.span_le]
      intro x hx
      simp only [six, Set.mem_insert_iff, Set.mem_singleton_iff] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl
      · have := v 1 2 rfl
        rwa [map_one] at this
      · exact v _ 1 (cs.trans ct)
      · exact v _ 1 ct
      · have := v _ 0 cst
        rwa [map_mul] at this
      · have := v _ 0 ((close_mul_comm _ _).trans cst)
        rwa [map_mul] at this
      · rwa [map_mul, map_mul] at e3
    rw [← hf']
    exact hker (mem_span_six hφ β)

end QOU.LinkCarrier
