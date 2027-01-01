import HeckeTemperleyLieb.MarkovColimitState
import QOU.Core.CumulantGaussianLimit
import QOU.Core.CutLimit
import QOU.Observations.QCltCut
import QOU.Observations.QCltMarkovGapFactor
import QOU.Observations.QCltMarkovCumulantsGeneral

/-!
# Every cumulant of the centred generator sum is eventually affine in `n`

Fix a Markov trace `T : MarkovTower δ ε` on the Temperley–Lieb tower (level `n` is `TL` on
`n` generators). Let `X_i = e_i − ε` and `S_n = Σ_{i<n} X_i`, and let
`mom T n k = τ_n(S_n^k)`. The classical cumulants `κ_r` of a moment sequence `m` are
defined by the moment–cumulant recursion (`kap`)

  `m_{r+1} = Σ_{j=0}^{r} C(r, j) κ_{j+1} m_{r−j}`,

which needs no division, so `K` is any field. The theorems are

* `kap_succ_sub`: **for every `r` and every `n ≥ r − 1`,
  `κ_r(S_{n+1}) − κ_r(S_n) = κ_r(S_r) − κ_r(S_{r−1})`**;
* `kap_affine`: hence **for every `r` there are `c, d` with `κ_r(S_n) = n·c + d` for all
  `n ≥ r − 1`**.

* `mom_convergesTo_gaussian`: **the central limit theorem.** For every `k`,
  `τ_n(S_n^{2k}) / n^k → v^k (2k−1)!!` with `v = δε − ε²`, over any Archimedean ordered
  field; `markovClassicalClt` packages it as the class `ClassicalClt`.

No case split on the two branches of `ε(δε − 1) = 0` is used.

## Route (the Ursell / connected-cluster route, without set partitions)

1. *Joint cumulants on words* (`cum`). For a moment functional `M` on words, the joint
   cumulant of a word `a :: l` is defined by the first-letter recursion
   `M(a :: l) = Σ_{(u, v)} κ(a :: u) · M(v)` over the `2^|l|` ways of splitting `l` into an
   ordered sub-word `u` and its complement `v` (`splits`, `cum_rec`).
2. *Mixed cumulants vanish* (`cum_eq_zero_of_split`). If `M` factorises over a
   two-colouring of the letters, `M(l) = M(l|_A) · M(l|_B)`, every word with letters of
   both colours has cumulant `0`. Induction on the length; the one combinatorial lemma is
   `sum_splits_filter`.
3. *Cluster factorisation in the tower* (`cum_M_eq_zero`). If a word avoids the index `c`
   and has letters on both sides of it, the letters below `c` and above `c` are at index
   distance `≥ 2` and commute (`e_farCommute`), and the trace of the reordered product
   factorises (`tau_prod_X_gap`). So its cumulant vanishes.
4. *Classical cumulants are sums of joint cumulants* (`Kap_eq_kap`): summing the
   recursion of step 1 over all words of length `r` gives the recursion of `kap`
   (`wsum_splits`, a Pascal-triangle count).
5. *Counting* (`Kap_split`, `D_shift`). `κ_r(S_{n+1}) − κ_r(S_n)` is the sum of the
   cumulants of the words that use the top index `n`. A word of length `r` that uses the
   top index and an index `≤ n − r` skips some index in between (pigeonhole,
   `exists_gap`), so by step 3 only words inside the top window of width `r` survive. By
   translation invariance (`tau_prod_X_shift`) that sum does not depend on `n` once the
   window fits, i.e. `n ≥ r − 1`.

Cross-check: `kap_mom_five` and `kap_mom_six` identify `kap` with the explicit formulas
`kappa5`, `kappa6` of `QCltMarkovCumulantsGeneral`, whose affine forms hold from `n = 1`
and `n = 2`. The threshold `n ≥ r − 1` here is the general one; it is not claimed sharp.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

namespace QOU.Observations.QCltMarkovCumulantsAllOrders

open Finset

/-! ## Generic: joint cumulants of words -/

section Generic

variable {ι K : Type*} [CommRing K]

/-- All splits `(u, v)` of a list into an ordered sub-list and its complement, except
`(l, [])`. -/
def splitsT : List ι → List (List ι × List ι)
  | [] => []
  | b :: l => (splitsT l).map (fun p => (b :: p.1, p.2)) ++
      ((l, []) :: splitsT l).map (fun p => (p.1, b :: p.2))

/-- All `2^|l|` splits of `l`. -/
def splits (l : List ι) : List (List ι × List ι) := (l, []) :: splitsT l

theorem splits_nil : splits ([] : List ι) = [([], [])] := rfl

theorem splits_cons (b : ι) (l : List ι) :
    splits (b :: l) = (splits l).map (fun p => (b :: p.1, p.2)) ++
      (splits l).map (fun p => (p.1, b :: p.2)) := by
  simp [splits, splitsT]

theorem length_lt_of_mem_splitsT : ∀ {l : List ι} {p : List ι × List ι},
    p ∈ splitsT l → p.1.length < l.length
  | [], p, h => by simp [splitsT] at h
  | b :: l, p, h => by
    simp only [splitsT, List.mem_append, List.mem_map, List.mem_cons] at h
    rcases h with ⟨q, hq, rfl⟩ | ⟨q, (rfl | hq), rfl⟩
    · simp [length_lt_of_mem_splitsT hq]
    · simp
    · have := length_lt_of_mem_splitsT hq; simp; omega

theorem mem_of_mem_splits : ∀ {l : List ι} {p : List ι × List ι}, p ∈ splits l →
    (∀ x ∈ p.1, x ∈ l) ∧ (∀ x ∈ p.2, x ∈ l)
  | [], p, h => by simp [splits_nil] at h; subst h; simp
  | b :: l, p, h => by
    rw [splits_cons] at h
    simp only [List.mem_append, List.mem_map] at h
    rcases h with ⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩
    · obtain ⟨h1, h2⟩ := mem_of_mem_splits hq
      refine ⟨?_, ?_⟩ <;> intro x hx <;> simp at hx ⊢
      · rcases hx with rfl | hx
        · exact Or.inl rfl
        · exact Or.inr (h1 x hx)
      · exact Or.inr (h2 x hx)
    · obtain ⟨h1, h2⟩ := mem_of_mem_splits hq
      refine ⟨?_, ?_⟩ <;> intro x hx <;> simp at hx ⊢
      · exact Or.inr (h1 x hx)
      · rcases hx with rfl | hx
        · exact Or.inl rfl
        · exact Or.inr (h2 x hx)

/-- **The joint cumulant of a word**, by the first-letter moment–cumulant recursion. -/
def cum (M : List ι → K) : List ι → K
  | [] => 0
  | a :: l => M (a :: l) -
      ((splitsT l).attach.map (fun p => cum M (a :: p.1.1) * M p.1.2)).sum
termination_by l => l.length
decreasing_by simp_wf; have := length_lt_of_mem_splitsT p.2; omega

theorem cum_nil (M : List ι → K) : cum M [] = 0 := by rw [cum]

theorem cum_cons (M : List ι → K) (a : ι) (l : List ι) :
    cum M (a :: l) = M (a :: l) - ((splitsT l).map (fun p => cum M (a :: p.1) * M p.2)).sum := by
  rw [cum]
  congr 2
  exact List.map_attach_eq_pmap.trans (by simp)

/-- **The moment–cumulant recursion.** -/
theorem cum_rec (M : List ι → K) (h0 : M [] = 1) (a : ι) (l : List ι) :
    M (a :: l) = ((splits l).map (fun p => cum M (a :: p.1) * M p.2)).sum := by
  rw [splits, List.map_cons, List.sum_cons, cum_cons, h0]
  ring


/-- Splits whose first part has only `p`-letters correspond to splits of `l.filter p`. -/
theorem sum_splits_filter (p : ι → Bool) : ∀ (l : List ι) (f : List ι → List ι → List ι → K),
    ((splits l).map (fun q => if q.1.all p then
        f q.1 (q.2.filter p) (q.2.filter (fun x => !p x)) else 0)).sum
      = ((splits (l.filter p)).map (fun q => f q.1 q.2 (l.filter (fun x => !p x)))).sum
  | [], f => by simp [splits_nil]
  | b :: l, f => by
    by_cases hb : p b = true
    · have e1 := sum_splits_filter p l (fun u w z => f (b :: u) w z)
      have e2 := sum_splits_filter p l (fun u w z => f u (b :: w) z)
      rw [List.filter_cons_of_pos hb, splits_cons, splits_cons, List.map_append,
        List.map_append, List.sum_append, List.sum_append, List.map_map, List.map_map,
        List.map_map, List.map_map]
      simp only [Function.comp_def, List.all_cons, List.filter_cons, hb, Bool.true_and,
        Bool.not_true, Bool.false_eq_true, ite_true, ite_false] at e1 e2 ⊢
      rw [e1, e2]
    · have hb' : p b = false := by simpa using hb
      have e2 := sum_splits_filter p l (fun u w z => f u w (b :: z))
      rw [List.filter_cons_of_neg hb, splits_cons, List.map_append, List.sum_append,
        List.map_map, List.map_map]
      simp only [Function.comp_def, List.all_cons, List.filter_cons, hb', Bool.false_and,
        Bool.not_false, Bool.false_eq_true, ite_true, ite_false] at e2 ⊢
      simp only [List.map_const', List.sum_replicate, smul_zero, zero_add]
      exact e2

theorem cum_eq_zero_core (M : List ι → K) (h0 : M [] = 1) (p : ι → Bool) (Q : ι → Prop)
    (hfac : ∀ l : List ι, (∀ x ∈ l, Q x) →
      M l = M (l.filter p) * M (l.filter (fun x => !p x))) :
    ∀ (n : ℕ) (a : ι) (l : List ι), l.length < n → Q a → (∀ x ∈ l, Q x) → p a = true →
      (∃ x ∈ l, p x = false) → cum M (a :: l) = 0
  | 0, _, _, h, _, _, _, _ => absurd h (Nat.not_lt_zero _)
  | n + 1, a, l, hlen, hQa, hQl, hpa, ⟨x, hxl, hpx⟩ => by
    have ih := cum_eq_zero_core M h0 p Q hfac n
    have hrec := cum_rec M h0 a l
    -- split the recursion sum by whether the cumulant's sub-word is all-`p`
    have hsplit : ((splits l).map (fun q => cum M (a :: q.1) * M q.2)).sum
        = ((splits l).map (fun q => if q.1.all p then cum M (a :: q.1) * M q.2 else 0)).sum
          + ((splits l).map (fun q => if q.1.all p then 0 else cum M (a :: q.1) * M q.2)).sum := by
      rw [← List.sum_map_add]
      congr 1
      exact List.map_congr_left (fun q _ => by split_ifs <;> simp)
    -- the mixed part is just `cum M (a :: l)`
    have hall : l.all p = false := by
      rw [Bool.eq_false_iff]; intro h
      have := List.all_eq_true.mp h x hxl; rw [hpx] at this; exact Bool.false_ne_true this
    have hmixed : ((splits l).map
        (fun q => if q.1.all p then 0 else cum M (a :: q.1) * M q.2)).sum = cum M (a :: l) := by
      rw [splits, List.map_cons, List.sum_cons, hall, if_neg (by simp), h0, mul_one]
      have : ((splitsT l).map
          (fun q => if q.1.all p then 0 else cum M (a :: q.1) * M q.2)).sum = 0 := by
        refine List.sum_eq_zero (fun z hz => ?_)
        obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hz
        split_ifs with hq1
        · rfl
        · have hlt := length_lt_of_mem_splitsT hq
          have hsub := (mem_of_mem_splits (List.mem_cons_of_mem _ hq)).1
          obtain ⟨y, hy, hpy⟩ : ∃ y ∈ q.1, p y = false := by
            by_contra hc; push_neg at hc
            exact hq1 (List.all_eq_true.mpr (fun y hy => by simpa using hc y hy))
          rw [ih a q.1 (by omega) hQa (fun z hz => hQl z (hsub z hz)) hpa ⟨y, hy, hpy⟩,
            zero_mul]
      rw [this, add_zero]
    -- the all-`p` part is `M(a :: l)` by factorisation
    have hpure : ((splits l).map
        (fun q => if q.1.all p then cum M (a :: q.1) * M q.2 else 0)).sum = M (a :: l) := by
      have h1 : ((splits l).map
          (fun q => if q.1.all p then cum M (a :: q.1) * M q.2 else 0)).sum
          = ((splits l).map (fun q => if q.1.all p then
              (fun u w z => cum M (a :: u) * (M w * M z)) q.1 (q.2.filter p)
                (q.2.filter (fun x => !p x)) else 0)).sum := by
        congr 1
        refine List.map_congr_left (fun q hq => ?_)
        split_ifs
        · rw [hfac q.2 (fun z hz => hQl z ((mem_of_mem_splits hq).2 z hz))]
        · rfl
      rw [h1, sum_splits_filter p l (fun u w z => cum M (a :: u) * (M w * M z))]
      have h2 : ((splits (l.filter p)).map (fun q =>
            cum M (a :: q.1) * (M q.2 * M (l.filter (fun x => !p x))))).sum
          = M (a :: l.filter p) * M (l.filter (fun x => !p x)) := by
        rw [cum_rec M h0 a (l.filter p), ← List.sum_map_mul_right]
        congr 1
        exact List.map_congr_left (fun q _ => by ring)
      rw [h2, hfac (a :: l) (by
          intro z hz; rcases List.mem_cons.mp hz with rfl | hz
          · exact hQa
          · exact hQl z hz),
        List.filter_cons_of_pos hpa, List.filter_cons_of_neg (by simp [hpa])]
    rw [hsplit, hpure, hmixed] at hrec
    linear_combination -hrec

/-- **Mixed joint cumulants vanish.** If `M` factorises over a two-colouring `p` of the
admissible letters, every admissible word with letters of both colours has cumulant `0`. -/
theorem cum_eq_zero_of_split (M : List ι → K) (h0 : M [] = 1) (p : ι → Bool) (Q : ι → Prop)
    (hfac : ∀ l : List ι, (∀ x ∈ l, Q x) →
      M l = M (l.filter p) * M (l.filter (fun x => !p x)))
    (l : List ι) (hQ : ∀ x ∈ l, Q x) (h1 : ∃ x ∈ l, p x = true) (h2 : ∃ x ∈ l, p x = false) :
    cum M l = 0 := by
  match l, hQ, h1, h2 with
  | [], _, ⟨_, hx, _⟩, _ => simp at hx
  | a :: l, hQ, ⟨x, hx, hpx⟩, ⟨y, hy, hpy⟩ =>
    have hQa := hQ a (List.mem_cons_self ..)
    have hQl : ∀ z ∈ l, Q z := fun z hz => hQ z (List.mem_cons_of_mem _ hz)
    cases hpa : p a with
    | true =>
      have hy' : y ∈ l := by
        rcases List.mem_cons.mp hy with rfl | hy
        · rw [hpa] at hpy; exact absurd hpy (by simp)
        · exact hy
      exact cum_eq_zero_core M h0 p Q hfac _ a l (Nat.lt_succ_self _) hQa hQl hpa ⟨y, hy', hpy⟩
    | false =>
      have hx' : x ∈ l := by
        rcases List.mem_cons.mp hx with rfl | hx
        · rw [hpa] at hpx; exact absurd hpx (by simp)
        · exact hx
      refine cum_eq_zero_core M h0 (fun z => !p z) Q (fun l hl => ?_) _ a l
        (Nat.lt_succ_self _) hQa hQl (by simp [hpa]) ⟨x, hx', by simp [hpx]⟩
      rw [hfac l hl, mul_comm]
      simp only [Bool.not_not]

/-! ### Sums over all words of a given length -/

variable [Fintype ι]

/-- The sum of `f` over all words of length `r`. -/
def wsum : ℕ → (List ι → K) → K
  | 0, f => f []
  | r + 1, f => ∑ b, wsum r (fun l => f (b :: l))

theorem wsum_succ (r : ℕ) (f : List ι → K) :
    wsum (r + 1) f = ∑ b, wsum r (fun l => f (b :: l)) := rfl

theorem wsum_congr : ∀ (r : ℕ) {f g : List ι → K}, (∀ l, l.length = r → f l = g l) →
    wsum r f = wsum r g
  | 0, f, g, h => h [] rfl
  | r + 1, f, g, h => Finset.sum_congr rfl (fun b _ =>
      wsum_congr r (fun l hl => h (b :: l) (by simp [hl])))

theorem wsum_eq_zero (r : ℕ) {f : List ι → K} (h : ∀ l, l.length = r → f l = 0) :
    wsum r f = 0 := by
  have : wsum r f = wsum r (fun _ => (0 : K)) := wsum_congr r h
  rw [this]
  clear h this
  induction r with
  | zero => rfl
  | succ r ih => simp [wsum_succ, ih]

theorem wsum_add : ∀ (r : ℕ) (f g : List ι → K),
    wsum r (fun l => f l + g l) = wsum r f + wsum r g
  | 0, _, _ => rfl
  | r + 1, f, g => by
    simp only [wsum_succ, wsum_add r, Finset.sum_add_distrib]

theorem wsum_mul_left : ∀ (r : ℕ) (c : K) (f : List ι → K),
    wsum r (fun l => c * f l) = c * wsum r f
  | 0, _, _ => rfl
  | r + 1, c, f => by
    simp only [wsum_succ, wsum_mul_left r, Finset.mul_sum]

theorem wsum_mul_right (r : ℕ) (c : K) (f : List ι → K) :
    wsum r (fun l => f l * c) = wsum r f * c := by
  rw [mul_comm, ← wsum_mul_left]; exact wsum_congr r (fun _ _ => mul_comm _ _)

theorem wsum_sum {β : Type*} (s : Finset β) : ∀ (r : ℕ) (f : β → List ι → K),
    wsum r (fun l => ∑ b ∈ s, f b l) = ∑ b ∈ s, wsum r (f b)
  | 0, _ => rfl
  | r + 1, f => by
    simp only [wsum_succ, wsum_sum s r]
    exact Finset.sum_comm

/-- Reindex a word sum along an injection when `f` vanishes off its range. -/
theorem wsum_reindex {α : Type*} [Fintype α] (g : α → ι) (hg : Function.Injective g) :
    ∀ (r : ℕ) (f : List ι → K),
      (∀ l : List ι, l.length = r → (∃ x ∈ l, x ∉ Set.range g) → f l = 0) →
      wsum r f = wsum r (fun l : List α => f (l.map g))
  | 0, _, _ => rfl
  | r + 1, f, hf => by
    rw [wsum_succ, wsum_succ]
    symm
    refine Fintype.sum_of_injective g hg _ _ (fun b hb => ?_) (fun a => ?_)
    · exact wsum_eq_zero r (fun l hl => hf (b :: l) (by simp [hl])
        ⟨b, List.mem_cons_self .., hb⟩)
    · exact (wsum_reindex g hg r (fun l => f (g a :: l)) (fun l hl ⟨x, hx, hxr⟩ =>
        hf (g a :: l) (by simp [hl]) ⟨x, List.mem_cons_of_mem _ hx, hxr⟩)).symm

/-- **Counting splits over all words.** Each pair `(u, v)` with `|u| = j`, `|v| = k`
arises from `C(j + k, j)` words. -/
theorem wsum_splits : ∀ (r : ℕ) (G : List ι → List ι → K),
    wsum r (fun l => ((splits l).map (fun p => G p.1 p.2)).sum)
      = ∑ p ∈ Finset.antidiagonal r,
          (r.choose p.1 : K) * wsum p.1 (fun u => wsum p.2 (fun v => G u v))
  | 0, G => by simp [wsum, splits_nil]
  | r + 1, G => by
    rw [wsum_succ]
    have step : ∀ b : ι, wsum r (fun l => ((splits (b :: l)).map (fun p => G p.1 p.2)).sum)
        = ∑ p ∈ Finset.antidiagonal r, (r.choose p.1 : K) *
            (wsum p.1 (fun u => wsum p.2 (fun v => G (b :: u) v))
              + wsum p.1 (fun u => wsum p.2 (fun v => G u (b :: v)))) := by
      intro b
      have e : ∀ l : List ι, ((splits (b :: l)).map (fun p => G p.1 p.2)).sum
          = ((splits l).map (fun p => G (b :: p.1) p.2)).sum
            + ((splits l).map (fun p => G p.1 (b :: p.2))).sum := by
        intro l
        rw [splits_cons, List.map_append, List.sum_append, List.map_map, List.map_map]
        rfl
      rw [wsum_congr r (fun l _ => e l), wsum_add, wsum_splits r (fun u v => G (b :: u) v),
        wsum_splits r (fun u v => G u (b :: v)),
        ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl (fun p _ => by ring)
    rw [Finset.sum_congr rfl (fun b _ => step b), Finset.sum_comm]
    simp only [mul_add, Finset.sum_add_distrib]
    -- `Σ_b wsum j (H (b :: ·)) = wsum (j+1) H`, and `Σ_b` passes inside `wsum j`
    have hA : ∀ p : ℕ × ℕ, ∑ b, wsum p.1 (fun u => wsum p.2 (fun v => G (b :: u) v))
        = wsum (p.1 + 1) (fun u => wsum p.2 (fun v => G u v)) := fun p => rfl
    have hB : ∀ p : ℕ × ℕ, ∑ b, wsum p.1 (fun u => wsum p.2 (fun v => G u (b :: v)))
        = wsum p.1 (fun u => wsum (p.2 + 1) (fun v => G u v)) := fun p => by
      rw [← wsum_sum]; rfl
    simp only [← Finset.mul_sum, hA, hB]
    set A : ℕ → ℕ → K := fun j k => wsum j (fun u => wsum k (fun v => G u v)) with hAdef
    show (∑ p ∈ antidiagonal r, (r.choose p.1 : K) * A (p.1 + 1) p.2)
        + (∑ p ∈ antidiagonal r, (r.choose p.1 : K) * A p.1 (p.2 + 1))
      = ∑ p ∈ antidiagonal (r + 1), ((r + 1).choose p.1 : K) * A p.1 p.2
    have s1 := Finset.Nat.sum_antidiagonal_succ (n := r)
      (f := fun p : ℕ × ℕ => ((r + 1).choose p.1 : K) * A p.1 p.2)
    have s2 := Finset.Nat.sum_antidiagonal_succ (n := r)
      (f := fun p : ℕ × ℕ => (r.choose p.1 : K) * A p.1 p.2)
    have s3 := Finset.Nat.sum_antidiagonal_succ' (n := r)
      (f := fun p : ℕ × ℕ => (r.choose p.1 : K) * A p.1 p.2)
    simp only [Nat.choose_succ_succ, Nat.cast_add, add_mul, Finset.sum_add_distrib,
      Nat.choose_zero_right, Nat.choose_succ_self, Nat.cast_zero, zero_mul, zero_add,
      Nat.cast_one, one_mul] at s1 s2 s3
    rw [s1, ← s3, s2]
    ring

end Generic

/-! ## Classical cumulants of a moment sequence -/

section Classical

variable {K : Type*} [CommRing K]

/-- **Classical cumulants** of a moment sequence `m` (with `m 0 = 1`), by the recursion
`m_{r+1} = Σ_{j=0}^{r} C(r, j) κ_{j+1} m_{r−j}`. -/
def kap (m : ℕ → K) : ℕ → K
  | 0 => 0
  | r + 1 => m (r + 1) - ∑ j : Fin r, (r.choose j : K) * kap m (j + 1) * m (r - j)
decreasing_by exact Nat.succ_lt_succ j.isLt

theorem kap_zero (m : ℕ → K) : kap m 0 = 0 := by rw [kap]

theorem kap_succ (m : ℕ → K) (r : ℕ) :
    kap m (r + 1) = m (r + 1) - ∑ j : Fin r, (r.choose j : K) * kap m (j + 1) * m (r - j) := by
  rw [kap]

theorem kap_two (m : ℕ → K) : kap m 2 = m 2 - m 1 ^ 2 := by
  rw [kap_succ, Fin.sum_univ_one, kap_succ]; simp; ring

/-- `kap` is the unique solution of the moment–cumulant recursion. -/
theorem kap_eq_of_rec (m W : ℕ → K) (hW0 : W 0 = 0) (hm0 : m 0 = 1)
    (h : ∀ r, m (r + 1) = ∑ p ∈ antidiagonal r, (r.choose p.1 : K) * W (p.1 + 1) * m p.2) :
    ∀ r, kap m r = W r := by
  intro r
  induction r using Nat.strong_induction_on with
  | _ r ih =>
    match r, ih with
    | 0, _ => rw [kap_zero, hW0]
    | r + 1, ih =>
      rw [kap_succ, h r, Finset.Nat.sum_antidiagonal_eq_sum_range_succ
          (fun i j => (r.choose i : K) * W (i + 1) * m j), Finset.sum_range_succ,
        Nat.choose_self, Nat.sub_self, hm0, Finset.sum_range]
      simp only [Nat.cast_one, one_mul, mul_one]
      rw [Finset.sum_congr rfl (fun (j : Fin r) _ =>
        show (r.choose j : K) * kap m (j + 1) * m (r - j) = (r.choose j : K) * W (j + 1) * m (r - j)
        by rw [ih (j + 1) (by omega)])]
      ring

end Classical



/-! ## Generic: naturality of `cum` and products over a two-colouring -/

section Naturality

variable {α β K : Type*} [CommRing K]

theorem splitsT_map (g : α → β) : ∀ l : List α,
    splitsT (l.map g) = (splitsT l).map (fun p => (p.1.map g, p.2.map g))
  | [] => rfl
  | b :: l => by
    simp only [List.map_cons, splitsT, splitsT_map g l, List.map_append, List.map_map,
      Function.comp_def, List.map_nil]

theorem cum_map_aux (g : α → β) (M' : List β → K) : ∀ (n : ℕ) (l : List α), l.length < n →
    cum M' (l.map g) = cum (fun u => M' (u.map g)) l
  | 0, _, h => absurd h (Nat.not_lt_zero _)
  | n + 1, [], _ => by simp only [List.map_nil, cum_nil]
  | n + 1, a :: l, h => by
    rw [List.map_cons, cum_cons, cum_cons, splitsT_map, List.map_map, List.map_cons]
    congr 2
    refine List.map_congr_left (fun q hq => ?_)
    have hlt := length_lt_of_mem_splitsT hq
    simp only [Function.comp_def, List.length_cons] at h ⊢
    rw [← List.map_cons, cum_map_aux g M' n (a :: q.1) (by simp; omega)]

/-- **Naturality of the joint cumulant** under a relabelling of letters. -/
theorem cum_map (g : α → β) (M' : List β → K) (l : List α) :
    cum M' (l.map g) = cum (fun u => M' (u.map g)) l :=
  cum_map_aux g M' _ l (Nat.lt_succ_self _)

/-- A product over a word splits into its two colour classes when letters of different
colours commute. -/
theorem prod_map_filter {M' : Type*} [Monoid M'] (f : α → M') (p : α → Bool) : ∀ l : List α,
    (∀ x ∈ l, ∀ y ∈ l, p x = true → p y = false → Commute (f x) (f y)) →
    (l.map f).prod = ((l.filter p).map f).prod * ((l.filter (fun x => !p x)).map f).prod
  | [], _ => by simp
  | b :: l, h => by
    have ih := prod_map_filter f p l (fun x hx y hy =>
      h x (List.mem_cons_of_mem _ hx) y (List.mem_cons_of_mem _ hy))
    cases hb : p b with
    | true =>
      simp only [List.filter_cons, hb, ite_true, Bool.not_true, Bool.false_eq_true, ite_false,
        List.map_cons, List.prod_cons, ih, mul_assoc]
    | false =>
      simp only [List.filter_cons, hb, ite_true, Bool.not_false, Bool.false_eq_true, ite_false,
        List.map_cons, List.prod_cons, ih, ← mul_assoc]
      congr 1
      refine (Commute.list_prod_right _ _ (fun z hz => ?_)).eq
      obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hz
      rw [List.mem_filter] at hx
      exact (h x (List.mem_cons_of_mem _ hx.1) b (List.mem_cons_self ..) hx.2 hb).symm

theorem exists_map_eq (f : α → β) : ∀ l : List β, (∀ x ∈ l, ∃ y, f y = x) →
    ∃ l' : List α, l'.map f = l
  | [], _ => ⟨[], rfl⟩
  | b :: l, h => by
    obtain ⟨y, hy⟩ := h b (List.mem_cons_self ..)
    obtain ⟨l', hl'⟩ := exists_map_eq f l (fun x hx => h x (List.mem_cons_of_mem _ hx))
    exact ⟨y :: l', by simp [hy, hl']⟩

end Naturality

/-- **Pigeonhole.** A word that contains `a` and `b` with `b − a ≥ |l|` skips some index
strictly between them. -/
theorem exists_gap {N : ℕ} (l : List (Fin N)) (a b : Fin N) (ha : a ∈ l) (hb : b ∈ l)
    (hab : a.val + l.length ≤ b.val) : ∃ c, a.val < c ∧ c < b.val ∧ ∀ x ∈ l, x.val ≠ c := by
  by_contra hcon
  push_neg at hcon
  have hsub : Finset.Icc a.val b.val ⊆ (l.map Fin.val).toFinset := by
    intro c hc
    rw [Finset.mem_Icc] at hc
    rw [List.mem_toFinset, List.mem_map]
    rcases eq_or_lt_of_le hc.1 with h | h
    · exact ⟨a, ha, h⟩
    rcases eq_or_lt_of_le hc.2 with h' | h'
    · exact ⟨b, hb, h'.symm⟩
    exact hcon c h h'
  have h1 := Finset.card_le_card hsub
  rw [Nat.card_Icc] at h1
  have h2 := List.toFinset_card_le (l.map Fin.val)
  rw [List.length_map] at h2
  omega

/-! ## The Temperley–Lieb tower -/

section Tower

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLCable QOU.Observations.QCltMarkovSecondMoment
open QOU.Observations.QCltMarkovShift QOU.Observations.QCltMarkovGapFactor
open QOU.Observations.QCltMarkovCumulants QOU.Observations.QCltMarkovCumulantsGeneral

variable {K : Type*} [CommRing K] {δ ε : K} (T : MarkovTower δ ε)

/-- The joint-moment functional of level `N`: `M(i₁ ⋯ i_k) = τ_N(X_{i₁} ⋯ X_{i_k})`. -/
noncomputable def M (N : ℕ) (l : List (Fin N)) : K := T.τ N ((l.map (X (δ := δ) ε)).prod)

theorem M_nil (N : ℕ) : M T N [] = 1 := by simp [M, tau_one]

theorem wsum_M_mul (N : ℕ) : ∀ (r : ℕ) (c : TLFin K δ N),
    wsum r (fun l => T.τ N (c * (l.map (X (δ := δ) ε)).prod)) = T.τ N (c * S (δ := δ) ε N ^ r)
  | 0, c => by simp [wsum]
  | r + 1, c => by
    rw [wsum_succ]
    simp only [List.map_cons, List.prod_cons, ← mul_assoc]
    simp only [wsum_M_mul N r]
    rw [pow_succ', ← mul_assoc, S, Finset.mul_sum, Finset.sum_mul, map_sum]

/-- The word sum of the joint moments is the moment of `S_N`. -/
theorem wsum_M (N r : ℕ) : wsum r (M T N) = mom T N r := by
  have := wsum_M_mul T N r 1
  simp only [one_mul] at this
  exact this

/-- `X_i` and `X_j` commute when `j ≥ i + 2`. -/
theorem commute_X {N : ℕ} (i j : Fin N) (h : i.val + 2 ≤ j.val) :
    Commute (X (δ := δ) ε i) (X ε j) := by
  have hc : Commute (gen (δ := δ) i) (gen j) :=
    commute_e (by simp only [adjFin]; omega)
  exact (hc.sub_right (Algebra.commute_algebraMap_right ε _)).sub_left
    (Algebra.commute_algebraMap_left ε _)

/-- Factorisation of the trace of a low word times a high word. -/
theorem tau_split (n m : ℕ) (l₁ l₂ : List (Fin (n + m + 1)))
    (h₁ : ∀ x ∈ l₁, x.val ≤ n) (h₂ : ∀ x ∈ l₂, n + 1 ≤ x.val) :
    T.τ (n + m + 1) ((l₁.map (X (δ := δ) ε)).prod * (l₂.map (X (δ := δ) ε)).prod)
      = T.τ (n + m + 1) ((l₁.map (X (δ := δ) ε)).prod)
          * T.τ (n + m + 1) ((l₂.map (X (δ := δ) ε)).prod) := by
  obtain ⟨a, rfl⟩ := exists_map_eq
    (fun i : Fin (n + 1) => (Fin.castLE (by omega) i : Fin (n + m + 1))) l₁
    (fun x hx => ⟨⟨x, by have := h₁ x hx; omega⟩, Fin.ext rfl⟩)
  obtain ⟨b, rfl⟩ := exists_map_eq (shIdx (m := m) n) l₂
    (fun x hx => ⟨⟨x - (n + 1), by have := h₂ x hx; have := x.isLt; omega⟩,
      Fin.ext (by simp only [shIdx]; have := h₂ x hx; omega)⟩)
  have g := tau_prod_X_gap T n m a b
  have g1 := tau_prod_X_gap T n m a []
  have g2 := tau_prod_X_gap T n m [] b
  simp only [List.map_nil, List.prod_nil, mul_one, one_mul, tau_one] at g1 g2
  simp only [List.map_map, Function.comp_def]
  rw [g, g1, g2]

/-- The joint moments factorise across an index `n + 1` that the word avoids. -/
theorem M_factor (n m : ℕ) (l : List (Fin (n + m + 1))) (hl : ∀ x ∈ l, x.val ≠ n + 1) :
    M T (n + m + 1) l
      = M T (n + m + 1) (l.filter (fun x => decide (x.val < n + 1)))
        * M T (n + m + 1) (l.filter (fun x => !decide (x.val < n + 1))) := by
  unfold M
  rw [prod_map_filter (X (δ := δ) ε) (fun x => decide (x.val < n + 1)) l (fun x hx y hy hpx hpy =>
    commute_X x y (by
      have := hl y hy
      simp only [decide_eq_true_eq, decide_eq_false_iff_not] at hpx hpy
      omega))]
  refine tau_split T n m _ _ (fun x hx => ?_) (fun x hx => ?_)
  · rw [List.mem_filter] at hx; simp only [decide_eq_true_eq] at hx; omega
  · rw [List.mem_filter] at hx; simp only [Bool.not_eq_true', decide_eq_false_iff_not] at hx
    omega

/-- **Cluster property.** A word that avoids the index `c` and has letters on both sides of
it has joint cumulant `0`. -/
theorem cum_M_eq_zero (N : ℕ) (l : List (Fin N)) (c : ℕ) (hc : ∀ x ∈ l, x.val ≠ c)
    (hlo : ∃ x ∈ l, x.val < c) (hhi : ∃ x ∈ l, c < x.val) : cum (M T N) l = 0 := by
  obtain ⟨x, hx, hxc⟩ := hlo
  obtain ⟨y, hy, hyc⟩ := hhi
  have hyN := y.isLt
  obtain ⟨n, m, rfl, rfl⟩ : ∃ n m, N = n + m + 1 ∧ c = n + 1 :=
    ⟨c - 1, N - c, by omega, by omega⟩
  exact cum_eq_zero_of_split (M T (n + m + 1)) (M_nil T _) (fun x => decide (x.val < n + 1))
    (fun x => x.val ≠ n + 1) (fun l hl => M_factor T n m l hl) l hc
    ⟨x, hx, by simpa using hxc⟩ ⟨y, hy, by simp; omega⟩

theorem incl_X (n : ℕ) (i : Fin n) :
    incl δ n (X (δ := δ) ε i) = X (δ := δ) ε (Fin.castSucc i) := by
  rw [X, X, map_sub, AlgHom.commutes, gen, gen, incl_e]

theorem M_castSucc (n : ℕ) (l : List (Fin n)) : M T (n + 1) (l.map Fin.castSucc) = M T n l := by
  unfold M
  rw [List.map_map]
  have : (l.map (X (δ := δ) ε ∘ Fin.castSucc)).prod = incl δ n ((l.map (X (δ := δ) ε)).prod) := by
    rw [map_list_prod, List.map_map]
    congr 1
    exact List.map_congr_left (fun i _ => (incl_X n i).symm)
  rw [this, T.tr_incl]

theorem M_sh (n m : ℕ) (l : List (Fin m)) : M T (n + m + 1) (l.map (shIdx n)) = M T m l := by
  unfold M
  rw [List.map_map]
  exact tau_prod_X_shift T n m l

theorem shIdx_injective (n m : ℕ) : Function.Injective (shIdx (m := m) n) := fun a b h => by
  have := congrArg Fin.val h
  simp only [shIdx] at this
  exact Fin.ext (by omega)

/-- `κ_r(S_N)` written as the sum of the joint cumulants of all words of length `r`. -/
noncomputable def Kap (N r : ℕ) : K := wsum r (cum (M T N))

/-- The sum of the joint cumulants of the words of length `r` on level `n + 1` that use the
top index `n`. -/
noncomputable def D (r n : ℕ) : K :=
  wsum r (fun l : List (Fin (n + 1)) => if Fin.last n ∈ l then cum (M T (n + 1)) l else 0)

/-- **Classical cumulants are word sums of joint cumulants**: `κ_r(S_N) = Σ_{|w| = r} κ(w)`. -/
theorem Kap_eq_kap (N r : ℕ) : Kap T N r = kap (mom T N) r := by
  refine (kap_eq_of_rec (mom T N) (Kap T N) (by simp [Kap, wsum, cum_nil]) (mom_zero T N)
    (fun r => ?_) r).symm
  have step : ∀ a : Fin N, wsum r (fun l => M T N (a :: l))
      = ∑ p ∈ antidiagonal r, (r.choose p.1 : K) *
          wsum p.1 (fun u => cum (M T N) (a :: u)) * mom T N p.2 := by
    intro a
    rw [wsum_congr r (fun l _ => cum_rec (M T N) (M_nil T N) a l),
      wsum_splits r (fun u v => cum (M T N) (a :: u) * M T N v)]
    refine Finset.sum_congr rfl (fun p _ => ?_)
    have : ∀ u, wsum p.2 (fun v => cum (M T N) (a :: u) * M T N v)
        = cum (M T N) (a :: u) * mom T N p.2 := fun u => by
      rw [wsum_mul_left, wsum_M]
    rw [wsum_congr p.1 (fun u _ => this u), wsum_mul_right]
    ring
  rw [← wsum_M T N (r + 1), wsum_succ, Finset.sum_congr rfl (fun a _ => step a),
    Finset.sum_comm]
  refine Finset.sum_congr rfl (fun p _ => ?_)
  rw [Kap, wsum_succ, ← Finset.sum_mul, ← Finset.mul_sum]

/-- `κ_r(S_{n+1}) = κ_r(S_n) + D_r(n)`: only words using the top index are new. -/
theorem Kap_split (n r : ℕ) : Kap T (n + 1) r = Kap T n r + D T r n := by
  unfold Kap D
  have e : ∀ l : List (Fin (n + 1)), cum (M T (n + 1)) l
      = (if Fin.last n ∈ l then 0 else cum (M T (n + 1)) l)
        + (if Fin.last n ∈ l then cum (M T (n + 1)) l else 0) := by
    intro l; split_ifs <;> simp
  rw [wsum_congr r (fun l _ => e l), wsum_add]
  congr 1
  rw [wsum_reindex Fin.castSucc (Fin.castSucc_injective n) r _ (fun l _ ⟨x, hx, hxr⟩ => ?_)]
  · refine wsum_congr r (fun l _ => ?_)
    rw [if_neg (by
        rw [List.mem_map]; rintro ⟨a, _, ha⟩; exact (Fin.castSucc_lt_last a).ne ha),
      cum_map, show (fun u => M T (n + 1) (u.map Fin.castSucc)) = M T n from
        funext (M_castSucc T n)]
  · have hxl : x = Fin.last n := by
      by_contra h; exact hxr ⟨x.castPred h, Fin.castSucc_castPred x h⟩
    rw [if_pos (hxl ▸ hx)]

/-- **The new-word sum is translation invariant** once the top window of width `r` fits. -/
theorem D_shift (n r : ℕ) : D T (r + 1) (n + (r + 1)) = D T (r + 1) r := by
  unfold D
  rw [wsum_reindex (shIdx (m := r + 1) n) (shIdx_injective n (r + 1)) (r + 1) _
    (fun l hl ⟨x, hx, hxr⟩ => ?_)]
  · refine wsum_congr (r + 1) (fun l _ => ?_)
    have hlast : (Fin.last (n + (r + 1))) = shIdx n (Fin.last r) :=
      Fin.ext (by simp only [shIdx, Fin.val_last]; omega)
    have hmem : shIdx n (Fin.last r) ∈ l.map (shIdx n) ↔ Fin.last r ∈ l :=
      List.mem_map_of_injective (shIdx_injective n (r + 1))
    simp only [hlast]
    by_cases h : Fin.last r ∈ l
    · rw [if_pos (hmem.mpr h), if_pos h, cum_map,
        show (fun u => M T (n + (r + 1) + 1) (u.map (shIdx n))) = M T (r + 1) from
          funext (M_sh T n (r + 1))]
    · rw [if_neg (mt hmem.mp h), if_neg h]
  · split_ifs with hlast
    · have hxv : x.val ≤ n := by
        by_contra h
        exact hxr ⟨⟨x.val - (n + 1), by have := x.isLt; omega⟩,
          Fin.ext (by simp only [shIdx]; omega)⟩
      obtain ⟨c, h1, h2, h3⟩ := exists_gap l x (Fin.last _) hx hlast
        (by rw [hl, Fin.val_last]; omega)
      exact cum_M_eq_zero T _ l c h3 ⟨x, hx, h1⟩ ⟨_, hlast, h2⟩
    · rfl

theorem D_const (r n : ℕ) (h : r ≤ n) : D T (r + 1) n = D T (r + 1) r := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  cases k with
  | zero => rfl
  | succ k => rw [show r + (k + 1) = k + (r + 1) by omega]; exact D_shift T k r

/-- **Every cumulant has an `n`-independent increment from `n = r − 1` on.** For every
`r` and every `n ≥ r − 1`,
`κ_r(S_{n+1}) − κ_r(S_n) = κ_r(S_r) − κ_r(S_{r−1})`. -/
theorem kap_succ_sub (r n : ℕ) (h : r ≤ n + 1) :
    kap (mom T (n + 1)) r - kap (mom T n) r = kap (mom T r) r - kap (mom T (r - 1)) r := by
  rcases r with _ | r
  · simp [kap_zero]
  · rw [← Kap_eq_kap, ← Kap_eq_kap, ← Kap_eq_kap, ← Kap_eq_kap, Nat.add_sub_cancel,
      Kap_split T n, Kap_split T r, D_const T r n (by omega)]
    ring

/-- **Every cumulant of `S_n` is affine in `n` for `n ≥ r − 1`.** -/
theorem kap_affine (r : ℕ) :
    ∃ c d : K, ∀ n : ℕ, r ≤ n + 1 → kap (mom T n) r = n * c + d := by
  set c := kap (mom T r) r - kap (mom T (r - 1)) r
  refine ⟨c, kap (mom T (r - 1)) r - ((r - 1 : ℕ) : K) * c, fun n hn => ?_⟩
  induction n, (show r - 1 ≤ n by omega) using Nat.le_induction with
  | base => ring
  | succ n hn' ih =>
    have := kap_succ_sub T r n (by omega)
    rw [ih (by omega)] at this
    push_cast
    linear_combination this

/-! ### Cross-checks against the explicit low-order formulas -/

theorem kap_one (m : ℕ → K) : kap m 1 = m 1 := by rw [kap_succ]; simp

theorem kap_three (m : ℕ → K) : kap m 3 = m 3 - 3 * m 2 * m 1 + 2 * m 1 ^ 3 := by
  rw [kap_succ]; simp [Fin.sum_univ_succ, kap_one, kap_two]; ring

theorem kap_four (m : ℕ → K) :
    kap m 4 = m 4 - 4 * m 3 * m 1 - 3 * m 2 ^ 2 + 12 * m 2 * m 1 ^ 2 - 6 * m 1 ^ 4 := by
  rw [kap_succ]; simp [Fin.sum_univ_succ, kap_one, kap_two, kap_three, Nat.choose]; ring

theorem kap_five (m : ℕ → K) :
    kap m 5 = m 5 - 5 * m 4 * m 1 - 10 * m 3 * m 2 + 20 * m 3 * m 1 ^ 2
      + 30 * m 2 ^ 2 * m 1 - 60 * m 2 * m 1 ^ 3 + 24 * m 1 ^ 5 := by
  rw [kap_succ]; simp [Fin.sum_univ_succ, kap_one, kap_two, kap_three, kap_four, Nat.choose]
  ring

theorem kap_six (m : ℕ → K) :
    kap m 6 = m 6 - 6 * m 1 * m 5 - 15 * m 2 * m 4 + 30 * m 1 ^ 2 * m 4 - 10 * m 3 ^ 2
      + 120 * m 1 * m 2 * m 3 - 120 * m 1 ^ 3 * m 3 + 30 * m 2 ^ 3 - 270 * m 1 ^ 2 * m 2 ^ 2
      + 360 * m 1 ^ 4 * m 2 - 120 * m 1 ^ 6 := by
  rw [kap_succ]
  simp [Fin.sum_univ_succ, kap_one, kap_two, kap_three, kap_four, kap_five, Nat.choose]
  ring

/-- Cross-check: `kap` reproduces `kappa5` of `QCltMarkovCumulantsGeneral`. -/
theorem kap_mom_five (n : ℕ) : kap (mom T n) 5 = kappa5 T n := by
  rw [kap_five, kappa5]

/-- Cross-check: `kap` reproduces `kappa6` of `QCltMarkovCumulantsGeneral`. -/
theorem kap_mom_six (n : ℕ) : kap (mom T n) 6 = kappa6 T n := by
  rw [kap_six, kappa6]

/-! ## The central limit theorem

Linear cumulants force Gaussian moments (`CumulantGaussianLimit.grows_error`), so the
normalised moments of `S_n` tend to those of a Gaussian of variance `δε − ε²`. -/

open AlgebraTowerColimit QOU.Core.CutLimit QOU.Core.QGaussianMoments
open QOU.Core.CumulantGaussianLimit QOU.Observations.QCltCut

/-- The moment–cumulant recursion with every term on one side. -/
theorem mom_rec (n r : ℕ) : mom T n (r + 1)
    = ∑ j ∈ Finset.range (r + 1),
      (r.choose j : K) * kap (mom T n) (j + 1) * mom T n (r - j) := by
  rw [Finset.sum_range_succ, Nat.sub_self, mom_zero, Nat.choose_self, kap_succ (mom T n) r,
    ← Fin.sum_univ_eq_sum_range
      (fun j => (r.choose j : K) * kap (mom T n) (j + 1) * mom T n (r - j)) r]
  push_cast
  ring

end Tower

section Clt

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLCable QOU.Observations.QCltMarkovSecondMoment
open QOU.Observations.QCltMarkovShift QOU.Observations.QCltMarkovGapFactor
open QOU.Observations.QCltMarkovCumulants QOU.Observations.QCltMarkovCumulantsGeneral
open AlgebraTowerColimit QOU.Core.CutLimit QOU.Core.QGaussianMoments
open QOU.Core.CumulantGaussianLimit QOU.Observations.QCltCut

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [DenselyOrdered K]
  [Algebra ℚ K] {δ ε : K} (T : MarkovTower δ ε)

/-- Relative-rate convergence for `a n * Ring.inverse (b n)` over an ordered commutative ring
when every `b n` (`n ≥ 1`) is a positive unit. -/
private theorem convergesTo_mul_inv_of_rate [Archimedean K] {a b : ℕ → K} {L C : K}
    (hb_pos : ∀ n : ℕ, 1 ≤ n → 0 < b n)
    (hb_unit : ∀ n : ℕ, 1 ≤ n → IsUnit (b n))
    (h : ∀ n : ℕ, 1 ≤ n → (n : K) * |a n - L * b n| ≤ C * b n) :
    ConvergesTo (fun n => a n * Ring.inverse (b n)) L := by
  refine convergesTo_of_mul_rate (C := 2 * |C| + |a 0 * Ring.inverse (b 0) - L|) fun n => ?_
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rw [Nat.cast_zero, zero_add, one_mul]
    linarith [abs_nonneg C]
  · have hn1 : (1 : K) ≤ n := by exact_mod_cast hn
    have hbn : 0 < b n := hb_pos n hn
    have hmul : (a n * Ring.inverse (b n) - L) * b n = a n - L * b n := by
      have hbu : Ring.inverse (b n) * b n = 1 := Ring.inverse_mul_cancel _ (hb_unit n hn)
      linear_combination a n * hbu
    have habs : |a n * Ring.inverse (b n) - L| * b n = |a n - L * b n| := by
      calc |a n * Ring.inverse (b n) - L| * b n
          = |a n * Ring.inverse (b n) - L| * |b n| := by rw [abs_of_pos hbn]
        _ = |(a n * Ring.inverse (b n) - L) * b n| := (abs_mul _ _).symm
        _ = |a n - L * b n| := by rw [hmul]
    have h1 : (n : K) * |a n * Ring.inverse (b n) - L| ≤ |C| := by
      refine le_of_mul_le_mul_right ?_ hbn
      calc (n : K) * |a n * Ring.inverse (b n) - L| * b n
          = (n : K) * (|a n * Ring.inverse (b n) - L| * b n) := by ring
        _ = (n : K) * |a n - L * b n| := by rw [habs]
        _ ≤ C * b n := h n hn
        _ ≤ |C| * b n := mul_le_mul_of_nonneg_right (le_abs_self C) hbn.le
    have h2 : |a n * Ring.inverse (b n) - L| ≤ (n : K) * |a n * Ring.inverse (b n) - L| :=
      le_mul_of_one_le_left (abs_nonneg _) hn1
    linarith [abs_nonneg (a 0 * Ring.inverse (b 0) - L)]

/-- **Central limit theorem for the Markov trace.** The normalised even moments of
the centred generator sum converge to the moments of a Gaussian of variance
`δε − ε²`. -/
theorem mom_convergesTo_gaussian [Archimedean K] (k : ℕ) :
    ConvergesTo (fun n => mom T n (2 * k) * Ring.inverse ((n : K) ^ k))
      ((δ * ε - ε ^ 2) ^ k * (((qGaussMoment (2 * k)).eval 1 : ℤ) : K)) := by
  obtain ⟨C, -, h⟩ := grows_error (κ := fun n => kap (mom T n)) (v := δ * ε - ε ^ 2)
    (mom_zero T) (mom_rec T)
    (fun n => (kap_one _).trans (mom_one T n))
    (fun n => (kap_two _).trans (by rw [mom_two, mom_one]; ring))
    (fun r => by
      obtain ⟨c, d, h⟩ := kap_affine T r
      exact grows_of_eventually_affine r c d fun n hn => h n (by omega)) k
  refine convergesTo_mul_inv_of_rate (C := C)
    (fun n hn => pow_pos (Nat.cast_pos.mpr hn) k)
    (fun n hn => by
      have hq : IsUnit (n : ℚ) := isUnit_iff_ne_zero.mpr (by exact_mod_cast (show n ≠ 0 by omega))
      have hnu : IsUnit (n : K) := by simpa only [map_natCast] using hq.map (algebraMap ℚ K)
      exact hnu.pow k)
    fun n hn => ?_
  have := h n hn
  rwa [abs_mul, Nat.abs_cast] at this

/-- **The Markov trace satisfies the classical central limit class.** The algebra is
the colimit of the Temperley–Lieb tower, with its Markov state. -/
noncomputable def markovClassicalClt [Archimedean K] (hv : δ * ε - ε ^ 2 ≠ 0) :
    ClassicalClt K (Lim (TLFin K δ) (incl δ)) where
  state := T.markovState
  state_one := T.markovState_one
  state_comm := T.markovState_comm
  sum n := ofₐ (TLFin K δ) (incl δ) n (S (δ := δ) ε n)
  variance := δ * ε - ε ^ 2
  variance_ne_zero := hv
  evenMomentConverges k := by
    have e : evalAt (1 : K) (qGaussMoment (2 * k))
        = (((qGaussMoment (2 * k)).eval 1 : ℤ) : K) := by
      simp [evalAt]
    rw [e]
    exact mom_convergesTo_gaussian T k

end Clt


end QOU.Observations.QCltMarkovCumulantsAllOrders
