//! KG reference values at the `f64` boundary.
//!
//! The `f64` bins (`v14`–`v19`, `joint_tower_sdp`, the `hecke` main) used to type
//! CODATA and AME values in by hand. They now read them from [`qou_constants`], which
//! is generated from the KG entries
//! [`library/codata-2022/values.json`](https://github.com/litlfred/qou/blob/main/library/codata-2022/values.json)
//! and [`library/ame-2020/values.json`](https://github.com/litlfred/qou/blob/main/library/ame-2020/values.json)
//! (issue #11247). Arithmetic on the decimal strings is exact (`BigRational`); the one
//! rounding to `f64` happens last, because those bins compute in `f64`. This module adds
//! no `f64` arithmetic of its own.

use num_bigint::BigInt;
use num_rational::BigRational;
use num_traits::{One, ToPrimitive, Zero};
use qou_constants::{codata, CodataValue};

/// Parse an exact decimal string (`"931.49410372"`, `"1.49241808768e-10"`) into a rational.
pub fn dec(s: &str) -> BigRational {
    let s = s.trim();
    let (mant, exp) = match s.split_once(['e', 'E']) {
        Some((m, e)) => (m, e.parse::<i32>().expect("decimal exponent")),
        None => (s, 0),
    };
    let neg = mant.starts_with('-');
    let mant = mant.trim_start_matches(['-', '+']);
    let (int, frac) = mant.split_once('.').unwrap_or((mant, ""));
    let digits: BigInt = format!("{int}{frac}").parse().expect("decimal digits");
    let scale = exp - frac.len() as i32;
    let ten = BigInt::from(10u32);
    let mut r = BigRational::from_integer(digits);
    if scale >= 0 {
        r *= BigRational::from_integer(num_traits::pow(ten, scale as usize));
    } else {
        r /= BigRational::from_integer(num_traits::pow(ten, (-scale) as usize));
    }
    if neg { -r } else { r }
}

/// Round an exact rational to the nearest `f64` (the single rounding).
pub fn to_f64(r: &BigRational) -> f64 {
    r.to_f64().expect("finite rational")
}

/// A KG value as `f64`, for the `f64` bins only.
pub fn value_f64(v: &CodataValue) -> f64 {
    to_f64(&dec(v.value))
}

/// `Q(n -> p e- nu-bar) = m_n - m_p - m_e` in MeV, the difference taken in exact rational
/// arithmetic on the KG decimal strings and rounded to `f64` once.
pub fn neutron_beta_q_mev() -> f64 {
    to_f64(&(dec(codata::M_N_MEV.value) - dec(codata::M_P_MEV.value) - dec(codata::M_E_MEV.value)))
}

/// AME2020 total binding energy `B(Z, N)` in MeV, or `None` if the row is absent or estimated.
pub fn ame_binding_mev(z: u16, n: u16) -> Option<f64> {
    let row = qou_constants::ame2020_by_zn(z, n)?;
    if row.estimated {
        return None;
    }
    Some(to_f64(&(dec(row.binding_kev?) / dec("1000"))))
}

/// AME2020 nuclear mass in MeV, `A·u + Δ/1000 − Z·m_e`, with `u` and `m_e` from the
/// default CODATA edition. Electron binding energies are neglected, as before.
pub fn ame_nuclear_mass_mev(z: u16, n: u16) -> Option<f64> {
    let row = qou_constants::ame2020_by_zn(z, n)?;
    let a = BigRational::from_integer(BigInt::from(row.a));
    let zr = BigRational::from_integer(BigInt::from(z));
    let u = dec(codata::U_MEV.value);
    let me = dec(codata::M_E_MEV.value);
    let delta = dec(row.mass_excess_kev?) / dec("1000");
    Some(to_f64(&(a * u + delta - zr * me)))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn neutron_beta_q_is_the_previously_typed_value() {
        assert_eq!(neutron_beta_q_mev(), to_f64(&dec("0.78233355931")));
    }

    #[test]
    fn dec_is_exact() {
        assert_eq!(dec("2.5"), BigRational::new(5.into(), 2.into()));
        assert_eq!(dec("1.5e-3"), BigRational::new(3.into(), 2000.into()));
        assert!(dec("0").is_zero());
        assert!(dec("1.000").is_one());
    }

    #[test]
    fn binding_matches_the_named_constant() {
        assert_eq!(ame_binding_mev(2, 2), Some(value_f64(&qou_constants::ame2020::B_4HE_MEV)));
    }

    #[test]
    fn alpha_nuclear_mass_is_the_codata_alpha_mass() {
        // AME's ⁴He nuclear mass and CODATA's alpha-particle mass agree to the neglected
        // electron binding (~79 eV): a check that the formula and units are right.
        let m = ame_nuclear_mass_mev(2, 2).unwrap();
        use qou_constants::CodataEdition;
        let ed = if codata::M_E_MEV.edition == 2018 { CodataEdition::Y2018 } else { CodataEdition::Y2022 };
        let alpha =
            qou_constants::codata_lookup(ed, "alpha-particle-mass-energy-equivalent-in-mev").unwrap();
        assert!((m - value_f64(alpha)).abs() < 1e-3, "{m}");
    }
}
