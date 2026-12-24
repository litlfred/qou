#!/usr/bin/env python3
# polynomial_q_not_applicable: data-source gate; no q-polynomial logic.
"""AME2020 is the one source for every nuclear mass and binding value in compute.

Owner, 2026-12-04 19:42Z: "use on ame2020 soruce for all infra" (with the card tap
"Upgrade all to AME2020", bean qou-sdx12). Milestone qou-sdx0.

Every AME2020_* named input in computations/named_inputs.json takes its value from
qou-mass/src/qou_mass/data/ame2020.json (AME2020, Huang/Wang/Kondev/Audi/Naimi,
Chin. Phys. C 45 (2021) 030002), computed here, never typed:

  B_<iso>_MEV / _KEV           binding_energy_total_keV
  BA_<iso>_MEV / _KEV          binding_energy_per_A_keV
  MASS_EXCESS_<iso>_MEV / _KEV mass_excess_keV
  ATOMIC_MASS_<iso>_U          atomic_mass_micro_u / 10^6
  ATOMIC_MASS_<iso>_MEV        x u = 931.49410372 MeV (CODATA 2022)
  NUCLEAR_MASS_<iso>_MEV       atomic mass x u - Z m_e + B_e(Z), with the total
                               electron binding B_e(Z) = 14.4381 Z^2.39 +
                               1.55468e-6 Z^5.35 eV (Lunney, Pearson, Thibault,
                               Rev. Mod. Phys. 75 (2003) 1021, eq. A4: AME's own)
  QBETA_<iso>_MEV              beta_decay_energy_keV (atomic Q-value)
  AME_B_RATIO_He4_OVER_H2      B(4He) / B(2H)

Usage:
    python3 scripts/ame2020-single-source.py --apply   # set values, collapse variant names
    python3 scripts/ame2020-single-source.py --check   # gate (and ratchet on typed AME values)
    python3 scripts/ame2020-single-source.py --rebaseline

--check fails when (a) an AME2020_* entry's value is not the one computed from the
AME2020 file, (b) a nuclear mass is named from another source (CODATA 2018 entries),
or (c) a compute file types in MORE values that match an AME2020 quantity for an
isotope named on the same line than scripts/ame2020-single-source-baseline.json
allows (per file; drains, never grows).
"""
from __future__ import annotations

import argparse
import collections
import importlib.util
import json
import re
import sys
from decimal import Decimal, getcontext
from pathlib import Path

getcontext().prec = 50
ROOT = Path(__file__).resolve().parent.parent
TABLE = ROOT / "computations" / "named_inputs.json"
AME = ROOT / "qou-mass" / "src" / "qou_mass" / "data" / "ame2020.json"
BASELINE = ROOT / "scripts" / "ame2020-single-source-baseline.json"
U_MEV = Decimal("931.49410372")      # CODATA 2022, as computations/codata_2022_source.py
M_E_MEV = Decimal("0.51099895069")   # CODATA 2022
SRC = "AME2020 (qou-mass/src/qou_mass/data/ame2020.json), single source"
# Nuclear masses that used to be named from CODATA: now the AME2020 nuclear mass.
TO_AME = {"M_DEUTERON_MEV_CODATA2018": "AME2020_NUCLEAR_MASS_H2_MEV",
          "M_TRITON_MEV_CODATA2018": "AME2020_NUCLEAR_MASS_H3_MEV",
          "M_HELION_MEV_CODATA2018": "AME2020_NUCLEAR_MASS_He3_MEV",
          "M_ALPHA_MEV_CODATA2018": "AME2020_NUCLEAR_MASS_He4_MEV",
          "M_DEUTERON_MEV_CODATA2022": "AME2020_NUCLEAR_MASS_H2_MEV",
          "M_TRITON_MEV_CODATA2022": "AME2020_NUCLEAR_MASS_H3_MEV",
          "M_HELION_MEV_CODATA2022": "AME2020_NUCLEAR_MASS_He3_MEV",
          "M_ALPHA_MEV_CODATA2022": "AME2020_NUCLEAR_MASS_He4_MEV"}
KEY = re.compile(r"^AME2020_(B|BA|MASS_EXCESS|ATOMIC_MASS|NUCLEAR_MASS|QBETA)_([A-Za-z]+)(\d+)_(MEV|KEV|U)$")


def ame_index():
    d = json.loads(AME.read_text())
    return {(e["element"].strip(), e["A"]): e for e in d["entries"]}


def electron_binding_mev(z: int) -> Decimal:
    import mpmath as mp
    mp.mp.dps = 40
    ev = mp.mpf("14.4381") * mp.mpf(z) ** mp.mpf("2.39") + mp.mpf("1.55468e-6") * mp.mpf(z) ** mp.mpf("5.35")
    return Decimal(mp.nstr(ev / 10**6, 25))


def dec(x) -> Decimal:
    return Decimal(str(x))


def fmt(x: Decimal) -> str:
    s = format(x.normalize(), "f")
    if "." not in s:
        s += ".0"
    return s


def ame_value(key: str, idx) -> tuple[str, str]:
    if key == "AME_B_RATIO_He4_OVER_H2":
        r = dec(idx[("He", 4)]["binding_energy_total_keV"]) / dec(idx[("H", 2)]["binding_energy_total_keV"])
        return fmt(r.quantize(Decimal(10) ** -20)), "binding ratio B(⁴He)/B(D)"
    m = KEY.match(key)
    if not m:
        raise KeyError(key)
    q, el, a, unit = m.group(1), m.group(2), int(m.group(3)), m.group(4)
    e = idx[(el, a)]
    k = Decimal(1000) if unit == "MEV" else Decimal(1)
    if q == "B":
        v, lab = dec(e["binding_energy_total_keV"]) / k, "total binding energy"
    elif q == "BA":
        v, lab = dec(e["binding_energy_per_A_keV"]) / k, "binding energy per nucleon"
    elif q == "MASS_EXCESS":
        v, lab = dec(e["mass_excess_keV"]) / k, "mass excess"
    elif q == "QBETA":
        v, lab = dec(e["beta_decay_energy_keV"]) / k, "beta-decay Q-value (atomic)"
    else:
        mu = dec(e["atomic_mass_micro_u"]) / 10**6
        if unit == "U":
            v, lab = mu, "atomic mass"
        elif q == "ATOMIC_MASS":
            v, lab = mu * U_MEV, "atomic mass (u = 931.49410372 MeV)"
        else:
            z = e["Z"]
            v = mu * U_MEV - z * M_E_MEV + electron_binding_mev(z)
            v, lab = v.quantize(Decimal(10) ** -12), "nuclear mass (atomic − Z m_e + B_e(Z))"
    return fmt(v), f"{lab}, {a}{el}, {unit if unit != 'U' else 'u'}"


def canonical(name: str, entry: dict) -> str | None:
    ref = entry.get("reference_key", name)
    if ref in TO_AME:
        return TO_AME[ref]
    if ref.startswith("AME2020_") or ref == "AME_B_RATIO_He4_OVER_H2":
        return ref
    if ref == "Q_BETA_MEV_AME":
        return "Q_BETA_MEV_AME"
    return None


def rename_sites(mapping: dict[str, str]) -> int:
    pat = re.compile(r"\b(_NI\.|qou_named_inputs::)([A-Za-z0-9_]+)\b")
    n = 0
    for p in list((ROOT / "computations").rglob("*.py")) + list((ROOT / "docs" / "audits" / "scripts").rglob("*.py")) \
            + list((ROOT / "crates").rglob("*.rs")):
        if "target" in p.parts:
            continue
        t = p.read_text()
        if "_NI." not in t and "qou_named_inputs::" not in t:
            continue
        new = pat.sub(lambda m: m.group(1) + mapping.get(m.group(2), m.group(2)), t)
        if new != t:
            n += 1
            p.write_text(new)
    return n


def apply() -> None:
    idx = ame_index()
    table = json.loads(TABLE.read_text())
    inputs = table["inputs"]
    mapping, out, before = {}, {}, collections.defaultdict(list)
    for name, e in inputs.items():
        c = canonical(name, e)
        if c is None:
            out[name] = e
            continue
        mapping[name] = c
        before[c].append(e["value"])
    for c, typed in before.items():
        if c == "Q_BETA_MEV_AME":
            val, lab, src = "0.78233341", "neutron beta-decay Q = m_n − m_p − m_e, MeV", \
                "AME2020 via computations/codata_2022_source.py (Q_BETA_MEV_AME)"
        else:
            (val, lab), src = ame_value(c, idx), SRC
        out[c] = {"value": val, "kind": "measured", "source": src, "quantity": lab,
                  "match": "AME2020 single source (owner, 2026-12-04)", "reference": val, "reference_key": c,
                  "typed_before": sorted(set(typed))}
    table["inputs"] = dict(sorted(out.items()))
    TABLE.write_text(json.dumps(table, indent=1, ensure_ascii=False) + "\n")
    n = rename_sites({k: v for k, v in mapping.items() if k != v})
    print(f"{len(before)} AME2020 names (from {len(mapping)} typed variants); renamed sites in {n} files")


def typed_ame_counts() -> dict[str, int]:
    spec = importlib.util.spec_from_file_location("drain", ROOT / "scripts" / "drain-literals-to-named-inputs.py")
    d = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(d)
    a = d.audit_module()
    out = collections.Counter()
    for s in d.literal_sites(a) + d.rust_sites(a):
        m = d.classify(s)
        if m and (m[0].startswith("AME2020_") or m[0] in TO_AME):
            out[s["f"]] += 1
    return dict(sorted(out.items()))


def check(rebaseline: bool) -> int:
    idx = ame_index()
    inputs = json.loads(TABLE.read_text())["inputs"]
    bad = []
    for name, e in inputs.items():
        if name.startswith("AME2020_") or name == "AME_B_RATIO_He4_OVER_H2":
            if e["value"] != ame_value(name, idx)[0]:
                bad.append(f"  VALUE {name}: {e['value']} is not the AME2020 value {ame_value(name, idx)[0]}")
        if name in TO_AME:
            bad.append(f"  SOURCE {name}: nuclear masses come from AME2020 ({TO_AME[name]})")
    counts = typed_ame_counts()
    if rebaseline:
        BASELINE.write_text(json.dumps({"$comment": "Typed values matching an AME2020 quantity, per file "
                                        "(scripts/ame2020-single-source.py). Drains, never grows.",
                                        "files": counts}, indent=1) + "\n")
        print(f"baseline: {sum(counts.values())} typed AME values in {len(counts)} files")
        return 1 if bad else 0
    base = json.loads(BASELINE.read_text())["files"] if BASELINE.exists() else {}
    for f, n in counts.items():
        if n > base.get(f, 0):
            bad.append(f"  TYPED {f}: {n} typed AME2020 values (baseline {base.get(f, 0)}); read them from "
                       f"computations/named_inputs.json (_NI.AME2020_*) instead")
    if bad:
        print("[ame2020-single-source] RED: AME2020 is the one source for nuclear masses and bindings "
              "(owner, 2026-12-04).")
        print("\n".join(bad))
        return 1
    print(f"[ame2020-single-source] green: {sum(1 for k in inputs if k.startswith('AME2020_'))} AME2020 names "
          f"computed from the AME2020 file; {sum(counts.values())} typed AME values left in "
          f"{len(counts)} files (baseline {sum(base.values())})")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser()
    g = ap.add_mutually_exclusive_group(required=True)
    g.add_argument("--apply", action="store_true")
    g.add_argument("--check", action="store_true")
    g.add_argument("--rebaseline", action="store_true")
    a = ap.parse_args()
    if a.apply:
        apply()
        return 0
    return check(a.rebaseline)


if __name__ == "__main__":
    sys.exit(main())
