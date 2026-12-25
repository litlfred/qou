import QOU.Core.HeckeNormalFormBasis
import QOU.BraidsAndKnots.SeminormalGeneral
import HeckeTemperleyLieb.OcneanuWeight
import BraidKnotOctonion.OcneanuMarkovTraceEveryZ

/-!
# Wedderburn data of `H_{n+1}(q)` from the seminormal form

The stability check (`prop:stable-atom-decidable`) reads an element `T_w` of `H_{n+1}(q)`
through three pieces of data besides its normal form: the change of basis from the standard
basis `{T_v}` to coordinates on the primitive operators, the energies `E(λ, q)`
(`def:knot-operator-energy`) and the Frobenius Gram matrix `G(q)`. This file computes them
from Hoefsmit's seminormal form (`QOU.BraidKnot.SeminormalGeneral`).

**Coordinates.** For each shape `μ ⊢ n+1` and standard tableau `T` of shape `μ`, the seminormal
representation `ρ_μ` of `H_{n+1}(q)` (`seminormal`, built here from the proved relations
`gen_sq`, `gen_braid`, `gen_comm`) has a basis vector `v_T`. The coordinate `x_{μ,T}` of an
element `x` is the diagonal matrix entry `(ρ_μ x)_{T,T}`, the coefficient of the primitive
idempotent `E_T` in `E_T x E_T` (Ram 1997, §3). It is linear in `x`, so in the standard basis
it is `x_{μ,T} = Σ_v toPrim μ T v · (coefficient of T_v in x)` with
`toPrim μ T v = (ρ_μ T_v)_{T,T}`.

* `seminormal`, `seminormal_word`: the action of `H_{n+1}(q)` on `K^{SYT μ}`, built word by
  word from Hoefsmit's operators (no endomorphism algebra), and its value on a braid word,
  computed letter by letter (`genWord`).
* `redWord`, `ascends`: a computable word for each `v ∈ S_{n+1}` (descent-first), with a
  certificate proved for every `n` (`redWord_ok`, with `(n+1)²` steps) and checked by `decide`
  for `n + 1 = 3, 4` (`redWord_ok3`, `redWord_ok4`); then
  `ev_redWord`: the word is `T_v`, and `expand`: every `x` is `Σ_v x_v T_v`.
* `toPrim_spec`: for every braid word `l`, `Σ_v toPrim μ T v · nf(l)_v = (ρ_μ T_l)_{T,T}`, so
  the coordinates computed from the normal form are the seminormal diagonal entries.
* `energyQ`, `gramQ`: over `ℚ`, the energy `E(λ, q) = |d_q(λ) − 1| / [k]_q!` with
  `d_q(λ) = [k]_q! / ∏ [h(c)]_q` (balanced `q`-integers, `[m]_q = (q^m − q^{−m})/(q − q^{−1})`),
  and the Gram entry `tr_M(E_T E_{T'}) = δ_{TT'} · w_λ(q, z_D)`, the Ocneanu weight at the
  convention-D Markov parameter `z_D = q³/(q² + 1)` (`ocneanuQ_eq` identifies it with
  `QOU.SchurWeyl.ocneanuWeight`). The Gram matrix is diagonal because the `E_T` are orthogonal
  idempotents and `tr_M = Σ_λ w_λ χ_λ`.

The quantum dimension convention for `E(λ, q)` is the balanced one, matching the Hecke
normalisation `σ² = (q − q⁻¹)σ + 1` used throughout; it is the convention in which
`E((k)) = E((1^k)) = 0`, as `def:knot-operator-energy` states.

Refs: [hoefsmit1974], [ram1997], [jones1987], [wenzl1988].
-/

set_option autoImplicit false

namespace QOU.Core.HeckeWedderburnData

open QOU.Core.HeckeNormalForm QOU.Core.HeckeNormalFormBasis QOU.MassTheory.HeckeSectorRep
open QOU.BraidKnot.SeminormalGeneral (SYT SeminormalData gen gen_sq gen_braid gen_comm gen_add
  gen_smul vec)

/-! ## The seminormal representation of the presented algebra -/

section Rep

variable {K : Type*} [CommRing K] (D : SeminormalData K) (μ : YoungDiagram) (n : ℕ)

/-- Coefficient vectors on standard tableaux of shape `μ` with `n + 1` entries. -/
abbrev W := SYT μ (n + 1) → K

/-- Hoefsmit's operator for the generator `σᵢ` (entries `i, i + 1`). -/
def opS (i : {i : ℕ // i + 1 < n + 1}) (f : W (K := K) μ n) : W (K := K) μ n :=
  gen μ D (⟨i.1, by have := i.2; omega⟩ : Fin n).castSucc
    (⟨i.1, by have := i.2; omega⟩ : Fin n).succ f

theorem opS_add (i : {i : ℕ // i + 1 < n + 1}) (f f' : W (K := K) μ n) :
    opS D μ n i (f + f') = opS D μ n i f + opS D μ n i f' := gen_add D.toSeminormalScalars _ _ f f'

theorem opS_smul (i : {i : ℕ // i + 1 < n + 1}) (c : K) (f : W (K := K) μ n) :
    opS D μ n i (c • f) = c • opS D μ n i f := gen_smul D.toSeminormalScalars _ _ c f

/-- Each defining relation of `H_{n+1}(q)` holds for Hoefsmit's operators on every vector. -/
theorem opS_rel (a b : FreeAlgebra K {i : ℕ // i + 1 < n + 1})
    (h : HeckeRelN (n + 1) D.q D.qi a b) (f : W (K := K) μ n) :
    HeckeWordAction.actFL (opS D μ n) f a = HeckeWordAction.actFL (opS D μ n) f b := by
  have hA := opS_add D μ n
  have hS := opS_smul D μ n
  cases h with
  | quad i =>
    simp only [HeckeWordAction.actFL_mul _ hA hS, HeckeWordAction.actFL_ι,
      HeckeWordAction.actFL_add, HeckeWordAction.actFL_smul, HeckeWordAction.actFL_one, opS]
    exact gen_sq D (by simp) f
  | braid i j hj =>
    simp only [HeckeWordAction.actFL_mul _ hA hS, HeckeWordAction.actFL_ι, opS]
    have e1 : (⟨j.1, by have := j.2; omega⟩ : Fin n).castSucc =
        (⟨i.1, by have := i.2; omega⟩ : Fin n).succ := by
      ext; simpa using hj
    rw [e1]
    exact gen_braid D (by simp) (by simp [hj]) f
  | comm i k hik =>
    simp only [HeckeWordAction.actFL_mul _ hA hS, HeckeWordAction.actFL_ι, opS]
    exact gen_comm D (by simp) (by simp) (Or.inl (by simpa using hik)) f

/-- The seminormal representation `ρ_μ` of `H_{n+1}(q)` on `K^{SYT μ}`, built word by word
from Hoefsmit's operators (`QOU.Core.HeckeWordAction`, no endomorphism algebra):
`ρ_μ(x) f`. -/
noncomputable def seminormal (x : Hn (n + 1) D.q D.qi) (f : W (K := K) μ n) : W (K := K) μ n :=
  HeckeWordAction.actQL (opS D μ n) (opS_add D μ n) (opS_smul D μ n) (HeckeRelN (n + 1) D.q D.qi)
    (opS_rel D μ n) x f

theorem seminormal_add (x y : Hn (n + 1) D.q D.qi) (f : W (K := K) μ n) :
    seminormal D μ n (x + y) f = seminormal D μ n x f + seminormal D μ n y f :=
  HeckeWordAction.actQL_add _ (opS_add D μ n) (opS_smul D μ n) _ (opS_rel D μ n) _ _ _

theorem seminormal_smul (c : K) (x : Hn (n + 1) D.q D.qi) (f : W (K := K) μ n) :
    seminormal D μ n (c • x) f = c • seminormal D μ n x f :=
  HeckeWordAction.actQL_smul _ (opS_add D μ n) (opS_smul D μ n) _ (opS_rel D μ n) _ _ _

theorem seminormal_one (f : W (K := K) μ n) : seminormal D μ n 1 f = f :=
  HeckeWordAction.actQL_one _ (opS_add D μ n) (opS_smul D μ n) _ (opS_rel D μ n) _

theorem seminormal_mul (x y : Hn (n + 1) D.q D.qi) (f : W (K := K) μ n) :
    seminormal D μ n (x * y) f = seminormal D μ n x (seminormal D μ n y f) :=
  HeckeWordAction.actQL_mul _ (opS_add D μ n) (opS_smul D μ n) _ (opS_rel D μ n) _ _ _

theorem seminormal_vzero (x : Hn (n + 1) D.q D.qi) : seminormal D μ n x 0 = 0 :=
  HeckeWordAction.actQL_vzero _ (opS_add D μ n) (opS_smul D μ n) _ (opS_rel D μ n) _

theorem seminormal_sum {α : Type*} [DecidableEq α] (s : Finset α) (g : α → Hn (n + 1) D.q D.qi)
    (f : W (K := K) μ n) :
    seminormal D μ n (∑ i ∈ s, g i) f = ∑ i ∈ s, seminormal D μ n (g i) f :=
  HeckeWordAction.actQL_sum _ (opS_add D μ n) (opS_smul D μ n) _ (opS_rel D μ n) _ _ _

theorem seminormal_g (i : ℕ) (hi : i < n) (f : W (K := K) μ n) :
    seminormal D μ n (g D.q D.qi n i) f = gen μ D (⟨i, hi⟩ : Fin n).castSucc
      (⟨i, hi⟩ : Fin n).succ f := by
  have hg : g D.q D.qi n i = RingQuot.mkAlgHom K (HeckeRelN (n + 1) D.q D.qi)
      (FreeAlgebra.ι K ⟨i, by omega⟩) := by
    simp only [g, Hn.gen, dif_pos (show i + 1 < n + 1 by omega)]
  rw [seminormal, hg, HeckeWordAction.actQL_ι]
  rfl

/-- A braid word acting on `K^{SYT μ}`, letter by letter: the first letter acts last. -/
def genWord : List (Fin n) → W (K := K) μ n → W (K := K) μ n
  | [], f => f
  | i :: l, f => gen μ D i.castSucc i.succ (genWord l f)

theorem seminormal_word (l : List (Fin n)) (f : W (K := K) μ n) :
    seminormal D μ n (word D.q D.qi n l) f = genWord D μ n l f := by
  induction l generalizing f with
  | nil => simp [word, genWord, seminormal_one]
  | cons i l ih =>
    simp only [word, List.map_cons, List.prod_cons] at ih ⊢
    rw [seminormal_mul, ih, seminormal_g D μ n i.val i.isLt]
    rfl

end Rep

/-! ## A computable word for every permutation -/

section Words

variable (n : ℕ)

/-- The permutation reached from `u` along the word `l` (right multiplication by `sᵢ`). -/
def endPerm : Equiv.Perm (Fin (n + 1)) → List (Fin n) → Equiv.Perm (Fin (n + 1))
  | u, [] => u
  | u, i :: l => endPerm (u * s i) l

/-- Every letter of `l`, read from `u`, is an ascent. -/
def ascends : Equiv.Perm (Fin (n + 1)) → List (Fin n) → Bool
  | _, [] => true
  | u, i :: l => !decide (desc i u) && ascends (u * s i) l

/-- A word for `v`: strip a right descent and recurse (`fuel` bounds the length). -/
def redWord : ℕ → Equiv.Perm (Fin (n + 1)) → List (Fin n)
  | 0, _ => []
  | fuel + 1, v =>
    match (List.finRange n).find? (fun i => decide (desc i v)) with
    | some i => redWord fuel (v * s i) ++ [i]
    | none => []

theorem act_e_of_ascends {K : Type*} [CommRing K] (h : K) :
    ∀ (l : List (Fin n)) (u : Equiv.Perm (Fin (n + 1))), ascends n u l = true →
      act h (e (K := K) n u) l = e n (endPerm n u l)
  | [], _, _ => rfl
  | i :: l, u, hu => by
    simp only [ascends, Bool.and_eq_true, Bool.not_eq_true', decide_eq_false_iff_not] at hu
    simp only [act, endPerm]
    rw [ms_e, if_neg hu.1, zero_smul, add_zero]
    exact act_e_of_ascends h l _ hu.2

/-- `redWord fuel` is a certified word for every permutation. -/
def RedWordOk (fuel : ℕ) : Prop :=
  ∀ v : Equiv.Perm (Fin (n + 1)),
    ascends n 1 (redWord n fuel v) = true ∧ endPerm n 1 (redWord n fuel v) = v

instance (fuel : ℕ) : Decidable (RedWordOk n fuel) := by unfold RedWordOk; infer_instance

theorem redWord_ok3 : RedWordOk 2 3 := by decide

theorem redWord_ok4 : RedWordOk 3 6 := by decide

end Words

/-! ## The word certificate for every `n`

Each step of `redWord` strips a right descent, which removes exactly one inversion
(`card_invs_lt`: at least one), and a permutation with no right descent is strictly
increasing, hence the identity (`eq_one_of_no_desc`). So `(n+1)²` steps, more than the
number of pairs, always suffice (`redWord_ok`). -/

section General

variable (n : ℕ)

theorem endPerm_append (u : Equiv.Perm (Fin (n + 1))) (l₁ l₂ : List (Fin n)) :
    endPerm n u (l₁ ++ l₂) = endPerm n (endPerm n u l₁) l₂ := by
  induction l₁ generalizing u with
  | nil => rfl
  | cons i l ih => exact ih _

theorem ascends_append (u : Equiv.Perm (Fin (n + 1))) (l₁ l₂ : List (Fin n)) :
    ascends n u (l₁ ++ l₂) = (ascends n u l₁ && ascends n (endPerm n u l₁) l₂) := by
  induction l₁ generalizing u with
  | nil => simp [ascends, endPerm]
  | cons i l ih => simp only [List.cons_append, ascends, ih, endPerm, Bool.and_assoc]

/-- The inversions of `v`: pairs `a < b` with `v b < v a`. -/
def invs (v : Equiv.Perm (Fin (n + 1))) : Finset (Fin (n + 1) × Fin (n + 1)) :=
  Finset.univ.filter (fun p => p.1 < p.2 ∧ v p.2 < v p.1)

variable {n}

theorem s_lt_s (i : Fin n) (a b : Fin (n + 1)) (hab : a < b)
    (h : ¬ (a = i.castSucc ∧ b = i.succ)) : s i a < s i b := by
  simp only [s, Equiv.swap_apply_def]
  simp only [Fin.ext_iff, Fin.lt_iff_val_lt_val, Fin.coe_castSucc, Fin.val_succ] at *
  split_ifs <;> (try simp only [Fin.coe_castSucc, Fin.val_succ] at *) <;> omega

theorem s_apply_castSucc (i : Fin n) : s i i.castSucc = i.succ := by simp [s]

theorem s_apply_succ (i : Fin n) : s i i.succ = i.castSucc := by simp [s]

theorem mem_invs_adj (i : Fin n) (v : Equiv.Perm (Fin (n + 1))) (hd : desc i v) :
    (i.castSucc, i.succ) ∈ invs n v := by
  simp only [invs, Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨Fin.castSucc_lt_succ (i := i), hd⟩

theorem card_invs_lt (i : Fin n) (v : Equiv.Perm (Fin (n + 1))) (hd : desc i v) :
    (invs n (v * s i)).card < (invs n v).card := by
  let f : Fin (n + 1) × Fin (n + 1) ↪ Fin (n + 1) × Fin (n + 1) :=
    (Equiv.prodCongr (s i) (s i)).toEmbedding
  rw [← Finset.card_map f]
  apply Finset.card_lt_card
  rw [Finset.ssubset_iff_of_subset]
  · refine ⟨(i.castSucc, i.succ), ?_, ?_⟩
    · exact mem_invs_adj i v hd
    · simp only [Finset.mem_map, invs, Finset.mem_filter, Finset.mem_univ, true_and, not_exists,
        not_and]
      rintro ⟨a, b⟩ ⟨hab, -⟩ he
      simp only [f, Equiv.coe_toEmbedding, Equiv.prodCongr_apply, Prod.map, Prod.mk.injEq] at he
      have ha : a = i.succ := (s i).injective (he.1.trans (s_apply_succ i).symm)
      have hb : b = i.castSucc := (s i).injective (he.2.trans (s_apply_castSucc i).symm)
      subst ha hb
      exact absurd (lt_trans hab (Fin.castSucc_lt_succ (i := i))) (lt_irrefl _)
  · rintro p hp
    simp only [Finset.mem_map, invs, Finset.mem_filter, Finset.mem_univ, true_and] at hp ⊢
    obtain ⟨⟨a, b⟩, ⟨hab, hv⟩, rfl⟩ := hp
    simp only [f, Equiv.coe_toEmbedding, Equiv.prodCongr_apply, Prod.map]
    simp only [Equiv.Perm.mul_apply] at hv
    refine ⟨s_lt_s i a b hab ?_, hv⟩
    rintro ⟨rfl, rfl⟩
    rw [s_apply_succ, s_apply_castSucc] at hv
    exact absurd (lt_trans hv hd) (lt_irrefl _)

theorem eq_one_of_no_desc (v : Equiv.Perm (Fin (n + 1))) (h : ∀ i : Fin n, ¬ desc i v) :
    v = 1 := by
  have hm : StrictMono v := by
    rw [Fin.strictMono_iff_lt_succ]
    intro i
    exact lt_of_le_of_ne (not_lt.mp (h i))
      (fun he => castSucc_ne_succ i (v.injective he))
  have : (v : Fin (n + 1) → Fin (n + 1)) = id :=
    (hm.range_inj strictMono_id).mp (by simp [Set.range_id])
  ext x; simp [congrFun this x]

theorem redWord_spec : ∀ (fuel : ℕ) (v : Equiv.Perm (Fin (n + 1))), (invs n v).card ≤ fuel →
    ascends n 1 (redWord n fuel v) = true ∧ endPerm n 1 (redWord n fuel v) = v
  | 0, v, hv => by
    have : v = 1 := eq_one_of_no_desc v fun i hd => by
      have := Finset.card_pos.mpr ⟨_, mem_invs_adj i v hd⟩; omega
    subst this; exact ⟨rfl, rfl⟩
  | fuel + 1, v, hv => by
    simp only [redWord]
    split
    · next i hi =>
      have hd : desc i v := by simpa using List.find?_some hi
      obtain ⟨h1, h2⟩ := redWord_spec fuel (v * s i) (by
        have := card_invs_lt i v hd; omega)
      rw [ascends_append, endPerm_append, h1, h2]
      refine ⟨?_, by simp [endPerm, mul_assoc, s_mul_self]⟩
      simp only [ascends, Bool.true_and, Bool.and_true, Bool.not_eq_true', decide_eq_false_iff_not]
      exact fun h => (desc_mul_s i v).mp h hd
    · next hn =>
      have : v = 1 := eq_one_of_no_desc v fun i hd => by
        have := List.find?_eq_none.mp hn i (List.mem_finRange i); simp [hd] at this
      subst this; exact ⟨rfl, rfl⟩

/-- **The word certificate for every `n`.** -/
theorem redWord_ok (n : ℕ) : RedWordOk n ((n + 1) ^ 2) := fun v =>
  redWord_spec _ v (by
    calc (invs n v).card ≤ (Finset.univ : Finset (Fin (n + 1) × Fin (n + 1))).card :=
          Finset.card_le_card (Finset.filter_subset _ _)
      _ = (n + 1) ^ 2 := by simp [sq])
end General

/-! ## Every element is a combination of the `T_v` -/

section Expand

variable {K : Type*} [CommRing K] (q qi : K) (n fuel : ℕ) (hok : RedWordOk n fuel)
include hok

/-- `word (redWord v)` is the standard basis element `T_v`. -/
theorem ev_redWord (v : Equiv.Perm (Fin (n + 1))) :
    ev q qi n (word q qi n (redWord n fuel v)) = e n v := by
  rw [ev_word, nf, one_eq_e, act_e_of_ascends n _ _ _ (hok v).1, (hok v).2]

/-- Every element of `H_{n+1}(q)` is the combination of the `T_v` with its normal-form
    coordinates. -/
theorem expand (x : Hn (n + 1) q qi) :
    x = ∑ v, ev q qi n x v • word q qi n (redWord n fuel v) := by
  apply ev_injective q qi n
  rw [ev_sum]
  simp only [ev_smul, ev_redWord q qi n fuel hok]
  funext u
  simp [e, Finset.sum_apply]

end Expand

/-! ## The coordinates on the primitive operators -/

section Coord

variable {K : Type*} [CommRing K] (D : SeminormalData K) (μ : YoungDiagram) (n fuel : ℕ)

/-- `toPrim μ T v = (ρ_μ T_v)_{T,T}`, computed from the word `redWord v`. -/
def toPrim (T : SYT μ (n + 1)) (v : Equiv.Perm (Fin (n + 1))) : K :=
  genWord D μ n (redWord n fuel v) (vec K T) T

/-- **The coordinates from the normal form are the seminormal diagonal entries.** For every
    braid word `l`, `Σ_v toPrim μ T v · nf(l)_v = (ρ_μ T_l)_{T,T}`. -/
theorem toPrim_spec (hok : RedWordOk n fuel) (l : List (Fin n)) (T : SYT μ (n + 1)) :
    ∑ v, toPrim D μ n fuel T v * nf (D.q - D.qi) l v = genWord D μ n l (vec K T) T := by
  have hx := expand D.q D.qi n fuel hok (word D.q D.qi n l)
  rw [ev_word] at hx
  rw [← seminormal_word, hx, seminormal_sum, Finset.sum_apply]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [seminormal_smul, Pi.smul_apply, smul_eq_mul, mul_comm, toPrim,
    seminormal_word]

/-- `toPrim_spec` for every `n`, with the certified fuel `(n+1)²` (`redWord_ok`). -/
theorem toPrim_spec_general (l : List (Fin n)) (T : SYT μ (n + 1)) :
    ∑ v, toPrim D μ n ((n + 1) ^ 2) T v * nf (D.q - D.qi) l v = genWord D μ n l (vec K T) T :=
  toPrim_spec D μ n _ (redWord_ok n) l T

end Coord

/-! ## Energies and the Gram matrix over `ℚ` -/

section Rat

/-- Balanced `q`-integer `[m]_q = q^{m−1} + q^{m−3} + ⋯ + q^{1−m}`. -/
def qintQ (q : ℚ) (m : ℕ) : ℚ := ∑ j ∈ Finset.range m, q ^ (m - 1 - 2 * j : ℤ)

/-- Balanced `q`-factorial. -/
def qfactQ (q : ℚ) : ℕ → ℚ
  | 0 => 1
  | m + 1 => qfactQ q m * qintQ q (m + 1)

/-- Quantum dimension by the `q`-hook formula, `d_q(λ) = [k]_q! / ∏_c [h(c)]_q`. -/
def qdimQ (q : ℚ) (lam : YoungDiagram) : ℚ :=
  qfactQ q lam.cells.card / ∏ c ∈ lam.cells, qintQ q (QOU.SchurWeyl.hookLength lam c)

/-- **Knot operator energy** `E(λ, q) = |d_q(λ)/[k]_q! − 1/[k]_q!|` (`def:knot-operator-energy`). -/
def energyQ (q : ℚ) (lam : YoungDiagram) : ℚ :=
  |qdimQ q lam - 1| / qfactQ q lam.cells.card

/-- The convention-D Markov parameter. -/
def zD (q : ℚ) : ℚ := q ^ 3 / (q ^ 2 + 1)

/-- The Ocneanu weight over `ℚ`, as a quotient (computable). -/
def ocneanuQ (q z : ℚ) (lam : YoungDiagram) : ℚ :=
  (∏ c ∈ lam.cells, (q ^ (2 * c.1) * (q ^ 2 - 1 - q * z) + q ^ (2 * c.2 + 1) * z))
    / (∏ c ∈ lam.cells, (q ^ (2 * QOU.SchurWeyl.hookLength lam c) - 1))

theorem ocneanuQ_eq (q z : ℚ) (lam : YoungDiagram) :
    ocneanuQ q z lam = QOU.SchurWeyl.ocneanuWeight q z lam :=
  (QOU.SchurWeyl.ocneanuWeight_eq_div q z lam).symm

/-- **Convention D kills every shape with a third row**: `w_λ(q, z_D) = 0` when `λ` has at
least three rows (`ocneanuWeight_conventionD_eq_zero_of_three_rows`). -/
theorem ocneanuQ_zD_three_rows (q : ℚ) (lam : YoungDiagram) (h : 0 < lam.rowLen 2) :
    ocneanuQ q (zD q) lam = 0 := by
  rw [ocneanuQ_eq]
  exact QOU.SchurWeyl.ocneanuWeight_conventionD_eq_zero_of_three_rows q (by positivity) lam h

/-- **The weights sum to `1`** at `q = 2`, for every `z` and every `n`:
`Σ_{|ν| = n} f^ν w_ν(2, z) = tr_M(1) = 1` (`sum_dim_ocneanuWeight_eq_one`, from the Markov
property of the trace). -/
theorem sum_weights (z : ℚ) (n : ℕ) :
    (∑ ν : {ν : YoungDiagram // ν.cells.card = n},
      (QOU.Mathlib.numStandardYoungTableaux ν.1 : ℚ) * ocneanuQ 2 z ν.1) = 1 := by
  simp only [ocneanuQ_eq]
  refine QOU.SchurWeyl.sum_dim_ocneanuWeight_eq_one (by norm_num) (fun k hk h => hk ?_) z n
  have h4 : ((2 : ℚ) ^ 2) ^ k = ((2 : ℚ) ^ 2) ^ (0 : ℤ) := by rw [h, zpow_zero]
  exact zpow_right_injective₀ (by norm_num) (by norm_num) h4

end Rat

/-! ## Concrete data: `H_3(q)` and `H_4(q)` at `q = 2` over `ℚ` -/

/-- The partitions of `3`. -/
def shapes3 : Fin 3 → YoungDiagram :=
  ![YoungDiagram.ofRowLens [3] (by decide), YoungDiagram.ofRowLens [2, 1] (by decide),
    YoungDiagram.ofRowLens [1, 1, 1] (by decide)]

/-- The partitions of `4`. -/
def shapes4 : Fin 5 → YoungDiagram :=
  ![YoungDiagram.ofRowLens [4] (by decide), YoungDiagram.ofRowLens [3, 1] (by decide),
    YoungDiagram.ofRowLens [2, 2] (by decide), YoungDiagram.ofRowLens [2, 1, 1] (by decide),
    YoungDiagram.ofRowLens [1, 1, 1, 1] (by decide)]

/-- Index set of the primitive operators of `H_3(q)`: a shape and a standard tableau. -/
abbrev Prim3 := Σ k : Fin 3, SYT (shapes3 k) 3

/-- Index set of the primitive operators of `H_4(q)`. -/
abbrev Prim4 := Σ k : Fin 5, SYT (shapes4 k) 4

open QOU.BraidKnot.SeminormalGeneral (ratData)

/-- Change of basis for `H_3(2)`. -/
def toPrim3 (l : Prim3) (v : Equiv.Perm (Fin 3)) : ℚ := toPrim ratData (shapes3 l.1) 2 3 l.2 v

/-- Change of basis for `H_4(2)`. -/
def toPrim4 (l : Prim4) (v : Equiv.Perm (Fin 4)) : ℚ := toPrim ratData (shapes4 l.1) 3 6 l.2 v

/-- Energies for `H_3(2)`. -/
def energy3 (l : Prim3) : ℚ := energyQ 2 (shapes3 l.1)

/-- Energies for `H_4(2)`. -/
def energy4 (l : Prim4) : ℚ := energyQ 2 (shapes4 l.1)

/-- Gram matrix for `H_3(2)`, convention D. -/
def gram3 (l m : Prim3) : ℚ := if l = m then ocneanuQ 2 (zD 2) (shapes3 l.1) else 0

/-- Gram matrix for `H_4(2)`, convention D. -/
def gram4 (l m : Prim4) : ℚ := if l = m then ocneanuQ 2 (zD 2) (shapes4 l.1) else 0

/-! ## Proved facts about the data

The Gram diagonal is the list of weights `w_λ(2, z_D)`, one per tableau, so its sum is
`Σ_λ f^λ w_λ = 1`; it is checked in the kernel (`decide +kernel`, exact arithmetic over `ℚ`)
and holds for every `n` by `sum_weights`. The weights of the shapes with three rows vanish. -/

/-- `w_{(1,1,1)}(2, z_D) = 0`. -/
theorem w111 : ocneanuQ 2 (zD 2) (shapes3 2) = 0 :=
  ocneanuQ_zD_three_rows 2 _ (YoungDiagram.mem_iff_lt_rowLen.mp (by decide))

/-- `w_{(2,1,1)}(2, z_D) = 0`. -/
theorem w211 : ocneanuQ 2 (zD 2) (shapes4 3) = 0 :=
  ocneanuQ_zD_three_rows 2 _ (YoungDiagram.mem_iff_lt_rowLen.mp (by decide))

/-- `w_{(1,1,1,1)}(2, z_D) = 0`. -/
theorem w1111 : ocneanuQ 2 (zD 2) (shapes4 4) = 0 :=
  ocneanuQ_zD_three_rows 2 _ (YoungDiagram.mem_iff_lt_rowLen.mp (by decide))

/-- The trace of the identity on `H_3(2)`: the Gram diagonal sums to `1`. -/
theorem gram3_trace : ∑ l : Prim3, gram3 l l = 1 := by decide +kernel

/-- The trace of the identity on `H_4(2)`. -/
theorem gram4_trace : ∑ l : Prim4, gram4 l l = 1 := by decide +kernel

/-! Evaluated checks (`#guard` runs the computation; these are checks, not proofs). The
identity has coordinate `1` on every primitive operator; `E((3)) = E((1,1,1)) = 0`. -/

#guard decide (∀ l : Prim3, toPrim3 l 1 = 1)

#guard decide (∀ l : Prim4, toPrim4 l 1 = 1)

#guard energyQ 2 (shapes3 0) == 0 && energyQ 2 (shapes3 2) == 0

-- The diagonal entries of `σ₀²` on `H_3(2)`: `q² = 4` on `(3)`, `q⁻² = 1/4` on `(1,1,1)`, and on
-- the two tableaux of `(2,1)` one of each (the eigenvalues of `σ₀` are `q` and `−q⁻¹`).
#guard (∑ l : Prim3, ∑ v, toPrim3 l v * nf (2 - 1/2 : ℚ) [(0 : Fin 2), 0] v) == 4 + 1/4 + 4 + 1/4

end QOU.Core.HeckeWedderburnData
