import QOU.MathlibExt.Bombieri.Vanishing

/-!
# Bombieri's bound

Let `F` be a function field over a finite field `k` with `Q = q₀ ^ 2` elements, of genus `g`
with `(g + 1) ^ 2 < q₀`, and `P₀` a place of degree one. Then `F` has at most
`Q + (2 g + 1) q₀` places of degree one. The proof (Bombieri, after Stepanov) builds
`f = Σ uⱼ ^ q₀ yⱼ ^ Q`, with poles only at `P₀`, from a relation `Σ uⱼ ^ q₀ yⱼ = 0`; `f` is a
`q₀`-th power that vanishes at every other place of degree one, and `deg (f) = 0` bounds their
number.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

variable {k : Type*} [Field k] [Fintype k]
variable {F : Type*} [Field F] [Algebra k F]
variable {R₁ : Type*} [CommRing R₁] [IsDedekindDomain R₁] [Algebra R₁ F] [IsFractionRing R₁ F]
  [Algebra k R₁] [IsScalarTower k R₁ F]
variable {R₂ : Type*} [CommRing R₂] [IsDedekindDomain R₂] [Algebra R₂ F] [IsFractionRing R₂ F]
  [Algebra k R₂] [IsScalarTower k R₂ F]
variable [∀ v : HeightOneSpectrum R₁, FiniteDimensional k (R₁ ⧸ v.asIdeal)]
  [∀ v : HeightOneSpectrum R₂, FiniteDimensional k (R₂ ⧸ v.asIdeal)]

/-- The `q₀`-th power map, when it is additive. -/
def powHom (q₀ : ℕ) (hq₀ : q₀ ≠ 0) (hfrob : ∀ a b : F, (a + b) ^ q₀ = a ^ q₀ + b ^ q₀) :
    F →+* F where
  toFun x := x ^ q₀
  map_one' := one_pow _
  map_mul' x y := mul_pow x y q₀
  map_zero' := zero_pow hq₀
  map_add' := hfrob

theorem deg_pt (P : HeightOneSpectrum R₁) (hP : primeDeg k P = 1) (j : ℤ) :
    deg k (pt R₂ P j) = j := by
  rw [deg_single₁', hP]; simp

theorem bomb_arith (g q₀ : ℕ) {a b J r K : ℤ} (hq : (g + 1) ^ 2 < q₀) (ha : (q₀ : ℤ) - g ≤ a)
    (hb : (q₀ : ℤ) + g + 1 ≤ b) (hJa : a ≤ J) (hr : r ≤ q₀ * (q₀ - 1) + q₀ + 2 * g + (1 - g))
    (hrn : r + K = J * b) : 0 < K := by
  have hq' : ((g : ℤ) + 1) ^ 2 < q₀ := by exact_mod_cast hq
  have hg0 : (0 : ℤ) ≤ g := by positivity
  have hqg : (0 : ℤ) ≤ q₀ - g := by nlinarith
  have hb0 : (0 : ℤ) ≤ b := by linarith
  have h1 : a * b ≤ J * b := mul_le_mul_of_nonneg_right hJa hb0
  have h2 : ((q₀ : ℤ) - g) * (q₀ + g + 1) ≤ a * b := mul_le_mul ha hb (by linarith) (by linarith)
  nlinarith

theorem hqm_aux (q₀ : ℕ) (h : 1 ≤ q₀) : q₀ * (q₀ - 1) < q₀ ^ 2 := by
  rw [sq]; exact Nat.mul_lt_mul_of_pos_left (by omega) (by omega)

theorem bomb_final (g q₀ s : ℕ) (hq₀ : 1 ≤ q₀)
    (key : (q₀ : ℤ) * s ≤ q₀ * (q₀ - 1 + q₀ * (q₀ + 2 * g))) :
    s + 1 ≤ q₀ ^ 2 + (2 * g + 1) * q₀ := by
  have hq₀pos : (0 : ℤ) < q₀ := by exact_mod_cast hq₀
  have := le_of_mul_le_mul_left key hq₀pos
  zify
  nlinarith

/-- The linear-algebra step: a nontrivial relation `Σ uⱼ ^ q₀ yⱼ = 0`. -/
theorem exists_relation (g : ℕ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F (1 - g) D)
    (hL0 : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1}) (P₀ : HeightOneSpectrum R₁)
    (hP₀ : primeDeg k P₀ = 1) (q₀ : ℕ) (hq₀ : (g + 1) ^ 2 < q₀) :
    ∃ (J : Finset ℕ) (u y : ℕ → F), (∀ j ∈ J, j ≤ q₀ - 1) ∧
      (∀ j ∈ J, u j ≠ 0 ∧ ord F P₀ (u j) = -j) ∧ (∀ j ∈ J, u j ∈ L k F (pt R₂ P₀ (q₀ - 1 : ℕ))) ∧
      (∀ j ∈ J, y j ∈ L k F (pt R₂ P₀ (q₀ + 2 * g : ℕ))) ∧ (∃ j ∈ J, y j ≠ 0) ∧
      ∑ j ∈ J, u j ^ q₀ * y j = 0 := by
  have hq₀1 : 1 ≤ q₀ := by nlinarith
  set m := q₀ - 1 with hm
  set n := q₀ + 2 * g with hn
  set N := q₀ * m + n with hN
  have hmZ : (m : ℤ) = q₀ - 1 := by omega
  obtain ⟨J, hJ, hJcard⟩ := exists_jumps (1 - (g : ℤ)) hχ hL0 P₀ hP₀ m
  have hJmem : ∀ j ∈ J, ∃ x ∈ L k F (pt R₂ P₀ j), x ∉ L k F (pt R₂ P₀ ((j : ℤ) - 1)) :=
    fun j hj => (hJ j hj).2
  choose! u hu1 hu2 using hJmem
  have hJm : ∀ j ∈ J, j ≤ m := fun j hj => (hJ j hj).1
  have hord : ∀ j ∈ J, u j ≠ 0 ∧ ord F P₀ (u j) = -j := fun j hj =>
    ord_of_jump P₀ j (hu1 j hj) (hu2 j hj)
  have huL : ∀ j ∈ J, u j ∈ L k F (pt R₂ P₀ m) := fun j hj =>
    L_mono (pt_mono P₀ (by exact_mod_cast hJm j hj)) (hu1 j hj)
  obtain ⟨_, _, en⟩ := hχ (pt R₂ P₀ n)
  obtain ⟨_, _, em⟩ := hχ (pt R₂ P₀ m)
  obtain ⟨_, _, eN⟩ := hχ (pt R₂ P₀ N)
  let Ψs : (J → L k F (pt R₂ P₀ n)) →ₗ[k] F :=
    ∑ j : J, (LinearMap.mulLeft k (u j ^ q₀)) ∘ₗ (L k F (pt R₂ P₀ n)).subtype ∘ₗ
      LinearMap.proj j
  have hΨs : ∀ y, Ψs y = ∑ j : J, u j ^ q₀ * (y j : F) := by
    intro y; simp [Ψs]
  have hrange : LinearMap.range Ψs ≤ L k F (pt R₂ P₀ N) := by
    rintro _ ⟨y, rfl⟩
    rw [hΨs]
    refine Submodule.sum_mem _ fun j _ => ?_
    have h1 := mul_mem_L (pow_mem_L (huL j j.2) q₀) (y j).2
    refine L_mono (le_of_eq ?_) h1
    rw [nsmul_pt, pt_add, show (N : ℤ) = q₀ * m + n by rw [hN]; push_cast; ring]
  have hdimV : Module.finrank k (J → L k F (pt R₂ P₀ n)) =
      J.card * Module.finrank k (L k F (pt R₂ P₀ n)) := by
    rw [Module.finrank_pi_fintype]; simp
  have hrn := LinearMap.finrank_range_add_finrank_ker Ψs
  have hr := Submodule.finrank_mono hrange
  have hlN := finrank_L_eq_of_deg (1 - (g : ℤ)) hχ hL0 P₀ (D := pt R₂ P₀ N) (by
    rw [deg_pt P₀ hP₀, hN, hn]; push_cast; rw [hmZ]; nlinarith)
  rw [deg_pt P₀ hP₀] at hlN en em
  have hh1 := Int.natCast_nonneg (Module.finrank k (H1 k F (pt R₂ P₀ n)))
  have hh2 := Int.natCast_nonneg (Module.finrank k (H1 k F (pt R₂ P₀ m)))
  have hker : 0 < Module.finrank k (LinearMap.ker Ψs) := by
    have ha : (q₀ : ℤ) - g ≤ Module.finrank k (L k F (pt R₂ P₀ m)) := by linarith
    have hb : (q₀ : ℤ) + g + 1 ≤ Module.finrank k (L k F (pt R₂ P₀ n)) := by
      have hnZ : (n : ℤ) = q₀ + 2 * g := by rw [hn]; push_cast; ring
      linarith
    have hNZ : (N : ℤ) = q₀ * (q₀ - 1) + q₀ + 2 * g := by
      rw [hN, hn]; push_cast; rw [hmZ]; ring
    have hrZ : (Module.finrank k (LinearMap.range Ψs) : ℤ) ≤
        Module.finrank k (L k F (pt R₂ P₀ N)) := by exact_mod_cast hr
    have hrnZ : (Module.finrank k (LinearMap.range Ψs) : ℤ) +
        Module.finrank k (LinearMap.ker Ψs) =
          J.card * Module.finrank k (L k F (pt R₂ P₀ n)) := by
      have : Module.finrank k (LinearMap.range Ψs) + Module.finrank k (LinearMap.ker Ψs) =
          J.card * Module.finrank k (L k F (pt R₂ P₀ n)) := by rw [← hdimV]; exact hrn
      exact_mod_cast this
    have := bomb_arith g q₀ hq₀ ha hb (by exact_mod_cast hJcard) (hrZ.trans (by rw [hlN, hNZ]))
      hrnZ
    exact_mod_cast this
  obtain ⟨y, hy, hy0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
    (Submodule.one_le_finrank_iff.1 hker)
  have hΨy : ∑ j : J, u j ^ q₀ * (y j : F) = 0 := by rw [← hΨs]; exact LinearMap.mem_ker.1 hy
  obtain ⟨j₀, hj₀⟩ := Function.ne_iff.1 hy0
  have hj₀' : (y j₀ : F) ≠ 0 := fun h => hj₀ (Subtype.ext h)
  let y' : ℕ → F := fun j => if h : j ∈ J then (y ⟨j, h⟩ : F) else 0
  have hy' : ∀ j : J, y' j = y j := fun j => by simp [y']
  refine ⟨J, u, y', hJm, hord, huL, fun j hj => ?_, ⟨j₀, j₀.2, by rw [hy']; exact hj₀'⟩, ?_⟩
  · rw [hy' ⟨j, hj⟩]; exact (y ⟨j, hj⟩).2
  · rw [← Finset.sum_coe_sort J]
    simp_rw [hy']
    exact hΨy

theorem le_of_one_le_mul {q₀ : ℕ} {x : ℤ} (h1 : 1 ≤ q₀) (h : 1 ≤ (q₀ : ℤ) * x) :
    (q₀ : ℤ) ≤ q₀ * x := by
  have hq : (1 : ℤ) ≤ q₀ := by exact_mod_cast h1
  have hx : 1 ≤ x := by
    by_contra hx
    push_neg at hx
    have : (q₀ : ℤ) * x ≤ q₀ * 0 := mul_le_mul_of_nonneg_left (by omega) (by omega)
    linarith
  nlinarith

/-- The auxiliary function: nonzero, poles only at `P₀`, zeros of order `≥ q₀` at the other
places of degree one. -/
theorem aux_function (g : ℕ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F (1 - g) D)
    (P₀ : HeightOneSpectrum R₁) (q₀ : ℕ) (hq₀1 : 1 ≤ q₀) (hQ : Fintype.card k = q₀ ^ 2)
    (hfrob : ∀ a b : F, (a + b) ^ q₀ = a ^ q₀ + b ^ q₀)
    (J : Finset ℕ) (u y : ℕ → F) (hJm : ∀ j ∈ J, j ≤ q₀ - 1)
    (hord : ∀ j ∈ J, u j ≠ 0 ∧ ord F P₀ (u j) = -j)
    (huL : ∀ j ∈ J, u j ∈ L k F (pt R₂ P₀ (q₀ - 1 : ℕ)))
    (hyL : ∀ j ∈ J, y j ∈ L k F (pt R₂ P₀ (q₀ + 2 * g : ℕ))) (hy0 : ∃ j ∈ J, y j ≠ 0)
    (hrel : ∑ j ∈ J, u j ^ q₀ * y j = 0)
    (S₁ : Finset (HeightOneSpectrum R₁)) (S₂ : Finset (HeightOneSpectrum R₂))
    (hS₁ : ∀ v ∈ S₁, primeDeg k v = 1) (hS₂ : ∀ v ∈ S₂, primeDeg k v = 1) (hP : P₀ ∉ S₁) :
    ∃ f : F, f ≠ 0 ∧ f ∈ L k F (pt R₂ P₀ ((q₀ * (q₀ - 1) + q₀ ^ 2 * (q₀ + 2 * g) : ℕ))) ∧
      (∀ v ∈ S₁, (q₀ : ℤ) ≤ ord F v f) ∧ (∀ w ∈ S₂, (q₀ : ℤ) ≤ ord F w f) := by
  set Q := q₀ ^ 2 with hQdef
  have hQ1 : 1 ≤ Q := by rw [hQdef]; exact Nat.one_le_pow _ _ hq₀1
  set f := ∑ j ∈ J, u j ^ q₀ * y j ^ Q with hfdef
  have hf0 : f ≠ 0 :=
    frobSum_ne_zero P₀ hq₀1 (hqm_aux q₀ hq₀1) J hJm u hord y hy0
  have hfh : f = (∑ j ∈ J, u j * y j ^ q₀) ^ q₀ := by
    have := map_sum (powHom q₀ (by omega) hfrob) (fun j => u j * y j ^ q₀) J
    simp only [powHom, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk] at this
    rw [this, hfdef]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [mul_pow, ← pow_mul, hQdef, sq]
  have hfs : f = ∑ j ∈ J, u j ^ q₀ * (y j ^ Q - y j) := by
    simp only [mul_sub, Finset.sum_sub_distrib, hrel, sub_zero, hfdef]
  refine ⟨f, hf0, ?_, ?_, ?_⟩
  · refine Submodule.sum_mem _ fun j hj => ?_
    have h1 := mul_mem_L (pow_mem_L (huL j hj) q₀) (pow_mem_L (hyL j hj) Q)
    refine L_mono (le_of_eq ?_) h1
    rw [nsmul_pt, nsmul_pt, pt_add]; push_cast; ring_nf
  · intro v hv
    have hvP : v ≠ P₀ := fun h => hP (h ▸ hv)
    have h1 : 1 ≤ ord F v f := by
      rw [hfs] at hf0 ⊢
      refine one_le_ord_frobSum hQ1 v (fun z => by rw [← hQ]; exact residue_pow_card v (hS₁ v hv) z)
        (A := q₀ • Finsupp.single P₀ ((q₀ - 1 : ℕ) : ℤ))
        (B := Finsupp.single P₀ ((q₀ + 2 * g : ℕ) : ℤ)) ?_ ?_ ?_ J _ y ?_ ?_ hf0
      · intro w
        by_cases hw : w = P₀
        · subst hw; simp; positivity
        · simp [Finsupp.single_eq_of_ne' (Ne.symm hw)]
      · simp [Finsupp.single_eq_of_ne' (Ne.symm hvP)]
      · simp [Finsupp.single_eq_of_ne' (Ne.symm hvP)]
      · intro j hj; exact (pow_mem_L (huL j hj) q₀).1
      · intro j hj; exact (hyL j hj).1
    rw [hfh, ord_pow] at h1 ⊢
    exact le_of_one_le_mul hq₀1 h1
  · intro w hw
    have h1 : 1 ≤ ord F w f := by
      rw [hfs] at hf0 ⊢
      refine one_le_ord_frobSum hQ1 w (fun z => by rw [← hQ]; exact residue_pow_card w (hS₂ w hw) z)
        (A := 0) (B := 0) le_rfl rfl rfl J _ y ?_ ?_ hf0
      · intro j hj; simpa using (pow_mem_L (huL j hj) q₀).2
      · intro j hj; exact (hyL j hj).2
    rw [hfh, ord_pow] at h1 ⊢
    exact le_of_one_le_mul hq₀1 h1

/-- Counting zeros against poles. -/
theorem count_zeros [DecidableEq (HeightOneSpectrum R₁)] [DecidableEq (HeightOneSpectrum R₂)]
    (g : ℕ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F (1 - g) D)
    (P₀ : HeightOneSpectrum R₁) (hP₀ : primeDeg k P₀ = 1) (a : ℤ) (M : ℕ)
    (S₁ : Finset (HeightOneSpectrum R₁)) (S₂ : Finset (HeightOneSpectrum R₂))
    (hS₁ : ∀ v ∈ S₁, primeDeg k v = 1) (hS₂ : ∀ v ∈ S₂, primeDeg k v = 1) (hP : P₀ ∉ S₁)
    {f : F} (hf0 : f ≠ 0) (hfL : f ∈ L k F (pt R₂ P₀ M))
    (hz1 : ∀ v ∈ S₁, a ≤ ord F v f) (hz2 : ∀ w ∈ S₂, a ≤ ord F w f) :
    a * (S₁.card + S₂.card) ≤ M := by
  obtain ⟨hpole1, hpoleP⟩ := (mem_U₁_pt_iff P₀ M hf0).1 hfL.1
  have hpole2 : ∀ w : HeightOneSpectrum R₂, 0 ≤ ord F w f := by
    intro w
    have := (mem_chartIdeal_iff_ord (R := R₂) (E := 0) hf0).1 hfL.2 w
    simpa using this
  have hdeg := deg_pdiv_of (1 - (g : ℤ)) hf0 0 (hχ 0) (hχ _)
  have hE1 : ∀ v, (pdiv R₁ R₂ f).1 v = -ord F v f := fun v => divOf_apply _ v
  have hE2 : ∀ w, (pdiv R₁ R₂ f).2 w = -ord F w f := fun w => divOf_apply _ w
  have b1 := chart_sum_le' (k := k) (pdiv R₁ R₂ f).1 S₁ a M P₀ hP hP₀
    (by rw [hE1]; linarith)
    (fun v hv => ⟨by rw [hE1]; linarith [hz1 v hv], hS₁ v hv⟩)
    (fun v _ hvP => by rw [hE1]; linarith [hpole1 v hvP])
  have b2 := chart_sum_le (k := k) (pdiv R₁ R₂ f).2 S₂ a
    (fun w hw => ⟨by rw [hE2]; linarith [hz2 w hw], hS₂ w hw⟩)
    (fun w _ => by rw [hE2]; linarith [hpole2 w])
  unfold deg at hdeg
  linarith

/-- **Bombieri's bound.** -/
theorem bombieri [DecidableEq (HeightOneSpectrum R₁)] [DecidableEq (HeightOneSpectrum R₂)]
    (g : ℕ) (hχ : ∀ D : Divisor R₁ R₂, EulerChar k F (1 - g) D)
    (hL0 : L k F (0 : Divisor R₁ R₂) = Submodule.span k {1}) (P₀ : HeightOneSpectrum R₁)
    (hP₀ : primeDeg k P₀ = 1) (q₀ : ℕ) (hQ : Fintype.card k = q₀ ^ 2)
    (hq₀ : (g + 1) ^ 2 < q₀) (hfrob : ∀ a b : F, (a + b) ^ q₀ = a ^ q₀ + b ^ q₀)
    (S₁ : Finset (HeightOneSpectrum R₁)) (S₂ : Finset (HeightOneSpectrum R₂))
    (hS₁ : ∀ v ∈ S₁, primeDeg k v = 1) (hS₂ : ∀ v ∈ S₂, primeDeg k v = 1) (hP : P₀ ∉ S₁) :
    S₁.card + S₂.card + 1 ≤ q₀ ^ 2 + (2 * g + 1) * q₀ := by
  have hq₀1 : 1 ≤ q₀ := by nlinarith
  obtain ⟨J, u, y, hJm, hord, huL, hyL, hy0, hrel⟩ :=
    exists_relation g hχ hL0 P₀ hP₀ q₀ hq₀
  obtain ⟨f, hf0, hfL, hz1, hz2⟩ := aux_function g hχ P₀ q₀ hq₀1 hQ hfrob J u y hJm hord huL hyL
    hy0 hrel S₁ S₂ hS₁ hS₂ hP
  have key := count_zeros g hχ P₀ hP₀ q₀ _ S₁ S₂ hS₁ hS₂ hP hf0 hfL hz1 hz2
  refine bomb_final g q₀ _ hq₀1 ?_
  have hmZ : ((q₀ - 1 : ℕ) : ℤ) = q₀ - 1 := by omega
  push_cast [hmZ] at key ⊢
  linarith

end RiemannRoch
