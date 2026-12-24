import BraidKnotOctonion.HeckeParabolicCharacter
import BraidKnotOctonion.SiteFamily
import BraidKnotOctonion.SkewHowe.Factors
import BraidKnotOctonion.TwoRowWeightCharacter
import QOU.Nuclear.NucleonBlockBranching

/-!
# The nucleon block trace is the trace on the two-row Specht module

Bean `qou-3egm` (block `prop:nucleon-block-spectral-coordinates`, item 3). Cut `3A` strands into `A`
nucleons of three strands. For `x_a ∈ H_3(q)`, one for each nucleon, let `x = x_1 ⊗ ⋯ ⊗ x_A` be
their product in `H_{3A}(q)`, `x_a` acting on the strands of nucleon `a` (`nucleus`). For a two-row
shape `(b, c)`, `b + c = 3A`, and `k ≥ 0`,

`χ^{(b,c)}(x^k) = ∑_S M(b − c, |S|) ∏_{a ∈ S} χ^{(2,1)}(x_a^k) ∏_{a ∉ S} χ^{(3)}(x_a^k)`,

where `S` runs over the sets of nucleons and `M(J, r)` (`coup (pattern A r) J`) is the number of ways
to couple `r` spins `1/2` and `A − r` spins `3/2` to the spin `J/2`. This is
`character_nucleus_pow`; `character_nucleus` is the case `k = 1`. The characters are those of the
seminormal representations, the Specht modules. The base ring is any commutative ring in which `q`
and the `1 − q^m`, `m ≠ 0`, are units.

Proof. A two-row character is a difference of two weight traces on `V^{⊗3A}`, `V = R²`
(`TwoRowWeight.character_twoRow`). On `V^{⊗3A}` the element `x` acts by the tensor product of the
kernels of the `x_a` (`jimboEnd_nucleus`), so its weight traces are the ones of the two-strand-state
model (`wTrace_kern`), and `wChar_eq_blockTrace` gives the formula in that model. For one nucleon
the same difference identifies the two traces of the model with `χ^{(2,1)}` and `χ^{(3)}`.

No cited input remains: quantum Schur–Weyl duality enters through Ram's Theorem 3.8, which is proved
in `BraidKnotOctonion.HeckeTensorFrobenius`.

-- Ref: [jimbo1986]; [ram1991-frobenius-formula] Theorem 3.8; [geckpfeiffer2000] Ch. 9.
-/

set_option autoImplicit false

namespace QOU.Nuclear.NucleonBlockSpecht

open Finset QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.HeckeFrobenius
open QOU.SchurWeyl.HeckeParabolic QOU.SchurWeyl.TwoRowWeight QOU.SchurWeyl.SiteEmbedding
open QOU.SchurWeyl.SiteFamily QOU.SchurWeyl.QuantumGLRing QOU.Braiding.JimboCoproduct
open QOU.Nuclear.NucleonSpectralVariety Module.SplitRestriction

variable {R : Type*} [CommRing R] {q qi : R} {A M : ℕ}

/-- The three strands of nucleon `a`. -/
def sites (hM : M + 1 = 3 * A) (a : Fin A) : Fin 3 ↪ Fin (M + 1) :=
  ⟨fun s => ⟨3 * a + s, by omega⟩, fun s t h => Fin.ext (by simpa using congrArg Fin.val h)⟩

theorem isSplit_sites (hM : M + 1 = 3 * A) : IsSplit (sites hM) := by
  constructor
  · rintro ⟨a, s⟩ ⟨b, t⟩ h
    have h' : 3 * (a : ℕ) + s = 3 * b + t := congrArg Fin.val h
    exact Prod.ext (Fin.ext (by simp only; omega)) (Fin.ext (by simp only; omega))
  · intro x
    exact ⟨(⟨x / 3, by omega⟩, ⟨x % 3, Nat.mod_lt _ (by omega)⟩),
      Fin.ext (Nat.div_add_mod (x : ℕ) 3)⟩

/-- `x_1 ⊗ ⋯ ⊗ x_A` in `H_{3A}(q)`, `x_a` on the strands of nucleon `a`. -/
noncomputable def nucleus (hM : M + 1 = 3 * A) (x : Fin A → Hecke R q qi 2) : Hecke R q qi M :=
  prodMap (fun a : Fin A => blockIncl q qi (3 * a) (by omega : 3 * (a : ℕ) + 2 ≤ M)) x

/-- Powers of `x` are the products of the powers of the `x_a`. -/
theorem nucleus_pow (hM : M + 1 = 3 * A) (x : Fin A → Hecke R q qi 2) (k : ℕ) :
    nucleus hM x ^ k = nucleus hM fun a => x a ^ k := by
  have hc : ∀ i j : Fin A, i ≠ j → ∀ y z : Hecke R q qi 2,
      Commute (blockIncl q qi (3 * i) (by omega : 3 * (i : ℕ) + 2 ≤ M) y)
        (blockIncl q qi (3 * j) (by omega : 3 * (j : ℕ) + 2 ≤ M) z) := fun i j hij y z => by
    have hne : (i : ℕ) ≠ j := fun e => hij (Fin.ext e)
    rcases lt_or_gt_of_ne hne with h | h
    · exact commute_blockIncl q qi _ _ (by omega) y z
    · exact (commute_blockIncl q qi _ _ (by omega) z y).symm
  induction k with
  | zero =>
    simp only [pow_zero, nucleus, prodMap, map_one]
    exact (List.prod_eq_one fun y hy => by obtain ⟨_, rfl⟩ := List.mem_ofFn.1 hy; rfl).symm
  | succ k ih =>
    rw [pow_succ, ih, nucleus, nucleus, prodMap_mul _ hc]
    simp only [pow_succ]
    rfl

/-! ### The action on `V^{⊗3A}` -/

/-- An element on the strands of nucleon `a` acts on the factors of nucleon `a`. -/
theorem jimboEnd_blockIncl (hqi : q * qi = 1) (hM : M + 1 = 3 * A) (a : Fin A)
    (y : Hecke R q qi 2) :
    (jimboEnd hqi (blockIncl q qi (3 * a) (by omega : 3 * (a : ℕ) + 2 ≤ M) y) :
        Module.End R (Tensor R 2 (M + 1))) =
      siteEnd (sites hM a) (jimboEnd hqi y : Module.End R (Tensor R 2 3)) := by
  rw [← SkewHowe.rhoGL_eq_jimboEnd, ← SkewHowe.rhoGL_eq_jimboEnd]
  refine DFunLike.congr_fun (QOU.SchurWeyl.Hecke.hom_ext R q qi 2
    (φ := (rhoGL (d := 2) q qi hqi M).comp (blockIncl q qi (3 * a) (by omega : 3 * (a : ℕ) + 2 ≤ M)))
    (ψ := (siteEnd (sites hM a)).comp (rhoGL (d := 2) q qi hqi 2)) fun i => ?_) y
  rw [AlgHom.comp_apply, AlgHom.comp_apply, blockIncl_σ, rhoGL_σ, rhoGL_σ, braidEnd, braidEnd,
    ← endOf_siteHom]
  exact congrArg _ (siteHom_strandBraid _ q qi (Fin.ext rfl) (Fin.ext rfl)).symm

/-- A product over distinct blocks is the tensor product of the operators. -/
theorem prod_siteEnd {n r N d : ℕ} {ι : Fin n → (Fin r ↪ Fin N)} (h : IsSplit ι)
    (X : Fin n → Module.End R (Tensor R d r)) (l : List (Fin n)) (hl : l.Nodup) :
    (l.map fun a => siteEnd (ι a) (X a)).prod =
      pt ι ι fun a => if a ∈ l then X a else LinearMap.id := by
  induction l with
  | nil => simp only [List.map_nil, List.prod_nil, List.not_mem_nil, if_false, pt_one h]; rfl
  | cons a l ih =>
    rw [List.nodup_cons] at hl
    rw [List.map_cons, List.prod_cons, ih hl.2]
    refine (siteEnd_comp_pt h _ a (X a)).trans (congrArg _ (funext fun b => ?_))
    by_cases hb : b = a
    · subst hb
      rw [Function.update_self, if_neg hl.1, if_pos List.mem_cons_self, LinearMap.comp_id]
    · rw [Function.update_of_ne hb]
      simp only [List.mem_cons, hb, false_or]

/-- `x_1 ⊗ ⋯ ⊗ x_A` acts by the tensor product of the operators of the `x_a`. -/
theorem jimboEnd_nucleus (hqi : q * qi = 1) (hM : M + 1 = 3 * A) (x : Fin A → Hecke R q qi 2) :
    (jimboEnd hqi (nucleus hM x) : Module.End R (Tensor R 2 (M + 1))) =
      pt (sites hM) (sites hM) fun a => (jimboEnd hqi (x a) : Module.End R (Tensor R 2 3)) := by
  rw [nucleus, prodMap, map_list_prod, List.map_ofFn]
  have e : (List.ofFn fun a : Fin A => (jimboEnd hqi (blockIncl q qi (3 * a)
      (by omega : 3 * (a : ℕ) + 2 ≤ M) (x a)) : Module.End R (Tensor R 2 (M + 1)))) =
      (List.finRange A).map fun a => siteEnd (sites hM a) (jimboEnd hqi (x a)) := by
    rw [List.ofFn_eq_map]
    exact List.map_congr_left fun a _ => jimboEnd_blockIncl hqi hM a (x a)
  refine (congrArg List.prod e).trans ((prod_siteEnd (isSplit_sites hM) _ _
    (List.nodup_finRange A)).trans ?_)
  simp only [List.mem_finRange, if_true]

theorem pt_diag {n r N d : ℕ} (ι : Fin n → (Fin r ↪ Fin N))
    (X : Fin n → Module.End R (Tensor R d r)) (c : Fin N → Fin d) :
    pt ι ι X (Pi.single c 1) c = ∏ a, X a (Pi.single (c ∘ ι a) 1) (c ∘ ι a) := by
  rw [pt_apply, sum_eq_single c (fun b _ hb => by rw [Pi.single_eq_of_ne hb, mul_zero])
    (fun h => absurd (mem_univ c) h), Pi.single_eq_same, mul_one]
  rfl

/-! ### The two-strand-state model -/

/-- The word of a state: `1` for an up strand. -/
def enc {k : ℕ} : (Fin k → Bool) ≃ (Fin k → Fin 2) := Equiv.arrowCongr (Equiv.refl _) finTwoEquiv.symm

theorem sum_sign {k : ℕ} (s : Fin k → Bool) :
    (∑ i, if s i then (1 : ℤ) else -1) = 2 * ones (enc s) - k := by
  have e : ∀ i, (if s i then (1 : ℤ) else -1) = 2 * ((enc s i : ℕ) : ℤ) - 1 := fun i => by
    show _ = 2 * (((finTwoEquiv.symm (s i) : Fin 2) : ℕ) : ℤ) - 1
    cases s i <;> rfl
  rw [sum_congr rfl fun i _ => e i, sum_sub_distrib, ← mul_sum, ones]
  simp

/-- The kernel of `y ∈ H_3(q)` on the states of three strands. -/
noncomputable def kern (hqi : q * qi = 1) (y : Hecke R q qi 2) (s t : NState) : R :=
  jimboEnd hqi y (Pi.single (enc t) 1) (enc s)

/-- The weight traces of one nucleon. -/
theorem nucTrace_kern (hqi : q * qi = 1) (y : Hecke R q qi 2) (w : ℕ) (d : ℤ)
    (hd : d = 2 * w - 3) : nucTrace (kern hqi y) d = weightTr hqi w y := by
  rw [nucTrace, weightTr, ← enc.sum_comp]
  refine sum_congr rfl fun s _ => if_congr ?_ rfl rfl
  have := sum_sign s
  rw [wt3, hd]
  push_cast at this
  omega

/-- **The weight traces of `x_1 ⊗ ⋯ ⊗ x_A`** are the ones of the tensor-product kernel. -/
theorem wTrace_kern (hqi : q * qi = 1) (hM : M + 1 = 3 * A) (x : Fin A → Hecke R q qi 2) (w : ℕ)
    (d : ℤ) (hd : d = 2 * w - 3 * A) :
    wTrace (fun a => kern hqi (x a)) d = weightTr hqi w (nucleus hM x) := by
  have hb : Function.Bijective fun c : Fin (M + 1) → Fin 2 => fun a => enc.symm (c ∘ sites hM a) :=
    (Equiv.arrowCongr (Equiv.refl _) enc.symm).bijective.comp (split_bijective (isSplit_sites hM))
  rw [wTrace, weightTr, ← hb.sum_comp]
  refine sum_congr rfl fun c _ => ?_
  have h1 : wtA (fun a => enc.symm (c ∘ sites hM a)) = 2 * ones c - 3 * A := by
    have h2 : ones c = ∑ a, ones (c ∘ sites hM a) := by
      unfold ones
      rw [← Fintype.sum_prod_type' fun a s => ((c ∘ sites hM a) s : ℕ)]
      exact ((Equiv.ofBijective _ (isSplit_sites hM)).sum_comp fun i => (c i : ℕ)).symm
    rw [wtA, h2]
    simp only [wt3, sum_sign, Equiv.apply_symm_apply, sum_sub_distrib, ← mul_sum]
    push_cast
    simp [mul_comm]
  refine if_congr (by rw [h1, hd]; omega) ?_ rfl
  have h3 := congrArg (fun T : Module.End R (Tensor R 2 (M + 1)) => T (Pi.single c 1) c)
    (jimboEnd_nucleus hqi hM x)
  refine Eq.trans ?_ (h3.trans (pt_diag _ _ c)).symm
  exact prod_congr rfl fun a _ => by simp only [kern, Equiv.apply_symm_apply]

/-! ### The block formula -/

variable (hqi : q * qi = 1) (hq : GenericUnits q)

/-- **The nucleon block formula.** The character of the Specht module of the two-row shape `(b, c)`
at `x_1 ⊗ ⋯ ⊗ x_A` is the sum over the sets `S` of nucleons of the coupling count of `|S|` spins
`1/2` and `A − |S|` spins `3/2` to spin `(b − c)/2`, times `∏_{a ∈ S} χ^{(2,1)}(x_a)` and
`∏_{a ∉ S} χ^{(3)}(x_a)`. -/
theorem character_nucleus (hM : M + 1 = 3 * A) {b c : ℕ} (hcb : c ≤ b)
    (hN : (twoRow b c hcb).cells.card = M + 1) (x : Fin A → Hecke R q qi 2) :
    character qi hqi hq M hN (nucleus hM x) = ∑ S : Finset (Fin A),
      (coup (pattern A S.card) (b - c) : R) *
        (∏ a ∈ S, character qi hqi hq 2 (card_twoRow (show 1 ≤ 2 by omega)) (x a)) *
        ∏ a ∈ Sᶜ, character qi hqi hq 2 (card_twoRow (show 0 ≤ 3 by omega)) (x a) := by
  have hbc : b + c = M + 1 := (card_twoRow hcb).symm.trans hN
  let K : ℕ → NState → NState → R := fun a => if h : a < A then kern hqi (x ⟨a, h⟩) else 0
  have hK : ∀ a : Fin A, K a = kern hqi (x a) := fun a => dif_pos a.2
  have h3 : ∀ a, nucTrace (K a) (-3) = nucTrace (K a) 3 := fun a => by
    by_cases h : a < A
    · rw [show K a = _ from dif_pos h, nucTrace_kern hqi _ 0 (-3) rfl, nucTrace_kern hqi _ 3 3 rfl]
      exact weightTr_symm (w := 0) (w' := 3) hqi hq rfl _
    · rw [show K a = 0 from dif_neg h]; simp [nucTrace]
  have h1 : ∀ a, nucTrace (K a) (-1) = nucTrace (K a) 1 := fun a => by
    by_cases h : a < A
    · rw [show K a = _ from dif_pos h, nucTrace_kern hqi _ 1 (-1) rfl, nucTrace_kern hqi _ 2 1 rfl]
      exact weightTr_symm (w := 1) (w' := 2) hqi hq rfl _
    · rw [show K a = 0 from dif_neg h]; simp [nucTrace]
  have h := wChar_eq_blockTrace K h3 h1 A (b - c)
  simp only [hK] at h
  rw [character_twoRow hqi hq hcb hN, ← wTrace_kern hqi hM x b ((b - c : ℕ) : ℤ) (by omega),
    ← wTrace_kern hqi hM x (b + 1) (((b - c : ℕ) : ℤ) + 2) (by push_cast; omega)]
  refine h.trans (sum_congr rfl fun S _ => ?_)
  have e3 : ∀ a, nucTrace (kern hqi (x a)) 3 =
      character qi hqi hq 2 (card_twoRow (show 0 ≤ 3 by omega)) (x a) := fun a => by
    rw [character_twoRow hqi hq, nucTrace_kern hqi _ 3 3 rfl, weightTr_eq_zero (w := 3 + 1) hqi (by omega),
      sub_zero]
  have e1 : ∀ a, nucTrace (kern hqi (x a)) 1 - nucTrace (kern hqi (x a)) 3 =
      character qi hqi hq 2 (card_twoRow (show 1 ≤ 2 by omega)) (x a) := fun a => by
    rw [character_twoRow hqi hq, nucTrace_kern hqi _ 3 3 rfl, nucTrace_kern hqi _ 2 1 rfl]
  simp only [e1]
  simp only [e3]

/-- **The block trace of every power**: the formula of `prop:nucleon-block-spectral-coordinates`,
item 3, for the Specht module of the two-row shape `(b, c)`. -/
theorem character_nucleus_pow (hM : M + 1 = 3 * A) {b c : ℕ} (hcb : c ≤ b)
    (hN : (twoRow b c hcb).cells.card = M + 1) (x : Fin A → Hecke R q qi 2) (k : ℕ) :
    character qi hqi hq M hN (nucleus hM x ^ k) = ∑ S : Finset (Fin A),
      (coup (pattern A S.card) (b - c) : R) *
        (∏ a ∈ S, character qi hqi hq 2 (card_twoRow (show 1 ≤ 2 by omega)) (x a ^ k)) *
        ∏ a ∈ Sᶜ, character qi hqi hq 2 (card_twoRow (show 0 ≤ 3 by omega)) (x a ^ k) := by
  rw [nucleus_pow]
  exact character_nucleus hqi hq hM hcb hN _

end QOU.Nuclear.NucleonBlockSpecht
