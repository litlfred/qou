import HeckeTemperleyLieb.HeckeGroebnerShirshovNormalWords
import Mathlib.Algebra.Polynomial.Laurent

/-!
# The nuclear normal form contains every generator, for at most one proton

Restated part 1 of `conj:optimal-normal-form-valley-coefficients`. The build multiplies one crossing
factor per pair of nucleons `i < j`, on the generator `σ_i`: `σ - κ h` with `h = q - q⁻¹` and
`κ = 0, 1/2, 1` for two protons, a mixed pair and two neutrons (`nucleus`).

Over `ℚ[q, q⁻¹]` the normal form contains the empty word and every generator when there is no proton
(`neutrons_support`), and when there is one proton and an odd number of neutrons
(`one_proton_support`). At one proton and two neutrons the first generator is missing
(`NucleusTriton.triton_repr_first`), so the parity hypothesis cannot be dropped.

Method: rescale `σ = q S`, so that `S² = (1 - u) S + u` with `u = q⁻²`, and set `u = 0`. There
`S² = S`, and sending one generator to `1` and the others to `0` is a character. Two such characters
read off the coefficient of a generator (`degenerate_coeffs`). A coefficient that is not zero at `u = 0` is
not zero over `ℚ[q, q⁻¹]`.

Not covered: two or more protons, one proton and an even number of neutrons, and the claim that the
support is prefix-closed.
-/

set_option autoImplicit false

namespace QOU.Molecular.NucleusSupport

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeGS

/-- Induction along the normal-word basis. -/
theorem normal_induction {K : Type*} [CommRing K] {a b : K} {m : ℕ} {P : Hecke K a b m → Prop}
    (zero : P 0) (add : ∀ x y, P x → P y → P (x + y)) (smul : ∀ (c : K) x, P x → P (c • x))
    (basis : ∀ w, P (gsBasis a b m w)) (x : Hecke K a b m) : P x := by
  have hx := (gsBasis a b m).mem_span x
  induction hx using Submodule.span_induction with
  | mem x h => obtain ⟨w, rfl⟩ := h; exact basis w
  | zero => exact zero
  | add x y _ _ hx hy => exact add x y hx hy
  | smul c x _ hx => exact smul c x hx

/-! ## Change of scalars with a rescaling of the generators -/

section Transfer

variable {K K' : Type*} [CommRing K] [CommRing K'] (φ : K →+* K') {a b : K} {a' b' : K'} (r : K')

/-- The ring map `σ_i ↦ r σ_i` over `φ`. -/
theorem exists_transfer (h1 : φ (a - b) = r * (a' - b')) (h2 : φ (a * b) = r ^ 2 * (a' * b'))
    (m : ℕ) : ∃ T : Hecke K a b m →+* Hecke K' a' b' m,
      (∀ i, T (σ K a b m i) = r • σ K' a' b' m i) ∧ ∀ (c : K) x, T (c • x) = φ c • T x := by
  let _ : Algebra K (Hecke K' a' b' m) := Algebra.compHom _ φ
  have hsm : ∀ (c : K) (x : Hecke K' a' b' m), c • x = φ c • x := fun _ _ => rfl
  refine ⟨(Hecke.lift K a b m (fun i => r • σ K' a' b' m i) ?_ ?_ ?_).toRingHom, ?_, ?_⟩
  · intro i
    rw [hsm, hsm, h1, h2, smul_mul_smul_comm, σ_quadratic]
    simp only [smul_add, smul_smul]
    congr 2 <;> ring
  · intro i hi
    simp only [smul_mul_smul_comm, σ_braid K' a' b' m i hi]
  · intro i j hij
    simp only [smul_mul_smul_comm, σ_commute K' a' b' m i j hij]
  · intro i; exact Hecke.lift_σ K a b m _ _ _ _ i
  · intro c x
    exact (map_smul (Hecke.lift K a b m _ _ _ _) c x).trans (hsm _ _)

theorem repr_transfer {m : ℕ} (T : Hecke K a b m →+* Hecke K' a' b' m)
    (hT : ∀ i, T (σ K a b m i) = r • σ K' a' b' m i) (hs : ∀ (c : K) x, T (c • x) = φ c • T x)
    (x : Hecke K a b m) (w : NormalWord m) :
    (gsBasis a' b' m).repr (T x) w = r ^ w.1.length * φ ((gsBasis a b m).repr x w) := by
  have hw : ∀ l : List (Fin m), T (wordElt a b l) = r ^ l.length • wordElt a' b' l := by
    intro l
    induction l with
    | nil => simp [wordElt]
    | cons i l ih =>
        have e : ∀ (k k1 : K'), wordElt a' b' (i :: l) = σ K' a' b' m i * wordElt a' b' l :=
          fun _ _ => by simp [wordElt]
        rw [show wordElt a b (i :: l) = σ K a b m i * wordElt a b l by simp [wordElt], map_mul, hT,
          ih, smul_mul_smul_comm, e 0 0, List.length_cons, pow_succ']
  induction x using normal_induction with
  | zero => simp
  | add x y hx hy => simp only [map_add, Finsupp.add_apply, hx, hy, mul_add]
  | smul c x hx => simp only [hs, map_smul, Finsupp.smul_apply, smul_eq_mul, map_mul, hx]; ring
  | basis v =>
      rw [gsBasis_apply, hw, ← gsBasis_apply, map_smul, ← gsBasis_apply, Module.Basis.repr_self,
        Module.Basis.repr_self, Finsupp.smul_apply]
      by_cases h : v = w
      · subst h; simp
      · simp [Finsupp.single_eq_of_ne (Ne.symm h)]

end Transfer

/-! ## The build -/

section Build

variable {K : Type*} [CommRing K] [Algebra ℚ K] (q qi : K)

/-- The product of the crossing factors `σ_i - κ (q - qi)` along a list of pairs `(i, κ)`. -/
noncomputable def build {m : ℕ} (l : List (Fin m × ℚ)) : Hecke K q qi m :=
  (l.map fun p => σ K q qi m p.1 - (algebraMap ℚ K p.2 * (q - qi)) • 1).prod

/-- The constant of the pair `i < j`, protons first: `0` for two protons, `1` for two neutrons and
`1/2` for a mixed pair. -/
def kappa (Z i j : ℕ) : ℚ := if j < Z then 0 else if Z ≤ i then 1 else 1 / 2

/-- The crossings of `m + 1` nucleons, added one at a time, the first `Z` of them protons. -/
def pairs (Z m : ℕ) : List (Fin m × ℚ) :=
  (List.finRange (m + 1)).flatMap fun j : Fin (m + 1) =>
    ((List.finRange m).filter fun i : Fin m => i.val < j.val).map fun i => (i, kappa Z i.val j.val)

/-- The nucleus with `Z` protons and `m + 1 - Z` neutrons. -/
noncomputable def nucleus (Z m : ℕ) : Hecke K q qi m := build q qi (pairs Z m)

end Build

/-- The one-letter normal word. -/
def letter {m : ℕ} (i : Fin m) : NormalWord m := ⟨[i], isNormal_of_isChain (by simp)⟩

/-- The empty normal word. -/
def emptyWord (m : ℕ) : NormalWord m := ⟨[], isNormal_of_isChain (by simp)⟩

/-! ## Characters at `σ² = σ` -/

section Zero

variable {m : ℕ}

/-- For `σ² = σ`: the character that sends the generators in `S` to `1` and the others to `0`, for
`S` empty or a single generator. -/
theorem exists_char (s : Fin m → ℚ) (h01 : ∀ i, s i = 0 ∨ s i = 1)
    (h1 : ∀ i j, s i ≠ 0 → s j ≠ 0 → i = j) :
    ∃ χ : Hecke ℚ (1 : ℚ) 0 m →ₐ[ℚ] ℚ, ∀ i, χ (σ ℚ 1 0 m i) = s i := by
  refine ⟨Hecke.lift ℚ 1 0 m s ?_ ?_ ?_, fun i => Hecke.lift_σ ℚ 1 0 m _ _ _ _ i⟩
  · intro i; rcases h01 i with h | h <;> simp [h]
  · intro i hi
    have : s i = 0 ∨ s ⟨i + 1, hi⟩ = 0 := by
      by_contra hc
      push Not at hc
      have := congrArg Fin.val (h1 _ _ hc.1 hc.2)
      simp at this
    rcases this with h | h <;> simp [h]
  · intro i j _; exact mul_comm _ _

/-- A character reads the coefficients of the empty word and of its one generator. -/
theorem char_eq (χ : Hecke ℚ (1 : ℚ) 0 m →ₐ[ℚ] ℚ) (s : Fin m → ℚ) (hχ : ∀ i, χ (σ ℚ 1 0 m i) = s i)
    (i : Fin m) (hs : ∀ j, j ≠ i → s j = 0) (x : Hecke ℚ (1 : ℚ) 0 m) :
    χ x = (gsBasis 1 0 m).repr x (emptyWord m) + s i * (gsBasis 1 0 m).repr x (letter i) := by
  induction x using normal_induction with
  | zero => simp
  | add x y hx hy => simp only [map_add, Finsupp.add_apply, hx, hy]; ring
  | smul c x hx => simp only [map_smul, Finsupp.smul_apply, smul_eq_mul, hx]; ring
  | basis v =>
      rw [Module.Basis.repr_self, gsBasis_apply, wordElt, map_list_prod, List.map_map]
      have key : ∀ w : NormalWord m, w.1 ≠ v.1 → (Finsupp.single v (1 : ℚ)) w = 0 :=
        fun w h => Finsupp.single_eq_of_ne fun e => h (congrArg Subtype.val e)
      by_cases h0 : v = emptyWord m
      · subst h0
        rw [key (letter i) (by simp [letter, emptyWord]), Finsupp.single_eq_same]
        simp [emptyWord]
      by_cases h1 : v = letter i
      · subst h1
        rw [key (emptyWord m) (by simp [letter, emptyWord]), Finsupp.single_eq_same]
        simp [letter, hχ]
      have h0' : v.1 ≠ [] := fun h => h0 (Subtype.ext h)
      have h1' : v.1 ≠ [i] := fun h => h1 (Subtype.ext h)
      rw [key (emptyWord m) h0'.symm, key (letter i) h1'.symm]
      -- some letter is not `i`, since `σ_i σ_i` is not normal
      have : ∃ j ∈ v.1, j ≠ i := by
        by_contra hc
        push Not at hc
        have hl : IsNormalWord v.1 := v.2
        revert hl hc h0' h1'
        rcases v.1 with _ | ⟨x, _ | ⟨y, l⟩⟩
        · intro h; exact absurd rfl h
        · intro _ h hc; exact absurd (by rw [hc x (by simp)]) h
        · intro _ _ hc hl
          have hx := hc x (by simp)
          have hy := hc y (by simp)
          subst hx; subst hy
          exact hl [y.val, y.val] ⟨[], l.map Fin.val, by simp⟩ (.inl ⟨y.val, rfl⟩)
      obtain ⟨j, hj, hne⟩ := this
      rw [List.prod_eq_zero (List.mem_map.2 ⟨j, hj, by simp [hχ, hs j hne]⟩)]
      simp

end Zero

/-! ## The support -/

theorem mem_pairs {Z m : ℕ} {p : Fin m × ℚ} :
    p ∈ pairs Z m ↔ ∃ j : Fin (m + 1), p.1.val < j.val ∧ p.2 = kappa Z p.1 j := by
  obtain ⟨i, c⟩ := p
  simp only [pairs, List.mem_flatMap, List.mem_finRange, true_and, List.mem_map, List.mem_filter,
    decide_eq_true_eq, Prod.mk.injEq]
  constructor
  · rintro ⟨j, k, hk, rfl, rfl⟩; exact ⟨j, hk, rfl⟩
  · rintro ⟨j, hj, rfl⟩; exact ⟨j, i, hj, rfl, rfl⟩

/-- Coefficients at `σ² = σ` that are not zero stay so over `ℚ[q, q⁻¹]`. -/
theorem repr_ne_zero_of_degenerate {m : ℕ} (l : List (Fin m × ℚ)) (w : NormalWord m)
    (h : (gsBasis (1 : ℚ) 0 m).repr (build 1 0 l) w ≠ 0) :
    (gsBasis (LaurentPolynomial.T 1 : LaurentPolynomial ℚ) (LaurentPolynomial.T (-1)) m).repr
      (build (LaurentPolynomial.T 1) (LaurentPolynomial.T (-1)) l) w ≠ 0 := by
  open LaurentPolynomial in
  let ev : Polynomial ℚ →+* ℚ := Polynomial.evalRingHom 0
  let ψ : Polynomial ℚ →+* LaurentPolynomial ℚ :=
    (Polynomial.aeval (T (-2) : LaurentPolynomial ℚ)).toRingHom
  have hψX : ψ Polynomial.X = T (-2) := Polynomial.aeval_X _
  have hψC : ∀ c : ℚ, ψ (algebraMap ℚ _ c) = algebraMap ℚ _ c := fun c =>
    (Polynomial.aeval (T (-2) : LaurentPolynomial ℚ)).commutes c
  have hψ : ∀ p : Polynomial ℚ, ev p ≠ 0 → ψ p ≠ 0 := by
    have e : ∀ p, ψ p = invert (Polynomial.toLaurent (Polynomial.expand ℚ 2 p)) := by
      have : (Polynomial.aeval (T (-2) : LaurentPolynomial ℚ))
          = (invert.toAlgHom.comp Polynomial.toLaurentAlg).comp (Polynomial.expand ℚ 2) := by
        ext; simp
      exact fun p => DFunLike.congr_fun this p
    intro p hp h0
    rw [e, map_eq_zero_iff _ invert.injective,
      map_eq_zero_iff _ Polynomial.toLaurent_injective,
      map_eq_zero_iff _ (Polynomial.expand_injective two_pos)] at h0
    exact hp (by rw [h0, map_zero])
  obtain ⟨T0, hT0, hs0⟩ := exists_transfer ev (a := 1) (b := Polynomial.X) (a' := (1 : ℚ))
    (b' := 0) 1 (by simp [ev]) (by simp [ev]) m
  obtain ⟨T1, hT1, hs1⟩ := exists_transfer ψ (a := 1) (b := Polynomial.X)
    (a' := (T 1 : LaurentPolynomial ℚ)) (b' := T (-1)) (T (-1))
    (by rw [map_sub, map_one, hψX, mul_sub, ← T_add, ← T_add]; simp)
    (by rw [one_mul, hψX, T_pow, ← T_add, ← T_add]; norm_num) m
  have e0 : T0 (build 1 Polynomial.X l) = build 1 0 l := by
    rw [build, map_list_prod, List.map_map, build]
    congr 2; funext p
    simp [hT0, hs0, ev]
  have e1 : ∀ l : List (Fin m × ℚ), T1 (build 1 Polynomial.X l)
      = (T (-1) : LaurentPolynomial ℚ) ^ l.length • build (T 1) (T (-1)) l := by
    intro l
    induction l with
    | nil => simp [build]
    | cons p l ih =>
        have hc : ∀ {K : Type} [CommRing K] [Algebra ℚ K] (a b : K), build a b (p :: l)
            = (σ K a b m p.1 - (algebraMap ℚ K p.2 * (a - b)) • 1) * build a b l :=
          fun _ _ => by simp [build]
        rw [hc, hc, map_mul, ih, List.length_cons, pow_succ', ← smul_mul_smul_comm, map_sub, hT1,
          hs1, map_one, map_mul, hψC, map_sub, map_one, hψX, smul_sub, smul_smul]
        have hu : (T (-1) : LaurentPolynomial ℚ) * (T 1 - T (-1)) = 1 - T (-2) := by
          rw [mul_sub, ← T_add, ← T_add]; simp
        rw [mul_left_comm, hu]
  have r0 := repr_transfer ev 1 T0 hT0 hs0 (build 1 Polynomial.X l) w
  have r1 := repr_transfer ψ (T (-1)) T1 hT1 hs1 (build 1 Polynomial.X l) w
  rw [e0, one_pow, one_mul] at r0
  rw [e1] at r1
  intro hz
  rw [map_smul, Finsupp.smul_apply, hz, smul_zero, T_pow] at r1
  have hu : IsUnit (T (w.1.length * (-1) : ℤ) : LaurentPolynomial ℚ) := isUnit_T _
  exact hψ _ (r0 ▸ h) ((hu.mul_right_eq_zero).1 r1.symm)

/-- The two coefficients at `σ² = σ`, as products over the crossings. -/
theorem degenerate_coeffs {m : ℕ} (l : List (Fin m × ℚ)) (i : Fin m) :
    (gsBasis (1 : ℚ) 0 m).repr (build 1 0 l) (emptyWord m) = (l.map fun p => -p.2).prod ∧
    (gsBasis (1 : ℚ) 0 m).repr (build 1 0 l) (letter i)
      = (l.map fun p => (if p.1 = i then 1 else 0) - p.2).prod - (l.map fun p => -p.2).prod := by
  obtain ⟨χ0, h0⟩ := exists_char (m := m) (fun _ => 0) (fun _ => .inl rfl) (by simp)
  obtain ⟨χ1, h1⟩ := exists_char (m := m) (fun j => if j = i then 1 else 0)
    (fun j => by by_cases h : j = i <;> simp [h])
    (fun j k hj hk => by
      have hj' : j = i := by by_contra h; simp [h] at hj
      have hk' : k = i := by by_contra h; simp [h] at hk
      rw [hj', hk'])
  have v : ∀ (χ : Hecke ℚ (1 : ℚ) 0 m →ₐ[ℚ] ℚ), χ (build 1 0 l)
      = (l.map fun p => χ (σ ℚ 1 0 m p.1) - p.2).prod := by
    intro χ
    rw [build, map_list_prod, List.map_map]
    congr 2; funext p
    simp
  have c0 := char_eq χ0 _ h0 i (fun _ _ => rfl) (build 1 0 l)
  have c1 := char_eq χ1 _ h1 i (fun j hj => by simp [hj]) (build 1 0 l)
  rw [v] at c0 c1
  simp only [h0, h1, zero_mul, add_zero, zero_sub, ite_true, one_mul] at c0 c1
  exact ⟨c0.symm, by rw [c1, c0]; ring⟩

theorem prod_neg_ne_zero {Z m : ℕ} (hZ : Z ≤ 1) :
    ((pairs Z m).map fun p => -p.2).prod ≠ 0 := by
  rw [Ne, List.prod_eq_zero_iff, List.mem_map]
  rintro ⟨p, hp, h0⟩
  obtain ⟨j, hj, e⟩ := mem_pairs.1 hp
  have : ¬ j.val < Z := by omega
  rw [e, kappa, ite_eq_right this] at h0
  split_ifs at h0 <;> norm_num at h0

/-- At `σ² = σ` a generator `σ_i` with `Z ≤ i` stands in a factor `σ_i - 1`, which its character
kills. So its coefficient is minus the constant term. -/
theorem letter_coeff_ne_zero {Z m : ℕ} (hZ : Z ≤ 1) (i : Fin m) (hi : Z ≤ i.val) :
    (gsBasis (1 : ℚ) 0 m).repr (nucleus 1 0 Z m) (letter i) ≠ 0 := by
  rw [nucleus, (degenerate_coeffs _ i).2, List.prod_eq_zero, zero_sub, neg_ne_zero]
  · exact prod_neg_ne_zero hZ
  · refine List.mem_map.2 ⟨(i, 1), mem_pairs.2 ⟨i.succ, by simp, ?_⟩, by simp⟩
    rw [kappa, ite_eq_right (by simp; omega), ite_eq_left hi]

abbrev L := LaurentPolynomial ℚ

/-- **No proton.** The normal form of `m + 1` neutrons contains the empty word and every
generator. -/
theorem neutrons_support (m : ℕ) :
    (gsBasis (LaurentPolynomial.T 1 : L) (LaurentPolynomial.T (-1)) m).repr
        (nucleus (LaurentPolynomial.T 1) (LaurentPolynomial.T (-1)) 0 m) (emptyWord m) ≠ 0 ∧
      ∀ i, (gsBasis (LaurentPolynomial.T 1 : L) (LaurentPolynomial.T (-1)) m).repr
        (nucleus (LaurentPolynomial.T 1) (LaurentPolynomial.T (-1)) 0 m) (letter i) ≠ 0 := by
  refine ⟨repr_ne_zero_of_degenerate _ _ ?_, fun i => repr_ne_zero_of_degenerate _ _ ?_⟩
  · by_cases hm : 0 < m
    · rw [(degenerate_coeffs _ ⟨0, hm⟩).1]; exact prod_neg_ne_zero (Nat.zero_le 1)
    · obtain rfl : m = 0 := by omega
      have : pairs 0 0 = [] := by simp [pairs, List.finRange_zero]
      rw [this]
      simp [build, show (1 : Hecke ℚ (1 : ℚ) 0 0) = gsBasis 1 0 0 (emptyWord 0) by
        rw [gsBasis_apply]; simp [emptyWord, wordElt]]
  · exact letter_coeff_ne_zero (Nat.zero_le 1) i (Nat.zero_le _)

/-- The mixed crossings of one proton: one for each neutron, all on the first generator. -/
theorem prod_first {m : ℕ} (i : Fin m) (hi : i.val = 0) :
    ((pairs 1 m).map fun p => (if p.1 = i then 1 else 0) - p.2).prod
      = (-1) ^ m * ((pairs 1 m).map fun p => -p.2).prod := by
  have hk : ∀ j : Fin (m + 1),
      (((List.finRange m).filter fun k : Fin m => k.val < j.val).map
          fun k => (if k = i then (1 : ℚ) else 0) - kappa 1 k.val j.val).prod
        = (if j = 0 then 1 else -1) *
          (((List.finRange m).filter fun k : Fin m => k.val < j.val).map
            fun k => -kappa 1 k.val j.val).prod := by
    intro j
    by_cases hj : j = 0
    · subst hj; simp
    have hj1 : 1 ≤ j.val := Nat.one_le_iff_ne_zero.2 fun h => hj (Fin.ext h)
    rw [ite_eq_right hj]
    have e : ∀ k : Fin m, (if k = i then (1 : ℚ) else 0) - kappa 1 k.val j.val
        = (if k = i then -1 else 1) * -kappa 1 k.val j.val := by
      intro k
      by_cases h : k = i
      · subst h
        rw [ite_eq_left rfl, ite_eq_left rfl, kappa, ite_eq_right (by omega), ite_eq_right (by omega)]; norm_num
      · rw [ite_eq_right h, ite_eq_right h]; ring
    simp only [e, List.prod_map_mul]
    congr 1
    have hp : ∀ l : List (Fin m),
        (l.map fun k => if k = i then (-1 : ℚ) else 1).prod = (-1) ^ l.count i := by
      intro l
      induction l with
      | nil => simp
      | cons x l ih =>
          by_cases h : x = i
          · subst h; simp [ih, pow_succ']
          · simp [ih, h]
    rw [hp, List.count_eq_one_of_mem ((List.nodup_finRange m).filter _)
      (List.mem_filter.2 ⟨List.mem_finRange i, by simp; omega⟩), pow_one]
  have key : ∀ f : Fin m → ℚ → ℚ, ((pairs 1 m).map fun p => f p.1 p.2).prod
      = ((List.finRange (m + 1)).map fun j : Fin (m + 1) =>
          (((List.finRange m).filter fun k : Fin m => k.val < j.val).map
            fun k => f k (kappa 1 k.val j.val)).prod).prod := by
    intro f
    rw [pairs, List.map_flatMap, List.flatMap, List.prod_flatten, List.map_map]
    simp [Function.comp_def, List.map_map]
  rw [key fun k c => (if k = i then 1 else 0) - c, key fun _ c => -c]
  simp only [hk, List.prod_map_mul]
  congr 1
  rw [List.finRange_succ]
  simp [Fin.succ_ne_zero, Function.comp_def]

/-- **One proton and an odd number of neutrons.** The normal form contains the empty word and every
generator. -/
theorem one_proton_support {m : ℕ} (hm : Odd m) :
    (gsBasis (LaurentPolynomial.T 1 : L) (LaurentPolynomial.T (-1)) m).repr
        (nucleus (LaurentPolynomial.T 1) (LaurentPolynomial.T (-1)) 1 m) (emptyWord m) ≠ 0 ∧
      ∀ i, (gsBasis (LaurentPolynomial.T 1 : L) (LaurentPolynomial.T (-1)) m).repr
        (nucleus (LaurentPolynomial.T 1) (LaurentPolynomial.T (-1)) 1 m) (letter i) ≠ 0 := by
  refine ⟨repr_ne_zero_of_degenerate _ _ ?_, fun i => repr_ne_zero_of_degenerate _ _ ?_⟩
  · rw [(degenerate_coeffs _ ⟨0, hm.pos⟩).1]; exact prod_neg_ne_zero le_rfl
  · by_cases hi : 1 ≤ i.val
    · exact letter_coeff_ne_zero le_rfl i hi
    · rw [(degenerate_coeffs _ i).2, prod_first i (by omega), hm.neg_one_pow]
      have := prod_neg_ne_zero (Z := 1) (m := m) le_rfl
      intro h
      apply this
      linarith

end QOU.Molecular.NucleusSupport
