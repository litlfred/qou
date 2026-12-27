import Mathlib.Algebra.Group.Subgroup.Map
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Group

/-!
# Sign twists and index-two cosets in a group with a central involution

Pure group theory, for any group `G`. Fix

* a central involution `z` (`z * z = 1`, `g * z = z * g` for all `g`),
* a subgroup `H` and a subgroup `P` with `z ∉ P`,
* an element `t` that normalizes `H` (`t H t⁻¹ ⊆ H`), with `t² ∈ ±H` and `t ∉ ±H`.

Then:

* `pm z H = {M | M ∈ H ∨ z M ∈ H}` is a subgroup (`±H`);
* the **sign twist** `twist z H P = ±H ⊓ P` excludes `z` (`z_not_mem_twist`) and agrees with
  `H` up to `z` (`twist_pm`, `pm_twist`, the latter when every `g ∈ H` has `g ∈ P` or `z g ∈ P`);
* `V z H P t = {M ∈ P | M ∈ ±H ∨ t⁻¹ M ∈ ±H}` is a subgroup containing `z t`;
* `twist z H P` has index `2` in `V z H P t`, with right-coset representatives `1, z t`
  (`index_two`);
* coset statements of this shape transfer along an injective homomorphism (`existsUnique_map`).

The case of interest is `G = SL(2, R)`, `z = -1`, which `QOU.Core.RileyPoincareWords`
instantiates for the figure-eight cover. Nothing here uses a ring, a module or a matrix.

-- Ref: [riley1975]; [thurston1978] Ch. 4
-/

namespace QOU.Core.SignTwistCosets

variable {G : Type*} [Group G]

section Twist

variable (z : G) (hz : ∀ g : G, g * z = z * g) (hzz : z * z = 1)
include hz hzz

omit hz in
theorem inv_eq : z⁻¹ = z := (eq_inv_of_mul_eq_one_left hzz).symm

omit hzz in
theorem mul_left_comm' (a b : G) : a * (z * b) = z * (a * b) := by
  rw [← mul_assoc, hz a, mul_assoc]

theorem mul_mul_cancel (a b : G) : z * a * (z * b) = a * b := by
  rw [mul_assoc, mul_left_comm' z hz a b, ← mul_assoc, hzz, one_mul]

theorem inv_mul (a : G) : (z * a)⁻¹ = z * a⁻¹ := by
  rw [mul_inv_rev, inv_eq z hzz, hz]

/-- `±H = {M | M ∈ H ∨ z M ∈ H}`. -/
def pm (H : Subgroup G) : Subgroup G where
  carrier := {M | M ∈ H ∨ z * M ∈ H}
  one_mem' := Or.inl H.one_mem
  mul_mem' {M N} hM hN := by
    rcases hM with hM | hM <;> rcases hN with hN | hN
    · exact Or.inl (H.mul_mem hM hN)
    · exact Or.inr (by rw [← mul_left_comm' z hz]; exact H.mul_mem hM hN)
    · exact Or.inr (by rw [← mul_assoc]; exact H.mul_mem hM hN)
    · exact Or.inl (by rw [← mul_mul_cancel z hz hzz]; exact H.mul_mem hM hN)
  inv_mem' {M} hM := by
    rcases hM with hM | hM
    · exact Or.inl (H.inv_mem hM)
    · exact Or.inr (by rw [← inv_mul z hz hzz]; exact H.inv_mem hM)

variable {z hz hzz}

theorem mem_pm {H : Subgroup G} {M : G} : M ∈ pm z hz hzz H ↔ M ∈ H ∨ z * M ∈ H := Iff.rfl

theorem z_mem_pm (H : Subgroup G) : z ∈ pm z hz hzz H :=
  Or.inr (by rw [hzz]; exact H.one_mem)

theorem z_mul_mem_pm {H : Subgroup G} {M : G} (h : M ∈ pm z hz hzz H) : z * M ∈ pm z hz hzz H :=
  (pm z hz hzz H).mul_mem (z_mem_pm H) h

variable (z hz hzz)

/-- **The sign twist `±H ⊓ P`.** -/
def twist (H P : Subgroup G) : Subgroup G := pm z hz hzz H ⊓ P

variable {z hz hzz}

theorem z_not_mem_twist {H P : Subgroup G} (hzP : z ∉ P) : z ∉ twist z hz hzz H P :=
  fun h => hzP h.2

/-- `twist` agrees with `H` up to `z`. -/
theorem twist_pm {H P : Subgroup G} {g : G} (h : g ∈ twist z hz hzz H P) : g ∈ H ∨ z * g ∈ H :=
  h.1

theorem pm_twist {H P : Subgroup G} (hsplit : ∀ g ∈ H, g ∈ P ∨ z * g ∈ P) {g : G} (h : g ∈ H) :
    g ∈ twist z hz hzz H P ∨ z * g ∈ twist z hz hzz H P := by
  rcases hsplit g h with hP | hP
  · exact Or.inl ⟨Or.inl h, hP⟩
  · refine Or.inr ⟨Or.inr ?_, hP⟩
    rw [← mul_assoc, hzz, one_mul]; exact h

section Normalizer

variable {H : Subgroup G} {t : G} (hT : ∀ γ ∈ H, t * γ * t⁻¹ ∈ H) (htt : t * t ∈ pm z hz hzz H)

include hT in
theorem conj_mem_pm {γ : G} (h : γ ∈ pm z hz hzz H) : t * γ * t⁻¹ ∈ pm z hz hzz H := by
  rcases h with h | h
  · exact Or.inl (hT γ h)
  · refine Or.inr ?_
    have e : z * (t * γ * t⁻¹) = t * (z * γ) * t⁻¹ := by
      simp only [mul_assoc]; rw [mul_left_comm' z hz t]
    rw [e]; exact hT _ h

include hT htt in
theorem conj_inv_mem_pm {γ : G} (h : γ ∈ pm z hz hzz H) : t⁻¹ * γ * t ∈ pm z hz hzz H := by
  have e : t⁻¹ * γ * t = (t * t)⁻¹ * (t * γ * t⁻¹) * (t * t) := by group
  rw [e]
  exact (pm z hz hzz H).mul_mem
    ((pm z hz hzz H).mul_mem ((pm z hz hzz H).inv_mem htt) (conj_mem_pm hT h)) htt

variable (z hz hzz H t)

/-- **The extension `V = {M ∈ P | M ∈ ±H ∨ t⁻¹ M ∈ ±H}`.** -/
def V (P : Subgroup G) (hT : ∀ γ ∈ H, t * γ * t⁻¹ ∈ H) (htt : t * t ∈ pm z hz hzz H) :
    Subgroup G where
  carrier := {M | M ∈ P ∧ (M ∈ pm z hz hzz H ∨ t⁻¹ * M ∈ pm z hz hzz H)}
  one_mem' := ⟨P.one_mem, Or.inl (pm z hz hzz H).one_mem⟩
  mul_mem' {A B} hA hB := by
    refine ⟨P.mul_mem hA.1 hB.1, ?_⟩
    rcases hA.2 with hA' | hA' <;> rcases hB.2 with hB' | hB'
    · exact Or.inl ((pm z hz hzz H).mul_mem hA' hB')
    · right
      have e : t⁻¹ * (A * B) = (t⁻¹ * A * t) * (t⁻¹ * B) := by group
      rw [e]; exact (pm z hz hzz H).mul_mem (conj_inv_mem_pm hT htt hA') hB'
    · right
      have e : t⁻¹ * (A * B) = (t⁻¹ * A) * B := by group
      rw [e]; exact (pm z hz hzz H).mul_mem hA' hB'
    · left
      have e : A * B = (t * (t⁻¹ * A) * t⁻¹) * (t * t) * (t⁻¹ * B) := by group
      rw [e]
      exact (pm z hz hzz H).mul_mem ((pm z hz hzz H).mul_mem (conj_mem_pm hT hA') htt) hB'
  inv_mem' {A} hA := by
    refine ⟨P.inv_mem hA.1, ?_⟩
    rcases hA.2 with hA' | hA'
    · exact Or.inl ((pm z hz hzz H).inv_mem hA')
    · right
      have e : t⁻¹ * A⁻¹ = (t⁻¹ * (t⁻¹ * A)⁻¹ * t) * (t * t)⁻¹ := by group
      rw [e]
      exact (pm z hz hzz H).mul_mem (conj_inv_mem_pm hT htt ((pm z hz hzz H).inv_mem hA'))
        ((pm z hz hzz H).inv_mem htt)

variable {z hz hzz H t}

theorem twist_le_V (P : Subgroup G) : twist z hz hzz H P ≤ V z hz hzz H t P hT htt :=
  fun _ h => ⟨h.2, Or.inl h.1⟩

theorem zt_mem_V {P : Subgroup G} (hzt : z * t ∈ P) : z * t ∈ V z hz hzz H t P hT htt := by
  refine ⟨hzt, Or.inr ?_⟩
  rw [mul_left_comm' z hz, inv_mul_cancel, mul_one]
  exact z_mem_pm H

/-- Right-coset representatives `1, z t`. -/
def reps (z t : G) : Fin 2 → G := ![1, z * t]

/-- **`twist z H P` has index `2` in `V`**, with right-coset representatives `1, z t`. -/
theorem index_two {P : Subgroup G} (hzt : z * t ∈ P) (ht : t ∉ pm z hz hzz H) :
    ∀ γ ∈ V z hz hzz H t P hT htt, ∃! i, γ * (reps z t i)⁻¹ ∈ twist z hz hzz H P := by
  intro γ ⟨hπ, hγ⟩
  have h0 : γ * (reps z t 0)⁻¹ ∈ twist z hz hzz H P ↔ γ ∈ pm z hz hzz H := by
    change γ * (1 : G)⁻¹ ∈ _ ↔ _
    rw [inv_one, mul_one]
    exact ⟨fun h => h.1, fun h => ⟨h, hπ⟩⟩
  have h1 : γ * (reps z t 1)⁻¹ ∈ twist z hz hzz H P ↔ t⁻¹ * γ ∈ pm z hz hzz H := by
    change γ * (z * t)⁻¹ ∈ _ ↔ _
    have hm : γ * (z * t)⁻¹ ∈ P := P.mul_mem hπ (P.inv_mem hzt)
    have e : γ * (z * t)⁻¹ = z * (t * (t⁻¹ * γ) * t⁻¹) := by
      rw [inv_mul z hz hzz, mul_left_comm' z hz]; group
    constructor
    · rintro ⟨h, -⟩
      rw [e] at h
      have h' : t * (t⁻¹ * γ) * t⁻¹ ∈ pm z hz hzz H := by
        have := z_mul_mem_pm h
        rwa [← mul_assoc, hzz, one_mul] at this
      have := conj_inv_mem_pm hT htt h'
      simpa [mul_assoc] using this
    · intro h
      refine ⟨?_, hm⟩
      rw [e]
      exact z_mul_mem_pm (conj_mem_pm hT h)
  have hne : ¬ (γ ∈ pm z hz hzz H ∧ t⁻¹ * γ ∈ pm z hz hzz H) := by
    rintro ⟨ha, hb⟩
    apply ht
    have := (pm z hz hzz H).mul_mem ha ((pm z hz hzz H).inv_mem hb)
    simpa using this
  rcases hγ with hγ | hγ
  · refine ⟨0, h0.2 hγ, fun j hj => ?_⟩
    match j with
    | 0 => rfl
    | 1 => exact absurd ⟨hγ, h1.1 hj⟩ hne
  · refine ⟨1, h1.2 hγ, fun j hj => ?_⟩
    match j with
    | 0 => exact absurd ⟨h0.1 hj, hγ⟩ hne
    | 1 => rfl

end Normalizer

end Twist

/-! ## Transfer along an injective homomorphism -/

/-- Coset statements survive an injective homomorphism. -/
theorem existsUnique_map {A B : Type*} [Group A] [Group B] {f : A →* B}
    (hf : Function.Injective f) {H L : Subgroup A} {n : ℕ} (g : Fin n → A)
    (h : ∀ γ ∈ L, ∃! i, γ * (g i)⁻¹ ∈ H) :
    ∀ γ ∈ L.map f, ∃! i, γ * (f (g i))⁻¹ ∈ H.map f := by
  rintro _ ⟨a, ha, rfl⟩
  obtain ⟨i, hi, hu⟩ := h a ha
  refine ⟨i, ?_, fun j hj => hu j ?_⟩
  · show f a * (f (g i))⁻¹ ∈ H.map f
    rw [← map_inv, ← map_mul]; exact Subgroup.mem_map_of_mem f hi
  · have hj' : f a * (f (g j))⁻¹ ∈ H.map f := hj
    rwa [← map_inv, ← map_mul, Subgroup.mem_map_iff_mem hf] at hj'

/-- A "same up to `z`" statement survives a homomorphism sending `z` to `z'`. -/
theorem map_or_mul {A B : Type*} [Group A] [Group B] (f : A →* B) {z : A} {z' : B}
    (hzf : f z = z') {H L : Subgroup A} (h : ∀ g ∈ L, g ∈ H ∨ z * g ∈ H) :
    ∀ g ∈ L.map f, g ∈ H.map f ∨ z' * g ∈ H.map f := by
  rintro _ ⟨a, ha, rfl⟩
  rcases h a ha with h | h
  · exact Or.inl (Subgroup.mem_map_of_mem f h)
  · exact Or.inr (by rw [← hzf, ← map_mul]; exact Subgroup.mem_map_of_mem f h)

/-- Non-membership survives an injective homomorphism. -/
theorem not_mem_map {A B : Type*} [Group A] [Group B] {f : A →* B}
    (hf : Function.Injective f) {H : Subgroup A} {a : A} (h : a ∉ H) : f a ∉ H.map f := by
  rwa [Subgroup.mem_map_iff_mem hf]

end QOU.Core.SignTwistCosets
