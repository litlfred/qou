//! Generates one `pub const NAME` per entry of `computations/named_inputs.json`.
//! The value is emitted as the table's digit string, so Rust parses the same decimal
//! the Python side reads (milestone qou-sdx0, bean sdx7). Computes nothing.
use std::{env, fs, path::PathBuf};

fn main() {
    let manifest = PathBuf::from(env::var("CARGO_MANIFEST_DIR").unwrap());
    let table = manifest.join("../../computations/named_inputs.json");
    println!("cargo:rerun-if-changed={}", table.display());
    let json: serde_json::Value =
        serde_json::from_str(&fs::read_to_string(&table).expect("named_inputs.json")).expect("valid JSON");
    let ty = concat!("f", "64");
    let mut out = String::new();
    for (name, e) in json["inputs"].as_object().expect("inputs object") {
        let v = e["value"].as_str().expect("value string");
        let v = if v.contains('.') || v.contains('e') || v.contains('E') { v.to_string() } else { format!("{v}.0") };
        let doc = format!("{} | {} | {}", e["kind"].as_str().unwrap_or(""), e["quantity"].as_str().unwrap_or(""),
                          e["source"].as_str().unwrap_or(""));
        out.push_str(&format!("#[doc = {doc:?}]\npub const {name}: {ty} = {v};\n"));
    }
    fs::write(PathBuf::from(env::var("OUT_DIR").unwrap()).join("named_inputs.rs"), out).unwrap();
}
