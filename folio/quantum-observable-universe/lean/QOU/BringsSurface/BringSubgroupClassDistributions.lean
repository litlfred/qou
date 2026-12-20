import MathlibExt.PermFiveCode
import QOU.BringsSurface.BringSymmetryQuotientGenus

/-!
# The class distributions of the 19 subgroup classes of `S₅`, derived

Bean `qou-a56g`, item (a). `SymmetryQuotientGenus.subgroupClasses` lists, for one subgroup in
each of the 19 conjugacy classes of subgroups of `S₅`, its order and how many of its elements lie
in each conjugacy class of `S₅`. Until now those vectors came from an enumeration probe; a kernel
`decide` over explicit subgroups of `Perm (Fin 5)` ran out of memory.

Here each subgroup is given by generators, as a product of transpositions, and the table is
**derived**: `class_distribution` says that the subgroup `⟨gens⟩ ≤ Perm (Fin 5)` has, for every
class `j`, exactly `subgroupClasses[i].2 j` elements of class `j`, and `order_eq` that it has
`subgroupClasses[i].1` elements. The proof uses the certified base-5 model of
`MathlibExt.PermFiveCode`: each row carries the list of codes of the subgroup's elements with,
for each, an earlier element and a generator it is a product of; the kernel checks that the list is closed under the generators
and their inverses, duplicate-free and of the stated class counts, and `PermFiveCode.Cert` turns
that into statements about the subgroup itself.

The class of `σ` is read from its number of fixed points and its order (`PermFiveCode.cls`),
which in `S₅` determine its cycle type: `0` identity, `1` transposition, `2` double transposition,
`3` 3-cycle, `4` (3-cycle)(transposition), `5` 4-cycle, `6` 5-cycle, the indexing of
`subgroupClasses`.

Not proved here: that these 19 subgroups represent **every** conjugacy class of subgroups of
`S₅` (exhaustiveness, still open on the bean).

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false

namespace QOU.Brings.SubgroupClassDistributions

open Equiv PermFiveCode QOU.Brings.SymmetryQuotientGenus

/-- The 19 subgroups, in the order of `subgroupClasses`: generators, the codes of all elements, and
for each code its parent `(earlier index, generator index)`. Produced by a breadth-first search;
checked below. -/
def certs : List (List (Perm (Fin 5)) × List ℕ × List (ℕ × ℕ)) := [
  -- trivial, order 1
  ([],
    [
      2930],
    [
      (0, 0)]),
  -- ⟨(01)(23)⟩, order 2
  ([(swap 0 1 * swap 2 3 : Perm (Fin 5))],
    [
      2930, 2826],
    [
      (0, 0), (0, 0)]),
  -- ⟨(01)⟩, order 2
  ([(swap 0 1 : Perm (Fin 5))],
    [
      2930, 2926],
    [
      (0, 0), (0, 0)]),
  -- C₃, order 3
  ([(swap 0 1 * swap 1 2 : Perm (Fin 5))],
    [
      2930, 2886, 2902],
    [
      (0, 0), (0, 0), (1, 0)]),
  -- ⟨(01), (23)⟩, order 4
  ([(swap 0 1 : Perm (Fin 5)), (swap 2 3 : Perm (Fin 5))],
    [
      2930, 2926, 2830, 2826],
    [
      (0, 0), (0, 0), (0, 1), (1, 1)]),
  -- V₄ ◁ A₄, order 4
  ([(swap 0 1 * swap 2 3 : Perm (Fin 5)), (swap 0 2 * swap 1 3 : Perm (Fin 5))],
    [
      2930, 2826, 2642, 2538],
    [
      (0, 0), (0, 0), (0, 1), (1, 1)]),
  -- C₄, order 4
  ([(swap 0 1 * swap 1 2 * swap 2 3 : Perm (Fin 5))],
    [
      2930, 2586, 2642, 2778],
    [
      (0, 0), (0, 0), (1, 0), (2, 0)]),
  -- C₅, order 5
  ([(swap 0 1 * swap 1 2 * swap 2 3 * swap 3 4 : Perm (Fin 5))],
    [
      2930, 586, 742, 1398, 2154],
    [
      (0, 0), (0, 0), (1, 0), (2, 0), (3, 0)]),
  -- C₆, order 6
  ([(swap 0 1 * swap 1 2 * swap 3 4 : Perm (Fin 5))],
    [
      2930, 2386, 2902, 2430, 2886, 2402],
    [
      (0, 0), (0, 0), (1, 0), (2, 0), (3, 0), (4, 0)]),
  -- S₃ on {0,1,2}, order 6
  ([(swap 0 1 * swap 1 2 : Perm (Fin 5)), (swap 0 1 : Perm (Fin 5))],
    [
      2930, 2886, 2926, 2902, 2882, 2910],
    [
      (0, 0), (0, 0), (0, 1), (1, 0), (1, 1), (2, 0)]),
  -- S₃ twisted, order 6
  ([(swap 0 1 * swap 1 2 : Perm (Fin 5)), (swap 0 1 * swap 3 4 : Perm (Fin 5))],
    [
      2930, 2886, 2426, 2902, 2382, 2410],
    [
      (0, 0), (0, 0), (0, 1), (1, 0), (1, 1), (2, 0)]),
  -- D₄, order 8
  ([(swap 0 1 * swap 1 2 * swap 2 3 : Perm (Fin 5)), (swap 0 2 : Perm (Fin 5))],
    [
      2930, 2586, 2882, 2642, 2538, 2826, 2778, 2690],
    [
      (0, 0), (0, 0), (0, 1), (1, 0), (1, 1), (2, 0), (3, 0), (3, 1)]),
  -- D₅, order 10
  ([(swap 0 1 * swap 1 2 * swap 2 3 * swap 3 4 : Perm (Fin 5)),
    (swap 1 4 * swap 2 3 : Perm (Fin 5))],
    [
      2930, 586, 970, 742, 1726, 194, 1398, 2382, 2538, 2154],
    [
      (0, 0), (0, 0), (0, 1), (1, 0), (1, 1), (2, 0), (3, 0), (3, 1), (5, 0), (5, 1)]),
  -- S₃ × S₂, order 12
  ([(swap 0 1 * swap 1 2 : Perm (Fin 5)), (swap 0 1 : Perm (Fin 5)), (swap 3 4 : Perm (Fin 5))],
    [
      2930, 2886, 2926, 2430, 2902, 2882, 2386, 2910, 2426, 2402, 2382, 2410],
    [
      (0, 0), (0, 0), (0, 1), (0, 2), (1, 0), (1, 1), (1, 2), (2, 0), (2, 2), (4, 2), (5, 2),
      (7, 2)]),
  -- A₄, order 12
  ([(swap 0 1 * swap 1 2 : Perm (Fin 5)), (swap 0 1 * swap 2 3 : Perm (Fin 5))],
    [
      2930, 2886, 2826, 2902, 2582, 2790, 2710, 2566, 2758, 2678, 2642, 2538],
    [
      (0, 0), (0, 0), (0, 1), (1, 0), (1, 1), (2, 0), (3, 1), (4, 0), (5, 0), (5, 1), (6, 0),
      (7, 0)]),
  -- F₂₀, order 20
  ([(swap 0 1 * swap 1 2 * swap 2 3 * swap 3 4 : Perm (Fin 5)),
    (swap 1 2 * swap 2 4 * swap 4 3 : Perm (Fin 5))],
    [
      2930, 586, 2110, 742, 2766, 422, 970, 1398, 1178, 1726, 1334, 2382, 194, 1790, 2154, 2538,
      1946, 2702, 1014, 358],
    [
      (0, 0), (0, 0), (0, 1), (1, 0), (1, 1), (2, 0), (2, 1), (3, 0), (4, 0), (4, 1), (5, 0),
      (5, 1), (6, 0), (6, 1), (7, 0), (8, 1), (9, 1), (11, 1), (12, 1), (13, 0)]),
  -- S₄, order 24
  ([(swap 0 1 * swap 1 2 * swap 2 3 : Perm (Fin 5)), (swap 0 1 : Perm (Fin 5))],
    [
      2930, 2586, 2926, 2642, 2582, 2710, 2778, 2638, 2766, 2542, 2702, 2790, 2902, 2678, 2758,
      2538, 2558, 2830, 2910, 2690, 2882, 2886, 2566, 2826],
    [
      (0, 0), (0, 0), (0, 1), (1, 0), (1, 1), (2, 0), (3, 0), (3, 1), (4, 0), (5, 0), (5, 1),
      (6, 1), (7, 0), (8, 0), (8, 1), (9, 1), (11, 0), (12, 0), (12, 1), (13, 1), (15, 0),
      (16, 0), (16, 1), (17, 1)]),
  -- A₅, order 60
  ([(swap 0 1 * swap 1 2 : Perm (Fin 5)),
    (swap 0 1 * swap 1 2 * swap 2 3 * swap 3 4 : Perm (Fin 5))],
    [
      2930, 2886, 586, 2902, 1202, 542, 742, 1830, 1190, 1490, 558, 1358, 698, 1398, 1766, 366,
      1138, 238, 298, 1986, 1346, 2146, 714, 2014, 1454, 2154, 1778, 978, 2102, 222, 1922, 334,
      1934, 1022, 1294, 894, 1054, 2642, 2790, 2230, 970, 2070, 1670, 194, 1634, 2566, 2758,
      2678, 1110, 2710, 446, 414, 2538, 1726, 2826, 2426, 2410, 482, 2582, 2382],
    [
      (0, 0), (0, 0), (0, 1), (1, 0), (1, 1), (2, 0), (2, 1), (3, 1), (4, 0), (4, 1), (5, 0),
      (5, 1), (6, 0), (6, 1), (7, 0), (7, 1), (8, 0), (8, 1), (9, 1), (10, 1), (11, 0), (11, 1),
      (12, 0), (12, 1), (13, 0), (13, 1), (14, 0), (14, 1), (16, 1), (17, 0), (17, 1), (18, 0),
      (18, 1), (19, 1), (20, 0), (20, 1), (21, 1), (22, 1), (24, 1), (25, 0), (27, 0), (27, 1),
      (28, 1), (29, 0), (30, 1), (31, 1), (34, 1), (35, 1), (36, 0), (36, 1), (39, 1), (41, 1),
      (43, 1), (44, 0), (44, 1), (46, 1), (47, 1), (51, 0), (51, 1), (52, 1)]),
  -- S₅, order 120
  ([(swap 0 1 : Perm (Fin 5)), (swap 0 1 * swap 1 2 * swap 2 3 * swap 3 4 : Perm (Fin 5))],
    [
      2930, 2926, 586, 1210, 582, 742, 1202, 242, 1366, 738, 1398, 1490, 238, 1298, 1358, 898,
      2022, 1394, 2154, 1478, 298, 1922, 1294, 2134, 2146, 894, 2054, 2014, 1654, 2778, 2170,
      294, 1934, 1914, 1634, 2758, 1054, 2678, 2070, 2910, 2902, 1670, 2830, 2790, 2430, 434,
      2558, 1946, 2886, 2882, 1646, 2826, 2766, 2426, 1070, 2710, 2690, 2410, 414, 1830, 334,
      566, 558, 486, 446, 2586, 2566, 2386, 1014, 1826, 954, 1190, 1178, 1110, 214, 2702, 542,
      538, 2402, 482, 422, 2582, 366, 346, 1986, 722, 714, 1142, 1138, 2382, 1102, 1022, 990,
      970, 2110, 222, 2542, 1790, 1982, 1730, 1346, 1334, 1766, 358, 698, 694, 2642, 2102, 1726,
      1470, 1454, 978, 198, 194, 2538, 1758, 1778, 2638, 2226, 2230],
    [
      (0, 0), (0, 0), (0, 1), (1, 1), (2, 0), (2, 1), (3, 0), (3, 1), (4, 1), (5, 0), (5, 1),
      (6, 1), (7, 0), (7, 1), (8, 0), (8, 1), (9, 1), (10, 0), (10, 1), (11, 0), (11, 1),
      (12, 1), (13, 0), (13, 1), (14, 1), (15, 0), (15, 1), (16, 0), (16, 1), (17, 1), (18, 0),
      (20, 0), (20, 1), (21, 0), (21, 1), (22, 1), (24, 1), (25, 1), (26, 0), (26, 1), (27, 1),
      (28, 0), (28, 1), (29, 0), (29, 1), (30, 1), (31, 1), (32, 0), (32, 1), (33, 1), (34, 0),
      (34, 1), (35, 0), (35, 1), (36, 0), (36, 1), (37, 0), (37, 1), (38, 1), (40, 1), (41, 1),
      (42, 1), (43, 1), (44, 1), (45, 0), (45, 1), (46, 0), (46, 1), (47, 1), (49, 1), (50, 1),
      (51, 1), (52, 1), (53, 1), (54, 1), (55, 0), (55, 1), (56, 1), (57, 0), (57, 1), (58, 0),
      (58, 1), (59, 1), (60, 0), (62, 1), (63, 1), (64, 1), (65, 1), (66, 1), (67, 0), (67, 1),
      (68, 0), (69, 1), (70, 0), (72, 1), (73, 1), (74, 1), (75, 1), (77, 1), (78, 1), (79, 1),
      (80, 1), (81, 1), (82, 0), (82, 1), (83, 1), (86, 1), (88, 1), (89, 1), (90, 1), (91, 1),
      (92, 0), (92, 1), (93, 1), (96, 0), (96, 1), (97, 0), (105, 1), (115, 1), (116, 1)])
]

/-- The kernel check of all 19 certificates. -/
def certB (c : List (Perm (Fin 5)) × List ℕ × List (ℕ × ℕ)) : Bool :=
  closedB (c.1.map fun g => (enc g, enc g⁻¹)) c.2.1 && parentB (c.1.map enc) c.2.1 c.2.2 &&
    nodupB c.2.1 && c.2.1.all (fun x => decide (0 < ordC x))

theorem certs_ok : certs.all certB = true := by decide +kernel

theorem certs_length : certs.length = 19 := by decide +kernel

theorem cert (i : Fin 19) :
    Cert (certs.getD i ([], [], [])).1 (certs.getD i ([], [], [])).2.1
      (certs.getD i ([], [], [])).2.2 := by
  have hi : (i : ℕ) < certs.length := by rw [certs_length]; exact i.2
  have h := List.all_eq_true.1 certs_ok _ (List.getElem_mem hi)
  rw [← List.getD_eq_getElem _ ([], [], []) hi] at h
  simp only [certB, Bool.and_eq_true] at h
  exact ⟨h.1.1.1, h.1.1.2, h.1.2, h.2⟩

theorem table_counts : ∀ i : Fin 19, ∀ j : Fin 7,
    (((certs.getD i ([], [], [])).2.1.filter fun c => clsC c == j).length : ℤ) =
      (subgroupClasses.getD i (0, fun _ => 0)).2 j := by decide +kernel

theorem table_orders : ∀ i : Fin 19,
    (certs.getD i ([], [], [])).2.1.length = (subgroupClasses.getD i (0, fun _ => 0)).1 := by
  decide +kernel

/-- **The class distribution of each of the 19 subgroups is the row of `subgroupClasses`.** -/
theorem class_distribution (i : Fin 19) (j : Fin 7) :
    (Nat.card {σ : Perm (Fin 5) //
        σ ∈ gen (certs.getD i ([], [], [])).1 ∧ cls σ = j} : ℤ) =
      (subgroupClasses.getD i (0, fun _ => 0)).2 j := by
  have h := cert i
  rw [h.card_cls, table_counts]

/-- **Each of the 19 subgroups has the order in `subgroupClasses`.** -/
theorem order_eq (i : Fin 19) :
    Nat.card (gen (certs.getD i ([], [], [])).1) = (subgroupClasses.getD i (0, fun _ => 0)).1 := by
  have h := cert i
  rw [h.card, table_orders]

end QOU.Brings.SubgroupClassDistributions
