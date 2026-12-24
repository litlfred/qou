import BraidKnotOctonion.BMWAlgebra

/-!
# The Birman–Murakami–Wenzl relations in an algebra

Three facts about `IsBMWRep` that hold in any algebra over a commutative ring and use no module:
an algebra homomorphism preserves the relations (`isBMWRep_map`), so does reversing the strands
(`isBMWRep_rev`), and the skein relation fixes `z r δ` on each cup (`skein_loop`).

Split out of the Drinfeld–Kohno files on Jimbo's tensor powers (bean `qou-dkt3`). Base ring
(§7c): a commutative ring.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open QOU.KohnoBCD

/-- A homomorphism of algebras preserves the Birman–Murakami–Wenzl relations. -/
theorem isBMWRep_map {K A B : Type*} [CommRing K] [Ring A] [Algebra K A] [Ring B] [Algebra K B]
    (φ : A →ₐ[K] B) {m : ℕ} {z r r' δ : K} {t e : Fin m → A} (H : IsBMWRep m z r r' δ t e) :
    IsBMWRep m z r r' δ (fun i => φ (t i)) fun i => φ (e i) := by
  constructor
  case skein => exact fun i => by rw [← map_mul, H.skein]; simp
  case te => exact fun i => by rw [← map_mul, H.te, map_smul]
  case et => exact fun i => by rw [← map_mul, H.et, map_smul]
  case ee => exact fun i => by rw [← map_mul, H.ee, map_smul]
  all_goals intro i j h; simp only [← map_mul, ← map_smul]; congr 1
  exacts [H.tt_far i j h, H.te_far i j h, H.et_far i j h, H.ee_far i j h, H.braid i j h, H.eee i j h,
    H.eee' i j h, H.tte i j h, H.tte' i j h, H.ett i j h, H.ett' i j h, H.ete i j h, H.ete' i j h]

/-- The index of the strands `i`, `i + 1` counted from the other end. -/
def flipIdx (n i : ℕ) : Fin (n + 1) := ⟨n - i, by omega⟩

/-- The Birman–Murakami–Wenzl relations are symmetric under the reversal of the strands. -/
theorem isBMWRep_rev {K A : Type*} [CommRing K] [Ring A] [Algebra K A] {n : ℕ} {z r r' δ : K}
    {t e : Fin (n + 1) → A} (H : IsBMWRep (n + 1) z r r' δ t e) :
    IsBMWRep (n + 1) z r r' δ (fun i => t (flipIdx n i)) fun i => e (flipIdx n i) := by
  have far {i j : Fin (n + 1)} (h : (i : ℕ) + 2 ≤ j) :
      (flipIdx n j : ℕ) + 2 ≤ flipIdx n i := by change n - j + 2 ≤ n - i; omega
  have near {i j : Fin (n + 1)} (h : (i : ℕ) + 1 = j) :
      (flipIdx n j : ℕ) + 1 = flipIdx n i := by change n - j + 1 = n - i; omega
  exact
    { tt_far := fun i j h => (H.tt_far _ _ (far h)).symm
      te_far := fun i j h => (H.et_far _ _ (far h)).symm
      et_far := fun i j h => (H.te_far _ _ (far h)).symm
      ee_far := fun i j h => (H.ee_far _ _ (far h)).symm
      braid := fun i j h => (H.braid _ _ (near h)).symm
      skein := fun i => H.skein _
      te := fun i => H.te _
      et := fun i => H.et _
      ee := fun i => H.ee _
      eee := fun i j h => H.eee' _ _ (near h)
      eee' := fun i j h => H.eee _ _ (near h)
      tte := fun i j h => H.tte' _ _ (near h)
      tte' := fun i j h => H.tte _ _ (near h)
      ett := fun i j h => H.ett' _ _ (near h)
      ett' := fun i j h => H.ett _ _ (near h)
      ete := fun i j h => H.ete' _ _ (near h)
      ete' := fun i j h => H.ete _ _ (near h) }

/-- The skein relation fixes `z r δ`. -/
theorem skein_loop {k A : Type*} [CommRing k] [Ring A] [Algebra k A] {m : ℕ} {z r r' δ : k} {t e : Fin m → A}
    (H : IsBMWRep m z r r' δ t e) (i : Fin m) : (z * r * δ - (1 + z * r - r * r)) • e i = 0 := by
  have h1 : t i * t i * e i = (r * r) • e i := by
    rw [mul_assoc, H.te, mul_smul_comm, H.te, smul_smul]
  have h2 : t i * t i * e i = (1 + z * r - z * r * δ) • e i := by
    rw [H.skein, sub_mul, add_mul, one_mul, smul_mul_assoc, smul_mul_assoc, H.te, H.ee, smul_smul,
      smul_smul, sub_smul, add_smul, one_smul]
  have h3 := h1.symm.trans h2
  have h4 : z * r * δ - (1 + z * r - r * r) = r * r - (1 + z * r - z * r * δ) := by ring
  rw [h4, sub_smul, h3, sub_self]

end QOU.BraidsAndKnots.HAdicDrinfeld
