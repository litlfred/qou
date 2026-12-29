import MathlibExt.FlipCommutator
import Mathlib.Tactic.LinearCombination

/-!
# The R-matrix at two tensor positions

Over a commutative ring `R` with `q, h ∈ R` and `q² = 1 + h q` (for a unit `q`, `h = q - q⁻¹`),
the endomorphism `g i j` of `(R²)^{⊗ι} = (S ι → R)` acts at tensor positions `i ≠ j` as the
R-matrix `Ř`: by `q` on words with equal letters at `i, j`, and by `[[0, 1], [1, h]]` on each
pair `{s, swapAt i j s}` with different letters. It satisfies the Hecke relation
`g² = 1 + h g`. At `q = 1, h = 0` it is the flip `P i j`: the relation `Red φ` records that an
endomorphism over `R` reduces, entry by entry under a ring map `φ : R → ℤ`, to one over `ℤ`;
it is compatible with products and with the trace.
-/

set_option autoImplicit false

namespace MathlibExt.FlipCommutator

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {R : Type*} [CommRing R]

/-- The diagonal part of `Ř` at positions `i, j`: `q` on equal letters, `h` on `(1, 0)`, `0` on
`(0, 1)`. -/
def dR (q h : R) (i j : ι) (s : S ι) : R :=
  if s i = s j then q else if s i = 1 then h else 0

/-- The R-matrix at positions `i, j`. -/
def g (q h : R) (i j : ι) : Module.End R (S ι → R) where
  toFun x s := dR q h i j s * x s + if s i ≠ s j then x (swapAt i j s) else 0
  map_add' x y := by
    funext s; simp only [Pi.add_apply]; split_ifs <;> ring
  map_smul' r x := by
    funext s; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> ring

theorem g_apply (q h : R) (i j : ι) (x : S ι → R) (s : S ι) :
    g q h i j x s = dR q h i j s * x s + if s i ≠ s j then x (swapAt i j s) else 0 := rfl

omit [Fintype ι] in
theorem swapAt_apply_left (i j : ι) (s : S ι) : swapAt i j s i = s j := by
  simp [swapAt]

omit [Fintype ι] in
theorem swapAt_apply_right (i j : ι) (s : S ι) : swapAt i j s j = s i := by
  simp [swapAt]

/-- The Hecke relation `g² = 1 + h g`, from `q² = 1 + h q`. -/
theorem g_sq (q h : R) (hq : q * q = 1 + h * q) (i j : ι) :
    g q h i j * g q h i j = 1 + h • g q h i j := by
  refine LinearMap.ext fun x => funext fun s => ?_
  rw [Module.End.mul_apply, LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply,
    Pi.add_apply, Pi.smul_apply, smul_eq_mul, g_apply, g_apply, g_apply,
    swapAt_apply_left, swapAt_apply_right, swapAt_swapAt]
  simp only [dR, swapAt_apply_left, swapAt_apply_right]
  rcases Fin.exists_fin_two.mp ⟨s i, rfl⟩ with h0 | h1 <;>
    rcases Fin.exists_fin_two.mp ⟨s j, rfl⟩ with k0 | k1 <;>
    simp only [*] <;> norm_num <;> first | ring1 | linear_combination x s * hq

/-! ### Reduction at `q = 1` -/

/-- `f` reduces under `φ` to `f₀`, entry by entry. -/
def Red (φ : R →+* ℤ) (f : Module.End R (S ι → R)) (f₀ : Module.End ℤ (S ι → ℤ)) : Prop :=
  ∀ t s, φ (f (δ t) s) = f₀ (δ t) s

namespace Red

variable {φ : R →+* ℤ}

theorem mul {f g : Module.End R (S ι → R)} {f₀ g₀ : Module.End ℤ (S ι → ℤ)}
    (hf : Red φ f f₀) (hg : Red φ g g₀) : Red φ (f * g) (f₀ * g₀) := by
  intro t s
  rw [Module.End.mul_apply, Module.End.mul_apply, apply_eq_sum f, apply_eq_sum f₀, map_sum]
  exact Finset.sum_congr rfl fun r _ => by rw [map_mul, hf, hg]

theorem sub {f g : Module.End R (S ι → R)} {f₀ g₀ : Module.End ℤ (S ι → ℤ)}
    (hf : Red φ f f₀) (hg : Red φ g g₀) : Red φ (f - g) (f₀ - g₀) := by
  intro t s
  simp only [LinearMap.sub_apply, Pi.sub_apply, map_sub, hf t s, hg t s]

theorem ptr_eq {f : Module.End R (S ι → R)} {f₀ : Module.End ℤ (S ι → ℤ)} (hf : Red φ f f₀) :
    φ (ptr f) = ptr f₀ := by
  rw [ptr_apply, ptr_apply, map_sum]
  exact Finset.sum_congr rfl fun s _ => hf s s

end Red

/-- At `q = 1, h = 0` the R-matrix is the flip. -/
theorem red_g (q h : R) (φ : R →+* ℤ) (hq : φ q = 1) (hh : φ h = 0) (i j : ι) :
    Red φ (g q h i j) (P i j) := by
  intro t s
  rw [g_apply, P_apply]
  simp only [δ, Pi.single_apply, dR]
  by_cases e : s i = s j
  · have hs : swapAt i j s = s := by
      funext k; simp only [swapAt, Function.comp]
      by_cases hk : k = i
      · subst hk; simp [e]
      · by_cases hk' : k = j
        · subst hk'; simp [e]
        · simp [Equiv.swap_apply_of_ne_of_ne hk hk']
    simp only [e, if_true, ne_eq, not_true_eq_false, if_false, add_zero, hs]
    split_ifs <;> simp [hq]
  · have hs : swapAt i j s ≠ s := fun x => e (by rw [← swapAt_apply_left i j s, x])
    simp only [e, if_false, ne_eq, not_false_eq_true, if_true]
    by_cases hst : s = t
    · subst hst
      split_ifs <;> simp_all
    · split_ifs <;> simp_all

end MathlibExt.FlipCommutator
