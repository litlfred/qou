import Mathlib.LinearAlgebra.Alternating.Basic
import Mathlib.LinearAlgebra.Multilinear.Basic
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Data.Finset.Sort

/-!
# Flag minors

A *frame* is a sequence `g 0, g 1, …` of vectors with coordinates in `ι`. For rows `r : Fin k → ι`
the *flag minor* `flagMinor r g` is the determinant of the entries of `g 0, …, g (k - 1)` in the rows
`r 0, …, r (k - 1)`. It is alternating in the rows and in the first `k` vectors.

`Semi F m` says that a function `F` of frames changes by the factor `t ^ m q` when `g q` is replaced by
`s • g p + t • g q` with `p < q`, and that `F` is a polynomial along every line in one vector. Flag minors
satisfy it, and it passes to products, to sums with the same `m`, and to translates by linear maps.

-- Ref: [fulton1997] §8.1
-/

set_option autoImplicit false

namespace StandardMonomial

open Equiv Function

variable {K : Type*} [CommRing K]

/-- The determinant of `k` vectors of length `k`, as an alternating map. -/
def dt (k : ℕ) : (Fin k → K) [⋀^Fin k]→ₗ[K] K :=
  MultilinearMap.alternatization
    ((MultilinearMap.mkPiAlgebra K (Fin k) K).compLinearMap fun i => LinearMap.proj i)

theorem dt_apply {k : ℕ} (v : Fin k → Fin k → K) :
    dt k v = ∑ σ : Perm (Fin k), (Perm.sign σ : ℤ) • ∏ i, v (σ i) i := by
  rw [dt, MultilinearMap.alternatization_apply]
  exact Finset.sum_congr rfl fun σ _ => by simp [Units.smul_def]

theorem dt_flip {k : ℕ} (v : Fin k → Fin k → K) : dt k (fun i j => v j i) = dt k v := by
  rw [dt_apply, dt_apply, ← Equiv.sum_comp (Equiv.inv (Perm (Fin k)))]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [Equiv.inv_apply, Perm.sign_inv, ← Equiv.prod_comp σ]
  simp

variable {ι : Type*}

/-- The flag minor with rows `r`. -/
def flagMinor {k : ℕ} (r : Fin k → ι) (g : ℕ → ι → K) : K := dt k fun a j => g j (r a)

theorem flagMinor_cols {k : ℕ} (r : Fin k → ι) (g : ℕ → ι → K) :
    flagMinor r g = dt k fun j a => g j (r a) := (dt_flip _).symm

theorem flagMinor_eq_sum {k : ℕ} (r : Fin k → ι) (g : ℕ → ι → K) :
    flagMinor r g = ∑ σ : Perm (Fin k), (Perm.sign σ : ℤ) • ∏ a, g (σ a) (r a) := by
  rw [flagMinor_cols, dt_apply]

theorem flagMinor_comp_perm {k : ℕ} (r : Fin k → ι) (σ : Perm (Fin k)) (g : ℕ → ι → K) :
    flagMinor (r ∘ σ) g = (Perm.sign σ : ℤ) • flagMinor r g := by
  have h := (dt (K := K) k).map_perm (fun a j => g j (r a)) σ
  rw [Units.smul_def] at h
  exact h

theorem flagMinor_of_not_injective {k : ℕ} {r : Fin k → ι} (hr : ¬ Injective r) (g : ℕ → ι → K) :
    flagMinor r g = 0 := by
  obtain ⟨a, b, hab, hne⟩ : ∃ a b, r a = r b ∧ a ≠ b := by
    simpa [Injective] using hr
  exact (dt k).map_eq_zero_of_eq _ (by simp only [hab]) hne

theorem update_restrict {k : ℕ} (r : Fin k → ι) (g : ℕ → ι → K) (q : Fin k) (v : ι → K) :
    (fun (j : Fin k) a => update g q v j (r a)) = update (fun (j : Fin k) a => g j (r a)) q (v ∘ r) := by
  funext j
  by_cases h : j = q
  · subst h; simp [comp_def]
  · rw [update_of_ne h, update_of_ne fun e => h (Fin.ext e)]

theorem update_restrict_of_le {k : ℕ} (r : Fin k → ι) (g : ℕ → ι → K) {q : ℕ} (hq : k ≤ q) (v : ι → K) :
    (fun (j : Fin k) a => update g q v j (r a)) = fun (j : Fin k) a => g j (r a) := by
  funext j
  rw [update_of_ne (j.2.trans_le hq).ne]

/-- Semi-invariance under column operations to the right, and polynomial dependence on each vector. -/
structure Semi (F : (ℕ → ι → K) → K) (m : ℕ → ℕ) : Prop where
  col : ∀ (g : ℕ → ι → K) (p q : ℕ), p < q → ∀ s t : K,
    F (update g q (s • g p + t • g q)) = t ^ m q * F g
  poly : ∀ (g : ℕ → ι → K) (p : ℕ) (v : ι → K), ∃ P : Polynomial K, ∀ t : K,
    F (update g p (g p + t • v)) = P.eval t

theorem semi_flagMinor {k : ℕ} (r : Fin k → ι) :
    Semi (K := K) (flagMinor r) fun q => if q < k then 1 else 0 where
  col g p q hpq s t := by
    rw [flagMinor_cols, flagMinor_cols]
    split_ifs with h
    · have e := update_restrict r g ⟨q, h⟩ (s • g p + t • g q)
      rw [show ((⟨q, h⟩ : Fin k) : ℕ) = q from rfl] at e
      have hne : (⟨p, hpq.trans h⟩ : Fin k) ≠ ⟨q, h⟩ := fun e => hpq.ne (congrArg Fin.val e)
      rw [e, show (s • g p + t • g q) ∘ r = s • (fun (j : Fin k) a => g j (r a)) ⟨p, hpq.trans h⟩ +
          t • (fun (j : Fin k) a => g j (r a)) ⟨q, h⟩ from rfl, (dt k).map_update_add,
        (dt k).map_update_smul, (dt k).map_update_smul, update_eq_self,
        (dt k).map_update_self _ hne.symm, smul_zero, zero_add, pow_one, smul_eq_mul]
    · rw [update_restrict_of_le r g (not_lt.1 h), pow_zero, one_mul]
  poly g p v := by
    by_cases h : p < k
    · refine ⟨.C (flagMinor r g) + .X * .C (flagMinor r (update g p v)), fun t => ?_⟩
      have e := fun v => update_restrict r g ⟨p, h⟩ v
      simp only at e
      rw [flagMinor_cols, flagMinor_cols, flagMinor_cols, e, e,
        show (g p + t • v) ∘ r = (fun (j : Fin k) a => g j (r a)) ⟨p, h⟩ + t • (v ∘ r) from rfl,
        (dt k).map_update_add, (dt k).map_update_smul, update_eq_self]
      simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X,
        smul_eq_mul]
    · refine ⟨.C (flagMinor r g), fun t => ?_⟩
      rw [flagMinor_cols, flagMinor_cols, update_restrict_of_le r g (not_lt.1 h)]
      simp

theorem semi_one : Semi (K := K) (ι := ι) (fun _ => 1) 0 where
  col g p q _ s t := by simp
  poly g p v := ⟨1, by simp⟩

theorem Semi.mul {F G : (ℕ → ι → K) → K} {m m' : ℕ → ℕ} (hF : Semi F m) (hG : Semi G m') :
    Semi (fun g => F g * G g) (m + m') where
  col g p q h s t := by rw [hF.col g p q h, hG.col g p q h, Pi.add_apply, pow_add]; ring
  poly g p v := by
    obtain ⟨P, hP⟩ := hF.poly g p v
    obtain ⟨Q, hQ⟩ := hG.poly g p v
    exact ⟨P * Q, fun t => by rw [hP, hQ, Polynomial.eval_mul]⟩

theorem semi_sum {α : Type*} (S : Finset α) (c : α → K) {F : α → (ℕ → ι → K) → K} {m : ℕ → ℕ}
    (hF : ∀ a ∈ S, Semi (F a) m) : Semi (fun g => ∑ a ∈ S, c a * F a g) m where
  col g p q h s t := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun a ha => by rw [(hF a ha).col g p q h]; ring
  poly g p v := by
    have hp : ∀ a, ∃ P : Polynomial K, a ∈ S → ∀ t : K, F a (update g p (g p + t • v)) = P.eval t :=
      fun a => by
        by_cases ha : a ∈ S
        · exact ((hF a ha).poly g p v).imp fun _ h _ => h
        · exact ⟨0, fun h => absurd h ha⟩
    choose P hP using hp
    refine ⟨∑ a ∈ S, .C (c a) * P a, fun t => ?_⟩
    rw [Polynomial.eval_finset_sum]
    exact Finset.sum_congr rfl fun a ha => by rw [hP a ha]; simp

theorem Semi.const_mul {F : (ℕ → ι → K) → K} {m : ℕ → ℕ} (hF : Semi F m) (c : K) :
    Semi (fun g => c * F g) m where
  col g p q h s t := by rw [hF.col g p q h]; ring
  poly g p v := by
    obtain ⟨P, hP⟩ := hF.poly g p v
    exact ⟨.C c * P, fun t => by rw [hP, Polynomial.eval_mul, Polynomial.eval_C]⟩

theorem Semi.sub {F G : (ℕ → ι → K) → K} {m : ℕ → ℕ} (hF : Semi F m) (hG : Semi G m) :
    Semi (fun g => F g - G g) m where
  col g p q h s t := by rw [hF.col g p q h, hG.col g p q h]; ring
  poly g p v := by
    obtain ⟨P, hP⟩ := hF.poly g p v
    obtain ⟨Q, hQ⟩ := hG.poly g p v
    exact ⟨P - Q, fun t => by rw [hP, hQ, Polynomial.eval_sub]⟩

/-- Translation by a linear map keeps semi-invariance. -/
theorem Semi.translate {F : (ℕ → ι → K) → K} {m : ℕ → ℕ} (hF : Semi F m)
    (y : (ι → K) →ₗ[K] (ι → K)) : Semi (fun g => F fun j => y (g j)) m := by
  have e : ∀ (g : ℕ → ι → K) q v,
      (fun j => y (update g q v j)) = update (fun j => y (g j)) q (y v) := fun g q v => by
    funext j
    by_cases h : j = q
    · subst h; simp
    · rw [update_of_ne h, update_of_ne h]
  refine ⟨fun g p q h s t => ?_, fun g p v => ?_⟩
  · rw [e, map_add, map_smul, map_smul]
    exact hF.col _ p q h s t
  · obtain ⟨P, hP⟩ := hF.poly (fun j => y (g j)) p (y v)
    exact ⟨P, fun t => by rw [e, map_add, map_smul]; exact hP t⟩

/-! ## Rows given by a set -/

variable [LinearOrder ι]

/-- The flag minor whose rows are the elements of `C` in increasing order. -/
def setMinor (C : Finset ι) (g : ℕ → ι → K) : K := flagMinor (C.orderEmbOfFin rfl) g

theorem setMinor_eq {C : Finset ι} {k : ℕ} (h : C.card = k) (g : ℕ → ι → K) :
    setMinor C g = flagMinor (C.orderEmbOfFin h) g := by subst h; rfl

/-- A minor with distinct rows is the minor of its set of rows up to sign. -/
theorem flagMinor_eq_sign {k : ℕ} {r : Fin k → ι} (hr : Injective r) :
    ∃ σ : Perm (Fin k), ∀ g : ℕ → ι → K,
      flagMinor r g = (Perm.sign σ : ℤ) • setMinor (Finset.univ.image r) g := by
  have hc : (Finset.univ.image r).card = k := by
    rw [Finset.card_image_of_injective _ hr, Finset.card_univ, Fintype.card_fin]
  have hm : ∀ a, ∃ b, (Finset.univ.image r).orderEmbOfFin hc b = r a := fun a => by
    have : r a ∈ Set.range ((Finset.univ.image r).orderEmbOfFin hc) := by
      rw [Finset.range_orderEmbOfFin]; simp
    exact this
  choose f hf using hm
  have hfi : Injective f := fun a b h => hr (by rw [← hf, ← hf, h])
  refine ⟨Equiv.ofBijective f (Finite.injective_iff_bijective.1 hfi), fun g => ?_⟩
  rw [setMinor_eq hc, ← flagMinor_comp_perm]
  congr 1
  funext a
  exact (hf a).symm

/-- The product of the minors of a sequence of sets. -/
def seqMinor (T : List (Finset ι)) (g : ℕ → ι → K) : K := (T.map fun C => setMinor C g).prod

theorem seqMinor_nil (g : ℕ → ι → K) : seqMinor [] g = 1 := rfl

theorem seqMinor_cons (C : Finset ι) (T : List (Finset ι)) (g : ℕ → ι → K) :
    seqMinor (C :: T) g = setMinor C g * seqMinor T g := rfl

theorem seqMinor_append (S T : List (Finset ι)) (g : ℕ → ι → K) :
    seqMinor (S ++ T) g = seqMinor S g * seqMinor T g := by
  rw [seqMinor, List.map_append, List.prod_append]; rfl

theorem seqMinor_perm {S T : List (Finset ι)} (h : S.Perm T) (g : ℕ → ι → K) :
    seqMinor S g = seqMinor T g := (h.map _).prod_eq

/-- The exponent of semi-invariance for the column lengths `ks`. -/
def expo : List ℕ → ℕ → ℕ
  | [] => 0
  | k :: ks => (fun q => if q < k then 1 else 0) + expo ks

theorem semi_seqMinor : ∀ (T : List (Finset ι)), Semi (K := K) (seqMinor T) (expo (T.map Finset.card))
  | [] => semi_one
  | C :: T => (semi_flagMinor (C.orderEmbOfFin rfl)).mul (semi_seqMinor T)

end StandardMonomial
