"""The particle catalogue: each check mirrors a Lean theorem of QOU.StandardModel.Particles."""

from fractions import Fraction

from qou_substrate import particles as P


def test_writhes_match_lean():
    expected = {"electron": 3, "positron": -3, "muon": 3, "tau": 5, "w-boson": 4,
                "z-boson": 6, "higgs-boson": 8, "pion-minus": -2, "neutrino": 1}
    for pid, w in expected.items():
        assert P.get(pid).word.writhe() == w, pid


def test_components_match_lean():
    for pid in ("electron", "muon", "tau"):
        assert P.get(pid).word.components() == 2
    assert P.get("neutrino").word.components() == 1
    assert P.BORROMEAN.components() == 3 and P.BORROMEAN.writhe() == 0


def test_antiparticles_are_mirrors_and_symmetric():
    assert P.get("electron").word.mirror() == P.get("positron").word
    assert P.get("pion-plus").word.mirror() == P.get("pion-minus").word
    for p in P.PARTICLES:
        if p.antiparticle:
            assert P.get(p.antiparticle).antiparticle == p.id


def test_nuclei_match_lean():
    d = P.get("deuteron").nuclide
    fw = d.free_word()
    assert (len(fw.letters), fw.writhe(), fw.components()) == (12, 0, 6)
    t, h = P.get("triton").nuclide, P.get("helion").nuclide
    assert t.is_isobar_of(h) and (t.weight, h.weight) == (-1, 1)
    assert P.get("alpha-particle").nuclide.weight == 0
    assert P.Nuclide(2, 2).is_isotope_of(P.Nuclide(2, 1))


def test_charges_match_lean():
    assert P.get("electron").charge == Fraction(-1)
    assert P.get("up-quark").charge == Fraction(2, 3)
    assert P.get("down-quark").charge == Fraction(-1, 3)


def test_comparison_values_are_strings_from_the_library():
    vals = P.get("electron").comparison_values()
    (ref, v), = vals.items()
    assert ref.startswith("qou.library.codata-2022.") and isinstance(v, str)
    assert P.Nuclide(2, 2).ame2020_ref() == "qou.library.ame-2020.he-4.mass_excess_keV"


def test_every_label_has_a_lean_ref():
    for x in (*P.PARTICLES, *P.FAMILIES):
        assert x.label.startswith("def:") and x.lean_ref.startswith("qou:")


def test_nuclide_names_and_slugs():
    he4 = P.Nuclide(2, 2)
    for t in ("4He", "He4", "he-4", "He-4", "^4He", "alpha", (2, 2)):
        assert P.nuclide(t) == he4
    assert (he4.name, he4.slug, he4.symbol) == ("4He", "he-4", "He")
    assert P.nuclide("p") == P.Nuclide(1, 0) and P.nuclide("n") == P.Nuclide(0, 1)
    assert P.nuclide("D") == P.get("deuteron").nuclide
    assert [x.name for x in P.LIGHT_NUCLEI] == ["2H", "3H", "3He", "4He"]
    assert P.nuclides("2H, 3He 12C") == [P.Nuclide(1, 1), P.Nuclide(2, 1), P.Nuclide(6, 6)]
    import pytest
    for bad in ("N", "Xx4", "4", "2He1"):
        with pytest.raises(ValueError):
            P.nuclide(bad)


def test_element_symbols_round_trip():
    for z in range(1, len(P.ELEMENT_SYMBOLS)):
        assert P.element_z(P.ELEMENT_SYMBOLS[z]) == z
