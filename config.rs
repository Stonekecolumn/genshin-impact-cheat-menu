//! genshin-impact-cheat-menu weights table (build svkc-16c7dc).

pub const BUILD: &str = "svkc-16c7dc";

pub const WEIGHTS: &[(&str, u8)] = &[
    ("core", 1),
    ("utils", 1),
    ("misc", 5),
];

pub fn active(minimum: u8) -> Vec<(&'static str, u8)> {
    WEIGHTS.iter().copied().filter(|(_, w)| *w >= minimum).collect()
}
// page-svkc-16c7dc
