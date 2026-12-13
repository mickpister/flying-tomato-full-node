/**
 * Flying Tomato Native Linux (Ubuntu / Debian) Paths, Desktop Detection & Headless Helpers (v0.01).
 */
import { execFileSync } from "node:child_process";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";

export function linuxDataDir(mode = "live", env = process.env) {
  if (env.TOMATO_DATA) return path.resolve(env.TOMATO_DATA);
  const base = env.XDG_DATA_HOME
    ? path.join(env.XDG_DATA_HOME, "flying-tomato-node")
    : path.join(os.homedir(), ".local", "share", "flying-tomato-node");
  return mode === "testnet" ? path.join(base, "testnet") : base;
}

export function detectLinuxDistro() {
  try {
    const text = fs.readFileSync("/etc/os-release", "utf8");
    const id = /^ID=(.+)$/m.exec(text)?.[1]?.replace(/"/g, "") || "linux";
    const pretty = /^PRETTY_NAME=(.+)$/m.exec(text)?.[1]?.replace(/"/g, "") || "Linux";
    return { id, pretty, isDebianLike: /ubuntu|debian|pop|mint|kali|raspbian/i.test(`${id} ${text}`) };
  } catch {
    return { id: "linux", pretty: "Linux", isDebianLike: false };
  }
}

export function detectLinuxDesktopBrowser() {
  const candidates = [
    "google-chrome",
    "chromium",
    "chromium-browser",
    "brave-browser",
    "microsoft-edge",
    "firefox",
    "xdg-open",
  ];
  for (const bin of candidates) {
    try {
      const found = execFileSync("which", [bin], { encoding: "utf8", stdio: ["ignore", "pipe", "ignore"] }).trim();
      if (found) return { bin, path: found, supportsAppMode: /chrome|chromium|brave|edge/i.test(bin) };
    } catch {
      // not installed
    }
  }
  return null;
}

export function hasLinuxDisplay(env = process.env) {
  return Boolean(env.DISPLAY || env.WAYLAND_DISPLAY);
}

export function guiTruncated(rootDir) {
  return !fs.existsSync(path.join(rootDir, "gui", "index.html"));
}
