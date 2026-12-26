/-
  The photon stopping depth `L(n)`: the least `k` such that products of at most `k` sliding
  photons span `H_n(q)` (audit `docs/audits/2026-11-25-photon-jet-and-hearing-the-shape.md` §12).

  Write `N = n(n−1)/2`, the length of the longest permutation `w₀`. The bounds are
  `⌈N/2⌉ ≤ L(n) ≤ ⌊n²/4⌋`. This file proves the parts of that argument that do not depend on a
  construction of `H_n(q)`:

  1. **Lower bound, abstract** (`photon_pow_le`, `depth_lower_bound`). Let `C m` be a
     multiplicative filtration (`C a * C b ≤ C (a + b)`, `1 ∈ C 0`) and let the photon space
     satisfy `F₁ ≤ C 2`. Then `F₁ ^ k ≤ C (2k)`. So if `x ∉ C (N − 1)` and `x ∈ F₁ ^ k`, then
     `N ≤ 2k`.
  2. **Trivial upper bound, abstract** (`filtration_le_photon_pow`). If `C 1 ≤ F₁` and
     `C (a + b) ≤ C a * C b`, then `C k ≤ F₁ ^ k`.
  3. **Staircase count** (`sum_ceil_half`): `Σ_{r<n} ⌈r/2⌉ = ⌊n²/4⌋`.

  The abstract statements take facts about the length filtration `C m = span{T_w : ℓ(w) ≤ m}` as
  hypotheses. For `H_n(q)` itself the lower bound is proved with no hypothesis, over every
  nontrivial commutative ring, in the sibling
  `particles-defined/photon-filtration-depth-bounds.lean`, and the exact value `⌊n²/4⌋` in
  the section "The exact filtration" below.
  4. **Staircase upper bound, for every `n`** (`adjoin_le_pow_of_descending_pairs`,
     `photonSpace_pow_eq_top`). A submodule `F ∋ 1` that contains each generator and each
     descending pair `s_{i+1} s_i` of a Hecke family contains everything the family generates
     in its power `⌊(m+1)²/4⌋`: every Jones normal-form word is a product of descending runs,
     one per level, and a run of length `r` is `⌈r/2⌉` pairs and singles. On the Hecke algebra
     `QOU.SchurWeyl.Hecke K q qi m` (presentation C), the flipped generators `s'ᵢ = σ_{m−1−i}`
     turn the photon's increasing pair `σᵢσᵢ₊₁ = σᵢσᵢ₊₁⁻¹ + (q − qi)σᵢ` into a descending pair,
     so `F₁^{⌊n²/4⌋} = H_n(q)` over any commutative ring, with no condition on `q, qi`.

  Measured (exact modular rank, `photon_stopping_depth_probe.py`): `L(3) = 2`, `L(4) = 4`,
  `L(5) = 6`, `L(6) = 9`, which equals `⌊n²/4⌋` for every `n` measured. `L(3) = 2` is also
  proved in the model (`QOU.HeckeH3Model.electron_eq`, `commutator_not_mem_F1`).

  -- Ref: [iwahori1964] https://doi.org/10.15083/00039809
  -- Ref: [kassel2008] https://doi.org/10.1007/978-0-387-68548-9
-/
import Mathlib.Algebra.Algebra.Operations
import HeckeTemperleyLieb.JonesNormalForm
import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra
import HeckeTemperleyLieb.HeckeInclusion
import HeckeTemperleyLieb.PhotonBlockLength
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

namespace QOU.PhotonStoppingDepth

open Submodule

section Filtration

variable {R A : Type*} [CommSemiring R] [Semiring A] [Algebra R A]

/-- **Lower-bound core.** A photon space inside filtration degree 2 stays in degree `2k`
after `k` products. -/
theorem photon_pow_le (C : ℕ → Submodule R A) (hmul : ∀ a b, C a * C b ≤ C (a + b))
    (hone : (1 : Submodule R A) ≤ C 0) (F₁ : Submodule R A) (hF : F₁ ≤ C 2) :
    ∀ k : ℕ, F₁ ^ k ≤ C (2 * k)
  | 0 => by simpa using hone
  | k + 1 => by
    rw [pow_succ]
    calc F₁ ^ k * F₁ ≤ C (2 * k) * C 2 := mul_le_mul' (photon_pow_le C hmul hone F₁ hF k) hF
      _ ≤ C (2 * k + 2) := hmul _ _
      _ = C (2 * (k + 1)) := by ring_nf

/-- **Lower bound.** If `x ∉ C (N − 1)` but `x` is a combination of products of `k` photons,
then `N ≤ 2k`. -/
theorem depth_lower_bound (C : ℕ → Submodule R A) (hmono : Monotone C)
    (hmul : ∀ a b, C a * C b ≤ C (a + b)) (hone : (1 : Submodule R A) ≤ C 0)
    (F₁ : Submodule R A) (hF : F₁ ≤ C 2) {N k : ℕ} {x : A} (hx : x ∉ C (N - 1))
    (hk : x ∈ F₁ ^ k) : N ≤ 2 * k := by
  by_contra hlt
  push_neg at hlt
  exact hx (hmono (by omega) (photon_pow_le C hmul hone F₁ hF k hk))

/-- **Trivial upper bound.** If the photons contain filtration degree 1 and the filtration is
generated in degree 1, then `C k ≤ F₁ ^ k`. -/
theorem filtration_le_photon_pow (C : ℕ → Submodule R A)
    (hsplit : ∀ a, C (a + 1) ≤ C a * C 1) (hzero : C 0 ≤ 1)
    (F₁ : Submodule R A) (hF : C 1 ≤ F₁) : ∀ k : ℕ, C k ≤ F₁ ^ k
  | 0 => by simpa using hzero
  | k + 1 => by
    rw [pow_succ]
    exact (hsplit k).trans (mul_le_mul' (filtration_le_photon_pow C hsplit hzero F₁ hF k) hF)

end Filtration

section Count

/-- **Staircase count.** `Σ_{r=0}^{n−1} ⌈r/2⌉ = ⌊n²/4⌋`, with `⌈r/2⌉ = (r + 1) / 2`. -/
theorem sum_ceil_half : ∀ n : ℕ, (∑ r ∈ Finset.range n, (r + 1) / 2) = n ^ 2 / 4
  | 0 => by simp
  | n + 1 => by
    rw [Finset.sum_range_succ, sum_ceil_half n]
    rcases Nat.even_or_odd' n with ⟨t, rfl | rfl⟩
    · have h1 : (2 * t) ^ 2 / 4 = t * t := by
        rw [show (2 * t) ^ 2 = 4 * (t * t) by ring]; omega
      have h2 : (2 * t + 1) ^ 2 / 4 = t * t + t := by
        rw [show (2 * t + 1) ^ 2 = 4 * (t * t + t) + 1 by ring]; omega
      rw [h1, h2]; omega
    · have h1 : (2 * t + 1) ^ 2 / 4 = t * t + t := by
        rw [show (2 * t + 1) ^ 2 = 4 * (t * t + t) + 1 by ring]; omega
      have h2 : (2 * t + 1 + 1) ^ 2 / 4 = t * t + 2 * t + 1 := by
        rw [show (2 * t + 1 + 1) ^ 2 = 4 * (t * t + 2 * t + 1) by ring]; omega
      rw [h1, h2]; omega

/-- The lower bound `⌈N/2⌉` never exceeds the staircase bound `⌊n²/4⌋`. -/
theorem lower_le_upper (n : ℕ) : (n * (n - 1) / 2 + 1) / 2 ≤ n ^ 2 / 4 := by
  rcases Nat.even_or_odd' n with ⟨t, rfl | rfl⟩
  · rcases t with _ | t
    · simp
    · have : (2 * (t + 1)) ^ 2 / 4 = (t + 1) * (t + 1) := by
        rw [show (2 * (t + 1)) ^ 2 = 4 * ((t + 1) * (t + 1)) by ring]; omega
      rw [this, show 2 * (t + 1) - 1 = 2 * t + 1 by omega,
        show 2 * (t + 1) * (2 * t + 1) = 2 * ((t + 1) * (2 * t + 1)) by ring]
      rw [Nat.mul_div_cancel_left _ (by norm_num)]
      nlinarith [Nat.div_mul_le_self ((t + 1) * (2 * t + 1) + 1) 2]
  · have : (2 * t + 1) ^ 2 / 4 = t * t + t := by
      rw [show (2 * t + 1) ^ 2 = 4 * (t * t + t) + 1 by ring]; omega
    rw [this, show 2 * t + 1 - 1 = 2 * t by omega,
      show (2 * t + 1) * (2 * t) = 2 * ((2 * t + 1) * t) by ring,
      Nat.mul_div_cancel_left _ (by norm_num)]
    nlinarith [Nat.div_mul_le_self ((2 * t + 1) * t + 1) 2]

end Count

section JonesBound

open QOU.IwahoriHecke.JonesNormalForm

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

theorem pow_mono_of_one_mem {F : Submodule R A} (h1 : (1 : A) ∈ F) {a b : ℕ} (hab : a ≤ b) :
    F ^ a ≤ F ^ b := by
  obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le hab
  have hc : ∀ c : ℕ, (1 : Submodule R A) ≤ F ^ c := by
    intro c
    induction c with
    | zero => simp
    | succ c ih =>
      rw [pow_succ]
      calc (1 : Submodule R A) = 1 * 1 := (one_mul 1).symm
        _ ≤ F ^ c * F := mul_le_mul' ih (Submodule.one_le.mpr h1)
  rw [pow_add]
  calc F ^ a = F ^ a * 1 := (mul_one _).symm
    _ ≤ F ^ a * F ^ c := mul_le_mul' le_rfl (hc c)

variable {m : ℕ} {s : ℕ → A} {F : Submodule R A}

/-- **A descending run of length `r` costs `⌈r/2⌉`** when `F` contains every generator and
every descending pair `s_{i+1} s_i`. -/
theorem dprod_mem_pow (hs : ∀ i, i < m → s i ∈ F)
    (hpair : ∀ i, i + 1 < m → s (i + 1) * s i ∈ F) :
    ∀ r j : ℕ, j + r ≤ m → dprod s j r ∈ F ^ ((r + 1) / 2)
  | 0, j, _ => by simp [Submodule.one_eq_span]
  | 1, j, h => by
    rw [show (1 + 1) / 2 = 1 from rfl, pow_one, dprod_succ, dprod_zero, mul_one]
    exact hs _ (by omega)
  | r + 2, j, h => by
    have ih := dprod_mem_pow hs hpair r j (by omega)
    rw [dprod_succ, dprod_succ, ← mul_assoc,
      show (r + 2 + 1) / 2 = (r + 1) / 2 + 1 by omega, pow_succ']
    refine Submodule.mul_mem_mul ?_ ih
    rw [show j + (r + 1) = j + r + 1 by omega]
    exact hpair _ (by omega)

/-- Every Jones normal-form word at level `n ≤ m` costs at most `Σ_{r ≤ n} ⌈r/2⌉`. -/
theorem words_mem_pow (h1 : (1 : A) ∈ F) (hs : ∀ i, i < m → s i ∈ F)
    (hpair : ∀ i, i + 1 < m → s (i + 1) * s i ∈ F) :
    ∀ n, n ≤ m → ∀ x ∈ words s n, x ∈ F ^ (∑ r ∈ Finset.range (n + 1), (r + 1) / 2)
  | 0, _, x, hx => by
    simp only [words, Finset.mem_singleton] at hx
    subst hx
    simp [Submodule.one_eq_span]
  | n + 1, hn, x, hx => by
    simp only [words, Finset.mem_image₂, Finset.mem_image, Finset.mem_range] at hx
    obtain ⟨y, hy, _, ⟨j, hj, rfl⟩, rfl⟩ := hx
    rw [Finset.sum_range_succ, pow_add]
    refine Submodule.mul_mem_mul (words_mem_pow h1 hs hpair n (by omega) y hy) ?_
    exact pow_mono_of_one_mem h1 (by omega) (dprod_mem_pow hs hpair (n + 1 - j) j (by omega))

/-- **Staircase upper bound, abstract.** For a Hecke family `s₀, …, s_{m−1}` (any quadratic
relation), a submodule containing `1`, every `sᵢ` and every descending pair `s_{i+1} sᵢ`
contains the whole subalgebra the family generates in its power `⌊(m+1)²/4⌋`. -/
theorem adjoin_le_pow_of_descending_pairs {a b : R} (hfam : HeckeFamily m a b s)
    (h1 : (1 : A) ∈ F) (hs : ∀ i, i < m → s i ∈ F)
    (hpair : ∀ i, i + 1 < m → s (i + 1) * s i ∈ F) :
    Subalgebra.toSubmodule (Algebra.adjoin R (s '' Set.Iio m)) ≤ F ^ ((m + 1) ^ 2 / 4) := by
  rw [adjoin_eq_level hfam le_rfl, ← sum_ceil_half]
  exact Submodule.span_le.mpr fun x hx => words_mem_pow h1 hs hpair m le_rfl x hx

end JonesBound

section PresentationC

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.IwahoriHecke.JonesNormalForm

variable (K : Type*) [CommRing K] (q qi : K) (m : ℕ)

/-- The photon space `F₁ = span{1, σᵢ, σᵢσᵢ₊₁⁻¹}` in `H_{m+1}(q)`, presentation C. -/
noncomputable def photonSpace : Submodule K (Hecke K q qi m) :=
  Submodule.span K ({1} ∪ Set.range (σ K q qi m) ∪
    {x | ∃ i j : Fin m, (j : ℕ) = (i : ℕ) + 1 ∧ x = σ K q qi m i * σInv K q qi m j})

/-- **An increasing pair is a photon:** `σᵢσᵢ₊₁ = σᵢσᵢ₊₁⁻¹ + (q − qi)·σᵢ`. -/
theorem σ_mul_σ_succ_mem (i j : Fin m) (hij : (j : ℕ) = (i : ℕ) + 1) :
    σ K q qi m i * σ K q qi m j ∈ photonSpace K q qi m := by
  have hv : σ K q qi m i * σInv K q qi m j ∈ photonSpace K q qi m :=
    Submodule.subset_span (Or.inr ⟨i, j, hij, rfl⟩)
  have hσ : σ K q qi m i ∈ photonSpace K q qi m :=
    Submodule.subset_span (Or.inl (Or.inr ⟨i, rfl⟩))
  have key : σ K q qi m i * σ K q qi m j
      = σ K q qi m i * σInv K q qi m j + (q - qi) • σ K q qi m i := by
    rw [σInv, mul_sub, mul_smul_comm, mul_one, sub_add_cancel]
  rw [key]
  exact add_mem hv (Submodule.smul_mem _ _ hσ)

/-- The flipped generators `s'ᵢ = σ_{m−1−i}` (`0` from `m` on). -/
noncomputable def flipGen (i : ℕ) : Hecke K q qi m :=
  if h : i < m then σ K q qi m ⟨m - 1 - i, by omega⟩ else 0

theorem flipGen_heckeFamily : HeckeFamily m (q - qi) (q * qi) (flipGen K q qi m) where
  quad i hi := by
    simp only [flipGen, dif_pos hi]
    exact σ_quadratic K q qi m _
  braid i hi := by
    simp only [flipGen, dif_pos (show i < m by omega), dif_pos hi]
    have h := σ_braid K q qi m ⟨m - 1 - (i + 1), by omega⟩ (by simp; omega)
    have e : (⟨m - 1 - (i + 1) + 1, by omega⟩ : Fin m) = ⟨m - 1 - i, by omega⟩ := by
      ext; simp; omega
    simp only [e] at h
    exact h.symm
  comm i j hij hj := by
    simp only [flipGen, dif_pos hj, dif_pos (show i < m by omega)]
    exact σ_commute K q qi m _ _ (by simp; omega)

theorem adjoin_flipGen_eq_top :
    Algebra.adjoin K (flipGen K q qi m '' Set.Iio m) = ⊤ := by
  have : flipGen K q qi m '' Set.Iio m = Set.range (σ K q qi m) := by
    ext x
    constructor
    · rintro ⟨i, hi, rfl⟩
      simp only [Set.mem_Iio] at hi
      exact ⟨⟨m - 1 - i, by omega⟩, by simp only [flipGen, dif_pos hi]⟩
    · rintro ⟨i, rfl⟩
      refine ⟨m - 1 - i, by simp; omega, ?_⟩
      simp only [flipGen, dif_pos (show m - 1 - (i : ℕ) < m by omega)]
      congr 1; ext; simp; omega
  rw [this]
  exact HeckeInclusion.adjoin_range_σ_eq_top K q qi m

/-- **The staircase upper bound, for every `n`:** `F₁^{⌊n²/4⌋} = H_n(q)` (here `n = m + 1`),
over any commutative ring and with no condition on `q, qi`. -/
theorem photonSpace_pow_eq_top :
    photonSpace K q qi m ^ ((m + 1) ^ 2 / 4) = ⊤ := by
  have h1 : (1 : Hecke K q qi m) ∈ photonSpace K q qi m :=
    Submodule.subset_span (Or.inl (Or.inl rfl))
  have hs : ∀ i, i < m → flipGen K q qi m i ∈ photonSpace K q qi m := fun i hi => by
    simp only [flipGen, dif_pos hi]
    exact Submodule.subset_span (Or.inl (Or.inr ⟨_, rfl⟩))
  have hpair : ∀ i, i + 1 < m →
      flipGen K q qi m (i + 1) * flipGen K q qi m i ∈ photonSpace K q qi m := fun i hi => by
    simp only [flipGen, dif_pos hi, dif_pos (show i < m by omega)]
    exact σ_mul_σ_succ_mem K q qi m _ _ (by simp; omega)
  have h := adjoin_le_pow_of_descending_pairs (flipGen_heckeFamily K q qi m) h1 hs hpair
  rw [adjoin_flipGen_eq_top, Algebra.top_toSubmodule] at h
  exact eq_top_iff.mpr h

/-- So `L(n) ≤ ⌊n²/4⌋`: every power at or above the staircase fills the algebra. -/
theorem photonSpace_pow_eq_top_of_le {k : ℕ} (hk : (m + 1) ^ 2 / 4 ≤ k) :
    photonSpace K q qi m ^ k = ⊤ := by
  have h1 : (1 : Hecke K q qi m) ∈ photonSpace K q qi m :=
    Submodule.subset_span (Or.inl (Or.inl rfl))
  exact eq_top_iff.mpr ((photonSpace_pow_eq_top K q qi m).symm ▸ pow_mono_of_one_mem h1 hk)

/-- **The photon stopping depth statement**, on presentation C. Let `q * qi = 1` (so `σᵢσInv i = 1`
and the quadratic relation is `σ² = (q − qi)σ + 1`). If `q` is not a root of unity, the least
power of the photon space that fills `H_{m+1}(q)` is `⌊(m+1)²/4⌋`. It is proved, without the
hypotheses, below (`photonStoppingDepthConj`). (Restated by transport from `QOU.Hecke.IwahoriHecke`, owner card
2026-12-15.) -/
def PhotonStoppingDepthConj : Prop :=
  q * qi = 1 → (∀ r : ℕ, 0 < r → q ^ r ≠ 1) →
    IsLeast {k : ℕ | photonSpace K q qi m ^ k = ⊤} ((m + 1) ^ 2 / 4)

/-- With the upper bound proved, the statement is exactly its lower half. -/
theorem conj_iff_lower :
    PhotonStoppingDepthConj K q qi m ↔
      (q * qi = 1 → (∀ r : ℕ, 0 < r → q ^ r ≠ 1) →
        ∀ k < (m + 1) ^ 2 / 4, photonSpace K q qi m ^ k ≠ ⊤) := by
  constructor
  · intro h hqi hq k hk htop
    exact absurd ((h hqi hq).2 htop) (not_le.mpr hk)
  · intro h hqi hq
    exact ⟨photonSpace_pow_eq_top K q qi m,
      fun k hk => not_lt.mp fun hlt => h hqi hq k hlt hk⟩

end PresentationC

/-! ## The exact filtration and the exact depth

Let `D k` be the span of the `T_w` with `blockLen w ≤ k`
(`HeckeTemperleyLieb/PhotonBlockLength.lean`). Right multiplication of `T_w` by `σᵢ` gives a
combination of `T_w` and `T_{w sᵢ}`, and by `σᵢσᵢ₊₁` a combination of the `T` of
`w, w sᵢ, w sᵢ₊₁, w sᵢsᵢ₊₁`. All of these have `blockLen ≤ blockLen w + 1`, so `D k · F₁ ≤ D (k+1)`
and `F₁^k ≤ D k` (`photonSpace_pow_le`). The reversal `w₀` has `blockLen = ⌊n²/4⌋`, and
`T_{w₀} ∉ D k` for smaller `k` because the `T_w` are a basis. Conversely every `w ≠ 1` ends in a
block that lowers `blockLen`, so `F₁^k = D k` (`photonSpace_pow_eq`), free of rank
`#{w : blockLen w ≤ k}` (`finrank_photonSpace_pow`).

Base ring: any `[CommRing K] [Nontrivial K]`, `q qi : K` arbitrary.
-/

section Exact

open Equiv QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeCoset QOU.BlockLength

variable (K : Type*) [CommRing K] (q qi : K) (m : ℕ)

/-- The span of the `T_w` with `blockLen w ≤ k`. -/
noncomputable def blockFiltration (k : ℕ) : Submodule K (Hecke K q qi m) :=
  Submodule.span K (stdElt (K := K) (q := q) (qi := qi) m '' {w | blockLen w ≤ k})

variable {K q qi m}

theorem stdElt_mem_blockFiltration {w : Perm (Fin (m + 1))} {k : ℕ} (h : blockLen w ≤ k) :
    stdElt m w ∈ blockFiltration K q qi m k :=
  Submodule.subset_span ⟨w, h, rfl⟩

/-- `T_w σᵢ` lies in any submodule that contains `T_w` and `T_{w sᵢ}`. -/
theorem stdElt_mul_σ_mem {S : Submodule K (Hecke K q qi m)} {w : Perm (Fin (m + 1))} {i : Fin m}
    (h1 : stdElt m w ∈ S) (h2 : stdElt m (w * adjT i) ∈ S) :
    stdElt m w * σ K q qi m i ∈ S := by
  rw [stdElt_mul_σ]
  split_ifs
  · exact h2
  · exact S.add_mem (S.smul_mem _ h1) (S.smul_mem _ h2)

/-- `T_w σᵢσⱼ` lies in any submodule that contains the four `T` it can involve. -/
theorem stdElt_mul_σ_mul_σ_mem {S : Submodule K (Hecke K q qi m)} {w : Perm (Fin (m + 1))}
    {i j : Fin m} (h1 : stdElt m w ∈ S) (h2 : stdElt m (w * adjT i) ∈ S)
    (h3 : stdElt m (w * adjT j) ∈ S) (h4 : stdElt m (w * adjT i * adjT j) ∈ S) :
    stdElt m w * σ K q qi m i * σ K q qi m j ∈ S := by
  rw [stdElt_mul_σ]
  split_ifs
  · exact stdElt_mul_σ_mem h2 h4
  · rw [add_mul, smul_mul_assoc, smul_mul_assoc]
    exact S.add_mem (S.smul_mem _ (stdElt_mul_σ_mem h1 h3))
      (S.smul_mem _ (stdElt_mul_σ_mem h2 h4))

/-- **One photon raises the block filtration by one step.** -/
theorem blockFiltration_mul_photonSpace (k : ℕ) :
    blockFiltration K q qi m k * photonSpace K q qi m ≤ blockFiltration K q qi m (k + 1) := by
  rw [blockFiltration, photonSpace, Submodule.span_mul_span, Submodule.span_le]
  rintro _ ⟨_, ⟨w, hw, rfl⟩, y, hy, rfl⟩
  have hw' : blockLen w ≤ k := hw
  have h0 : stdElt m w ∈ blockFiltration K q qi m (k + 1) :=
    stdElt_mem_blockFiltration (by omega)
  have h1 : ∀ i, stdElt m (w * adjT i) ∈ blockFiltration K q qi m (k + 1) := fun i =>
    stdElt_mem_blockFiltration ((blockLen_mul_le w i).trans (by omega))
  rcases hy with (rfl | ⟨i, rfl⟩) | ⟨i, j, hij, rfl⟩
  · simpa using h0
  · exact stdElt_mul_σ_mem h0 (h1 i)
  · show stdElt m w * (σ K q qi m i * σInv K q qi m j) ∈ blockFiltration K q qi m (k + 1)
    rw [σInv, mul_sub, mul_smul_comm, mul_one, mul_sub, mul_smul_comm, ← mul_assoc]
    exact Submodule.sub_mem _
      (stdElt_mul_σ_mul_σ_mem h0 (h1 i) (h1 j)
        (stdElt_mem_blockFiltration ((blockLen_mul_mul_le w i j hij).trans (by omega))))
      (Submodule.smul_mem _ _ (stdElt_mul_σ_mem h0 (h1 i)))

/-- **`F₁^k` lies in the span of the `T_w` of block length at most `k`.** -/
theorem photonSpace_pow_le (k : ℕ) :
    photonSpace K q qi m ^ k ≤ blockFiltration K q qi m k := by
  induction k with
  | zero =>
    rw [pow_zero, Submodule.one_le, ← stdElt_one (K := K) (q := q) (qi := qi) m]
    exact stdElt_mem_blockFiltration blockLen_one.le
  | succ k ih =>
    rw [pow_succ]
    exact (mul_le_mul' ih le_rfl).trans (blockFiltration_mul_photonSpace k)

/-- Undoing a descent: `T_w = T_{w sᵢ} σᵢ`. -/
theorem stdElt_eq_mul_σ {w : Perm (Fin (m + 1))} {i : Fin m} (h : w i.succ < w i.castSucc) :
    stdElt (K := K) (q := q) (qi := qi) m w = stdElt m (w * adjT i) * σ K q qi m i := by
  rw [stdElt_mul_σ_of_lt, mul_assoc, adjT_mul_self, mul_one]
  simpa [adjT, Perm.mul_apply, swap_apply_left, swap_apply_right] using h

/-- **`T_w` is reached after `blockLen w` photons.** -/
theorem stdElt_mem_photonSpace_pow (k : ℕ) : ∀ w : Perm (Fin (m + 1)), blockLen w ≤ k →
    stdElt m w ∈ photonSpace K q qi m ^ k := by
  have h1 : (1 : Hecke K q qi m) ∈ photonSpace K q qi m :=
    Submodule.subset_span (Or.inl (Or.inl rfl))
  induction k with
  | zero =>
    intro w hw
    have : w = 1 := by
      by_contra hne
      rcases exists_block hne with ⟨i, -, h⟩ | ⟨i, j, -, -, -, h⟩ <;> omega
    rw [this, stdElt_one, pow_zero]
    exact Submodule.one_le.mp le_rfl
  | succ k ih =>
    intro w hw
    by_cases hne : w = 1
    · rw [hne, stdElt_one]
      exact pow_mono_of_one_mem h1 (Nat.zero_le _) (Submodule.one_le.mp (pow_zero _).ge)
    rw [pow_succ]
    rcases exists_block hne with ⟨i, hd, h⟩ | ⟨i, j, hij, hd, hd', h⟩
    · rw [stdElt_eq_mul_σ hd]
      exact Submodule.mul_mem_mul (ih _ (by omega))
        (Submodule.subset_span (Or.inl (Or.inr ⟨i, rfl⟩)))
    · rw [stdElt_eq_mul_σ hd, stdElt_eq_mul_σ hd', mul_assoc]
      exact Submodule.mul_mem_mul (ih _ (by omega)) (σ_mul_σ_succ_mem K q qi m i j hij)

/-- **The photon filtration, exactly.** `F₁^k` is the span of the `T_w` with
`blockLen w ≤ k`. -/
theorem photonSpace_pow_eq (k : ℕ) :
    photonSpace K q qi m ^ k = blockFiltration K q qi m k := by
  refine le_antisymm (photonSpace_pow_le k) (Submodule.span_le.mpr ?_)
  rintro _ ⟨w, hw, rfl⟩
  exact stdElt_mem_photonSpace_pow k w hw

variable (K q qi m)

/-- `F₁^k` is free of rank the number of permutations of block length at most `k`. -/
theorem finrank_photonSpace_pow [Nontrivial K] (k : ℕ) :
    Module.finrank K (photonSpace K q qi m ^ k : Submodule K (Hecke K q qi m))
      = (Finset.univ.filter fun w : Perm (Fin (m + 1)) => blockLen w ≤ k).card := by
  have hli := (stdElt_linearIndependent_any (K := K) q qi m).comp
    (Subtype.val : {w : Perm (Fin (m + 1)) // blockLen w ≤ k} → _) Subtype.val_injective
  rw [photonSpace_pow_eq, blockFiltration, Set.image_eq_range, ← Fintype.card_subtype]
  exact finrank_span_eq_card hli

/-- **The lower bound.** `F₁^k` does not contain `T_{w₀}` for `k < ⌊n²/4⌋`. -/
theorem stdElt_rev_not_mem [Nontrivial K] {k : ℕ} (hk : k < (m + 1) ^ 2 / 4) :
    stdElt m (Fin.revPerm : Perm (Fin (m + 1))) ∉ photonSpace K q qi m ^ k := by
  intro h
  have h2 := photonSpace_pow_le k h
  refine (stdElt_linearIndependent_any (K := K) q qi m).notMem_span_image (fun hmem => ?_) h2
  have : blockLen (Fin.revPerm : Perm (Fin (m + 1))) ≤ k := hmem
  rw [blockLen_rev_eq_sum, sum_ceil_half] at this
  omega

/-- **The photon stopping depth is `⌊n²/4⌋`** (`n = m + 1`): it is the least `k` with
`F₁^k = H_n(q)`, over every nontrivial commutative ring and for all `q, qi`. -/
theorem photon_stopping_depth [Nontrivial K] :
    IsLeast {k : ℕ | photonSpace K q qi m ^ k = ⊤} ((m + 1) ^ 2 / 4) := by
  refine ⟨photonSpace_pow_eq_top K q qi m, fun k hk => not_lt.mp fun hlt => ?_⟩
  refine stdElt_rev_not_mem K q qi m hlt ?_
  have hk' : photonSpace K q qi m ^ k = ⊤ := hk
  rw [hk']; exact Submodule.mem_top

/-- `blockLen` never exceeds `⌊n²/4⌋`. -/
theorem blockLen_le {m : ℕ} (w : Perm (Fin (m + 1))) : blockLen w ≤ (m + 1) ^ 2 / 4 := by
  rw [← sum_ceil_half, ← blockLen_rev_eq_sum]
  refine Finset.sum_le_sum fun v _ => ?_
  have h : rightInv w v ≤ rightInv Fin.revPerm v := by
    refine Finset.card_le_card fun y hy => ?_
    have h1 := (Finset.mem_filter.mp hy).2.1
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, h1, by simpa using h1⟩
  omega

/-- The named statement holds, without its hypotheses on `q`. -/
theorem photonStoppingDepthConj : PhotonStoppingDepthConj K q qi m := by
  intro _ hq
  haveI : Nontrivial K := ⟨⟨q ^ 1, 1, hq 1 one_pos⟩⟩
  exact photon_stopping_depth K q qi m

end Exact

end QOU.PhotonStoppingDepth
