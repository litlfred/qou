import UGB.UnitalGroebner.NormalFormsRing

/-!
# The division algorithm by an arbitrary subset `I ⊆ A`

The algorithm of §2 of Leitner–Pawloski, in the generality the paper states it: `R` any
commutative ring, `A` an `R`-algebra free on a monomial basis `b` with a well-ordered index
set, and **any** subset `I ⊆ A`, not only a unital set or a Gröbner basis. Its output is

  `f = r + f̃`, `f̃` an `R`-combination of products `u · h · v` (`h ∈ I`), `r ∈ O(I)`,

where `O(I)` (Def. 4, `remainderModule`) is spanned by the terms `λ β` (`λ ≠ 0`) that are the
leading term of no `h ∈ I`. The proof runs the algorithm by well-founded recursion on the
leading monomial: when some `λ · LT(u · h · v)` equals `LT(f)` it subtracts `λ · u · h · v`
(the `else` branch), and otherwise it moves `LT(f)` to the remainder (the `if` branch). Each
step lowers the leading monomial.

The only hypothesis beyond the paper's setting is that the monomial basis contains `1`, which
the `if` branch needs: if `LT(h) = LT(f)` for some `h ∈ I`, the divisibility test must succeed
with `u = v = 1`. No unital or "no quasi-zeros" hypothesis is used.

-- Ref: [leitnerpawloski2004] F. Leitner, R. Pawloski, arXiv:math/0409565v2, §2 Algorithm, Def. 4.
-/

namespace UGB.UnitalGroebner.DivisionGeneral

open UGB.UnitalGroebner.Defs UGB.UnitalGroebner.NormalFormsRing

noncomputable section

set_option linter.unusedSectionVars false

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
  {ι : Type*} [LinearOrder ι] [WellFoundedLT ι] (b : Module.Basis ι R A)

/-- The `R`-span of the products `u · h · v` with `h ∈ I`: where the algorithm's `f̃` lies. -/
def quotientPart (I : Set A) : Submodule R A := idealOf b I

theorem LT_of_LM {f : A} {i : ι} (h : LM b f = i) : LT b f = b.repr f i • b i := by
  simp [Defs.LT, h]

/-- If `λ · LT(x) = LT(f)` with `LM f = i`, then `LM x = i` and `f_i = λ · x_i`. -/
theorem LM_eq_of_smul_LT [Nontrivial R] {f x : A} {i : ι} (hf : LM b f = i)
    (hfi : b.repr f i ≠ 0) {l : R} (hl : l • LT b x = LT b f) :
    LM b x = i ∧ b.repr f i = l * b.repr x i := by
  have hx : x ≠ 0 := by
    rintro rfl
    have : LT b (0 : A) = 0 := by simp [Defs.LT, (LM_eq_bot_iff b 0).mpr rfl]
    rw [this, smul_zero, LT_of_LM b hf] at hl
    have := congrArg (fun y => b.repr y i) hl
    simp at this
    exact hfi this.symm
  obtain ⟨j, hj⟩ := LM_coe_of_ne_zero b hx
  rw [LT_of_LM b hj, LT_of_LM b hf, smul_smul] at hl
  have hrepr := congrArg (fun y => b.repr y i) hl
  simp only [map_smul, Module.Basis.repr_self, Finsupp.smul_apply, smul_eq_mul] at hrepr
  by_cases hji : j = i
  · subst hji
    refine ⟨hj, ?_⟩
    simpa using hrepr.symm
  · simp [hji] at hrepr
    exact absurd hrepr.symm hfi

/-- **The division algorithm by an arbitrary `I`.** If the monomial basis contains `1`, every
`f ∈ A` is `r + f̃` with `f̃` a combination of products `u · h · v` (`h ∈ I`) and `r ∈ O(I)`. -/
theorem division_algorithm [Nontrivial R] (I : Set A) {i₀ : ι} (h₁ : b i₀ = 1) (f : A) :
    ∃ r ∈ remainderModule b I, f - r ∈ idealOf b I := by
  suffices H : ∀ a : WithBot ι, ∀ f : A, LM b f = a →
      ∃ r ∈ remainderModule b I, f - r ∈ idealOf b I from H _ f rfl
  intro a
  induction a using WellFoundedLT.induction with
  | _ a ih =>
  intro f hfa
  by_cases hf : f = 0
  · exact ⟨0, zero_mem _, by rw [hf, sub_zero]; exact zero_mem _⟩
  obtain ⟨i, hi⟩ := LM_coe_of_ne_zero b hf
  subst hfa
  have hfi : b.repr f i ≠ 0 := Finsupp.mem_support_iff.mp (mem_support_of_LM b hi)
  by_cases hD : ∃ h ∈ I, ∃ u v : ι, ∃ l : R, l ≠ 0 ∧ l • LT b (b u * h * b v) = LT b f
  · -- the `else` branch: subtract `l · u · h · v`
    obtain ⟨h, hh, u, v, l, -, hl⟩ := hD
    obtain ⟨hx, hc⟩ := LM_eq_of_smul_LT b hi hfi hl
    have hlt := LM_sub_lt b hi hx l hc
    obtain ⟨r, hr, hfr⟩ := ih _ (hi ▸ hlt) _ rfl
    refine ⟨r, hr, ?_⟩
    have : f - r = (f - l • (b u * h * b v) - r) + l • (b u * h * b v) := by
      rw [sub_right_comm, sub_add_cancel]
    rw [this]
    exact add_mem hfr (Submodule.smul_mem _ _ (Submodule.subset_span ⟨h, hh, u, v, rfl⟩))
  · -- the `if` branch: move `LT(f)` to the remainder
    push_neg at hD
    set c := b.repr f i
    have hlt := LM_sub_lt b hi (LM_basis b i) c (by simp [c])
    obtain ⟨r, hr, hfr⟩ := ih _ (hi ▸ hlt) _ rfl
    have hO : c • b i ∈ remainderModule b I := by
      refine Submodule.subset_span ⟨c, i, hfi, rfl, ?_⟩
      intro h hh heq
      apply hD h hh i₀ i₀ 1 one_ne_zero
      rw [one_smul, h₁, one_mul, mul_one, heq, LT_of_LM b hi]
    refine ⟨c • b i + r, add_mem hO hr, ?_⟩
    rw [sub_add_eq_sub_sub]
    exact hfr

end

end UGB.UnitalGroebner.DivisionGeneral
