# page-shot

**Dual-viewport screenshots + visual QA for frontend work — built for AI coding agents.**

One command gives you mobile (393px) and desktop (1440px) full-page screenshots of any page, plus an optional heuristic quality audit. Pair it with `proto-diff` to compare a design prototype against the live implementation, side by side.

![side-by-side demo](docs/demo/side-1440.png)

## Why

AI coding agents (Claude Code, Codex, Cursor…) can't see your page. The loop that actually produces good frontend work is:

> edit code → screenshot → **look at it** → fix → repeat

These two scripts mechanize that loop. They print file paths an agent can `Read`, and audit warnings it can check off one by one.

## Tools

### `page-shot <path|URL> [--audit] [--out DIR]`

Full-page screenshots at 393×852 and 1440×900.

`--audit` runs a heuristic visual-quality pass (warnings only, never blocks):

- border-radius used in too many variants (aim for 2–3 + pill)
- text below 10px
- tap targets under the 42px mobile baseline
- three-level nested cards
- more than one large gradient "visual anchor" per page

```
[393px] /tmp/page-shot-213015/shot-393.png
        audit: border-radius used in 5 variants ['12px', '14px', '3px', '6px', '8px'] (aim for 2-3 + pill)
[1440px] /tmp/page-shot-213015/shot-1440.png
        audit: ✓ no warnings
```

### `proto-diff <prototype> <implementation> [--out DIR]`

Screenshots both targets at both viewports, then stitches **side-by-side comparison images** (prototype left, implementation right) and prints a rough pixel-difference ratio per viewport. `<2%` is usually visually close — but always judge from the PNGs; layout shifts inflate the number.

```
[1440px] diff ~3.2% · proto height 1240 vs impl height 1240
        side-by-side: /tmp/proto-diff-213244/side-1440.png
```

## Install

Requires macOS or Linux, Python 3.9+, and **system Chrome** (the scripts drive it via Playwright — no `playwright install` download needed).

```bash
pip3 install playwright pillow
git clone https://github.com/painfulChen/page-shot.git
cd page-shot
./install.sh          # symlinks into ~/.local/bin (or pass a dir)
```

## Usage with AI agents

Drop this in your agent instructions / CLAUDE.md:

> After any CSS/HTML change, run `page-shot <url> --audit`, Read both PNGs, check layout at 393px and 1440px, and resolve every audit warning before moving on. For prototype fidelity work, run `proto-diff <proto> <impl>` and iterate until no visible differences remain.

Both tools accept local HTML file paths as well as URLs.

## Notes

- Pages with long-lived WebSocket/SSE connections never reach `networkidle`; the scripts wait for `domcontentloaded` + a short settle delay instead.
- Screenshots land in `/tmp` by default (timestamped), or wherever `--out` points.
- The audit heuristics encode one opinionated design system (radius tiers, tap targets, card nesting). They're warnings, not law — fork and tune `AUDIT_JS` to your own rules.

## License

MIT
