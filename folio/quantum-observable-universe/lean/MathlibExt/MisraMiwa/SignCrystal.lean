import MathlibExt.MisraMiwa.SignString
import MathlibExt.CrystalBase
import MathlibExt.QuantumClassification
import Mathlib.RingTheory.Nakayama

/-!
# Crystal bases from sign configurations

`X` is a set with a weight `wt : X → Λ` and, for every `i ∈ I`, a system of signs and flips
(`Flips`), finitely many of them nonzero for each element of `X`, with sum `⟨h i, wt s⟩`
(`SignSystem`). On the free module over `X`, the operators `E i`, `F i` of the sign systems satisfy
`E i F i - F i E i = [h i]` and are locally nilpotent (`SignSystem.integrable`).

`SignSystem.isCrystalBase`: **`X` is a crystal base of this module**, when each weight occurs
finitely often. `A ⊆ R` is a subring, and the parameter `t = q ∈ A` lies in the Jacobson radical of
`A`. The lattice is the `A`-span of `X`. The Kashiwara operator `f̃ i` reverses the first sign `1`
of the system `i` that is not cancelled, up to `t` (`fT_low`), and is `0` modulo `t` if there is
none (`fT_top`).

-- Ref: [misra-miwa1990]; [kashiwara1991] M. Kashiwara, On crystal bases of the q-analogue of
--   universal enveloping algebras, Duke Math. J. 63 (1991)
-/

set_option autoImplicit false

universe u v

namespace MisraMiwa

open Finset UqSl2Mod QuantumStrings QuantumWeight Sl2

theorem Supp.mono {w : ℤ → ℤ} {m n m' n' : ℤ} (h : Supp w m n) (hm : m' ≤ m) (hn : n ≤ n') :
    Supp w m' n' :=
  ⟨by have := h.le; omega, fun x hx => h.left x (by omega), fun x hx => h.right x (by omega)⟩

namespace Flips

variable {X Λ : Type*} [AddCommGroup Λ] (D : Flips X Λ)

theorem part_flip {s : X} {m n p : ℤ} (hp : D.w s p ≠ 0) (h1 : m ≤ p) (h2 : p < n) :
    part (D.w (D.flip p s)) m n = part (D.w s) m n - 2 * D.w s p := by
  rw [← part_add _ h1 h2.le, ← part_add (D.w s) h1 h2.le, part_cons h2, part_cons h2,
    D.flip_self hp, part_congr (w' := D.w s) fun x _ hx => D.flip_other hp (by omega),
    part_congr (w' := D.w s) fun x hx _ => D.flip_other hp (by omega)]
  ring

theorem supp_flip {s : X} {m n p : ℤ} (hp : D.w s p ≠ 0) (h : Supp (D.w s) m n) :
    Supp (D.w (D.flip p s)) m n := by
  have h1 : m ≤ p := by by_contra h1; exact hp (h.left p (by omega))
  have h2 : p < n := by by_contra h2; exact hp (h.right p (by omega))
  exact ⟨h.le, fun x hx => by rw [D.flip_other hp (by omega), h.left x hx],
    fun x hx => by rw [D.flip_other hp (by omega), h.right x hx]⟩

noncomputable section

variable {R : Type*} [CommRing R] (q : Rˣ)

theorem lower_mem {m n : ℤ} {S T : Set X}
    (h : ∀ s ∈ S, ∀ p, m ≤ p → p < n → D.w s p = 1 → D.flip p s ∈ T) {x : X →₀ R}
    (hx : x ∈ Finsupp.supported R R S) : D.lower q m n x ∈ Finsupp.supported R R T := by
  rw [Finsupp.supported_eq_span_single] at hx
  induction hx using Submodule.span_induction with
  | mem _ hx =>
    obtain ⟨s, hs, rfl⟩ := hx
    beta_reduce
    rw [lower_single]
    refine Submodule.sum_mem _ fun p hp => ?_
    rw [mem_Ico] at hp
    split_ifs with h1
    · exact Submodule.smul_mem _ _ (Finsupp.single_mem_supported R _ (h s hs p hp.1 hp.2 h1))
    · rw [zero_smul]; exact Submodule.zero_mem _
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add _ _ _ _ h1 h2 => rw [map_add]; exact Submodule.add_mem _ h1 h2
  | smul r _ _ h1 => rw [map_smul]; exact Submodule.smul_mem _ _ h1

theorem raise_mem {m n : ℤ} {S T : Set X}
    (h : ∀ s ∈ S, ∀ p, m ≤ p → p < n → D.w s p = -1 → D.flip p s ∈ T) {x : X →₀ R}
    (hx : x ∈ Finsupp.supported R R S) : D.raise q m n x ∈ Finsupp.supported R R T := by
  rw [Finsupp.supported_eq_span_single] at hx
  induction hx using Submodule.span_induction with
  | mem _ hx =>
    obtain ⟨s, hs, rfl⟩ := hx
    beta_reduce
    rw [raise_single]
    refine Submodule.sum_mem _ fun p hp => ?_
    rw [mem_Ico] at hp
    split_ifs with h1
    · exact Submodule.smul_mem _ _ (Finsupp.single_mem_supported R _ (h s hs p hp.1 hp.2 h1))
    · rw [zero_smul]; exact Submodule.zero_mem _
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add _ _ _ _ h1 h2 => rw [map_add]; exact Submodule.add_mem _ h1 h2
  | smul r _ _ h1 => rw [map_smul]; exact Submodule.smul_mem _ _ h1

/-! ### The commutator -/

theorem qIntZ_succ (m : ℤ) : qIntZ q (m + 1) = (q : R) * qIntZ q m + pw q (-m) := by
  obtain ⟨n, rfl | rfl⟩ := m.eq_nat_or_neg
  · rw [show (n : ℤ) + 1 = ((n + 1 : ℕ) : ℤ) by push_cast; ring, qIntZ_natCast, qIntZ_natCast,
      qInt_succ', pw_neg_nat, add_comm]
  · rcases n with _ | n
    · simp [qIntZ, pw_zero]
    · rw [show -((n + 1 : ℕ) : ℤ) + 1 = -(n : ℤ) by push_cast; ring, qIntZ_neg_natCast,
        qIntZ_neg_natCast, neg_neg, pw_nat, qInt_succ]
      have h : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
      linear_combination qInt q n * h

theorem comm (n : ℤ) (k : ℕ) (s : X) :
    D.raise q (n - k) n (D.lower q (n - k) n (Finsupp.single s (1 : R))) =
      D.lower q (n - k) n (D.raise q (n - k) n (Finsupp.single s 1)) +
        qIntZ q (part (D.w s) (n - k) n) • Finsupp.single s 1 := by
  induction k generalizing s with
  | zero => simp [lower, raise, qIntZ]
  | succ k ih =>
    have hc : n - ((k + 1 : ℕ) : ℤ) + 1 = n - k := by push_cast; ring
    have hcn : n - ((k + 1 : ℕ) : ℤ) < n := by push_cast; omega
    generalize n - ((k + 1 : ℕ) : ℤ) = c at hc hcn ⊢
    rw [← hc] at ih
    have hF : ∀ (s : X) (ε : ℤ), D.w s c = ε → D.lower q (c + 1) n (Finsupp.single s (1 : R)) ∈
        Finsupp.supported R R {t | D.w t c = ε ∧ part (D.w t) (c + 1) n =
          part (D.w s) (c + 1) n - 2} := fun s ε h1 =>
      D.lower_mem q (S := {s}) (fun t ht p h2 h3 h4 => by
        obtain rfl : t = s := ht
        exact ⟨by rw [D.flip_other (by omega) (by omega), h1], by
          rw [D.part_flip (by omega) h2 h3, h4]; rfl⟩) (Finsupp.single_mem_supported R _ rfl)
    have hE : ∀ (s : X) (ε : ℤ), D.w s c = ε → D.raise q (c + 1) n (Finsupp.single s (1 : R)) ∈
        Finsupp.supported R R (D.at' c ε) := fun s ε h1 =>
      D.raise_mem q (S := {s}) (fun t ht p h2 h3 h4 => by
        obtain rfl : t = s := ht
        show D.w _ c = ε
        rw [D.flip_other (by omega) (by omega), h1]) (Finsupp.single_mem_supported R _ rfl)
    have hs : ∀ (s : X) (ε : ℤ), D.w s c = ε → Finsupp.single s (1 : R) ∈
        Finsupp.supported R R (D.at' c ε) := fun s ε h1 => Finsupp.single_mem_supported R _ h1
    have hm : ∀ {x : X →₀ R} {ε k : ℤ}, x ∈ Finsupp.supported R R
        {t | D.w t c = ε ∧ part (D.w t) (c + 1) n = k} → x ∈ Finsupp.supported R R (D.at' c ε) :=
      fun hx => Finsupp.supported_mono (fun _ h => h.1) hx
    have hr : ∀ (s : X), D.w s c = 1 →
        D.raise q c n (D.fl c (Finsupp.single s (1 : R))) =
          D.fl c (D.raise q (c + 1) n (Finsupp.single s 1)) +
            pw q (-part (D.w s) (c + 1) n) • Finsupp.single s 1 := fun s h1 =>
      D.raise_fl_of_one q hcn (Finsupp.single_mem_supported R _ ⟨h1, rfl⟩)
    rcases D.val s c with h1 | h1 | h1
    · rw [D.lower_of_one q hcn (hs s 1 h1), D.raise_of_ne q hcn (by decide) (hs s 1 h1),
        D.lower_of_one q hcn (hE s 1 h1), map_add, map_smul, hr s h1,
        D.raise_of_ne q hcn (by decide) (hm (hF s 1 h1)), ih, part_cons hcn, h1, add_comm (1 : ℤ),
        qIntZ_succ]
      module
    · rw [D.lower_of_zero q hcn (hs s 0 h1), D.raise_of_ne q hcn (by decide) (hs s 0 h1),
        D.lower_of_zero q hcn (hE s 0 h1), D.raise_of_ne q hcn (by decide) (hm (hF s 0 h1)), ih,
        part_cons hcn, h1, zero_add]
    · obtain ⟨t, ht, rfl⟩ : ∃ t, D.w t c = 1 ∧ D.flip c t = s :=
        ⟨D.flip c s, by rw [D.flip_self (by omega), h1]; rfl, D.flip_flip (by omega)⟩
      have h0 : D.w t c ≠ 0 := by omega
      have hfl : ∀ {x : X →₀ R}, x ∈ Finsupp.supported R R (D.at' c 1) →
          D.fl c x ∈ Finsupp.supported R R (D.at' c (-1)) := fun hx =>
        D.fl_supported (fun s (hs : D.w s c = 1) _ => show D.w _ c = -1 by
          rw [D.flip_self (by omega), hs]) hx
      have e2 := qIntZ_succ q (part (D.w t) (c + 1) n - 1)
      have e3 : pw q (-(part (D.w t) (c + 1) n - 1)) =
          (q : R) * pw q (-part (D.w t) (c + 1) n) := by
        rw [show -(part (D.w t) (c + 1) n - 1) = 1 + -part (D.w t) (c + 1) n by ring, pw_add,
          pw_one]
      have e4 : pw q (-(part (D.w t) (c + 1) n - 2)) =
          (q : R) * ((q : R) * pw q (-part (D.w t) (c + 1) n)) := by
        rw [show -(part (D.w t) (c + 1) n - 2) = 1 + (1 + -part (D.w t) (c + 1) n) by ring, pw_add,
          pw_add, pw_one]
      have h : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
      rw [part_cons hcn, D.flip_self h0, ht, part_congr (w' := D.w t) fun x hx _ =>
        D.flip_other h0 (by omega), ← D.fl_single h0, D.lower_of_neg_one q hcn (hfl (hs t 1 ht)),
        lower_fl, map_smul, D.raise_fl_of_one q hcn (hF t 1 ht), ih, hr t ht,
        (D.lower q c n).map_add, (D.lower q c n).map_smul, map_add, map_smul,
        D.lower_of_neg_one q hcn (hfl (hE t 1 ht)), lower_fl, D.lower_of_one q hcn (hs t 1 ht), e4,
        show -1 + part (D.w t) (c + 1) n = part (D.w t) (c + 1) n - 1 by ring]
      rw [sub_add_cancel, e3] at e2
      rw [e2]
      generalize D.fl c (Finsupp.single t (1 : R)) = y
      generalize D.lower q (c + 1) n (Finsupp.single t (1 : R)) = z
      generalize D.fl c (D.lower q (c + 1) n (D.raise q (c + 1) n (Finsupp.single t (1 : R)))) = z'
      match_scalars
      · ring
      · linear_combination
          (qIntZ q (part (D.w t) (c + 1) n - 1) + pw q (-part (D.w t) (c + 1) n)) * h
      · linear_combination (q * pw q (-part (D.w t) (c + 1) n)) * h

/-! ### The operators on all places -/

/-- Each element has finitely many signs. -/
def LocFin : Prop := ∀ s, ∃ m n, Supp (D.w s) m n

variable {D}

theorem lower_window {s : X} {m n m' n' : ℤ} (h : Supp (D.w s) m n) (h' : Supp (D.w s) m' n') :
    D.lower q m n (Finsupp.single s (1 : R)) = D.lower q m' n' (Finsupp.single s 1) := by
  have key : ∀ {m n m' n' : ℤ}, Supp (D.w s) m n → m' ≤ m → n ≤ n' →
      D.lower q m n (Finsupp.single s (1 : R)) = D.lower q m' n' (Finsupp.single s 1) := by
    intro m n m' n' h hm hn
    rw [lower_single, lower_single]
    refine (sum_congr rfl fun p hp => ?_).trans
      (sum_subset (Ico_subset_Ico hm hn) fun p hp hp' => ?_)
    · rw [mem_Ico] at hp
      rw [← part_add _ hm hp.1, part_eq_zero fun x _ hx => h.left x hx, zero_add]
    · rw [mem_Ico] at hp hp'
      have : D.w s p = 0 := by
        by_contra h1
        exact h1 (if h2 : p < m then h.left p h2 else h.right p (by omega))
      rw [if_neg (by omega), zero_smul]
  exact (key h (min_le_left _ m') (le_max_left _ n')).trans
    (key h' (min_le_right _ _) (le_max_right _ _)).symm

theorem raise_window {s : X} {m n m' n' : ℤ} (h : Supp (D.w s) m n) (h' : Supp (D.w s) m' n') :
    D.raise q m n (Finsupp.single s (1 : R)) = D.raise q m' n' (Finsupp.single s 1) := by
  have key : ∀ {m n m' n' : ℤ}, Supp (D.w s) m n → m' ≤ m → n ≤ n' →
      D.raise q m n (Finsupp.single s (1 : R)) = D.raise q m' n' (Finsupp.single s 1) := by
    intro m n m' n' h hm hn
    rw [raise_single, raise_single]
    refine (sum_congr rfl fun p hp => ?_).trans
      (sum_subset (Ico_subset_Ico hm hn) fun p hp hp' => ?_)
    · rw [mem_Ico] at hp
      rw [← part_add _ (by omega : p + 1 ≤ n) hn, part_eq_zero (a := n) fun x hx _ => h.right x hx,
        add_zero]
    · rw [mem_Ico] at hp hp'
      have : D.w s p = 0 := by
        by_contra h1
        exact h1 (if h2 : p < m then h.left p h2 else h.right p (by omega))
      rw [if_neg (by omega), zero_smul]
  exact (key h (min_le_left _ m') (le_max_left _ n')).trans
    (key h' (min_le_right _ _) (le_max_right _ _)).symm

/-- `F`. -/
def opF (hD : D.LocFin) : (X →₀ R) →ₗ[R] (X →₀ R) :=
  Finsupp.lsum ℕ fun s => LinearMap.toSpanSingleton R _
    (D.lower q (hD s).choose (hD s).choose_spec.choose (Finsupp.single s 1))

/-- `E`. -/
def opE (hD : D.LocFin) : (X →₀ R) →ₗ[R] (X →₀ R) :=
  Finsupp.lsum ℕ fun s => LinearMap.toSpanSingleton R _
    (D.raise q (hD s).choose (hD s).choose_spec.choose (Finsupp.single s 1))

variable (hD : D.LocFin) {m n : ℤ}

theorem opF_eq {x : X →₀ R} (hx : x ∈ Finsupp.supported R R {s | Supp (D.w s) m n}) :
    opF q hD x = D.lower q m n x := by
  refine eq_on (f := opF q hD) (g := D.lower q m n) (fun s hs => ?_) hx
  rw [opF, Finsupp.lsum_single, LinearMap.toSpanSingleton_apply, one_smul]
  exact lower_window q (hD s).choose_spec.choose_spec hs

theorem opE_eq {x : X →₀ R} (hx : x ∈ Finsupp.supported R R {s | Supp (D.w s) m n}) :
    opE q hD x = D.raise q m n x := by
  refine eq_on (f := opE q hD) (g := D.raise q m n) (fun s hs => ?_) hx
  rw [opE, Finsupp.lsum_single, LinearMap.toSpanSingleton_apply, one_smul]
  exact raise_window q (hD s).choose_spec.choose_spec hs

/-- The elements in a window, with a given sum of signs. -/
def win (D : Flips X Λ) (m n k : ℤ) : Set X := {s | Supp (D.w s) m n ∧ part (D.w s) m n = k}

theorem place_mem {s : X} {p : ℤ} (h : Supp (D.w s) m n) (hp : D.w s p ≠ 0) : m ≤ p ∧ p < n :=
  ⟨by by_contra h1; exact hp (h.left p (by omega)), by
    by_contra h1; exact hp (h.right p (by omega))⟩

theorem opF_mem {S T : Set X} (h : ∀ s ∈ S, ∀ p, D.w s p = 1 → D.flip p s ∈ T) {x : X →₀ R}
    (hx : x ∈ Finsupp.supported R R S) : opF q hD x ∈ Finsupp.supported R R T := by
  rw [Finsupp.supported_eq_span_single] at hx
  induction hx using Submodule.span_induction with
  | mem _ hx =>
    obtain ⟨s, hs, rfl⟩ := hx
    obtain ⟨m, n, hw⟩ := hD s
    beta_reduce
    rw [opF_eq q hD (Finsupp.single_mem_supported R (1 : R) hw)]
    exact D.lower_mem q (S := {s}) (fun t ht p _ _ h1 => by
      obtain rfl : t = s := ht
      exact h t hs p h1) (Finsupp.single_mem_supported R _ rfl)
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add _ _ _ _ h1 h2 => rw [map_add]; exact Submodule.add_mem _ h1 h2
  | smul r _ _ h1 => rw [map_smul]; exact Submodule.smul_mem _ _ h1

theorem opE_mem {S T : Set X} (h : ∀ s ∈ S, ∀ p, D.w s p = -1 → D.flip p s ∈ T) {x : X →₀ R}
    (hx : x ∈ Finsupp.supported R R S) : opE q hD x ∈ Finsupp.supported R R T := by
  rw [Finsupp.supported_eq_span_single] at hx
  induction hx using Submodule.span_induction with
  | mem _ hx =>
    obtain ⟨s, hs, rfl⟩ := hx
    obtain ⟨m, n, hw⟩ := hD s
    beta_reduce
    rw [opE_eq q hD (Finsupp.single_mem_supported R (1 : R) hw)]
    exact D.raise_mem q (S := {s}) (fun t ht p _ _ h1 => by
      obtain rfl : t = s := ht
      exact h t hs p h1) (Finsupp.single_mem_supported R _ rfl)
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add _ _ _ _ h1 h2 => rw [map_add]; exact Submodule.add_mem _ h1 h2
  | smul r _ _ h1 => rw [map_smul]; exact Submodule.smul_mem _ _ h1

theorem opF_win {k : ℤ} {x : X →₀ R} (hx : x ∈ Finsupp.supported R R (D.win m n k)) :
    opF q hD x ∈ Finsupp.supported R R (D.win m n (k - 2)) :=
  opF_mem q hD (fun s hs p hp => by
    have h0 : D.w s p ≠ 0 := by omega
    have h1 := place_mem hs.1 h0
    exact ⟨D.supp_flip h0 hs.1, by rw [D.part_flip h0 h1.1 h1.2, hs.2, hp]; rfl⟩) hx

theorem opE_win {k : ℤ} {x : X →₀ R} (hx : x ∈ Finsupp.supported R R (D.win m n k)) :
    opE q hD x ∈ Finsupp.supported R R (D.win m n (k + 2)) :=
  opE_mem q hD (fun s hs p hp => by
    have h0 : D.w s p ≠ 0 := by omega
    have h1 := place_mem hs.1 h0
    exact ⟨D.supp_flip h0 hs.1, by rw [D.part_flip h0 h1.1 h1.2, hs.2, hp]; ring⟩) hx

theorem opE_opF {k : ℤ} {x : X →₀ R} (hx : ∀ s ∈ x.support, ∃ m n, s ∈ D.win m n k) :
    opE q hD (opF q hD x) = opF q hD (opE q hD x) + qIntZ q k • x := by
  have hx : x ∈ Finsupp.supported R R {s | ∃ m n, s ∈ D.win m n k} := hx
  refine eq_on (f := opE q hD ∘ₗ opF q hD) (g := opF q hD ∘ₗ opE q hD + qIntZ q k • LinearMap.id)
    (fun s hs => ?_) hx
  obtain ⟨m, n, hs⟩ := hs
  have h1 : Finsupp.single s (1 : R) ∈ Finsupp.supported R R (D.win m n k) :=
    Finsupp.single_mem_supported R _ hs
  have hw : ∀ {k : ℤ} {x : X →₀ R}, x ∈ Finsupp.supported R R (D.win m n k) →
      x ∈ Finsupp.supported R R {s | Supp (D.w s) m n} := fun hx =>
    Finsupp.supported_mono (fun _ h => h.1) hx
  have h2 := D.comm (R := R) q n (n - m).toNat s
  rw [show n - ((n - m).toNat : ℤ) = m by have := hs.1.le; omega, hs.2] at h2
  rw [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.smul_apply,
    LinearMap.id_apply, opE_eq q hD (hw (opF_win q hD h1)), opF_eq q hD (hw h1),
    opF_eq q hD (hw (opE_win q hD h1)), opE_eq q hD (hw h1), h2]

theorem abs_part_le (s : X) (hmn : m ≤ n) : |part (D.w s) m n| ≤ n - m := by
  refine (abs_sum_le_sum_abs _ _).trans ((sum_le_sum fun x _ => (?_ : _ ≤ (1 : ℤ))).trans ?_)
  · rcases D.val s x with h | h | h <;> rw [h] <;> decide
  · rw [sum_const, Int.card_Ico, nsmul_eq_mul, mul_one]; omega

theorem nil_aux {f : (X →₀ R) →ₗ[R] (X →₀ R)} {ε : ℤ} (hε : ε = 1 ∨ ε = -1)
    (h : ∀ m n k x, x ∈ Finsupp.supported R R (D.win m n k) →
      f x ∈ Finsupp.supported R R (D.win m n (k + 2 * ε))) (hD : D.LocFin) (x : X →₀ R) :
    ∃ N, (f ^ N) x = 0 := by
  have hz : ∀ {N N' : ℕ} {x : X →₀ R}, N ≤ N' → (f ^ N) x = 0 → (f ^ N') x = 0 := by
    intro N N' x hN hx
    rw [← Nat.sub_add_cancel hN, pow_add, Module.End.mul_apply, hx, map_zero]
  induction x using Finsupp.induction_linear with
  | zero => exact ⟨0, by simp⟩
  | add x y hx hy =>
    obtain ⟨N, hN⟩ := hx
    obtain ⟨N', hN'⟩ := hy
    exact ⟨max N N', by rw [map_add, hz (le_max_left _ _) hN, hz (le_max_right _ _) hN', add_zero]⟩
  | single s r =>
    obtain ⟨m, n, hs⟩ := hD s
    have h1 : ∀ N : ℕ, (f ^ N) (Finsupp.single s r) ∈
        Finsupp.supported R R (D.win m n (part (D.w s) m n + 2 * ε * N)) := fun N => by
      induction N with
      | zero => exact Finsupp.single_mem_supported R _ ⟨hs, by simp⟩
      | succ N ih =>
        rw [pow_succ', Module.End.mul_apply]
        have := h _ _ _ _ ih
        rwa [show part (D.w s) m n + 2 * ε * N + 2 * ε = part (D.w s) m n + 2 * ε * (N + 1 : ℕ) by
          push_cast; ring] at this
    refine ⟨(n - m).toNat + 1, ?_⟩
    have h2 := h1 ((n - m).toNat + 1)
    have h3 : D.win m n (part (D.w s) m n + 2 * ε * ((n - m).toNat + 1 : ℕ)) = ∅ := by
      refine Set.eq_empty_iff_forall_notMem.2 fun t ht => ?_
      have h4 := hs.le
      have h5 := abs_le.1 (abs_part_le (D := D) t h4)
      have h6 := abs_le.1 (abs_part_le (D := D) s h4)
      have h7 := ht.2
      push_cast at h7
      rcases hε with rfl | rfl <;> omega
    rw [h3, Finsupp.supported_empty] at h2
    exact (Submodule.mem_bot R).1 h2

/-- `s'` is `s` with the first remaining sign `1` reversed. -/
def Low (D : Flips X Λ) (s s' : X) : Prop := ∃ p, IsLow (D.w s) p ∧ s' = D.flip p s

theorem Low.unique {s s' s'' : X} (h : D.Low s s') (h' : D.Low s s'') : s' = s'' := by
  obtain ⟨p, hp, rfl⟩ := h
  obtain ⟨p', hp', rfl⟩ := h'
  rw [hp.unique hp']

theorem _root_.MisraMiwa.IsLow.isHigh_flip {s : X} {p : ℤ} (hp : IsLow (D.w s) p) :
    IsHigh (D.w (D.flip p s)) p :=
  have h0 : D.w s p ≠ 0 := by rw [hp.val]; decide
  (isHigh_flip_iff hp.val (by rw [D.flip_self h0, hp.val]) fun _ hx =>
    (D.flip_other h0 hx).symm).1 hp

theorem Low.unique_left {s s' s'' : X} (h : D.Low s s'') (h' : D.Low s' s'') : s = s' := by
  obtain ⟨p, hp, rfl⟩ := h
  obtain ⟨p', hp', e⟩ := h'
  have h1 := hp.isHigh_flip
  rw [e] at h1
  obtain rfl := h1.unique hp'.isHigh_flip
  rw [← D.flip_flip (s := s) (p := p) (by rw [hp.val]; decide), e,
    D.flip_flip (by rw [hp'.val]; decide)]

/-! ### The Kashiwara operators on a string -/

namespace Str

variable {A : Subring R} {s₀ : X} {ν : Λ} {ℓ : ℕ} {u : ℕ → X →₀ R} {b : ℕ → X}
variable {q}

theorem supp (h : D.Str q A m n s₀ ν ℓ u b) (h0 : Supp (D.w s₀) m n) (j : ℕ) :
    u j ∈ Finsupp.supported R R {s | Supp (D.w s) m n} :=
  Finsupp.supported_mono (fun s (hs : s ∈ D.cls m n s₀ ν ℓ j) =>
    show Supp _ _ _ from ⟨h0.le, fun x hx => (hs.1 x (.inl hx)).trans (h0.left x hx),
      fun x hx => (hs.1 x (.inr hx)).trans (h0.right x hx)⟩) (h.mem j)

theorem pow_F (h : D.Str q A m n s₀ ν ℓ u b) (h0 : Supp (D.w s₀) m n) (hq : Units' q) (j : ℕ) :
    divPow q (opF q hD) j (u 0) = u j := by
  have h1 : (opF q hD ^ j) (u 0) = fac q j • u j := by
    induction j with
    | zero => simp [fac]
    | succ j ih =>
      rw [pow_succ', Module.End.mul_apply, ih, map_smul, opF_eq q hD (h.supp h0 j), h.F, smul_smul,
        fac_succ]
  rw [divPow, LinearMap.smul_apply, h1, smul_smul,
    Ring.inverse_mul_cancel _ (fac_isUnit hq j), one_smul]

theorem ne_zero (h : D.Str q A m n s₀ ν ℓ u b) (hq : Units' q) {j : ℕ} (hj : j ≤ ℓ)
    (h1 : u j = 0) : u 0 = 0 := by
  induction j with
  | zero => exact h1
  | succ j ih =>
    refine ih (by omega) ?_
    have h2 := h.E j (ℓ - j) (by omega)
    rw [h1, map_zero] at h2
    exact (hq _ (by omega)).smul_eq_zero.1 h2.symm

theorem low_b (h : D.Str q A m n s₀ ν ℓ u b) (h0 : Supp (D.w s₀) m n) {j : ℕ} (hj : j < ℓ) :
    D.Low (b j) (b (j + 1)) := by
  obtain ⟨p, hp, e⟩ := h.low j hj
  have hs := (h.b_mem j hj.le).1
  exact ⟨p, hp.isLow ⟨h0.le, fun x hx => (hs x (.inl hx)).trans (h0.left x hx),
      fun x hx => (hs x (.inr hx)).trans (h0.right x hx)⟩, e⟩

theorem not_low_last (h : D.Str q A m n s₀ ν ℓ u b) (h0 : Supp (D.w s₀) m n) (s' : X) :
    ¬ D.Low (b ℓ) s' := by
  rintro ⟨p, hp, -⟩
  have hs := h.b_mem ℓ le_rfl
  exact (h.eps ℓ le_rfl).not_isLow ⟨h0.le, fun x hx => (hs.1 x (.inl hx)).trans (h0.left x hx),
      fun x hx => (hs.1 x (.inr hx)).trans (h0.right x hx)⟩ (by rw [hs.2.1]; ring) hp

theorem not_low_zero (h : D.Str q A m n s₀ ν ℓ u b) (h0 : Supp (D.w s₀) m n) (s' : X) :
    ¬ D.Low s' (b 0) := by
  rintro ⟨p, hp, e⟩
  have hs := h.b_mem 0 (Nat.zero_le _)
  have h1 := hp.isHigh_flip
  rw [← e] at h1
  have h2 := place_mem (D := D) (s := b 0) ⟨h0.le,
      fun x hx => (hs.1 x (.inl hx)).trans (h0.left x hx),
      fun x hx => (hs.1 x (.inr hx)).trans (h0.right x hx)⟩ (p := p) (by rw [h1.val]; decide)
  have h3 := h1.left m h2.1
  have h4 := (h.eps 0 (Nat.zero_le _)).1 (p + 1) (by omega) (by omega)
  push_cast at h4; omega

end Str

end

end Flips

/-! ### Sign systems for several `i` -/

/-- A weighted set with a system of signs for every `i`. -/
structure SignSystem (X I Λ : Type*) [AddCommGroup Λ] where
  /-- the signs of index `i` -/
  sys : I → Flips X Λ
  /-- the weight -/
  wt : X → Λ
  /-- the simple coroots -/
  h : I → Λ →+ ℤ
  wt_eq : ∀ i, (sys i).wt = wt
  cartan : ∀ i, h i (sys i).α = 2
  supp : ∀ i s, ∃ m n, Supp ((sys i).w s) m n ∧ part ((sys i).w s) m n = h i (wt s)

namespace SignSystem

noncomputable section

variable {X : Type u} {I Λ : Type*} [AddCommGroup Λ] (S : SignSystem X I Λ)

theorem fin (i : I) : (S.sys i).LocFin := fun s =>
  let ⟨m, n, h, _⟩ := S.supp i s
  ⟨m, n, h⟩

/-- The simple roots. -/
def α (i : I) : Λ := (S.sys i).α

variable {R : Type v} [CommRing R]

variable (R) in
/-- The weight spaces. -/
def V (μ : Λ) : Submodule R (X →₀ R) := Finsupp.supported R R {s | S.wt s = μ}

theorem isInternal [DecidableEq Λ] : DirectSum.IsInternal (S.V R) := by
  refine DirectSum.isInternal_submodule_of_iSupIndep_of_iSup_eq_top ?_ ?_
  · intro μ
    refine (Finsupp.disjoint_supported_supported (s := {s | S.wt s = μ}) (t := {s | S.wt s ≠ μ})
      (Set.disjoint_left.2 fun s h1 h2 => h2 h1)).mono_right ?_
    exact iSup₂_le fun ν hν => Finsupp.supported_mono fun s (hs : S.wt s = ν) =>
      show S.wt s ≠ μ from hs ▸ hν
  · unfold V
    rw [← Finsupp.supported_iUnion, eq_top_iff]
    intro x _ s _
    exact Set.mem_iUnion.2 ⟨S.wt s, rfl⟩

variable (q : Rˣ) (d : I → ℕ)

/-- The raising operators. -/
def E (i : I) : (X →₀ R) →ₗ[R] (X →₀ R) := Flips.opE (q ^ d i) (S.fin i)

/-- The lowering operators. -/
def F (i : I) : (X →₀ R) →ₗ[R] (X →₀ R) := Flips.opF (q ^ d i) (S.fin i)

/-- The module over the set `X` is integrable. -/
theorem integrable (hu : ∀ i, Units' (q ^ d i)) :
    Integrable q d S.α S.h (S.V R) (S.E q d) (S.F q d) where
  cartan := S.cartan
  unit := hu
  E_mem {i μ x} hx := Flips.opE_mem _ _ (fun s (hs : S.wt s = μ) p hp => by
    have h1 := (S.sys i).wt_flip (s := s) (p := p) (by rw [hp]; decide)
    rw [S.wt_eq, hs, hp] at h1
    show S.wt _ = μ + S.α i
    rw [h1, α]; simp) hx
  F_mem {i μ x} hx := Flips.opF_mem _ _ (fun s (hs : S.wt s = μ) p hp => by
    have h1 := (S.sys i).wt_flip (s := s) (p := p) (by rw [hp]; decide)
    rw [S.wt_eq, hs, hp] at h1
    show S.wt _ = μ - S.α i
    rw [h1, α]; simp) hx
  E_F {i μ x} hx := Flips.opE_opF _ _ fun s hs => by
    obtain ⟨m, n, h1, h2⟩ := S.supp i s
    exact ⟨m, n, h1, by rw [h2, show S.wt s = μ from hx hs]⟩
  E_nil i x := Flips.nil_aux (.inl rfl) (fun _ _ _ _ hx => Flips.opE_win _ _ hx) (S.fin i) x
  F_nil i x := Flips.nil_aux (.inr rfl) (fun _ _ _ _ hx => Flips.opF_win _ _ hx) (S.fin i) x

variable {q d} {A : Subring R} {t : A}

/-- Quantum integers are units when `q` lies in the Jacobson radical of `A`. -/
theorem units' (ht : (t : R) = q) (hr : t ∈ Ideal.jacobson (⊥ : Ideal A)) {d : ℕ} (hd : 1 ≤ d) :
    Units' (q ^ d) := fun n hn => by
  obtain ⟨n, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  obtain ⟨d, rfl⟩ : ∃ k, d = k + 1 := ⟨d - 1, by omega⟩
  have hq : ((q ^ (d + 1) : Rˣ) : R) ∈ A := by
    rw [Units.val_pow_eq_pow_val, ← ht]; exact A.pow_mem t.2 _
  obtain ⟨a, ha, h1⟩ := Flips.exists_qInt' hq n
  have h2 := ((Ideal.mem_jacobson_bot.1 hr) (t ^ d * ⟨a, ha⟩)).map A.subtype
  rw [show A.subtype (t * (t ^ d * ⟨a, ha⟩) + 1) = 1 + ((q ^ (d + 1) : Rˣ) : R) * a by
    rw [Units.val_pow_eq_pow_val, ← ht]; simp [pow_succ']; ring, ← h1] at h2
  exact isUnit_of_mul_isUnit_right h2

variable (X A) in
/-- The lattice spanned by `X`. -/
def L : Submodule A (X →₀ R) := Submodule.span A (Set.range fun s => Finsupp.single s (1 : R))

theorem mem_span_iff {T : Set X} {x : X →₀ R} :
    x ∈ Submodule.span A ((fun s => Finsupp.single s (1 : R)) '' T) ↔
      (∀ s, x s ∈ A) ∧ x ∈ Finsupp.supported R R T := by
  constructor
  · intro hx
    induction hx using Submodule.span_induction with
    | mem _ hx =>
      obtain ⟨s, hs, rfl⟩ := hx
      refine ⟨fun s' => ?_, Finsupp.single_mem_supported R _ hs⟩
      by_cases e : s' = s
      · rw [e, Finsupp.single_eq_same]; exact A.one_mem
      · rw [Finsupp.single_eq_of_ne e]; exact A.zero_mem
    | zero => exact ⟨fun _ => A.zero_mem, Submodule.zero_mem _⟩
    | add _ _ _ _ h1 h2 =>
      exact ⟨fun s => A.add_mem (h1.1 s) (h2.1 s), Submodule.add_mem _ h1.2 h2.2⟩
    | smul r _ _ h1 =>
      exact ⟨fun s => A.mul_mem r.2 (h1.1 s), Submodule.smul_mem _ (r : R) h1.2⟩
  · rintro ⟨h1, h2⟩
    rw [← Finsupp.sum_single x]
    refine Submodule.sum_mem _ fun s hs => ?_
    have := Submodule.smul_mem (Submodule.span A ((fun s => Finsupp.single s (1 : R)) '' T))
      (⟨x s, h1 s⟩ : A) (Submodule.subset_span ⟨s, h2 hs, rfl⟩)
    rwa [Subring.smul_def, Finsupp.smul_single, smul_eq_mul, mul_one] at this

theorem mem_L {x : X →₀ R} : x ∈ L X A ↔ ∀ s, x s ∈ A := by
  rw [L, ← Set.image_univ, mem_span_iff, Finsupp.supported_univ]
  exact and_iff_left Submodule.mem_top

theorem single_mem_L (s : X) : Finsupp.single s (1 : R) ∈ L X A := Submodule.subset_span ⟨s, rfl⟩

theorem mem_tL_iff (ht : (t : R) = q) {x : X →₀ R} :
    x ∈ tL t (L X A) ↔ ((q⁻¹ : Rˣ) : R) • x ∈ L X A := by
  rw [mem_tL]
  constructor
  · rintro ⟨y, hy, rfl⟩
    rwa [Subring.smul_def, ht, smul_smul, Units.inv_mul, one_smul]
  · exact fun h => ⟨_, h, by rw [Subring.smul_def, ht, smul_smul, Units.mul_inv, one_smul]⟩

theorem tL_le : tL t (L X A) ≤ L X A := by
  rintro _ ⟨y, hy, rfl⟩; exact Submodule.smul_mem _ t hy

theorem qL_le (ht : (t : R) = q) {d : ℕ} (hd : 1 ≤ d) {x : X →₀ R}
    (hx : x ∈ Flips.qL (X := X) (q ^ d) A) : x ∈ tL t (L X A) := by
  obtain ⟨d, rfl⟩ : ∃ k, d = k + 1 := ⟨d - 1, by omega⟩
  rw [mem_tL_iff ht, mem_L]
  intro s
  obtain ⟨a, ha, h⟩ := hx s
  rw [Finsupp.smul_apply, h, smul_eq_mul, Units.val_pow_eq_pow_val, pow_succ', ← mul_assoc,
    ← mul_assoc, Units.inv_mul, one_mul, ← ht]
  exact A.mul_mem (A.pow_mem t.2 _) ha

/-- `y` is congruent to the element `s'` with `P s'`, and to `0` if there is none. -/
def IsNext (t : A) (y : X →₀ R) (P : X → Prop) : Prop :=
  (∃ s', P s' ∧ y - Finsupp.single s' 1 ∈ tL t (L X A)) ∨ (∀ s', ¬ P s') ∧ y ∈ tL t (L X A)

theorem IsNext.mem {y : X →₀ R} {P : X → Prop} (h : IsNext t y P) : y ∈ L X A := by
  rcases h with ⟨s', -, h⟩ | ⟨-, h⟩
  · simpa using Submodule.add_mem _ (tL_le h) (single_mem_L s')
  · exact tL_le h

theorem IsNext.congr {y y' : X →₀ R} {P : X → Prop} (h : IsNext t y P)
    (h' : y' - y ∈ tL t (L X A)) : IsNext t y' P := by
  rcases h with ⟨s', h1, h⟩ | ⟨h1, h⟩
  · exact .inl ⟨s', h1, by simpa using Submodule.add_mem _ h' h⟩
  · exact .inr ⟨h1, by simpa using Submodule.add_mem _ h' h⟩

section Crystal

variable [DecidableEq Λ] (ht : (t : R) = q) (hd : ∀ i, 1 ≤ d i) (hu : ∀ i, Units' (q ^ d i))

include ht hd in
/-- Each element of `X` lifts to a member of a string. -/
theorem exists_lift (i : I) (s : X) : ∃ x ∈ S.V R (S.wt s), x - Finsupp.single s 1 ∈ tL t (L X A) ∧
    IsNext t ((S.integrable q d hu).fT S.isInternal i x) ((S.sys i).Low s) ∧
    IsNext t ((S.integrable q d hu).eT S.isInternal i x) fun s' => (S.sys i).Low s' s := by
  obtain ⟨m, n, hs, -⟩ := S.supp i s
  have hq : ((q ^ d i : Rˣ) : R) ∈ A := by
    rw [Units.val_pow_eq_pow_val, ← ht]; exact A.pow_mem t.2 _
  obtain ⟨s₀, ν, ℓ, u, b, j, h, hj, rfl⟩ := (S.sys i).exists_str hq n (n - m).toNat s
  rw [show n - ((n - m).toNat : ℤ) = m by have := hs.le; omega] at h
  have hb := h.b_mem j hj
  have h0 : Supp ((S.sys i).w s₀) m n := ⟨hs.le,
    fun x hx => (hb.1 x (.inl hx)).symm.trans (hs.left x hx),
    fun x hx => (hb.1 x (.inr hx)).symm.trans (hs.right x hx)⟩
  have hw : S.wt (b j) = ν - j • S.α i := by rw [← S.wt_eq i]; exact hb.2.2
  have hV : ∀ k, u k ∈ S.V R (ν - k • S.α i) := fun k =>
    Finsupp.supported_mono (fun s hs => by
      show S.wt s = _
      rw [← S.wt_eq i]; exact hs.2.2) (h.mem k)
  have hF : ∀ k, divPow (q ^ d i) (S.F q d i) k (u 0) = u k := h.pow_F (S.fin i) h0 (hu i)
  have hsum : ∀ g : ℕ → (X →₀ R) → (X →₀ R), g j 0 = 0 →
      (Finsupp.single j (u 0)).sum g = g j (u 0) := fun g hg => Finsupp.sum_single_index hg
  have hS : Integrable.IsDivStrings (S.V R) (S.E q d) (S.F q d) q d S.α i (S.wt (b j))
      (Finsupp.single j (u 0)) (u j) := by
    refine ⟨fun k => ?_, fun k => ?_, fun k hk => ?_, ?_⟩
    · by_cases e : k = j
      · subst e
        rw [Finsupp.single_eq_same, hw, sub_add_cancel]; simpa using hV 0
      · rw [Finsupp.single_eq_of_ne e]; exact Submodule.zero_mem _
    · by_cases e : k = j
      · subst e
        rw [Finsupp.single_eq_same, E, Flips.opE_eq _ _ (h.supp h0 0), h.E0]
      · rw [Finsupp.single_eq_of_ne e, map_zero]
    · by_cases e : k = j
      · subst e
        rw [Finsupp.single_eq_same, hF] at hk
        rw [Finsupp.single_eq_same]; exact h.ne_zero (hu i) hj hk
      · rw [Finsupp.single_eq_of_ne e]
    · exact (hsum (fun n x => divPow (q ^ d i) (S.F q d i) n x) (map_zero _)).trans (hF j)
  have hc : ∀ k ≤ ℓ, u k - Finsupp.single (b k) 1 ∈ tL t (L X A) := fun k hk =>
    qL_le ht (hd i) (h.cong k hk)
  refine ⟨u j, hw ▸ hV j, hc j hj, ?_, ?_⟩
  · rw [Integrable.fT_strings _ _ (hw ▸ hV j) hS,
      (hsum (fun n x => divPow (q ^ d i) (S.F q d i) (n + 1) x) (map_zero _)).trans (hF (j + 1))]
    rcases hj.lt_or_eq with hj | rfl
    · exact .inl ⟨b (j + 1), h.low_b h0 hj, hc _ hj⟩
    · exact .inr ⟨h.not_low_last h0, by rw [h.top _ (by omega)]; exact Submodule.zero_mem _⟩
  · rw [Integrable.eT_strings _ _ (hw ▸ hV j) hS,
      hsum (fun n x => if n = 0 then 0 else divPow (q ^ d i) (S.F q d i) (n - 1) x)
        (by beta_reduce; split_ifs <;> simp)]
    rcases j with _ | j
    · exact .inr ⟨h.not_low_zero h0, by
        rw [if_pos rfl]; exact Submodule.zero_mem _⟩
    · refine .inl ⟨b j, h.low_b h0 hj, ?_⟩
      beta_reduce
      rw [if_neg (by omega), Nat.add_sub_cancel, hF]; exact hc _ (by omega)

omit [DecidableEq Λ] in
/-- **Nakayama's lemma**: lifts of the elements of `X` span the lattice. -/
theorem single_mem_lifts (ht : (t : R) = q) (hr : t ∈ Ideal.jacobson (⊥ : Ideal A))
    (hf : ∀ μ, {s | S.wt s = μ}.Finite) {x : X → X →₀ R} (hx : ∀ s, x s ∈ S.V R (S.wt s))
    (hx' : ∀ s, x s - Finsupp.single s 1 ∈ tL t (L X A)) (s : X) :
    Finsupp.single s (1 : R) ∈ Submodule.span A (x '' {s' | S.wt s' = S.wt s}) := by
  set T := {s' | S.wt s' = S.wt s}
  refine Submodule.le_of_le_smul_of_le_jacobson_bot (I := Ideal.span {t})
    (N' := Submodule.span A ((fun s => Finsupp.single s (1 : R)) '' T))
    (Submodule.fg_span ((hf _).image _)) ((Ideal.span_singleton_le_iff_mem _).2 hr) ?_
    (Submodule.subset_span ⟨s, rfl, rfl⟩)
  rw [Submodule.span_le]
  rintro _ ⟨s', hs', rfl⟩
  refine Submodule.mem_sup.2 ⟨x s', Submodule.subset_span ⟨s', hs', rfl⟩,
    Finsupp.single s' 1 - x s', ?_, add_sub_cancel _ _⟩
  have h1 : x s' - Finsupp.single s' 1 ∈ Finsupp.supported R R T :=
    Submodule.sub_mem _ (by have := hx s'; rwa [show S.wt s' = _ from hs'] at this)
      (Finsupp.single_mem_supported R _ hs')
  have h2 : ((q⁻¹ : Rˣ) : R) • (x s' - Finsupp.single s' 1) ∈
      Submodule.span A ((fun s => Finsupp.single s (1 : R)) '' T) :=
    mem_span_iff.2 ⟨mem_L.1 ((mem_tL_iff ht).1 (hx' s')), Submodule.smul_mem _ _ h1⟩
  have h3 := Submodule.smul_mem_smul (Ideal.mem_span_singleton_self t) (Submodule.neg_mem _ h2)
  rwa [Subring.smul_def, ht, smul_neg, smul_smul, Units.mul_inv, one_smul, neg_sub] at h3

omit [DecidableEq Λ] in
/-- **Nakayama's lemma**: an operator that maps lifts of the elements of `X` into the lattice
preserves the lattice. -/
theorem map_L (ht : (t : R) = q) (hr : t ∈ Ideal.jacobson (⊥ : Ideal A))
    (hf : ∀ μ, {s | S.wt s = μ}.Finite) {T : (X →₀ R) →ₗ[R] (X →₀ R)} {x : X → X →₀ R}
    (hx : ∀ s, x s ∈ S.V R (S.wt s)) (hx' : ∀ s, x s - Finsupp.single s 1 ∈ tL t (L X A))
    (hT : ∀ s, T (x s) ∈ L X A) {y : X →₀ R} (hy : y ∈ L X A) : T y ∈ L X A := by
  have key := S.single_mem_lifts ht hr hf hx hx'
  have h2 : ∀ z ∈ L X A, z ∈ Submodule.span A (Set.range x) := fun z hz =>
    (Submodule.span_le.2 (by
      rintro _ ⟨s, rfl⟩
      exact Submodule.span_mono (Set.image_subset_range _ _) (key s)) :
        L X A ≤ Submodule.span A (Set.range x)) hz
  replace hy := h2 y hy
  induction hy using Submodule.span_induction with
  | mem _ hy => obtain ⟨s, rfl⟩ := hy; exact hT s
  | zero => rw [map_zero]; exact Submodule.zero_mem _
  | add _ _ _ _ h1 h2 => rw [map_add]; exact Submodule.add_mem _ h1 h2
  | smul r _ _ h1 => rw [Subring.smul_def, map_smul]; exact Submodule.smul_mem _ r h1

theorem map_tL (ht : (t : R) = q) {T : (X →₀ R) →ₗ[R] (X →₀ R)}
    (hT : ∀ y ∈ L X A, T y ∈ L X A) {y : X →₀ R} (hy : y ∈ tL t (L X A)) : T y ∈ tL t (L X A) := by
  rw [mem_tL_iff ht] at hy ⊢
  rw [← map_smul]; exact hT _ hy

variable (hr : t ∈ Ideal.jacobson (⊥ : Ideal A)) (hf : ∀ μ, {s | S.wt s = μ}.Finite)

include ht hd hr hf in
theorem fT_L (i : I) {y : X →₀ R} (hy : y ∈ L X A) :
    (S.integrable q d hu).fT S.isInternal i y ∈ L X A := by
  choose x h1 h2 h3 _ using S.exists_lift ht hd hu i
  exact S.map_L ht hr hf h1 h2 (fun s => (h3 s).mem) hy

include ht hd hr hf in
theorem eT_L (i : I) {y : X →₀ R} (hy : y ∈ L X A) :
    (S.integrable q d hu).eT S.isInternal i y ∈ L X A := by
  choose x h1 h2 _ h3 using S.exists_lift ht hd hu i
  exact S.map_L ht hr hf h1 h2 (fun s => (h3 s).mem) hy

include ht hd hr hf in
/-- **The signature rule for `f̃ i`**: modulo `t`, it reverses the first remaining sign `1`. -/
theorem fT_next (i : I) {s : X} {y : X →₀ R} (hy : y - Finsupp.single s 1 ∈ tL t (L X A)) :
    IsNext t ((S.integrable q d hu).fT S.isInternal i y) ((S.sys i).Low s) := by
  obtain ⟨x, -, h2, h3, -⟩ := S.exists_lift ht hd hu i s
  refine h3.congr ?_
  rw [← map_sub]
  exact map_tL ht (fun _ => S.fT_L ht hd hu hr hf i) (by simpa using Submodule.sub_mem _ hy h2)

include ht hd hr hf in
/-- **The signature rule for `ẽ i`.** -/
theorem eT_next (i : I) {s : X} {y : X →₀ R} (hy : y - Finsupp.single s 1 ∈ tL t (L X A)) :
    IsNext t ((S.integrable q d hu).eT S.isInternal i y) fun s' => (S.sys i).Low s' s := by
  obtain ⟨x, -, h2, -, h3⟩ := S.exists_lift ht hd hu i s
  refine h3.congr ?_
  rw [← map_sub]
  exact map_tL ht (fun _ => S.eT_L ht hd hu hr hf i) (by simpa using Submodule.sub_mem _ hy h2)

variable (X) in
/-- The classes of the elements of `X`. -/
def classes (t : A) : Set ((X →₀ R) ⧸ tL t (L X A)) :=
  Set.range fun s => (tL t (L X A)).mkQ (Finsupp.single s 1)

include ht hr in
theorem single_inj [Nontrivial R] {s s' : X}
    (h : Finsupp.single s (1 : R) - Finsupp.single s' 1 ∈ tL t (L X A)) : s = s' := by
  by_contra hne
  have h1 := mem_L.1 ((mem_tL_iff ht).1 h) s
  rw [Finsupp.smul_apply, Finsupp.sub_apply, Finsupp.single_eq_same, Finsupp.single_eq_of_ne hne,
    sub_zero, smul_eq_mul, mul_one] at h1
  have h2 := Ideal.mem_jacobson_bot.1 hr (-⟨_, h1⟩)
  rw [show t * (-⟨((q⁻¹ : Rˣ) : R), h1⟩ : A) + 1 = 0 from Subtype.ext (by simp [ht])] at h2
  exact not_isUnit_zero h2

include ht hr in
theorem isNext_iff [Nontrivial R] {y : X →₀ R} {P : X → Prop} (hP : ∀ s s', P s → P s' → s = s')
    (h : IsNext t y P) (s : X) : Finsupp.single s 1 - y ∈ tL t (L X A) ↔ P s := by
  rcases h with ⟨s', h1, h⟩ | ⟨h1, h⟩
  · constructor
    · intro h2
      rwa [single_inj ht hr (s := s) (s' := s') (by simpa using Submodule.add_mem _ h2 h)]
    · intro h2
      rw [hP s s' h2 h1, ← neg_sub]; exact Submodule.neg_mem _ h
  · refine ⟨fun h2 => ?_, fun h2 => absurd h2 (h1 s)⟩
    exfalso
    have h3 := mem_L.1 ((mem_tL_iff ht).1 (by simpa using Submodule.add_mem _ h2 h :
      Finsupp.single s (1 : R) ∈ tL t (L X A))) s
    rw [Finsupp.smul_apply, Finsupp.single_eq_same, smul_eq_mul, mul_one] at h3
    have h2 := Ideal.mem_jacobson_bot.1 hr (-⟨_, h3⟩)
    rw [show t * (-⟨((q⁻¹ : Rˣ) : R), h3⟩ : A) + 1 = 0 from Subtype.ext (by simp [ht])] at h2
    exact not_isUnit_zero h2

include ht hd hr hf in
/-- **The set `X` is a crystal base** of the free module over `X`, at the parameter `t`. -/
theorem isCrystalBase :
    IsCrystalBase (S.integrable q d hu) S.isInternal A t (L X A) (classes X t) := by
  have mk_eq : ∀ {x y : X →₀ R}, (tL t (L X A)).mkQ x = (tL t (L X A)).mkQ y ↔
      x - y ∈ tL t (L X A) := (Submodule.Quotient.eq _)
  have next : ∀ {y : X →₀ R} {P : X → Prop}, IsNext t y P →
      (tL t (L X A)).mkQ y ∈ classes X t ∨ y ∈ tL t (L X A) := fun h => by
    rcases h with ⟨s', -, h⟩ | ⟨-, h⟩
    · exact .inl ⟨s', (mk_eq.2 h).symm⟩
    · exact .inr h
  refine ⟨⟨ULift.{max u v} X, Finsupp.basisSingleOne.reindex Equiv.ulift.symm, ?_⟩, ?_,
    fun i _ => S.eT_L ht hd hu hr hf i, fun i _ => S.fT_L ht hd hu hr hf i, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [L]; congr 1
    ext x; constructor
    · rintro ⟨s, rfl⟩; exact ⟨⟨s⟩, by simp⟩
    · rintro ⟨s, rfl⟩; exact ⟨s.down, by simp⟩
  · refine le_antisymm (Submodule.span_le.2 ?_) (iSup_le fun _ => inf_le_left)
    rintro _ ⟨s, rfl⟩
    exact Submodule.mem_iSup_of_mem (S.wt s)
      ⟨single_mem_L s, Finsupp.single_mem_supported R _ (show S.wt s = S.wt s from rfl)⟩
  · rintro _ ⟨s, rfl⟩
    exact ⟨S.wt s, _, single_mem_L s,
      Finsupp.single_mem_supported R _ (show S.wt s = _ from rfl), rfl⟩
  · refine Submodule.map_le_iff_le_comap.2 (Submodule.span_le.2 ?_)
    rintro _ ⟨s, rfl⟩
    exact Submodule.subset_span ⟨s, rfl⟩
  · intro c hc b
    choose σ hσ using fun b : classes X t => b.2
    have hσi : Function.Injective σ := fun b b' h => Subtype.ext (by rw [← hσ b, ← hσ b', h])
    have h1 : (tL t (L X A)).mkQ (c.sum fun b r => r • Finsupp.single (σ b) (1 : R)) = 0 := by
      rw [← hc, map_finsuppSum]
      exact Finsupp.sum_congr fun b _ =>
        ((tL t (L X A)).mkQ.map_smul (c b) _).trans (congrArg _ (hσ b))
    rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero, mem_tL_iff ht, mem_L] at h1
    have h2 := h1 (σ b)
    rw [Finsupp.smul_apply, Finsupp.sum_apply, Finsupp.sum, Finset.sum_eq_single b, smul_eq_mul,
      Finsupp.smul_apply, Finsupp.single_eq_same] at h2
    · refine ⟨⟨_, h2⟩, Subtype.ext ?_⟩
      simp [Subring.smul_def, ht]
    · intro b' _ hb'
      rw [Finsupp.smul_apply, Finsupp.single_eq_of_ne (fun e => hb' (hσi e).symm), smul_zero]
    · intro hb
      rw [Finsupp.notMem_support_iff.1 hb, zero_smul, Finsupp.zero_apply]
  · rintro i x hx ⟨s, hs⟩
    exact next (S.eT_next ht hd hu hr hf i (mk_eq.1 hs.symm))
  · rintro i x hx ⟨s, hs⟩
    exact next (S.fT_next ht hd hu hr hf i (mk_eq.1 hs.symm))
  · rintro i x hx y hy ⟨s, hs⟩ ⟨s', hs'⟩
    rcases subsingleton_or_nontrivial R with hR | hR
    · exact ⟨fun _ => congrArg _ (Subsingleton.elim _ _),
        fun _ => congrArg _ (Subsingleton.elim _ _)⟩
    · beta_reduce at hs hs'
      rw [← hs, ← hs', mk_eq, mk_eq,
        isNext_iff ht hr (fun _ _ => Flips.Low.unique)
          (S.fT_next ht hd hu hr hf i (mk_eq.1 hs.symm)),
        isNext_iff ht hr (fun _ _ => Flips.Low.unique_left)
          (S.eT_next ht hd hu hr hf i (mk_eq.1 hs'.symm))]

end Crystal

end

end SignSystem

end MisraMiwa
