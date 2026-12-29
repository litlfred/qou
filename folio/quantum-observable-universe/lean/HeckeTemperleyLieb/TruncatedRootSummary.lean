import HeckeTemperleyLieb.TruncatedRootStatement
import HeckeTemperleyLieb.TLModularStatements

/-!
# The truncated category at `q` of order `2N`, in one statement

`truncated_root_items`: over a field with square roots, with `q` a primitive root of unity of order `2N`, `N = k + 2 ≥ 3`: the quantum
integers, the finitely many simple objects, the decomposition of every object, the dimensions `[i + 1]`, and modularity.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal
open _root_.MathlibExt _root_.MathlibExt.RibbonTrace

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

universe u

/-- **The truncated category at `q` of order `2N`.** -/
theorem truncated_root_items {K : Type u} [CommRing K] (hK : IsField K) (hs : ∀ x : K, ∃ y, y ^ 2 = x) {q : K} {k : ℕ} (hk : 1 ≤ k)
    (hq : IsPrimitiveRoot q (2 * (k + 2))) :
    -- the quantum integers `[n]`
    (∀ n, (q - Ring.inverse q) * qint (q + Ring.inverse q) n = q ^ n - Ring.inverse q ^ n) ∧
    (∀ n, 0 < n → n < k + 2 → qint (q + Ring.inverse q) n ≠ 0) ∧ qint (q + Ring.inverse q) (k + 2) = 0 ∧
    -- the category of the Temperley–Lieb diagrams with loop value `-[2]` modulo negligible morphisms, with direct summands
    ∃ (A ι δ ε : K) (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1) (hε : δ * ε = 1)
      (T : MarkovTower δ ε) (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1))), q = -A ^ 2 ∧ δ = -(q + Ring.inverse q) ∧
      letI := braidedCategory (T := T) (hε := hε) hA hδ hι
      letI R₁ := ribbonCategory (T := T) (hε := hε) hA hδ hι
      letI R₂ := (scalarGrading_strandSign (T := T) (hε := hε)).ribbon (hC := R₁)
      let V : Fin (k + 1) → TLMonObj T hε := fun i => obj T hε hU i (by omega)
      -- `V 0, …, V k` are simple and pairwise different, and every object is a finite sum of them
      ((∀ i, Function.Bijective fun r : K => r • 𝟙 (V i)) ∧ ∀ i j, i ≠ j → ∀ f : V i ⟶ V j, f = 0) ∧
      (∀ X : TLMonObj T hε, ∃ n : Fin (k + 1) → ℕ, IsSumOf V X n) ∧
      -- the quantum dimensions, and modularity
      (∀ i, @dimR (TLMonObj T hε) _ _ _ _ R₂ (V i) = qint (q + Ring.inverse q) (i + 1) • 𝟙 (𝟙_ (TLMonObj T hε))) ∧
      (letI := R₂; MathlibExt.IsModularFamily K V) := by
  haveI : Nontrivial K := hK.nontrivial
  letI := hK.toField
  have hq2 : IsPrimitiveRoot (q ^ 2) (k + 2) := hq.pow (by omega) rfl
  obtain ⟨hR, A, ι, hA, hAq, hι⟩ := truncated_category_every_root.{u, u, u}.2.2 hK hs hq2
  have hu : IsUnit q := hq.isUnit (by omega)
  have hi : Ring.inverse q = -Ring.inverse A ^ 2 := by
    obtain ⟨u, rfl⟩ := hA
    have : q = ((-u ^ 2 : Kˣ) : K) := by rw [hAq]; push_cast; ring
    rw [this, Ring.inverse_unit, Ring.inverse_unit, inv_neg, ← inv_pow]; push_cast; ring
  have hd : -(q + Ring.inverse q) = A ^ 2 + Ring.inverse A ^ 2 := by rw [hi, hAq]; ring
  have hz : (-A ^ 2) ^ (k + 2) = -1 := by
    rw [← hAq]
    have h1 : (q ^ (k + 2)) ^ 2 = 1 := by rw [← pow_mul, mul_comm]; exact hq.pow_eq_one
    exact (sq_eq_sq_iff_eq_or_eq_neg.1 (h1.trans (one_pow 2).symm)).resolve_left (hq.pow_ne_one_of_pos_of_lt (by omega) (by omega))
  have hℓ : IsUnit (2 * ((k : K) + 2)) := isUnit_iff_ne_zero.2 (by
    have := (hq.neZero' (n := 2 * (k + 2))).out
    push_cast at this; exact this)
  obtain ⟨⟨ε, hε, ⟨T⟩⟩, hT⟩ := truncated_category_every_root.{u, u, u}.1 hA hd hι hk (hAq ▸ hR)
  obtain ⟨hU, -, ⟨s1, s2, -⟩, ⟨s3, -⟩, -⟩ := hT ε hε T
  have h0 : qint (-(q + Ring.inverse q)) (k + 2) = 0 := by rw [qint_neg, hR.2, mul_zero]
  obtain ⟨-, -, m⟩ := observable_mtc_modular (T := T) (hε := hε) (k := k) hA hd hι
  obtain ⟨-, m2, m3, -⟩ := m hU h0 hz hℓ
  rw [neg_neg] at m3
  refine ⟨sub_mul_qint (Ring.mul_inverse_cancel _ hu), fun n hn hn' => ?_, hR.2, A, ι, _, ε, hA, hd, hι, hε, T, hU, hAq, rfl,
    ⟨fun i => s1 i (by omega), fun i j hij => s2 i j (by omega) (by omega) fun h => hij (Fin.ext h)⟩,
    fun X => s3 inferInstance X, m3, m2⟩
  obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  exact (hR.1 j (by omega)).ne_zero

end QOU.HeckeTemperleyLieb.TLGluedBraided
