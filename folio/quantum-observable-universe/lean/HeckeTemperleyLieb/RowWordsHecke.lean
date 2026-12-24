import BraidKnotOctonion.HeckeStarRing
import HeckeTemperleyLieb.RowWordsValue

/-!
# The Hecke algebra acts on words

`rep K q n` is the action of `H_{n+1}(q)` on functions of words: `σ_i` is the operator `T q i` on
words of length `n + 1`, and `−1` on words of any other length. The form `pair` is contravariant for
the anti-involution `*` (`pair_rep`).

* `rep_eq_zero`: the value of `h u` at `w` is `0` if `u` is `0` at every rearrangement of `w`.
* `opF_rep`: the kernel of `opF b` is stable.
* `rep_prod`: products of generators act as `act`.
* `T_single`: `T q i` interchanges two letters that descend.

-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group
-/

set_option autoImplicit false

namespace QOU.BraidKnot.RowWords

open QOU.Hecke.IwahoriHecke (σ)
open QOU.BraidKnot.HeckeStarRing (hstar hstar_mul hstar_add hstar_smul hstar_one hstar_σ)

variable (K : Type*) [CommRing K] (q : K) (n : ℕ)

/-- `T q i` on words of length `n + 1`, and `−1` on the others. -/
def gen (i : ℕ) : Module.End K (List ℕ → K) where
  toFun u := fun l => if l.length = n + 1 then T q i u l else -u l
  map_add' u v := by
    funext l
    show (if _ then T q i (fun w => u w + v w) l else -(u l + v l)) = (if _ then _ else _) + (if _ then _ else _)
    split_ifs
    · exact T_add q i u v l
    · ring
  map_smul' c u := by
    funext l
    show (if _ then T q i (fun w => c * u w) l else -(c * u l)) = c * (if _ then _ else _)
    split_ifs
    · exact T_smul q i c u l
    · ring

variable {K n}

theorem gen_apply (i : ℕ) (u : List ℕ → K) (l : List ℕ) :
    gen K q n i u l = if l.length = n + 1 then T q i u l else -u l := rfl

theorem gen_of_length (i : ℕ) (u : List ℕ → K) {l : List ℕ} (h : l.length = n + 1) :
    gen K q n i u l = T q i u l := if_pos h

theorem gen_gen (i j : ℕ) (u : List ℕ → K) {l : List ℕ} (h : l.length = n + 1) :
    gen K q n i (gen K q n j u) l = T q i (T q j u) l := by
  rw [gen_of_length q i _ h]
  exact T_congr q i _ _ l fun l' hl' => gen_of_length q j u (hl'.length_eq.trans h)

theorem gen_gen_gen (i j k : ℕ) (u : List ℕ → K) {l : List ℕ} (h : l.length = n + 1) :
    gen K q n i (gen K q n j (gen K q n k u)) l = T q i (T q j (T q k u)) l := by
  rw [gen_of_length q i _ h]
  exact T_congr q i _ _ l fun l' hl' => gen_gen q j k u (hl'.length_eq.trans h)

variable (K n)

/-- **The action of the Hecke algebra on functions of words.** -/
noncomputable def rep : QOU.Hecke.IwahoriHecke K q n →ₐ[K] Module.End K (List ℕ → K) :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K fun i : Fin n => gen K q n i, by
    intro x y hr
    cases hr with
    | quadratic i =>
        simp only [map_mul, map_add, map_smul, map_one, FreeAlgebra.lift_ι_apply]
        refine LinearMap.ext fun u => funext fun l => ?_
        show gen K q n i (gen K q n i u) l = (q - 1) * gen K q n i u l + q * u l
        by_cases h : l.length = n + 1
        · rw [gen_gen q _ _ u h, gen_of_length q _ u h, T_quad q i u l (by omega)]
        · simp only [gen_apply, if_neg h]; ring
    | braid i hi =>
        simp only [map_mul, FreeAlgebra.lift_ι_apply]
        refine LinearMap.ext fun u => funext fun l => ?_
        show gen K q n i (gen K q n (i + 1) (gen K q n i u)) l
          = gen K q n (i + 1) (gen K q n i (gen K q n (i + 1) u)) l
        by_cases h : l.length = n + 1
        · rw [gen_gen_gen q _ _ _ u h, gen_gen_gen q _ _ _ u h, T_braid q i u l]
        · simp only [gen_apply, if_neg h]
    | commute i j h =>
        simp only [map_mul, FreeAlgebra.lift_ι_apply]
        refine LinearMap.ext fun u => funext fun l => ?_
        show gen K q n i (gen K q n j u) l = gen K q n j (gen K q n i u) l
        by_cases hl : l.length = n + 1
        · rw [gen_gen q _ _ u hl, gen_gen q _ _ u hl, T_comm' q h u]
        · simp only [gen_apply, if_neg hl]⟩

variable {K n}

theorem rep_σ (i : Fin n) : rep K q n (σ K q n i) = gen K q n i := by
  show rep K q n (RingQuot.mkAlgHom K _ (FreeAlgebra.ι K i)) = _
  unfold rep
  erw [RingQuot.liftAlgHom_mkAlgHom_apply]
  simp

variable {q}

/-- Induction over the Hecke algebra. -/
theorem hecke_induction {P : QOU.Hecke.IwahoriHecke K q n → Prop} (h1 : P 1) (hσ : ∀ i, P (σ K q n i))
    (hmul : ∀ a b, P a → P b → P (a * b)) (hadd : ∀ a b, P a → P b → P (a + b))
    (hsmul : ∀ (c : K) a, P a → P (c • a)) (a : QOU.Hecke.IwahoriHecke K q n) : P a := by
  obtain ⟨x, rfl⟩ := RingQuot.mkAlgHom_surjective K (QOU.Hecke.HeckeRel K q n) a
  induction x using FreeAlgebra.induction with
  | grade0 r =>
      rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one]
      exact hsmul r _ h1
  | grade1 i => exact hσ i
  | mul a b ha hb => rw [map_mul]; exact hmul _ _ ha hb
  | add a b ha hb => rw [map_add]; exact hadd _ _ ha hb

/-- The value of `h u` at `w` only sees `u` at the rearrangements of `w`. -/
theorem rep_eq_zero (a : QOU.Hecke.IwahoriHecke K q n) : ∀ (u : List ℕ → K) (w : List ℕ),
    (∀ w', w'.Perm w → u w' = 0) → rep K q n a u w = 0 := by
  induction a using hecke_induction with
  | h1 => intro u w h; rw [map_one]; exact h w (List.Perm.refl _)
  | hσ i =>
      intro u w h
      rw [rep_σ, gen_apply, T_eq_zero q i u w h, h w (List.Perm.refl _)]; simp
  | hmul a b ha hb =>
      intro u w h
      rw [map_mul]
      exact ha _ w fun w' hw' => hb u w' fun w'' hw'' => h w'' (hw''.trans hw')
  | hadd a b ha hb =>
      intro u w h
      rw [map_add]
      show rep K q n a u w + rep K q n b u w = 0
      rw [ha u w h, hb u w h, add_zero]
  | hsmul c a ha =>
      intro u w h
      rw [map_smul]
      show c * rep K q n a u w = 0
      rw [ha u w h, mul_zero]

/-- The form is contravariant. -/
theorem pair_rep (d : ℕ) (a : QOU.Hecke.IwahoriHecke K q n) : ∀ u v : List ℕ → K,
    pair q d (n + 1) (rep K q n a u) v = pair q d (n + 1) u (rep K q n (hstar K q n a) v) := by
  induction a using hecke_induction with
  | h1 => intro u v; rw [hstar_one, map_one]; rfl
  | hσ i =>
      intro u v
      rw [hstar_σ, rep_σ]
      have e1 : pair q d (n + 1) (gen K q n i u) v = pair q d (n + 1) (T q i u) v :=
        sumW_congr fun w hw => by rw [gen_of_length q i u hw]
      have e2 : pair q d (n + 1) u (gen K q n i v) = pair q d (n + 1) u (T q i v) :=
        sumW_congr fun w hw => by rw [gen_of_length q i v hw]
      rw [e1, e2, pair_T]
  | hmul a b ha hb =>
      intro u v
      rw [hstar_mul, map_mul, map_mul]
      exact (ha _ v).trans (hb u _)
  | hadd a b ha hb =>
      intro u v
      have e1 : pair q d (n + 1) (rep K q n (a + b) u) v
          = pair q d (n + 1) (rep K q n a u) v + pair q d (n + 1) (rep K q n b u) v := by
        rw [pair, pair, pair, ← sumW_add]
        refine sumW_congr fun w _ => ?_
        rw [map_add]
        show _ * (rep K q n a u w + rep K q n b u w) * _ = _
        ring
      have e2 : pair q d (n + 1) u (rep K q n (hstar K q n (a + b)) v)
          = pair q d (n + 1) u (rep K q n (hstar K q n a) v)
            + pair q d (n + 1) u (rep K q n (hstar K q n b) v) := by
        rw [pair, pair, pair, ← sumW_add]
        refine sumW_congr fun w _ => ?_
        rw [hstar_add, map_add]
        show _ * (rep K q n (hstar K q n a) v w + rep K q n (hstar K q n b) v w) = _
        ring
      rw [e1, e2, ha, hb]
  | hsmul c a ha =>
      intro u v
      have e1 : pair q d (n + 1) (rep K q n (c • a) u) v
          = c * pair q d (n + 1) (rep K q n a u) v := by
        rw [pair, pair, ← sumW_mul]
        refine sumW_congr fun w _ => ?_
        rw [map_smul]
        show _ * (c * rep K q n a u w) * _ = _
        ring
      have e2 : pair q d (n + 1) u (rep K q n (hstar K q n (c • a)) v)
          = c * pair q d (n + 1) u (rep K q n (hstar K q n a) v) := by
        rw [pair, pair, ← sumW_mul]
        refine sumW_congr fun w _ => ?_
        rw [hstar_smul, map_smul]
        show _ * (c * rep K q n (hstar K q n a) v w) = _
        ring
      rw [e1, e2, ha]

/-- `u` is `0` on words whose length is not `m`. -/
def OfLength (m : ℕ) (u : List ℕ → K) : Prop := ∀ w : List ℕ, w.length ≠ m → u w = 0

theorem OfLength.gen_eq {u : List ℕ → K} (hu : OfLength (n + 1) u) (i : ℕ) :
    gen K q n i u = T q i u := by
  funext w
  rw [gen_apply]
  split_ifs with h
  · rfl
  · rw [hu w h, neg_zero, T_eq_zero q i u w fun w' hw' => hu w' (by rwa [hw'.length_eq])]

theorem OfLength.rep {u : List ℕ → K} (hu : OfLength (n + 1) u) (a : QOU.Hecke.IwahoriHecke K q n) :
    OfLength (n + 1) (RowWords.rep K q n a u) := fun w hw =>
  rep_eq_zero a u w fun w' hw' => hu w' (by rwa [hw'.length_eq])

/-- The kernel of `opF b` is stable. -/
theorem opF_rep (b : ℕ) (a : QOU.Hecke.IwahoriHecke K q n) : ∀ u : List ℕ → K,
    OfLength (n + 1) u → (∀ w, opF q b u w = 0) → ∀ w, opF q b (rep K q n a u) w = 0 := by
  induction a using hecke_induction with
  | h1 => intro u _ h w; rw [map_one]; exact h w
  | hσ i =>
      intro u hu h w
      rw [rep_σ, hu.gen_eq, opF_T]
      exact T_eq_zero q i _ w fun w' _ => h w'
  | hmul a b ha hb =>
      intro u hu h w
      rw [map_mul]
      exact ha _ (hu.rep b) (hb u hu h) w
  | hadd a c ha hc =>
      intro u hu h w
      rw [map_add]
      show opF q b (fun w => rep K q n a u w + rep K q n c u w) w = 0
      rw [opF_add, ha u hu h, hc u hu h, add_zero]
  | hsmul c a ha =>
      intro u hu h w
      rw [map_smul]
      show opF q b (fun w => c * rep K q n a u w) w = 0
      rw [opF_smul, ha u hu h, mul_zero]

/-- A product of Hecke operators is the action of an element of the Hecke algebra. -/
theorem exists_rep_eq_act : ∀ L : List ℕ, (∀ i ∈ L, i < n) →
    ∃ a : QOU.Hecke.IwahoriHecke K q n, ∀ u : List ℕ → K, OfLength (n + 1) u →
      rep K q n a u = act q L u
  | [], _ => ⟨1, fun u _ => by rw [map_one]; rfl⟩
  | i :: L, h => by
      obtain ⟨a, ha⟩ := exists_rep_eq_act L fun x hx => h x (by simp [hx])
      refine ⟨σ K q n ⟨i, h i (by simp)⟩ * a, fun u hu => ?_⟩
      rw [map_mul, rep_σ]
      show gen K q n i (rep K q n a u) = T q i (act q L u)
      rw [(hu.rep a).gen_eq, ha u hu]

theorem zeta_ofLength : ∀ l : List ℕ, OfLength l.sum (zeta (K := K) l) := fun l w hw => by
  rw [zeta_eq_ite, if_neg fun h => hw (by rw [h.perm.length_eq, wd_length])]

/-- `v + σ_i v` is `v + T_i v` for a suitable `v`. -/
theorem half_add_gen (i : ℕ) (v : List ℕ → K) : Half q i fun w => v w + gen K q n i v w := by
  refine ⟨fun w => if w.length = n + 1 then v w else 0, funext fun w => ?_⟩
  rw [gen_apply]
  split_ifs with h
  · rw [T_congr q i v (fun w => if w.length = n + 1 then v w else 0) w fun w' hw' =>
      (if_pos (hw'.length_eq.trans h)).symm]
    beta_reduce; rw [if_pos h]
  · rw [T_eq_zero q i _ w fun w' hw' => if_neg (by rwa [hw'.length_eq])]
    beta_reduce; rw [if_neg h]; ring

/-! ### One word -/

/-- `1` at the word `v` and `0` elsewhere. -/
def single (v : List ℕ) : List ℕ → K := fun w => if w = v then 1 else 0

theorem single_cons (a x : ℕ) (v w : List ℕ) :
    single (K := K) (a :: v) (x :: w) = if x = a then single v w else 0 := by
  unfold single
  by_cases h : x = a <;> simp [h]

/-- `T_i` interchanges two letters that descend. -/
theorem T_single (q : K) {a b : ℕ} (hab : b < a) (r : List ℕ) : ∀ p : List ℕ,
    T q p.length (single (p ++ a :: b :: r)) = single (p ++ b :: a :: r)
  | [] => by
    funext w
    match w with
    | [] => simp [T, tau, single]
    | [x] => simp [T, tau, single]
    | x :: y :: w =>
      simp only [List.length_nil, List.nil_append, T, tau, single, List.cons.injEq]
      by_cases h1 : x = b ∧ y = a
      · obtain ⟨rfl, rfl⟩ := h1
        simp [hab.ne, hab]
      · by_cases h2 : x = a ∧ y = b
        · obtain ⟨rfl, rfl⟩ := h2
          simp [hab.ne', not_lt_of_gt hab]
        · have h1' : ¬ (x = b ∧ y = a ∧ w = r) := fun h => h1 ⟨h.1, h.2.1⟩
          have h2' : ¬ (x = a ∧ y = b ∧ w = r) := fun h => h2 ⟨h.1, h.2.1⟩
          have h3 : ¬ (y = a ∧ x = b ∧ w = r) := fun h => h1 ⟨h.2.1, h.1⟩
          simp [h1', h2', h3]
  | c :: p => by
    funext w
    match w with
    | [] => simp [T, sh, single]
    | x :: w =>
      show T q p.length (fun l => single (c :: (p ++ a :: b :: r)) (x :: l)) w
        = single (c :: (p ++ b :: a :: r)) (x :: w)
      rw [single_cons]
      split_ifs with h
      · rw [← T_single q hab r p]
        exact T_congr q _ _ _ w fun w' _ => by rw [single_cons, if_pos h]
      · exact T_eq_zero q _ _ w fun w' _ => by rw [single_cons, if_neg h]

/-- The form against a single word. -/
theorem sumW_single (d : ℕ) : ∀ (v : List ℕ) (u : List ℕ → K), (∀ x ∈ v, x < d) →
    sumW d v.length (fun w => u w * single v w) = u v
  | [], u, _ => by simp [sumW, single]
  | a :: v, u, h => by
    rw [List.length_cons, sumW, Finset.sum_eq_single a]
    · rw [← sumW_single d v (fun w => u (a :: w)) fun x hx => h x (by simp [hx])]
      exact sumW_congr fun w _ => by rw [single_cons, if_pos rfl]
    · intro x _ hx
      rw [← sumW_zero d v.length]
      exact sumW_congr fun w _ => by rw [single_cons, if_neg hx, mul_zero]
    · intro hc; exact absurd (Finset.mem_range.2 (h a (by simp))) hc

end QOU.BraidKnot.RowWords
