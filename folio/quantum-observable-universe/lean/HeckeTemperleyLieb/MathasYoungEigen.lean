import HeckeTemperleyLieb.CompositionMurphy
import HeckeTemperleyLieb.PermLength
import HeckeTemperleyLieb.TwMul

/-!
# Mathas, Lemma 3.2: `m_μ T_w = q^{ℓ(w)} m_μ` for every `w ∈ S_μ`

Mathas, *Iwahori–Hecke algebras and Schur algebras of the symmetric group*, Univ. Lecture
Ser. 15, AMS (1999), Lemma 3.2, p. 18. For a composition `μ` of `n+1` with Young subgroup
`S_μ`, put `m_μ = Σ_{w ∈ S_μ} T_w` (here `xComp`). Then `m_μ T_w = q^{ℓ(w)} m_μ` for every
`w ∈ S_μ`. The Hecke algebra is Mathas' `H_{K,q}(S_{n+1})`, `T_s² = (q − 1)T_s + q`
(`QOU.Hecke.IwahoriHecke`), over a field `K`.

`CompositionMurphy.xComp_mul_σ` is the generator case `w = s_i`. The general case follows the
source's proof: write `w = v · s_i` with `ℓ(w) = ℓ(v) + 1` and `s_i ∈ S_μ`, so
`m_μ T_w = m_μ T_{s_i} T_v = q · m_μ T_v`, and induct on `ℓ(w)`. The one fact the source leaves
to the reader is that such an `s_i` exists: a non-identity `w` has an adjacent descent
`w(i) > w(i+1)`, and since `w` preserves the blocks of `μ`, which are intervals, `i` and `i+1`
lie in the same block (`descent_same_block`).

-- Ref: [mathas1999] Mathas (1999), Lemma 3.2, p. 18 (and Thm 1.11 for the multiplication rules)
-/

namespace QOU.BraidKnot.CompositionMurphy

open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.HeckeMurphy QOU.Hecke.TwBasis Equiv
open QOU.Hecke.SymmetricCoxeter (permCoxeterSystem)

variable (K : Type*) [CommRing K] (q : K) {n : ℕ}

/-- The block index of a composition is monotone. -/
theorem index_mono {m : ℕ} (c : Composition m) {x y : Fin m} (h : x ≤ y) :
    c.index x ≤ c.index y := by
  by_contra hlt
  push_neg at hlt
  have h1 := c.lt_sizeUpTo_index_succ y
  have h2 := c.sizeUpTo_index_le x
  have h3 : c.sizeUpTo ((c.index y : ℕ) + 1) ≤ c.sizeUpTo (c.index x) :=
    c.monotone_sizeUpTo (Nat.succ_le_of_lt hlt)
  have : (y : ℕ) < x := by simp only [Fin.val_succ] at h1; omega
  exact absurd h (not_le.mpr this)

/-- A permutation with no adjacent descent is the identity. -/
theorem eq_one_of_no_descent (w : Perm (Fin (n + 1)))
    (h : ∀ i : Fin n, w i.castSucc < w i.succ) : w = 1 := by
  have hmono : StrictMono w := Fin.strictMono_iff_lt_succ.mpr h
  have := Subsingleton.elim (StrictMono.orderIsoOfSurjective w hmono w.surjective)
    (OrderIso.refl _)
  ext j
  exact congrArg Fin.val (congrArg (fun e : Fin (n + 1) ≃o Fin (n + 1) => e j) this)

/-- **A descent of an element of `S_μ` lies inside a block.** -/
theorem descent_same_block (c : Composition (n + 1)) {w : Perm (Fin (n + 1))}
    (hw : w ∈ youngOfComp c) {i : Fin n} (hdesc : w i.succ < w i.castSucc) :
    c.index i.castSucc = c.index i.succ := by
  rw [mem_youngOfComp] at hw
  have hpres : ∀ l, c.index (w l) = c.index l := fun l => by
    have := hw (w l); rwa [Equiv.symm_apply_apply, eq_comm] at this
  apply le_antisymm (index_mono c (Fin.castSucc_le_succ i))
  have := index_mono c hdesc.le
  rwa [hpres, hpres] at this

/-- **Mathas (1999), Lemma 3.2.** For a composition `μ` of `n+1` and every `w` in its Young
subgroup `S_μ`, `m_μ T_w = q^{ℓ(w)} m_μ`, where `m_μ = Σ_{v ∈ S_μ} T_v` (`xComp`) and `ℓ` is
the Coxeter length.
Cited result: hecke-alg#lemma:3.2 -/
theorem xComp_mul_Tw (c : Composition (n + 1)) [DecidablePred (· ∈ youngOfComp c)] :
    ∀ w ∈ youngOfComp c,
      xComp K q c * Tw K q n w = q ^ (permCoxeterSystem n).length w • xComp K q c := by
  suffices h : ∀ L, ∀ w ∈ youngOfComp c, (permCoxeterSystem n).length w = L →
      xComp K q c * Tw K q n w = q ^ L • xComp K q c from
    fun w hw => h _ w hw rfl
  intro L
  induction L with
  | zero =>
    intro w _ hL
    rw [(permCoxeterSystem n).length_eq_zero_iff.mp hL, Tw_one, mul_one, pow_zero, one_smul]
  | succ L ih =>
    intro w hw hL
    have hw1 : w ≠ 1 := by
      rintro rfl; rw [(permCoxeterSystem n).length_one] at hL; omega
    obtain ⟨i, hi⟩ : ∃ i : Fin n, ¬ w i.castSucc < w i.succ := by
      by_contra hcon; push_neg at hcon; exact hw1 (eq_one_of_no_descent w hcon)
    have hdesc : w i.succ < w i.castSucc :=
      lt_of_le_of_ne (not_lt.mp hi) (fun h => Fin.castSucc_lt_succ (i := i) |>.ne (w.injective h.symm))
    have hblock := descent_same_block c hw hdesc
    set v := w * sw i with hv
    have hvw : v * sw i = w := by rw [hv, mul_assoc, Equiv.swap_mul_self, mul_one]
    have hvasc : v i.castSucc < v i.succ := by
      simp only [hv, Perm.mul_apply, sw, Equiv.swap_apply_left, Equiv.swap_apply_right]
      exact hdesc
    have hlen : (permCoxeterSystem n).length v = L := by
      have := (QOU.Hecke.Inversions.length_mul_swap_eq_succ_iff v i).mpr hvasc
      rw [show v * Equiv.swap i.castSucc i.succ = w from hvw, hL] at this
      omega
    have hsi : sw i ∈ youngOfComp c := mem_youngOfComp_sw.mpr hblock
    have hvmem : v ∈ youngOfComp c := (youngOfComp c).mul_mem hw hsi
    have hT : Tw K q n w = QOU.Hecke.IwahoriHecke.σ K q n i * Tw K q n v := by
      rw [σ_mul_Tw_of_lt K q n i v hvasc, hvw]
    rw [hT, ← mul_assoc, xComp_mul_σ K q c i hblock, smul_mul_assoc, ih v hvmem hlen, smul_smul,
      pow_succ']

end QOU.BraidKnot.CompositionMurphy
