---
name: webby-taste
description: >-
  Run a Webby-taste v4.2 UI, copy, CSS craft, customer-journey, and release
  review ("Webby-taste this") against a screenshot, design, or live website in
  utopia-website-builder. Enforces UNSLOP-01–50, GK-01–40, XC-01–18, CY-01–10,
  and R-97–R-116, reconciled with Utopia fleet guardrails.
---

# Webby-taste v4.2 Review & Repair Skill

Use this skill whenever the user says **"Webby-taste this"**, asks for a UI/copy/craft unslop pass, or before Gate 1 / Gate 2 / pre-deploy sign-off on any project in `utopia-website-builder`.

**Canonical rulebook (all 126 rules):** [`docs/webby-taste-v4.md`](../../../docs/webby-taste-v4.md).

---

## Step 1 — Pick the review mode

- **Screenshot / mockup / design doc:** audit visual hierarchy, surfaces, borders, alignment, typography, contrast, real imagery, crops, copy clarity, and mobile ergonomics.
- **Working page (localhost or live URL):** audit all of the above **plus** interactive states, focus rings, keyboard access, scroll behaviour, URL filter persistence, 200% zoom, reduced motion, locale switching, WhatsApp redirect prefill/routing, and share previews.

---

## Step 2 — Check Blocking Stop-Conditions first

Stop a final build or deploy immediately if any of these fail:

1. **No coloured left borders on cards/callouts** (`UNSLOP-01`, `GK-12`) — use plain surfaces + text or one exception badge; dividers belong on list/table rows only.
2. **No nested/stacked modals** (`UNSLOP-03`) — edit inline or swap content inside one dialog.
3. **No vague actions or generic button verbs** (`UNSLOP-04`, `UNSLOP-16`) — use verb + object in ≤ 3 words on Utopia CTAs (e.g. `Get a Quote`, `Book Repair`); never `"Submit"`, `"OK"`, `"Let's go"`, `"Learn more"`.
4. **No sparkle icons or sparkle emojis in UI** (`UNSLOP-22`) — remove sparkles from buttons, headings, and feature labels; name the action directly.

---

## Step 3 — Audit by layer (referencing `docs/webby-taste-v4.md`)

Check every applicable group and cite exact rule IDs for every finding:

1. **Layout, Surface & Rhythm (`UNSLOP-01`–`50`):**
   - Plain surfaces, fewer nested borders (`UNSLOP-28`, `XC-11`), concentric radii `r_outer = r_inner + padding` (`UNSLOP-40`), zero grid/graph-paper hero textures (`UNSLOP-37`), no decorative glows/rainbow icons (`UNSLOP-11`, `UNSLOP-24`), no `beige + terracotta + serif` clone default (`UNSLOP-42`), intentional non-generic type & icon weight (`UNSLOP-49`).
   - Exact alignment & shared container width (`UNSLOP-29`, `UNSLOP-30`), tighter spacing inside groups than between (`UNSLOP-48`), no chained `•`/`|` separator cramming (`UNSLOP-44`), comfortable text width (`UNSLOP-45`), inline controls beside what they edit (`UNSLOP-46`), one primary button per toolbar/form (`UNSLOP-26`), badges for exceptions only (`UNSLOP-06`), no arrows on ordinary buttons (`UNSLOP-35`).
   - One unmistakable visual anchor (`UNSLOP-41`), real task/product photos (`UNSLOP-21`, `R-115`, `R-116`, `CY-01`, `CY-08`), zero blank `opacity: 0` scroll traps (`UNSLOP-38`), zero layout shift (`UNSLOP-07`).
2. **Copy, Truthfulness & Localisation (`UNSLOP-02`, `04`, `05`, `14`, `16`, `18`, `19`, `23`, `27`, `33`, `36`, `39`, `47`, `GK-11`, `24`, `32`, `CY-04`–`06`):**
   - Lead with the hook & state offer/area/price early (`GK-11`, `CY-05`).
   - Delete text that repeats headings (`UNSLOP-02`), cut welcome fluff/greetings (`UNSLOP-05`, `UNSLOP-47`), ban AI hype words (`seamlessly`, `effortless`, `game-changing`, `supercharge`, `elevate`, `cutting-edge`) and `"X is Y, not Z"` contrast filler (`UNSLOP-27`, `GK-32`), use real verbs (`GK-24`) and customer words (`UNSLOP-36`).
   - Never invent stats, ratings, or endorsements (`UNSLOP-19`, `CY-04`). Number only genuine sequential steps (`UNSLOP-39`). Consistent date/currency formats with `tabular-nums` (`UNSLOP-23`, `UNSLOP-34`). Natural Malaysian English / BM (`/month`, `/bulan`) with full locale parity (`CY-06`).
3. **CSS, Motion & Micro-Interaction Craft (`GK-01`–`40`, `XC-01`–`18`):**
   - Scroll discipline: `overscroll-behavior: contain` on panels (`GK-01`), preserve mobile pull-to-refresh (`GK-02`), `scrollbar-gutter: stable` (`GK-03`), `scroll-padding`/`scroll-margin` (`GK-04`), unobtrusive scrolling (`UNSLOP-15`), edge fades only where more remains without heavy blur (`GK-05`, `GK-14`, `GK-35`).
   - Colour & typography: OKLCH shade derivation & vivid `in oklch` gradients (`GK-07`, `GK-22`, `GK-23`), native `accent-color` (`GK-06`), button contrast ≥ 4.5:1 (`GK-08`), `text-wrap: balance/pretty` (`GK-09`), heading negative tracking (`XC-14`), Inter `@` digit fix `calt: 0` (`GK-37`).
   - Motion & overlays: trigger-origin scaling starting at `>= 0.9` (`XC-01`, `XC-02`, `XC-18`), `< 200ms` small / `~300ms` large (`XC-03`), `:active` press scale `0.97–0.98` (`XC-04`), interruptible transitions (`XC-06`), transform-only (`XC-10`), no wasted idle motion (`GK-34`), aligned menu/submenu text (`XC-12`, `XC-13`), viewport-flipping popovers (`XC-15`), no toast for obvious toggles (`UNSLOP-32`), no flashing intermediate states on close (`XC-17`), URL-synced filters (`UNSLOP-43`).
4. **Brand, Journey & Release (`CY-01`–`10`, `R-97`–`R-116`):**
   - Phone-first review (`R-97`), clean wordmark & simple footer without scene banners (`R-98`), accurate master vector Malaysia map (`R-99`), crisp logo variants tested on real light/dark backgrounds (`CY-07`, `R-112`), verified `og-{locale}.png` share previews (`R-114`), content available without animation and at 200% zoom (`CY-09`), full journey tested across phone/tablet/desktop (`CY-10`).

---

## Step 4 — Respect Utopia Fleet Reconciliations

Before flagging a rule, check the **Reconciliation with Utopia Fleet Guardrails** table in `docs/webby-taste-v4.md`:
- Keep meaningful / keyword-bearing section eyebrows (`UNSLOP-14` bans hollow hype like `"THE MAGIC"`, not required SEO eyebrows; line/dash eyebrow icons stay banned).
- Keep official `#25D366` WhatsApp CTA buttons (`whatsapp-green`) routing through `/redirect-whatsapp-1`, and keep DB-backed `<ContactNumber />` in header + footer only.
- Keep `og-{locale}.png` (`1200×630` PNG — never re-encode PNG to JPEG).
- Keep `1.2` heading / `1.4` body default line-heights in `globals.css`.
- Allow native emoji in blog prose (`agents/beatrix.md`) while banning emoji as UI icons (`UNSLOP-12`).

---

## Step 5 — Report & Fix Format

Group findings clearly by severity, citing rule IDs and exact file/selector locations:
1. **Blocking Stop-Conditions** — must fix before Gate / deploy.
2. **Required Fixes (`Do not` / `Required`)** — concrete fix + how to verify ("Try it").
3. **Recommended Polish (`Recommended`)** — high-leverage craft upgrades.

When asked to fix (not just review), apply changes directly, re-check on desktop (`1440×900`) and mobile (`390×844`) — plus 200% zoom and `prefers-reduced-motion` on live pages — and run `cd utopia-wizard && npm run gate -- --source-only {slug}` before finishing.
