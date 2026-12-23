import assert from "node:assert/strict";
import { execFileSync } from "node:child_process";
import fs from "node:fs";
import path from "node:path";
import test from "node:test";
import { fileURLToPath } from "node:url";

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");

test("export.mjs --check passes", () => {
  execFileSync(process.execPath, [path.join(root, "export.mjs"), "--check"], {
    cwd: root,
    stdio: "pipe",
  });
});

test("every catalog entry has a matching SVG icon", () => {
  const catalog = JSON.parse(fs.readFileSync(path.join(root, "catalog.json"), "utf8"));
  for (const [slug, meta] of Object.entries(catalog)) {
    assert.ok(meta.name, `${slug} missing name`);
    assert.match(meta.tile, /^#[0-9A-Fa-f]{6}$/, `${slug} invalid tile hex`);
    const svgPath = path.join(root, "icons", `${slug}.svg`);
    assert.ok(fs.existsSync(svgPath), `Missing icon SVG for ${slug}: ${svgPath}`);
  }
});

test("SwiftPM resource copies match root tokens.json and catalog.json", () => {
  for (const name of ["tokens.json", "catalog.json"]) {
    const rootContent = fs.readFileSync(path.join(root, name), "utf8");
    const swiftContent = fs.readFileSync(
      path.join(root, "Sources", "DADGBrand", "Resources", name),
      "utf8"
    );
    assert.equal(swiftContent, rootContent, `${name} is out of sync with Sources/DADGBrand/Resources/${name}`);
  }
});
