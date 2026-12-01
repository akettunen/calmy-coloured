import process from "node:process";
import { toList } from "./gleam.mjs";

export function argv() {
  return toList(process.argv.slice(2));
}

export function exit_on_key(showCursorSeq) {
  if (process.stdin.isTTY) {
    process.stdin.setRawMode(true);
    process.stdin.resume();

    process.stdin.once("data", () => {
      process.stdout.write(`${showCursorSeq}\n`);
      process.exit(0);
    });
  }
}

export function after(ms, callback) {
  setTimeout(callback, ms);
}
