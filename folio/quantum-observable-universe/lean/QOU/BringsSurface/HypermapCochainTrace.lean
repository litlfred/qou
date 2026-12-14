import QOU.BringsSurface.HopfTraceThreeTerm
import MathlibExt.HypermapEuler
import Mathlib.GroupTheory.Perm.Cycle.Factors
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Cellular cochains of a hypermap and the trace of a symmetry on `H¹`

Stages S2 and S3 of the `H¹` bridge (`qou-w8es`, audit
`docs/audits/2026-12-14-s5-genus-four-signature.md`, Addendum 1).

A hypermap is a pair of permutations `σ, τ` of a finite set `D` of darts. Its cellular complex
is the Walsh map: black vertices are the cycles of `σ`, white vertices the cycles of `τ`, edges
the darts, faces the cycles of `x = σ * τ`. Over a field `K` the cochains are

* `C⁰ = (σ-cycles → K) × (τ-cycles → K)`,
* `C¹ = D → K`,
* `C² = (x-cycles → K)`,

with `(d₀ f)(d) = f_white[d] − f_black[d]` and `(d₁ z)[c] = Σ_{e ∈ c} (z e − z (τ e))`.

A permutation `h` of `D` commuting with `σ` and `τ` acts on all three by pull-back. For a
connected hypermap (`numComp σ τ = 1`):

* `H⁰` and `H²` are one-dimensional and `h` acts on each as the identity (S3);
* the trace of `h` on `C⁰`, `C¹`, `C²` is the number of black and white vertices, darts and
  faces it fixes (S2);

so by the Hopf trace formula (`HopfTraceThreeTerm.hopf_trace`)

  `tr (h | H¹) = 2 − #fixed vertices − #fixed faces + #fixed darts`.

-- Ref: [walsh1975] T. R. S. Walsh, Hypermaps versus bipartite maps, J. Combin. Theory B 18 (1975).
-- Ref: [hatcher2002] A. Hatcher, Algebraic Topology, Thm 2C.3.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.BringsSurface.HypermapCochainTrace

open Equiv Equiv.Perm LinearMap Submodule Module Finset
open QOU.BringsSurface.HopfTraceThreeTerm
open Hypermap (numComp compRel compRel_of_stab stab)

variable {K : Type*} [Field K]

/-! ## Trace of a pull-back along a permutation -/

section PermTrace

variable {Q : Type*} [Fintype Q] [DecidableEq Q]

/-- Pull-back of functions along a permutation. -/
def pull (e : Perm Q) : (Q → K) →ₗ[K] (Q → K) := LinearMap.funLeft K K e

@[simp] theorem pull_apply (e : Perm Q) (f : Q → K) (q : Q) : pull e f q = f (e q) := rfl

/-- The trace of a permutation's pull-back is its number of fixed points. -/
theorem trace_pull (e : Perm Q) :
    trace K (Q → K) (pull e) = ((univ.filter fun q => e q = q).card : K) := by
  have hsum : pull (K := K) e =
      ∑ q, (LinearMap.proj (R := K) (φ := fun _ : Q => K) (e q)).smulRight (Pi.single q (1 : K)) := by
    apply LinearMap.ext; intro f; funext x
    simp only [pull_apply, LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.smulRight_apply,
      LinearMap.coe_proj, Function.eval, Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite,
      mul_one, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rw [hsum, map_sum]
  simp only [LinearMap.trace_smulRight, LinearMap.coe_proj, Function.eval, Pi.single_apply]
  rw [Finset.sum_boole]

end PermTrace

/-! ## Cycles -/

variable {D : Type*} [Fintype D] [DecidableEq D]

/-- The cycles of a permutation. -/
abbrev Cyc (π : Perm D) := Quotient (SameCycle.setoid π)

instance instDecEqCyc (π : Perm D) : DecidableEq (Cyc π) :=
  @Quotient.decidableEq _ (SameCycle.setoid π) (fun a b => instDecidableRelSameCycle π a b)

instance instFintypeCyc (π : Perm D) : Fintype (Cyc π) :=
  @Quotient.fintype _ _ (SameCycle.setoid π) (fun a b => instDecidableRelSameCycle π a b)

/-- The cycle through a dart. -/
def cyc (π : Perm D) (a : D) : Cyc π := Quotient.mk _ a

theorem cyc_surjective (π : Perm D) : Function.Surjective (cyc π) := Quotient.mk_surjective

theorem cyc_apply (π : Perm D) (a : D) : cyc π (π a) = cyc π a :=
  Quotient.sound (sameCycle_apply_left.2 (SameCycle.refl π a))

theorem sameCycle_map {π h : Perm D} (hc : Commute h π) {a b : D} (hab : SameCycle π a b) :
    SameCycle π (h a) (h b) := by
  obtain ⟨i, rfl⟩ := hab
  refine ⟨i, ?_⟩
  rw [← Perm.mul_apply, ← Perm.mul_apply, (hc.zpow_right i).eq]

/-- The permutation of cycles induced by a commuting permutation. -/
def cycPerm (π h : Perm D) (hc : Commute h π) : Perm (Cyc π) :=
  Quotient.congr h (fun a b => ⟨fun hab => sameCycle_map hc hab, fun hab => by
    have := sameCycle_map hc.inv_left hab
    simpa only [Perm.inv_apply_self] using this⟩)

@[simp] theorem cycPerm_cyc (π h : Perm D) (hc : Commute h π) (a : D) :
    cycPerm π h hc (cyc π a) = cyc π (h a) := rfl

/-! ## The cochain complex -/

variable (σ τ : Perm D)

/-- `C⁰`: functions on black and white vertices. -/
abbrev C0 (K : Type*) [Field K] := (Cyc σ → K) × (Cyc τ → K)

/-- `C²`: functions on faces. -/
abbrev C2 (K : Type*) [Field K] := Cyc (σ * τ) → K

/-- `d₀ f (d) = f_white[d] − f_black[d]`. -/
def d0 : C0 σ τ K →ₗ[K] (D → K) where
  toFun f d := f.2 (cyc τ d) - f.1 (cyc σ d)
  map_add' f g := by ext d; simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply]; ring
  map_smul' a f := by ext d; simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply,
    smul_eq_mul, RingHom.id_apply]; ring

/-- `d₁ z [c] = Σ_{e ∈ c} (z e − z (τ e))`. -/
def d1 : (D → K) →ₗ[K] C2 σ τ K where
  toFun z c := ∑ e, if cyc (σ * τ) e = c then z e - z (τ e) else 0
  map_add' z w := by
    ext c; simp only [Pi.add_apply, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun e _ => ?_
    split_ifs <;> ring
  map_smul' a z := by
    ext c; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    refine Finset.sum_congr rfl fun e _ => ?_
    split_ifs <;> ring

theorem d0_apply (f : C0 σ τ K) (d : D) : d0 σ τ f d = f.2 (cyc τ d) - f.1 (cyc σ d) := rfl

theorem d1_apply (z : D → K) (c : Cyc (σ * τ)) :
    d1 σ τ z c = ∑ e, if cyc (σ * τ) e = c then z e - z (τ e) else 0 := rfl

theorem d1_d0 (f : C0 σ τ K) : d1 σ τ (d0 σ τ f) = 0 := by
  ext c
  set G : D → K := fun e => if cyc (σ * τ) e = c then f.1 (cyc σ e) else 0 with hG
  have hterm : ∀ e, (if cyc (σ * τ) e = c then d0 σ τ f e - d0 σ τ f (τ e) else 0) =
      G ((σ * τ) e) - G e := by
    intro e
    have hx : cyc (σ * τ) ((σ * τ) e) = cyc (σ * τ) e := cyc_apply _ e
    have hb : cyc σ ((σ * τ) e) = cyc σ (τ e) := by rw [Perm.mul_apply, cyc_apply]
    have hw : cyc τ (τ e) = cyc τ e := cyc_apply _ e
    simp only [hG, hx, d0_apply, hb, hw]
    split_ifs <;> ring
  rw [d1_apply, Finset.sum_congr rfl fun e _ => hterm e, Finset.sum_sub_distrib,
    Equiv.sum_comp (σ * τ) G, sub_self]
  rfl

/-! ## The symmetry -/

variable {σ τ} (h : Perm D) (hσ : Commute h σ) (hτ : Commute h τ)

/-- `h` on `C⁰`. -/
def g0 : C0 σ τ K →ₗ[K] C0 σ τ K :=
  LinearMap.prodMap (pull (cycPerm σ h hσ)) (pull (cycPerm τ h hτ))

/-- `h` on `C²`. -/
def g2 : C2 σ τ K →ₗ[K] C2 σ τ K := pull (cycPerm (σ * τ) h (hσ.mul_right hτ))

theorem d0_g0 (f : C0 σ τ K) : d0 σ τ (g0 h hσ hτ f) = pull h (d0 σ τ f) := by
  ext d; rfl

theorem d1_g1 (z : D → K) : d1 σ τ (pull h z) = g2 h hσ hτ (d1 σ τ z) := by
  ext c
  simp only [g2, pull_apply, d1_apply]
  conv_rhs => rw [← Equiv.sum_comp h]
  refine Finset.sum_congr rfl fun e _ => ?_
  have hce : cyc (σ * τ) (h e) = cycPerm (σ * τ) h (hσ.mul_right hτ) (cyc (σ * τ) e) := rfl
  have hte : τ (h e) = h (τ e) := by rw [← Perm.mul_apply, ← Perm.mul_apply, hτ.eq]
  simp only [hce, Equiv.apply_eq_iff_eq, hte]

/-! ## Connectivity -/

theorem compRel_all (hconn : numComp σ τ = 1) (z w : D) : compRel σ τ z w := by
  have hu := (Nat.card_eq_one_iff_unique.mp hconn).1
  exact Quotient.exact (Subsingleton.elim (Quotient.mk _ z) (Quotient.mk _ w))

theorem nonempty_of_conn (hconn : numComp σ τ = 1) : Nonempty D := by
  have hn := (Nat.card_eq_one_iff_unique.mp hconn).2
  obtain ⟨q⟩ := hn
  induction q using Quotient.inductionOn with
  | h a => exact ⟨a⟩

/-- A function constant along `σ` and `τ` on a connected hypermap is constant. -/
theorem const_of_conn {β : Type*} (hconn : numComp σ τ = 1) (k : D → β)
    (hkσ : ∀ u, k (σ u) = k u) (hkτ : ∀ u, k (τ u) = k u) (z w : D) : k z = k w :=
  compRel_of_stab (k := k) hkσ hkτ (compRel_all hconn z w)

/-! ## `H⁰` -/

theorem ker_d0_const (hconn : numComp σ τ = 1) {f : C0 σ τ K} (hf : f ∈ ker (d0 σ τ))
    (a b : D) : f.1 (cyc σ a) = f.1 (cyc σ b) ∧ f.2 (cyc τ a) = f.1 (cyc σ a) := by
  have hf' : ∀ d, f.2 (cyc τ d) = f.1 (cyc σ d) := fun d => by
    have := congrFun (mem_ker.mp hf) d
    rw [d0_apply, Pi.zero_apply, sub_eq_zero] at this
    exact this
  refine ⟨const_of_conn hconn (fun d => f.1 (cyc σ d)) (fun u => by simp only [cyc_apply])
    (fun u => ?_) a b, hf' a⟩
  simp only
  rw [← hf', cyc_apply, hf']

/-- The constant vector `(1, 1)`. -/
def one0 : C0 σ τ K := (fun _ => 1, fun _ => 1)

theorem ker_d0_eq_span (hconn : numComp σ τ = 1) :
    ker (d0 σ τ) = K ∙ (one0 : C0 σ τ K) := by
  obtain ⟨a⟩ := nonempty_of_conn hconn
  apply le_antisymm
  · intro f hf
    rw [mem_span_singleton]
    refine ⟨f.1 (cyc σ a), ?_⟩
    obtain ⟨h1, -⟩ := ker_d0_const hconn hf a a
    ext q
    · induction q using Quotient.inductionOn with
      | h b =>
        simp only [one0, Prod.smul_fst, Pi.smul_apply, smul_eq_mul, mul_one]
        exact ((ker_d0_const hconn hf b a).1).symm
    · induction q using Quotient.inductionOn with
      | h b =>
        simp only [one0, Prod.smul_snd, Pi.smul_apply, smul_eq_mul, mul_one]
        obtain ⟨hb1, hb2⟩ := ker_d0_const hconn hf b a
        show f.1 (cyc σ a) = f.2 (cyc τ b)
        rw [hb2, hb1]
  · rw [span_le, Set.singleton_subset_iff, SetLike.mem_coe, mem_ker]
    ext d; simp [d0_apply, one0]

theorem finrank_ker_d0 (hconn : numComp σ τ = 1) : finrank K (ker (d0 σ τ (K := K))) = 1 := by
  obtain ⟨a⟩ := nonempty_of_conn hconn
  rw [ker_d0_eq_span hconn]
  apply finrank_span_singleton
  intro h0
  have := congrFun (congrArg Prod.fst h0) (cyc σ a)
  simp [one0] at this

theorem trace_H0 (hconn : numComp σ τ = 1) :
    trace K (ker (d0 σ τ (K := K))) (gH0 (d0 σ τ (K := K)) (g0 h hσ hτ) (pull h) (d0_g0 h hσ hτ)) = 1 := by
  have hid : gH0 (d0 σ τ (K := K)) (g0 h hσ hτ) (pull h) (d0_g0 h hσ hτ) = LinearMap.id := by
    ext ⟨f, hf⟩ : 1
    apply Subtype.ext
    ext q
    · induction q using Quotient.inductionOn with
      | h b => exact (ker_d0_const hconn hf (h b) b).1
    · induction q using Quotient.inductionOn with
      | h b =>
        show f.2 (cyc τ (h b)) = f.2 (cyc τ b)
        rw [(ker_d0_const hconn hf (h b) b).2, (ker_d0_const hconn hf b b).2,
          (ker_d0_const hconn hf (h b) b).1]
  rw [hid, trace_id, finrank_ker_d0 hconn, Nat.cast_one]

/-! ## `H²` -/

/-- Sum over faces. -/
def eps : C2 σ τ K →ₗ[K] K where
  toFun w := ∑ c, w c
  map_add' _ _ := Finset.sum_add_distrib
  map_smul' _ _ := by simp [Finset.mul_sum]

theorem eps_d1 (z : D → K) : eps (d1 σ τ z) = 0 := by
  simp only [eps, LinearMap.coe_mk, AddHom.coe_mk, d1_apply]
  rw [Finset.sum_comm]
  simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rw [Finset.sum_sub_distrib, Equiv.sum_comp τ z, sub_self]

/-- Face indicator. -/
def delta (e : D) : C2 σ τ K := Pi.single (cyc (σ * τ) e) 1

theorem d1_single (e : D) :
    d1 σ τ (Pi.single e (1 : K)) = delta (σ := σ) (τ := τ) e - delta (τ⁻¹ e) := by
  ext c
  set A : D → K := fun e' => if cyc (σ * τ) e' = c then (Pi.single e (1 : K) : D → K) e' else 0 with hA
  set B : D → K := fun e' => if cyc (σ * τ) e' = c then (Pi.single e (1 : K) : D → K) (τ e') else 0
    with hB
  have hsplit : d1 σ τ (Pi.single e (1 : K)) c = ∑ e', A e' - ∑ e', B e' := by
    rw [d1_apply, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun e' _ => ?_
    simp only [hA, hB]; split_ifs <;> ring
  have hAs : ∑ e', A e' = if cyc (σ * τ) e = c then 1 else 0 := by
    rw [Finset.sum_eq_single e]
    · simp [hA]
    · intro b _ hb; simp [hA, Pi.single_apply, hb]
    · intro h; exact absurd (Finset.mem_univ e) h
  have hBs : ∑ e', B e' = if cyc (σ * τ) (τ⁻¹ e) = c then 1 else 0 := by
    rw [← Equiv.sum_comp τ⁻¹ B, Finset.sum_eq_single e]
    · simp only [hB]; rw [Perm.apply_inv_self]; simp
    · intro b _ hb; simp [hB, Pi.single_apply, hb]
    · intro h; exact absurd (Finset.mem_univ e) h
  rw [hsplit, hAs, hBs]
  simp only [delta, Pi.sub_apply, Pi.single_apply, eq_comm (a := c)]

/-- The face-indicator differences span the kernel of `eps`. -/
theorem ker_eps_le_range (hconn : numComp σ τ = 1) :
    ker (eps (σ := σ) (τ := τ) (K := K)) ≤ LinearMap.range (d1 σ τ (K := K)) := by
  obtain ⟨e₀⟩ := nonempty_of_conn hconn
  set R := LinearMap.range (d1 σ τ (K := K))
  set k : D → Prop := fun e => delta (σ := σ) (τ := τ) (K := K) e - delta e₀ ∈ R with hk
  have hinv : ∀ e, k (τ⁻¹ e) ↔ k e := by
    intro e
    have hmem : delta (σ := σ) (τ := τ) (K := K) e - delta (τ⁻¹ e) ∈ R :=
      ⟨Pi.single e 1, d1_single e⟩
    simp only [hk]
    constructor
    · intro h; have := R.add_mem hmem h; rwa [sub_add_sub_cancel] at this
    · intro h; have := R.sub_mem h hmem; rwa [sub_sub_sub_cancel_left] at this
  have hx : ∀ e, delta (σ := σ) (τ := τ) (K := K) ((σ * τ) e) = delta e := by
    intro e; simp only [delta, cyc_apply]
  have hkτ : ∀ u, k (τ u) = k u := fun u => by
    have := hinv (τ u); rw [Perm.inv_apply_self] at this; exact propext this.symm
  have hkσ : ∀ u, k (σ u) = k u := fun u => by
    have hsu : σ u = (σ * τ) (τ⁻¹ u) := by rw [Perm.mul_apply, Perm.apply_inv_self]
    have : k ((σ * τ) (τ⁻¹ u)) = k (τ⁻¹ u) := by simp only [hk, hx]
    rw [hsu, this]; exact propext (hinv u)
  have hall : ∀ e, k e := fun e => by
    rw [const_of_conn hconn k hkσ hkτ e e₀]; simp [hk]
  intro w hw
  have hw0 : ∑ c, w c = 0 := hw
  have hdec : w = ∑ c, w c • ((Pi.single c (1 : K) : C2 σ τ K) -
      Pi.single (cyc (σ * τ) e₀) 1) := by
    simp only [smul_sub, Finset.sum_sub_distrib, ← Finset.sum_smul, hw0, zero_smul, sub_zero]
    ext q
    simp [Finset.sum_apply, Pi.single_apply]
  rw [hdec]
  refine R.sum_mem fun c _ => R.smul_mem _ ?_
  obtain ⟨e, rfl⟩ := cyc_surjective (σ * τ) c
  exact hall e

theorem range_d1_eq (hconn : numComp σ τ = 1) :
    LinearMap.range (d1 σ τ (K := K)) = ker (eps (σ := σ) (τ := τ)) := by
  refine le_antisymm ?_ (ker_eps_le_range hconn)
  rintro _ ⟨z, rfl⟩; exact eps_d1 z

theorem finrank_H2 (hconn : numComp σ τ = 1) :
    finrank K (C2 σ τ K ⧸ LinearMap.range (d1 σ τ (K := K))) = 1 := by
  obtain ⟨e₀⟩ := nonempty_of_conn hconn
  rw [range_d1_eq hconn, (eps (σ := σ) (τ := τ) (K := K)).quotKerEquivRange.finrank_eq]
  have htop : LinearMap.range (eps (σ := σ) (τ := τ) (K := K)) = ⊤ := by
    rw [range_eq_top]
    intro a
    refine ⟨Pi.single (cyc (σ * τ) e₀) a, ?_⟩
    simp [eps, Finset.sum_pi_single']
  rw [htop, finrank_top, finrank_self]

theorem trace_H2 (hconn : numComp σ τ = 1) :
    trace K (C2 σ τ K ⧸ LinearMap.range (d1 σ τ (K := K))) (gH2 (d1 σ τ (K := K)) (pull h) (g2 h hσ hτ) (d1_g1 h hσ hτ)) = 1 := by
  have hid : gH2 (d1 σ τ (K := K)) (pull h) (g2 h hσ hτ) (d1_g1 h hσ hτ) = LinearMap.id := by
    apply LinearMap.ext
    intro w
    induction w using Submodule.Quotient.induction_on with
    | H w =>
      simp only [gH2, mapQ_apply, id_apply]
      rw [Submodule.Quotient.eq, range_d1_eq hconn, mem_ker, map_sub, sub_eq_zero]
      simp only [eps, LinearMap.coe_mk, AddHom.coe_mk, g2, pull_apply]
      exact Equiv.sum_comp _ w
  rw [hid, trace_id, finrank_H2 hconn, Nat.cast_one]

/-! ## Traces on cochains and the trace on `H¹` -/

/-- Number of fixed points of a permutation, in `K`. -/
def fixK {Q : Type*} [Fintype Q] [DecidableEq Q] (e : Perm Q) : K :=
  ((univ.filter fun q => e q = q).card : K)

/-- **Trace of a symmetry on `H¹` of a connected hypermap.** -/
theorem trace_H1 (hconn : numComp σ τ = 1) :
    trace K (ker (d1 σ τ (K := K)) ⧸ B1 (d0 σ τ (K := K)) (d1 σ τ (K := K)))
        (gH1 (d0 σ τ (K := K)) (d1 σ τ (K := K)) (g0 h hσ hτ) (pull h) (g2 h hσ hτ) (d0_g0 h hσ hτ)
          (d1_g1 h hσ hτ)) =
      2 - (fixK (K := K) (cycPerm σ h hσ) + fixK (K := K) (cycPerm τ h hτ)
        + fixK (K := K) (cycPerm (σ * τ) h (hσ.mul_right hτ))) + fixK (K := K) h := by
  have H := hopf_trace (d0 σ τ (K := K)) (d1 σ τ (K := K)) (g0 h hσ hτ) (pull h) (g2 h hσ hτ) (d1_d0 σ τ)
    (d0_g0 h hσ hτ) (d1_g1 h hσ hτ)
  rw [trace_H0 h hσ hτ hconn, trace_H2 h hσ hτ hconn] at H
  have t0 : trace K (C0 σ τ K) (g0 h hσ hτ) =
      fixK (K := K) (cycPerm σ h hσ) + fixK (K := K) (cycPerm τ h hτ) := by
    rw [g0, trace_prodMap', trace_pull, trace_pull]; rfl
  have t1 : trace K (D → K) (pull h) = fixK (K := K) h := trace_pull h
  have t2 : trace K (C2 σ τ K) (g2 h hσ hτ) = fixK (K := K) (cycPerm (σ * τ) h (hσ.mul_right hτ)) :=
    trace_pull _
  rw [t0, t1, t2] at H
  linear_combination H

end QOU.BringsSurface.HypermapCochainTrace
