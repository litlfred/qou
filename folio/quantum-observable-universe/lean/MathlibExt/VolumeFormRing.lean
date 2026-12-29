import MathlibExt.CupAlgebraNotNoetherian

/-!
# The rings cut out by the derivatives of a volume form

A form `w` on `j + m` letters has one derivative for each word `u` of length `j`,
`∂_u w = Σ_v w (u v) x_v`, a sum of monomials of length `m`. The ring `DerivRing w` is the free
algebra on the letters modulo all of them. For `j = 0` it is the ring of the single relation `w`,
for `j = 1` it is the derivation-quotient algebra of `w`, the ring of critical points of `w`.

A volume form pairs distinct letters only: `w v = 0` as soon as a letter of `v` repeats
(`DistinctLetters`). This is so for the `q`-antisymmetric form, for every `q`.

* `not_isNoetherianRing`: if `w` pairs distinct letters only and `3 ≤ m`, the ring is not
  Noetherian. Put all letters but two to zero. Every monomial of every relation has a third letter,
  so every relation becomes `0 = 0`, and two letters without any relation remain.
* `le_of_isNoetherianRing`: hence a Noetherian ring of `j`-fold derivatives forces the degree
  `j + m` of the form to be at most `j + 2`.
* `degree_le_three`: the ring of critical points of a volume form of degree `k` is Noetherian only
  for `k ≤ 3`.
* `isNoetherianRing_of_letters`: if the relations contain each letter up to a unit, as they do for
  `k = 2` and `j = 1`, the ring is a quotient of the base ring.

The observation that two of the letters generate a free algebra when `m ≥ 3` is Berger and
Marconnet's, for the antisymmetrisers (arXiv:math/0310070, Remark 5.11). There is no division, no
field and no growth estimate here.
-/

set_option autoImplicit false

namespace MathlibExt.VolumeFormRing

open Finsupp

variable {R : Type*} [CommRing R] {ι : Type*}

/-- The monomial of a word. -/
noncomputable def mono (R : Type*) [CommRing R] {m : ℕ} (v : Fin m → ι) : FreeAlgebra R ι :=
  (List.ofFn fun i => FreeAlgebra.ι R (v i)).prod

/-- A form pairs distinct letters only: it vanishes on a word with a repeated letter. -/
def DistinctLetters {k : ℕ} (w : (Fin k → ι) → R) : Prop :=
  ∀ v, ¬ Function.Injective v → w v = 0

section Ring

variable [Fintype ι] {j m : ℕ}

/-- The derivative `∂_u w = Σ_v w (u v) x_v`. -/
noncomputable def relator (w : (Fin (j + m) → ι) → R) (u : Fin j → ι) : FreeAlgebra R ι :=
  ∑ v : Fin m → ι, w (Fin.append u v) • mono R v

/-- The relations `∂_u w = 0`. -/
inductive DerivRel (w : (Fin (j + m) → ι) → R) : FreeAlgebra R ι → FreeAlgebra R ι → Prop
  | mk (u : Fin j → ι) : DerivRel w (relator w u) 0

/-- The free algebra on the letters modulo the `j`-fold derivatives of `w`. -/
abbrev DerivRing (w : (Fin (j + m) → ι) → R) := RingQuot (DerivRel w)

/-- The class of a letter. -/
noncomputable def letter (w : (Fin (j + m) → ι) → R) (i : ι) : DerivRing w :=
  RingQuot.mkAlgHom R (DerivRel w) (FreeAlgebra.ι R i)

end Ring

/-! ### Two letters without a relation -/

section Rep

variable (R)

/-- The first letter moves a counter up. -/
noncomputable def up : Module.End R (ℕ →₀ R) := lmapDomain R R Nat.succ

/-- The second letter sends the state `N + 1` to `0` and all others to zero. -/
noncomputable def reset (N : ℕ) : Module.End R (ℕ →₀ R) := (lsingle 0).comp (lapply (N + 1))

theorem up_pow (a n : ℕ) : (up R ^ a) (single n 1) = single (n + a) 1 := by
  induction a with
  | zero => simp
  | succ a ih =>
    rw [pow_succ', Module.End.mul_apply, ih]
    simp [up, Finsupp.mapDomain_single, Nat.add_assoc]

variable [DecidableEq ι]

/-- Only the letters `a` and `b` act. -/
noncomputable def act (a b : ι) (N : ℕ) (i : ι) : Module.End R (ℕ →₀ R) :=
  if i = a then up R else if i = b then reset R N else 0

theorem lift_mono_eq_zero {a b : ι} {N m : ℕ} (hm : 3 ≤ m) {v : Fin m → ι}
    (hv : Function.Injective v) : FreeAlgebra.lift R (act R a b N) (mono R v) = 0 := by
  obtain ⟨i, ha, hb⟩ : ∃ i, v i ≠ a ∧ v i ≠ b := by
    by_contra h
    push Not at h
    have hs : Finset.univ.image v ⊆ {a, b} := by
      intro x hx
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hx
      by_cases e : v i = a
      · simp [e]
      · simp [h i e]
    have h1 := Finset.card_le_card hs
    rw [Finset.card_image_of_injective _ hv, Finset.card_univ, Fintype.card_fin] at h1
    have h2 : ({a, b} : Finset ι).card ≤ 2 := Finset.card_le_two
    omega
  rw [mono, map_list_prod]
  apply List.prod_eq_zero
  rw [List.mem_map]
  exact ⟨FreeAlgebra.ι R (v i), List.mem_ofFn.2 ⟨i, rfl⟩, by simp [act, ha, hb]⟩

end Rep

section Main

variable [Fintype ι] {j m : ℕ}

/-- **Three letters at a time leave two letters free.** If `w` pairs distinct letters only and its
`j`-fold derivatives have degree `m ≥ 3`, the ring they cut out on two or more letters is not
Noetherian, over every nonzero commutative ring. -/
theorem not_isNoetherianRing [DecidableEq ι] [Nontrivial R] [Nontrivial ι] {w : (Fin (j + m) → ι) → R}
    (hw : DistinctLetters w) (hm : 3 ≤ m) : ¬ IsNoetherianRing (DerivRing w) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne ι
  have rel : ∀ N, ∀ ⦃x y⦄, DerivRel w x y →
      FreeAlgebra.lift R (act R a b N) x = FreeAlgebra.lift R (act R a b N) y := by
    rintro N _ _ ⟨u⟩
    rw [map_zero, relator, map_sum]
    refine Finset.sum_eq_zero fun v _ => ?_
    by_cases hv : Function.Injective v
    · rw [map_smul, lift_mono_eq_zero R hm hv, smul_zero]
    · rw [hw, zero_smul, map_zero]
      intro h
      refine hv fun x y e => Fin.natAdd_injective m j (h ?_)
      simpa using e
  let ρ : ∀ _ : ℕ, DerivRing w →ₐ[R] Module.End R (ℕ →₀ R) := fun N =>
    RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (act R a b N), rel N⟩
  have ha : ∀ N, ρ N (letter w a) = up R := fun N => by
    simp [ρ, letter, act]
  have hb : ∀ N, ρ N (letter w b) = reset R N := fun N => by
    simp [ρ, letter, act, hab.symm]
  have key : ∀ N c, ρ N (letter w b * letter w a ^ c) (single 0 1) =
      reset R N (single c 1) := fun N c => by
    rw [map_mul, map_pow, ha, hb, Module.End.mul_apply, up_pow, Nat.zero_add]
  refine CupAlgebra.not_isNoetherianRing_of_reps (R := R) (M := ℕ →₀ R) (letter w a) (letter w b)
    (fun N => (ρ N).toRingHom) (fun _ => single 0 1) ?_ ?_
  · intro N c hc
    refine (key N c).trans ?_
    simp [reset, show c ≠ N + 1 by omega]
  · intro N h
    have := (key N (N + 1)).symm.trans h
    simp [reset] at this

/-- **A Noetherian ring of `j`-fold derivatives bounds the degree by `j + 2`.** Each further degree
needs one more derivative. -/
theorem le_of_isNoetherianRing [DecidableEq ι] [Nontrivial R] [Nontrivial ι] {w : (Fin (j + m) → ι) → R}
    (hw : DistinctLetters w) (h : IsNoetherianRing (DerivRing w)) : j + m ≤ j + 2 := by
  by_contra hc
  exact not_isNoetherianRing hw (by omega) h

/-- **The critical points of a volume form stop at degree three.** For a volume form of degree
`1 + m`, the ring cut out by its first derivatives is Noetherian only if the degree is at most
three. -/
theorem degree_le_three [DecidableEq ι] [Nontrivial R] [Nontrivial ι] {w : (Fin (1 + m) → ι) → R}
    (hw : DistinctLetters w) (h : IsNoetherianRing (DerivRing w)) : 1 + m ≤ 3 :=
  le_of_isNoetherianRing hw h

/-- If every letter occurs among the relations up to a unit, the ring is a quotient of `R`. -/
theorem isNoetherianRing_of_letters [IsNoetherianRing R] {w : (Fin (j + m) → ι) → R}
    (h : ∀ i, ∃ u : Fin j → ι, ∃ c : Rˣ, relator w u = (c : R) • FreeAlgebra.ι R i) :
    IsNoetherianRing (DerivRing w) := by
  have z : ∀ i, RingQuot.mkAlgHom R (DerivRel w) (FreeAlgebra.ι R i) = 0 := fun i => by
    obtain ⟨u, c, e⟩ := h i
    have r := RingQuot.mkAlgHom_rel R (DerivRel.mk (w := w) u)
    rw [e, map_smul, map_zero] at r
    have := congrArg (fun x => ((c⁻¹ : Rˣ) : R) • x) r
    simpa [smul_smul] using this
  have s : Function.Surjective (algebraMap R (DerivRing w)) := by
    intro x
    obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective R (DerivRel w) x
    induction y using FreeAlgebra.induction with
    | grade0 r => exact ⟨r, by simp⟩
    | grade1 i => exact ⟨0, by rw [z, map_zero]⟩
    | mul a b ha hb =>
      obtain ⟨r, hr⟩ := ha; obtain ⟨t, ht⟩ := hb
      exact ⟨r * t, by rw [map_mul, map_mul, hr, ht]⟩
    | add a b ha hb =>
      obtain ⟨r, hr⟩ := ha; obtain ⟨t, ht⟩ := hb
      exact ⟨r + t, by rw [map_add, map_add, hr, ht]⟩
  exact isNoetherianRing_of_surjective R _ (algebraMap R (DerivRing w)) s

end Main

/-! ### General forms: the growth count

A form that does not pair distinct letters only is handled by counting. With `n` letters and at most
`n` relations of degree `d + 1`, the ranks satisfy `n a(t+d) ≤ a(t+d+1) + n a(t)` (Golod and
Shafarevich). -/

/-- **From three letters on, at most as many relations as letters, of degree at least three, leave
exponential growth.** -/
theorem two_pow_le {n d : ℕ} {a : ℕ → ℕ} (hn : 3 ≤ n) (hd : 2 ≤ d) (h0 : a 0 = 1)
    (low : ∀ t, t < d → n * a t ≤ a (t + 1))
    (high : ∀ t, n * a (t + d) ≤ a (t + d + 1) + n * a t) (t : ℕ) : 2 ^ t ≤ a t := by
  have dbl : ∀ t, 2 * a t ≤ a (t + 1) := by
    intro t
    induction t using Nat.strong_induction_on with
    | _ t ih =>
      rcases lt_or_ge t d with h | h
      · exact (Nat.mul_le_mul_right _ (by omega)).trans (low t h)
      · obtain ⟨s, rfl⟩ := Nat.exists_eq_add_of_le' h
        have grow : ∀ e, e ≤ d → 2 ^ e * a s ≤ a (s + e) := by
          intro e
          induction e with
          | zero => simp
          | succ e ihe =>
            intro he
            have h1 := ihe (by omega)
            have h2 := ih (s + e) (by omega)
            calc 2 ^ (e + 1) * a s = 2 * (2 ^ e * a s) := by ring
              _ ≤ 2 * a (s + e) := by omega
              _ ≤ a (s + (e + 1)) := h2
        have g := grow d le_rfl
        have four : 4 ≤ 2 ^ d := by
          calc 4 = 2 ^ 2 := rfl
            _ ≤ 2 ^ d := Nat.pow_le_pow_right (by norm_num) hd
        have g' : 4 * a s ≤ a (s + d) := (Nat.mul_le_mul_right _ four).trans g
        have hi := high s
        nlinarith
  induction t with
  | zero => simp [h0]
  | succ t ih => calc 2 ^ (t + 1) = 2 * 2 ^ t := by ring
      _ ≤ 2 * a t := by omega
      _ ≤ a (t + 1) := dbl t

end MathlibExt.VolumeFormRing
