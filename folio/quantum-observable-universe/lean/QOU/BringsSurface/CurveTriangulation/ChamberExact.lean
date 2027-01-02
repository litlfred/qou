/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BringsSurface.CurveTriangulation.ChamberCurves

/-!
# The eight curves carry all periods

Let `J` be a function on the sides of the chambers that changes sign from one side to the other of a
common edge, and whose values around each corner add up to `0`. Then `J` is the change of a function
on the chambers, plus a combination `Σ zₘ tₘ` of eight integral functions (`exists_potential`). The
sums of these eight functions along the eight curves are an invertible integral matrix (`mat_inv`),
so `J` is the change of a function if its sums along the eight curves are `0`
(`exists_potential_of_loops`).

**Why.** Subtract the change of the function that adds up `J` along a spanning tree of the chambers.
Then `J = 0` on the tree. If all but one of the values around a corner are known, then the relation
of the corner gives the last value. Eight values are left free, and each other side has a rank such
that the other sides around one of its corners have smaller ranks. The spanning tree, the ranks and
the functions `tₘ` are tables that the kernel checks. -/

set_option autoImplicit false

namespace QOU.Brings.ChamberTable

open QOU.Core.AngledGluing Finset

/-- The ranks of the sides, forty in a number. -/
def rkT : List ℕ := [
    0x40001000041001000080002000000000000041001000000000000000000,
    0x10000000000000410010001800060000c0003000001000000000000000,
    0x40001000000000000001000000181006000000000000041001000040,
    0x3c100f040040001040040001000001000000040001000241009000041001,
    0x800020000000000002c100b00028000a0001c0007000,
    0x80002040200008040000000000000000000040001000000,
    0x400010000800020000000000004c10130000c00030000c0003000000000,
    0x2000000000000000000000080002040000000040240009000440011000,
    0x400010000400010000000000004410110005c1017000080,
    0x4800120000010000001000040004c00130000400010000c0003000000000,
    0x10407c001f00064001900068101a040040001040040001000801020000,
    0xc00030005400150005000140406c001b04070101c040040,
    0x6010180000400010008410210000400010005c00170000c0003000801020,
    0x18000640019040880022040040001000000000000040001000041001000,
    0x800020000000000000000000001000040007c101f000000000000600,
    0x8000204040001004070001c04034000d04030000c0408400210403c000f,
    0x1d0000c00030000c000300088002200014000500038000e000000000000,
    0x408c002304058001604068001a04078001e00074001d00078001e000740]

/-- The corners that give the values, forty in a number. -/
def ceT : List ℕ := [
    0x8a28a24924928a249249,
    0xa24928a24928a2492492,
    0x28a24924928a24928a28,
    0x4928a28a24928a24928a,
    0x924924924924928a28a2,
    0x24924928a24924924924,
    0x8a28a24928a28a249249,
    0x924924924924928a2492,
    0x24928a28a24928a28a24,
    0x8a24928a24928a28a249,
    0xa24928a24928a28a28a2,
    0x24928a24928a28a24928,
    0x4928a24928a24928a249,
    0xa24928a28a24928a28a2,
    0x24924924924928a24928,
    0x4928a28a24928a28a28a,
    0x928a28a24928a28a2492,
    0x24928a28a28a28a24924]

/-- The eight integral functions plus one, twenty sides in a number. -/
def hoT : List ℕ := [
    0x55555556555555555555555555555555555555555555555555555555555555555555555555555555,
    0x55555555555555555555555555555555555555555555555555555555555555555555555555545555,
    0x55555555555555555555555555555555555155555555555955555555555555555555555555555555,
    0x55555555555555555555555555555555555555555555555555555555555555555554555555555556,
    0x55545555555555565555555555555555555555555555555555555555555555555555555555555555,
    0x55555555555555555555555555555555555555555555555555555555554555555555556555555555,
    0x55555595555555555555555555555555555555555564555555555546555555555555555555555555,
    0x55145555555555965555555555555555555555555555555555555555555555555555555555155555,
    0x55555555556055555555554a55555555556455555555554655555555555455555555555655555555,
    0x55555555555555555455555555555655555555555555555555555555555555555555555555555555,
    0x51555555555559555555555555555555555555555555555555555555555555555555555555555555,
    0x55555555555555555555555555555555555555555555555555555555555155555555555955555555,
    0x55555955555555555555555555555555555555555555555555555555555555555555555555555555,
    0x55555555555555555555555555555555555555555555555555555555555555555555555551555555,
    0x55555555455555555555655555555555554555555555556555555555545555555555565555555555,
    0x55555555555555555555555555555555555555555555555555555555555555555555555555555555,
    0x55555555555555555555555554555555555556555555555545555555555565555555555555555555,
    0x55555555555555555555555555555555555555555555555555555555555555555555555555555555,
    0x55555951555555555555555555555555555555555555555555555555555555555555555555555555,
    0x54555555555556555555555515555555555595555555555555555555555555555555555551595555,
    0x55555555555555555555555555555555555555555555555555555555852455555555258655555555,
    0x55555555555555558524555555552586555555556455555555554655555555556055555555554a55,
    0x5159555555555951555555556055555555554a55555555552055555555558a555555555555555555,
    0x55555555555555555555555555555555555555555555555555555555515955555555595155555555,
    0x5555555555555555456555555555654555555555555555555555555555555555204a555555558a60,
    0x64555555555546555555555555555555555555555555555586245555555524865555555555555555,
    0x55555555555555555555555555555555555555555555555555555555555555555555555555555555,
    0x55556545555555554565555555556545555555558624555555552486555555555555555555555555,
    0x555555555555555555555555204a555555558a605555555555555555555555555555555545655555,
    0x55555555555555555555555555555555555555555555555555555555555555555555555555555555,
    0x5555554a55555555556055555555554a55555555204a555555558a60555555555515555555555595,
    0x55555555555555555555555555145555555555965555555515555555555595555555555555605555,
    0x55555555555555555555555555555555556055555555554a55555555555555555555555555555555,
    0x5555951455555555555555555555555555555555555555555555555555555555208a555555558a20,
    0x1596555555559514555555552055555555558a5555555555204a555555558a605555555515965555,
    0x55555555208a555555558a2055555555515955555555595155555555456555555555654555555555]

/-- The side to the parent of a chamber in the tree. -/
def paT : List ℕ := [
    0x589585585959855aa580,
    0x2a662a2aa29669559595,
    0x855859a22a66955895a2,
    0x85a66556695596959558,
    0xa22a926a658559595959,
    0x6556a69559592a666666]

/-- The depth of a chamber in the tree. -/
def dpT : List ℕ := [
    0x4556c9bc67542134879a899a45346578ab982310,
    0x6576a99a2134879a6754c9baa9ba67568b78ab98,
    0x45324356abba45324356c9d8897645568b788776,
    0x6756c9b8e9deabbac9da6778ab98af98a998879a,
    0x87768798ab98a7b88b786756a9ba677c8798677c,
    0xc9dac9bccdbaad98a9baa9bc8798c9becbd88b9a]

/-- The rank of a side. -/
def rk (i : Fin 240) (f : Fin 3) : ℕ :=
    ent rkT 6 ((3 * i.val + f.val) / 40) ((3 * i.val + f.val) % 40)

/-- The corner that gives the value on a side. -/
def ce (i : Fin 240) (f : Fin 3) : Fin 3 :=
  Fin.ofNat 3 (ent ceT 2 ((3 * i.val + f.val) / 40) ((3 * i.val + f.val) % 40))

/-- The eight integral functions. -/
def ho (m : Fin 8) (i : Fin 240) (f : Fin 3) : ℤ :=
  ((ent hoT 16 ((3 * i.val + f.val) / 20) ((3 * i.val + f.val) % 20) / 4 ^ m.val % 4 : ℕ) : ℤ) - 1

/-- The side to the parent. -/
def pa (i : Fin 240) : Fin 3 := Fin.ofNat 3 (ent paT 2 (i.val / 40) (i.val % 40))

/-- The depth. -/
def dp (i : Fin 240) : ℕ := ent dpT 4 (i.val / 40) (i.val % 40)

/-- The eight free sides. -/
def fre (m : Fin 8) : Fin 240 := ![6, 16, 34, 46, 64, 72, 98, 130] m

/-- The number of chambers around a corner. -/
def nc (e : Fin 3) : ℕ := ![10, 8, 4] e

/-- The third side at a corner. -/
def oth (f e : Fin 3) : Fin 3 := Fin.ofNat 3 (3 - f.val - e.val)

/-- The chambers and sides around the corner `e` of `i`, from the side `f`. -/
def orb (e : Fin 3) (i : Fin 240) (f : Fin 3) : ℕ → Fin 240 × Fin 3
  | 0 => (i, f)
  | n + 1 => (nb (orb e i f n).2 (orb e i f n).1, oth (orb e i f n).2 e)

theorem orb_check : ∀ i f, 0 < rk i f → ce i f ≠ f ∧ ∀ m < nc (ce i f), 0 < m →
    rk (orb (ce i f) i f m).1 (orb (ce i f) i f m).2 < rk i f := by decide +kernel

theorem ho_orb : ∀ m i f, 0 < rk i f →
    ∑ n ∈ range (nc (ce i f)), ho m (orb (ce i f) i f n).1 (orb (ce i f) i f n).2 = 0 := by
  decide +kernel

theorem ho_nb : ∀ m i f, ho m (nb f i) f = -ho m i f := by decide +kernel

theorem zero_check : ∀ i f, rk i f = 0 → (0 < dp i ∧ f = pa i) ∨
    (0 < dp (nb f i) ∧ f = pa (nb f i)) ∨
    ∃ m, f = 0 ∧ (i = fre m ∨ nb 0 i = fre m) := by decide +kernel

theorem ho_tree : ∀ m i, 0 < dp i → ho m i (pa i) = 0 := by decide +kernel

theorem ho_fre : ∀ m n, ho m (fre n) 0 = if m = n then 1 else 0 := by decide +kernel

theorem dp_parent : ∀ i, 0 < dp i → dp (nb (pa i) i) + 1 = dp i := by decide +kernel

theorem dp_zero : ∀ i, dp i = 0 → i = 0 := by decide +kernel

theorem orb_nc : ∀ e i f, e ≠ f → orb e i f (nc e) = (i, f) := by decide +kernel

variable {M : Type*} [AddCommGroup M]

/-- The function that adds up `J` along the tree. -/
theorem exists_tree (J : Fin 240 → Fin 3 → M) :
    ∃ k : Fin 240 → M, ∀ i, 0 < dp i → J i (pa i) = k (nb (pa i) i) - k i := by
  have h : ∀ n, ∃ k : Fin 240 → M, ∀ i, 0 < dp i → dp i ≤ n → J i (pa i) = k (nb (pa i) i) -
      k i := by
    intro n
    induction n with
    | zero => exact ⟨0, fun i h1 h2 => absurd h1 (by omega)⟩
    | succ n ih =>
      obtain ⟨k, hk⟩ := ih
      refine ⟨fun i => if dp i = n + 1 then k (nb (pa i) i) - J i (pa i) else k i,
          fun i h1 h2 => ?_⟩
      have h3 := dp_parent i h1
      dsimp only
      rw [if_neg (by omega : ¬ dp (nb (pa i) i) = n + 1)]
      split
      · abel
      · exact hk i h1 (by omega)
  obtain ⟨k, hk⟩ := h 16
  have h16 : ∀ i, dp i ≤ 16 := by decide +kernel
  exact ⟨k, fun i h1 => hk i h1 (h16 i)⟩

/-- **A closed function on the sides is exact up to the eight functions.** -/
theorem exists_potential (J : Fin 240 → Fin 3 → M) (hn : ∀ i f, J (nb f i) f = -J i f)
    (ho' : ∀ i f e, e ≠ f → ∑ n ∈ range (nc e), J (orb e i f n).1 (orb e i f n).2 = 0) :
    ∃ (k : Fin 240 → M) (z : Fin 8 → M), ∀ i f, J i f = k (nb f i) - k i + ∑ m, ho m i f • z m := by
  obtain ⟨k, hk⟩ := exists_tree J
  let z : Fin 8 → M := fun m => J (fre m) 0 - (k (nb 0 (fre m)) - k (fre m))
  let G : Fin 240 → Fin 3 → M := fun i f => J i f - (k (nb f i) - k i) - ∑ m, ho m i f • z m
  have hGn : ∀ i f, G (nb f i) f = -G i f := fun i f => by
    simp only [G, hn, nb_nb, ho_nb, neg_smul, sum_neg_distrib]
    abel
  have hstep : ∀ e i f n, k (nb (orb e i f n).2 (orb e i f n).1) = k (orb e i f (n + 1)).1 :=
    fun _ _ _ _ => rfl
  have hGo : ∀ i f, 0 < rk i f →
      ∑ n ∈ range (nc (ce i f)), G (orb (ce i f) i f n).1 (orb (ce i f) i f n).2 = 0 :=
          fun i f hr => by
    have h1 := sum_range_sub (fun n => k (orb (ce i f) i f n).1) (nc (ce i f))
    have h2 : orb (ce i f) i f (nc (ce i f)) = (i, f) :=
      orb_nc _ _ _ (orb_check i f hr).1
    simp only [G, sum_sub_distrib, ho' i f _ (orb_check i f hr).1, hstep] at h1 ⊢
    rw [← sum_sub_distrib] at h1 ⊢
    rw [sum_sub_distrib] at h1 ⊢
    rw [h1, h2, sum_comm]
    have h3 : ∀ m, ∑ n ∈ range (nc (ce i f)),
        ho m (orb (ce i f) i f n).1 (orb (ce i f) i f n).2 • z m = 0 := fun m => by
      rw [← sum_smul, ho_orb m i f hr, zero_smul]
    simp only [h3, sum_const_zero]
    simp [orb]
  have hG : ∀ n i f, rk i f ≤ n → G i f = 0 := by
    intro n
    induction n with
    | zero =>
      intro i f h
      have tree : ∀ i, 0 < dp i → G i (pa i) = 0 := fun i hi => by
        simp only [G, hk i hi, ho_tree _ i hi, zero_smul, sum_const_zero]; abel
      have free : ∀ m, G (fre m) 0 = 0 := fun m => by
        simp only [G, ho_fre, ite_smul, one_smul, zero_smul, sum_ite_eq', mem_univ, ite_true,
            z]; abel
      have cross : ∀ i f, G (nb f i) f = 0 → G i f = 0 := fun i f h => by
        rw [hGn] at h; exact neg_eq_zero.1 h
      rcases zero_check i f (by omega) with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨m, h1, h2 | h2⟩
      · rw [h2]; exact tree i h1
      · refine cross i f ?_
        have := tree _ h1
        rwa [← h2] at this
      · rw [h1, h2]; exact free m
      · refine h1 ▸ cross i 0 ?_
        rw [h2]; exact free m
    | succ n ih =>
      intro i f h
      by_cases h0 : rk i f ≤ n
      · exact ih i f h0
      · have hr : 0 < rk i f := by omega
        have h1 := hGo i f hr
        have h2 := (orb_check i f hr).2
        obtain ⟨c, hc⟩ : ∃ c, nc (ce i f) = c + 1 :=
          ⟨nc (ce i f) - 1, (by decide : ∀ e, nc e = nc e - 1 + 1) (ce i f)⟩
        rw [hc, sum_range_succ', sum_eq_zero, zero_add] at h1
        · exact h1
        · intro m hm
          have h3 := mem_range.1 hm
          exact ih _ _ (by have := h2 (m + 1) (by rw [hc]; omega) (by omega); omega)
  refine ⟨k, z, fun i f => ?_⟩
  have := hG _ i f le_rfl
  simp only [G] at this
  rw [sub_sub, sub_eq_zero] at this
  exact this

end QOU.Brings.ChamberTable
